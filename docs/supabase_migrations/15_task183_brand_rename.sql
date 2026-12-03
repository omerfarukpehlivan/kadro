-- ============================================================================
-- TASK-183: Marka Adı Değişikliği (Kadro → Sınavist) — Veritabanı Metinleri
-- ============================================================================
-- Kullanıcıya görünen ama koddan değil veritabanından gelen üç metin grubunu
-- günceller:
--   1. app_config.maintenance_message (kolon varsayılanı + mevcut satırlar):
--      "Kadro bakımda!"  ->  "Sınavist bakımda!"
--   2. Kavram eşleştirme (matching) sorularının çözüm metni:
--      "Kadro Kavram Eşleştirme Çözümü:"  ->  "Kavram Eşleştirme Çözümü:"
--   3. Hız limiti ve XP koruma tetikleyicilerinin hata mesajı:
--      "Kadro Güvenlik Kalkanı:"  ->  "Güvenlik Kalkanı:"
--
-- Fonksiyonlar canlıdaki güncel tanımlarından (pg_get_functiondef) yeniden
-- üretilir. Böylece 02 ve 05 betiklerinden hangisi en son çalıştıysa o gövde
-- korunur; yalnızca mesaj metni değişir. CREATE OR REPLACE sahipliği ve
-- yetkileri korur.
--
-- Şema değişikliği yok (yalnızca bir kolon varsayılanı). İdempotenttir: ikinci
-- çalıştırmada hiçbir satırı değiştirmez. SQL Editor'de postgres rolüyle
-- çalıştırılır. İstemci kodu bu mesajları ayrıştırmaz; yalnızca gösterir.
-- ============================================================================

begin;

-- 1. Bakım mesajı
alter table public.app_config
  alter column maintenance_message
  set default 'Sınavist bakımda! KPSS soru havuzumuzu güncelliyoruz. Çok yakında tekrar yayındayız.';

update public.app_config
set maintenance_message = replace(maintenance_message, 'Kadro bakımda!', 'Sınavist bakımda!')
where maintenance_message like '%Kadro bakımda!%';

-- 2. Kavram eşleştirme çözüm metinleri
update public.questions
set explanation = replace(explanation, 'Kadro Kavram Eşleştirme Çözümü:', 'Kavram Eşleştirme Çözümü:')
where question_type = 'matching'
  and explanation like 'Kadro Kavram Eşleştirme Çözümü:%';

-- 3. Güvenlik tetikleyicilerinin hata mesajları
do $$
declare
  fn record;
begin
  for fn in
    select p.oid
    from pg_proc p
    join pg_namespace n on n.oid = p.pronamespace
    where n.nspname = 'public'
      and p.prosrc like '%Kadro Güvenlik Kalkanı%'
  loop
    execute replace(pg_get_functiondef(fn.oid), 'Kadro Güvenlik Kalkanı', 'Güvenlik Kalkanı');
  end loop;
end $$;

commit;

-- Doğrulama: üç satırın da sayısı 0 olmalı.
-- select 'app_config' as kaynak, count(*) from public.app_config
--   where maintenance_message like '%Kadro%'
-- union all
-- select 'questions', count(*) from public.questions
--   where explanation like 'Kadro Kavram Eşleştirme Çözümü:%'
-- union all
-- select 'functions', count(*) from pg_proc p
--   join pg_namespace n on n.oid = p.pronamespace
--   where n.nspname = 'public' and p.prosrc like '%Kadro Güvenlik Kalkanı%';
