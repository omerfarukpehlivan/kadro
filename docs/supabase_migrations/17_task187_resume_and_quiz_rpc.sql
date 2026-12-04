-- =============================================================================
-- Sınavist (iç ad: Kadro) — Senkron Faz 1: Yarım Test Kaydı & Tek RPC ile Test Sonucu
-- Dosya: docs/supabase_migrations/17_task187_resume_and_quiz_rpc.sql
-- Görev: TASK-187 (Ortak Sözleşme)
--
-- Ne Yapar?
--   1. public.user_active_attempts: kullanıcı başına TEK satırlık "yarım kalan test"
--      kaydı (soru id'leri, cevaplar, işaretler, geçen süre). Telefonda başlanan test
--      tablette, webde veya yeniden kurulumdan sonra kaldığı sorudan devam eder.
--   2. public.record_quiz_result(p_session jsonb, p_attempts jsonb): test sonucunu
--      tek transaction'da kaydeder:
--        - quiz_sessions satırı (id istemcide üretilir → tekrar gönderim güvenli),
--        - question_attempt_logs (session_id + geçerli question_id ile),
--        - user_topic_mastery artırımı (konu bazında, boş cevaplar hariç),
--        - profiles: XP (+doğru×15 +yanlış×5, en fazla 1800), lig, günlük sayaç,
--          seri, en uzun seri, son çalışma tarihi (Türkiye tarihi),
--        - aynı id'li yarım test kaydını siler.
--      Aynı oturum id'si ikinci kez gelirse hiçbir şeyi tekrar uygulamaz
--      (duplicate=true döner) → mobil çevrimdışı kuyruğu güvenle yeniden dener.
--   3. quiz_sessions hız limiti 60 sn'de 2 → 10 (kısa oyunlar art arda bitebilsin).
--
-- Nasıl Çalıştırılır?
--   Supabase Dashboard -> SQL Editor -> New Query; tüm dosyayı yapıştırıp postgres
--   rolüyle RUN. Dosya idempotenttir (tekrar çalıştırılabilir).
--   Ön koşul: 16_task186_sync_hardening.sql çalıştırılmış olmalı.
--
-- Geri Alma (Rollback) Notu:
--   drop function if exists public.record_quiz_result(jsonb, jsonb);
--   drop table if exists public.user_active_attempts;
--   Hız limitini eski haline almak için trg_rate_limit_quiz_sessions içindeki 10'u
--   2 yapıp fonksiyonu yeniden oluşturun. İstemciler RPC yoksa eski doğrudan
--   insert yoluna düşer (mobil ve web kodunda geri dönüş vardır).
-- =============================================================================

begin;

-- -----------------------------------------------------------------------------
-- 1. YARIM KALAN TEST (user_active_attempts)
-- Kullanıcı başına tek satır: yeni bir teste başlanınca eskisinin üzerine yazılır.
-- answers: {"<soru sırası>": <şık indeksi>}  (0 tabanlı, soru dizisindeki sıraya göre)
-- confirmed: öğrenme modunda onaylanmış (çözümü görülmüş) soru sıraları.
-- -----------------------------------------------------------------------------
create table if not exists public.user_active_attempts (
  user_id uuid primary key references auth.users(id) on delete cascade,
  attempt_id uuid not null,
  exam_scope text not null default 'lisans_gk'
    constraint chk_active_attempt_scope check (char_length(trim(exam_scope)) between 1 and 80),
  platform text not null default 'mobile'
    constraint chk_active_attempt_platform check (platform in ('mobile', 'web')),
  title text not null
    constraint chk_active_attempt_title check (char_length(title) between 1 and 200),
  session_mode text not null default 'topic_quiz'
    constraint chk_active_attempt_session_mode check (char_length(session_mode) between 1 and 40),
  quiz_mode text not null default 'learning'
    constraint chk_active_attempt_quiz_mode check (quiz_mode in ('learning', 'exam')),
  question_ids text[] not null
    constraint chk_active_attempt_question_ids check (cardinality(question_ids) between 1 and 300),
  answers jsonb not null default '{}'::jsonb
    constraint chk_active_attempt_answers check (
      jsonb_typeof(answers) = 'object' and octet_length(answers::text) <= 16384
    ),
  confirmed int[] not null default '{}',
  flagged int[] not null default '{}',
  current_index int not null default 0
    constraint chk_active_attempt_current_index check (current_index >= 0),
  max_reached_index int not null default 0
    constraint chk_active_attempt_max_index check (max_reached_index >= 0),
  duration_seconds int null
    constraint chk_active_attempt_duration check (duration_seconds is null or duration_seconds between 0 and 43200),
  elapsed_seconds int not null default 0
    constraint chk_active_attempt_elapsed check (elapsed_seconds between 0 and 86400),
  context jsonb not null default '{}'::jsonb
    constraint chk_active_attempt_context check (
      jsonb_typeof(context) = 'object' and octet_length(context::text) <= 4096
    ),
  started_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.user_active_attempts enable row level security;

drop policy if exists "Kullanıcılar kendi yarım testini yönetebilir" on public.user_active_attempts;
create policy "Kullanıcılar kendi yarım testini yönetebilir"
  on public.user_active_attempts
  for all
  to authenticated
  using (user_id = (select auth.uid()))
  with check (user_id = (select auth.uid()));

-- -----------------------------------------------------------------------------
-- 2. OTURUM HIZ LİMİTİ: 60 sn'de 2 → 10
-- -----------------------------------------------------------------------------
create or replace function public.trg_rate_limit_quiz_sessions()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
declare
  v_key text;
  v_allowed boolean;
begin
  v_key := coalesce(auth.uid()::text, new.user_id::text);
  if v_key is not null then
    v_allowed := public.check_rate_limit(v_key, 'save_quiz_session', 10, 60);
    if not v_allowed then
      raise exception 'Güvenlik Kalkanı: Sınav oturumu kaydetme hız limiti aşıldı. Lütfen bekleyin.'
        using errcode = 'P0001';
    end if;
  end if;
  return new;
end;
$$;

-- -----------------------------------------------------------------------------
-- 3. TEK RPC İLE TEST SONUCU (record_quiz_result)
-- p_session alanları: id (uuid, zorunlu), exam_scope, session_title, session_mode,
--   lesson, topic, total_questions, correct_count, wrong_count, empty_count,
--   net_score, duration_seconds, completed_at, apply_profile (varsayılan true;
--   false ise profil XP/sayaç güncellenmez — XP'yi zaten cevap başına yazan
--   mobil mini oyunlar için)
-- p_attempts: [{question_id, question_text, lesson, topic, is_correct, is_empty,
--   selected_answer, correct_answer, time_spent_seconds}]
-- Dönüş: {ok, duplicate, session_id, earned_xp, profile:{...}}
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
  v_total int;
  v_correct int;
  v_wrong int;
  v_empty int;
  v_answered int;
  v_xp int;
  v_inserted int;
  v_today date := (now() at time zone 'Europe/Istanbul')::date;
  v_profile public.profiles%rowtype;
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
      )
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
      -- CASE ile kısa devre: geçersiz id'ler (yerel JSON soruları) uuid'e çevrilmeye çalışılmaz
      when (a->>'question_id') ~* '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$'
        then (a->>'question_id')::uuid
    end;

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

  -- 4) Profil: XP, lig, günlük sayaç, kota, seri (Türkiye tarihi)
  select * into v_profile from public.profiles p where p.id = v_uid for update;
  if found and v_apply then
    v_next_xp := coalesce(v_profile.total_xp, 0) + v_xp;
    if v_profile.last_study_date = v_today then
      v_next_daily := coalesce(v_profile.daily_solved_count, 0) + v_answered;
      v_next_limit := greatest(30, coalesce(v_profile.daily_free_limit, 30));
      v_next_streak := coalesce(v_profile.current_streak_days, 1);
    else
      v_next_daily := v_answered;
      v_next_limit := 30;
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
    )
  );
end;
$$;

revoke all on function public.record_quiz_result(jsonb, jsonb) from public, anon;
grant execute on function public.record_quiz_result(jsonb, jsonb) to authenticated;

commit;

-- -----------------------------------------------------------------------------
-- DOĞRULAMA (isteğe bağlı, salt okuma)
-- select has_function_privilege('anon', 'public.record_quiz_result(jsonb,jsonb)', 'execute');      -- false
-- select has_function_privilege('authenticated', 'public.record_quiz_result(jsonb,jsonb)', 'execute'); -- true
-- select count(*) from public.user_active_attempts;
-- -----------------------------------------------------------------------------
