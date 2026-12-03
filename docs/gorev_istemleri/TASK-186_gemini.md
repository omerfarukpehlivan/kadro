# TASK-186 — Gemini İstemleri (Senkron Faz 0: Güvenlik, XP Kilidi, Boşa Giden Web Trafiği)

Kaynak: Claude senkron incelemesi (2026-12-03). Bu dosya incelemedeki **Faz 0** önerilerini (Ö1, Ö2, Ö3, Ö7-hızlı adım) uygular. Faz 1+ (tek RPC ile test kaydı, outbox, açılış paketi vb.) ayrı görev olacak; bu görevde YAPILMAZ.

Üç istem var. **Sıra önemli:** önce İstem 1 (SQL), sonra İstem 2 (Mobil) ve İstem 3 (Web) — 2 ve 3 birbirinden bağımsızdır, ayrı oturumlarda verilebilir. Her biri bitince Gemini durur, Claude inceler, kullanıcı onaylarsa commit edilir. Migration'ı kullanıcı Supabase SQL Editor'de kendisi çalıştırır (MCP salt okunur).

> **İncelemede bulunanlar (istemlere işlendi):**
> - **XP kilidi:** `prevent_xp_and_league_tampering` tek UPDATE'te +250 XP'den fazlasını exception ile reddediyor (`docs/supabase_migrations/05_multi_exam_architecture.sql:240-264`). Mobil XP'yi toplam değer olarak yazdığı için 17+ doğrulu testten sonra profil UPDATE'leri kalıcı reddediliyor (XP, seri, günlük sayaç dahil). Web aynı durumda XP'yi 240'a kırpıyor (`kadro-web/src/domain/question.ts:605-607`).
> - **Mobil çift XP:** her cevapta `recordAnswer` +15/+5 ekliyor (`lib/features/stats/data/study_stats_notifier.dart:619,663`), test/oyun sonunda `recordQuizSession` aynı XP'yi tekrar ekliyor (`:717`). Üç çağıran da (quiz, Doğru/Yanlış blitz, kavram eşleştirme) önce `recordAnswer` çağırıyor.
> - **Açık silme fonksiyonu:** `purge_expired_attempt_logs` ve `check_rate_limit` `security definer` ve `revoke execute` yok → anon dahil herkes çağırabilir (`04_data_retention_and_auto_purge.sql:11-27`, `02_security_ratelimit_hardening.sql:34-90`). Ayrıca temizlik, oturum insert'lerinin %5'inde kullanıcının işlemi içinde tüm tabloyu tarıyor; `attempted_at` indeksi yok.
> - **Web boş senkron:** `SyncListener` → `SyncCoordinator` her 60 sn / focus / visibilitychange / Realtime olayında ~20 istekle tam hidrasyon yapıyor; sonucu (`kadro_user_<email>_v1`, `kadro-cloud-sync` olayı) hiçbir bileşen okumuyor. `cloud-sync-repository.ts`, `client-rate-limiter.ts` yalnızca koordinatörden kullanılıyor. Koordinatördeki tek değerli adım: misafirken tamamlanan konu anlatımı bölümlerini girişte buluta taşıma (`sync-coordinator.ts:304-331`).
> - **planner_state user_metadata'da:** JWT'ye, web çerezlerine ve her `getUser` yanıtına gömülüyor, budanmadan büyüyor. Asıl kopya zaten `profiles.planner_state`.

---

## 🔗 Ortak Sözleşme (üç istem de birebir uyar)

- **Supabase:** yeni migration `docs/supabase_migrations/16_task186_sync_hardening.sql` (İstem 1). İçerik:
  1. `purge_expired_attempt_logs(int)` ve `check_rate_limit(text,text,int,int)` için `revoke execute ... from public, anon, authenticated`.
  2. `trg_cleanup_attempts` tetikleyicisini kaldır; temizliği `pg_cron` ile her gece 03:30 (UTC) çalıştır.
  3. `question_attempt_logs(attempted_at)` üzerinde kısmi indeks (`where is_correct or is_resolved_in_mistakes`).
  4. XP tetikleyicisinde tek güncellemede izin verilen artış **250 → 1800** (120 soruluk deneme × 15). Azalma yine engellenir. `set search_path = ''` korunur.
  5. `user_metadata.planner_state` → `profiles.planner_state`'e (profil boşsa) kopyalanır, sonra metadata'dan silinir.
- **Veri formatı:** `planner_state` artık **yalnızca** `public.profiles.planner_state` içinde. `auth.users.user_metadata` içine yazılmaz ve oradan okunmaz. `docs/web_sync_prompt.md` içinde planner_state'in metadata'ya yazıldığını söyleyen yerler güncellenir (İstem 2 yapar).
- **İş kuralı — XP (yeni parity fixture):** Bir cevabın XP'si **yalnızca bir kez** verilir: doğru 15, yanlış 5, boş 0. Bir testin/oyunun XP'si = cevaplarının XP toplamı; test sonunda ek XP eklenmez. `quiz_sessions.earned_xp` yalnızca bilgi amaçlı bu toplamı tutar. Tek profil güncellemesinde XP artışı en fazla 1800.
- **Eşleniklik örnekleri:** yeni `docs/parity_fixtures/xp_award.json` (İstem 2 yazar, İstem 3 web testine bağlar). Vakalar:
  - `{correct:0, wrong:0}` → 0
  - `{correct:1, wrong:0}` → 15
  - `{correct:0, wrong:1}` → 5
  - `{correct:17, wrong:3}` → 270
  - `{correct:100, wrong:20}` → 1600
  - `{correct:120, wrong:0}` → 1800
  - Profil güncellemesi sınırı vakası: `{rawXp: 2000}` → `1800`, `{rawXp: 270}` → `270`.

**Task board:** `docs/task-board.md` içindeki TASK-186 satırında her platform yalnızca kendi kolonunu `✅` yapar.

---

## 🗄️ İstem 1 — Supabase migration (SQL yazımı)

````text
Sen Sınavist (iç ad: Kadro) KPSS uygulamasının Supabase şemasından sorumlu mühendissin. Görev: TASK-186 İstem 1 — Senkron güvenlik ve XP kilidi migration'ı. Türkçe yaz ve Türkçe konuş.

## 0. Önce oku
1. `GEMINI.md`
2. `docs/gorev_istemleri/TASK-186_gemini.md` içinde yalnızca "Ortak Sözleşme" ve bu istem.
3. `docs/supabase_migrations/02_security_ratelimit_hardening.sql`, `04_data_retention_and_auto_purge.sql`, `05_multi_exam_architecture.sql` (satır 230-270), `14_task184_league_tier_backfill.sql` (biçim örneği), `docs/supabase_schema.sql` (satır 1-60 ve 220-370).

## 1. Değişmez kurallar
- Yalnızca YENİ dosya yaz: `docs/supabase_migrations/16_task186_sync_hardening.sql`. Eski migration dosyalarını DEĞİŞTİRME.
- Supabase'e bağlanma, SQL çalıştırma. Dosyayı kullanıcı SQL Editor'de (postgres rolüyle) çalıştıracak.
- Dosya tekrar çalıştırılabilir (idempotent) olmalı: `if exists`, `create or replace`, `create index if not exists`, cron işi varsa önce `cron.unschedule`.
- `begin; ... commit;` içinde yaz; `pg_cron` uzantısı oluşturma satırı transaction dışında en üstte olabilir.
- Commit yapma.

## 2. Dosyanın içeriği (bu sırayla, her bölümün başında kısa Türkçe açıklama yorumu)
1. Başlık yorumu: ne yaptığı, neden (TASK-186), nasıl çalıştırılacağı, geri alma notu.
2. Yetki kapatma:
   revoke execute on function public.purge_expired_attempt_logs(int) from public, anon, authenticated;
   revoke execute on function public.check_rate_limit(text, text, int, int) from public, anon, authenticated;
   (check_rate_limit yalnızca security definer tetikleyicilerden çağrılıyor; onların çalışması etkilenmez.)
3. Anlık temizliği kaldır: `drop trigger if exists trg_cleanup_attempts on public.quiz_sessions;` ve `drop function if exists public.trg_auto_purge_on_session();`
4. Gece temizliği: `create extension if not exists pg_cron;` sonra varsa `purge-attempt-logs` adlı işi unschedule et, ardından
   select cron.schedule('purge-attempt-logs', '30 3 * * *', $$select public.purge_expired_attempt_logs(30)$$);
5. İndeks: create index if not exists idx_attempt_logs_purge on public.question_attempt_logs (attempted_at) where is_correct = true or is_resolved_in_mistakes = true;
6. XP tetikleyicisi: `public.prevent_xp_and_league_tampering()` fonksiyonunu 05'teki gövdeyle aynı yapıda yeniden tanımla; tek fark eşik 250 yerine 1800. `security definer`, `set search_path = ''`, `coalesce` kullanımı ve "XP azalamaz" kuralı aynen kalsın. Exception mesajında "Kadro" yerine "Sınavist" kullan. Tetikleyiciyi yeniden oluşturmana gerek yok (fonksiyon adı aynı), ama emin olmak için `drop trigger if exists` + `create trigger` yazabilirsin.
7. planner_state taşıma:
   - Önce kopyala: profiles.planner_state boş ('{}' veya null) ve auth.users.raw_user_meta_data içinde 'planner_state' anahtarı bir JSON obje ise, onu profiles.planner_state'e yaz.
   - Sonra sil: update auth.users set raw_user_meta_data = raw_user_meta_data - 'planner_state' where raw_user_meta_data ? 'planner_state';
8. En altta yorum olarak 3 doğrulama sorgusu (çalıştırma, sadece yaz):
   - has_function_privilege ile anon/authenticated'ın iki fonksiyonu çalıştıramadığını gösteren sorgu,
   - select * from cron.job where jobname = 'purge-attempt-logs';
   - select count(*) from auth.users where raw_user_meta_data ? 'planner_state'; (0 beklenir)

## 3. Kontrol
- SQL'i gözle kontrol et: her ifade noktalı virgülle bitiyor, fonksiyon imzaları 02/04'teki tanımlarla birebir aynı.
- `docs/supabase_migrations/README_MIGRATION_GUIDE.md` içinde migration listesi varsa 16'yı ekle.

## 4. Rapor
Oluşturduğun dosyayı, kullanıcının çalıştırma adımlarını ve geri alma yolunu kısa Türkçe özetle. Sonra DUR.
````

---

## 📱 İstem 2 — Mobil (`kadro`, Flutter)

````text
Sen Sınavist (iç ad: Kadro) KPSS uygulamasının mobil istemcisinde (`kadro`, Flutter) çalışan mühendissin. Görev: TASK-186 İstem 2 — Mobil XP çift sayımı ve planner_state metadata temizliği. Türkçe yaz ve Türkçe konuş.

## 0. Önce oku
1. `GEMINI.md` (kurallar — tek kaynak).
2. `docs/gorev_istemleri/TASK-186_gemini.md` içinde "Ortak Sözleşme" ve bu istem.
3. `lib/features/stats/data/study_stats_notifier.dart` (satır 570-760), `lib/features/stats/data/cloud_sync_repository.dart`, `lib/features/quiz/presentation/quiz_screen.dart` (satır 480-500, 655-670, 740-790), `lib/features/games/presentation/true_false_blitz_screen.dart`, `lib/features/games/presentation/concept_match_screen.dart`, `lib/features/flashcards/presentation/flashcards_screen.dart` (satır 255-275), `test/parity_fixtures_test.dart`, `docs/parity_fixtures/league_tier.json` (biçim örneği), `docs/web_sync_prompt.md`.

## 1. Değişmez kurallar
- Yalnızca aşağıdaki maddeleri yap. Kota, Leitner, net/puan, lig eşikleri, soru seçimi DEĞİŞMEZ.
- Supabase şemasına ve `docs/supabase_migrations/` altına DOKUNMA (İstem 1'in işi).
- Yeni paket ekleme. Commit yapma, branch değiştirme.
- Değiştirdiğin yerlere kısa Türkçe `///` açıklama + gerekiyorsa 1 cümle Web/Angular karşılığı.
- Var olan testleri geçsin diye gevşetme; davranış değiştiği için güncellenmesi gereken test varsa nedenini raporda yaz.

## 2. Yapılacaklar

### ADIM 1 — XP yalnızca cevap başına verilsin
- `StudyStatsNotifier.recordQuizSession` artık `totalXp`'ye `session.earnedXp` EKLEMESİN. Oturumu geçmişe ekler, kaydeder ve buluta gönderir; XP zaten `recordAnswer` ile verildi. Metodun doc yorumuna bu kuralı yaz.
- `quiz_screen.dart`'taki `earnedXp: _correctCount * 15 + _wrongCount * 5` bilgi amaçlı kalır (cevap XP toplamına eşit).
- Doğru/Yanlış blitz ve kavram eşleştirme: her cevapta `recordAnswer` çağrılıyor mu kontrol et. Çağrılıyorsa XP kaynağı odur; `recordQuizSession`'a verilen `earnedXp` yalnızca bilgi. Eğer oyunlarda kombo bonusu gibi cevap XP'si dışında bir XP varsa onu KALDIRMA, raporda "web karşılığı kontrol edilmeli" diye listele.
- XP hesabını tek yere topla: `lib/features/stats/data/` altında saf bir fonksiyon, ör. `int xpForAnswer({required bool isCorrect, bool isEmpty = false})` (doğru 15, yanlış 5, boş 0) ve `int xpForResult({required int correct, required int wrong})`. `recordAnswer` ve `quiz_screen` bunu kullansın. Ayrıca `const int maxXpPerProfileUpdate = 1800;` sabiti ve `int capXpForProfileUpdate(int rawXp)` (0..1800) — şimdilik yalnızca fixture testi için.

### ADIM 2 — Parity fixture
- Yeni `docs/parity_fixtures/xp_award.json`: Ortak Sözleşme'deki vakalar, `league_tier.json` ile aynı biçimde (açıklama alanı + vaka dizisi). İki bölüm: `award` (correct/wrong → xp) ve `profile_update_cap` (rawXp → capped).
- `test/parity_fixtures_test.dart` içine bu dosyayı okuyan test grubu ekle.

### ADIM 3 — planner_state'i user_metadata'dan çıkar
- `cloud_sync_repository.dart`:
  - `syncPlannerSnapshot`: `client.auth.updateUser(... 'planner_state' ...)` bloğunu kaldır; yalnızca `profiles.planner_state` güncellensin. Doc yorumundaki "çift katmanlı" anlatımı düzelt.
  - `fetchPlannerSnapshot`: `user.userMetadata?['planner_state']` okumasını kaldır; yalnızca profil snapshot'ını döndür.
  - `fetchUserPreferences`: `result.addAll(meta)` sonrası `result.remove('planner_state')` yap ki eski metadata kopyası onboarding/plan kararına karışmasın (planner_state yalnızca profilden gelsin).
  - Kullanılmayan `purgeExpiredAttemptLogs` metodunu kaldır (sunucu artık pg_cron ile yapıyor); ona bağlı test varsa onu da kaldır.
- Projede başka bir yerde `userMetadata` içinden `planner_state` okunuyor/yazılıyor mu `grep` ile kontrol et; varsa aynı şekilde kaldır.
- `docs/web_sync_prompt.md` içinde planner_state'in `user_metadata`'ya yazıldığını anlatan yerleri "yalnızca profiles.planner_state" olacak şekilde güncelle.

### ADIM 4 — Testler
- `recordQuizSession` sonrası `totalXp`'nin değişmediğini, `recordAnswer` ×N sonrası doğru toplandığını doğrulayan birim testi.
- `syncPlannerSnapshot`/`fetchPlannerSnapshot` için mevcut test varsa metadata beklentisini kaldır.

## 3. Doğrulama (`.agents/skills/flutter-verify/SKILL.md`)
- `dart format <değişen .dart dosyaları>`
- `flutter analyze` → 0 hata
- `node tools/affected_tests.mjs --run`
- `flutter test test/parity_fixtures_test.dart`

## 4. Bitiş
- `docs/task-board.md` TASK-186 satırında yalnızca "Mobil de Yapıldı" kolonunu ✅ yap, Durum'u kurala göre yeniden hesapla.
- Kısa Türkçe rapor: değişen dosyalar, kaldırılan XP ekleme yeri, oyunlarda bulduğun ek XP kaynakları, test sonuçları. Sonra DUR.
````

---

## 🌐 İstem 3 — Web (`kadro-web`, Next.js)

````text
Sen Sınavist (iç ad: Kadro) KPSS uygulamasının web istemcisinde (`kadro-web`, Next.js) çalışan mühendissin. Görev: TASK-186 İstem 3 — Boşa çalışan istemci senkronunu kaldırma, XP sınırı ve planner_state metadata temizliği. Türkçe yaz ve Türkçe konuş.

## 0. Önce oku
1. `AGENTS.md` (web kuralları) ve `../kadro/GEMINI.md` içindeki "Mobil ↔ Web Eşleniklik Kuralları".
2. `../kadro/docs/gorev_istemleri/TASK-186_gemini.md` içinde "Ortak Sözleşme" ve bu istem.
3. `src/components/providers.tsx`, `src/components/sync-listener.tsx`, `src/lib/sync/sync-coordinator.ts` (özellikle 304-331), `src/lib/sync/cloud-sync-repository.ts`, `src/lib/sync/client-rate-limiter.ts`, `src/domain/planner-sync-snapshot.ts`, `src/lib/guest-store.ts`, `src/domain/question.ts` (satır 595-610), `src/app/(app)/coz/actions.ts`, `src/app/(app)/planlayici/actions.ts`, `src/features/practice/actions.ts`, `tests/parity/parity.test.ts`.

## 1. Değişmez kurallar
- Yalnızca aşağıdaki maddeleri yap. Kota, Leitner, net/puan, lig eşikleri DEĞİŞMEZ.
- `../kadro/docs/supabase_migrations/` altına DOKUNMA. Yeni paket ekleme. Commit yapma, branch değiştirme.
- Bir dosyayı silmeden önce `grep` ile `src/` ve `tests/` içinde başka kullanan olmadığını kanıtla; kanıtı raporda göster.

## 2. Yapılacaklar

### ADIM 1 — İstemci senkronunu kaldır, tek değerli adımı koru
- Yeni küçük istemci bileşeni: `src/components/guest-progress-migrator.tsx`. `createClient()` ile `onAuthStateChange` dinler; `SIGNED_IN` veya `INITIAL_SESSION` olayında kullanıcı varsa, `sync-coordinator.ts:304-331`'deki misafir konu anlatımı taşıma adımını BİR KEZ çalıştırır (aynı upsert, `onConflict: "user_id,unit_id"`, `ignoreDuplicates: true`; başarılıysa `completedTopicLessonUnitIds` temizlenir). `exam_scope` için kullanıcının seçili kapsamını profiles.exam_selection'dan tek sorguyla oku; okunamazsa koordinatördeki varsayılanı ("lisans_gygk") kullan. Aynı sekmede tekrar çalışmasını engelle (modül düzeyinde bayrak). Yoklama, focus dinleyicisi, Realtime YOK.
- `src/components/providers.tsx`: `<SyncListener />` yerine `<GuestProgressMigrator />`.
- Artık kullanılmadığını grep ile doğruladıktan sonra sil: `src/components/sync-listener.tsx`, `src/lib/sync/sync-coordinator.ts`, `src/lib/sync/cloud-sync-repository.ts`, `src/lib/sync/client-rate-limiter.ts`. `src/domain/planner-sync-snapshot.ts` başka yerde kullanılmıyorsa onu da sil; kullanılıyorsa bırak.
- Tarayıcıda kalmış eski `kadro_user_*_v1` anahtarlarını temizlemek için `GuestProgressMigrator` ilk çalışmada bunları `localStorage`'dan bir kez silsin.

### ADIM 2 — XP sınırı ve fixture
- `src/domain/question.ts`: `capXpForProfileUpdate` üst sınırı 240 → 1800 (sabit olarak `MAX_XP_PER_PROFILE_UPDATE = 1800`). `calculateEarnedXp` aynı kalır (doğru 15, yanlış 5).
- `tests/parity/parity.test.ts`: `../kadro/docs/parity_fixtures/xp_award.json` (mobil istemi bu dosyayı yazar; yoksa Ortak Sözleşme'deki vakalarla aynı içerikte oluşturma, raporda "fixture bekleniyor" yaz) için `award` → `calculateEarnedXp`, `profile_update_cap` → `capXpForProfileUpdate` testleri. Mevcut fixture okuma yardımcısını kullan (`KADRO_PARITY_FIXTURES`).

### ADIM 3 — planner_state'i user_metadata'ya yazmayı bırak
- `src/app/(app)/planlayici/actions.ts` (≈86-88 ve ≈270-272) ve `src/app/(app)/coz/actions.ts` (≈404-410) içindeki `supabase.auth.updateUser({ data: { planner_state } })` çağrılarını kaldır; `profiles.planner_state` güncellemesi kalır.
- `grep -rn "planner_state" src` ile `user_metadata` / claims üzerinden planner_state okuyan başka yer var mı kontrol et; varsa profiles'tan okuyacak şekilde düzelt.

## 3. Doğrulama
- `npm run lint`
- `npx tsc --noEmit`
- `npm run test:parity`
- Mümkünse `npm run build` (uzun sürerse çıktıyı dosyaya yaz).

## 4. Bitiş
- `../kadro/docs/task-board.md` TASK-186 satırında yalnızca "Web de Yapıldı" kolonunu ✅ yap, Durum'u kurala göre yeniden hesapla.
- Kısa Türkçe rapor: silinen dosyalar ve grep kanıtı, yeni bileşen, XP sınırı, kaldırılan updateUser çağrıları, test sonuçları. Sonra DUR.
````

---

## ✅ Kabul Kriterleri
- [ ] Migration çalıştırıldıktan sonra anon/authenticated `purge_expired_attempt_logs` ve `check_rate_limit` çalıştıramıyor; `cron.job` içinde gece işi var.
- [ ] 20 soruluk testte 17+ doğru sonrası mobil profil güncellemesi reddedilmiyor; XP bulutta ilerliyor.
- [ ] Mobilde bir test/oyun sonrası XP, cevap XP'lerinin toplamı kadar artıyor (çift sayım yok); web ile aynı.
- [ ] `xp_award.json` iki depodaki eşleniklik testlerinde yeşil.
- [ ] Web'de açık sekme dakikada ~20 istek atmıyor (tarayıcı ağ sekmesinde Supabase isteği yalnızca kullanıcı eylemiyle).
- [ ] Misafirken tamamlanan konu anlatımı bölümleri girişten sonra hâlâ buluta taşınıyor.
- [ ] `auth.users` içinde `planner_state` anahtarı kalmadı; plan iki platformda profiles'tan geliyor.
