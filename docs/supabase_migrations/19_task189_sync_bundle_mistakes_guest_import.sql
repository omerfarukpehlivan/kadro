-- =============================================================================
-- Sınavist (iç ad: Kadro) — Senkron Faz 2: Açılış Paketi, Yanlış Defteri Tablosu
--                           & Misafir Verisinin Hesaba Aktarılması
-- Dosya: docs/supabase_migrations/19_task189_sync_bundle_mistakes_guest_import.sql
-- Görev: TASK-189 (Ortak Sözleşme)
--
-- Ne Yapar?
--   1. Değişiklik izleme: quiz_sessions, study_tasks, user_topic_mastery ve
--      user_topic_lesson_progress tablolarına updated_at kolonu; bu tablolar ile
--      profiles, user_flashcard_reviews, user_active_attempts ve user_mistakes için
--      updated_at'i sunucu saatine sabitleyen ortak tetikleyici (istemci saati
--      kaymış olsa bile "since" karşılaştırması doğru çalışır). study_tasks
--      silinince profiles.updated_at da tazelenir (plan bölümü yeniden gönderilir).
--   2. public.user_mistakes: yanlış defteri ve Leitner durumu soru başına TEK satır
--      (PK: user_id, exam_scope, question_id). question_id metindir: bulut soruları
--      uuid, mobilin yerel JSON soruları "cografya_001" gibi kimlik taşır.
--      exam_scope B Grubu eşdeğerlerinde kanonik hale getirilir (lisans_gk → lisans_gygk)
--      ki aynı soru iki kapsamda iki satır olmasın. Mevcut question_attempt_logs
--      kayıtlarından geri doldurulur (backfill).
--   3. public.record_quiz_result: yanlış/boş cevapları user_mistakes'e de upsert eder
--      (wrong_count +1, Kutu 1'e döner, çözüldüyse yeniden açılır).
--   4. public.get_sync_bundle(p_scope, p_since): açılıştaki 8–12 sıralı isteği tek
--      JSON'a indirir. p_since verilirse o andan beri değişmeyen bölümler pakette
--      YER ALMAZ (anahtar yok, adı "unchanged" dizisinde). Ayrıntı: aşağıdaki bölüm 4
--      ve docs/parity_fixtures/sync_bundle.json.
--   5. public.import_guest_progress(p_payload): misafirken biriken oturum, yanlış,
--      bilgi kartı tekrarı, konu anlatımı ilerlemesi ve XP'yi tek transaction'da
--      hesaba aktarır. import_id ile idempotent; XP 24 saatte en fazla 1800.
--      Ayrıntı: bölüm 5 ve docs/parity_fixtures/guest_import.json.
--
-- Nasıl Çalıştırılır?
--   Supabase Dashboard -> SQL Editor -> New Query; tüm dosyayı yapıştırıp postgres
--   rolüyle RUN. Dosya idempotenttir (tekrar çalıştırılabilir).
--   Ön koşul: 17_task187_resume_and_quiz_rpc.sql çalıştırılmış olmalı.
--
-- Geri Alma (Rollback) Notu:
--   drop function if exists public.import_guest_progress(jsonb);
--   drop function if exists public.get_sync_bundle(text, timestamptz);
--   drop table if exists public.guest_imports;
--   drop table if exists public.user_mistakes;
--   record_quiz_result'ı 17_task187 dosyasındaki haliyle yeniden oluşturun.
--   Eklenen updated_at kolonları ve tetikleyiciler zararsızdır; bırakılabilir.
--   İstemciler RPC/tablo yoksa eski yollara düşer (sıralı istekler, log tablosu).
-- =============================================================================

begin;

-- -----------------------------------------------------------------------------
-- 0. YARDIMCILAR
-- -----------------------------------------------------------------------------

-- B Grubu eşdeğer kapsamları: "<düzey>_gk" ≡ "<düzey>_gygk" (web getEquivalentExamScopes,
-- mobil MistakeRepository._equivalentScopesFor ile aynı kural).
create or replace function public.sync_equivalent_scopes(p_scope text)
returns text[]
language sql
immutable
set search_path = ''
as $$
  select case
    when p_scope ~ '^(lisans|onlisans|ortaogretim)_gygk$'
      then array[p_scope, regexp_replace(p_scope, '_gygk$', '_gk')]
    when p_scope ~ '^(lisans|onlisans|ortaogretim)_gk$'
      then array[p_scope, regexp_replace(p_scope, '_gk$', '_gygk')]
    else array[p_scope]
  end;
$$;

-- Kanonik kapsam: eşdeğer çiftte "_gygk" biçimi.
create or replace function public.sync_canonical_scope(p_scope text)
returns text
language sql
immutable
set search_path = ''
as $$
  select case
    when p_scope ~ '^(lisans|onlisans|ortaogretim)_gk$'
      then regexp_replace(p_scope, '_gk$', '_gygk')
    else coalesce(nullif(trim(p_scope), ''), 'lisans_gygk')
  end;
$$;

-- updated_at'i her yazımda sunucu saatine sabitler.
create or replace function public.trg_touch_updated_at()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  new.updated_at := now();
  return new;
end;
$$;

-- -----------------------------------------------------------------------------
-- 1. DEĞİŞİKLİK İZLEME KOLONLARI & TETİKLEYİCİLER
-- -----------------------------------------------------------------------------
alter table public.quiz_sessions add column if not exists updated_at timestamptz not null default now();
alter table public.study_tasks add column if not exists updated_at timestamptz not null default now();
alter table public.user_topic_mastery add column if not exists updated_at timestamptz not null default now();
alter table public.user_topic_lesson_progress add column if not exists updated_at timestamptz not null default now();

drop trigger if exists trg_touch_updated_at on public.profiles;
create trigger trg_touch_updated_at before insert or update on public.profiles
  for each row execute procedure public.trg_touch_updated_at();
drop trigger if exists trg_touch_updated_at on public.quiz_sessions;
create trigger trg_touch_updated_at before insert or update on public.quiz_sessions
  for each row execute procedure public.trg_touch_updated_at();
drop trigger if exists trg_touch_updated_at on public.study_tasks;
create trigger trg_touch_updated_at before insert or update on public.study_tasks
  for each row execute procedure public.trg_touch_updated_at();
drop trigger if exists trg_touch_updated_at on public.user_topic_mastery;
create trigger trg_touch_updated_at before insert or update on public.user_topic_mastery
  for each row execute procedure public.trg_touch_updated_at();
drop trigger if exists trg_touch_updated_at on public.user_topic_lesson_progress;
create trigger trg_touch_updated_at before insert or update on public.user_topic_lesson_progress
  for each row execute procedure public.trg_touch_updated_at();
drop trigger if exists trg_touch_updated_at on public.user_flashcard_reviews;
create trigger trg_touch_updated_at before insert or update on public.user_flashcard_reviews
  for each row execute procedure public.trg_touch_updated_at();
drop trigger if exists trg_touch_updated_at on public.user_active_attempts;
create trigger trg_touch_updated_at before insert or update on public.user_active_attempts
  for each row execute procedure public.trg_touch_updated_at();

-- Görev silinince plan bölümü değişmiş sayılsın diye profili tazele.
create or replace function public.trg_touch_profile_on_task_delete()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  update public.profiles set updated_at = now() where id = old.user_id;
  return old;
end;
$$;

drop trigger if exists trg_touch_profile_on_task_delete on public.study_tasks;
create trigger trg_touch_profile_on_task_delete after delete on public.study_tasks
  for each row execute procedure public.trg_touch_profile_on_task_delete();

create index if not exists idx_quiz_sessions_user_updated
  on public.quiz_sessions (user_id, updated_at desc);
create index if not exists idx_quiz_sessions_user_completed
  on public.quiz_sessions (user_id, completed_at desc);

-- -----------------------------------------------------------------------------
-- 2. YANLIŞ DEFTERİ (user_mistakes)
-- -----------------------------------------------------------------------------
create table if not exists public.user_mistakes (
  user_id uuid not null references auth.users(id) on delete cascade,
  exam_scope text not null
    constraint chk_user_mistakes_scope check (char_length(trim(exam_scope)) between 1 and 80),
  question_id text not null
    constraint chk_user_mistakes_question_id check (char_length(trim(question_id)) between 1 and 120),
  lesson text not null default 'Genel'
    constraint chk_user_mistakes_lesson check (char_length(lesson) <= 80),
  topic text not null default 'Genel'
    constraint chk_user_mistakes_topic check (char_length(topic) <= 160),
  last_selected_answer text null
    constraint chk_user_mistakes_selected check (last_selected_answer is null or char_length(last_selected_answer) <= 1000),
  review_box int not null default 1
    constraint chk_user_mistakes_box check (review_box between 1 and 4),
  next_review_at timestamptz not null default now(),
  box4_streak int not null default 0
    constraint chk_user_mistakes_streak check (box4_streak between 0 and 10),
  wrong_count int not null default 1
    constraint chk_user_mistakes_wrong_count check (wrong_count between 0 and 100000),
  last_wrong_at timestamptz not null default now(),
  resolved_at timestamptz null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  primary key (user_id, exam_scope, question_id)
);

create index if not exists idx_user_mistakes_open
  on public.user_mistakes (user_id, exam_scope, next_review_at)
  where resolved_at is null;
create index if not exists idx_user_mistakes_updated
  on public.user_mistakes (user_id, updated_at desc);

alter table public.user_mistakes enable row level security;
grant select, insert, update, delete on public.user_mistakes to authenticated;
revoke all on public.user_mistakes from anon;

drop policy if exists "Kullanıcılar kendi yanlış defterini yönetebilir" on public.user_mistakes;
create policy "Kullanıcılar kendi yanlış defterini yönetebilir"
  on public.user_mistakes
  for all
  to authenticated
  using (user_id = (select auth.uid()))
  with check (user_id = (select auth.uid()));

-- Kapsamı kanonikleştir + updated_at'i sabitle (ON CONFLICT hedefi de kanonik kapsamla eşleşir).
create or replace function public.trg_user_mistakes_normalize()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  new.exam_scope := public.sync_canonical_scope(new.exam_scope);
  new.question_id := trim(new.question_id);
  new.updated_at := now();
  return new;
end;
$$;

drop trigger if exists trg_user_mistakes_normalize on public.user_mistakes;
create trigger trg_user_mistakes_normalize before insert or update on public.user_mistakes
  for each row execute procedure public.trg_user_mistakes_normalize();

-- Geri doldurma: question_id'si olan yanlış/boş loglardan soru başına tek satır.
-- Leitner alanları ve çözüm durumu en son log satırından alınır. question_id'si
-- olmayan (yalnız metinli) eski loglar anahtarlanamadığı için taşınmaz.
insert into public.user_mistakes (
  user_id, exam_scope, question_id, lesson, topic, last_selected_answer,
  review_box, next_review_at, box4_streak, wrong_count, last_wrong_at, resolved_at
)
select
  l.user_id,
  public.sync_canonical_scope(l.exam_scope),
  l.question_id::text,
  left(l.lesson, 80),
  left(l.topic, 160),
  left(l.selected_answer, 1000),
  l.review_box,
  l.next_review_at,
  l.box4_streak,
  agg.wrong_count,
  agg.last_wrong_at,
  case when l.is_resolved_in_mistakes then agg.last_wrong_at end
from (
  select
    user_id,
    public.sync_canonical_scope(exam_scope) as scope,
    question_id,
    count(*)::int as wrong_count,
    max(attempted_at) as last_wrong_at
  from public.question_attempt_logs
  where is_correct = false and question_id is not null
  group by 1, 2, 3
) as agg
join lateral (
  select *
  from public.question_attempt_logs x
  where x.user_id = agg.user_id
    and x.question_id = agg.question_id
    and public.sync_canonical_scope(x.exam_scope) = agg.scope
    and x.is_correct = false
  order by x.attempted_at desc
  limit 1
) as l on true
where exists (select 1 from auth.users u where u.id = agg.user_id)
on conflict (user_id, exam_scope, question_id) do nothing;

-- -----------------------------------------------------------------------------
-- 3. record_quiz_result: yanlışları user_mistakes'e de yaz
-- (17_task187 sürümünün aynısı + 2b adımı)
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

  -- 2b) Yanlış defteri (TASK-189): yanlış ve boş cevaplar soru başına tek satır.
  -- Yeni yanlış → Kutu 1, bugün tekrar; daha önce çözülmüş soru yeniden açılır.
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

-- -----------------------------------------------------------------------------
-- 4. AÇILIŞ PAKETİ (get_sync_bundle)
--
-- p_scope : aktif sınav kapsamı (boşsa profiles.exam_selection.scopeKey, o da
--           yoksa 'lisans_gygk'). Kapsamlı bölümler eşdeğer kapsamları da okur.
-- p_since : istemcinin bir önceki paketteki server_time değeri. null → tam paket.
--           Kayıt gecikmelerine karşı 30 sn geriye örtüşmeli karşılaştırılır.
--
-- Dönüş: {server_time, since, scope, unchanged:[...], <bölümler>}
--   profile            — profil (planner_state hariç)              [değişim: profiles.updated_at]
--   planner            — {planner_state, study_tasks:[...]}        [profiles.updated_at, study_tasks.updated_at]
--   sessions           — kapsamdaki son 50 oturum                   [quiz_sessions.updated_at]
--   mistakes           — {open:[...≤300], resolved:[...]}          [user_mistakes.updated_at]
--                        resolved: resolved_at > since (since yoksa son 30 gün)
--   flashcard_reviews  — kapsamdaki kart tekrarları                [user_flashcard_reviews.updated_at]
--   topic_lesson_progress — tüm konu anlatımı ilerlemesi           [user_topic_lesson_progress.updated_at]
--   mastery            — kapsamdaki konu ustalık satırları         [user_topic_mastery.updated_at]
--   active_attempt     — yarım test (yoksa null); HER ZAMAN döner (silinme de görülsün)
-- Değişmeyen bölümün anahtarı pakette yoktur; adı "unchanged" dizisindedir.
-- -----------------------------------------------------------------------------
create or replace function public.get_sync_bundle(
  p_scope text default null,
  p_since timestamptz default null
)
returns jsonb
language plpgsql
stable
security invoker
set search_path = ''
as $$
declare
  v_uid uuid := (select auth.uid());
  v_now timestamptz := now();
  v_since timestamptz := case when p_since is null then null else p_since - interval '30 seconds' end;
  v_profile public.profiles%rowtype;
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

  -- active_attempt (her zaman)
  v_out := v_out || jsonb_build_object('active_attempt', (
    select to_jsonb(a)
    from (
      select attempt_id, exam_scope, platform, title, session_mode, quiz_mode,
             question_ids, answers, confirmed, flagged, current_index,
             max_reached_index, duration_seconds, elapsed_seconds, context,
             started_at, updated_at
      from public.user_active_attempts
      where user_id = v_uid
    ) a
  ));

  return v_out || jsonb_build_object('unchanged', to_jsonb(v_unchanged));
end;
$$;

revoke all on function public.get_sync_bundle(text, timestamptz) from public, anon;
grant execute on function public.get_sync_bundle(text, timestamptz) to authenticated;

-- -----------------------------------------------------------------------------
-- 5. MİSAFİR VERİSİNİN HESABA AKTARILMASI (import_guest_progress)
--
-- p_payload: {
--   import_id: uuid (zorunlu; aynı id ikinci kez gelirse ilk sonuç döner),
--   xp: int,
--   sessions: [{id, exam_scope, session_title, session_mode, lesson, topic,
--               total_questions, correct_count, wrong_count, empty_count,
--               net_score, duration_seconds, completed_at}]          (≤ 200)
--   mistakes: [{question_id, exam_scope, lesson, topic, selected_answer,
--               review_box, next_review_at, box4_streak, wrong_count,
--               last_wrong_at}]                                         (≤ 300)
--   flashcard_reviews: [{card_id, exam_scope, review_box, next_review_at,
--               last_reviewed_at, box4_streak, is_graduated}]           (≤ 1000)
--   topic_lessons: [{unit_id, exam_scope, completed_at, last_opened_at}] (≤ 1000)
-- }
-- Birleştirme kuralları (docs/parity_fixtures/guest_import.json):
--   oturum  : id uuid ise aynen, değilse md5(user_id || ':' || id) → uuid; var olan
--             id atlanır. earned_xp sunucuda doğru×15 + yanlış×5 (≤1800) hesaplanır.
--   yanlış  : yoksa eklenir. Varsa wrong_count toplanır, last_wrong_at büyük olan;
--             hesapta çözülmüş ve misafir yanlışı çözümden SONRA ise yeniden açılır
--             (misafirin Leitner durumu); çözülmüş ve misafir yanlışı daha eskiyse
--             çözülmüş kalır; ikisi de açıksa küçük kutu kazanır (kutu, vade ve seri
--             o kayıttan; kutular eşitse erken vade ve küçük seri).
--   kart    : last_reviewed_at'i daha yeni olan kayıt kazanır (null en eski).
--   konu    : completed_at en erken dolu değer, last_opened_at en geç değer.
--   XP      : min(xp, 1800 − son 24 saatte aktarılan XP), en az 0.
-- -----------------------------------------------------------------------------
create table if not exists public.guest_imports (
  user_id uuid not null references auth.users(id) on delete cascade,
  import_id uuid not null,
  credited_xp int not null default 0,
  result jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  primary key (user_id, import_id)
);

alter table public.guest_imports enable row level security;

drop policy if exists "Kullanıcılar kendi misafir aktarımlarını görebilir" on public.guest_imports;
create policy "Kullanıcılar kendi misafir aktarımlarını görebilir"
  on public.guest_imports
  for select
  to authenticated
  using (user_id = (select auth.uid()));

revoke all on public.guest_imports from anon, authenticated;
grant select on public.guest_imports to authenticated;

-- Toplu aktarımda oturum hız limiti atlanır (yalnızca bu RPC işlem içinde açar;
-- PostgREST istemcileri bu ayarı değiştiremez).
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
  if coalesce(current_setting('kadro.bulk_import', true), '') = 'on' then
    return new;
  end if;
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

  -- Aynı kullanıcıda eşzamanlı iki aktarımı sıraya koy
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
    )
  );

  insert into public.guest_imports (user_id, import_id, credited_xp, result)
  values (v_uid, v_import_id, v_credit, v_result);

  return v_result;
end;
$$;

revoke all on function public.import_guest_progress(jsonb) from public, anon;
grant execute on function public.import_guest_progress(jsonb) to authenticated;

commit;

-- -----------------------------------------------------------------------------
-- DOĞRULAMA (isteğe bağlı, salt okuma)
-- select has_function_privilege('anon', 'public.get_sync_bundle(text,timestamptz)', 'execute');      -- false
-- select has_function_privilege('authenticated', 'public.import_guest_progress(jsonb)', 'execute');  -- true
-- select count(*) from public.user_mistakes;                         -- backfill satır sayısı
-- select count(*) from public.user_mistakes where resolved_at is null;
-- -----------------------------------------------------------------------------
