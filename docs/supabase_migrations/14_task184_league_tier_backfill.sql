-- ============================================================================
-- TASK-184: Haftalık Lig Kademesi (league_tier) Eşleniklik Düzeltmesi
-- ============================================================================
-- Mobil ve web artık aynı kuralı kullanır (TASK-24 eşikleri,
-- docs/parity_fixtures/league_tier.json):
--   total_xp >= 1000 -> 'Müsteşar Ligi'
--   total_xp >=  500 -> 'Altın Kadro'
--   total_xp >=  200 -> 'Gümüş Kadro'
--   aksi hâlde      -> 'Bronz Kadro'
--
-- Web eskiden 1000 / 2500 / 5000 eşikleri ve 'Elmas Kadro' adını yazıyordu.
-- Bu betik saklı profiles.league_tier değerlerini toplam XP'den yeniden
-- hesaplar; böylece haftalık sıralama (get_weekly_leaderboard) kullanıcı yeni
-- bir test çözmeden de iki platformda aynı kademeyi gösterir.
--
-- Şema değişikliği yok; idempotenttir (yalnızca farklı olan satırları günceller).
-- SQL Editor'de (postgres rolüyle) çalıştırılır; prevent_xp_and_league_tampering
-- tetikleyicisi yalnızca total_xp'yi denetler, bu güncellemeyi etkilemez.
-- ============================================================================

with recomputed as (
  select
    id,
    case
      when coalesce(total_xp, 0) >= 1000 then 'Müsteşar Ligi'
      when coalesce(total_xp, 0) >= 500 then 'Altın Kadro'
      when coalesce(total_xp, 0) >= 200 then 'Gümüş Kadro'
      else 'Bronz Kadro'
    end as league_tier
  from public.profiles
)
update public.profiles p
set league_tier = r.league_tier
from recomputed r
where p.id = r.id
  and p.league_tier is distinct from r.league_tier;

-- Doğrulama: her kademede kaç profil var?
-- select league_tier, count(*) from public.profiles group by 1 order by 1;
