# TASK-193 — Gemini İstemleri (Kademeli Reklam Politikası)

Kaynak kurallar: [`docs/ad_policy.md`](../ad_policy.md) · Görev paketi: `docs/task-board.md` → `TASK-193`.

Üç istem var. **Sıra önemli:**
1. **İstem 1 (SQL + eşleniklik fixture'ı)** önce yapılır. Bitince Gemini durur, Claude inceler, kullanıcı migration'ı Supabase SQL Editor'de kendisi çalıştırır (MCP salt okunur).
2. **İstem 2 (Mobil)** ve **İstem 3 (Web)** birbirinden bağımsızdır, ayrı oturumlarda verilebilir. Her biri bitince Gemini durur, Claude inceler, kullanıcı onaylarsa commit edilir.

> **İncelemede bulunanlar (istemlere işlendi):**
> - **Gün dönümünde limit sıfırlanıyor:** `record_quiz_result`, `last_study_date` bugün değilse `daily_free_limit := 30` yazıyor (`19_task189_sync_bundle_mistakes_guest_import.sql` ≈ satır 486–498). Ödül, günün ilk test kaydından önce alınırsa (ör. çevrimdışı kuyruk sonra gönderilirse) kaybolur. Bu yüzden bugünkü limit tek bir formülle `user_ad_state`'ten hesaplanır (İstem 1, madde 4).
> - **İstemci limiti yazabiliyor:** Mobil `rewardExtraQuestions` → `syncUserPreferences(dailyFreeQuestionLimit: ...)`, web `src/app/(app)/coz/actions.ts` ≈ satır 486 `daily_free_limit` yazıyor. Artış sunucuda engellenir; `prevent_xp_and_league_tampering` (`16_task186_sync_hardening.sql`) deseniyle.
> - **Test türü bilinmiyor:** `record_quiz_result` `p_session` içinde test türü yok. İsteğe bağlı `quiz_kind` alanı eklenir; gelmezse test geçiş reklamına uygun sayılmaz.
> - **Kota kapısı kapalı:** `lib/features/quiz/presentation/quiz_screen.dart:758` → `_bypassDailyQuestionLimit = true`.
> - **Webde yanlış vaat:** `kadro-web/src/features/pro/pro-workspace.tsx` SSS metni webde ödüllü reklam varmış gibi anlatıyor.

---

## İstem 1 — Supabase Migration + Eşleniklik Fixture'ı

```text
GÖREV: TASK-193 / İstem 1 — Kademeli Reklam Politikası: Supabase migration ve ortak eşleniklik fixture'ı
ÖNEMLİ: GEMINI.md kurallarına birebir uy. Kurallar docs/ad_policy.md içindedir (özellikle §5–§8, §10, §11, §12); oradaki sayıları ve kural sırasını değiştirme. Bu istemde Dart veya web kodu YAZMA. Bitince dur; Claude inceleyecek, migration'ı kullanıcı SQL Editor'de çalıştıracak.

ADIM 1: docs/supabase_migrations/21_task193_ad_policy.sql
Dosya başlığı ve yapı 16_task186_sync_hardening.sql ile aynı olsun (amaç, nasıl çalıştırılır, geri alma notu). Dosya idempotent olmalı (if not exists / create or replace / drop ... if exists). Tüm fonksiyonlarda `set search_path = ''`. Türkiye günü her yerde `(now() at time zone 'Europe/Istanbul')::date`.

1. app_config: `alter table public.app_config add column if not exists ad_policy jsonb not null default '<ad_policy.md §10.1 JSON birebir>'::jsonb;` (var olan global_config satırı da bu değeri almalı).

2. public.user_ad_state: ad_policy.md §10.2'deki kolonlar. Varsayılanlar: sayaçlar 0, bool'lar false, tarihler null; `bucket smallint not null default floor(random() * 100)::smallint check (bucket between 0 and 99)`; `user_id` → auth.users on delete cascade. RLS açık; yalnızca `select using (user_id = (select auth.uid()))` politikası. insert/update/delete politikası YOK (yazma yalnızca security definer fonksiyonlarla).

3. public.ad_reward_events (tekrar gönderime dayanıklılık): `event_id uuid primary key, user_id uuid not null references auth.users on delete cascade, kind text not null check (kind in ('welcome_gift','rewarded','interstitial')), platform text not null check (platform in ('android','ios','web')), created_at timestamptz not null default now()`. RLS açık, politika yok. 30 günden eski satırları silen gece pg_cron işi ekle (16_task186'daki 'purge-attempt-logs' işinin deseniyle, ad: 'purge-ad-reward-events').

4. Yardımcı fonksiyonlar (istemciye kapalı: `revoke execute ... from public, anon, authenticated`):
   - `public.ad_state_for_today(p_uid uuid) returns public.user_ad_state`: satır yoksa oluşturur; `ad_day` bugün değilse günlük sayaçları sıfırlar (welcome_gift_claimed=false, rewarded_today=0, interstitials_today=0, quizzes_today=0; ad_day=bugün). `quizzes_since_last_interstitial` günle SIFIRLANMAZ.
   - `public.ad_today_free_limit(p_state public.user_ad_state, p_config jsonb) returns int`: TEK limit formülü → `base_daily_free_limit + (welcome_gift_claimed ? welcome_gift_amount : 0) + rewarded_today * reward_amount` (ad_day bugün değilse yalnızca base).

5. İstemciye açık RPC'ler (`grant execute ... to authenticated`, anon'a kapalı). Üçü de: oturum yoksa exception; `p_event_id` ad_reward_events'te varsa hiçbir şeyi değiştirmeden `{ ok: true, duplicate: true, ... }` döner; aksi halde olayı ekler. Dönüş her zaman `{ ok, duplicate, reason?, daily_free_limit, ad_state: <user_ad_state satırı jsonb> }`. Kural ihlalinde exception değil `{ ok: false, reason: '<kod>' }`.
   - `claim_welcome_gift(p_event_id uuid)`: reason kodları `pro` (profiles.is_pro), `not_honeymoon` (active_days > honeymoon_active_days), `already_claimed`. Hediye reklam olmadığı için ad_policy.enabled değerinden BAĞIMSIZ çalışır. Başarıda welcome_gift_claimed=true.
   - `claim_ad_reward(p_event_id uuid, p_platform text)`: reason kodları `pro`, `disabled` (enabled false), `daily_cap` (rewarded_today >= rewarded_daily_cap), `too_soon` (last_rewarded_at + rewarded_min_interval_seconds > now()). Başarıda rewarded_today+1, last_rewarded_at=now().
   - `record_interstitial(p_event_id uuid, p_platform text)`: interstitials_today+1, last_interstitial_at=now(), quizzes_since_last_interstitial=0. Kural kontrolü yapmaz (gösterim kaydıdır).
   - claim RPC'leri başarıda `profiles.daily_free_limit = ad_today_free_limit(...)` yazar ve `profiles.last_study_date` değerine DOKUNMAZ.

6. record_quiz_result'u genişlet (19_task189'daki en güncel tanımı temel al, diğer davranışı birebir koru):
   - `p_session->>'quiz_kind'` oku; izinli değerler topic_test | mistake_review | branch_mock | mock_exam | lesson_check, diğer/boş → null.
   - Profil güncellemesinde gün dönümü dalındaki `v_next_limit := 30` ve aynı gün dalındaki `greatest(30, ...)` yerine: `v_next_limit := greatest(<mevcut kural>, ad_today_free_limit(ad_state_for_today(v_uid), config))`. Böylece günün ilk test kaydından önce alınan ödül kaybolmaz.
   - v_apply true ve v_answered >= 1 ise user_ad_state güncellenir: first_active_date boşsa bugün; last_active_date bugün değilse active_days+1 ve (last_active_date dolu ve bugün − last_active_date >= lapse_inactive_days + 1 ise) lapse_return_date = bugün; last_active_date = bugün; quizzes_today+1; quiz_kind interstitial_quiz_kinds içinde VE v_answered >= min_quiz_answered ise quizzes_since_last_interstitial+1.
   - Dönüş JSON'una `ad_state` eklenir; mevcut alanlar değişmez.

7. get_sync_bundle: yanıta `ad_state` (ad_state_for_today ile) ve `ad_policy` (app_config.global_config.ad_policy) eklenir. import_guest_progress: payload'da `ad_state` varsa first_active_date = least(hesap, misafir), active_days = greatest(hesap, misafir), last_active_date = greatest(...) ile birleştirir.

8. profiles.daily_free_limit koruması: `prevent_xp_and_league_tampering` ile aynı desende (current_user not in ('service_role','postgres')) bir BEFORE UPDATE tetikleyicisi — istemci daily_free_limit'i ARTIRAMAZ (artış sessizce eski değere döner), azaltma serbest.

9. Geri doldurma: var olan her profil için user_ad_state satırı; first_active_date / active_days / last_active_date, quiz_sessions'tan Türkiye gününe göre (en az 1 cevaplı oturumların farklı günleri) hesaplanır.

ADIM 2: docs/parity_fixtures/ad_policy.json
Diğer fixture'lardaki gibi `$comment` + `cases` yapısı. Biçim:
{
  "$comment": "...TASK-193, docs/ad_policy.md §11–§12...",
  "default_config": <ad_policy.md §10.1 JSON birebir>,
  "fixture_config": { "interstitials_enabled": true, "interstitial_rollout_percent": 100 },
  "base_input": { "isPro": false, "today": "2026-12-05", "activeDays": 11, "firstActiveDate": "2026-11-21", "lapseReturnDate": null, "proExpiredDate": null, "bucket": 0, "dailySolved": 10, "dailyFreeLimit": 30, "welcomeGiftClaimedToday": false, "rewardedToday": 0, "interstitialsToday": 0, "minutesSinceLastInterstitial": null, "minutesSinceLastRewarded": null, "quizzesToday": 3, "quizzesSinceLastInterstitial": 3, "lastQuiz": { "kind": "topic_test", "answered": 20, "correct": 14 } },
  "cases": [ { "name": "...", "config": { ...isteğe bağlı, default_config + fixture_config üzerine yazılır... }, "input": { ...base_input üzerine yazılan alanlar... }, "expected": { "phase", "quotaExhausted", "quotaOffer", "rewardedRemaining", "interstitialShow", "interstitialReason" } } ]
}
Kurallar: Her vakanın config'i = default_config ⊕ fixture_config ⊕ case.config (21. vaka hariç: o vaka `"useDefaultConfig": true` ile yalnızca default_config kullanır). "kota dolu" = dailySolved 30, dailyFreeLimit 30. "tenure N" = firstActiveDate = today − N gün. ad_policy.md §12'deki 22 vakanın HEPSİNİ yaz; expected'da 6 alanın hepsi dolu olsun ve §11 sözde koduna göre elle hesapla. Engel kodu yoksa interstitialReason "ok".

ADIM 3: docs/web_sync_prompt.md
user_ad_state alanları, quiz_kind değerleri, üç yeni RPC'nin imzası ve dönüş biçimi, get_sync_bundle'a eklenen ad_state/ad_policy alanları ve "istemci daily_free_limit yazamaz" kuralı eklenir.

ADIM 4: Doğrulama
- SQL'i mümkünse yerelde PGlite ile (TASK-189'da yapıldığı gibi) iki kez çalıştırıp idempotent olduğunu dene; mümkün değilse bunu açıkça yaz.
- JSON'un geçerli olduğunu `node -e "JSON.parse(require('fs').readFileSync('docs/parity_fixtures/ad_policy.json','utf8'))"` ile doğrula.
- task-board'daki kolonlara DOKUNMA (bu istem tek başına platform tamamlamaz).
```

---

## İstem 2 — Mobil (`kadro`, Flutter)

> Ön koşul: İstem 1 incelendi ve `21_task193_ad_policy.sql` canlıda çalıştırıldı.

```text
GÖREV: TASK-193 / İstem 2 — Kademeli Reklam Politikası (Mobil / Flutter)
ÖNEMLİ: GEMINI.md kurallarına birebir uy. Kurallar docs/ad_policy.md içindedir; uygulama adımları docs/task-board.md → "TASK-193" paketindeki "📱 Mobil Kapsamı" bölümündedir (ADIM 1–5). O bölümü ve bu istemdeki ek kuralları uygula; Ortak Sözleşme'nin dışına çıkma, yeni paket ekleme. Bitince flutter-verify adımlarını çalıştır, task-board'da yalnızca "Mobil de Yapıldı" kolonunu ✅ yapıp Durum'u yeniden hesapla ve dur; Claude inceleyecek.

EK KURALLAR (İstem 1'in sunucu sözleşmesi — docs/supabase_migrations/21_task193_ad_policy.sql ve docs/web_sync_prompt.md):
- Karar fonksiyonu lib/core/services/ad_policy.dart saf Dart olacak; test/parity_fixtures_test.dart içine docs/parity_fixtures/ad_policy.json grubunu ekle (config birleştirme ve useDefaultConfig kuralı fixture'daki $comment'e göre). Kod içindeki varsayılan sabit, fixture'daki default_config ile birebir eşit olmalı (bunu da test et).
- Ödül ve hediye yalnızca claim_ad_reward / claim_welcome_gift RPC'leriyle verilir; RPC dönüşündeki daily_free_limit ve ad_state yerel duruma yazılır. Çevrimdışıysa iyimser olarak yerelde tanımla ve RPC'yi SyncOutbox'a koy; RPC `ok:false` dönerse sunucunun daily_free_limit değeri geçerlidir. UserPreferencesNotifier.rewardExtraQuestions içindeki syncUserPreferences(dailyFreeQuestionLimit: ...) yazımı kaldırılır.
- record_quiz_result çağrısına p_session.quiz_kind eklenir: konu testi → topic_test, yanlış defteri testi → mistake_review, branş denemesi → branch_mock, sabit 120 soruluk deneme → mock_exam, konu anlatımı kontrol soruları → lesson_check.
- Karar girdisindeki minutesSince* değerleri cihaz saatiyle değil, RPC'den gelen zaman damgalarıyla (last_rewarded_at, last_interstitial_at) ve şimdiki zamanla hesaplanır; activeDays = max(user_ad_state.active_days, kadro_device_ad_state).
- Geçiş reklamı ADIM 4'te kodlanır ama varsayılan config'te interstitials_enabled false olduğu için yayında görünmez; bunu bozan bir bayrak veya bypass ekleme.
- _bypassDailyQuestionLimit = false yapıldığında var olan testlerden kırılanları düzelt; kota testi için sahte (mock) bir durum kullan.
- Ödüllü reklam butonu metinleri ve kota ekranı metinleri docs/ad_policy.md §6.2–§6.4 ile birebir aynı olsun (web de aynı metinleri kullanacak).
```

---

## İstem 3 — Web (`kadro-web`, Next.js)

> Ön koşul: İstem 1 incelendi ve migration canlıda çalıştırıldı. İstem 2'den bağımsızdır.

```text
GÖREV: TASK-193 / İstem 3 — Kademeli Reklam Politikası (Web / Next.js)
ÖNEMLİ: kadro-web/AGENTS.md kurallarına birebir uy. Kurallar ../kadro/docs/ad_policy.md içindedir; uygulama adımları ../kadro/docs/task-board.md → "TASK-193" paketindeki "🌐 Web Kapsamı" bölümündedir. Bu istemde YALNIZCA ADIM 1 ve ADIM 2 yapılır; ADIM 3 (Google Ad Manager GPT reklamı, çerez onayı, yasal metinler) YAPILMAZ — hesap ve onay altyapısı hazır değil. Bitince lint/test adımlarını (npm run lint, tsc --noEmit, npm run test:parity, npm run build) çalıştır, task-board'da yalnızca "Web de Yapıldı" kolonunu ✅ yapıp Durum'u yeniden hesapla ve dur; Claude inceleyecek.

EK KURALLAR (İstem 1'in sunucu sözleşmesi — ../kadro/docs/supabase_migrations/21_task193_ad_policy.sql ve ../kadro/docs/web_sync_prompt.md):
- src/domain/ad-policy.ts saf TS; tests/parity/parity.test.ts içine ../kadro/docs/parity_fixtures/ad_policy.json vakalarını ve DEFAULT_AD_POLICY == default_config eşitliğini ekle.
- src/app/(app)/coz/actions.ts: record_quiz_result'a p_session.quiz_kind ekle (mobil ile aynı eşleme: topic_test, mistake_review, branch_mock, mock_exam, lesson_check); profiles.daily_free_limit'i doğrudan yazan kodu kaldır (sunucu artık artışı reddediyor).
- Hoş geldin hediyesi webde de çalışır (claim_welcome_gift, platform 'web'). quotaOffer 'rewarded' olsa bile webde reklam envanteri olmadığı için diyalog pro_only görünümünü + "Mobil uygulamada kısa bir reklamla 20 soru daha kazanabilirsin." metnini gösterir (ad_policy.md §9.3).
- Webde geçiş reklamı ve ödüllü reklam kodu YAZILMAZ; karar fonksiyonu yine de çalışır (ileride adaptör eklenecek).
- src/features/pro/pro-workspace.tsx SSS ve karşılaştırma tablosundaki "ödüllü reklam" ifadelerini webde reklam olmadığı gerçeğine göre düzelt (mobilde ödüllü reklam, webde PRO veya ertesi gün).
- Kota diyaloğu metinleri ../kadro/docs/ad_policy.md §6.2–§6.3 ile birebir aynı olsun.
```
