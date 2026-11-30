# TASK-107: Kadro (`C:\projelerim\gunisigi`) — "AI Slop" Temizliği ve İnsan Elinden Çıkmış Editoryal Tasarım Dönüşümü

> **ALT AJAN ÇALIŞMA TALİMATI:**
> Bu görevdeki **tüm tasarım, mimari, renk, tipografi, metin ve bileşen kararları önceden verilmiştir.**
> Kendi başına yeni renk uydurma, farklı font seçme, kapsam dışına çıkma veya "alternatif öneri" üretme. Aşağıdaki adımları **sırasıyla, eksiksiz ve birebir** uygula.
>
> **Gerçek Çalışma Dizini:** `C:\projelerim\gunisigi` (`D:\projelerim\gunisigi` boştur, orayı kullanma!)
> **Proje Dili & Çerçeve:** Flutter (`kadro` — KPSS Lisans Genel Kültür) + Riverpod + GoRouter + `google_fonts: ^8.2.1` + `phosphor_flutter`
> **Değişmeyecek Kurallar (`GEMINI.md`):**
> - İş mantığı, soru verisi, Supabase sorguları, Riverpod state mantığı ve `go_router` route path'leri **BOZULMAZ**.
> - `lib/shared/widgets/` altında yeni klasör açma.
> - Yazdığın/düzenlediğin yeni bileşenlere kısa, anlaşılır Türkçe `///` doc comment (Web/Angular karşılığıyla) ekle.
> - Her faz sonunda `.agents/skills/flutter-verify/SKILL.md` kurallarına göre `dart format lib test`, `flutter analyze` ve `flutter test` çalıştır.

---

## 0. Araştırma Özeti ve Bu Projede Tespit Edilen "AI Slop" Kök Sebepleri

### 0.1 Referans Alınan Anti-Slop Kaynakları
Bu task aşağıdaki açık kaynak tasarım mühendisliği kaynaklarının **Flutter mobil uygulama** uyarlamasıyla oluşturulmuştur:
- **`anthropics/skills` (`skills/frontend-design/SKILL.md`)**: Kod öncesi somut estetik yön kilitleme, tekil imza kararlar ve yapay dekorasyondan arındırma.
- **`pbakaus/impeccable`**: "Inter/sans-serif tekdüzelik", "Tailwind varsayılan renkleri", "Icon Tile formülü" (her başlık yanında renkli kare kutu içinde ikon), "Card-in-card nesting" ve düşük kontrastlı yarı-saydam kart yığınlarını yasaklama.
- **`leonxlnx/taste-skill` (`redesign-skill`)**: Mevcut kod tabanında tipografik kontrast, ritim çeşitliliği ve sahte/yapay içerik temizliği.
- **`VoltAgent/awesome-design-md`**: Gerçek insan yapımı ürünlerin (Linear, Notion, NYT Games, Readwise, Things 3) sade çizgisel yüzey ve tipografik hiyerarşi disiplini.

### 0.2 Kod İncelemesinde Bulunan 10 Somut AI Slop Kusuru
1. **Her Ekranda Aynı Dev AI Kartal Banner'ı (`MascotCoachBanner`):** 16 dosyada 18 noktada (`HomeScreen`, `LessonsScreen`, `LessonTopicsScreen`, `TopicTestsScreen`, `PracticeHubScreen`, `ExamsScreen`, `StatsScreen`, `OnboardingScreen`, `AuthScreen`, `StudyPlannerScreen`, `MapPracticeHubScreen`, `QuizResultScreen`, `QuizSessionDetailScreen`, `ConceptMatchScreen`, `TrueFalseBlitzScreen`) tepede dev `borderRadius: 22`, 3D dudaklı kutu, içinde plastik AI-render kartal (`tugrul_*.png`), ALL-CAPS pill rozet (`KADRO KOÇU`, `ANTRENMAN SAHASI`, `BAŞ GÖZETMEN`...) ve iç içe konuşma balonu var.
2. **AI Üretimi Plastik 3D Görseller:** `assets/images/mascot/tugrul_*.png` (12 dosya) 6 ekranda doğrudan `Image.asset` ile basılıyor (`app_top_bar.dart`, `mistakes_screen.dart`, `paywall_screen.dart`, `profile_screen.dart`, `candidate_hero_card.dart`, `victory_story_card.dart`, `mascot_coach_banner.dart`).
3. **Tailwind CSS Varsayılan Renkleri + Hardcoded Kaçaklar:** `lib/app/theme.dart` birebir Tailwind Slate + Teal + Amber (`#0F172A`, `#F8FAFC`, `#1E293B`, `#E2E8F0`, `#0D9488`, `#D97706`, `#38BDF8`) kullanıyor. Ayrıca `theme.dart` dışında 17 dosyada `Color(0x...)` var (`map_challenge_screen.dart`: 40 adet, `map_practice_hub_screen.dart`: 15 adet, `practice_hub_screen.dart`: 6 adet `#10B981`).
4. **AI Varsayılan Tipografi & Ağırlık Enflasyonu:** `Plus Jakarta Sans` + `Inter` (`.agents/skills/ui-ux-pro-max` şablon çıktısı) ve ekranlarda `FontWeight.w800`/`w900` + 20 dosyada 92 hardcoded `fontSize:`.
5. **"Card-Stack-Infinity" & 3D Duolingo Taklidi:** 30 dosyada 79 `TactileCard` (`borderRadius: 18`, `1.5px` kalın çerçeve, `offset(0, 3)` gölge dudağı) alt alta yığılmış. Kartların içinde yine kutular (`_CountdownMetricBox`, şeritler, konuşma balonları) var.
6. **"Icon Tile" Formülü:** `_ReminderItem`, `_PracticeTile`, `_DistractorHuntSpecialCard`, `_MapPracticeSpecialCard`, `PageHeader`, `_LeagueAndStreakCard` — hepsinde sol üst/yan kenarda renkli kare kutu içinde ikon şablonu.
7. **3 İkon Kütüphanesi Çorbası + `sparkles`:** `phosphor_flutter` (320) yanında `lucide_icons_flutter` (44) ve Material `Icons.*` (32 aktif çağrı) karışık kullanılıyor; 8 dosyada `sparkles`/`sparkle` ikonu var.
8. **Floating Pill Dock Alt Menü:** `AppNavigationBar` (`borderRadius: 28`, `blurRadius: 20` BoxShadow) 6 sekmeyi havada asılı bir hap kapsüle sıkıştırıyor.
9. **Yapay Motivasyon Dili ve Emoji Enflasyonu:** UI dosyalarında 144 satırda emoji/ünlem kalıbı (`🚀`, `✨`, `🌟`, `🛠️`, `🔥`, `⏳`, `🎯`, `🌱`, `🏛️`, `⚡`, `🦅`, `📸`, `📲`, `✅`, `❌`, `🔒`, `👑`, `💡`, `🥇🥈🥉`, `☕`) ve yetişkin KPSS adayına hitap etmeyen *"ilk pençe"*, *"harika uçuş!"*, *"60 Saniyede Pençe"*, *"Seri Canavarı"*, *"netleri zirveye taşı!"* kalıpları.
10. **Mekanik Giriş Animasyonları ve Gradient Kart:** 8 dosyada 28 `.animate().fadeIn()` / `slideY` çağrısı ve `VictoryStoryCard` içinde dikey `LinearGradient`.

> **KORUNACAK GERÇEK DEĞERLER (DOKUNMA):**
> `TurkeyMap` (81 il vektör harita), `ClimateChart`, `GeoDiagram`, `PopulationPyramid`, `SunDiagram` `CustomPainter` bilimsel çizimleri, `PomodoroStudioScreen` Flip Clock mekaniği ve soruların `distractorTrap` ("ÖSYM Çeldirici Tuzağı") içeriği projenin gerçek insan emeği değerleridir. Bunların işlevi ve bilimsel çizim renkleri korunacak, yalnızca etraflarındaki kart kaplaması ve ikonları yeni tema sistemine uyarlanacaktır.

---

## 1. KESİN TASARIM SİSTEMİ: "Sabah Masası & Sınav Kitapçığı"

Bu tasarım sistemi, günışığının vurduğu sıcak mat çalışma kâğıdı, koyu mürekkep tipografisi ve ciddi bir Türkiye kamu/akademi sınav kitapçığı disiplinini birleştirir.

### 1.1 Renk Token'ları (`lib/app/theme.dart` — TEK KAYNAK)

Aşağıdaki değerleri **birebir** `AppTheme` içine tanımla. `theme.dart` dışındaki UI dosyalarında (bilimsel `CustomPainter` katmanları hariç) **hiçbir** `Color(0xFF...)` veya `Colors.*` (hatta `Colors.transparent` yerine `colorScheme.surface.withAlpha(0)`) bırakma.

| Token Rolü | Açık Tema ("Sabah Kâğıdı") | Koyu Tema ("Gece Lambası") | Kullanım Yeri |
|---|---|---|---|
| `scaffoldBackgroundColor` | `#F7F4ED` | `#141311` | Tüm ekranların ana kâğıt/masa zemini |
| `surface` / `cardColor` | `#FFFDF8` | `#1D1B18` | Kartlar, üst bar, alt bar, bottom sheet |
| `surfaceContainerLow` | `#F2EDE2` | `#221F1B` | Girintili okuma/özet kutuları, açıklama alanı |
| `surfaceContainerHighest` | `#E8E1D3` | `#2E2A24` | Progress bar rayı, pasif etiket zemini |
| `onSurface` | `#1B1917` | `#F3EFE6` | Ana metin ve başlık mürekkebi |
| `onSurfaceVariant` | `#5C564E` | `#AEA69B` | İkincil açıklamalar, meta bilgiler |
| `outline` | `#8A8277` | `#787166` | Pasif ikonlar, dipnotlar |
| `outlineVariant` | `#DDD5C7` | `#332F29` | 1px saç teli çizgiler ve ince kart kenarlıkları |
| `primary` (Prusya Mürekkebi) | `#1A3A52` | `#7EB0D5` | Ana butonlar, aktif sekme, ana vurgu |
| `onPrimary` | `#FFFDF8` | `#10202D` | Primary üzerindeki yazı/ikon |
| `primaryContainer` | `#E6EEF4` | `#1E3242` | Seçili şık zemini, aktif chip zemini |
| `onPrimaryContainer` | `#102638` | `#DCEAF5` | PrimaryContainer üzerindeki yazı/ikon |
| `secondary` (Mat Adaçayı) | `#2A6F56` | `#6BB397` | Doğru cevap, tamamlanan ders/konu |
| `onSecondary` | `#FFFDF8` | `#10261D` | Secondary üzerindeki yazı |
| `secondaryContainer` | `#E2EFE9` | `#1D3B30` | Doğru cevap/tamamlanma rozet zemini |
| `onSecondaryContainer` | `#184434` | `#D5ECE2` | SecondaryContainer üzerindeki yazı |
| `tertiary` (Günışığı Okra) | `#B85D19` | `#E59A54` | Seri, ÖSYM Çeldirici Tuzağı, PRO vurgusu |
| `onTertiary` | `#FFFDF8` | `#2B1605` | Tertiary üzerindeki yazı |
| `tertiaryContainer` | `#F9E8D6` | `#3E2712` | Çeldirici tuzağı zemini, seri/PRO rozet zemini |
| `onTertiaryContainer` | `#632E08` | `#FCE8D2` | TertiaryContainer üzerindeki yazı |
| `error` (Mat Kiremit) | `#B43C3C` | `#E07A7A` | Yanlış cevap, silme, kritik süre |
| `onError` | `#FFFDF8` | `#2E1111` | Error üzerindeki yazı |
| `errorContainer` | `#F8E3E3` | `#3E1E1E` | Yanlış şık ve hata kutusu zemini |
| `onErrorContainer` | `#661D1D` | `#FADADA` | ErrorContainer üzerindeki yazı |

`AppTheme` sabitleri olarak da şunları güncelle:
- `seedColor = Color(0xFF1A3A52)`
- `secondaryColor = Color(0xFF2A6F56)`
- `tertiaryColor = Color(0xFFB85D19)`
- `darkPrimaryColor = Color(0xFF7EB0D5)`
- `darkSecondaryColor = Color(0xFF6BB397)`
- `darkTertiaryColor = Color(0xFFE59A54)`

### 1.2 Tipografi Çifti (`google_fonts: ^8.2.1` — Doğrulanmış Türkçe Tam Destek)
`Plus Jakarta Sans` ve `Inter` tamamen kaldırılır.
- **Editoryal Başlıklar (`displayLarge`, `displayMedium`, `displaySmall`, `headlineLarge`, `headlineMedium`, `headlineSmall`):** `GoogleFonts.newsreader`
- **Gövde, UI Başlıkları, Şıklar ve Etiketler (`title*`, `body*`, `label*`):** `GoogleFonts.ibmPlexSans` (`GoogleFonts.ibmPlexSansTextTheme(base)` üzerinden)
- **`FLUTTER_TEST` Güvenlik Koruması:** Mevcut `Platform.environment.containsKey('FLUTTER_TEST')` kısa devresi aynen korunur ve aynı boyut/kalınlık tablosunu döner.

**Kesin Ölçek ve Ağırlık Tablosu (`FontWeight.w800` / `w900` YASAK — max `w700`):**

| Stil | Aile | Boyut | Ağırlık | Satır Yüksekliği | Letter Spacing |
|---|---|---|---|---|---|
| `displayLarge` | `Newsreader` | `34` | `w600` | `1.12` | `-0.6` |
| `displayMedium` | `Newsreader` | `28` | `w600` | `1.15` | `-0.4` |
| `displaySmall` | `Newsreader` | `24` | `w600` | `1.18` | `-0.3` |
| `headlineLarge` | `Newsreader` | `26` | `w600` | `1.18` | `-0.3` |
| `headlineMedium` | `Newsreader` | `23` | `w600` | `1.22` | `-0.2` |
| `headlineSmall` | `Newsreader` | `20` | `w600` | `1.25` | `-0.15` |
| `titleLarge` | `IBM Plex Sans` | `18` | `w600` | `1.25` | `-0.15` |
| `titleMedium` | `IBM Plex Sans` | `16` | `w600` | `1.30` | `-0.1` |
| `titleSmall` | `IBM Plex Sans` | `15` | `w600` | `1.30` | `0.0` |
| `bodyLarge` | `IBM Plex Sans` | `16` | `w400` | `1.55` | `0.0` |
| `bodyMedium` | `IBM Plex Sans` | `14` | `w400` | `1.48` | `0.0` |
| `bodySmall` | `IBM Plex Sans` | `12.5` | `w400` | `1.40` | `0.0` |
| `labelLarge` | `IBM Plex Sans` | `14` | `w600` | `1.20` | `0.1` |
| `labelMedium` | `IBM Plex Sans` | `12` | `w600` | `1.20` | `0.2` |
| `labelSmall` | `IBM Plex Sans` | `11` | `w600` | `1.15` | `0.4` |

### 1.3 Geometri, Köşe Yarıçapı ve Bileşen Alt Temaları
- `FlexSubThemesData` içinde: `defaultRadius: 10.0`, `cardRadius: 10.0`, `filledButtonRadius: 8.0`, `outlinedButtonRadius: 8.0`, `inputDecoratorRadius: 8.0`, `cardElevation: 0.0`, `dialogRadius: 14.0`, `bottomSheetRadius: 16.0`.
- `ThemeData` ek temaları (`theme.dart` içine ekle):
  - `dividerTheme`: `DividerThemeData(color: scheme.outlineVariant, thickness: 1, space: 1)`
  - `chipTheme`: köşe yarıçapı `8.0`, ince `1px` çerçeve (`outlineVariant`).
  - `snackBarTheme`: koyu mürekkep arka plan (`#1B1917`), sıcak kâğıt metni (`#FFFDF8`), `RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))`, `behavior: SnackBarBehavior.floating`.
  - `filledButtonTheme`: min yükseklik `48`, gölgesiz (`elevation: 0`), `borderRadius: 8`.
  - `outlinedButtonTheme`: min yükseklik `48`, `1px` `outlineVariant` kenarlık, `borderRadius: 8`.

---

## 2. FAZ 1: TEMEL ÇERÇEVE VE ORTAK BİLEŞENLER (`lib/app/` ve `lib/shared/widgets/`)

### 2.1 `lib/app/theme.dart`
- Bölüm 1.1, 1.2 ve 1.3'teki tüm token ve alt temaları uygula.
- Yorum satırlarındaki *"De-AI Prestij Paleti"* gibi eski ifadeleri *"Sabah Masası & Sınav Kitapçığı Tasarım Tokenları"* şeklinde güncelle.

### 2.2 `lib/shared/widgets/tactile_card.dart` (Sadeleştirme)
- Sınıf adı `TactileCard` ve constructor imzası (`child`, `onTap`, `padding`, `backgroundColor`, `borderColor`, `borderRadius`) **KORUNUR** (mevcut 79 çağrıyı kırmamak ve `find.byType(TactileCard)` testlerini koruyup sadeleştirmek için).
- **Görsel değişiklikler:**
  - Varsayılan `borderRadius` = **`10.0`** (eskiden `18.0`).
  - `boxShadow` listesini **TAMAMEN KALDIR** (`offset(0, 3.0)` Duolingo dudağı yok!).
  - `border` kalınlığı `1.5` yerine **`1.0`**.
  - İsteğe bağlı `bool hasShadow = false` parametresi koyma — hiç gölge yok, sadece net 1px saç teli çerçeve ve temiz `InkWell` basılma efekti!

### 2.3 `lib/shared/widgets/editorial_screen_header.dart` (YENİ DOSYA) ve `mascot_coach_banner.dart` TEMİZLİĞİ
- **Yeni widget:** `lib/shared/widgets/editorial_screen_header.dart` içinde `EditorialScreenHeader` (`StatelessWidget`) oluştur.
  - Parametreler:
    - `final String? eyebrow;` (üstte küçük tracking'li metin, ör. `'KPSS LİSANS · GENEL KÜLTÜR'`)
    - `final String title;` (`Newsreader` `headlineMedium` ile render edilir)
    - `final String? subtitle;` (`bodyMedium`, `onSurfaceVariant`, max 2 satır)
    - `final List<String>? studyTips;` (Varsa, başlık satırının sağında zarif bir `PhosphorIconsRegular.bookOpenText` "Not" ikon butonu görünür; tıklanınca `showModalBottomSheet` içinde `studyTips` maddelerini sade bir liste olarak açar — böylece `MascotMood.coachTips` içindeki tüm değerli KPSS bilgileri korunur, ekranda kartal kutusu gösterilmez!)
    - `final Widget? trailing;` (opsiyonel sağ yan aksiyon)
  - Görünüm: **Kutu/kart çerçevesi YOK!** Doğrudan kâğıt zemin üzerinde sol hizalı tipografi, altta `12px` boşluk ve `Divider(height: 1)` (veya isteğe bağlı `bool showDivider = true`).
- **Eski `mascot_coach_banner.dart`:**
  - Tüm ekranlardan (`16` dosya, `18` çağrı noktası) `MascotCoachBanner` kaldırılıp `EditorialScreenHeader` ile değiştirilir.
  - Ancak değerli bilgi deposu olan `KpssStudyTips` (eski `MascotMood.coachTips` metinleri — başlarındaki `'💡 '` emojisi temizlenmiş olarak!) `lib/core/constants/kpss_study_tips.dart` altına (veya `editorial_screen_header.dart` içinde sade bir `enum StudyTipCategory`) taşınır. **Not:** `lib/shared/` altında `widgets/` dışında klasör açma yasağına dikkat et (`lib/core/constants/` veya `lib/shared/widgets/editorial_screen_header.dart` içinde tut)!
  - Hiçbir yerde kullanılmayan `lib/shared/widgets/mascot_coach_banner.dart` dosyasını **SİL**.
  - `test/mascot_coach_banner_test.dart` dosyasını `test/editorial_screen_header_test.dart` olarak yeniden yaz (tipografi, eyebrow, `studyTips` modal sheet açılışı testleri).

### 2.4 `lib/shared/widgets/page_header.dart` & `section_title.dart` & `empty_state_view.dart`
- `PageHeader`: Soldaki `48x48` `primaryContainer` kare kutuyu (`Icon Tile`) KALDIR! Başlığı `Newsreader` `headlineSmall`, alt başlığı `bodyMedium` (`onSurfaceVariant`), opsiyonel ikonu kutusuz sade `20px` `PhosphorIcon` yap veya `EditorialScreenHeader`'a yönlendir.
- `SectionTitle`: Üst/alt padding `EdgeInsets.only(top: 8, bottom: 10)`, stil `textTheme.labelMedium?.copyWith(color: colorScheme.onSurfaceVariant, letterSpacing: 0.7)` veya `textTheme.titleMedium` (`w600` — bağıran `w800` yok!). Bölüm başlıkları sade ve keskin olsun; sağda opsiyonel `trailing` aksiyonu destekleyebilir.
- **YENİ `lib/shared/widgets/empty_state_view.dart`:** Kutu/maskot olmadan, ortalanmış sade `PhosphorIcon` (`32px`, `outline`), `Newsreader` `titleLarge` başlık, `bodyMedium` açıklama ve opsiyonel tek `OutlinedButton` ile tüm boş durumlarda (`MistakesScreen`, `FlashcardsScreen`, `QuizHistoryScreen`, `AdminReportsScreen`) ortak kullanılacak bileşen.

### 2.5 `lib/app/widgets/app_top_bar.dart` ve `app_navigation_bar.dart`
- **`AppTopBar`:**
  - Soldaki `tugrul_coach.png` avatar kutusunu (`Container` + `ClipRRect` + `Image.asset`) **TAMAMEN SİL**.
  - Yerine sol tarafta `Newsreader` `headlineSmall` ile **`title`** (ana sayfada `'Kadro'`, yanında `4px` küçük bir `colorScheme.tertiary` daire/nokta veya sade ince çizgili `PhosphorIconsRegular.sunHorizon` `18px` amblem).
  - Sağdaki tombul `borderRadius: 20` iki oval pill (`0/30` ve `PRO`) yerine:
    - Sayaç: `Container` `borderRadius: 6`, `color: colorScheme.surfaceContainerLow`, `border: Border.all(color: colorScheme.outlineVariant)`, `PhosphorIconsRegular.checkCircle` (`14px`) + `'${stats.totalSolved}/${stats.dailyGoal}'` (`tabularFigures`).
    - PRO butonu: `borderRadius: 6`, `prefs.isPro` ise `tertiaryContainer` + `onTertiaryContainer`, değilse `surface` + `1px` `outlineVariant` çerçeve, `PhosphorIconsFill.crown` (`13px`) + `'PRO'`.
  - `AppBar` altına `bottom: const PreferredSize(preferredSize: Size.fromHeight(1), child: Divider(height: 1))` ekle.
- **`AppNavigationBar`:**
  - Yüzen kapsülü (`Padding(fromLTRB(hPadding, 4, hPadding, 12))`, `borderRadius: 28`, `blurRadius: 20` `BoxShadow`, `ClipRRect(borderRadius: 26)`) **TAMAMEN KALDIR**.
  - Yerine: Ekran tabanına tam oturan (`width: double.infinity`), arka planı `colorScheme.surface`, üst kenarı `Border(top: BorderSide(color: colorScheme.outlineVariant, width: 1))` olan temiz alt menü.
  - `NavigationBar`: `height: 62`, `indicatorColor: Colors.transparent` (veya `colorScheme.primaryContainer.withAlpha(140)` ve `indicatorShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))`).
  - Seçili olmayan ikonlar `PhosphorIconsRegular.*` (`color: onSurfaceVariant`), seçili olan ikonlar `PhosphorIconsFill.*` (`color: primary`). Etiketler aynen korunur: `'Ana Sayfa'`, `'Dersler'`, `'Pratik'`, `'Denemeler'`, `'İstatistik'`, `'Profil'`.

### 2.6 `lib/app/router.dart`
- Mevcut 6 tab route'u (`/`, `/lessons`, `/practice`, `/exams`, `/stats`, `/profile`) ve diğer route'lar aynen korunur.
- `GoRouter(...)` içine `errorBuilder` ekle: Bulunamayan route için temiz bir 404 ekranı (`'Sayfa bulunamadı'` + `'Ana sayfaya dön'` butonu).

---

## 3. FAZ 2: TÜM EKRANLARIN YENİDEN KURGULANMASI (`lib/features/`)

> **GENEL YERLEŞİM KURALLARI (TÜM EKRANLARDA GEÇERLİ):**
> 1. `flutter_animate` (`.animate().fadeIn()...`) listelerdeki kartlardan **KALDIRILIR** (sıfır gereksiz giriş animasyonu).
> 2. **Kart içinde kart YASAK:** Bir `TactileCard` içine çerçeveli başka `Container(border: ...)` koyma. Aralarda `Divider(height: 1)` veya düz boşluk kullan.
> 3. **Icon Tile YASAK:** Liste satırlarında ve kartlarda ikonları renkli kare kutular (`Container(color: *Container, borderRadius: 12)`) içine hapsetme; doğrudan çıplak `20px` `PhosphorIcon` olarak yerleştir.
> 4. **AI Kartal PNG'leri (`assets/images/mascot/tugrul_*.png`)** hiçbir UI widget'ında çağrılmaz!

### 3.1 `lib/features/home/presentation/home_screen.dart`
1. `MascotCoachBanner` yerine `EditorialScreenHeader`:
   - `eyebrow`: `'KPSS LİSANS · GENEL KÜLTÜR'`
   - `title`: `(stats.dailySolvedCount >= stats.dailyGoal && stats.dailyGoal > 0) ? 'Günlük hedef tamamlandı' : 'Hoş geldin'` *(Not: `'Hoş geldin'` kelimesi mevcut `widget_test.dart` sözleşmesi içindir; istersen `'Hoş geldin'` koru veya testle birlikte `'Bugünkü çalışma'` yap — **KESİN KARAR:** `'Bugünkü çalışma'` yap ve `test/widget_test.dart` içinde güncelle!)*
   - `subtitle`: `stats.dailySolvedCount == 0 ? 'Bugün henüz soru çözülmedi. Kısa bir konu testiyle başlayabilirsin.' : 'Bugün ${stats.dailySolvedCount} soru çözdün. Hedefe ${remaining} soru kaldı.'`
   - `studyTips`: `StudyTipCategory.home` (sağ üstteki `"Not"` ikonuyla açılır).
2. `_DailyGoalCard` yeniden tasarımı (Artık asimetrik **Tipografik Odak Bloğu**):
   - Kalın yuvarlak `CircularProgressIndicator` gauge ve `'Hedef Takibi'` turuncu pill rozeti KALDIRILIR!
   - `TactileCard` içinde sade düzen:
     - Sol: Küçük etiket `'Bugünkü hedefin'` (`labelMedium`), altında büyük `Newsreader` `displaySmall` ile **`'$solved / $goal soru'`**.
     - Sağ: Büyük `Newsreader` `headlineMedium` ile **`'%$percent'`** (kalın halka yok!).
     - En altta tam genişlikte `4px` yüksekliğinde düz `LinearProgressIndicator` (`borderRadius: 2`).
3. `_ExamAndPomodoroBanner` yeniden tasarımı (3 ayrı `_CountdownMetricBox` kutusu SİLİNİR):
   - Tek `TactileCard` içinde üstte başlık satırı (`target == KpssExamTarget.lisans ? 'KPSS 2027: ${target.shortTitle}' : target.title`, `⏳` emojisi YOK!) ve sağda sade `TextButton` `'Değiştir'`.
   - Ortada **3 kutu yerine tek yatay tipografik satır** (`Row` içinde ince dikey `SizedBox(height: 28, child: VerticalDivider())` ayırıcılarla): `${remaining.years} yıl`, `${remaining.months} ay`, `${remaining.days} gün` (`Newsreader` `titleLarge` rakam + küçük `labelSmall` birim).
   - Altta: `'Toplam ${remaining.totalDays} gün · ${pomodoro.formattedTime} odak'` + sağda sade küçük `OutlinedButton` `'Sayaç'`.
   - Dipnot (`osymDisclaimer`): tek satır `bodySmall` (`outline`), kutusuz.
4. `_SmartRemindersCard` & `_ReminderItem`:
   - `SectionTitle('Hatırlatıcılar')` (eski `'Görev & Durum Hatırlatıcıları'`).
   - `_ReminderItem` içindeki renkli kare ikon kutusu (`Container(padding: 10, color: iconBgColor)`) SİLİNİR -> doğrudan çıplak `PhosphorIcon(icon, size: 20, color: colorScheme.primary)` konur!
   - `.animate().fadeIn()` SİLİNİR.
5. `lib/features/planner/presentation/widgets/home_daily_plan_card.dart`:
   - İçindeki gri çerçeveli şerit (`Container(color: surfaceContainerHighest.withAlpha(90), border: ...)`) çerçevesiz ince satıra dönüştürülür, `PhosphorIconsDuotone.sparkle` -> `PhosphorIconsRegular.slidersHorizontal`, `'Ayarla ▾'` -> `'Düzenle'`.

### 3.2 `lib/features/lessons/presentation/lessons_screen.dart` & `lesson_topics_screen.dart` & `topic_tests_screen.dart`
- **`LessonsScreen`:**
  - `MascotCoachBanner` -> `EditorialScreenHeader(eyebrow: 'MÜFREDAT · 60 SORU', title: 'Dersler', subtitle: 'Tarih, Coğrafya, Vatandaşlık ve Güncel Bilgiler konu testleri.')`.
  - `_LessonCard`: Hem dairesel `LessonProgressRing` hem altta ikinci `LinearProgressIndicator` aynı bilgiyi iki kez tekrarlıyor! **`LessonProgressRing` içindeki yuvarlak daire kutusunu sadeleştir veya sol tarafta sade `22px` ikon + altta tek temiz `LinearProgressIndicator` kullan** (veya `LessonProgressRing` kalın mavi dolguyu çıkarıp sadece ince `2.5px` halka + kutusuz ikon çizsin).
  - `'0 / $totalTests Test (%0) · Hemen Başla ▶'` -> `'0 / $totalTests test'` (veya `'$solvedCount / $totalTests test (%$percent)'`), sağda sadece `PhosphorIconsRegular.caretRight`. ▶ ok karakteri ve küçük hap rozet kutusu kaldırılır.
  - `.animate().fadeIn()` SİLİNİR.
- **`LessonTopicsScreen`:**
  - `MascotCoachBanner` -> `EditorialScreenHeader(eyebrow: '${lesson.name.toUpperCase()}', title: '${lesson.name} konuları', subtitle: '${lesson.topics.length} konu · sırayla veya seçerek çöz.', studyTips: ...)`.
- **`TopicTestsScreen`:**
  - `MascotCoachBanner` -> `EditorialScreenHeader`.
  - `lib/features/quiz/data/models/test_difficulty_tier.dart`: Zorluk isimlerinden emojiler (`🌱`, `🏛️`, `⚡`, `🔥`) **KALDIRILIR** -> `'Basit Alıştırma'`, `'Tam Sınav Ayarı'`, `'Net Sıçratan'`, `'Kurtlar Sofrası'`.

### 3.3 `lib/features/practice/presentation/practice_hub_screen.dart`
Mevcut 9 adet birbirinin kopyası `TactileCard` + renkli `Icon Tile` yığını **4 farklı ritimde bölüme** ayrılır:
1. `EditorialScreenHeader(eyebrow: 'ANTRENMAN', title: 'Çalışma türleri', subtitle: 'Soru çözümü, kavram tekrarı ve süreli pratik modları.', studyTips: StudyTipCategory.practice)`
2. **Bölüm 1 — Birincil Pratik (2 Sütun Sade Kartlar, İkon Kutusu Yok!):**
   - `Konu testi` (`'10–20 soru'`) ve `Deneme sınavı` (`'65 dakika'`).
   - Kartların içinde renkli ikon kutusu ve oval rozet yok; üstte küçük `labelSmall` meta (`10–20 SORU`), altında `Newsreader` `titleLarge` başlık, 1 satır açıklama, altta ince `'Başla →'` linki.
3. **Bölüm 2 — Tekrar ve Kavramlar (Kart Yığını Yerine Tek Çerçeveli Liste!):**
   - `SectionTitle('Tekrar ve kavramlar')`
   - Tek bir `TactileCard(padding: EdgeInsets.zero)` içinde `Divider(height: 1)` ile ayrılmış **3 liste satırı** (kutusuz düz `PhosphorIcon` + başlık + kısa açıklama + sağda `caretRight`):
     1. `Bilgi kartları` — Önünde soru, arkasında kısa cevap
     2. `Yanlış defteri` — Yanlış yaptığın soruları tekrar çöz
     3. `Kavram eşleştir` — Tarih, Coğrafya ve Vatandaşlık terimleri
4. **Bölüm 3 — Sınav Odaklı Araçlar (Asimetrik Dikkat Çekici Şeritler):**
   - `ÖSYM Çeldirici Avı`: Sol kenarı `3px` `colorScheme.tertiary` çizgili düz kart (`'Tuzak Sorular'`).
   - `Harita Atölyesi`: **Hardcoded `Color(0xFF10B981)` TAMAMEN SİLİNİR**, yerine `colorScheme.secondary` kullanılır!
   - `60 Saniyede Doğru / Yanlış` (eski `'60 Saniyede Pençe'`): Sadece sade aksiyon satırı.
   - `Pomodoro & Sınav Sayacı`: Sade satır, `'Flip & Halka Saat'` yeşil hap rozeti düz metin alt başlığa indirilir.

### 3.4 `lib/features/exams/presentation/exams_screen.dart`
- `MascotCoachBanner` -> `EditorialScreenHeader(eyebrow: 'GENEL KÜLTÜR PROVASI', title: 'Deneme sınavları', subtitle: '60 soru, 65 dakika ve 4 yanlış 1 doğru kuralıyla gerçek sınav deneyimi.', studyTips: StudyTipCategory.exams)`.
- `'Sınav düzeni'` 3 satırlı ağır liste kartı yerine **tek kompakt 3 sütunlu yatay cetvel** (`60` / `Soru sayısı` | `65 dk` / `Süre` | `4Y = 1D` / `Net hesabı` — `VerticalDivider` ile bölünmüş, sıfır `ListTile` kalabalığı!). *(Dikkat: `test/exam_timer_test.dart` içindeki `'Sınav düzeni'`, `'Soru sayısı'`, `'60'`, `'Süre'`, `'65 dakika'`, `'Net hesabı'`, `'4 yanlış 1 doğruyu götürür'` metinlerini korumak için etiketleri birebir bu metinlerle yaz!)*
- `_ExamPackCard`: Solundaki renkli ikon karesini kaldır, `badgeText` hapını ince `1px` çerçeveli `6px` etikete dönüştür. `.animate().fadeIn()` SİLİNİR.

### 3.5 `lib/features/stats/presentation/stats_screen.dart` & `quiz_session_detail_screen.dart`
- `MascotCoachBanner` -> `EditorialScreenHeader`.
- KPI sayıları (`Çözülen soru`, `Doğru oranı`, `Ort. süre`) büyük `Newsreader` `headlineMedium` tipografisiyle yazılır; ikon kutuları sadeleştirilir.
- Leaderboard: `'🥇'`, `'🥈'`, `'🥉'` emojileri **KALDIRILIR** -> `'1.'`, `'2.'`, `'3.'` `Newsreader` sıra numaraları konur.
- `fl_chart` `BarChart`: Bar renkleri tema tokenlarından (`colorScheme.primary`, `secondary`, `tertiary`) alınır, grid çizgileri `colorScheme.outlineVariant`.

### 3.6 `lib/features/quiz/presentation/quiz_screen.dart`, `option_tile.dart`, `quiz_result_screen.dart`, `victory_story_card.dart`
- **`OptionTile` (`option_tile.dart`):**
  - `Icons.check_circle` -> `PhosphorIconsFill.checkCircle`
  - `Icons.cancel` -> `PhosphorIconsFill.xCircle`
  - `borderRadius` `12.0` -> `10.0`.
  - Sol harf rozeti (`A`–`E`): `CircleAvatar` yerine `28x28` sade `borderRadius: 6` kutu (seçilmediğinde `surfaceContainerLow` + `1px` `outlineVariant` kenarlık, seçildiğinde `primary`).
- **`QuizScreen` (`quiz_screen.dart`):**
  - `_QuestionCard`: Soru metni `textTheme.bodyLarge` (`height: 1.58`), temiz `colorScheme.surface` üzerinde.
  - `_ExplanationCard`: `Icons.lightbulb_outline` -> `PhosphorIconsRegular.bookOpenText`. `distractorTrap` kutusu sol kenarında `3px` `colorScheme.tertiary` çizgili `tertiaryContainer` yüzeyi, `PhosphorIconsBold.warningCircle`.
  - `_ExamTimerBadge`: `Icons.timer_outlined` -> `PhosphorIconsRegular.timer`, `borderRadius: 8`.
  - `_QuestionImageCard` ve Zoom Dialog içindeki `Colors.black` / `Colors.white` / `Colors.grey` yerine okunabilirliği koruyan `colorScheme.scrim` / `onInverseSurface` veya tema uyumlu koyu örtü.
- **`QuizResultScreen` (`quiz_result_screen.dart`):**
  - `MascotCoachBanner` yerine üstte büyük tipografik **`Net Skor Başlığı`** (`Newsreader` `displayLarge` ile `'${netDisplay} Net'`, altında doğru/yanlış/boş ve ders dökümü).
  - Share metnindeki `🦅`, `📸` emojileri temizlenir.
  - `'Zafer Karneni Paylaş 📸'` -> `'Sonucu Paylaş'`.
- **`VictoryStoryCard` (`victory_story_card.dart`) — BÜYÜK REVİZYON:**
  - `LinearGradient` ve `tugrul_victory.png` **TAMAMEN SİLİNİR**.
  - Yerine **basılı akademi sonuç belgesi** estetiği:
    - Düz `colorScheme.surface` (`#FFFDF8` / `#1D1B18`) zemini, çift çerçeve (`Border.all(color: colorScheme.primary, width: 1.5)`, içte `Padding(6)` + ikinci ince `1px` `outlineVariant` çerçeve).
    - Üstte tracking'li başlık: `'KADRO · KPSS GENEL KÜLTÜR'`.
    - Ortada büyük `Newsreader` `displayLarge` skor: `'$netDisplay NET'` ve altında `'60 soru üzerinden'`.
    - İnce yatay çizgiler arasında 3 sütun: `Doğru` | `Yanlış` | `Başarı`.
    - Altta emojisiz derece etiketi (`result.net >= 45 ? 'KADRO DERECE ADAYI' : 'HEDEF 60\'TA 60'`) ve sade imza `'kadro.app'`.

### 3.7 Profil, Paywall, Auth, Onboarding, Yanlış Defteri, Bilgi Kartları, Oyunlar, Harita, Pomodoro ve Sistem Diyalogları
- **`ProfileScreen` (`profile_screen.dart`):**
  - `PageHeader` -> `EditorialScreenHeader`.
  - `_ProBannerCard` ve `_ProBadgeCard` içindeki `tugrul_pro.png` (2 yer) ve `Icons.star`, `Icons.workspace_premium`, `Icons.arrow_forward_ios` SİLİNİR -> `PhosphorIconsFill.crown` (`20px`, kutusuz) + `'Kadro PRO Üyesi'` (👑 emojisi SİLİNİR).
  - Ayar satırlarındaki tüm `Icons.*` (`person`, `flag_outlined`, `today_outlined`, `palette_outlined`, `tune_outlined`, `notifications_outlined`, `info_outline`, `check`) -> `PhosphorIconsRegular.*` ve `PhosphorIconsBold.check`.
- **`CandidateHeroCard` (`candidate_hero_card.dart`):**
  - `tugrul_coach.png` **TAMAMEN SİLİNİR**. Yerine her zaman temiz **tipografik monogram** (`Newsreader` ile adayın baş harfi `primaryContainer` içinde, `borderRadius: 10`).
  - `_KpssCountdownStrip`: `'⏳ 2027 KPSS Lisans: '` -> `'2027 KPSS Lisans: '` (emoji yok!).
  - `'Hedef Sihirbazını Aç'` -> `'Hedefi Düzenle'` (ve `test/profile_screen_test.dart` güncelle).
- **`AchievementShowcase` & `achievement_badge.dart`:**
  - 6 madalya başlığındaki tüm emojiler (`🌱`, `⚡`, `🔥`, `🏛️`, `🌙`, `🛡️`) ve `'✅ Madalya Açıldı'` / `'🔒 Kilitli'` emojileri SİLİNİR.
  - Madalya isimleri yetişkinleşir: `'İlk Adım'`, `'Yüksek İsabet'`, `'7 Günlük Seri'`, `'Tarih Uzmanı'`, `'Gece Çalışması'`, `'Çeldirici Avcısı'`.
- **`PaywallScreen` (`paywall_screen.dart`):**
  - `tugrul_pro.png` ve 80x80 çerçevesi SİLİNİR. Yerine `EditorialScreenHeader` stili sade üst blok + `PhosphorIconsRegular.sealCheck` + `'Sınırsız KPSS Hazırlığı'` başlığı (eski `'KPSS Hazırlığını Zirveye Taşı'` yerine; `paywall_and_profile_test.dart` güncellenecek).
  - `Icons.star`, `Icons.play_circle_outline` -> `PhosphorIconsFill.crown`, `PhosphorIconsBold.playCircle`.
- **`AuthScreen` (`auth_screen.dart`):**
  - `MascotCoachBanner` -> `EditorialScreenHeader`.
  - `title` ve mesajlardan yapay `'Kadro Ailesine Katıl!'` / `'Tekrar Hoş Geldin!'` yerine `'Yeni Hesap Oluştur'` / `'Hesabına Giriş Yap'`; `'✅'` / `'❌'` emojileri SİLİNİR.
- **`OnboardingScreen` (`onboarding_screen.dart`):**
  - 3 adımdaki `MascotCoachBanner` -> `EditorialScreenHeader`, `'KPSS Hedef Sihirbazı'` -> `'Çalışma Hedefi'`.
- **`MistakesScreen` (`mistakes_screen.dart`):**
  - `tugrul_detective.png` (2 yer) SİLİNİR! Boş durumda `EmptyStateView` kullanılır (`'Yanlış defterinde bekleyen soru yok'`).
  - `Icons.check_circle_outline`, `Icons.bookmark_remove_outlined`, `Icons.delete_outline`, `Icons.check_circle` -> `PhosphorIconsRegular.checkCircle`, `PhosphorIconsRegular.bookmarks`, `PhosphorIconsRegular.trash`, `PhosphorIconsFill.checkCircle`.
  - `'🔒'`, `'🎯'`, `'👑'`, `'⚠️'` emojileri SİLİNİR; `⚠️ ÖSYM Çeldirici Tuzağı:` metni emojisiz `'ÖSYM Çeldirici Tuzağı:'` olur.
- **`FlashcardsScreen` (`flashcards_screen.dart`):**
  - Tüm `Icons.*` (`info_outline`, `refresh`, `check`, `touch_app_outlined`, `check_circle_outline`, `check_circle`, `replay`) -> `PhosphorIcons*`. Boş filtre durumunda `EmptyStateView`.
- **`TrueFalseBlitzScreen` & `ConceptMatchScreen` (`features/games/`):**
  - `MascotCoachBanner` -> `EditorialScreenHeader` (özet görünümünde).
  - `'60 Saniyede Pençe'` -> `'60 Saniyede Doğru / Yanlış'`, `'PENÇE DÜELLOSU BİTTİ'` -> `'OTURUM TAMAMLANDI'`, `'Düello Tamamlandı!'` -> `'Oturum Tamamlandı'`, `'Tebrikler, Doğru!'` -> `'Doğru'`, `'Dikkat, Yanlış!'` -> `'Yanlış'`.
- **`MapPracticeHubScreen` & `MapChallengeScreen` (`features/map_practice/`):**
  - Tüm `LucideIcons.*` (özellikle `LucideIcons.sparkles`!) -> `PhosphorIcons*`.
  - Tüm hardcoded `Color(0xFF2563EB)`, `Color(0xFF10B981)`, `Color(0xFFEF4444)`, `Color(0xFFD97706)`, `Color(0xFF1E293B)`, `Color(0xFFF1F5F9)`, `Color(0xFF475569)`, `Colors.white` -> `colorScheme.primary`, `colorScheme.secondary`, `colorScheme.error`, `colorScheme.tertiary`, `colorScheme.surface`, `colorScheme.surfaceContainerLow`, `colorScheme.onSurfaceVariant`, `colorScheme.onPrimary`!
  - `map_practice_data.dart` içindeki `highlightColor` hex değerleri varsa tema-duyarlı enum/renk rolüne çekilir veya harita katmanına özel sabit harita tonu olarak dokümante edilir.
- **`PomodoroStudioScreen` (`pomodoro_studio_screen.dart`):**
  - Flip Clock mekaniği korunur, kart kenarlıkları `10px` radius + `1px` çerçeveye çekilir; metin/ikon içindeki emojiler (`🎯`, `📱`, `📚`, `🕒`, `📅`, `🎨`) temizlenir (`_PomodoroSetupTab` üzerindeki `'Kadro Koçu Taktik Önerisi'` -> `'Çalışma Önerisi'`).
- **Soru Diyagram Kartları (`climate_chart_card.dart`, `geo_diagram_card.dart`, `population_pyramid_card.dart`, `sun_diagram_card.dart`, `turkey_map_card.dart`):**
  - Tüm `LucideIcons.*` -> `PhosphorIconsRegular.*` (`cloudRain`, `magnifyingGlassPlus`, `drop`, `thermometer`, `calendar`, `x`, `mountains`, `users`, `briefcase`, `heart`, `sun`, `mapTrifold`, `sparkle` yerine `info`!).
  - Kart arka planlarındaki hardcoded `0xFF1E293B` / `0xFFF8FAFC` / `0xFF2563EB` -> `colorScheme.surface`, `colorScheme.surfaceContainerLow`, `colorScheme.primary`.
  - `'💡 Çift parmakla yakınlaştırabilirsiniz'` -> `'Çift parmakla yakınlaştırabilirsiniz'` (`💡` emojisi silinir).
- **`ForceUpdateDialog` & `MaintenanceScreen` & `NotificationService` & `ReportQuestionBottomSheet`:**
  - `ForceUpdateDialog`: `'Güncelleme Gerekli 🚀'` -> `'Güncelleme Gerekli'`, `'Yeni Sürüm Yayında! 🌟'` -> `'Yeni Sürüm Hazır'`.
  - `MaintenanceScreen`: `'Kadro Kısa Bir Bakımda 🛠️'` -> `'Planlı Bakım'`.
  - `NotificationService`: `'Kadro Koçun 🦅'` -> `'Kadro'`, `'Pazar KPSS Deneme Saati ☕'` -> `'Haftalık KPSS Deneme Vakti'`, `'🔥 $streakDays Günlük Serin Tehlikede!'` -> `'$streakDays günlük serini koru'`.
  - `ReportQuestionBottomSheet`: `Icons.close` -> `PhosphorIconsBold.x`.
- **Diğer Tüm Kalan Emojiler (`exams_screen.dart`, `lesson_topics_screen.dart`, `study_planner_screen.dart`, `auto_study_program_modal.dart`):**
  - `🔒`, `✅`, `🎯`, `⏳`, `▶` dahil kullanıcıya görünen UI string'lerindeki tüm emojileri temizle (`docs/soru_havuzu` ve soru içerikleri hariç; sadece UI metinleri!).

---

## 4. FAZ 3: DOKÜMAN VE TEST SENKRONİZASYONU

### 4.1 Proje Anayasası ve Doküman Güncellemesi
1. `design-system/kadro/MASTER.md`: Eski Lacivert/Teal/Altın, Plus Jakarta Sans/Inter, Tactile 3D dudak ve Tuğrul maskot kurallarını kaldır; Bölüm 1'deki **"Sabah Masası & Sınav Kitapçığı"** (`#F7F4ED`, `#1A3A52`, `#2A6F56`, `#B85D19`, `Newsreader` + `IBM Plex Sans`, `10px` radius, sıfır maskot banner) kurallarıyla tamamen güncelle.
2. `GEMINI.md`: Bölüm `🎨 Arayüz (UI/UX) & Marka Kimliği Kuralları` altındaki renk ve font referanslarını (`Newsreader` + `IBM Plex Sans`, `#1A3A52` + `#B85D19`) yeni sisteme göre güncelle.
3. `docs/task-board.md`: En sona `TASK-107` maddesini ekle ve tamamlandı olarak işaretle.
4. `pubspec.yaml`: `lucide_icons_flutter` artık `lib/` ve `test/` altında 0 kullanıma düştüğünde bağımlılıktan kaldırıp `flutter pub get` çalıştır; `flutter_launcher_icons` / `flutter_native_splash` arka plan hex'ini `#141311` veya `#F7F4ED` olarak not et (asset PNG değiştirmeden launcher'ı bozma, ama kod içinde `tugrul_` kullanımı **0** olsun).

### 4.2 Güncellenecek Test Dosyaları (Her Birinin Neyi Kontrol Ettiği Doğrulandı!)
Testleri ASLA silme veya gevşetme; yeni tasarım sözleşmesine göre birebir güncelle:

1. `test/theme_and_shell_test.dart`:
   - Renk assertion'larını yeni tokenlara (`0xFF1A3A52`, `0xFF2A6F56`, `0xFFFFFDF8`, `0xFF1B1917`, `0xFF7EB0D5`, `0xFF6BB397`, `0xFF1D1B18`, `0xFFF3EFE6`) güncelle.
   - `TextTheme` `fontSize` assertion'larını Bölüm 1.2 tablosuna (`34.0`, `28.0`, `24.0`, `26.0`, `23.0`, `20.0`, `18.0`, `16.0`, `15.0`, `16.0`, `14.0`, `12.5`, `14.0`, `12.0`, `11.0`) güncelle.
   - Alt navigasyon ikon assertion'larını `PhosphorIconsRegular.*` / `PhosphorIconsFill.house` olarak güncelle.
   - `MascotCoachBanner` test bloğunu `EditorialScreenHeader` testiyle değiştir.
2. `test/mascot_coach_banner_test.dart` -> `test/editorial_screen_header_test.dart` olarak yeniden yaz.
3. `test/widget_test.dart`: `'Hoş geldin'` -> `'Bugünkü çalışma'`, `'ANTRENMAN SAHASI'` kontrolünü `'Çalışma türleri'` ile güncelle.
4. `test/practice_hub_and_reminders_test.dart`: `'ANTRENMAN SAHASI'` kontrolünü kaldır, `'60 Saniyede Pençe'` -> `'60 Saniyede Doğru / Yanlış'`, `'Görev & Durum Hatırlatıcıları'` -> `'Hatırlatıcılar'`, `'Yanlış defteri ve çalışma modlarıyla netlerini artır'` gibi değişen metinleri senkronize et.
5. `test/home_cards_equal_height_test.dart`: `'60 Saniyede Pençe'` -> `'60 Saniyede Doğru / Yanlış'`.
6. `test/games_screen_test.dart`: `'60 Saniyede Pençe'` -> `'60 Saniyede Doğru / Yanlış'`, `'Tebrikler, Doğru!'` -> `'Doğru'`, `'Dikkat, Yanlış!'` -> `'Yanlış'`, `'Düello Tamamlandı!'` -> `'Oturum Tamamlandı'`.
7. `test/profile_screen_test.dart`: `'Hedef Sihirbazını Aç'` -> `'Hedefi Düzenle'`, `'2027 KPSS Lisans:'` emoji kontrolü varsa güncelle, `'🌱 İlk Pençe'` -> `'İlk Adım'`, `'🏛️ Tarih Fatihi'` -> `'Tarih Uzmanı'`, `'🛡️ Mayın Temizleyici'` -> `'Çeldirici Avcısı'`, `'✅ Madalya Açıldı'` -> `'Madalya Açıldı'`.
8. `test/paywall_and_profile_test.dart`: `'Kadro PRO Üyesi 👑'` -> `'Kadro PRO Üyesi'`, `'KPSS Hazırlığını Zirveye Taşı'` -> `'Sınırsız KPSS Hazırlığı'`.
9. `test/mistakes_screen_test.dart`: `'Yanlış defterin tertemiz!'` -> `'Yanlış defterinde bekleyen soru yok'`, `Icons.delete_outline` -> `PhosphorIconsRegular.trash`.
10. `test/lessons_screen_test.dart`: `'Hemen Başla ▶'` kontrolünü yeni `'0 / 35 test'` / `'Başla'` formatına göre güncelle.
11. `test/exam_countdown_test.dart`, `test/exam_timer_test.dart`, `test/quiz_result_test.dart`, `test/auth_screen_test.dart`, `test/overflow_fix_test.dart`, `test/responsive_layout_test.dart`, `test/pomodoro_studio_test.dart`, `test/flashcards_screen_test.dart`: Değişen metin veya emoji kalıntısı varsa senkronize et (ör. `test/overflow_fix_test.dart` hem 360px hem 390px hem 768px taşma olmadığını doğrulamaya devam etmeli).

---

## 5. FAZ 4: DOĞRULAMA KAPISI (ZORUNLU KONTROLLER)

Aşağıdaki grep komutlarının tamamı `C:\projelerim\gunisigi\lib` altında **SIFIR EŞLEŞME** vermeden işi bitmiş sayma (bilimsel `CustomPainter` diyagram içi renkler ve `app/theme.dart` kendi dosyası hariç):

1. `LucideIcons` -> **0 eşleşme**
2. `Icons\.` (Material Icons) -> **0 eşleşme**
3. `MascotCoachBanner` / `tugrul_` (UI widget dosyalarında) -> **0 eşleşme**
4. `sparkles|sparkle` -> **0 eşleşme**
5. `LinearGradient|RadialGradient|SweepGradient` (`lib/features/` ve `lib/app/` içinde; bilimsel harita/iklim painterları hariç) -> **0 eşleşme**
6. `\.animate\(` (`flutter_animate` liste kartı giriş animasyonları) -> **0 eşleşme**
7. `FontWeight\.w800|FontWeight\.w900` -> **0 eşleşme**
8. `plusJakartaSans|GoogleFonts\.inter` -> **0 eşleşme**
9. UI metinlerinde emoji (`🚀|✨|🌟|🛠️|🔥|⏳|🎯|🌱|🏛️|⚡|🦅|📸|📲|✅|❌|🔒|👑|💡|🥇|🥈|🥉|☕|▶`, soru dataları hariç) -> **0 eşleşme**
10. `Color\(0x` (`lib/app/theme.dart` ve bilimsel diyagram painter dosyaları hariç UI widget'larında) -> **0 eşleşme**

Son olarak sırasıyla çalıştır ve çıktıları raporla:
```powershell
cd C:\projelerim\gunisigi
dart format lib test
flutter analyze
flutter test
```
Üç komut da **0 uyarı / 0 hata / %100 yeşil test** döndüğünde görevi teslim et.
