# TASK-182 — Gemini İstemleri (Mobil & Web Performans Optimizasyonu)

İki istem birbirinden bağımsızdır; ayrı oturumlarda (veya sırayla) verilebilir. Her biri bitince Gemini durur, Claude inceler, kullanıcı onaylarsa commit edilir.

> **Ön tarama (Claude, 2026-11-25) — istemlere işlendi:**
> - `assets/images/mascot/` (mobil) ve `public/images/mascot/` (web): 12 PNG × ~500 KB = **~5,9 MB**; ekranda en fazla ~96–160 px gösteriliyor.
> - Mobil `main.dart`: oturum varken 5 ayrı yerel okuma (`loadUserPreferences`, `loadPlannerCycleDay`, …) **sırayla** `await` ediliyor.
> - Mobil/Web Supabase: birçok `.select()` kolon listesi vermeden tüm satırı çekiyor (`question_repository.dart`, `cloud_sync_repository.dart`, `current_affairs_repository.dart`, `app_config_service.dart`; web `src/lib/sync/cloud-sync-repository.ts`).
> - Mobil `assets/data/questions/sample_questions.json` (~2,5 MB) hâlâ pakette; `QuestionRepository` yerel yedek yolu olarak referans veriyor.
> - Web `quiz-studio-workspace.tsx`, Recharts kullanan `QuestionVisualAid`'i **statik** içe aktarıyor (soru ekranı paketine giriyor); `math-text.tsx` KaTeX'i istemci paketine taşıyor olabilir.
> - Web `public/` altında kullanılmayan Next başlangıç SVG'leri (`file.svg`, `globe.svg`, `next.svg`, `vercel.svg`, `window.svg`).

---

## 📱 İstem 1 — Mobil (`gunisigi`, Flutter)

````text
Sen Kadro (KPSS hazırlık uygulaması) projesinin mobil istemcisinde (`gunisigi`, Flutter) çalışan bir performans mühendisisin. Görev: TASK-182 Mobil Performans, Bellek & APK/AAB Boyut Optimizasyonu. Türkçe yaz ve Türkçe konuş.

## 0. Önce oku
1. `GEMINI.md` (mimari kurallar — tek kaynak).
2. `docs/task-board.md` içinde yalnızca "TASK-182" bölümü.
3. `lib/main.dart`, `lib/app/app_shell.dart`, `lib/core/config/supabase_config.dart`, `lib/core/config/app_config_service.dart`, `lib/features/quiz/data/question_repository.dart`, `lib/features/topic_lessons/data/topic_lesson_repository.dart`, `lib/features/stats/data/cloud_sync_repository.dart`, `lib/features/current_affairs/data/current_affairs_repository.dart`, `lib/shared/widgets/tugrul_avatar.dart`, `pubspec.yaml`.

## 1. Değişmez kurallar
- İş kuralı DEĞİŞMEZ: kota, puan/net, Leitner, soru seçimi/karıştırma (`_interleaveForMockExam` vb.), deneme kotaları, TASK-179 sınav ailesi normalizasyonu. Davranış aynı kalmalı; yalnızca hız, bellek, ağ ve boyut iyileşir.
- Supabase şemasına, `docs/parity_fixtures/`, `docs/soru_havuzu/`, `docs/konu_anlatimi/`, `docs/supabase_migrations/` ve `tools/math/` altına DOKUNMA.
- YENİ PAKET EKLEME, paket sürümü yükseltme. Bir paketi kaldırmayı öneriyorsan yalnızca raporla, kaldırma.
- İnternetten dosya (font, görsel, araç) İNDİRME; sistem geneline araç KURMA. Gereken bir araç yoksa o adımı atla ve raporda yaz.
- Commit yapma, branch değiştirme. Değiştirdiğin her yere kısa Türkçe `///` açıklama + gerekiyorsa 1 cümle Web/Angular karşılığı yaz.
- Var olan testleri "geçsin diye" gevşetme. Ölçmediğin bir iyileştirmeyi "yapıldı" diye raporlama: her iddia için ölçüm ya da "ölçülemedi" notu olsun.

## 2. Yapılacaklar

### ADIM 0 — Temel ölçüm (DEĞİŞİKLİKTEN ÖNCE)
- `flutter build apk --release --split-per-abi` çalıştır; `build/app/outputs/flutter-apk/` altındaki her ABI APK boyutunu not et. İmzalama/derleme hatası alırsan durma: hatayı raporla ve `flutter build apk --debug` yerine yalnızca `--analyze-size --target-platform android-arm64` denemesini yap; o da olmazsa boyut ölçümünü "ölçülemedi" olarak işaretle.
- Mümkünse `flutter build apk --release --analyze-size --target-platform android-arm64` ile en büyük 15 kalemi (Dart kodu, asset, native lib) çıkar.
- `assets/` klasör boyutlarını ve `pubspec.yaml` asset listesini çıkar.
Bu tabloyu "Önce" sütunu olarak raporda kullan.

### ADIM 1 — Açılış yolu (`main.dart` / `AppShell`)
a) `main.dart` içinde oturum varken sırayla `await` edilen yerel okumaları (`loadUserPreferences`, `loadPlannerCycleDay`, `loadPlannerMaxUnlockedDay`, `loadPlannerDayTasks`/`loadStudyTasks`, `loadPlannerSnapshot`) bağımlılığa göre `Future.wait` ile paralelleştir (`loadPlannerDayTasks` `savedCycleDay`'e bağlı; bu sırayı koru). Sonuç değerleri ve fallback davranışı birebir aynı kalsın.
b) `AppShell` bulut hidrasyonunda aynı veriyi iki kez çeken (ör. hem açılışta hem sekme ilk açılışında) Supabase çağrısı var mı tara; varsa tekilleştir (devam eden `Future`'ı paylaş — "in-flight dedupe").
c) `_scheduleDeferredStartupServices` (Purchase/Ad/Notification) ilk kareden SONRA başlıyor mu doğrula; değilse ilk kare sonrasına ertele (`WidgetsBinding.instance.addPostFrameCallback`).

### ADIM 2 — Ağ: dar kolon seçimi ve tekrar istek
a) Listelenen repository'lerde kolon listesi olmayan `.select()` çağrılarını, modelin `fromJson`'da GERÇEKTEN okuduğu kolonlarla sınırla (`.select('id, question_text, ...')`). Bir kolonu çıkarmadan önce modelin/çağıranın onu kullanmadığını grep ile doğrula. `insert/upsert(...).select()` dönüşlerinde de yalnızca gerekli kolonları iste.
b) Aynı oturumda aynı konu anlatımına / konu testine yeniden girildiğinde ağ isteği atılmadığını doğrula (mevcut TTL önbellekleri: `QuestionRepository` LRU 2 sa, `TopicLessonRepository` 15 dk, `CurrentAffairsRepository` 15 dk, `AppConfigService` 1 sa). Eşzamanlı aynı anahtar isteklerinde in-flight dedupe yoksa ekle.
c) Her değişiklik için birim testi yaz: sahte istemci/sayaç ile "ikinci çağrı ağa gitmez" ve "eşzamanlı iki çağrı tek istek üretir" doğrulansın. Yeni test dosyası: `test/task182_performance_test.dart`.

### ADIM 3 — Görsel ve bellek
a) `TugrulAvatar` içindeki `Image.asset` çağrılarına gösterim boyutu × `MediaQuery.devicePixelRatioOf` kadar `cacheWidth`/`cacheHeight` ver (500 KB'lık PNG'nin tam çözünürlükte belleğe açılmasını önler). Görüntü kalitesi bulanıklaşmasın: en az `size * dpr` piksel.
b) Maskot PNG'lerinin boyutunu küçült: makinede hazır bir araç varsa (`magick`, `cwebp`, ya da `../kadro-web/node_modules/sharp` — `node -e "require('../kadro-web/node_modules/sharp')"` ile kontrol et) 12 maskotu **512×512 PNG**'ye indir (şeffaflık korunsun). Bunun için `tools/optimize_mascots.mjs` betiği yaz (girdi/çıktı yolu argümanla). Araç yoksa ATLA ve raporda yaz.
   - `flutter_launcher_icons` ve `flutter_native_splash` `tugrul_coach.png`'yi kaynak alıyor: küçültmeden önce özgün dosyanın kopyasını `design-system/kadro/source/tugrul_coach_1024.png` olarak sakla ve `pubspec.yaml`'daki `image_path` / `adaptive_icon_foreground` / splash `image` alanlarını bu kopyaya yönlendir. İkon/splash'ı YENİDEN ÜRETME.
c) `assets/data/questions/sample_questions.json`: kodda gerçekten hangi yolda kullanıldığını izle (yerel yedek / test). Yalnızca testlerde kullanılıyorsa ve üretimde çevrimdışı yedek işlevi görmüyorsa, raporda "kaldırılabilir" diye öner; dosyayı SİLME, `pubspec.yaml` asset listesinden ÇIKARMA (karar kullanıcının).
d) `RepaintBoundary`: Türkiye haritası (`TurkeyMap`), `fl_chart` grafikleri, `QuestionFigure` (SVG) ve iklim/nüfus piramidi kartları sık yeniden çizilen ebeveynler içindeyse `RepaintBoundary` ile sar. Gereksiz yere her widget'a ekleme; yalnızca animasyonlu/kaydırılan ebeveyn içindeki pahalı çizimlere.
e) `QuestionFigure` / `flutter_svg`: aynı SVG dizesi her `build`'de yeniden ayrıştırılıyor mu kontrol et; gerekiyorsa `SvgPicture.string` yerine `SvgStringLoader` sonucu widget ömrü boyunca sabit tutulsun (davranış ve tema rengi — `SvgTheme(currentColor)` — aynı kalmalı).

### ADIM 4 — Liste ve kaydırma
`TopicTestsScreen`, `QuizHistoryScreen`, `LessonsScreen`, Yanlış Defteri ve Konu Anlatımı okuyucusunda büyük listeler `ListView.builder`/`SliverList` ile tembel mi kuruluyor kontrol et. `Column(children: [for ...])` + `SingleChildScrollView` ile n>20 öğe kuran yer varsa tembel yapıya çevir (görünüm birebir aynı kalsın). Yüksekliği sabit satırlarda `itemExtent`/`prototypeItem` kullan.

### ADIM 5 — Ölçüm (SONRA) ve doğrulama
- ADIM 0 ölçümlerini tekrarla; "Önce / Sonra / Fark" tablosu çıkar.
- Soğuk açılış: bağlı cihaz/emülatör varsa `flutter run --profile --trace-startup` ile `build/start_up_info.json` içindeki `timeToFirstFrameMicros` değerini önce/sonra ölç. Cihaz yoksa "ölçülemedi" yaz; uydurma.
- `dart format lib test tools` (0 değişiklik kalana kadar), `flutter analyze` (0 sorun), `flutter test` (TÜM paket — tamamı yeşil), `node --test tools/math` varsa yeşil.
- `graphify update .`

## 3. Bitirince
- `docs/task-board.md` içinde yalnızca TASK-182 satırındaki **Mobil de Yapıldı** kolonunu `✅` yap; Web `❌` ise Durum'u `🟡 Kısmi (Web bekliyor)` yap. TASK-182 paket bölümündeki "Durum:" satırını da aynı şekilde güncelle.
- Kısa rapor yaz (sohbete): değiştirilen dosyalar; Önce/Sonra boyut tablosu (ABI APK'lar, asset toplamı); açılış süresi (ölçüldüyse); daraltılan `.select()` çağrıları listesi (dosya:satır → kolonlar); eklenen testler ve tam `flutter test` sonucu (geçen/kalan); atlanan adımlar ve nedenleri; kullanıcı kararı gereken öneriler (ör. `sample_questions.json`, kullanılmayan paketler).
- DUR: "TASK-182 mobil tamamlandı, Claude incelemesi bekleniyor."
````

---

## 🌐 İstem 2 — Web (`kadro-web`, Next.js)

````text
Sen Kadro (KPSS hazırlık uygulaması) projesinin web istemcisinde (`kadro-web`, Next.js 16 App Router, React 19) çalışan bir performans mühendisisin. Görev: TASK-182 Web Performans & Core Web Vitals Optimizasyonu. Türkçe yaz ve Türkçe konuş.

## 0. Önce oku
1. `AGENTS.md` (proje kuralları) ve `node_modules/next/dist/docs/` altındaki ilgili Next 16 belgeleri (önbellek, `dynamic`, `next/image`) — bu Next sürümü eğitim verindeki sürümden farklı olabilir; API'yi tahmin etme, belgeye bak.
2. `../gunisigi/docs/task-board.md` içinde yalnızca "TASK-182" bölümü.
3. `src/lib/supabase/public-cache.ts`, `src/lib/sync/cloud-sync-repository.ts`, `src/components/math-text.tsx`, `src/components/tugrul-avatar.tsx`, `src/features/quiz/quiz-studio-workspace.tsx`, `src/features/quiz/components/question-visual-aid.tsx`, `src/features/stats/stats-analytics-workspace.tsx`, `next.config.*`.

## 1. Değişmez kurallar
- İş kuralı DEĞİŞMEZ (kota, puan/net, Leitner, soru seçimi, TASK-179 sınav ailesi kilidi). `src/domain/` altındaki hesap mantığına dokunma; `npm run test:parity` 92/92 kalmalı.
- Supabase şemasına, `../gunisigi/docs/parity_fixtures/` dosyalarına DOKUNMA.
- YENİ PAKET EKLEME (`@next/bundle-analyzer` dahil). Ölçümü yerleşik araçlarla yap (`next build` çıktısı, `.next/` istatistikleri, `npx next experimental-analyze` gibi Next'in kendi komutu varsa belgeden doğrulayarak).
- SEO davranışı bozulmaz: herkese açık sayfaların (`/konu-anlatimi/...`, `/puan-hesapla`, ana sayfa) statik/kısmi ön işleme (○ / ◐) durumu korunur; bir sayfa ƒ (Dynamic)'e düşerse geri al.
- Commit yapma, branch değiştirme. Ölçmediğin iyileştirmeyi "yapıldı" diye raporlama.

## 2. Yapılacaklar

### ADIM 0 — Temel ölçüm (DEĞİŞİKLİKTEN ÖNCE)
- `npm run build` çıktısındaki rota tablosunu (rota, işaret ○/◐/ƒ, revalidate) kaydet.
- `.next/` altındaki istemci chunk'larından en büyük 15'ini (dosya, KB) ve bunlara giren en büyük kütüphaneleri çıkar (Recharts, KaTeX, phosphor, radix, supabase-js vb.).
- `public/images/mascot/` toplam boyutunu ve `next/image` dışında doğrudan `<img>` kullanılan yerleri listele.

### ADIM 1 — İstemci paketi
a) `quiz-studio-workspace.tsx` → `QuestionVisualAid` (Recharts) statik içe aktarılıyor: `next/dynamic` ile yalnızca görsel destek gereken soruda yükle (`ssr: false` gerekiyorsa belgeye göre; yükleme sırasında düzen kaymasını önleyen sabit oranlı `Skeleton` göster).
b) `math-text.tsx`: KaTeX'in istemci paketine girip girmediğini ölç. Sunucu bileşeninden çağrılan yerlerde (konu anlatımı, SSR sayfaları) KaTeX işi sunucuda kalsın; yalnızca istemci bileşenlerinin ihtiyaç duyduğu yerde istemciye gitsin. Gerekirse `MathText`'i sunucu (`math-text.tsx`) ve istemci (`math-text-client.tsx`) olarak ayır; çıktı HTML'i birebir aynı olmalı (`trust:false` ve `parseMathSegments` korunur). `katex.min.css` tek yerde (kök layout veya ilgili segment) yüklensin.
c) Phosphor ikonlarının ağaç sallaması (tree-shaking) çalışıyor mu kontrol et; barrel import yüzünden tüm ikon seti pakete giriyorsa `next.config` içindeki `optimizePackageImports` (belgeden doğrulayarak) ile düzelt.
d) Kullanılmayan `public/` dosyalarını (`file.svg`, `globe.svg`, `next.svg`, `vercel.svg`, `window.svg`) `src/` ve `public/` içinde grep ile referansları olmadığını doğruladıktan sonra sil.

### ADIM 2 — Görseller ve CLS
a) `TugrulAvatar` ve diğer maskot/görsel kullanımları `next/image` ile mi, `width`/`height` veya `sizes` doğru mu kontrol et; LCP adayı olan görselde (ör. ana sayfa/hero maskot) `priority` (Next 16'da adı farklıysa belgedeki karşılığı) kullan, diğerlerinde kullanma.
b) Maskot PNG'leri (~500 KB × 12): `next/image` zaten yeniden boyutlandırıyorsa kaynak dosyaya dokunma, raporda belirt. Doğrudan `<img>`/CSS arka planı olarak tam boyut iniyorsa `next/image`'a çevir.
c) `loading.tsx` iskeletleri ile gerçek sayfa arasında belirgin düzen kayması (CLS) yaratan yükseklik farkı var mı (`/panel`, `/coz`, `/dersler`) gözle/ölçümle kontrol et; büyük farkları iskelet tarafında düzelt.

### ADIM 3 — Sunucu, önbellek ve Supabase
a) `public-cache.ts`: her önbellek anahtarı ve `revalidate`/etiket süresini tabloya dök; aynı veriyi farklı anahtarla iki kez önbellekleyen ya da istek başına önbelleği atlayan çağrı var mı bul ve düzelt.
b) `src/lib/sync/cloud-sync-repository.ts` ve diğer Supabase çağrılarında kolon listesi olmayan `.select()` / `select("*")` çağrılarını, çağıranın gerçekten kullandığı kolonlarla daralt (önce grep ile doğrula; `database.types.ts` tipleri bozulmasın, `tsc` temiz kalsın).
c) Aynı istek içinde aynı veriyi birden fazla sunucu bileşeni çekiyorsa React `cache()` ile istek kapsamlı tekilleştir.

### ADIM 4 — Doğrulama ve ölçüm (SONRA)
- `npm run lint`, `npx tsc --noEmit`, `npm run test:parity` (92/92) ve varsa diğer `npm test` betikleri, `npm run build` — tamamı temiz.
- ADIM 0 ölçümlerini tekrarla; "Önce / Sonra / Fark" tablosu (rota işaretleri, en büyük chunk'lar, `/coz` ve `/istatistik` ilk yükleme JS'i).
- Mümkünse `npm run build && npm start` sonrası Lighthouse (mobil profil) ile `/`, `/konu-anlatimi/...` bir bölüm ve `/coz` için LCP, CLS, TBT, Performans puanı ölç. Lighthouse çalıştırılamıyorsa "ölçülemedi" yaz; uydurma.

## 3. Bitirince
- `../gunisigi/docs/task-board.md` içinde yalnızca TASK-182 satırındaki **Web de Yapıldı** kolonunu `✅` yap; Mobil `❌` ise Durum'u `🟡 Kısmi (Mobil bekliyor)`, ikisi de `✅` ise `🟢 Tamamlandı (Eşlenik)` yap. Paket bölümündeki "Durum:" satırını da güncelle.
- Kısa rapor yaz (sohbete): değiştirilen/silinen dosyalar; Önce/Sonra tabloları; daraltılan `.select()` çağrıları (dosya:satır → kolonlar); önbellek tablosu; Lighthouse sonuçları (ölçüldüyse); atlanan adımlar ve nedenleri.
- DUR: "TASK-182 web tamamlandı, Claude incelemesi bekleniyor."
````
