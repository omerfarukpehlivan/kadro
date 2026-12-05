-- =============================================================================
-- Sınavist (iç ad: Kadro) — Kademeli Reklam Politikası (Sunucu Sözleşmesi)
-- Dosya: docs/supabase_migrations/21_task193_ad_policy.sql
-- Görev: TASK-193 (İstem 1 — Ortak Sözleşme, docs/ad_policy.md §5–§12)
--
-- Ne Yapar?
--   1. public.app_config tablosuna ad_policy (jsonb) kolonunu §10.1 varsayılanıyla
--      ekler ve global_config satırını doldurur.
--   2. public.user_ad_state tablosunu (kullanıcı başına 1 satır, 0–99 deney kovası,
--      yalnızca kendi satırını okuma RLS'si) oluşturur.
--   3. public.ad_reward_events (tekrar gönderime dayanıklı olay tablosu) ve 30 gün
--      sonrası gece temizliği için 'purge-ad-reward-events' pg_cron işini kurar.
--   4. İstemciye kapalı yardımcı fonksiyonları (ad_policy_config, ad_state_for_today,
--      ad_today_free_limit) oluşturur.
--   5. İstemciye açık 3 RPC (claim_welcome_gift, claim_ad_reward, record_interstitial)
--      ekler; limit artışı yalnızca sunucuda hesaplanır ve last_study_date'e dokunmaz.
--   6. record_quiz_result fonksiyonunu quiz_kind, güvenli gün dönümü limiti ve
--      user_ad_state güncellemesiyle genişletir.
--   7. get_sync_bundle yanıtına ad_state + ad_policy ekler; import_guest_progress
--      içine misafir ad_state birleştirmesi ekler.
--   8. profiles.daily_free_limit için istemci artışını engelleyen BEFORE UPDATE
--      tetikleyicisini kurar.
--   9. Var olan profiller için quiz_sessions geçmişinden user_ad_state geri doldurur.
--
-- Nasıl Çalıştırılır?
--   Supabase Dashboard -> SQL Editor -> New Query ekranına tüm dosyayı
--   yapıştırıp postgres rolüyle RUN butonuna basın. Dosya idempotenttir;
--   güvenle birden fazla kez çalıştırılabilir.
--
-- Geri Alma (Rollback) Notu:
--   - Acil durumda tüm reklamları kapatmak için migration geri almaya gerek yoktur:
--     update public.app_config set ad_policy = jsonb_set(ad_policy, '{enabled}', 'false'::jsonb)
--     where id = 'global_config';
--   - Tam geri alma için:
--     * select cron.unschedule(jobid) from cron.job where jobname = 'purge-ad-reward-events';
--     * drop trigger if exists trg_prevent_daily_free_limit_tampering on public.profiles;
--     * drop function if exists public.prevent_daily_free_limit_tampering();
--     * drop function if exists public.claim_welcome_gift(uuid, text);
--     * drop function if exists public.claim_ad_reward(uuid, text);
--     * drop function if exists public.record_interstitial(uuid, text);
--     * 19_task189_sync_bundle_mistakes_guest_import.sql içindeki record_quiz_result,
--       get_sync_bundle ve import_guest_progress tanımlarını tekrar çalıştırın.
-- =============================================================================

-- pg_cron uzantısını transaction dışında etkinleştir (zaten varsa etkisiz)
create extension if not exists pg_cron;

begin;

-- -----------------------------------------------------------------------------
-- 1. APP_CONFIG.AD_POLICY (docs/ad_policy.md §10.1 varsayılanı birebir)
-- -----------------------------------------------------------------------------
alter table public.app_config
  add column if not exists ad_policy jsonb not null default '{
    "version": 1,
    "enabled": true,
    "base_daily_free_limit": 30,
    "reward_amount": 20,
    "rewarded_daily_cap": 5,
    "rewarded_min_interval_seconds": 60,
    "honeymoon_active_days": 3,
    "welcome_gift_amount": 20,
    "interstitials_enabled": false,
    "interstitial_rollout_percent": 0,
    "regular": { "min_active_days": 11, "min_tenure_days": 14, "daily_cap": 2, "min_gap_minutes": 20, "every_n_quizzes": 3 },
    "mature":  { "min_active_days": 25, "min_tenure_days": 30, "daily_cap": 4, "min_gap_minutes": 10, "every_n_quizzes": 2 },
    "interstitial_quiz_kinds": ["topic_test", "mistake_review", "branch_mock"],
    "min_quiz_answered": 10,
    "tough_result_accuracy": 0.4,
    "rewarded_interstitial_cooldown_minutes": 30,
    "lapse_inactive_days": 7,
    "winback_days": 2,
    "pro_grace_days": 7
  }'::jsonb;

insert into public.app_config (id)
values ('global_config')
on conflict (id) do nothing;

update public.app_config
set ad_policy = '{
  "version": 1,
  "enabled": true,
  "base_daily_free_limit": 30,
  "reward_amount": 20,
  "rewarded_daily_cap": 5,
  "rewarded_min_interval_seconds": 60,
  "honeymoon_active_days": 3,
  "welcome_gift_amount": 20,
  "interstitials_enabled": false,
  "interstitial_rollout_percent": 0,
  "regular": { "min_active_days": 11, "min_tenure_days": 14, "daily_cap": 2, "min_gap_minutes": 20, "every_n_quizzes": 3 },
  "mature":  { "min_active_days": 25, "min_tenure_days": 30, "daily_cap": 4, "min_gap_minutes": 10, "every_n_quizzes": 2 },
  "interstitial_quiz_kinds": ["topic_test", "mistake_review", "branch_mock"],
  "min_quiz_answered": 10,
  "tough_result_accuracy": 0.4,
  "rewarded_interstitial_cooldown_minutes": 30,
  "lapse_inactive_days": 7,
  "winback_days": 2,
  "pro_grace_days": 7
}'::jsonb
where id = 'global_config'
  and (ad_policy is null or ad_policy = '{}'::jsonb);

-- -----------------------------------------------------------------------------
-- 2. PUBLIC.USER_AD_STATE (docs/ad_policy.md §10.2)
-- Kullanıcı yalnızca kendi satırını okur; yazma yalnızca SECURITY DEFINER RPC ile.
-- -----------------------------------------------------------------------------
create table if not exists public.user_ad_state (
  user_id uuid primary key references auth.users(id) on delete cascade,
  first_active_date date,
  active_days int not null default 0,
  last_active_date date,
  lapse_return_date date,
  pro_expired_date date,
  bucket smallint not null default floor(random() * 100)::smallint check (bucket between 0 and 99),
  ad_day date,
  welcome_gift_claimed boolean not null default false,
  rewarded_today int not null default 0,
  last_rewarded_at timestamptz,
  interstitials_today int not null default 0,
  last_interstitial_at timestamptz,
  quizzes_today int not null default 0,
  quizzes_since_last_interstitial int not null default 0,
  updated_at timestamptz not null default now()
);

alter table public.user_ad_state enable row level security;

drop policy if exists "Kullanıcılar kendi reklam durumunu okuyabilir" on public.user_ad_state;
create policy "Kullanıcılar kendi reklam durumunu okuyabilir"
  on public.user_ad_state
  for select
  to authenticated
  using (user_id = (select auth.uid()));

revoke all on public.user_ad_state from public, anon, authenticated;
grant select on public.user_ad_state to authenticated;

-- -----------------------------------------------------------------------------
-- 3. PUBLIC.AD_REWARD_EVENTS (Tekrar Gönderime Dayanıklılık) + Gece Temizliği
-- RLS açık, politika yok; erişim yalnızca SECURITY DEFINER fonksiyonlarla.
-- -----------------------------------------------------------------------------
create table if not exists public.ad_reward_events (
  event_id uuid primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  kind text not null check (kind in ('welcome_gift', 'rewarded', 'interstitial')),
  platform text not null check (platform in ('android', 'ios', 'web')),
  created_at timestamptz not null default now()
);

create index if not exists idx_ad_reward_events_created_at
  on public.ad_reward_events (created_at);

alter table public.ad_reward_events enable row level security;
revoke all on public.ad_reward_events from public, anon, authenticated;

create or replace function public.purge_expired_ad_reward_events(p_days int default 30)
returns int
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_deleted int;
begin
  delete from public.ad_reward_events
  where created_at < now() - make_interval(days => greatest(1, coalesce(p_days, 30)));
  get diagnostics v_deleted = row_count;
  return v_deleted;
end;
$$;

revoke execute on function public.purge_expired_ad_reward_events(int)
  from public, anon, authenticated;

do $$
declare
  v_jobid bigint;
begin
  for v_jobid in
    select jobid
    from cron.job
    where jobname = 'purge-ad-reward-events'
  loop
    perform cron.unschedule(v_jobid);
  end loop;
end;
$$;

select cron.schedule(
  'purge-ad-reward-events',
  '45 3 * * *',
  $$select public.purge_expired_ad_reward_events(30)$$
);

-- -----------------------------------------------------------------------------
-- 4. YARDIMCI FONKSİYONLAR (İstemciye Kapalı)
-- -----------------------------------------------------------------------------
create or replace function public.ad_policy_config()
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  select coalesce(
    (select c.ad_policy from public.app_config c where c.id = 'global_config'),
    '{
      "version": 1,
      "enabled": true,
      "base_daily_free_limit": 30,
      "reward_amount": 20,
      "rewarded_daily_cap": 5,
      "rewarded_min_interval_seconds": 60,
      "honeymoon_active_days": 3,
      "welcome_gift_amount": 20,
      "interstitials_enabled": false,
      "interstitial_rollout_percent": 0,
      "regular": { "min_active_days": 11, "min_tenure_days": 14, "daily_cap": 2, "min_gap_minutes": 20, "every_n_quizzes": 3 },
      "mature":  { "min_active_days": 25, "min_tenure_days": 30, "daily_cap": 4, "min_gap_minutes": 10, "every_n_quizzes": 2 },
      "interstitial_quiz_kinds": ["topic_test", "mistake_review", "branch_mock"],
      "min_quiz_answered": 10,
      "tough_result_accuracy": 0.4,
      "rewarded_interstitial_cooldown_minutes": 30,
      "lapse_inactive_days": 7,
      "winback_days": 2,
      "pro_grace_days": 7
    }'::jsonb
  );
$$;

revoke execute on function public.ad_policy_config()
  from public, anon, authenticated;

-- Kullanıcının bugünkü (Europe/Istanbul) reklam durumunu döndürür; yoksa oluşturur,
-- gün dönmüşse yalnızca günlük sayaçları sıfırlar (quizzes_since_last_interstitial korunur).
create or replace function public.ad_state_for_today(p_uid uuid)
returns public.user_ad_state
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_today date := (now() at time zone 'Europe/Istanbul')::date;
  v_state public.user_ad_state%rowtype;
begin
  insert into public.user_ad_state (user_id, ad_day)
  values (p_uid, v_today)
  on conflict (user_id) do nothing;

  select * into v_state
  from public.user_ad_state s
  where s.user_id = p_uid
  for update;

  if v_state.ad_day is distinct from v_today then
    update public.user_ad_state
    set
      ad_day = v_today,
      welcome_gift_claimed = false,
      rewarded_today = 0,
      interstitials_today = 0,
      quizzes_today = 0,
      updated_at = now()
    where user_id = p_uid
    returning * into v_state;
  end if;

  return v_state;
end;
$$;

revoke execute on function public.ad_state_for_today(uuid)
  from public, anon, authenticated;

-- Bugünkü günlük ücretsiz soru üst sınırının tek formülü.
create or replace function public.ad_today_free_limit(
  p_state public.user_ad_state,
  p_config jsonb
)
returns int
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  v_today date := (now() at time zone 'Europe/Istanbul')::date;
  v_base int := coalesce((p_config->>'base_daily_free_limit')::int, 30);
  v_gift_amount int := coalesce((p_config->>'welcome_gift_amount')::int, 20);
  v_reward_amount int := coalesce((p_config->>'reward_amount')::int, 20);
begin
  if p_state.ad_day is distinct from v_today then
    return v_base;
  end if;

  return v_base
    + (case when coalesce(p_state.welcome_gift_claimed, false) then v_gift_amount else 0 end)
    + (greatest(0, coalesce(p_state.rewarded_today, 0)) * v_reward_amount);
end;
$$;

revoke execute on function public.ad_today_free_limit(public.user_ad_state, jsonb)
  from public, anon, authenticated;

-- -----------------------------------------------------------------------------
-- 5. İSTEMCİYE AÇIK RPC'LER (authenticated'a açık, anon'a kapalı)
-- Dönüş biçimi: { ok, duplicate, reason?, daily_free_limit, ad_state }
-- -----------------------------------------------------------------------------

-- 5a. Balayı Hoş Geldin Hediyesi (+20 soru, reklamsız, ad_policy.enabled'dan bağımsız)
drop function if exists public.claim_welcome_gift(uuid);
create or replace function public.claim_welcome_gift(
  p_event_id uuid,
  p_platform text default 'web'
)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_uid uuid := (select auth.uid());
  v_config jsonb := public.ad_policy_config();
  v_state public.user_ad_state%rowtype;
  v_is_pro boolean := false;
  v_existing_uid uuid;
  v_honeymoon_days int := coalesce((v_config->>'honeymoon_active_days')::int, 3);
  v_limit int;
  v_platform text := case when p_platform in ('android', 'ios', 'web') then p_platform else 'web' end;
begin
  if v_uid is null then
    raise exception 'Oturum açılmamış.' using errcode = '28000';
  end if;
  if p_event_id is null then
    raise exception 'event_id zorunlu.' using errcode = '22023';
  end if;

  v_state := public.ad_state_for_today(v_uid);

  select e.user_id into v_existing_uid
  from public.ad_reward_events e
  where e.event_id = p_event_id;
  if found then
    if v_existing_uid <> v_uid then
      raise exception 'Olay kimliği başka bir kullanıcıya ait.' using errcode = '42501';
    end if;
    return jsonb_build_object(
      'ok', true,
      'duplicate', true,
      'daily_free_limit', public.ad_today_free_limit(v_state, v_config),
      'ad_state', to_jsonb(v_state)
    );
  end if;

  select coalesce(p.is_pro, false) into v_is_pro
  from public.profiles p
  where p.id = v_uid;

  if v_is_pro then
    return jsonb_build_object(
      'ok', false,
      'duplicate', false,
      'reason', 'pro',
      'daily_free_limit', public.ad_today_free_limit(v_state, v_config),
      'ad_state', to_jsonb(v_state)
    );
  end if;

  if coalesce(v_state.active_days, 0) > v_honeymoon_days then
    return jsonb_build_object(
      'ok', false,
      'duplicate', false,
      'reason', 'not_honeymoon',
      'daily_free_limit', public.ad_today_free_limit(v_state, v_config),
      'ad_state', to_jsonb(v_state)
    );
  end if;

  if coalesce(v_state.welcome_gift_claimed, false) then
    return jsonb_build_object(
      'ok', false,
      'duplicate', false,
      'reason', 'already_claimed',
      'daily_free_limit', public.ad_today_free_limit(v_state, v_config),
      'ad_state', to_jsonb(v_state)
    );
  end if;

  insert into public.ad_reward_events (event_id, user_id, kind, platform)
  values (p_event_id, v_uid, 'welcome_gift', v_platform);

  update public.user_ad_state
  set
    welcome_gift_claimed = true,
    updated_at = now()
  where user_id = v_uid
  returning * into v_state;

  v_limit := public.ad_today_free_limit(v_state, v_config);

  -- profiles.last_study_date'e dokunmadan yalnızca bugünkü limiti güncelle
  update public.profiles
  set
    daily_free_limit = v_limit,
    updated_at = now()
  where id = v_uid;

  return jsonb_build_object(
    'ok', true,
    'duplicate', false,
    'daily_free_limit', v_limit,
    'ad_state', to_jsonb(v_state)
  );
end;
$$;

revoke all on function public.claim_welcome_gift(uuid, text) from public, anon;
grant execute on function public.claim_welcome_gift(uuid, text) to authenticated;

-- 5b. Ödüllü Reklam Hakkı (+20 soru, günde en çok 5, en az 60 sn arayla)
create or replace function public.claim_ad_reward(
  p_event_id uuid,
  p_platform text
)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_uid uuid := (select auth.uid());
  v_config jsonb := public.ad_policy_config();
  v_state public.user_ad_state%rowtype;
  v_is_pro boolean := false;
  v_existing_uid uuid;
  v_enabled boolean := coalesce((v_config->>'enabled')::boolean, true);
  v_cap int := coalesce((v_config->>'rewarded_daily_cap')::int, 5);
  v_min_interval int := coalesce((v_config->>'rewarded_min_interval_seconds')::int, 60);
  v_limit int;
begin
  if v_uid is null then
    raise exception 'Oturum açılmamış.' using errcode = '28000';
  end if;
  if p_event_id is null then
    raise exception 'event_id zorunlu.' using errcode = '22023';
  end if;
  if p_platform is null or p_platform not in ('android', 'ios', 'web') then
    raise exception 'Geçersiz platform değeri.' using errcode = '22023';
  end if;

  v_state := public.ad_state_for_today(v_uid);

  select e.user_id into v_existing_uid
  from public.ad_reward_events e
  where e.event_id = p_event_id;
  if found then
    if v_existing_uid <> v_uid then
      raise exception 'Olay kimliği başka bir kullanıcıya ait.' using errcode = '42501';
    end if;
    return jsonb_build_object(
      'ok', true,
      'duplicate', true,
      'daily_free_limit', public.ad_today_free_limit(v_state, v_config),
      'ad_state', to_jsonb(v_state)
    );
  end if;

  select coalesce(p.is_pro, false) into v_is_pro
  from public.profiles p
  where p.id = v_uid;

  if v_is_pro then
    return jsonb_build_object(
      'ok', false,
      'duplicate', false,
      'reason', 'pro',
      'daily_free_limit', public.ad_today_free_limit(v_state, v_config),
      'ad_state', to_jsonb(v_state)
    );
  end if;

  if not v_enabled then
    return jsonb_build_object(
      'ok', false,
      'duplicate', false,
      'reason', 'disabled',
      'daily_free_limit', public.ad_today_free_limit(v_state, v_config),
      'ad_state', to_jsonb(v_state)
    );
  end if;

  if coalesce(v_state.rewarded_today, 0) >= v_cap then
    return jsonb_build_object(
      'ok', false,
      'duplicate', false,
      'reason', 'daily_cap',
      'daily_free_limit', public.ad_today_free_limit(v_state, v_config),
      'ad_state', to_jsonb(v_state)
    );
  end if;

  if v_state.last_rewarded_at is not null
     and v_state.last_rewarded_at + make_interval(secs => v_min_interval) > now() then
    return jsonb_build_object(
      'ok', false,
      'duplicate', false,
      'reason', 'too_soon',
      'daily_free_limit', public.ad_today_free_limit(v_state, v_config),
      'ad_state', to_jsonb(v_state)
    );
  end if;

  insert into public.ad_reward_events (event_id, user_id, kind, platform)
  values (p_event_id, v_uid, 'rewarded', p_platform);

  update public.user_ad_state
  set
    rewarded_today = coalesce(rewarded_today, 0) + 1,
    last_rewarded_at = now(),
    updated_at = now()
  where user_id = v_uid
  returning * into v_state;

  v_limit := public.ad_today_free_limit(v_state, v_config);

  -- profiles.last_study_date'e dokunmadan yalnızca bugünkü limiti güncelle
  update public.profiles
  set
    daily_free_limit = v_limit,
    updated_at = now()
  where id = v_uid;

  return jsonb_build_object(
    'ok', true,
    'duplicate', false,
    'daily_free_limit', v_limit,
    'ad_state', to_jsonb(v_state)
  );
end;
$$;

revoke all on function public.claim_ad_reward(uuid, text) from public, anon;
grant execute on function public.claim_ad_reward(uuid, text) to authenticated;

-- 5c. Geçiş Reklamı Gösterim Kaydı (kural kontrolü yapmaz, yalnızca sayaç kaydeder)
create or replace function public.record_interstitial(
  p_event_id uuid,
  p_platform text
)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_uid uuid := (select auth.uid());
  v_config jsonb := public.ad_policy_config();
  v_state public.user_ad_state%rowtype;
  v_existing_uid uuid;
begin
  if v_uid is null then
    raise exception 'Oturum açılmamış.' using errcode = '28000';
  end if;
  if p_event_id is null then
    raise exception 'event_id zorunlu.' using errcode = '22023';
  end if;
  if p_platform is null or p_platform not in ('android', 'ios', 'web') then
    raise exception 'Geçersiz platform değeri.' using errcode = '22023';
  end if;

  v_state := public.ad_state_for_today(v_uid);

  select e.user_id into v_existing_uid
  from public.ad_reward_events e
  where e.event_id = p_event_id;
  if found then
    if v_existing_uid <> v_uid then
      raise exception 'Olay kimliği başka bir kullanıcıya ait.' using errcode = '42501';
    end if;
    return jsonb_build_object(
      'ok', true,
      'duplicate', true,
      'daily_free_limit', public.ad_today_free_limit(v_state, v_config),
      'ad_state', to_jsonb(v_state)
    );
  end if;

  insert into public.ad_reward_events (event_id, user_id, kind, platform)
  values (p_event_id, v_uid, 'interstitial', p_platform);

  update public.user_ad_state
  set
    interstitials_today = coalesce(interstitials_today, 0) + 1,
    last_interstitial_at = now(),
    quizzes_since_last_interstitial = 0,
    updated_at = now()
  where user_id = v_uid
  returning * into v_state;

  return jsonb_build_object(
    'ok', true,
    'duplicate', false,
    'daily_free_limit', public.ad_today_free_limit(v_state, v_config),
    'ad_state', to_jsonb(v_state)
  );
end;
$$;

revoke all on function public.record_interstitial(uuid, text) from public, anon;
grant execute on function public.record_interstitial(uuid, text) to authenticated;

-- -----------------------------------------------------------------------------
-- 6. RECORD_QUIZ_RESULT GENİŞLETME (19_task189 temelli)
--   - p_session->>'quiz_kind' okuma
--   - Gün dönümünde alınan ödüllerin korunması (ad_today_free_limit)
--   - user_ad_state aktif gün / uzun ara / test sayaçları güncellemesi
--   - Dönüş JSON'una ad_state eklenmesi
-- -----------------------------------------------------------------------------
create or replace function public.record_quiz_result(
  p_session jsonb,
  p_attempts jsonb default '[]'::jsonb
)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_uid uuid := (select auth.uid());
  v_session_id uuid;
  v_scope text;
  v_quiz_kind text;
  v_total int;
  v_correct int;
  v_wrong int;
  v_empty int;
  v_answered int;
  v_xp int;
  v_inserted int;
  v_today date := (now() at time zone 'Europe/Istanbul')::date;
  v_profile public.profiles%rowtype;
  v_ad_config jsonb := public.ad_policy_config();
  v_ad_state public.user_ad_state%rowtype;
  v_today_ad_limit int;
  v_lapse_days int := coalesce((v_ad_config->>'lapse_inactive_days')::int, 7);
  v_min_quiz_answered int := coalesce((v_ad_config->>'min_quiz_answered')::int, 10);
  v_interstitial_kinds jsonb := coalesce(
    v_ad_config->'interstitial_quiz_kinds',
    '["topic_test","mistake_review","branch_mock"]'::jsonb
  );
  v_next_xp int;
  v_next_daily int;
  v_next_limit int;
  v_next_streak int;
  v_attempts jsonb;
  v_apply boolean;
begin
  if v_uid is null then
    raise exception 'Oturum açılmamış.' using errcode = '28000';
  end if;
  if p_session is null or jsonb_typeof(p_session) <> 'object' then
    raise exception 'Geçersiz oturum verisi.' using errcode = '22023';
  end if;

  begin
    v_session_id := (p_session->>'id')::uuid;
  exception when others then
    raise exception 'Oturum id geçerli bir uuid olmalı.' using errcode = '22023';
  end;
  if v_session_id is null then
    raise exception 'Oturum id zorunlu.' using errcode = '22023';
  end if;

  v_scope := coalesce(nullif(trim(p_session->>'exam_scope'), ''), 'lisans_gk');
  v_quiz_kind := case
    when (p_session->>'quiz_kind') in ('topic_test', 'mistake_review', 'branch_mock', 'mock_exam', 'lesson_check')
      then p_session->>'quiz_kind'
    else null
  end;
  v_total := greatest(0, least(300, coalesce((p_session->>'total_questions')::int, 0)));
  v_correct := greatest(0, coalesce((p_session->>'correct_count')::int, 0));
  v_wrong := greatest(0, coalesce((p_session->>'wrong_count')::int, 0));
  v_empty := greatest(0, coalesce((p_session->>'empty_count')::int, 0));
  if v_correct + v_wrong > v_total then
    raise exception 'Doğru + yanlış, soru sayısını aşamaz.' using errcode = '22023';
  end if;
  v_answered := v_correct + v_wrong;
  v_apply := coalesce((p_session->>'apply_profile')::boolean, true);
  -- Ortak XP kuralı (docs/parity_fixtures/xp_award.json): doğru 15, yanlış 5, tavan 1800
  v_xp := least(1800, v_correct * 15 + v_wrong * 5);

  v_attempts := case
    when p_attempts is not null and jsonb_typeof(p_attempts) = 'array' then p_attempts
    else '[]'::jsonb
  end;
  if jsonb_array_length(v_attempts) > 300 then
    raise exception 'Bir oturumda en fazla 300 soru kaydı gönderilebilir.' using errcode = '22023';
  end if;

  -- 1) Oturum (tekrar gönderimde çakışma → hiçbir şey uygulanmaz)
  insert into public.quiz_sessions (
    id, user_id, exam_scope, session_title, session_mode, lesson, topic,
    total_questions, correct_count, wrong_count, empty_count, net_score,
    earned_xp, duration_seconds, completed_at
  ) values (
    v_session_id,
    v_uid,
    v_scope,
    left(coalesce(nullif(p_session->>'session_title', ''), 'Test'), 140),
    left(coalesce(nullif(p_session->>'session_mode', ''), 'topic_quiz'), 40),
    left(coalesce(nullif(p_session->>'lesson', ''), 'Genel Kültür'), 80),
    nullif(left(coalesce(p_session->>'topic', ''), 160), ''),
    v_total,
    v_correct,
    v_wrong,
    v_empty,
    round(coalesce((p_session->>'net_score')::numeric, v_correct - v_wrong / 4.0), 2),
    v_xp,
    greatest(0, least(86400, coalesce((p_session->>'duration_seconds')::int, 0))),
    coalesce((p_session->>'completed_at')::timestamptz, now())
  )
  on conflict (id) do nothing;
  get diagnostics v_inserted = row_count;

  if v_inserted = 0 then
    if not exists (
      select 1 from public.quiz_sessions s where s.id = v_session_id and s.user_id = v_uid
    ) then
      raise exception 'Oturum id başka bir kayda ait.' using errcode = '42501';
    end if;
    select * into v_profile from public.profiles p where p.id = v_uid;
    v_ad_state := public.ad_state_for_today(v_uid);
    return jsonb_build_object(
      'ok', true,
      'duplicate', true,
      'session_id', v_session_id,
      'earned_xp', 0,
      'profile', jsonb_build_object(
        'total_xp', coalesce(v_profile.total_xp, 0),
        'league_tier', coalesce(v_profile.league_tier, 'Bronz Kadro'),
        'daily_solved_count', coalesce(v_profile.daily_solved_count, 0),
        'daily_free_limit', coalesce(v_profile.daily_free_limit, 30),
        'current_streak_days', coalesce(v_profile.current_streak_days, 1),
        'longest_streak_days', coalesce(v_profile.longest_streak_days, 1),
        'last_study_date', v_profile.last_study_date
      ),
      'ad_state', to_jsonb(v_ad_state)
    );
  end if;

  -- 2) Soru logları (question_id yalnızca questions tablosunda varsa bağlanır)
  insert into public.question_attempt_logs (
    session_id, user_id, question_id, exam_scope, question_text, lesson, topic,
    is_correct, is_empty, selected_answer, correct_answer, time_spent_seconds,
    is_resolved_in_mistakes
  )
  select
    v_session_id,
    v_uid,
    q.id,
    v_scope,
    left(coalesce(nullif(a->>'question_text', ''), coalesce(a->>'lesson', 'Genel') || ' Sorusu'), 4000),
    left(coalesce(nullif(a->>'lesson', ''), 'Genel'), 80),
    left(coalesce(nullif(a->>'topic', ''), 'Genel'), 160),
    coalesce((a->>'is_correct')::boolean, false),
    coalesce((a->>'is_empty')::boolean, false),
    left(a->>'selected_answer', 1000),
    left(a->>'correct_answer', 1000),
    greatest(0, least(3600, coalesce((a->>'time_spent_seconds')::int, 0))),
    coalesce((a->>'is_correct')::boolean, false)
  from jsonb_array_elements(v_attempts) as a
  left join public.questions q
    on q.id = case
      when (a->>'question_id') ~* '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$'
        then (a->>'question_id')::uuid
    end;

  -- 2b) Yanlış defteri (TASK-189)
  insert into public.user_mistakes as m (
    user_id, exam_scope, question_id, lesson, topic, last_selected_answer,
    review_box, next_review_at, box4_streak, wrong_count, last_wrong_at, resolved_at
  )
  select
    v_uid,
    v_scope,
    w.qid,
    w.lesson,
    w.topic,
    w.selected,
    1,
    now(),
    0,
    w.cnt,
    now(),
    null
  from (
    select
      trim(a->>'question_id') as qid,
      max(left(coalesce(nullif(a->>'lesson', ''), 'Genel'), 80)) as lesson,
      max(left(coalesce(nullif(a->>'topic', ''), 'Genel'), 160)) as topic,
      max(left(a->>'selected_answer', 1000)) as selected,
      count(*)::int as cnt
    from jsonb_array_elements(v_attempts) as a
    where not coalesce((a->>'is_correct')::boolean, false)
      and char_length(trim(coalesce(a->>'question_id', ''))) between 1 and 120
    group by 1
  ) as w
  on conflict (user_id, exam_scope, question_id) do update set
    lesson = excluded.lesson,
    topic = excluded.topic,
    last_selected_answer = excluded.last_selected_answer,
    review_box = 1,
    next_review_at = now(),
    box4_streak = 0,
    wrong_count = least(100000, m.wrong_count + excluded.wrong_count),
    last_wrong_at = now(),
    resolved_at = null;

  -- 3) Konu ustalığı: konu bazında artırım (boş cevaplar sayılmaz)
  insert into public.user_topic_mastery as m (
    user_id, exam_scope, lesson, topic, total_solved, total_correct,
    total_time_seconds, mastery_percent, last_studied_at
  )
  select
    v_uid,
    v_scope,
    b.lesson,
    b.topic,
    b.solved,
    b.correct,
    b.secs,
    case when b.solved = 0 then 0 else round(b.correct * 100.0 / b.solved)::int end,
    now()
  from (
    select
      left(coalesce(nullif(a->>'lesson', ''), 'Genel'), 80) as lesson,
      left(coalesce(nullif(a->>'topic', ''), 'Genel'), 160) as topic,
      count(*)::int as solved,
      count(*) filter (where coalesce((a->>'is_correct')::boolean, false))::int as correct,
      sum(greatest(0, least(3600, coalesce((a->>'time_spent_seconds')::int, 0))))::int as secs
    from jsonb_array_elements(v_attempts) as a
    where not coalesce((a->>'is_empty')::boolean, false)
    group by 1, 2
  ) as b
  on conflict (user_id, exam_scope, lesson, topic) do update set
    total_solved = m.total_solved + excluded.total_solved,
    total_correct = m.total_correct + excluded.total_correct,
    total_time_seconds = m.total_time_seconds + excluded.total_time_seconds,
    mastery_percent = case
      when m.total_solved + excluded.total_solved = 0 then 0
      else round((m.total_correct + excluded.total_correct) * 100.0
                 / (m.total_solved + excluded.total_solved))::int
    end,
    last_studied_at = now();

  -- 4) Reklam durumu + Profil: XP, lig, günlük sayaç, kota, seri (Türkiye tarihi)
  v_ad_state := public.ad_state_for_today(v_uid);
  v_today_ad_limit := public.ad_today_free_limit(v_ad_state, v_ad_config);

  select * into v_profile from public.profiles p where p.id = v_uid for update;
  if found and v_apply then
    v_next_xp := coalesce(v_profile.total_xp, 0) + v_xp;
    if v_profile.last_study_date = v_today then
      v_next_daily := coalesce(v_profile.daily_solved_count, 0) + v_answered;
      v_next_limit := greatest(30, coalesce(v_profile.daily_free_limit, 30), v_today_ad_limit);
      v_next_streak := coalesce(v_profile.current_streak_days, 1);
    else
      v_next_daily := v_answered;
      v_next_limit := greatest(30, v_today_ad_limit);
      if v_profile.last_study_date is null then
        v_next_streak := greatest(1, coalesce(v_profile.current_streak_days, 1));
      elsif v_profile.last_study_date = v_today - 1 then
        v_next_streak := coalesce(v_profile.current_streak_days, 0) + 1;
      else
        v_next_streak := 1;
      end if;
    end if;

    update public.profiles set
      total_xp = v_next_xp,
      league_tier = case
        when v_next_xp >= 1000 then 'Müsteşar Ligi'
        when v_next_xp >= 500 then 'Altın Kadro'
        when v_next_xp >= 200 then 'Gümüş Kadro'
        else 'Bronz Kadro'
      end,
      daily_solved_count = v_next_daily,
      daily_free_limit = v_next_limit,
      current_streak_days = v_next_streak,
      longest_streak_days = greatest(coalesce(v_profile.longest_streak_days, 1), v_next_streak),
      last_study_date = v_today,
      updated_at = now()
    where id = v_uid
    returning * into v_profile;
  end if;

  if v_apply and v_answered >= 1 then
    update public.user_ad_state
    set
      first_active_date = coalesce(first_active_date, v_today),
      active_days = case
        when last_active_date is distinct from v_today then coalesce(active_days, 0) + 1
        else coalesce(active_days, 0)
      end,
      lapse_return_date = case
        when last_active_date is distinct from v_today
         and last_active_date is not null
         and (v_today - last_active_date) >= (v_lapse_days + 1)
          then v_today
        else lapse_return_date
      end,
      last_active_date = v_today,
      quizzes_today = coalesce(quizzes_today, 0) + 1,
      quizzes_since_last_interstitial = case
        when v_quiz_kind is not null
         and v_answered >= v_min_quiz_answered
         and v_interstitial_kinds ? v_quiz_kind
          then coalesce(quizzes_since_last_interstitial, 0) + 1
        else coalesce(quizzes_since_last_interstitial, 0)
      end,
      updated_at = now()
    where user_id = v_uid
    returning * into v_ad_state;
  end if;

  -- 5) Bu oturumun yarım test kaydını kapat
  delete from public.user_active_attempts
  where user_id = v_uid and attempt_id = v_session_id;

  return jsonb_build_object(
    'ok', true,
    'duplicate', false,
    'session_id', v_session_id,
    'earned_xp', v_xp,
    'profile', jsonb_build_object(
      'total_xp', coalesce(v_profile.total_xp, 0),
      'league_tier', coalesce(v_profile.league_tier, 'Bronz Kadro'),
      'daily_solved_count', coalesce(v_profile.daily_solved_count, 0),
      'daily_free_limit', coalesce(v_profile.daily_free_limit, 30),
      'current_streak_days', coalesce(v_profile.current_streak_days, 1),
      'longest_streak_days', coalesce(v_profile.longest_streak_days, 1),
      'last_study_date', v_profile.last_study_date
    ),
    'ad_state', to_jsonb(v_ad_state)
  );
end;
$$;

revoke all on function public.record_quiz_result(jsonb, jsonb) from public, anon;
grant execute on function public.record_quiz_result(jsonb, jsonb) to authenticated;

-- -----------------------------------------------------------------------------
-- 7. GET_SYNC_BUNDLE VE IMPORT_GUEST_PROGRESS GENİŞLETME
-- get_sync_bundle: ad_state (ad_state_for_today) ve ad_policy eklenir.
-- (ad_state_for_today gün dönümünde yazma yaptığı ve istemciye kapalı olduğu
--  için fonksiyon volatile + security definer olarak çalışır; tüm sorgular
--  doğrudan v_uid = auth.uid() ile kapsamlıdır.)
-- -----------------------------------------------------------------------------
create or replace function public.get_sync_bundle(
  p_scope text default null,
  p_since timestamptz default null
)
returns jsonb
language plpgsql
volatile
security definer
set search_path = ''
as $$
declare
  v_uid uuid := (select auth.uid());
  v_now timestamptz := now();
  v_since timestamptz := case when p_since is null then null else p_since - interval '30 seconds' end;
  v_profile public.profiles%rowtype;
  v_ad_state public.user_ad_state%rowtype;
  v_ad_policy jsonb;
  v_scope text;
  v_scopes text[];
  v_out jsonb;
  v_unchanged text[] := '{}';
  v_changed boolean;
begin
  if v_uid is null then
    raise exception 'Oturum açılmamış.' using errcode = '28000';
  end if;

  select * into v_profile from public.profiles p where p.id = v_uid;
  v_ad_state := public.ad_state_for_today(v_uid);
  v_ad_policy := public.ad_policy_config();

  v_scope := coalesce(
    nullif(trim(p_scope), ''),
    nullif(trim(v_profile.exam_selection->>'scopeKey'), ''),
    'lisans_gygk'
  );
  v_scopes := public.sync_equivalent_scopes(v_scope);

  v_out := jsonb_build_object(
    'server_time', v_now,
    'since', p_since,
    'scope', v_scope
  );

  -- profile
  if v_since is null or (v_profile.id is not null and v_profile.updated_at > v_since) then
    v_out := v_out || jsonb_build_object('profile', case when v_profile.id is null then null else
      jsonb_build_object(
        'display_name', v_profile.display_name,
        'total_xp', v_profile.total_xp,
        'league_tier', v_profile.league_tier,
        'current_streak_days', v_profile.current_streak_days,
        'longest_streak_days', v_profile.longest_streak_days,
        'daily_goal_questions', v_profile.daily_goal_questions,
        'daily_solved_count', v_profile.daily_solved_count,
        'daily_free_limit', v_profile.daily_free_limit,
        'last_study_date', v_profile.last_study_date,
        'target_exam', v_profile.target_exam,
        'exam_selection', v_profile.exam_selection,
        'sub_exam_branch', v_profile.sub_exam_branch,
        'study_pace', v_profile.study_pace,
        'target_kpss_score', v_profile.target_kpss_score,
        'focus_lesson', v_profile.focus_lesson,
        'has_active_study_program', v_profile.has_active_study_program,
        'is_pro', v_profile.is_pro,
        'updated_at', v_profile.updated_at
      ) end);
  else
    v_unchanged := array_append(v_unchanged, 'profile');
  end if;

  -- planner (planner_state + study_tasks)
  v_changed := v_since is null
    or (v_profile.id is not null and v_profile.updated_at > v_since)
    or exists (
      select 1 from public.study_tasks t where t.user_id = v_uid and t.updated_at > v_since
    );
  if v_changed then
    v_out := v_out || jsonb_build_object('planner', jsonb_build_object(
      'planner_state', coalesce(v_profile.planner_state, '{}'::jsonb),
      'study_tasks', coalesce((
        select jsonb_agg(to_jsonb(t) order by t.created_at)
        from (
          select id, title, lesson_tag, estimated_minutes, action_type, is_completed,
                 exam_scope, scheduled_date, created_at
          from public.study_tasks
          where user_id = v_uid
          order by created_at desc
          limit 200
        ) t
      ), '[]'::jsonb)
    ));
  else
    v_unchanged := array_append(v_unchanged, 'planner');
  end if;

  -- sessions
  v_changed := v_since is null or exists (
    select 1 from public.quiz_sessions s
    where s.user_id = v_uid and s.exam_scope = any(v_scopes) and s.updated_at > v_since
  );
  if v_changed then
    v_out := v_out || jsonb_build_object('sessions', coalesce((
      select jsonb_agg(to_jsonb(s) order by s.completed_at desc)
      from (
        select id, exam_scope, session_title, session_mode, lesson, topic,
               total_questions, correct_count, wrong_count, empty_count, net_score,
               earned_xp, duration_seconds, completed_at
        from public.quiz_sessions
        where user_id = v_uid and exam_scope = any(v_scopes)
        order by completed_at desc
        limit 50
      ) s
    ), '[]'::jsonb));
  else
    v_unchanged := array_append(v_unchanged, 'sessions');
  end if;

  -- mistakes
  v_changed := v_since is null or exists (
    select 1 from public.user_mistakes m
    where m.user_id = v_uid and m.exam_scope = any(v_scopes) and m.updated_at > v_since
  );
  if v_changed then
    v_out := v_out || jsonb_build_object('mistakes', jsonb_build_object(
      'open', coalesce((
        select jsonb_agg(to_jsonb(m) order by m.last_wrong_at desc)
        from (
          select question_id, exam_scope, lesson, topic, last_selected_answer,
                 review_box, next_review_at, box4_streak, wrong_count,
                 last_wrong_at, updated_at
          from public.user_mistakes
          where user_id = v_uid and exam_scope = any(v_scopes) and resolved_at is null
          order by last_wrong_at desc
          limit 300
        ) m
      ), '[]'::jsonb),
      'resolved', coalesce((
        select jsonb_agg(to_jsonb(m))
        from (
          select question_id, exam_scope, resolved_at
          from public.user_mistakes
          where user_id = v_uid and exam_scope = any(v_scopes)
            and resolved_at is not null
            and resolved_at > coalesce(v_since, v_now - interval '30 days')
          order by resolved_at desc
          limit 500
        ) m
      ), '[]'::jsonb)
    ));
  else
    v_unchanged := array_append(v_unchanged, 'mistakes');
  end if;

  -- flashcard_reviews
  v_changed := v_since is null or exists (
    select 1 from public.user_flashcard_reviews f
    where f.user_id = v_uid and f.exam_scope = any(v_scopes) and f.updated_at > v_since
  );
  if v_changed then
    v_out := v_out || jsonb_build_object('flashcard_reviews', coalesce((
      select jsonb_agg(to_jsonb(f))
      from (
        select card_id, exam_scope, review_box, next_review_at, last_reviewed_at,
               box4_streak, is_graduated, updated_at
        from public.user_flashcard_reviews
        where user_id = v_uid and exam_scope = any(v_scopes)
        limit 2000
      ) f
    ), '[]'::jsonb));
  else
    v_unchanged := array_append(v_unchanged, 'flashcard_reviews');
  end if;

  -- topic_lesson_progress
  v_changed := v_since is null or exists (
    select 1 from public.user_topic_lesson_progress t
    where t.user_id = v_uid and t.updated_at > v_since
  );
  if v_changed then
    v_out := v_out || jsonb_build_object('topic_lesson_progress', coalesce((
      select jsonb_agg(to_jsonb(t))
      from (
        select unit_id, exam_scope, completed_at, last_opened_at
        from public.user_topic_lesson_progress
        where user_id = v_uid
        limit 2000
      ) t
    ), '[]'::jsonb));
  else
    v_unchanged := array_append(v_unchanged, 'topic_lesson_progress');
  end if;

  -- mastery
  v_changed := v_since is null or exists (
    select 1 from public.user_topic_mastery m
    where m.user_id = v_uid and m.exam_scope = any(v_scopes) and m.updated_at > v_since
  );
  if v_changed then
    v_out := v_out || jsonb_build_object('mastery', coalesce((
      select jsonb_agg(to_jsonb(m) order by m.lesson, m.topic)
      from (
        select lesson, topic, exam_scope, total_solved, total_correct,
               total_time_seconds, mastery_percent, last_studied_at
        from public.user_topic_mastery
        where user_id = v_uid and exam_scope = any(v_scopes)
        limit 2000
      ) m
    ), '[]'::jsonb));
  else
    v_unchanged := array_append(v_unchanged, 'mastery');
  end if;

  -- active_attempt, ad_state ve ad_policy (her zaman)
  v_out := v_out || jsonb_build_object(
    'active_attempt', (
      select to_jsonb(a)
      from (
        select attempt_id, exam_scope, platform, title, session_mode, quiz_mode,
               question_ids, answers, confirmed, flagged, current_index,
               max_reached_index, duration_seconds, elapsed_seconds, context,
               started_at, updated_at
        from public.user_active_attempts
        where user_id = v_uid
      ) a
    ),
    'ad_state', to_jsonb(v_ad_state),
    'ad_policy', v_ad_policy
  );

  return v_out || jsonb_build_object('unchanged', to_jsonb(v_unchanged));
end;
$$;

revoke all on function public.get_sync_bundle(text, timestamptz) from public, anon;
grant execute on function public.get_sync_bundle(text, timestamptz) to authenticated;

-- import_guest_progress: payload'da ad_state varsa birleştirir
create or replace function public.import_guest_progress(p_payload jsonb)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_uid uuid := (select auth.uid());
  v_import_id uuid;
  v_existing public.guest_imports%rowtype;
  v_sessions jsonb;
  v_mistakes jsonb;
  v_cards jsonb;
  v_lessons jsonb;
  v_guest_ad jsonb;
  v_guest_first date;
  v_guest_last date;
  v_guest_active int;
  v_ad_state public.user_ad_state%rowtype;
  v_raw_xp int;
  v_recent_xp int;
  v_credit int;
  v_n_sessions int := 0;
  v_n_mistakes int := 0;
  v_n_cards int := 0;
  v_n_lessons int := 0;
  v_profile public.profiles%rowtype;
  v_result jsonb;
begin
  if v_uid is null then
    raise exception 'Oturum açılmamış.' using errcode = '28000';
  end if;
  if p_payload is null or jsonb_typeof(p_payload) <> 'object' then
    raise exception 'Geçersiz aktarım verisi.' using errcode = '22023';
  end if;
  if octet_length(p_payload::text) > 1048576 then
    raise exception 'Aktarım verisi çok büyük.' using errcode = '22023';
  end if;
  begin
    v_import_id := (p_payload->>'import_id')::uuid;
  exception when others then
    raise exception 'import_id geçerli bir uuid olmalı.' using errcode = '22023';
  end;
  if v_import_id is null then
    raise exception 'import_id zorunlu.' using errcode = '22023';
  end if;

  perform pg_advisory_xact_lock(hashtext('guest_import:' || v_uid::text));

  select * into v_existing from public.guest_imports g
  where g.user_id = v_uid and g.import_id = v_import_id;
  if found then
    return v_existing.result || jsonb_build_object('duplicate', true);
  end if;

  v_sessions := case when jsonb_typeof(p_payload->'sessions') = 'array' then p_payload->'sessions' else '[]'::jsonb end;
  v_mistakes := case when jsonb_typeof(p_payload->'mistakes') = 'array' then p_payload->'mistakes' else '[]'::jsonb end;
  v_cards := case when jsonb_typeof(p_payload->'flashcard_reviews') = 'array' then p_payload->'flashcard_reviews' else '[]'::jsonb end;
  v_lessons := case when jsonb_typeof(p_payload->'topic_lessons') = 'array' then p_payload->'topic_lessons' else '[]'::jsonb end;
  if jsonb_array_length(v_sessions) > 200
     or jsonb_array_length(v_mistakes) > 300
     or jsonb_array_length(v_cards) > 1000
     or jsonb_array_length(v_lessons) > 1000 then
    raise exception 'Aktarım sınırı aşıldı (oturum 200, yanlış 300, kart 1000, konu 1000).'
      using errcode = '22023';
  end if;

  -- 1) Oturumlar
  perform set_config('kadro.bulk_import', 'on', true);
  with src as (
    select
      case
        when (s->>'id') ~* '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$'
          then (s->>'id')::uuid
        else md5(v_uid::text || ':' || coalesce(nullif(s->>'id', ''),
                 coalesce(s->>'session_title', '') || '_' || coalesce(s->>'completed_at', '')))::uuid
      end as id,
      coalesce(nullif(trim(s->>'exam_scope'), ''), 'lisans_gygk') as exam_scope,
      left(coalesce(nullif(s->>'session_title', ''), 'Test'), 140) as session_title,
      left(coalesce(nullif(s->>'session_mode', ''), 'topic_quiz'), 40) as session_mode,
      left(coalesce(nullif(s->>'lesson', ''), 'Genel Kültür'), 80) as lesson,
      nullif(left(coalesce(s->>'topic', ''), 160), '') as topic,
      greatest(0, least(300, coalesce((s->>'total_questions')::int, 0))) as total,
      greatest(0, coalesce((s->>'correct_count')::int, 0)) as correct,
      greatest(0, coalesce((s->>'wrong_count')::int, 0)) as wrong,
      greatest(0, coalesce((s->>'empty_count')::int, 0)) as empty,
      (s->>'net_score')::numeric as net,
      greatest(0, least(86400, coalesce((s->>'duration_seconds')::int, 0))) as secs,
      least(now(), coalesce((s->>'completed_at')::timestamptz, now())) as completed_at
    from jsonb_array_elements(v_sessions) as s
  ), ins as (
    insert into public.quiz_sessions (
      id, user_id, exam_scope, session_title, session_mode, lesson, topic,
      total_questions, correct_count, wrong_count, empty_count, net_score,
      earned_xp, duration_seconds, completed_at
    )
    select distinct on (src.id)
      src.id, v_uid, src.exam_scope, src.session_title, src.session_mode, src.lesson,
      src.topic, src.total, src.correct, src.wrong, src.empty,
      round(coalesce(src.net, src.correct - src.wrong / 4.0), 2),
      least(1800, src.correct * 15 + src.wrong * 5),
      src.secs, src.completed_at
    from src
    where src.correct + src.wrong <= src.total
    on conflict (id) do nothing
    returning 1
  )
  select count(*) into v_n_sessions from ins;
  perform set_config('kadro.bulk_import', 'off', true);

  -- 2) Yanlışlar
  with src as (
    select distinct on (scope, qid)
      public.sync_canonical_scope(m->>'exam_scope') as scope,
      trim(m->>'question_id') as qid,
      left(coalesce(nullif(m->>'lesson', ''), 'Genel'), 80) as lesson,
      left(coalesce(nullif(m->>'topic', ''), 'Genel'), 160) as topic,
      left(m->>'selected_answer', 1000) as selected,
      greatest(1, least(4, coalesce((m->>'review_box')::int, 1))) as box,
      coalesce((m->>'next_review_at')::timestamptz, now()) as next_at,
      greatest(0, least(10, coalesce((m->>'box4_streak')::int, 0))) as streak,
      greatest(1, least(1000, coalesce((m->>'wrong_count')::int, 1))) as cnt,
      least(now(), coalesce((m->>'last_wrong_at')::timestamptz, now())) as wrong_at
    from jsonb_array_elements(v_mistakes) as m
    where char_length(trim(coalesce(m->>'question_id', ''))) between 1 and 120
    order by scope, qid, coalesce((m->>'last_wrong_at')::timestamptz, now()) desc
  ), up as (
    insert into public.user_mistakes as t (
      user_id, exam_scope, question_id, lesson, topic, last_selected_answer,
      review_box, next_review_at, box4_streak, wrong_count, last_wrong_at, resolved_at
    )
    select v_uid, scope, qid, lesson, topic, selected, box, next_at, streak, cnt, wrong_at, null
    from src
    on conflict (user_id, exam_scope, question_id) do update set
      wrong_count = least(100000, t.wrong_count + excluded.wrong_count),
      last_wrong_at = greatest(t.last_wrong_at, excluded.last_wrong_at),
      last_selected_answer = case when excluded.last_wrong_at > t.last_wrong_at
        then excluded.last_selected_answer else t.last_selected_answer end,
      resolved_at = case
        when t.resolved_at is not null and excluded.last_wrong_at > t.resolved_at then null
        else t.resolved_at end,
      review_box = case
        when t.resolved_at is not null then
          case when excluded.last_wrong_at > t.resolved_at then excluded.review_box else t.review_box end
        else least(t.review_box, excluded.review_box) end,
      next_review_at = case
        when t.resolved_at is not null then
          case when excluded.last_wrong_at > t.resolved_at then excluded.next_review_at else t.next_review_at end
        when excluded.review_box < t.review_box then excluded.next_review_at
        when excluded.review_box > t.review_box then t.next_review_at
        else least(t.next_review_at, excluded.next_review_at) end,
      box4_streak = case
        when t.resolved_at is not null then
          case when excluded.last_wrong_at > t.resolved_at then excluded.box4_streak else t.box4_streak end
        when excluded.review_box < t.review_box then excluded.box4_streak
        when excluded.review_box > t.review_box then t.box4_streak
        else least(t.box4_streak, excluded.box4_streak) end
    returning 1
  )
  select count(*) into v_n_mistakes from up;

  -- 3) Bilgi kartı tekrarları
  with src as (
    select distinct on (scope, card_id)
      coalesce(nullif(trim(c->>'exam_scope'), ''), 'lisans_gygk') as scope,
      left(trim(c->>'card_id'), 200) as card_id,
      greatest(1, least(4, coalesce((c->>'review_box')::int, 1))) as box,
      coalesce((c->>'next_review_at')::timestamptz, now()) as next_at,
      least(now(), (c->>'last_reviewed_at')::timestamptz) as reviewed_at,
      greatest(0, least(10, coalesce((c->>'box4_streak')::int, 0))) as streak,
      coalesce((c->>'is_graduated')::boolean, false) as graduated
    from jsonb_array_elements(v_cards) as c
    where char_length(trim(coalesce(c->>'card_id', ''))) > 0
    order by scope, card_id, (c->>'last_reviewed_at')::timestamptz desc nulls last
  ), up as (
    insert into public.user_flashcard_reviews as f (
      user_id, exam_scope, card_id, review_box, next_review_at, last_reviewed_at,
      box4_streak, is_graduated
    )
    select v_uid, scope, card_id, box, next_at, reviewed_at, streak, graduated from src
    on conflict (user_id, exam_scope, card_id) do update set
      review_box = excluded.review_box,
      next_review_at = excluded.next_review_at,
      last_reviewed_at = excluded.last_reviewed_at,
      box4_streak = excluded.box4_streak,
      is_graduated = excluded.is_graduated
    where coalesce(excluded.last_reviewed_at, '-infinity'::timestamptz)
        > coalesce(f.last_reviewed_at, '-infinity'::timestamptz)
    returning 1
  )
  select count(*) into v_n_cards from up;

  -- 4) Konu anlatımı ilerlemesi (yalnızca var olan bölümler)
  with src as (
    select distinct on (unit_id)
      trim(l->>'unit_id') as unit_id,
      coalesce(nullif(trim(l->>'exam_scope'), ''), 'lisans_gygk') as scope,
      least(now(), (l->>'completed_at')::timestamptz) as completed_at,
      least(now(), coalesce((l->>'last_opened_at')::timestamptz, (l->>'completed_at')::timestamptz, now())) as opened_at
    from jsonb_array_elements(v_lessons) as l
    where char_length(trim(coalesce(l->>'unit_id', ''))) > 0
    order by unit_id, (l->>'completed_at')::timestamptz asc nulls last
  ), up as (
    insert into public.user_topic_lesson_progress as p (
      user_id, unit_id, exam_scope, completed_at, last_opened_at
    )
    select v_uid, src.unit_id, src.scope, src.completed_at, src.opened_at
    from src
    where exists (select 1 from public.topic_lesson_units u where u.id = src.unit_id)
    on conflict (user_id, unit_id) do update set
      completed_at = least(p.completed_at, excluded.completed_at),
      last_opened_at = greatest(p.last_opened_at, excluded.last_opened_at)
    returning 1
  )
  select count(*) into v_n_lessons from up;

  -- 5) XP (24 saatte en fazla 1800)
  v_raw_xp := greatest(0, coalesce((p_payload->>'xp')::int, 0));
  select coalesce(sum(g.credited_xp), 0)::int into v_recent_xp
  from public.guest_imports g
  where g.user_id = v_uid and g.created_at > now() - interval '24 hours';
  v_credit := greatest(0, least(v_raw_xp, 1800 - v_recent_xp));

  select * into v_profile from public.profiles p where p.id = v_uid for update;
  if found and v_credit > 0 then
    update public.profiles set
      total_xp = coalesce(v_profile.total_xp, 0) + v_credit,
      league_tier = case
        when coalesce(v_profile.total_xp, 0) + v_credit >= 1000 then 'Müsteşar Ligi'
        when coalesce(v_profile.total_xp, 0) + v_credit >= 500 then 'Altın Kadro'
        when coalesce(v_profile.total_xp, 0) + v_credit >= 200 then 'Gümüş Kadro'
        else 'Bronz Kadro'
      end,
      updated_at = now()
    where id = v_uid
    returning * into v_profile;
  elsif not found then
    v_credit := 0;
  end if;

  -- 6) Misafir reklam durumu birleştirme (TASK-193 §8.3)
  v_ad_state := public.ad_state_for_today(v_uid);
  v_guest_ad := p_payload->'ad_state';
  if v_guest_ad is not null and jsonb_typeof(v_guest_ad) = 'object' then
    begin
      v_guest_first := nullif(trim(v_guest_ad->>'first_active_date'), '')::date;
    exception when others then
      v_guest_first := null;
    end;
    begin
      v_guest_last := nullif(trim(v_guest_ad->>'last_active_date'), '')::date;
    exception when others then
      v_guest_last := null;
    end;
    v_guest_active := greatest(0, least(10000, coalesce((v_guest_ad->>'active_days')::int, 0)));

    update public.user_ad_state
    set
      first_active_date = least(first_active_date, v_guest_first),
      active_days = greatest(coalesce(active_days, 0), v_guest_active),
      last_active_date = greatest(last_active_date, v_guest_last),
      updated_at = now()
    where user_id = v_uid
    returning * into v_ad_state;
  end if;

  v_result := jsonb_build_object(
    'ok', true,
    'duplicate', false,
    'import_id', v_import_id,
    'imported_sessions', v_n_sessions,
    'imported_mistakes', v_n_mistakes,
    'imported_flashcard_reviews', v_n_cards,
    'imported_topic_lessons', v_n_lessons,
    'credited_xp', v_credit,
    'profile', jsonb_build_object(
      'total_xp', coalesce(v_profile.total_xp, 0),
      'league_tier', coalesce(v_profile.league_tier, 'Bronz Kadro')
    ),
    'ad_state', to_jsonb(v_ad_state)
  );

  insert into public.guest_imports (user_id, import_id, credited_xp, result)
  values (v_uid, v_import_id, v_credit, v_result);

  return v_result;
end;
$$;

revoke all on function public.import_guest_progress(jsonb) from public, anon;
grant execute on function public.import_guest_progress(jsonb) to authenticated;

-- -----------------------------------------------------------------------------
-- 8. PROFILES.DAILY_FREE_LIMIT KORUMASI
-- İstemci daily_free_limit'i ARTIRAMAZ (artış sessizce eski değere döner);
-- azaltma serbesttir. SECURITY DEFINER RPC'ler postgres rolüyle çalıştığı için
-- ödül ve hoş geldin hediyesi artışları etkilenmez.
-- -----------------------------------------------------------------------------
create or replace function public.prevent_daily_free_limit_tampering()
returns trigger
language plpgsql
-- SECURITY INVOKER zorunlu: definer olursa current_user hep 'postgres' olur ve
-- kontrol hiç çalışmaz (düzeltme: 22_task193_limit_trigger_fix.sql).
security invoker
set search_path = ''
as $$
begin
  if (current_user not in ('service_role', 'postgres')) then
    if coalesce(new.daily_free_limit, 30) > coalesce(old.daily_free_limit, 30) then
      new.daily_free_limit := old.daily_free_limit;
    end if;
  end if;

  return new;
end;
$$;

drop trigger if exists trg_prevent_daily_free_limit_tampering on public.profiles;
create trigger trg_prevent_daily_free_limit_tampering
  before update on public.profiles
  for each row
  execute function public.prevent_daily_free_limit_tampering();

-- -----------------------------------------------------------------------------
-- 9. GERİ DOLDURMA (Var olan profiller için quiz_sessions geçmişinden)
-- En az 1 cevaplı oturumların Türkiye günlerine göre first_active_date,
-- active_days ve last_active_date hesaplanır.
-- -----------------------------------------------------------------------------
with session_days as (
  select
    s.user_id,
    min((s.completed_at at time zone 'Europe/Istanbul')::date) as first_active_date,
    count(distinct (s.completed_at at time zone 'Europe/Istanbul')::date)::int as active_days,
    max((s.completed_at at time zone 'Europe/Istanbul')::date) as last_active_date
  from public.quiz_sessions s
  where coalesce(s.correct_count, 0) + coalesce(s.wrong_count, 0) >= 1
  group by s.user_id
)
insert into public.user_ad_state (
  user_id,
  first_active_date,
  active_days,
  last_active_date,
  ad_day,
  updated_at
)
select
  p.id,
  sd.first_active_date,
  coalesce(sd.active_days, 0),
  sd.last_active_date,
  (now() at time zone 'Europe/Istanbul')::date,
  now()
from public.profiles p
left join session_days sd on sd.user_id = p.id
on conflict (user_id) do nothing;

commit;

-- =============================================================================
-- DOĞRULAMA SORGULARI (Çalıştırılmaz; SQL Editor'de elle kontrol içindir)
-- =============================================================================
-- 1) Yardımcı fonksiyonlar istemciye kapalı, yeni RPC'ler yalnızca authenticated'a açık mı?
-- select
--   has_function_privilege('authenticated', 'public.ad_state_for_today(uuid)', 'execute') as helper_auth, -- false
--   has_function_privilege('authenticated', 'public.ad_today_free_limit(public.user_ad_state,jsonb)', 'execute') as limit_auth, -- false
--   has_function_privilege('anon', 'public.claim_welcome_gift(uuid,text)', 'execute') as gift_anon, -- false
--   has_function_privilege('authenticated', 'public.claim_welcome_gift(uuid,text)', 'execute') as gift_auth, -- true
--   has_function_privilege('authenticated', 'public.claim_ad_reward(uuid,text)', 'execute') as reward_auth, -- true
--   has_function_privilege('authenticated', 'public.record_interstitial(uuid,text)', 'execute') as inter_auth; -- true
--
-- 2) Gece temizlik işi zamanlandı mı?
-- select jobid, jobname, schedule, command from cron.job where jobname = 'purge-ad-reward-events';
--
-- 3) app_config.ad_policy ve user_ad_state geri doldurma kontrolü:
-- select id, ad_policy->>'version' as ver, ad_policy->>'interstitials_enabled' as inter_on from public.app_config;
-- select count(*) as ad_state_rows, count(first_active_date) as active_users from public.user_ad_state;
-- =============================================================================
