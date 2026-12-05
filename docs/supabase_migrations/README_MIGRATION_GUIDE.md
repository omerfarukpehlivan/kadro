# 🏛️ Kadro KPSS — Supabase Veritabanı ve Soru Havuzu Tam Migrasyon Rehberi

Bu rehber, **Kadro: KPSS Lisans Genel Kültür** uygulaması için geliştirilen tüm soru havuzunun, interaktif oyunların ve hafıza kartlarının **Supabase PostgreSQL** veritabanına tek tıkla yüklenmesi için hazırlanmıştır.

Tüm dosyalar repo içinde `docs/supabase_migrations/` klasöründe hazır bulunmaktadır.

---

## 📊 Veritabanına Aktarılacak Toplam İçerik Özeti

| İçerik Türü | Hedef Tablo | Soru / Kart Sayısı | Açıklama & Pedagojik Standart |
|:---|:---|:---:|:---|
| **Hap Bilgi Kartları** | `public.flashcards` | **200 Kart** | Tarih (50), Coğrafya (50), Vatandaşlık (50), Güncel Bilgiler (50) — Akrostiş şifreler (*KAYIP SAKAL*, *TAKKEM*, *0-3-4 B-M-V* vb.) |
| **60 Saniyede Pençe** | `public.questions` (`true_false`) | **100 Önerme** | 4 dersten 25'er adet hızlı şimşek refleks sorusu + `⚠️ ÖSYM Çeldirici Tuzağı` deşifreleri |
| **Kavram Eşleştirme** | `public.questions` (`matching`) | **20 Set (80 Çift)** | Padişah-Islahat, Antlaşma-Önem, Maden-Şehir, Ova-Oluşum, Kurum-Üye Sayısı eşleştirmeleri |
| **Harita Atölyesi** | `public.map_challenges` | **50 Uzman Soru** | Tarım, Maden, Sanayi, Doğu/Güney/Batı Cepheleri, Kongre rotası interaktif il dokunma pratikleri |
| **Tarih Soru Havuzu** | `public.questions` (`multiple_choice`) | **620 Soru** | 7 Konu × Değişen testler (62 test), `order_index: 1..N` ile sabitlenmiş, UWorld çeldirici analizli |
| **Vatandaşlık Soru Havuzu** | `public.questions` (`multiple_choice`) | **300 Soru** | 6 Konu × 50 Soru (30 test), `order_index: 1..50` ile sabitlenmiş |
| **Güncel Bilgiler Havuzu** | `public.questions` (`multiple_choice`) | **240 Soru** | 6 Konu × 40 Soru (24 test), 2024-2026 güncel verileri, TÜRKSOY, UNESCO, Nobel, Uzay |
| **GENEL TOPLAM** | — | **1.530+ Soru & Kart** | **%100 Özgün, Pedagojik Açıklamalı ve Eksiksiz Havuz** |

---

## 🚀 Supabase Dashboard Yükleme Sırası (Adım Adım)

Supabase projenizde (`https://supabase.com/dashboard/project/<project-id>/sql`):

### 1. Adım: İnteraktif Öğrenme & Oyunlar Migrasyonu
- **Dosya:** `docs/supabase_migrations/01_interactive_learning_seed.sql`
- **İçerik:** `flashcards` tablosu, `map_challenges` tablosu, güvenlik (RLS) politikaları ve 370 adet oyun/kart verisi.
- **İşlem:** SQL Editör'e yapıştırıp **RUN** butonuna basın.

### 2. Adım: Tarih Soru Havuzu (620 Soru)
- **Dosya:** `docs/soru_havuzu/tarih/00_tum_tarih_sorulari_tek_dosya.sql`
- **İçerik:** 7 konudaki tüm 620 soru, 5 şık, detaylı açıklama ve `order_index`.
- **İşlem:** SQL Editör'e yapıştırıp **RUN** butonuna basın.

### 3. Adım: Vatandaşlık Soru Havuzu (300 Soru)
- **Dosya:** `docs/soru_havuzu/vatandaslik/00_tum_vatandaslik_sorulari_tek_dosya.sql`
- **İçerik:** 6 konudaki tüm 300 soru, anayasa süreleri, mahkeme üye sayıları ve `order_index`.
- **İşlem:** SQL Editör'e yapıştırıp **RUN** butonuna basın.

### 4. Adım: Güncel Bilgiler Soru Havuzu (240 Soru)
- **Dosya:** `docs/soru_havuzu/guncel/00_tum_guncel_bilgiler_sorulari_tek_dosya.sql`
- **İçerik:** 6 konudaki tüm 240 soru, UNESCO, TÜRKSOY, teknoloji/spor başarıları ve `order_index`.
- **İşlem:** SQL Editör'e yapıştırıp **RUN** butonuna basın.

### 5. Adım: Çoklu KPSS & MEB-AGS Mimari Migrasyonu (`TASK-128`)
- **Dosya:** `docs/supabase_migrations/05_multi_exam_architecture.sql`
- **İçerik:** `questions` için `exam_scopes` (GIN indeksi + partial/composite indeksler), `user_topic_mastery` kapsam bazlı `unique(user_id, exam_scope, lesson, topic)` düzeltmesi, `profiles.exam_selection` JSONB CHECK kısıtı, `is_pro` / XP trigger zırhı, `app_config.exam_date_overrides` ve `get_weekly_leaderboard(p_exam_family)` RPC güncellemesi.
- **Not:** Mevcut `03_remote_config_and_maintenance.sql` (`app_config`) ve `04_data_retention_and_auto_purge.sql` sonrasında çalıştırılmalıdır; tamamen idempotenttir ve canlı veriyi korur.
- **İşlem:** SQL Editör'e yapıştırıp **RUN** butonuna basın.

### 6. Adım: Senkron Faz 0 — Güvenlik, XP Kilidi & Plan Taşıma (`TASK-186`)
- **Dosya:** `docs/supabase_migrations/16_task186_sync_hardening.sql`
- **İçerik:** `purge_expired_attempt_logs(int)` ve `check_rate_limit(text, text, int, int)` için `PUBLIC`/`anon`/`authenticated` yetkilerini kapatır; anlık `trg_cleanup_attempts` tetikleyicisini kaldırıp her gece 03:30 UTC `pg_cron` temizliği (`purge-attempt-logs`) ve kısmi indeks (`idx_attempt_logs_purge`) ekler; `prevent_xp_and_league_tampering()` XP artış sınırını `250 → 1800` yapar; `auth.users.raw_user_meta_data.planner_state` verisini boş profillere kopyalayıp metadata'dan temizler.
- **Not:** `02`, `04` ve `05` sonrasında **postgres** rolüyle çalıştırılmalıdır; idempotenttir.
- **İşlem:** SQL Editör'e yapıştırıp **RUN** butonuna basın.

### 7. Adım: Senkron Faz 1 — Yarım Test Kaydı & Tek RPC ile Test Sonucu (`TASK-187`)
- **Dosya:** `docs/supabase_migrations/17_task187_resume_and_quiz_rpc.sql`
- **İçerik:** `public.user_active_attempts` (kullanıcı başına tek yarım test, RLS), `public.record_quiz_result(jsonb, jsonb)` RPC'si (oturum + soru logları + konu ustalığı artırımı + XP/seri/kota tek transaction, istemci uuid'siyle tekrar gönderime dayanıklı) ve `quiz_sessions` hız limitinin 60 sn'de 2 → 10 yapılması.
- **Not:** `16_task186_sync_hardening.sql` sonrasında **postgres** rolüyle çalıştırılmalıdır; idempotenttir. Yerelde PGlite ile 27 vakalık testten geçti.
- **İşlem:** SQL Editör'e yapıştırıp **RUN** butonuna basın.

### 8. Adım: Sabit Deneme Sınavları — Sınavist KPSS GY-GK Denemesi 1 (`TASK-190`)
- **Dosya:** `docs/supabase_migrations/18_task190_mock_exams.sql` (elle düzenlenmez; kaynak `docs/denemeler/gygk_01/`, üretici `tools/mock_exam/build_mock_exam.mjs`)
- **İçerik:** `public.mock_exams` ve `public.mock_exam_items` tabloları (herkese salt okuma RLS), 120 özgün deneme sorusu (`questions.question_type = 'mock_exam'`, konu testlerine karışmaz) ve ÖSYM sırası. Sonunda 120 sıra / 120 aktif soru denetimi yapar; eksikse işlem geri alınır.
- **Not:** `12_math_figures.sql` sonrasında çalıştırılmalıdır; idempotenttir (tekrar çalıştırılırsa sorular ve sıra güncellenir). Yerelde PGlite ile iki kez art arda çalıştırılıp RLS ile denendi. Eski dinamik denemelerin ayrı verisi olmadığı için silinen veri yoktur; `quiz_sessions` geçmişi korunur.
- **İşlem:** SQL Editör'e yapıştırıp **RUN** butonuna basın. Geri alma: dosyanın başındaki "Geri Alma" notu.

### 9. Adım: Senkron Faz 2 — Açılış Paketi, Yanlış Defteri & Misafir Aktarımı (`TASK-189`)
- **Dosya:** `docs/supabase_migrations/19_task189_sync_bundle_mistakes_guest_import.sql`
- **İçerik:** `updated_at` kolonları ve tetikleyicileri, `public.user_mistakes` (soru başına tek yanlış defteri satırı, RLS, eski loglardan geri doldurma), `record_quiz_result`'ın yanlışları `user_mistakes`'e de yazması, `public.get_sync_bundle(text, timestamptz)` açılış paketi ve `public.import_guest_progress(jsonb)` + `public.guest_imports` (idempotent misafir aktarımı, 24 saatte en fazla 1800 XP).
- **Not:** `17_task187_resume_and_quiz_rpc.sql` sonrasında **postgres** rolüyle çalıştırılmalıdır; idempotenttir. Yerelde PGlite ile iki kez art arda çalıştırılıp backfill, since davranışı, RLS, idempotent aktarım ve `guest_import.json` sunucu vakalarıyla test edildi.
- **İşlem:** SQL Editör'e yapıştırıp **RUN** butonuna basın. Geri alma: dosyanın başındaki "Geri Alma" notu.

### 10. Adım: Apple ile Giriş — Hesap Silmede Apple Yetkisinin İptali (`TASK-192`)
- **Dosya:** `docs/supabase_migrations/20_apple_token_revocation.sql`
- **İçerik:** `public.apple_oauth_tokens` (istemciye kapalı, RLS politikasız; yalnızca service role okur) ve `public.store_apple_refresh_token(text)` RPC'si. İptali `supabase/functions/revoke-apple-token` Edge Function'ı yapar; kurulumu `docs/apple_sign_in_setup.md` §4.
- **Not:** Bağımsızdır, herhangi bir sırada çalıştırılabilir; idempotenttir.
- **İşlem:** SQL Editör'e yapıştırıp **RUN** butonuna basın.

### 11. Adım: E-KPSS — B Grubu Sorularını Paylaşma (`TASK-141`)
- **Dosya:** `docs/supabase_migrations/24_task141_ekpss_shared_pool.sql` (elle düzenlenmez; üretici `tools/ekpss/build_share_migration.mjs`)
- **İçerik:** 1.570 B Grubu sorusuna `ekpss_common` / `ekpss_lisans` kapsamı ve `source_variant = 'standard'` ekler. B Grubu görünümü değişmez. Güncel Bilgiler dahil değildir.
- **Not:** `05` ve `12` sonrasında çalıştırılır; idempotenttir. Liste hazırlandıktan sonra satırlar değiştiyse hiçbir şey yazmadan hata verir. Matematik içerik SQL'i yeniden yüklenirse tekrar çalıştırın. Yerelde PGlite ile denendi.
- **İşlem:** SQL Editör'e yapıştırıp **RUN** butonuna basın. Geri alma: dosyanın başındaki not.

### 12. Adım: Birebir Kopya Soruların Silinmesi (`TASK-195`)
- **Dosya:** `docs/supabase_migrations/25_task195_delete_duplicate_questions.sql`
- **İçerik:** İki kez yüklenmiş 580 soruyu siler (her çiftte küçük kimlik kalır), atıfları taşır ve silinen satırları istemcilere kapalı `public.questions_dedupe_backup` tablosuna kopyalar.
- **Not:** `postgres` rolüyle çalıştırılır; idempotenttir ve `24` ile sıra bağımsızdır. Denetim tutmazsa hiçbir şey değişmez. Eski kopyayı üreten yükleme SQL'lerini yeniden çalıştırmayın.
- **İşlem:** SQL Editör'e yapıştırıp **RUN** butonuna basın. Geri ekleme: dosyanın başındaki not.

### 13. Adım: E-KPSS Kurala Dayalı Paylaşım (`TASK-141`)
- **Dosya:** `docs/supabase_migrations/26_task141_ekpss_sharing_rules.sql`
- **İçerik:** B Grubu sorularını kurala göre E-KPSS'ye paylaşır; kolay/orta ve kısa olanları İşitme-1 ve Zihinsel kitapçığına da açar. `24` listesinin yerini alır.
- **Not:** Idempotenttir. B sorusu ekleyip düzelttikten sonra yeniden çalıştırın. Yerelde PGlite ile denendi.
- **İşlem:** SQL Editör'e yapıştırıp **RUN** butonuna basın. Geri alma: dosyanın başındaki not.

### 14. Adım: E-KPSS Türk Kültür ve Medeniyetleri Yayını (`TASK-198`)
- **Dosya:** `docs/supabase_migrations/27_task198_activate_turk_kultur.sql`
- **İçerik:** 40 standart ve 20 sade soruyu `is_active = true` yapar.
- **Ön koşul:** `TASK-196` kodunu içeren web sürümü yayında olmalı.
- **Not:** 60 satırın tamamı beklenen haliyle yoksa hata verir ve hiçbir şey değiştirmez; idempotenttir. Yerelde PGlite ile denendi, 2026-12-05'te canlıda çalıştırıldı.
- **İşlem:** SQL Editör'e yapıştırıp **RUN** butonuna basın; sonuç tablosu `standard 40/40`, `simplified 20/20` göstermelidir.

### 15. Adım: Güncel Bilgiler Şık Sırası ve E-KPSS Paylaşımı (`TASK-199`)
- **Dosyalar (sırayla):** `docs/supabase_migrations/28_task199_guncel_option_order.sql`, ardından `26_task141_ekpss_sharing_rules.sql`
- **İçerik:** `28` Güncel sorularında doğru şık dağılımını A–E %20'ye getirir (üretici `scripts/guncel_generator/build_option_order_migration.py`); `26` Güncel'i E-KPSS'ye de paylaşır.
- **Not:** İkisi de idempotenttir; yerelde canlı veri kopyasıyla PGlite'ta denendi, 2026-12-06'da canlıda çalıştırıldı. Güncel içerik SQL'leri düz `insert` olduğu için yeniden çalıştırılmaz.
- **İşlem:** Her dosyayı SQL Editör'de ayrı ayrı **RUN** edin. `28` sonucu her harf için 48 soru (%20) göstermelidir.

### 16. Adım: Tarih, Coğrafya ve Vatandaşlık Şık Sırası (`TASK-205`)
- **Dosya:** `docs/supabase_migrations/29_task205_option_balance.sql` (üretici `tools/options/balance_options.mjs`)
- **İçerik:** 964 sorunun şık sırasını değiştirerek üç derste doğru harf dağılımını %20'ye getirir; yarım testlerdeki işaretli şıkları taşır.
- **Not:** Idempotenttir; beklenmeyen bir satır varsa hiçbir şey değişmez. Yerelde canlı veri kopyasıyla PGlite'ta denendi, 2026-12-06'da canlıda çalıştırıldı. Bu derslerin eski içerik SQL'leri yeniden çalıştırılmaz.
- **İşlem:** SQL Editör'e yapıştırıp **RUN** butonuna basın.

### 17. Adım: İçerik Düzeltmeleri (`TASK-202`)
- **Dosyalar (sırayla):** `docs/supabase_migrations/30_task202_content_fixes.sql`, ardından `26_task141_ekpss_sharing_rules.sql`
- **İçerik:** 7 sorunun metin / şık / açıklama hatasını düzeltir; `26` düzeltilen tombolo sorusunu E-KPSS'ye paylaşır.
- **Not:** İkisi de idempotenttir; beklenmeyen satır varsa `30` hiçbir şey değiştirmez. Yerelde canlı veri kopyasıyla PGlite'ta denendi, 2026-12-06'da canlıda çalıştırıldı.
- **İşlem:** Her dosyayı SQL Editör'de ayrı ayrı **RUN** edin. `30` sonucu `duzeltilmis = 7` göstermelidir.

### 18. Adım: Tarih Düzeltmeleri (`TASK-206`)
- **Dosyalar (sırayla):** `docs/supabase_migrations/31_task206_tarih_content_fixes.sql`, ardından `26_task141_ekpss_sharing_rules.sql`
- **İçerik:** 27 Tarih sorusunda olgu / ifade hatalarını ve çeldirici açıklamalarındaki kişi eseri atfını düzeltir; `26` sadeleşen iki soruyu sade kitapçıklara da açar.
- **Not:** İkisi de idempotenttir; beklenmeyen satır varsa `31` hiçbir şey değiştirmez. Yerelde canlı veri kopyasıyla PGlite'ta denendi, 2026-12-06'da canlıda çalıştırıldı.
- **İşlem:** Her dosyayı SQL Editör'de ayrı ayrı **RUN** edin. `31` sonucu `duzeltilmis = 27` göstermelidir.

### 19. Adım: KPSS B Tarih Düzeltmeleri (`TASK-207`)
- **Dosya:** `docs/supabase_migrations/32_task207_tarih_b_content_fixes.sql`
- **İçerik:** 75 Tarih sorusunda olgu, ifade ve çoklu doğru cevap hatalarını düzeltir; doğru şık harfleri değişmez.
- **Not:** Idempotenttir; beklenmeyen satır varsa hiçbir şey değiştirmez. Yerelde canlı veri kopyasıyla PGlite'ta denendi (`26` ek değişiklik yapmıyor), 2026-12-06'da canlıda çalıştırıldı.
- **İşlem:** SQL Editör'de **RUN** edin; sonuç `duzeltilmis = 75` göstermelidir.

---

## 🛡️ Çevrimdışı ve Offline-First Güvencesi
Uygulama, **Offline-First** mimarisi sayesinde internet bağlantısı olmadığında veya Supabase'e erişilemediğinde otomatik olarak yerel `sample_questions.json`, `sample_flashcards.dart`, `true_false_item.dart`, `concept_match_set.dart` ve `map_practice_data.dart` kaynaklarını kullanır. Kullanıcı hiçbir zaman beyaz ekran veya bağlantı hatasıyla karşılaşmaz.
