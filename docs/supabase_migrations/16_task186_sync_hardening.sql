-- =============================================================================
-- Sınavist (iç ad: Kadro) — Senkron Faz 0: Güvenlik, XP Kilidi & Plan Taşıma
-- Dosya: docs/supabase_migrations/16_task186_sync_hardening.sql
-- Görev: TASK-186 (İstem 1 — Ortak Sözleşme)
--
-- Ne Yapar?
--   1. Herkese açık SECURITY DEFINER fonksiyonların (purge_expired_attempt_logs
--      ve check_rate_limit) PUBLIC / anon / authenticated çalıştırma yetkilerini
--      kapatır.
--   2. quiz_sessions üzerindeki anlık %5 olasılıklı temizlik tetikleyicisini
--      (trg_cleanup_attempts) kaldırıp yerine pg_cron ile her gece 03:30 UTC
--      zamanlanmış temizlik işi ('purge-attempt-logs') kurar.
--   3. question_attempt_logs(attempted_at) üzerinde temizlik sorgusunu
--      hızlandıran kısmi indeks ekler.
--   4. prevent_xp_and_league_tampering tetikleyicisindeki tek UPDATE XP artış
--      sınırını 250 -> 1800 (120 soruluk tam deneme x 15 XP) olarak günceller.
--   5. auth.users.raw_user_meta_data içindeki 'planner_state' verisini profili
--      boş olan kullanıcılar için public.profiles.planner_state kolonuna
--      kopyalar, ardından JWT/çerez boyutunu küçültmek için metadata'dan siler.
--
-- Nasıl Çalıştırılır?
--   Supabase Dashboard -> SQL Editor -> New Query ekranına tüm dosyayı
--   yapıştırıp postgres rolüyle RUN butonuna basın. Dosya idempotenttir;
--   güvenle birden fazla kez çalıştırılabilir.
--
-- Geri Alma (Rollback) Notu:
--   - XP sınırını 250'ye indirmek için prevent_xp_and_league_tampering içindeki
--     1800 değerini 250 yapıp fonksiyonu yeniden oluşturun.
--   - Gece işini kaldırmak için: select cron.unschedule('purge-attempt-logs');
--     ve gerekirse 04_data_retention_and_auto_purge.sql içindeki tetikleyiciyi
--     tekrar oluşturun.
--   - planner_state'in auth.users.raw_user_meta_data'dan silinmesi geri
--     alınmaz; ancak asıl kopya public.profiles.planner_state içinde korunur.
-- =============================================================================

-- pg_cron uzantısını transaction dışında etkinleştir (zaten varsa etkisiz)
create extension if not exists pg_cron;

begin;

-- -----------------------------------------------------------------------------
-- 1. YETKİ KAPATMA (SECURITY DEFINER Fonksiyonları İstemciye Kapat)
-- check_rate_limit yalnızca SECURITY DEFINER tetikleyicilerden çağrıldığı için
-- tetikleyicilerin çalışması etkilenmez; doğrudan RPC erişimi engellenir.
-- -----------------------------------------------------------------------------
revoke execute on function public.purge_expired_attempt_logs(int)
  from public, anon, authenticated;

revoke execute on function public.check_rate_limit(text, text, int, int)
  from public, anon, authenticated;

-- -----------------------------------------------------------------------------
-- 2. ANLIK TEMİZLİK TETİKLEYİCİSİNİ KALDIR
-- Kullanıcı test kaydı sırasında tüm tabloyu tarayan olasılıklı temizliği kapat.
-- -----------------------------------------------------------------------------
drop trigger if exists trg_cleanup_attempts on public.quiz_sessions;
drop function if exists public.trg_auto_purge_on_session();

-- -----------------------------------------------------------------------------
-- 3. GECE TEMİZLİĞİ (pg_cron — Her gece 03:30 UTC)
-- İdempotentlik için aynı isimde önceki iş varsa kaldırılıp yeniden planlanır.
-- -----------------------------------------------------------------------------
do $$
declare
  v_jobid bigint;
begin
  for v_jobid in
    select jobid
    from cron.job
    where jobname = 'purge-attempt-logs'
  loop
    perform cron.unschedule(v_jobid);
  end loop;
end;
$$;

select cron.schedule(
  'purge-attempt-logs',
  '30 3 * * *',
  $$select public.purge_expired_attempt_logs(30)$$
);

-- -----------------------------------------------------------------------------
-- 4. TEMİZLİK SORGUSU İÇİN KISMİ İNDEKS
-- purge_expired_attempt_logs sorgusunun yalnızca temizlenebilir satırları
-- hızlıca taramasını sağlar.
-- -----------------------------------------------------------------------------
create index if not exists idx_attempt_logs_purge
  on public.question_attempt_logs (attempted_at)
  where is_correct = true or is_resolved_in_mistakes = true;

-- -----------------------------------------------------------------------------
-- 5. XP TETİKLEYİCİSİ (Tek Güncellemede İzin Verilen Artış: 250 -> 1800)
-- 120 soruluk tam KPSS denemesinde (120 x 15 = 1800 XP) profil güncellemesinin
-- reddedilmesini önler; XP'nin azalmasını engelleme kuralını korur.
-- -----------------------------------------------------------------------------
create or replace function public.prevent_xp_and_league_tampering()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  if (current_user not in ('service_role', 'postgres')) then
    if (coalesce(new.total_xp, 0) - coalesce(old.total_xp, 0)) > 1800 then
      raise exception 'Sınavist Güvenlik Kalkanı: Geçersiz XP artışı tespit edildi. İşlem durduruldu.';
    end if;

    if coalesce(new.total_xp, 0) < coalesce(old.total_xp, 0) then
      new.total_xp := old.total_xp;
    end if;
  end if;

  return new;
end;
$$;

drop trigger if exists trg_prevent_xp_tampering on public.profiles;
create trigger trg_prevent_xp_tampering
  before update on public.profiles
  for each row execute procedure public.prevent_xp_and_league_tampering();

-- -----------------------------------------------------------------------------
-- 6. PLANNER_STATE TAŞIMA (auth.users.raw_user_meta_data -> profiles.planner_state)
-- Önce profili boş olan kullanıcıların metadata planını profiles'a kopyalar,
-- ardından tüm kullanıcılarda raw_user_meta_data içinden planner_state'i siler.
-- -----------------------------------------------------------------------------
update public.profiles p
set
  planner_state = u.raw_user_meta_data -> 'planner_state',
  updated_at = now()
from auth.users u
where p.id = u.id
  and (p.planner_state is null or p.planner_state = '{}'::jsonb)
  and u.raw_user_meta_data ? 'planner_state'
  and jsonb_typeof(u.raw_user_meta_data -> 'planner_state') = 'object'
  and (u.raw_user_meta_data -> 'planner_state') <> '{}'::jsonb;

update auth.users
set raw_user_meta_data = raw_user_meta_data - 'planner_state'
where raw_user_meta_data ? 'planner_state';

commit;

-- =============================================================================
-- DOĞRULAMA SORGULARI (Migration sonrası SQL Editor'de ayrı çalıştırabilirsiniz)
-- =============================================================================
--
-- 1) anon ve authenticated rollerinin iki fonksiyonu çalıştıramadığını doğrula
--    (tüm sütunlar false dönmelidir):
-- select
--   has_function_privilege('anon', 'public.purge_expired_attempt_logs(int)', 'execute') as anon_can_purge,
--   has_function_privilege('authenticated', 'public.purge_expired_attempt_logs(int)', 'execute') as auth_can_purge,
--   has_function_privilege('anon', 'public.check_rate_limit(text, text, int, int)', 'execute') as anon_can_ratelimit,
--   has_function_privilege('authenticated', 'public.check_rate_limit(text, text, int, int)', 'execute') as auth_can_ratelimit;
--
-- 2) Gece temizlik işinin pg_cron'da kayıtlı olduğunu doğrula (1 satır, '30 3 * * *'):
-- select * from cron.job where jobname = 'purge-attempt-logs';
--
-- 3) auth.users metadata'sında planner_state kalmadığını doğrula (0 beklenir):
-- select count(*) from auth.users where raw_user_meta_data ? 'planner_state';
