-- =============================================================================
-- Sınavist (iç ad: Kadro) — XP ve Lig Koruma Tetikleyicisi Düzeltmesi
-- Dosya: docs/supabase_migrations/23_xp_trigger_fix.sql
-- İlgili: TASK-193 incelemesi (22_task193_limit_trigger_fix.sql ile aynı hata)
--
-- Sorun:
--   prevent_xp_and_league_tampering() (02 → 05 → 16 numaralı migration'lar)
--   SECURITY DEFINER idi. SECURITY DEFINER fonksiyonun içinde current_user her
--   zaman fonksiyon sahibi (postgres) olduğundan
--   "current_user not in ('service_role','postgres')" kontrolü hiç devreye
--   girmiyordu: istemci total_xp'yi istediği kadar artırabiliyor, azaltabiliyor
--   ve league_tier'ı istediği gibi yazabiliyordu.
--
-- Çözüm (SECURITY INVOKER):
--   - Uygulamadan gelen doğrudan UPDATE (current_user = 'authenticated'):
--       * total_xp azalamaz (eski değere döner).
--       * Tek güncellemede 1800'den fazla artış (120 soruluk deneme tavanı)
--         sessizce eski değere döner. Önceki sürüm burada HATA fırlatıyordu;
--         mobil syncProfileStats aynı UPDATE'te başka alanlar da yazdığı için
--         hata tüm güncellemeyi bozardı, bu yüzden sessiz geri alma seçildi.
--       * league_tier istemciden gelen değerle değil, sonuçtaki total_xp'den
--         hesaplanır (docs/parity_fixtures/league_tier.json eşikleri).
--   - record_quiz_result / import_guest_progress gibi postgres sahipli
--     SECURITY DEFINER RPC'ler ve service_role: kontrol uygulanmaz.
--
-- Nasıl çalıştırılır: Supabase Dashboard -> SQL Editor -> tüm dosyayı yapıştır
-- -> RUN. İdempotenttir.
-- =============================================================================

create or replace function public.prevent_xp_and_league_tampering()
returns trigger
language plpgsql
security invoker
set search_path = ''
as $$
begin
  if (current_user not in ('service_role', 'postgres')) then
    if coalesce(new.total_xp, 0) < coalesce(old.total_xp, 0)
       or (coalesce(new.total_xp, 0) - coalesce(old.total_xp, 0)) > 1800 then
      new.total_xp := old.total_xp;
    end if;

    new.league_tier := case
      when coalesce(new.total_xp, 0) >= 1000 then 'Müsteşar Ligi'
      when coalesce(new.total_xp, 0) >= 500 then 'Altın Kadro'
      when coalesce(new.total_xp, 0) >= 200 then 'Gümüş Kadro'
      else 'Bronz Kadro'
    end;
  end if;

  return new;
end;
$$;

drop trigger if exists trg_prevent_xp_tampering on public.profiles;
create trigger trg_prevent_xp_tampering
  before update on public.profiles
  for each row execute procedure public.prevent_xp_and_league_tampering();

-- =============================================================================
-- DOĞRULAMA (elle): prosecdef = false olmalı
-- select proname, prosecdef from pg_proc
-- where proname = 'prevent_xp_and_league_tampering';
-- =============================================================================
