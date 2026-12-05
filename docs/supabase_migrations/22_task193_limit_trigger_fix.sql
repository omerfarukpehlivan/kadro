-- =============================================================================
-- Sınavist (iç ad: Kadro) — TASK-193 Düzeltmesi: daily_free_limit Koruması
-- Dosya: docs/supabase_migrations/22_task193_limit_trigger_fix.sql
--
-- Sorun:
--   21_task193_ad_policy.sql içindeki prevent_daily_free_limit_tampering()
--   fonksiyonu SECURITY DEFINER idi. SECURITY DEFINER fonksiyonun içinde
--   current_user her zaman fonksiyon sahibi (postgres) olduğu için
--   "current_user not in ('service_role','postgres')" kontrolü hiç devreye
--   girmiyor ve istemci profiles.daily_free_limit değerini artırabiliyordu.
--
-- Çözüm:
--   Fonksiyon SECURITY INVOKER yapılır. Böylece:
--     - Uygulamadan gelen doğrudan UPDATE → current_user = 'authenticated'
--       → artış sessizce eski değere döner.
--     - claim_welcome_gift / claim_ad_reward / record_quiz_result gibi
--       postgres sahipli SECURITY DEFINER RPC'ler → current_user = 'postgres'
--       → artışa izin verilir.
--   Tetikleyici hata fırlatmaz; yalnızca artışı geri alır (diğer alanların
--   güncellemesi bozulmaz).
--
-- Not: XP tetikleyicisinde (prevent_xp_and_league_tampering) de aynı hata
-- vardır, ancak o tetikleyici artışta HATA fırlattığı ve mobil syncProfileStats
-- total_xp'yi doğrudan yazdığı için burada değiştirilmez; ayrı ele alınmalı.
--
-- Nasıl çalıştırılır: Supabase Dashboard -> SQL Editor -> tüm dosyayı yapıştır
-- -> RUN. İdempotenttir.
-- =============================================================================

create or replace function public.prevent_daily_free_limit_tampering()
returns trigger
language plpgsql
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

-- =============================================================================
-- DOĞRULAMA (elle): prosecdef = false olmalı
-- select proname, prosecdef from pg_proc
-- where proname = 'prevent_daily_free_limit_tampering';
-- =============================================================================
