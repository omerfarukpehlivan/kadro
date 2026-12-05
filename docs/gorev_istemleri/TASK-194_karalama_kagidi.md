# TASK-194 — Karalama Kâğıdı (Soru Çözüm Alanı) · Mobil & Web Uygulama Spesifikasyonu

- **Durum:** ⏳ Planlandı · 🌐 Web ❌ · 📱 Mobil ❌
- **Tarih / Yazan:** 2026-12-05 · Claude (baş mimar). Kaynak: kullanıcının "tablette matematik sorusunu kalemle çözebileceği alan" isteği.
- **Amaç:** Aday, özellikle Matematik & Geometri sorularında, soruyu ekrandan ayırmadan **kâğıt gibi bir alana kalemle/parmakla yazarak** çözebilsin. Tablette soru sol üstte küçülür, kalan alan çizim kâğıdı olur; telefonda soru üstte açılır-kapanır bir şerit olur, kâğıt altta kalır.
- **Platform Uygulanabilirliği:** Ortak (iki platform). Supabase değişikliği yok.

> **Bu doküman neden bu kadar ayrıntılı?** Kodu yazacak agent hiçbir karar vermesin diye. Dosya yolları, sınıf/fonksiyon adları, sabit değerler, Türkçe metinler ve test vakaları **kesindir**. Agent buradan sapmamalı; gerçekten çözülemeyen bir çelişki görürse durup sormalı.

---

## 0. Kodlayacak agent'a verilecek istemler (kopyala-yapıştır)

İki istem birbirinden bağımsızdır; ayrı oturumlarda, istenirse aynı anda verilebilir. Ortak fixture dosyasını (`docs/parity_fixtures/scratchpad.json`) hangisi önce çalışırsa o oluşturur, diğeri yalnızca aynı olduğunu doğrular.

**📱 Mobil (bu depo, `kadro`):**

```text
GÖREV: TASK-194 — Karalama Kâğıdı (Mobil / Flutter)
docs/gorev_istemleri/TASK-194_karalama_kagidi.md dosyasını baştan sona oku.
§3 "Ortak Sözleşme" ve §4 "Mobil Kapsamı" bölümlerini BİREBİR uygula; §2 kullanıcı deneyimi kurallarına uy.
Dosyadaki dosya yolları, sınıf/metot adları, sabitler, Türkçe metinler ve test vakaları kesindir.
Kendi başına mimari karar alma, yeni paket ekleme, kapsam dışına çıkma (§1.3 "Kapsam dışı" maddelerini yapma).
Çözemediğin bir çelişki görürsen dur ve sor.
Bitince §4.12 doğrulama adımlarını çalıştır (format, analyze 0 hata, testler yeşil),
docs/task-board.md içinde TASK-194 satırında YALNIZCA "Mobil de Yapıldı" kolonunu ✅ yap ve Durum'u yeniden hesapla.
Commit etme; yaptıklarını ve doğrulama çıktısını özetle.
```

**🌐 Web (`../kadro-web`):**

```text
GÖREV: TASK-194 — Karalama Kâğıdı (Web / Next.js)
../kadro/docs/gorev_istemleri/TASK-194_karalama_kagidi.md dosyasını baştan sona oku.
§3 "Ortak Sözleşme" ve §5 "Web Kapsamı" bölümlerini BİREBİR uygula; §2 kullanıcı deneyimi kurallarına uy.
kadro-web/AGENTS.md kurallarına uy. Dosyadaki dosya yolları, adlar, sabitler, Türkçe metinler ve test vakaları kesindir.
Yeni npm paketi ekleme (radix-ui ve sonner zaten var). Kapsam dışına çıkma (§1.3).
Çözemediğin bir çelişki görürsen dur ve sor.
Bitince §5.12 doğrulama adımlarını çalıştır (lint, tsc, test:parity, tarayıcıda 3 ekran boyutu),
../kadro/docs/task-board.md içinde TASK-194 satırında YALNIZCA "Web de Yapıldı" kolonunu ✅ yap ve Durum'u yeniden hesapla.
Commit etme; yaptıklarını ve doğrulama çıktısını özetle.
```

---

## 1. Ürün Kararı

### 1.1 Ad: "Karalama Kâğıdı" (mod değil)
Kullanıcının istediği "soru çözme modu", uygulamada **"Karalama Kâğıdı"** adıyla açılıp kapanan bir çalışma alanıdır. "Mod" kelimesi kullanılmaz, çünkü uygulamada zaten **Öğrenme Modu / Sınav Modu** var (`QuizMode`); ikisi karışırdı. Karalama kâğıdı iki modda da açılabilir (gerçek ÖSYM sınavında da kitapçığa karalama yapılır).

- Kullanıcıya görünen düğme: **"Karala"** (kalem ikonu).
- Kod içi ad: Flutter `Scratchpad*`, web `scratchpad-*` / `Scratchpad*`.

### 1.2 Kararlar ve gerekçeleri

| # | Karar | Neden | Değerlendirilip reddedilen |
|---|---|---|---|
| 1 | Düzen **ekran boyutuna** göre seçilir (cihaz türüne göre değil): `phone` / `stacked` / `sideBySide` | iPad bölünmüş ekran, yatay telefon, web pencere boyutu tek kuralla çözülür; kural saf fonksiyon + ortak fixture ile iki platformda aynı test edilir | `isTablet` bayrağı: bölünmüş ekranda yanlış sonuç verir |
| 2 | Tablet yatay / masaüstü: soru **solda dar panel**, sağda kâğıt | Kullanıcının "soru sol üstte küçük" isteği; soru ve şıklar her an görünür | Sürüklenebilir yüzen soru kartı: karmaşık, çizimi örter |
| 3 | Tablet dikey: soru **üstte daraltılabilir panel**, altında kâğıt | Dikeyde yan yana sığmaz; daraltınca kâğıt büyür | — |
| 4 | Telefon: soru **2 satırlık şerit**; dokununca kâğıdın **üstüne** açılır (kâğıt yerinden oynamaz) | Dar ekranda ikisi birden sığmaz; kâğıt yeniden boyutlanmazsa çizimler kaymaz | Sekmeli Soru/Kâğıt geçişi: soruyu görürken yazamazsın |
| 5 | **Cevap şeridi** (A B C D E + Önceki + Onayla/Sonraki) kâğıdın altında | Kâğıttan ayrılmadan şık işaretlenir; ÖSYM optik form alışkanlığı | Yalnızca paneldeki şıklar: dikey/telefonda kaydırma gerekir |
| 6 | Sorunun **üzerine** (şeffaf katman) yazma yok | Soru metni kaydırılır, yazı boyutu / okunabilirlik moduyla yer değiştirir → çizim yanlış yere düşer; kaydırma jestiyle çizim çakışır | "Kitapçığa yazma" katmanı |
| 7 | Sonsuz tuval / yakınlaştırma yok; soru başına **en çok 5 sayfa** | İki parmak jestleri avuç içi reddiyle çakışır; sayfa modeli basit ve iki platformda aynı test edilir | Sonsuz kaydırma + pinch zoom |
| 8 | Çizim **vektör** saklanır (nokta listesi), piksel değil | Geri al/yinele, çizgi silgisi, koyu/açık tema değişimi mümkün; bellek düşük | Bitmap saklama |
| 9 | **Yeni paket yok.** Flutter: `Listener` + `CustomPainter`; Web: `<canvas>` + Pointer Events | GEMINI.md paket onayı kuralı; iki platformda birebir aynı yumuşatma algoritması | `perfect_freehand` (v2 adayı, §8) |
| 10 | Sabit kalınlık (basınca duyarlı değil) | Matematik yazısında yeterli; iki platformda aynı görünür | Basınç duyarlılığı (v2) |
| 11 | Karalamalar **yalnızca bellekte**; test bitince/ekrandan çıkınca silinir; Supabase'e ve yarım test kaydına (TASK-187) **yazılmaz** | Kâğıt mantığı; senkron yükü, depolama ve KVKK yükü yok | Bulutta saklama (v2, §8) |
| 12 | Renkler **anlamsal token** (`ink/blue/red/green`) olarak saklanır | Tema değişince çizim doğru renge döner (koyu modda siyah mürekkep beyaza döner) | ARGB saklama |
| 13 | İlk kalem (Apple Pencil / S-Pen) dokunuşunda **"Yalnızca kalemle çiz"** otomatik açılır | Avuç içi izini ayarsız çözer; ⋯ menüsünden kapatılabilir | Her zaman parmak + kalem |
| 14 | Web'de karalama kâğıdı **tam ekran katman** (portal) | Kenar çubuğu, yapışkan başlık ve sayfa kaydırmasıyla çakışmaz; çizime en büyük alan | Sayfa ızgarası içinde açmak |
| 15 | Özellik **ücretsiz** (PRO'ya bağlı değil) | Ürün kararı açık bırakıldı; bağlanacaksa tek nokta `ScratchpadRules.isEligible` çağrısının yanı | — |

### 1.3 Kapsam

**Kapsam içi (v1):** Karala düğmesi, 3 düzen, kalem (3 kalınlık × 4 renk), fosforlu kalem, silgi (kısmi / tüm çizgi, 2 boyut), geri al / yinele, sayfayı temizle, 5 sayfa, kâğıt arka planı (kareli / çizgili / düz), avuç içi reddi, kalemin silgi ucu, cevap şeridi, klavye kısayolları, yerel tercih kaydı, testler.

**Kapsam dışı (YAPILMAYACAK):** Bulutta saklama, yanlış defterinde karalamayı gösterme, basınç duyarlılığı, yakınlaştırma/kaydırma, kement (lasso) ile taşıma, cetvel/şekil aracı, metin aracı, Apple Pencil çift dokunma, iki parmakla geri al, web'de inceleme (review) modunda karalama, PRO kısıtı.

---

## 2. Kullanıcı Deneyimi (iki platformda aynı)

### 2.1 Ne zaman görünür? (uygunluk)
- "Karala" düğmesi yalnızca **uygun** sorularda görünür: sorunun dersi aşağıdaki listede **veya** sorunun matematik şekli (`figureSvg`) varsa.
- Uygun dersler (kesin, büyük/küçük harf duyarlı, baştaki/sondaki boşluk kırpılır): `Matematik & Geometri`, `Matematik`, `Geometri`, `Sayısal Yetenek`, `Sayısal Mantık`, `İstatistik`, `Muhasebe`, `İktisat`, `Fizik`, `Kimya`.
- **Karışık denemede** (ör. 120 soruluk GY-GK) kâğıt açıkken Türkçe/Tarih sorusuna geçilirse kâğıt **gizlenir** ama "açık" niyeti korunur; tekrar matematik sorusuna gelindiğinde kendiliğinden geri açılır.

### 2.2 Niyet (intent) ve otomatik açılma
Test oturumu boyunca bellekte tutulan niyet: `none` (varsayılan) · `opened` (Karala'ya basıldı) · `closed` (kâğıt kapatıldı).

```
görünür = uygun && ( niyet == opened || (niyet == none && otomatikAç && düzen != phone) )
```

- `otomatikAç` tercihi (varsayılan **kapalı**) ⋯ menüsünden açılır: **"Matematikte otomatik aç (geniş ekran)"**. Telefonda hiçbir zaman otomatik açılmaz.
- Kâğıt kapatılınca o test boyunca kendiliğinden açılmaz (niyet `closed`).

### 2.3 Düzen seçimi
Ölçü, **ekranın tamamı değil gövde alanıdır** (Flutter: `Scaffold` body; Web: tam ekran katmanın 48 px başlığı altındaki alan).

```
genişlik < 600            → phone
genişlik > yükseklik      → sideBySide   (yatay; telefon yatay dahil)
aksi hâlde                → stacked      (dikey tablet, kare pencere)
```

| Ölçü | Formül (yuvarla → sınırla) |
|---|---|
| sideBySide soru paneli genişliği | `clamp(round(genişlik × 0.36), 300, 440)` |
| stacked soru paneli (açık) yüksekliği | `clamp(round(yükseklik × 0.38), 200, 420)` |
| phone açılır soru katmanı en çok yükseklik | `round(yükseklik × 0.65)` |

**Tuval asla ölçeklenmez.** Çizimler tuvalin sol-üst köşesine göre mantıksal piksel olarak saklanır. Ekran döner veya panel açılıp kapanırsa görünmeyen kısım kırpılır ama silinmez; alan büyüyünce yeniden görünür.

### 2.4 Tel kafes çizimleri

**sideBySide (yatay tablet, masaüstü web):**
```
┌───────────────────────────────────────────────────────────────────────────────┐
│ ← Matematik Testi              [Öğrenme] [⏱ 12:40] [▦] [⚑]        (AppBar)    │
├────────────────────────┬──────────────────────────────────────────────────────┤
│ [Konu] [İşaretli][12/30]│ ✎ ▬ ⌫ │ ● ● ● ● │ ∙ • ● │ ↶ ↷     [▤ Sayfa 1/2] ⋯ ✕ │ araç çubuğu 52px
│ [şekil]                │┌────────────────────────────────────────────────────┐│
│ Soru metni …           ││ ·  ·  ·  ·  ·  ·  ·  ·  ·  ·  ·  ·  ·  ·  ·  ·  ·  ││
│ A) …                   ││    2x + 3 = 11                                      ││
│ B) …                   ││    x = 4          (kareli kâğıt, 24px)              ││
│ C) …  D) …  E) …       ││                                                     ││
│ (onay sonrası çözüm)   │└────────────────────────────────────────────────────┘│
│  ↕ kaydırılabilir      │ [‹]   [ A ][ B ][ C ][ D ][ E ]     [✓ Cevabı Onayla] │ cevap şeridi 64px
└────────────────────────┴──────────────────────────────────────────────────────┘
  panel: %36 (300–440px)                 kâğıt: kalan alan
```

**stacked (dikey tablet) — açık / daraltılmış:**
```
┌──────────────────────────────────────┐   ┌──────────────────────────────────────┐
│ AppBar                               │   │ AppBar                               │
├──────────────────────────────────────┤   ├──────────────────────────────────────┤
│ Soru 12 / 30                    [⌃]  │   │ SORU 12 / 30                         │
│ [Konu] [İşaretle] [12/30]            │   │ Bir işçi bir işi 6 günde, başka  [⌄] │
│ [şekil] Soru metni…                  │   │ bir işçi aynı işi 12 günde…          │
│ A) … B) … (kaydırılabilir, %38)      │   ├──────────────────────────────────────┤
├──────────────────────────────────────┤   │ ✎ ▬ ⌫ ●●●● ∙•● ↶ ↷   ▤ 1/1  ⋯  ✕    │
│ ✎ ▬ ⌫ ●●●● ∙•● ↶ ↷   ▤ 1/1  ⋯  ✕    │   │                                      │
│                                      │   │        KÂĞIT (daha büyük)            │
│          KÂĞIT (kalan alan)          │   │                                      │
├──────────────────────────────────────┤   ├──────────────────────────────────────┤
│ [‹] [A][B][C][D][E]       [Onayla]   │   │ [‹] [A][B][C][D][E]       [Onayla]   │
└──────────────────────────────────────┘   └──────────────────────────────────────┘
```

**phone — kapalı / soru açık:**
```
┌────────────────────────┐   ┌────────────────────────┐
│ AppBar                 │   │ AppBar                 │
├────────────────────────┤   ├────────────────────────┤
│ SORU 12 / 30           │   │ Soru 12 / 30      [⌃]  │
│ Bir işçi bir işi 6 [⌄] │   │┌──────────────────────┐│
│ günde, başka bir…      │   ││ tam soru + şekil     ││ ← kâğıdın ÜSTÜNE açılır
├────────────────────────┤   ││ A) … E)  (kaydırılır)││   (en çok %65), kâğıt
│ ✎ ▬ ⌫  ↶ ↷  ▤1/1 ⋯ ✕  │   │└──────────────────────┘│   yerinden oynamaz
│                        │   │░░░░░ karartma ░░░░░░░░░│ ← dokununca kapanır
│        KÂĞIT           │   │░░░░░░░░░░░░░░░░░░░░░░░░│
├────────────────────────┤   ├────────────────────────┤
│‹ [A][B][C][D][E] Onayla│   │‹ [A][B][C][D][E] Onayla│
└────────────────────────┘   └────────────────────────┘
```

**Web tam ekran katman:** Uygulama kabuğunun (kenar çubuğu, üst başlık) üstüne `fixed inset-0` açılır. En üstte 48 px başlık: solda `Soru 12 / 30` + ders rozeti, sağda süre göstergesi. Altında yukarıdaki üç düzenden biri (aynı kural, gövde = pencere − 48 px).

### 2.5 Giriş ve çıkış
- **Giriş (Mobil):** Soru üstündeki meta çubukta (`_QuestionMetaBar`), "İşaretle" düğmesinin **soluna** "Karala" düğmesi. Genişlik < 380 px ise yalnızca ikon.
- **Giriş (Web):** Soru kartı başlığında, işaretle (yer imi) düğmesinin **soluna** "Karala" düğmesi (`sm` altında yalnızca ikon). Kısayol **K**.
- **İlk keşif noktası:** Kullanıcı Karala'yı hiç açmadıysa (`introSeen == false`) düğmede 8 px Anadolu Altını nokta görünür; ilk açılışta kaybolur.
- **Çıkış:** Araç çubuğunun en sağındaki **✕**. Mobilde Android geri tuşu ve iOS kenardan kaydırma da önce kâğıdı kapatır (testten çıkmaz). Web'de **Esc**.
- Kapatmak çizimi silmez; aynı soruya tekrar açınca çizim yerinde durur.

### 2.6 Araçlar

| Araç | Seçenekler | Değerler |
|---|---|---|
| **Kalem** (varsayılan) | Kalınlık: İnce / Orta / Kalın · Renk: Mürekkep / Mavi / Kırmızı / Yeşil | 2.0 / 3.5 / 6.0 px · varsayılan Orta + Mürekkep |
| **Fosforlu** | Yok | 18 px, Anadolu Altını, %35 opaklık |
| **Silgi** | Mod: Kısmi / Tüm çizgi · Boyut (yalnız Kısmi): Küçük / Büyük | Kısmi 16 / 40 px çap · Tüm çizgi isabet yarıçapı 10 px · varsayılan Kısmi + Küçük |

- Kalınlık veya renk seçmek aracı otomatik **Kalem** yapar; silgi modu/boyutu seçmek aracı **Silgi** yapar.
- **Kalemin silgi ucu** (Flutter `PointerDeviceKind.invertedStylus`; web `pointerType === "pen"` ve `buttons & 32`) o çizgi boyunca seçili silgi modunu kullanır; seçili araç değişmez.
- **Kısmi silgi:** silinen yer "silgi çizgisi" olarak saklanır ve çizildiği sırayla şeffaflaştırır (Flutter `BlendMode.clear`, web `destination-out`). Geri alınabilir.
- **Tüm çizgi silgisi:** silginin değdiği her kalem/fosforlu çizgisi parmak kalkınca **tek geri alınabilir adımda** silinir; değdiği anda ekrandan kaybolur.
- **Geri al / Yinele:** sayfa başına ayrı geçmiş, en çok 100 adım (en eski düşer). Yeni çizgi yinele geçmişini siler.
- **Sayfayı temizle** (⋯ menüsü): geri alınabilir; ardından "Sayfa temizlendi" bildirimi + **Geri Al** düğmesi. Boş sayfada pasif.
- **Sayfalar:** soru başına en çok 5. "Yeni sayfa" yalnızca **son sayfa boş değilse** ve sayfa sayısı < 5 ise etkin; yeni sayfaya geçer.
- **Kâğıt:** Kareli (24 px, varsayılan) / Çizgili (32 px) / Düz. Çizgiler tuvalin (0,0) noktasından başlar.

### 2.7 Araç çubuğu düzeni

Genişliğe göre (araç çubuğunun kendi genişliği):

| Genişlik | Soldan sağa |
|---|---|
| **≥ 560** (satır içi) | Kalem · Fosforlu · Silgi │ *bağlam grubu* │ Geri al · Yinele ⟶ boşluk ⟶ `Sayfa 1/2 ▾` · ⋯ · ✕ |
| **360–559** (sıkışık) | Kalem · Fosforlu · Silgi │ Geri al · Yinele ⟶ boşluk ⟶ `1/2 ▾` · ⋯ · ✕ |
| **< 360** (çok dar) | Kalem · Fosforlu · Silgi │ Geri al ⟶ boşluk ⟶ `1/2 ▾` · ⋯ · ✕ (**Yinele ⋯ menüsüne taşınır**) |

- Eşikler araç çubuğunun **iç** genişliğine (yatay dolgu düşülmüş) uygulanır: 390 px telefon → 374, 393 px → 377 (Yinele görünür); 375 px iPhone SE → 359 (Yinele ⋯ menüsünde).
- *Bağlam grubu* (yalnız satır içi): Kalem seçiliyse 4 renk + 3 kalınlık; Silgi seçiliyse `Kısmi | Tüm çizgi` + (Kısmi ise) `Küçük | Büyük`; Fosforlu'da boş.
- Sıkışık/dar modda: **zaten seçili** Kalem'e veya Silgi'ye tekrar dokunmak aynı seçenekleri küçük bir açılır panelde gösterir. Seçili kalem düğmesinin sağ altında 6 px mürekkep rengi noktası durur.
- Yükseklik: telefon 48 px, diğerleri 52 px. Düğmeler 40×40, ikon 20.
- ⋯ menüsü sırası: `Kareli kâğıt` · `Çizgili kâğıt` · `Düz kâğıt` (radyo) ─ `Yalnızca kalemle çiz` (onay kutusu) · `Matematikte otomatik aç (geniş ekran)` (onay kutusu) ─ [`Yinele` — yalnız < 360] · `Sayfayı temizle` (kırmızı).
- Sayfa menüsü: `Sayfa 1` … `Sayfa n` (geçerli olanın başında ✓) ─ `Yeni sayfa`.

### 2.8 Cevap şeridi
- Sıra: `[‹ Önceki]` · ortada şık düğmeleri (şık sayısı kadar, A'dan başlayarak; en çok 320 px genişlikte ortalanır) · birincil düğme.
- Yükseklik: telefon 56 px, diğerleri 64 px. Şık düğmesi yüksekliği telefon 40, diğer 44; köşe 12.
- Dokunma = şık seç (mevcut seçim mantığı aynen: sınav modunda aynı şıkka tekrar dokunmak boş bırakır). **Uzun basma** (web'de ayrıca sağ tık) = şıkkı ele/eleme kaldır.
- Renkler, o platformun mevcut şık rozeti renkleriyle aynıdır: normal / seçili / doğru / yanlış; elenmiş şık harfi üstü çizili ve %45 opak.
- Birincil düğme, **o platformun mevcut alt düğme mantığını** aynen kullanır (etiket, ikon, eylem). Telefonda kısa etiket: `Cevabı Onayla → Onayla`, `Sonraki Soru → Sonraki`, `Testi Bitir ve Sonucu Gör → Bitir`, `Testi Tamamla → Bitir`.

### 2.9 Soru paneli davranışı
- İçerik: meta çubuğu (konu, İşaretle, `Soru n/N` → palet) + görsel/şekil + soru metni + şıklar (dokunulabilir) + Öğrenme modunda onay sonrası çözüm kartı (Çeldirici Tuzağı dahil). Panelde ayrıca alt gezinme düğmeleri **yoktur** (şeritte var).
- `sideBySide`: her zaman açık, kaydırılabilir.
- `stacked` / `phone`: başlıktaki ⌃/⌄ ile açılır-kapanır. Kapalıyken: üstte küçük `SORU 12 / 30`, altında soru metninin düz hâli (2 satır, `…`). Başlığa dokunmak da açar/kapar.
- Kâğıt ilk açıldığında: `stacked` açık, `phone` kapalı başlar.
- **Soru değişince** (`stacked`/`phone`) panel kendiliğinden **açılır** (yeni soruyu okumak gerekir).
- **Öğrenme modunda cevap onaylanınca** panel açılır ve çözüm kartına yumuşak kaydırılır (250 ms).
- `phone`'da açık katmanın altındaki karartmaya dokunmak paneli kapatır.

### 2.10 Girdi, avuç içi reddi
- Aynı anda **tek işaretçi** çizer; çizim sürerken gelen diğer dokunuşlar yok sayılır.
- Fare: yalnızca sol tuş çizer.
- İlk kalem (stylus) dokunuşunda, daha önce hiç gösterilmediyse: `Yalnızca kalemle çiz` açılır ve bildirim: **"Kalem algılandı: parmak ve avuç dokunuşları artık çizmez. ⋯ menüsünden değiştirebilirsin."**
- `Yalnızca kalemle çiz` açıkken parmak dokunuşu kâğıtta hiçbir şey yapmaz (fare çizmeye devam eder).
- Çizim sırasında soru değişirse (klavye oku vb.) yarım çizgi iptal edilir.

### 2.11 Klavye kısayolları

| Tuş | Eylem | Mobil (donanım klavyesi) | Web |
|---|---|---|---|
| `K` | Karalama kâğıdını aç/kapat (uygun soruda) | — | ✅ |
| `P` | Kalem | ✅ (kâğıt açıkken) | ✅ (kâğıt açıkken) |
| `H` | Fosforlu | ✅ | ✅ |
| `S` | Silgi | ✅ | ✅ |
| `Ctrl/⌘ + Z` | Geri al | ✅ | ✅ |
| `Ctrl/⌘ + Shift + Z`, `Ctrl + Y` | Yinele | ✅ | ✅ |
| `Esc` | Kâğıdı kapat | ✅ | ✅ |

Web'deki mevcut kısayollar (← → gezinme, Enter onay, 1–5 / A–E şık, F işaretle) kâğıt açıkken de çalışır. Tek harfli kısayollar `Ctrl/⌘/Alt` basılıyken tetiklenmez.

### 2.12 Mikro metinler (kesin)

| Yer | Metin |
|---|---|
| Giriş düğmesi etiketi | `Karala` |
| Giriş düğmesi ipucu / erişilebilirlik | `Karalama kâğıdı (kalemle çöz)` / `Karalama kâğıdını aç` |
| Kapat ipucu | `Karalama kâğıdını kapat` |
| Araç ipuçları | `Kalem (P)` · `Fosforlu kalem (H)` · `Silgi (S)` · `Geri al` · `Yinele` · `Sayfalar` · `Diğer seçenekler` |
| Renk adları | `Mürekkep` · `Mavi` · `Kırmızı` · `Yeşil` |
| Kalınlık adları | `İnce` · `Orta` · `Kalın` |
| Silgi | `Kısmi` · `Tüm çizgi` · `Küçük` · `Büyük` |
| Kâğıt | `Kareli kâğıt` · `Çizgili kâğıt` · `Düz kâğıt` |
| Menü | `Yalnızca kalemle çiz` · `Matematikte otomatik aç (geniş ekran)` · `Sayfayı temizle` · `Yeni sayfa` · `Sayfa {n}` |
| Sayfa düğmesi | geniş: `Sayfa {i}/{n}` · dar: `{i}/{n}` |
| Panel | `SORU {i} / {N}` (kapalı başlık) · `Soru {i} / {N}` (açık başlık) · `Soruyu göster` · `Soruyu gizle` |
| Şerit | `Önceki Soru` (ipucu) · `{harf} şıkkı` (erişilebilirlik) |
| Bildirimler | `Sayfa temizlendi` + `Geri Al` · `Kalem algılandı: parmak ve avuç dokunuşları artık çizmez. ⋯ menüsünden değiştirebilirsin.` |
| Kâğıt erişilebilirlik | etiket `Karalama alanı`, ipucu `Parmağınızla veya kalemle yazın` |

### 2.13 Kenar durumları

| Durum | Davranış |
|---|---|
| Sınav modunda süre biter | Mevcut bitirme akışı; karalamalar yok olur |
| Yarım kalan testten devam (TASK-187) | Karalamalar gelmez (boş başlar) |
| Ekran döner / pencere boyutu değişir | Düzen yeniden seçilir; tuval ölçeklenmez, sol-üste sabit |
| Uygun olmayan soruya geçiş | Kâğıt gizlenir, niyet korunur (§2.1) |
| Yüksek Okunabilirlik modu (mobil) / yazı boyutu (web) | Paneldeki soru metni bu ayara uyar |
| Koyu tema | Kâğıt, ızgara ve mürekkep renkleri temaya göre yeniden çizilir |
| Web inceleme modu (test bittikten sonra "Karneye Dön" ekranı) | Karala düğmesi gizli |
| Hatalı soru bildir / soru paleti | Mobil: AppBar'dan aynen açılır (kâğıt açık kalır). Web: kâğıt kapatılınca |
| Bellek | Soru başına ≤ 5 sayfa, sayfa başına geri alma ≤ 100; noktalar 1 px'ten yakınsa eklenmez |

---

## 3. 🔗 Ortak Sözleşme (iki platform birebir uyar)

- **Supabase:** Değişiklik yok. Migration yok.
- **`docs/web_sync_prompt.md`:** Değişiklik yok (veri buluta gitmez).
- **Yerel tercih kaydı:** Mobil `shared_preferences` anahtarı `kadro_scratchpad_prefs_v1`; Web `localStorage` anahtarı `kadro_web_scratchpad_prefs_v1`. Hesaba bağlı değil, cihaza bağlı. JSON biçimi §3.4.
- **Eşleniklik örnekleri:** Yeni `docs/parity_fixtures/scratchpad.json` (§3.8, içerik kesin).

### 3.1 Sabitler

| Ad | Değer |
|---|---|
| `phoneMaxWidth` | 600 |
| `sideBySidePanelRatio` / `Min` / `Max` | 0.36 / 300 / 440 |
| `stackedPanelRatio` / `Min` / `Max` | 0.38 / 200 / 420 |
| `phoneOverlayRatio` | 0.65 |
| `penWidths` | thin 2 · medium 3.5 · thick 6 |
| `highlighterWidth` / `highlighterOpacity` | 18 / 0.35 |
| `eraserSizes` (kısmi, çap) | small 16 · large 40 |
| `strokeEraserRadius` | 10 |
| `maxPagesPerQuestion` | 5 |
| `maxUndoPerPage` | 100 |
| `minPointDistance` | 1 |
| `gridSpacing` / `ruledSpacing` | 24 / 32 |
| `eligibleLessons` | §2.1 listesi, aynı sırayla |

### 3.2 Saf kurallar (iki platformda aynı imza ve sonuç)

| Kural | Tanım |
|---|---|
| `resolveLayout(w, h)` | §2.3 |
| `sideBySidePanelWidth(w)`, `stackedPanelHeight(h)`, `phoneOverlayMaxHeight(h)` | §2.3; yuvarlama "yarımı yukarı" (pozitif sayılarda Dart `round` = JS `Math.round`) |
| `isEligible(lesson, hasFigure)` | `hasFigure \|\| eligibleLessons.contains(lesson.trim())` |
| `shouldShow(intent, autoOpen, eligible, layout)` | §2.2 |
| `shouldAppendPoint(last, next)` | `mesafe(last, next) >= 1` |
| `canAddPage(pageCount, lastPageEmpty)` | `pageCount < 5 && !lastPageEmpty` |
| `distanceToSegment(p, a, b)` | Noktanın AB doğru parçasına en kısa uzaklığı; `a == b` ise `mesafe(p, a)` |
| `strokeHitByEraser(points, strokeWidth, center, radius)` | Nokta yoksa `false`; eşik = `radius + strokeWidth / 2`; tek nokta ise `mesafe ≤ eşik`; değilse ardışık her parça için `distanceToSegment ≤ eşik` olan varsa `true` |
| `sweepSamples(from, to, radius)` | Silgi hızlı hareket edince atlamasın diye: `d = mesafe(from,to)`, `adım = max(1, ceil(d / (radius/2)))`, `i = 1..adım` için `from + (to − from) × i/adım` noktaları (`to` dahil, `from` hariç) |

### 3.3 Veri modeli ve geri al semantiği

```
ScratchStroke   { id: string, tool: "pen"|"highlighter"|"eraser", ink: "ink"|"blue"|"red"|"green",
                  width: number, points: [{x,y}, …] }          // koordinatlar tuval sol-üstüne göre mantıksal px
ScratchPage     { strokes: ScratchStroke[], undo: Action[], redo: Action[], revision: int }
ScratchpadDocument { questionId, pages: ScratchPage[] (en az 1), currentPageIndex, strokeSeq }
Action = Add(stroke) | Remove([(index, stroke)] artan index sırasıyla) | Clear(previousStrokes)
```

- `addStroke(s)`: sona ekle, `Add` it.
- `removeStrokes(ids)`: listede bulunanları (orijinal index'leriyle, artan sırada) topla; **hiçbiri yoksa hiçbir şey yapma (geçmişe yazma)**; varsa sil, `Remove` it.
- `clear()`: sayfa boşsa hiçbir şey yapma; değilse kopyasını alıp boşalt, `Clear` it.
- `push(action)`: undo'ya ekle; undo uzunluğu 100'ü aşarsa en eskisini at; redo'yu temizle; `revision++`.
- `undo()`: boşsa çık. `Add` → o çizgiyi kaldır · `Remove` → her (index, stroke)'u **artan sırayla** `insert(index)` · `Clear` → önceki listeyi geri koy. Eylemi redo'ya taşı, `revision++`.
- `redo()`: boşsa çık. `Add` → sona ekle · `Remove` → aynı id'leri kaldır · `Clear` → boşalt. Eylemi undo'ya taşı, `revision++`.
- `nextStrokeId()` = `"s" + (++strokeSeq)` (belge başına).
- `addPage()`: `canAddPage(pages.length, pages.last.isEmpty)` değilse `false`; değilse yeni boş sayfa ekle, `currentPageIndex = son`, `true`.
- `goToPage(i)`: aralık dışıysa yok say.
- Kısmi silgi çizgisi (`tool = "eraser"`) normal çizgi gibi `addStroke` ile eklenir. Tüm çizgi silgisi çizgi eklemez, `removeStrokes` çağırır ve isabet testinde `tool == "eraser"` çizgileri **atlar**.

### 3.4 Tercih JSON'u

```json
{"v":1,"penWidth":"medium","penInk":"ink","eraserMode":"partial","eraserSize":"small",
 "background":"grid","stylusOnly":false,"stylusPromptShown":false,"autoOpen":false,"introSeen":false}
```

Ayrıştırma (`parse`): boş/null → varsayılan · JSON değil → varsayılan · nesne değil (dizi vb.) → varsayılan · `v !== 1` → varsayılan · her alan ayrı doğrulanır, geçersizse **yalnız o alan** varsayılana döner · boolean alanlar yalnızca gerçek `true/false` kabul eder. Geçerli değerler: `penWidth ∈ thin|medium|thick`, `penInk ∈ ink|blue|red|green`, `eraserMode ∈ partial|stroke`, `eraserSize ∈ small|large`, `background ∈ grid|ruled|plain`.

### 3.5 Renk eşlemesi (iki platform aynı hex değerleri üretir)

| Token | Flutter (`ColorScheme`) | Web CSS değişkeni | Açık | Koyu |
|---|---|---|---|---|
| kâğıt | `surface` | `--scratch-paper` | `#ffffff` | `#151b2e` |
| ızgara çizgisi | `outlineVariant` × 0.6 alfa | `--scratch-grid` | `rgba(212,221,240,0.6)` | `rgba(43,53,84,0.6)` |
| `ink` | `onSurface` | `--scratch-ink` | `#141928` | `#f1f5fe` |
| `blue` | `primary` | `--scratch-blue` | `#2140d4` | `#6c8cff` |
| `red` | `error` | `--scratch-red` | `#dc2626` | `#f87171` |
| `green` | `secondary` | `--scratch-green` | `#0e9f6e` | `#34d399` |
| fosforlu | `tertiary` × 0.35 alfa | `--scratch-highlighter` (+ `globalAlpha 0.35`) | `#e28400` | `#fbbf24` |

### 3.6 Çizim algoritması (birebir aynı)

- Çizgi stili: yuvarlak uç (`round` cap), yuvarlak birleşim (`round` join), kenar yumuşatma açık, kalınlık = `stroke.width`.
- **Tek noktalı çizgi:** `width/2` yarıçaplı dolu daire.
- **İki nokta:** düz çizgi.
- **3+ nokta (ikinci dereceden Bézier orta nokta yumuşatma):**
  ```
  moveTo(p0)
  for i = 1 .. n-2:  quadTo(kontrol = p[i], bitiş = orta(p[i], p[i+1]))
  lineTo(p[n-1])
  ```
- Fosforlu: tüm yol **tek seferde** çizilir (kendi üstüne binen yerler koyulaşmaz).
- Silgi çizgisi: aynı yol, Flutter `BlendMode.clear` / web `globalCompositeOperation = "destination-out"`. Çizgiler kâğıt arka planından **ayrı katmanda** çizildiği için silgi kâğıdı değil yalnızca mürekkebi siler.
- Sıra: sayfadaki `strokes` listesi baştan sona, sonra (varsa) canlı çizgi.

### 3.7 Performans kuralları
- Kalem hareketi başına **widget yeniden kurma / React state güncellemesi yok.** Yalnızca tuval yeniden boyanır.
- Kaydedilmiş çizgiler önbelleklenir (Flutter `ui.Picture`, web ayrı "mürekkep" canvas'ı); canlı çizgi ayrı çizilir.
- Mobilde test sayacı her saniye `setState` yapıyor; tuval bu yüzden yeniden boyanmamalı (`RepaintBoundary` + `shouldRepaint` doğru).

### 3.8 `docs/parity_fixtures/scratchpad.json` (KESİN İÇERİK)

Dosya yoksa aşağıdakini **birebir** oluştur; varsa içeriğin aynı olduğunu doğrula, değiştirme.

```json
{
  "$comment": "TASK-194 Karalama Kâğıdı — mobil (Flutter) ve web (Next.js) ortak beklenen çıktıları. Sabitler, düzen seçimi, panel ölçüleri, uygunluk, görünürlük, silgi isabet testi, nokta filtresi, tercih ayrıştırma ve geri al/yinele/sayfa dizileri iki platformda birebir aynı sonucu vermelidir. Karalamalar Supabase'e yazılmaz. Dizi testlerinde 'add' ile eklenen çizgi: tool pen, ink ink, width 3.5, points [[0,0],[10,10]]. addMany: id = prefix + 1..count.",
  "constants": {
    "phoneMaxWidth": 600,
    "sideBySidePanelRatio": 0.36,
    "sideBySidePanelMin": 300,
    "sideBySidePanelMax": 440,
    "stackedPanelRatio": 0.38,
    "stackedPanelMin": 200,
    "stackedPanelMax": 420,
    "phoneOverlayRatio": 0.65,
    "penWidths": { "thin": 2, "medium": 3.5, "thick": 6 },
    "highlighterWidth": 18,
    "highlighterOpacity": 0.35,
    "eraserSizes": { "small": 16, "large": 40 },
    "strokeEraserRadius": 10,
    "maxPagesPerQuestion": 5,
    "maxUndoPerPage": 100,
    "minPointDistance": 1,
    "gridSpacing": 24,
    "ruledSpacing": 32,
    "eligibleLessons": [
      "Matematik & Geometri",
      "Matematik",
      "Geometri",
      "Sayısal Yetenek",
      "Sayısal Mantık",
      "İstatistik",
      "Muhasebe",
      "İktisat",
      "Fizik",
      "Kimya"
    ]
  },
  "layout": [
    { "width": 360, "height": 560, "expected": "phone" },
    { "width": 390, "height": 700, "expected": "phone" },
    { "width": 599, "height": 900, "expected": "phone" },
    { "width": 599, "height": 300, "expected": "phone" },
    { "width": 600, "height": 900, "expected": "stacked" },
    { "width": 768, "height": 950, "expected": "stacked" },
    { "width": 834, "height": 1100, "expected": "stacked" },
    { "width": 900, "height": 900, "expected": "stacked" },
    { "width": 1024, "height": 700, "expected": "sideBySide" },
    { "width": 1366, "height": 960, "expected": "sideBySide" },
    { "width": 1440, "height": 812, "expected": "sideBySide" },
    { "width": 844, "height": 330, "expected": "sideBySide" },
    { "width": 640, "height": 320, "expected": "sideBySide" }
  ],
  "panelSizes": [
    { "fn": "sideBySidePanelWidth", "input": 640, "expected": 300 },
    { "fn": "sideBySidePanelWidth", "input": 844, "expected": 304 },
    { "fn": "sideBySidePanelWidth", "input": 1024, "expected": 369 },
    { "fn": "sideBySidePanelWidth", "input": 1194, "expected": 430 },
    { "fn": "sideBySidePanelWidth", "input": 1366, "expected": 440 },
    { "fn": "stackedPanelHeight", "input": 500, "expected": 200 },
    { "fn": "stackedPanelHeight", "input": 860, "expected": 327 },
    { "fn": "stackedPanelHeight", "input": 950, "expected": 361 },
    { "fn": "stackedPanelHeight", "input": 1100, "expected": 418 },
    { "fn": "stackedPanelHeight", "input": 1200, "expected": 420 },
    { "fn": "phoneOverlayMaxHeight", "input": 560, "expected": 364 },
    { "fn": "phoneOverlayMaxHeight", "input": 700, "expected": 455 }
  ],
  "eligibility": [
    { "lesson": "Matematik & Geometri", "hasFigure": false, "expected": true },
    { "lesson": "Matematik", "hasFigure": false, "expected": true },
    { "lesson": "Sayısal Yetenek", "hasFigure": false, "expected": true },
    { "lesson": " Matematik & Geometri ", "hasFigure": false, "expected": true },
    { "lesson": "matematik & geometri", "hasFigure": false, "expected": false },
    { "lesson": "Tarih", "hasFigure": false, "expected": false },
    { "lesson": "Türkçe", "hasFigure": false, "expected": false },
    { "lesson": "Tarih", "hasFigure": true, "expected": true },
    { "lesson": "", "hasFigure": false, "expected": false }
  ],
  "visibility": [
    { "intent": "none", "autoOpen": false, "eligible": true, "layout": "sideBySide", "expected": false },
    { "intent": "opened", "autoOpen": false, "eligible": true, "layout": "phone", "expected": true },
    { "intent": "opened", "autoOpen": false, "eligible": false, "layout": "sideBySide", "expected": false },
    { "intent": "none", "autoOpen": true, "eligible": true, "layout": "sideBySide", "expected": true },
    { "intent": "none", "autoOpen": true, "eligible": true, "layout": "stacked", "expected": true },
    { "intent": "none", "autoOpen": true, "eligible": true, "layout": "phone", "expected": false },
    { "intent": "closed", "autoOpen": true, "eligible": true, "layout": "sideBySide", "expected": false },
    { "intent": "opened", "autoOpen": true, "eligible": false, "layout": "stacked", "expected": false }
  ],
  "eraserHit": [
    { "name": "yatay çizgiye eşik içinde", "points": [[0, 0], [100, 0]], "strokeWidth": 4, "center": [50, 11], "radius": 10, "expected": true },
    { "name": "yatay çizgiye eşik dışında", "points": [[0, 0], [100, 0]], "strokeWidth": 4, "center": [50, 13], "radius": 10, "expected": false },
    { "name": "uç noktaya yakın", "points": [[0, 0], [100, 0]], "strokeWidth": 4, "center": [105, 0], "radius": 10, "expected": true },
    { "name": "uç noktadan uzak", "points": [[0, 0], [100, 0]], "strokeWidth": 4, "center": [115, 0], "radius": 10, "expected": false },
    { "name": "tek nokta eşik sınırında", "points": [[20, 20]], "strokeWidth": 6, "center": [30, 20], "radius": 10, "expected": true },
    { "name": "tek nokta eşik dışında", "points": [[20, 20]], "strokeWidth": 6, "center": [34, 20], "radius": 10, "expected": false },
    { "name": "V çizgisinin içi (uzak)", "points": [[0, 0], [50, 50], [100, 0]], "strokeWidth": 2, "center": [50, 30], "radius": 10, "expected": false },
    { "name": "V çizgisinin kolu (yakın)", "points": [[0, 0], [50, 50], [100, 0]], "strokeWidth": 2, "center": [50, 42], "radius": 10, "expected": true },
    { "name": "boş çizgi", "points": [], "strokeWidth": 4, "center": [0, 0], "radius": 10, "expected": false }
  ],
  "appendPoint": [
    { "last": [0, 0], "next": [0, 0], "expected": false },
    { "last": [0, 0], "next": [0.3, 0.4], "expected": false },
    { "last": [0, 0], "next": [1, 0], "expected": true },
    { "last": [10, 10], "next": [13, 14], "expected": true }
  ],
  "prefs": [
    {
      "name": "boş kayıt varsayılanları verir",
      "raw": null,
      "expected": { "v": 1, "penWidth": "medium", "penInk": "ink", "eraserMode": "partial", "eraserSize": "small", "background": "grid", "stylusOnly": false, "stylusPromptShown": false, "autoOpen": false, "introSeen": false }
    },
    {
      "name": "bozuk JSON varsayılanları verir",
      "raw": "{bozuk",
      "expected": { "v": 1, "penWidth": "medium", "penInk": "ink", "eraserMode": "partial", "eraserSize": "small", "background": "grid", "stylusOnly": false, "stylusPromptShown": false, "autoOpen": false, "introSeen": false }
    },
    {
      "name": "nesne olmayan JSON varsayılanları verir",
      "raw": "[1,2]",
      "expected": { "v": 1, "penWidth": "medium", "penInk": "ink", "eraserMode": "partial", "eraserSize": "small", "background": "grid", "stylusOnly": false, "stylusPromptShown": false, "autoOpen": false, "introSeen": false }
    },
    {
      "name": "bilinmeyen sürüm varsayılanları verir",
      "raw": "{\"v\":2,\"penWidth\":\"thick\"}",
      "expected": { "v": 1, "penWidth": "medium", "penInk": "ink", "eraserMode": "partial", "eraserSize": "small", "background": "grid", "stylusOnly": false, "stylusPromptShown": false, "autoOpen": false, "introSeen": false }
    },
    {
      "name": "kısmi kayıt varsayılanlarla birleşir",
      "raw": "{\"v\":1,\"penWidth\":\"thick\",\"penInk\":\"red\",\"background\":\"ruled\",\"autoOpen\":true}",
      "expected": { "v": 1, "penWidth": "thick", "penInk": "red", "eraserMode": "partial", "eraserSize": "small", "background": "ruled", "stylusOnly": false, "stylusPromptShown": false, "autoOpen": true, "introSeen": false }
    },
    {
      "name": "geçersiz alanlar tek tek varsayılana döner",
      "raw": "{\"v\":1,\"penWidth\":\"huge\",\"penInk\":\"purple\",\"eraserMode\":\"stroke\",\"eraserSize\":\"tiny\",\"stylusOnly\":\"yes\"}",
      "expected": { "v": 1, "penWidth": "medium", "penInk": "ink", "eraserMode": "stroke", "eraserSize": "small", "background": "grid", "stylusOnly": false, "stylusPromptShown": false, "autoOpen": false, "introSeen": false }
    },
    {
      "name": "tam kayıt aynen okunur",
      "raw": "{\"v\":1,\"penWidth\":\"thin\",\"penInk\":\"green\",\"eraserMode\":\"stroke\",\"eraserSize\":\"large\",\"background\":\"plain\",\"stylusOnly\":true,\"stylusPromptShown\":true,\"autoOpen\":true,\"introSeen\":true}",
      "expected": { "v": 1, "penWidth": "thin", "penInk": "green", "eraserMode": "stroke", "eraserSize": "large", "background": "plain", "stylusOnly": true, "stylusPromptShown": true, "autoOpen": true, "introSeen": true }
    }
  ],
  "documentSequences": [
    {
      "name": "iki çizgi, bir geri al",
      "ops": [{ "op": "add", "id": "s1" }, { "op": "add", "id": "s2" }, { "op": "undo" }],
      "expected": { "strokeIds": ["s1"], "canUndo": true, "canRedo": true, "pageCount": 1, "currentPageIndex": 0, "canAddPage": true }
    },
    {
      "name": "geri al sonrası yeni çizgi yineleme geçmişini siler",
      "ops": [{ "op": "add", "id": "s1" }, { "op": "add", "id": "s2" }, { "op": "undo" }, { "op": "add", "id": "s3" }],
      "expected": { "strokeIds": ["s1", "s3"], "canUndo": true, "canRedo": false, "pageCount": 1, "currentPageIndex": 0, "canAddPage": true }
    },
    {
      "name": "temizle ve geri al",
      "ops": [{ "op": "add", "id": "s1" }, { "op": "add", "id": "s2" }, { "op": "clear" }, { "op": "undo" }],
      "expected": { "strokeIds": ["s1", "s2"], "canUndo": true, "canRedo": true, "pageCount": 1, "currentPageIndex": 0, "canAddPage": true }
    },
    {
      "name": "temizle, geri al, yinele",
      "ops": [{ "op": "add", "id": "s1" }, { "op": "add", "id": "s2" }, { "op": "clear" }, { "op": "undo" }, { "op": "redo" }],
      "expected": { "strokeIds": [], "canUndo": true, "canRedo": false, "pageCount": 1, "currentPageIndex": 0, "canAddPage": false }
    },
    {
      "name": "boş sayfayı temizlemek geçmişe yazılmaz",
      "ops": [{ "op": "clear" }],
      "expected": { "strokeIds": [], "canUndo": false, "canRedo": false, "pageCount": 1, "currentPageIndex": 0, "canAddPage": false }
    },
    {
      "name": "çizgi silgisini geri almak sırayı korur",
      "ops": [{ "op": "add", "id": "s1" }, { "op": "add", "id": "s2" }, { "op": "add", "id": "s3" }, { "op": "erase", "ids": ["s1", "s3"] }, { "op": "undo" }],
      "expected": { "strokeIds": ["s1", "s2", "s3"], "canUndo": true, "canRedo": true, "pageCount": 1, "currentPageIndex": 0, "canAddPage": true }
    },
    {
      "name": "çizgi silgisi geri alınıp yinelenir",
      "ops": [{ "op": "add", "id": "s1" }, { "op": "add", "id": "s2" }, { "op": "erase", "ids": ["s1"] }, { "op": "undo" }, { "op": "redo" }],
      "expected": { "strokeIds": ["s2"], "canUndo": true, "canRedo": false, "pageCount": 1, "currentPageIndex": 0, "canAddPage": true }
    },
    {
      "name": "olmayan çizgiyi silmek geçmişe yazılmaz",
      "ops": [{ "op": "add", "id": "s1" }, { "op": "erase", "ids": ["zz"] }, { "op": "undo" }],
      "expected": { "strokeIds": [], "canUndo": false, "canRedo": true, "pageCount": 1, "currentPageIndex": 0, "canAddPage": false }
    },
    {
      "name": "geri alma sınırı 100 adım",
      "ops": [{ "op": "addMany", "count": 101, "prefix": "m" }, { "op": "undoMany", "count": 100 }],
      "expected": { "strokeIds": ["m1"], "canUndo": false, "canRedo": true, "pageCount": 1, "currentPageIndex": 0, "canAddPage": true }
    },
    {
      "name": "sayfalar ayrı geçmiş tutar",
      "ops": [{ "op": "addPage" }, { "op": "add", "id": "a1" }, { "op": "addPage" }, { "op": "undo" }, { "op": "addPage" }, { "op": "goToPage", "index": 0 }, { "op": "undo" }],
      "expected": { "strokeIds": [], "canUndo": false, "canRedo": true, "pageCount": 2, "currentPageIndex": 0, "canAddPage": false }
    },
    {
      "name": "en fazla 5 sayfa",
      "ops": [
        { "op": "add", "id": "p1" }, { "op": "addPage" },
        { "op": "add", "id": "p2" }, { "op": "addPage" },
        { "op": "add", "id": "p3" }, { "op": "addPage" },
        { "op": "add", "id": "p4" }, { "op": "addPage" },
        { "op": "add", "id": "p5" }, { "op": "addPage" }
      ],
      "expected": { "strokeIds": ["p5"], "canUndo": true, "canRedo": false, "pageCount": 5, "currentPageIndex": 4, "canAddPage": false }
    }
  ]
}
```

Dizi testlerinde beklenen alanlar **geçerli sayfaya** aittir (`strokeIds`, `canUndo`, `canRedo`); `canAddPage` belge düzeyindedir.

---

## 4. 📱 Mobil Kapsamı (`kadro` — Flutter)

### 4.1 Dosya haritası

| Dosya | Durum | İçerik |
|---|---|---|
| `lib/features/quiz/data/scratchpad_rules.dart` | YENİ | Tüm enum'lar, `ScratchpadSpec` sabitleri, `ScratchpadRules` saf fonksiyonları |
| `lib/features/quiz/data/models/scratchpad_document.dart` | YENİ | `ScratchStroke`, `ScratchAction` (sealed), `ScratchPage`, `ScratchpadDocument` |
| `lib/features/quiz/data/models/scratchpad_prefs.dart` | YENİ | `ScratchpadPrefs` (+ JSON) |
| `lib/features/quiz/data/scratchpad_prefs_repository.dart` | YENİ | Tercih okuma/yazma (try/catch) |
| `lib/core/services/local_storage_service.dart` | DEĞİŞİR | `loadScratchpadPrefsJson()` / `saveScratchpadPrefsJson()` |
| `lib/features/quiz/presentation/widgets/scratchpad/scratchpad_controller.dart` | YENİ | `ScratchpadController` |
| `lib/features/quiz/presentation/widgets/scratchpad/scratchpad_painters.dart` | YENİ | `ScratchInkPalette`, `buildSmoothPath`, `paintScratchStroke`, `ScratchInkCache`, `ScratchpadPaperPainter`, `ScratchpadInkPainter` |
| `lib/features/quiz/presentation/widgets/scratchpad/scratchpad_canvas.dart` | YENİ | `ScratchpadCanvas` (Listener) |
| `lib/features/quiz/presentation/widgets/scratchpad/scratchpad_toolbar.dart` | YENİ | `ScratchpadToolbar` |
| `lib/features/quiz/presentation/widgets/scratchpad/scratchpad_answer_strip.dart` | YENİ | `ScratchpadAnswerStrip` |
| `lib/features/quiz/presentation/widgets/scratchpad/scratchpad_workspace.dart` | YENİ | `ScratchpadKeys`, `ScratchpadWorkspace`, düzen widget'ları, soru başlığı |
| `lib/features/quiz/presentation/quiz_screen.dart` | DEĞİŞİR | Entegrasyon (§4.10) |
| `docs/parity_fixtures/scratchpad.json` | YENİ | §3.8 |
| `test/parity_fixtures_test.dart` | DEĞİŞİR | Yeni grup (§4.11) |
| `test/scratchpad_workspace_test.dart` | YENİ | Widget testleri (§4.11) |

Her yeni sınıf ve genel metotta GEMINI.md gereği Türkçe `///` açıklama ve 1–2 cümlelik Web/Angular karşılığı yaz (örn. `Listener` = DOM `pointerdown/move/up` dinleyicisi; `CustomPainter` = HTML `<canvas>` 2D çizim bağlamı; `ChangeNotifier` = RxJS `BehaviorSubject` / Angular Signal; `MenuAnchor` = açılır menü/`mat-menu`).

### 4.2 `scratchpad_rules.dart`

```dart
import 'dart:math' as math;
import 'dart:ui' show Offset;

import 'package:flutter/foundation.dart' show clampDouble;

/// Karalama kâğıdının yerleşim düzeni (TASK-194). Ekran türüne değil gövde ölçüsüne göre seçilir.
enum ScratchpadLayout { phone, stacked, sideBySide }

/// Kullanıcının bu test oturumundaki karalama kâğıdı niyeti.
enum ScratchpadIntent { none, opened, closed }

/// Çizim aracı; aynı zamanda kayıtlı çizginin türüdür (`eraser` = kısmi silgi çizgisi).
enum ScratchTool { pen, highlighter, eraser }

enum ScratchInk { ink, blue, red, green }

enum ScratchPenWidth { thin, medium, thick }

enum ScratchEraserMode { partial, stroke }

enum ScratchEraserSize { small, large }

enum ScratchBackground { grid, ruled, plain }

/// Ortak sabitler — `docs/parity_fixtures/scratchpad.json` `constants` ile birebir aynı.
class ScratchpadSpec {
  ScratchpadSpec._();

  static const double phoneMaxWidth = 600;
  static const double sideBySidePanelRatio = 0.36;
  static const double sideBySidePanelMin = 300;
  static const double sideBySidePanelMax = 440;
  static const double stackedPanelRatio = 0.38;
  static const double stackedPanelMin = 200;
  static const double stackedPanelMax = 420;
  static const double phoneOverlayRatio = 0.65;

  static const double penThin = 2;
  static const double penMedium = 3.5;
  static const double penThick = 6;
  static const double highlighterWidth = 18;
  static const double highlighterOpacity = 0.35;
  static const double eraserSmall = 16;
  static const double eraserLarge = 40;
  static const double strokeEraserRadius = 10;
  static const int maxPagesPerQuestion = 5;
  static const int maxUndoPerPage = 100;
  static const double minPointDistance = 1;
  static const double gridSpacing = 24;
  static const double ruledSpacing = 32;

  static const List<String> eligibleLessons = [
    'Matematik & Geometri',
    'Matematik',
    'Geometri',
    'Sayısal Yetenek',
    'Sayısal Mantık',
    'İstatistik',
    'Muhasebe',
    'İktisat',
    'Fizik',
    'Kimya',
  ];

  static double penWidthOf(ScratchPenWidth w) => switch (w) {
    ScratchPenWidth.thin => penThin,
    ScratchPenWidth.medium => penMedium,
    ScratchPenWidth.thick => penThick,
  };

  static double eraserSizeOf(ScratchEraserSize s) => switch (s) {
    ScratchEraserSize.small => eraserSmall,
    ScratchEraserSize.large => eraserLarge,
  };
}

/// Karalama kâğıdının saf (yan etkisiz) kuralları. Web: `src/domain/scratchpad.ts`.
class ScratchpadRules {
  ScratchpadRules._();

  static ScratchpadLayout resolveLayout(double width, double height) {
    if (width < ScratchpadSpec.phoneMaxWidth) return ScratchpadLayout.phone;
    if (width > height) return ScratchpadLayout.sideBySide;
    return ScratchpadLayout.stacked;
  }

  static double sideBySidePanelWidth(double width) => clampDouble(
    (width * ScratchpadSpec.sideBySidePanelRatio).roundToDouble(),
    ScratchpadSpec.sideBySidePanelMin,
    ScratchpadSpec.sideBySidePanelMax,
  );

  static double stackedPanelHeight(double height) => clampDouble(
    (height * ScratchpadSpec.stackedPanelRatio).roundToDouble(),
    ScratchpadSpec.stackedPanelMin,
    ScratchpadSpec.stackedPanelMax,
  );

  static double phoneOverlayMaxHeight(double height) =>
      (height * ScratchpadSpec.phoneOverlayRatio).roundToDouble();

  static bool isEligible({required String lesson, required bool hasFigure}) =>
      hasFigure || ScratchpadSpec.eligibleLessons.contains(lesson.trim());

  static bool shouldShow({
    required ScratchpadIntent intent,
    required bool autoOpen,
    required bool eligible,
    required ScratchpadLayout layout,
  }) {
    if (!eligible) return false;
    return switch (intent) {
      ScratchpadIntent.opened => true,
      ScratchpadIntent.closed => false,
      ScratchpadIntent.none => autoOpen && layout != ScratchpadLayout.phone,
    };
  }

  static bool shouldAppendPoint(Offset last, Offset next) =>
      (next - last).distance >= ScratchpadSpec.minPointDistance;

  static bool canAddPage({required int pageCount, required bool lastPageEmpty}) =>
      pageCount < ScratchpadSpec.maxPagesPerQuestion && !lastPageEmpty;

  static double distanceToSegment(Offset p, Offset a, Offset b) {
    final ab = b - a;
    final len2 = ab.dx * ab.dx + ab.dy * ab.dy;
    if (len2 == 0) return (p - a).distance;
    final t = clampDouble(
      ((p.dx - a.dx) * ab.dx + (p.dy - a.dy) * ab.dy) / len2,
      0,
      1,
    );
    return (p - Offset(a.dx + ab.dx * t, a.dy + ab.dy * t)).distance;
  }

  static bool strokeHitByEraser({
    required List<Offset> points,
    required double strokeWidth,
    required Offset center,
    required double radius,
  }) {
    if (points.isEmpty) return false;
    final threshold = radius + strokeWidth / 2;
    if (points.length == 1) return (center - points.first).distance <= threshold;
    for (var i = 0; i < points.length - 1; i++) {
      if (distanceToSegment(center, points[i], points[i + 1]) <= threshold) {
        return true;
      }
    }
    return false;
  }

  static List<Offset> sweepSamples(Offset from, Offset to, double radius) {
    final d = (to - from).distance;
    final steps = math.max(1, (d / (radius / 2)).ceil());
    return [
      for (var i = 1; i <= steps; i++) Offset.lerp(from, to, i / steps)!,
    ];
  }
}
```

### 4.3 `models/scratchpad_document.dart`

```dart
import 'dart:ui' show Offset, Rect;

import 'package:kadro/features/quiz/data/scratchpad_rules.dart';

/// Tek bir kalem/fosforlu/silgi çizgisi. Noktalar tuvalin sol-üstüne göre mantıksal px.
class ScratchStroke {
  ScratchStroke({
    required this.id,
    required this.tool,
    required this.ink,
    required this.width,
    List<Offset>? points,
  }) : points = points ?? <Offset>[];

  final String id;
  final ScratchTool tool;
  final ScratchInk ink;
  final double width;
  final List<Offset> points;
  Rect? _bounds;

  /// Kalınlığın yarısı kadar genişletilmiş sınır kutusu (silgi ön elemesi için).
  /// Çizgi bittikten sonra okunur; canlı çizgide kullanılmaz.
  Rect get bounds {
    final cached = _bounds;
    if (cached != null) return cached;
    if (points.isEmpty) return _bounds = Rect.zero;
    var minX = points.first.dx, maxX = minX;
    var minY = points.first.dy, maxY = minY;
    for (final p in points) {
      if (p.dx < minX) minX = p.dx;
      if (p.dx > maxX) maxX = p.dx;
      if (p.dy < minY) minY = p.dy;
      if (p.dy > maxY) maxY = p.dy;
    }
    return _bounds = Rect.fromLTRB(minX, minY, maxX, maxY).inflate(width / 2);
  }
}

sealed class ScratchAction {
  const ScratchAction();
}

final class AddStrokeAction extends ScratchAction {
  const AddStrokeAction(this.stroke);
  final ScratchStroke stroke;
}

final class RemoveStrokesAction extends ScratchAction {
  const RemoveStrokesAction(this.removed);

  /// (orijinal index, çizgi) — artan index sırasıyla.
  final List<(int, ScratchStroke)> removed;
}

final class ClearPageAction extends ScratchAction {
  const ClearPageAction(this.previous);
  final List<ScratchStroke> previous;
}

/// Bir karalama sayfası ve kendi geri al / yinele geçmişi (§3.3).
class ScratchPage {
  final List<ScratchStroke> strokes = [];
  final List<ScratchAction> _undo = [];
  final List<ScratchAction> _redo = [];

  /// Her değişiklikte artar; boyacı önbelleğinin anahtarıdır.
  int revision = 0;

  bool get isEmpty => strokes.isEmpty;
  bool get canUndo => _undo.isNotEmpty;
  bool get canRedo => _redo.isNotEmpty;

  void addStroke(ScratchStroke stroke) {
    strokes.add(stroke);
    _push(AddStrokeAction(stroke));
  }

  void removeStrokes(Set<String> ids) {
    final removed = <(int, ScratchStroke)>[];
    for (var i = 0; i < strokes.length; i++) {
      if (ids.contains(strokes[i].id)) removed.add((i, strokes[i]));
    }
    if (removed.isEmpty) return;
    strokes.removeWhere((s) => ids.contains(s.id));
    _push(RemoveStrokesAction(removed));
  }

  void clear() {
    if (strokes.isEmpty) return;
    final previous = List<ScratchStroke>.of(strokes);
    strokes.clear();
    _push(ClearPageAction(previous));
  }

  void undo() {
    if (_undo.isEmpty) return;
    final action = _undo.removeLast();
    switch (action) {
      case AddStrokeAction(:final stroke):
        strokes.remove(stroke);
      case RemoveStrokesAction(:final removed):
        for (final (index, stroke) in removed) {
          strokes.insert(index, stroke);
        }
      case ClearPageAction(:final previous):
        strokes
          ..clear()
          ..addAll(previous);
    }
    _redo.add(action);
    revision++;
  }

  void redo() {
    if (_redo.isEmpty) return;
    final action = _redo.removeLast();
    switch (action) {
      case AddStrokeAction(:final stroke):
        strokes.add(stroke);
      case RemoveStrokesAction(:final removed):
        final ids = {for (final (_, s) in removed) s.id};
        strokes.removeWhere((s) => ids.contains(s.id));
      case ClearPageAction():
        strokes.clear();
    }
    _undo.add(action);
    revision++;
  }

  void _push(ScratchAction action) {
    _undo.add(action);
    if (_undo.length > ScratchpadSpec.maxUndoPerPage) _undo.removeAt(0);
    _redo.clear();
    revision++;
  }
}

/// Bir sorunun karalama belgesi (1–5 sayfa). Yalnızca bellekte yaşar.
class ScratchpadDocument {
  ScratchpadDocument(this.questionId);

  final String questionId;
  final List<ScratchPage> pages = [ScratchPage()];
  int currentPageIndex = 0;
  int _strokeSeq = 0;

  ScratchPage get currentPage => pages[currentPageIndex];

  bool get canAddPage => ScratchpadRules.canAddPage(
    pageCount: pages.length,
    lastPageEmpty: pages.last.isEmpty,
  );

  String nextStrokeId() => 's${++_strokeSeq}';

  bool addPage() {
    if (!canAddPage) return false;
    pages.add(ScratchPage());
    currentPageIndex = pages.length - 1;
    return true;
  }

  void goToPage(int index) {
    if (index < 0 || index >= pages.length) return;
    currentPageIndex = index;
  }
}
```

### 4.4 `models/scratchpad_prefs.dart` + depo

```dart
import 'dart:convert';

import 'package:kadro/features/quiz/data/scratchpad_rules.dart';

class ScratchpadPrefs {
  const ScratchpadPrefs({
    this.penWidth = ScratchPenWidth.medium,
    this.penInk = ScratchInk.ink,
    this.eraserMode = ScratchEraserMode.partial,
    this.eraserSize = ScratchEraserSize.small,
    this.background = ScratchBackground.grid,
    this.stylusOnly = false,
    this.stylusPromptShown = false,
    this.autoOpen = false,
    this.introSeen = false,
  });

  static const ScratchpadPrefs defaults = ScratchpadPrefs();

  final ScratchPenWidth penWidth;
  final ScratchInk penInk;
  final ScratchEraserMode eraserMode;
  final ScratchEraserSize eraserSize;
  final ScratchBackground background;
  final bool stylusOnly;
  final bool stylusPromptShown;
  final bool autoOpen;
  final bool introSeen;

  ScratchpadPrefs copyWith({ /* tüm alanlar nullable parametre */ });

  Map<String, Object> toJson() => {
    'v': 1,
    'penWidth': penWidth.name,
    'penInk': penInk.name,
    'eraserMode': eraserMode.name,
    'eraserSize': eraserSize.name,
    'background': background.name,
    'stylusOnly': stylusOnly,
    'stylusPromptShown': stylusPromptShown,
    'autoOpen': autoOpen,
    'introSeen': introSeen,
  };

  String toJsonString() => jsonEncode(toJson());

  /// §3.4 ayrıştırma kuralları. Asla hata fırlatmaz.
  static ScratchpadPrefs parse(String? raw) {
    if (raw == null || raw.trim().isEmpty) return defaults;
    Object? decoded;
    try {
      decoded = jsonDecode(raw);
    } on FormatException {
      return defaults;
    }
    if (decoded is! Map<String, dynamic> || decoded['v'] != 1) return defaults;
    T pick<T extends Enum>(List<T> values, Object? v, T fallback) =>
        values.firstWhere((e) => e.name == v, orElse: () => fallback);
    bool flag(Object? v) => v is bool && v;
    return ScratchpadPrefs(
      penWidth: pick(ScratchPenWidth.values, decoded['penWidth'], ScratchPenWidth.medium),
      penInk: pick(ScratchInk.values, decoded['penInk'], ScratchInk.ink),
      eraserMode: pick(ScratchEraserMode.values, decoded['eraserMode'], ScratchEraserMode.partial),
      eraserSize: pick(ScratchEraserSize.values, decoded['eraserSize'], ScratchEraserSize.small),
      background: pick(ScratchBackground.values, decoded['background'], ScratchBackground.grid),
      stylusOnly: flag(decoded['stylusOnly']),
      stylusPromptShown: flag(decoded['stylusPromptShown']),
      autoOpen: flag(decoded['autoOpen']),
      introSeen: flag(decoded['introSeen']),
    );
  }
}
```

- `LocalStorageService`: `static const String _keyScratchpadPrefs = 'kadro_scratchpad_prefs_v1';` + `Future<String?> loadScratchpadPrefsJson()` ve `Future<void> saveScratchpadPrefsJson(String json)` — dosyadaki diğer metotlarla aynı `_getPrefs()` + `try/catch` + `debugPrint` kalıbı.
- `ScratchpadPrefsRepository({LocalStorageService? storage})` → `Future<ScratchpadPrefs> load()` (`ScratchpadPrefs.parse(await _storage.loadScratchpadPrefsJson())`, hata olursa `defaults`) ve `Future<void> save(ScratchpadPrefs prefs)` (hata yutulur, `debugPrint`).

### 4.5 `scratchpad_controller.dart`

İki ayrı bildirim kanalı vardır — **kritik performans kuralı**:
- `ScratchpadController` (`ChangeNotifier`): araç, tercih, sayfa, geri al/yinele durumu. Araç çubuğu ve kâğıt arka planı dinler. **Kalem hareketinde bildirim yapmaz.**
- `liveRevision` (`ValueNotifier<int>`): yalnızca mürekkep boyacısı dinler; her nokta/silme/geri almada artar.

```dart
class ScratchpadController extends ChangeNotifier {
  ScratchpadController({ScratchpadPrefsRepository? prefsRepository})
    : _prefsRepository = prefsRepository ?? ScratchpadPrefsRepository();

  final ScratchpadPrefsRepository _prefsRepository;
  final Map<String, ScratchpadDocument> _documents = {};
  final ValueNotifier<int> liveRevision = ValueNotifier<int>(0);

  ScratchpadDocument? _active;
  ScratchTool _tool = ScratchTool.pen;
  ScratchpadPrefs _prefs = ScratchpadPrefs.defaults;
  ScratchStroke? _live;
  bool _strokeErasing = false;
  Offset? _lastEraserPoint;
  final Set<String> _pendingErase = {};
  int _pendingEraseVersion = 0;
  bool _stylusSeen = false;
  bool _disposed = false;

  /// İlk kalem dokunuşunda (bir kez) çağrılır; çalışma alanı bildirimi gösterir.
  VoidCallback? onFirstStylusDetected;

  ScratchTool get tool => _tool;
  ScratchpadPrefs get prefs => _prefs;
  ScratchpadDocument get document => _active!;
  ScratchPage get page => document.currentPage;
  ScratchStroke? get liveStroke => _live;
  Set<String> get pendingErase => _pendingErase;
  int get pendingEraseVersion => _pendingEraseVersion;
  bool get isDrawing => _live != null || _strokeErasing;

  Future<void> loadPrefs() async {
    final loaded = await _prefsRepository.load();
    if (_disposed) return;
    _prefs = loaded;
    notifyListeners();
  }

  /// Etkin soruyu bağlar. SESSİZDİR (bildirim yapmaz): yalnızca
  /// `ScratchpadWorkspace.initState/didUpdateWidget` içinden çağrılır; o anda alt ağaç zaten yeniden kuruluyor.
  void attach(String questionId) {
    if (_active?.questionId == questionId) return;
    _resetLive();
    _active = _documents.putIfAbsent(questionId, () => ScratchpadDocument(questionId));
  }

  // --- Araç ve tercihler (her biri notifyListeners + kalıcı kayıt) ---
  void selectTool(ScratchTool t) { if (_tool == t) return; _tool = t; notifyListeners(); }
  void setPenWidth(ScratchPenWidth w) { _tool = ScratchTool.pen; _updatePrefs(_prefs.copyWith(penWidth: w)); }
  void setPenInk(ScratchInk ink) { _tool = ScratchTool.pen; _updatePrefs(_prefs.copyWith(penInk: ink)); }
  void setEraserMode(ScratchEraserMode m) { _tool = ScratchTool.eraser; _updatePrefs(_prefs.copyWith(eraserMode: m)); }
  void setEraserSize(ScratchEraserSize s) { _tool = ScratchTool.eraser; _updatePrefs(_prefs.copyWith(eraserSize: s)); }
  void setBackground(ScratchBackground b) => _updatePrefs(_prefs.copyWith(background: b));
  void setStylusOnly(bool v) => _updatePrefs(_prefs.copyWith(stylusOnly: v));
  void setAutoOpen(bool v) => _updatePrefs(_prefs.copyWith(autoOpen: v));
  void markIntroSeen() { if (!_prefs.introSeen) _updatePrefs(_prefs.copyWith(introSeen: true)); }

  void _updatePrefs(ScratchpadPrefs next) {
    _prefs = next;
    notifyListeners();
    unawaited(_prefsRepository.save(next));
  }

  // --- Çizim yaşam döngüsü (ScratchpadCanvas çağırır) ---
  bool beginStroke(Offset point, {required PointerDeviceKind kind}) {
    if (_active == null || isDrawing) return false;
    final isStylus = kind == PointerDeviceKind.stylus || kind == PointerDeviceKind.invertedStylus;
    if (isStylus) _handleStylusSeen();
    if (kind == PointerDeviceKind.touch && _prefs.stylusOnly) return false;

    final effectiveTool = kind == PointerDeviceKind.invertedStylus ? ScratchTool.eraser : _tool;
    if (effectiveTool == ScratchTool.eraser && _prefs.eraserMode == ScratchEraserMode.stroke) {
      _strokeErasing = true;
      _lastEraserPoint = point;
      _eraseAt(point);
      return true;
    }
    _live = ScratchStroke(
      id: document.nextStrokeId(),
      tool: effectiveTool,
      ink: _prefs.penInk,
      width: switch (effectiveTool) {
        ScratchTool.pen => ScratchpadSpec.penWidthOf(_prefs.penWidth),
        ScratchTool.highlighter => ScratchpadSpec.highlighterWidth,
        ScratchTool.eraser => ScratchpadSpec.eraserSizeOf(_prefs.eraserSize),
      },
      points: [point],
    );
    liveRevision.value++;
    return true;
  }

  void extendStroke(Offset point) {
    if (_strokeErasing) {
      final from = _lastEraserPoint ?? point;
      for (final s in ScratchpadRules.sweepSamples(from, point, ScratchpadSpec.strokeEraserRadius)) {
        _eraseAt(s);
      }
      _lastEraserPoint = point;
      return;
    }
    final live = _live;
    if (live == null || !ScratchpadRules.shouldAppendPoint(live.points.last, point)) return;
    live.points.add(point);
    liveRevision.value++;
  }

  void endStroke() {
    if (_strokeErasing) {
      final ids = Set<String>.of(_pendingErase);
      _resetLive();
      if (ids.isNotEmpty) page.removeStrokes(ids);
      _afterHistoryChange();
      return;
    }
    final live = _live;
    if (live == null) return;
    _live = null;
    page.addStroke(live);
    _afterHistoryChange();
  }

  void cancelStroke() { _resetLive(); liveRevision.value++; }

  // --- Geçmiş ve sayfalar ---
  void undo() { if (isDrawing) return; page.undo(); _afterHistoryChange(); }
  void redo() { if (isDrawing) return; page.redo(); _afterHistoryChange(); }
  void clearPage() { if (isDrawing) return; page.clear(); _afterHistoryChange(); }
  bool addPage() { final ok = document.addPage(); if (ok) _afterHistoryChange(); return ok; }
  void goToPage(int index) { document.goToPage(index); _afterHistoryChange(); }

  void _afterHistoryChange() { liveRevision.value++; notifyListeners(); }

  void _resetLive() {
    _live = null;
    _strokeErasing = false;
    _lastEraserPoint = null;
    if (_pendingErase.isNotEmpty) { _pendingErase.clear(); _pendingEraseVersion++; }
  }

  void _eraseAt(Offset c) {
    var changed = false;
    for (final s in page.strokes) {
      if (s.tool == ScratchTool.eraser || _pendingErase.contains(s.id)) continue;
      if (!s.bounds.inflate(ScratchpadSpec.strokeEraserRadius).contains(c)) continue;
      if (ScratchpadRules.strokeHitByEraser(points: s.points, strokeWidth: s.width, center: c, radius: ScratchpadSpec.strokeEraserRadius)) {
        _pendingErase.add(s.id);
        changed = true;
      }
    }
    if (changed) { _pendingEraseVersion++; liveRevision.value++; }
  }

  void _handleStylusSeen() {
    if (_stylusSeen) return;
    _stylusSeen = true;
    if (_prefs.stylusPromptShown) return;
    _updatePrefs(_prefs.copyWith(stylusOnly: true, stylusPromptShown: true));
    onFirstStylusDetected?.call();
  }

  @override
  void dispose() {
    _disposed = true;
    liveRevision.dispose();
    super.dispose();
  }
}
```

(`unawaited` için `dart:async`, `PointerDeviceKind` için `dart:ui` import edilir. Kod parçasındaki tek satırlık metotları `dart format` biçimlendirir.)

### 4.6 `scratchpad_painters.dart`

```dart
/// Tema renklerinden üretilen çizim paleti (§3.5). Değer eşitliği önbellek anahtarıdır.
@immutable
class ScratchInkPalette {
  const ScratchInkPalette({required this.ink, required this.blue, required this.red,
      required this.green, required this.highlighter, required this.paper, required this.gridLine});

  factory ScratchInkPalette.of(ColorScheme cs) => ScratchInkPalette(
    ink: cs.onSurface, blue: cs.primary, red: cs.error, green: cs.secondary,
    highlighter: cs.tertiary, paper: cs.surface, gridLine: cs.outlineVariant.withValues(alpha: 0.6),
  );

  final Color ink, blue, red, green, highlighter, paper, gridLine;

  Color colorOf(ScratchInk i) => switch (i) {
    ScratchInk.ink => ink, ScratchInk.blue => blue, ScratchInk.red => red, ScratchInk.green => green,
  };

  @override
  bool operator ==(Object other) => other is ScratchInkPalette && other.ink == ink && other.blue == blue
      && other.red == red && other.green == green && other.highlighter == highlighter
      && other.paper == paper && other.gridLine == gridLine;

  @override
  int get hashCode => Object.hash(ink, blue, red, green, highlighter, paper, gridLine);
}

/// §3.6 orta nokta Bézier yumuşatması.
Path buildSmoothPath(List<Offset> pts) {
  final path = Path()..moveTo(pts.first.dx, pts.first.dy);
  if (pts.length == 2) return path..lineTo(pts[1].dx, pts[1].dy);
  for (var i = 1; i < pts.length - 1; i++) {
    final mid = Offset.lerp(pts[i], pts[i + 1], 0.5)!;
    path.quadraticBezierTo(pts[i].dx, pts[i].dy, mid.dx, mid.dy);
  }
  return path..lineTo(pts.last.dx, pts.last.dy);
}

void paintScratchStroke(Canvas canvas, ScratchStroke s, ScratchInkPalette palette) {
  if (s.points.isEmpty) return;
  final paint = Paint()
    ..isAntiAlias = true
    ..style = PaintingStyle.stroke
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round
    ..strokeWidth = s.width;
  switch (s.tool) {
    case ScratchTool.pen:
      paint.color = palette.colorOf(s.ink);
    case ScratchTool.highlighter:
      paint.color = palette.highlighter.withValues(alpha: ScratchpadSpec.highlighterOpacity);
    case ScratchTool.eraser:
      paint
        ..blendMode = BlendMode.clear
        ..color = palette.ink; // clear modunda renk yok sayılır
  }
  if (s.points.length == 1) {
    canvas.drawCircle(s.points.first, s.width / 2, paint..style = PaintingStyle.fill);
    return;
  }
  canvas.drawPath(buildSmoothPath(s.points), paint);
}

/// Kaydedilmiş çizgilerin `ui.Picture` önbelleği. Sayfa, revizyon, palet veya
/// geçici silme kümesi değişince yeniden kaydedilir. Canvas State'i sahiplenir ve dispose eder.
class ScratchInkCache {
  ui.Picture? _picture;
  ScratchPage? _page;
  int _revision = -1;
  int _eraseVersion = -1;
  ScratchInkPalette? _palette;

  ui.Picture resolve(ScratchPage page, ScratchInkPalette palette, Set<String> hidden, int eraseVersion) {
    final cached = _picture;
    if (cached != null && identical(page, _page) && page.revision == _revision
        && palette == _palette && eraseVersion == _eraseVersion) {
      return cached;
    }
    cached?.dispose();
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    for (final s in page.strokes) {
      if (!hidden.contains(s.id)) paintScratchStroke(canvas, s, palette);
    }
    _page = page; _revision = page.revision; _palette = palette; _eraseVersion = eraseVersion;
    return _picture = recorder.endRecording();
  }

  void dispose() { _picture?.dispose(); _picture = null; }
}

/// Kâğıt + ızgara. Yalnızca arka plan / palet değişince boyanır.
class ScratchpadPaperPainter extends CustomPainter {
  const ScratchpadPaperPainter({required this.background, required this.palette});
  final ScratchBackground background;
  final ScratchInkPalette palette;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = palette.paper);
    final line = Paint()..color = palette.gridLine..strokeWidth = 1;
    if (background == ScratchBackground.grid) {
      for (double x = 0; x <= size.width; x += ScratchpadSpec.gridSpacing) {
        canvas.drawLine(Offset(x, 0), Offset(x, size.height), line);
      }
      for (double y = 0; y <= size.height; y += ScratchpadSpec.gridSpacing) {
        canvas.drawLine(Offset(0, y), Offset(size.width, y), line);
      }
    } else if (background == ScratchBackground.ruled) {
      for (double y = 0; y <= size.height; y += ScratchpadSpec.ruledSpacing) {
        canvas.drawLine(Offset(0, y), Offset(size.width, y), line);
      }
    }
  }

  @override
  bool shouldRepaint(ScratchpadPaperPainter old) => old.background != background || old.palette != palette;
}

/// Mürekkep katmanı: önbellekli resim + canlı çizgi, tek `saveLayer` içinde (silgi yalnız mürekkebi siler).
class ScratchpadInkPainter extends CustomPainter {
  ScratchpadInkPainter({required this.controller, required this.page, required this.cache, required this.palette})
    : super(repaint: controller.liveRevision);

  final ScratchpadController controller;
  final ScratchPage page; // yalnızca shouldRepaint karşılaştırması için
  final ScratchInkCache cache;
  final ScratchInkPalette palette;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.saveLayer(Offset.zero & size, Paint());
    canvas.drawPicture(cache.resolve(controller.page, palette, controller.pendingErase, controller.pendingEraseVersion));
    final live = controller.liveStroke;
    if (live != null) paintScratchStroke(canvas, live, palette);
    canvas.restore();
  }

  @override
  bool shouldRepaint(ScratchpadInkPainter old) =>
      !identical(old.page, page) || old.palette != palette || old.controller != controller || old.cache != cache;
}
```

(`ui` = `import 'dart:ui' as ui;`. Renkler yalnızca `ColorScheme`'den gelir; bu dosyada `Color(0x…)` YOK.)

### 4.7 `scratchpad_canvas.dart`

```dart
/// Çizim yüzeyi. `Listener` ham işaretçi olaylarını kullanır (GestureDetector'ın
/// 18 px "kaydırma eşiği" çizginin başını yutardı). Web karşılığı: canvas üzerinde pointerdown/move/up.
class ScratchpadCanvas extends StatefulWidget {
  const ScratchpadCanvas({super.key, required this.controller});
  final ScratchpadController controller;

  @override
  State<ScratchpadCanvas> createState() => _ScratchpadCanvasState();
}

class _ScratchpadCanvasState extends State<ScratchpadCanvas> {
  final ScratchInkCache _cache = ScratchInkCache();
  int? _activePointer;

  @override
  void dispose() { _cache.dispose(); super.dispose(); }

  void _onDown(PointerDownEvent e) {
    if (_activePointer != null) return; // tek işaretçi kuralı
    if (e.kind == PointerDeviceKind.mouse && e.buttons != kPrimaryMouseButton) return;
    if (widget.controller.beginStroke(e.localPosition, kind: e.kind)) _activePointer = e.pointer;
  }

  void _onMove(PointerMoveEvent e) {
    if (e.pointer == _activePointer) widget.controller.extendStroke(e.localPosition);
  }

  void _onUp(PointerUpEvent e) {
    if (e.pointer != _activePointer) return;
    _activePointer = null;
    widget.controller.endStroke();
  }

  void _onCancel(PointerCancelEvent e) {
    if (e.pointer != _activePointer) return;
    _activePointer = null;
    widget.controller.cancelStroke();
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final palette = ScratchInkPalette.of(Theme.of(context).colorScheme);
    return Semantics(
      label: 'Karalama alanı',
      hint: 'Parmağınızla veya kalemle yazın',
      child: ClipRect(
        child: RepaintBoundary(
          child: Listener(
            behavior: HitTestBehavior.opaque,
            onPointerDown: _onDown,
            onPointerMove: _onMove,
            onPointerUp: _onUp,
            onPointerCancel: _onCancel,
            child: Stack(
              fit: StackFit.expand,
              children: [
                ListenableBuilder(
                  listenable: controller,
                  builder: (context, _) => CustomPaint(
                    painter: ScratchpadPaperPainter(background: controller.prefs.background, palette: palette),
                  ),
                ),
                CustomPaint(
                  painter: ScratchpadInkPainter(controller: controller, page: controller.page, cache: _cache, palette: palette),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
```

`kPrimaryMouseButton` → `package:flutter/gestures.dart`.

### 4.8 `scratchpad_toolbar.dart`

`ScratchpadToolbar({super.key, required ScratchpadController controller, required bool compact, required VoidCallback onClose})` — `StatelessWidget`, içi `ListenableBuilder(listenable: controller)` + `LayoutBuilder` (genişlik eşikleri §2.7).

- Kök: `Container(key: ScratchpadKeys.toolbar, height: compact ? 48 : 52, padding: EdgeInsets.symmetric(horizontal: 8), decoration: BoxDecoration(color: cs.surfaceContainerLow, border: Border(bottom: BorderSide(color: cs.outlineVariant))))`.
- İçerik: `Row[ Expanded(SingleChildScrollView(scrollDirection: Axis.horizontal, child: Row(sol gruplar))), sağ grup ]`. Sol grup taşarsa yatay kayar (büyük yazı ölçeğine karşı güvence); sağ grup (sayfa, ⋯, ✕) her zaman görünür.
- Gruplar arası ayırıcı: `const SizedBox(height: 24, child: VerticalDivider(width: 12))`.

| Öğe | Widget | İkon (pasif / seçili) | Davranış |
|---|---|---|---|
| Kalem | `_ToolButton` (+`MenuAnchor`) | `PhosphorIconsRegular.pencilSimpleLine` / `PhosphorIconsFill.pencilSimpleLine` | Seçili değilse `selectTool(pen)`. Seçiliyse ve satır içi değilse seçenek menüsünü aç. Sağ altta 6 px `palette.colorOf(prefs.penInk)` noktası |
| Fosforlu | `_ToolButton` | `PhosphorIconsRegular.highlighter` / `PhosphorIconsFill.highlighter` | `selectTool(highlighter)`; seçeneği yok |
| Silgi | `_ToolButton` (+`MenuAnchor`) | `PhosphorIconsRegular.eraser` / `PhosphorIconsFill.eraser` | Kalem gibi; menü: mod + boyut |
| Bağlam grubu (≥ 560) | `_PenOptions` / `_EraserOptions` | — | Kalem: 4 `_InkSwatch` + 3 `_WidthDot`; Silgi: `SegmentedButton<ScratchEraserMode>` (`Kısmi`, `Tüm çizgi`) + Kısmi ise `SegmentedButton<ScratchEraserSize>` (`Küçük`, `Büyük`) |
| Geri al | `IconButton` | `PhosphorIconsRegular.arrowUUpLeft` | `controller.page.canUndo ? controller.undo : null` |
| Yinele | `IconButton` (genişlik < 360 ise ⋯ menüsüne taşınır) | `PhosphorIconsRegular.arrowUUpRight` | `canRedo ? redo : null` |
| Sayfa | `MenuAnchor` + `TextButton.icon` | `PhosphorIconsRegular.files` | Etiket §2.12; menü: `MenuItemButton` × sayfa (geçerlide `leadingIcon: PhosphorIcon(PhosphorIconsRegular.check)`) → `goToPage(i)`; `Divider`; `MenuItemButton(leadingIcon: plus, onPressed: document.canAddPage ? () => controller.addPage() : null, child: Text('Yeni sayfa'))` |
| ⋯ | `MenuAnchor` + `IconButton` | `PhosphorIconsRegular.dotsThreeVertical` | `RadioMenuButton<ScratchBackground>` × 3 → `setBackground`; `Divider`; `CheckboxMenuButton` `Yalnızca kalemle çiz` → `setStylusOnly`; `CheckboxMenuButton` `Matematikte otomatik aç (geniş ekran)` → `setAutoOpen`; `Divider`; (dar ise) `Yinele`; `MenuItemButton` `Sayfayı temizle` (ikon `PhosphorIconsRegular.trash`, metin ve ikon `cs.error`, sayfa boşsa `onPressed: null`) |
| Kapat | `IconButton` | `PhosphorIconsRegular.x` | `onClose` |

- `_ToolButton`: 40×40, köşe 12; seçiliyken arka plan `cs.primaryContainer`, ikon `cs.onPrimaryContainer`; değilken arka plan yok, ikon `cs.onSurfaceVariant`. `Semantics(button: true, selected: …)` + `Tooltip` (§2.12).
- `_InkSwatch`: 24 px daire, dolgu `palette.colorOf(ink)`; seçiliyse 2 px boşluk + 2 px `cs.onSurface` halka. Dokunma alanı 36×36. Semantics etiketi renk adı.
- `_WidthDot`: 28×28 dokunma alanında, çapı İnce 4 / Orta 7 / Kalın 12 olan `cs.onSurface` dolu daire; seçiliyse arka plan `cs.surfaceContainerHighest`, köşe 8. Semantics etiketi kalınlık adı.
- Sıkışık moddaki menü içeriği satır içi bağlam grubuyla aynı widget'lardır (`_PenOptions`, `_EraserOptions`), `MenuAnchor.menuChildren` içinde `Padding(EdgeInsets.all(12))` ile.
- `Sayfayı temizle` sonrası: `ScaffoldMessenger.of(context)..hideCurrentSnackBar()..showSnackBar(SnackBar(content: Text('Sayfa temizlendi'), action: SnackBarAction(label: 'Geri Al', onPressed: controller.undo), duration: Duration(seconds: 4)))`.

### 4.9 `scratchpad_answer_strip.dart` ve `scratchpad_workspace.dart`

**`ScratchpadAnswerStrip`** (`StatelessWidget`):

```dart
const ScratchpadAnswerStrip({
  super.key,
  required this.statuses,           // List<OptionStatus>, uzunluk = şık sayısı
  required this.eliminated,         // Set<int>
  required this.selectionEnabled,   // _isExamMode || !_isAnswered
  required this.onSelect,           // ValueChanged<int>
  required this.onToggleEliminate,  // ValueChanged<int>
  required this.onPrevious,         // VoidCallback? (ilk soruda null)
  required this.primaryAction,      // VoidCallback?
  required this.primaryIcon,        // IconData
  required this.primaryLabel,       // String
  required this.compact,            // telefon düzeni
});

/// Uzun etiketi telefon için kısaltır (§2.8).
static String shortLabelFor(String label) => switch (label) {
  'Cevabı Onayla' => 'Onayla',
  'Sonraki Soru' => 'Sonraki',
  'Testi Bitir ve Sonucu Gör' => 'Bitir',
  _ => label,
};
```

- Kök: `Container(key: ScratchpadKeys.answerStrip, height: compact ? 56 : 64, padding: EdgeInsets.symmetric(horizontal: compact ? 8 : 12), decoration: üst kenarlık cs.outlineVariant, renk cs.surface)`.
- `Row[ IconButton.outlined(icon: PhosphorIcon(PhosphorIconsBold.caretLeft, size: 18), tooltip: 'Önceki Soru', onPressed: onPrevious), SizedBox(8), Expanded(Center(ConstrainedBox(maxWidth: 320, child: Row(children: [for i: Expanded(Padding(EdgeInsets.symmetric(horizontal: 2), child: _AnswerPill(key: ScratchpadKeys.pill(i), …)))])))), SizedBox(8), FilledButton.icon(onPressed: primaryAction, icon: PhosphorIcon(primaryIcon, size: 18), label: Text(compact ? shortLabelFor(primaryLabel) : primaryLabel)) ]`.
- `_AnswerPill`: yükseklik `compact ? 40 : 44`, köşe 12, `InkWell(onTap: selectionEnabled ? () => onSelect(i) : null, onLongPress: selectionEnabled ? () => onToggleEliminate(i) : null)`. Renkler `OptionTile` rozet eşlemesiyle aynı (`lib/features/quiz/presentation/widgets/option_tile.dart` içindeki `switch (status)`): normal → arka plan `cs.surfaceContainerLow`, kenarlık 1.5 px `cs.outlineVariant`, harf `cs.onSurfaceVariant` · selected → `cs.onSurface` / harf `cs.surface` · correct → `cs.secondary` / `cs.onSecondary` · wrong → `cs.error` / `cs.onError`. Elenmiş: harf `TextDecoration.lineThrough`, tüm hap `Opacity(0.45)`. Harf stili `textTheme.titleMedium` w700. `Semantics(button: true, selected: status == selected, label: '$harf şıkkı')`.

**`ScratchpadKeys`** (`scratchpad_workspace.dart` başında):

```dart
abstract final class ScratchpadKeys {
  static const sideBySide = ValueKey<String>('scratch-layout-sideBySide');
  static const stacked = ValueKey<String>('scratch-layout-stacked');
  static const phone = ValueKey<String>('scratch-layout-phone');
  static const canvas = ValueKey<String>('scratch-canvas');
  static const toolbar = ValueKey<String>('scratch-toolbar');
  static const answerStrip = ValueKey<String>('scratch-answer-strip');
  static const entryButton = ValueKey<String>('scratch-entry-button');
  static const questionToggle = ValueKey<String>('scratch-question-toggle');
  static ValueKey<String> pill(int i) => ValueKey<String>('scratch-pill-$i');
}
```

**`ScratchpadWorkspace`** (`StatefulWidget`):

```dart
const ScratchpadWorkspace({
  super.key,
  required this.controller,
  required this.layout,             // ScratchpadLayout (QuizScreen'in LayoutBuilder'ı hesaplar)
  required this.questionId,
  required this.questionNumberLabel, // 'Soru 12 / 30'
  required this.previewText,        // düz metin (aşağıda)
  required this.questionContent,    // Widget: meta çubuk + görsel + soru + şıklar (+ çözüm)
  required this.answerStrip,        // Widget: ScratchpadAnswerStrip
  required this.answerRevealed,     // !_isExamMode && _isAnswered
  required this.explanationKey,     // GlobalKey (çözüm kartı)
  required this.onClose,
});
```

State kuralları:
- `initState`: `controller.attach(questionId)`; `_expanded = layout != ScratchpadLayout.phone`; `controller.onFirstStylusDetected = _showStylusSnackBar`.
- `didUpdateWidget(old)`: soru değiştiyse `controller.attach(questionId)` ve `_expanded = true` (setState gerekmez, build zaten gelecek). `!old.answerRevealed && answerRevealed` ise `_expanded = true` ve `WidgetsBinding.instance.addPostFrameCallback` içinde `explanationKey.currentContext` varsa `Scrollable.ensureVisible(ctx, duration: const Duration(milliseconds: 250), alignment: 0.1)`. Düzen `sideBySide`'a geçtiyse `_expanded = true`.
- `dispose`: `controller.onFirstStylusDetected = null`.
- `_showStylusSnackBar`: `ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Kalem algılandı: parmak ve avuç dokunuşları artık çizmez. ⋯ menüsünden değiştirebilirsin.'), duration: Duration(seconds: 5)))`.
- Kısayollar: kök `CallbackShortcuts(bindings: {...}, child: Focus(autofocus: true, child: …))`. Bağlar: `SingleActivator(LogicalKeyboardKey.keyP)` → `selectTool(pen)`; `keyH` → highlighter; `keyS` → eraser; `SingleActivator(keyZ, control: true)` ve `(keyZ, meta: true)` → `undo`; `(keyZ, control: true, shift: true)`, `(keyZ, meta: true, shift: true)`, `(keyY, control: true)` → `redo`; `SingleActivator(LogicalKeyboardKey.escape)` → `onClose`.

Ortak parçalar (build içinde bir kez oluşturulur, düzen widget'larına slot olarak verilir):
- `toolbar = ScratchpadToolbar(controller:, compact: layout == phone, onClose:)`
- `canvas = ScratchpadCanvas(key: ScratchpadKeys.canvas, controller:)`
- `scroll = SingleChildScrollView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 16), child: questionContent)`
- `header = _ScratchQuestionHeader(expanded:, numberLabel:, previewText:, onToggle: () => setState(() => _expanded = !_expanded))`

Düzenler (GEMINI.md gereği `_buildX()` yerine ayrı private `StatelessWidget`'lar; her biri `LayoutBuilder` ile gövde ölçüsünü okur):

| Widget | Ağaç |
|---|---|
| `_SideBySideScratchLayout` (key `ScratchpadKeys.sideBySide`) | `Row[ SizedBox(width: sideBySidePanelWidth(w), child: ColoredBox(cs.surface, scroll)), VerticalDivider(width: 1), Expanded(Column[toolbar, Expanded(canvas), answerStrip]) ]` — başlık yok (meta çubuk içerikte var) |
| `_StackedScratchLayout` (key `ScratchpadKeys.stacked`) | `Column[ expanded ? SizedBox(height: stackedPanelHeight(h), child: Column[header, Expanded(scroll)]) : header, Divider(height: 1), toolbar, Expanded(canvas), answerStrip ]` |
| `_PhoneScratchLayout` (key `ScratchpadKeys.phone`) | `Column[ header, Expanded(Stack[ Column[toolbar, Expanded(canvas)], if expanded ...[ Positioned.fill(GestureDetector(onTap: collapse, child: ColoredBox(cs.scrim.withValues(alpha: 0.32)))), Positioned(top: 0, left: 0, right: 0, child: ConstrainedBox(constraints: BoxConstraints(maxHeight: phoneOverlayMaxHeight(h)), child: Material(color: cs.surface, elevation: 3, child: scroll))) ] ]), answerStrip ]` |

`_ScratchQuestionHeader`: `InkWell(onTap: onToggle)` + `Container(padding: EdgeInsets.fromLTRB(16, 6, 4, 6), color: cs.surfaceContainerLow)`; `Row[ Expanded(expanded ? Text(numberLabel, labelLarge w700, onSurfaceVariant) : Column(crossAxisAlignment: start, mainAxisSize: min, children: [Text(numberLabel.toUpperCase(), labelSmall, cs.primary, w700), Text(previewText, maxLines: 2, overflow: ellipsis, style: bodyMedium)])), IconButton(key: ScratchpadKeys.questionToggle, icon: PhosphorIcon(expanded ? PhosphorIconsRegular.caretUp : PhosphorIconsRegular.caretDown), tooltip: expanded ? 'Soruyu gizle' : 'Soruyu göster', onPressed: onToggle) ]`. (Türkçe büyük harf için `toUpperCase()` "SORU" üretir; "İ" sorunu yoktur.)

### 4.10 `quiz_screen.dart` entegrasyonu (kesin değişiklikler)

1. **Import'lar:** `scratchpad_rules.dart`, `widgets/scratchpad/scratchpad_controller.dart`, `scratchpad_workspace.dart`, `scratchpad_answer_strip.dart`, `package:kadro/core/utils/math_text.dart` (zaten yoksa).
2. **State alanları** (`_QuizScreenState`, `_isFinishing` alanının altına):
   ```dart
   /// TASK-194: Karalama kâğıdı (yalnızca bellekte; test bitince yok olur).
   final ScratchpadController _scratchpad = ScratchpadController();
   ScratchpadIntent _scratchpadIntent = ScratchpadIntent.none;
   final GlobalKey _scratchExplanationKey = GlobalKey();
   ```
3. **`initState` sonuna:** `_scratchpad.loadPrefs().then((_) { if (mounted) setState(() {}); });`
4. **`dispose` içine** (`super.dispose()` öncesi): `_scratchpad.dispose();`
5. **Yeni metotlar** (`_toggleFlagQuestion` altına):
   ```dart
   void _openScratchpad() {
     setState(() => _scratchpadIntent = ScratchpadIntent.opened);
     _scratchpad.markIntroSeen();
   }

   void _closeScratchpad() {
     setState(() => _scratchpadIntent = ScratchpadIntent.closed);
   }
   ```
6. **`_QuestionMetaBar`:** iki yeni parametre `final VoidCallback? onOpenScratchpad;` ve `final bool showScratchpadIntroDot;` (varsayılan `false`). Bayrak düğmesinden **önce**: `if (onOpenScratchpad != null) _ScratchpadEntryButton(onTap: onOpenScratchpad!, showIntroDot: showScratchpadIntroDot)`.
   - `_ScratchpadEntryButton` (quiz_screen.dart içinde private `StatelessWidget`, bayrak hapıyla aynı ölçüler): `key: ScratchpadKeys.entryButton`, `Semantics(button: true, label: 'Karalama kâğıdını aç')`, `Tooltip('Karalama kâğıdı (kalemle çöz)')`, `InkWell` → `Container(padding: h8 v4, margin: right 8, radius 8, color: cs.primaryContainer, border: cs.primary)`, içerik `Row[PhosphorIcon(PhosphorIconsBold.pencilSimpleLine, size: 14, color: cs.onPrimaryContainer), if (MediaQuery.sizeOf(context).width >= 380) ...[SizedBox(4), Text('Karala', labelSmall w600 cs.onPrimaryContainer)]]`. Tümü `Badge(smallSize: 8, backgroundColor: cs.tertiary, isLabelVisible: showIntroDot, child: …)` ile sarılır.
7. **`build` içinde**, `visualAidCard` hesaplandıktan sonra:
   ```dart
   final scratchEligible = ScratchpadRules.isEligible(
     lesson: question.lesson,
     hasFigure: question.figureSvg?.isNotEmpty ?? false,
   );
   ```
   Normal gövdedeki `_QuestionMetaBar(...)` çağrısına `onOpenScratchpad: scratchEligible ? _openScratchpad : null, showScratchpadIntroDot: !_scratchpad.prefs.introSeen` ekle.
8. **Kâğıt içeriği** (aynı yerde):
   ```dart
   final scratchQuestionContent = Column(
     crossAxisAlignment: CrossAxisAlignment.stretch,
     children: [
       _QuestionMetaBar(
         topic: question.topic,
         questionNumber: _currentIndex + 1,
         totalQuestions: _questions.length,
         isFlagged: isFlagged,
         onToggleFlag: _toggleFlagQuestion,
         onOpenPalette: _showQuestionPaletteBottomSheet,
       ),
       AppSpacing.gapSm,
       if (visualAidCard != null) ...[visualAidCard, AppSpacing.gapMd],
       questionAndOptionsColumn,
       if (!_isExamMode && _isAnswered) ...[
         AppSpacing.gapMd,
         KeyedSubtree(
           key: _scratchExplanationKey,
           child: _ExplanationCard(
             explanation: question.explanation,
             distractorTrap: question.distractorTrap,
           ),
         ),
       ],
     ],
   );
   ```
9. **`Scaffold.body`:** mevcut `ResponsiveContentWrapper(...)` ifadesini **değiştirmeden** `final Widget normalBody = ResponsiveContentWrapper(...);` olarak `return Scaffold(` satırından önceye taşı ve `body:` şu olsun:
   ```dart
   body: LayoutBuilder(
     builder: (context, constraints) {
       final layout = ScratchpadRules.resolveLayout(constraints.maxWidth, constraints.maxHeight);
       final showScratchpad = ScratchpadRules.shouldShow(
         intent: _scratchpadIntent,
         autoOpen: _scratchpad.prefs.autoOpen,
         eligible: scratchEligible,
         layout: layout,
       );
       if (!showScratchpad) return normalBody;
       // PopScope: Android geri / iOS kenardan kaydırma önce kâğıdı kapatır (Angular CanDeactivate benzeri).
       return PopScope(
         canPop: false,
         onPopInvokedWithResult: (didPop, _) {
           if (!didPop) _closeScratchpad();
         },
         child: ScratchpadWorkspace(
           controller: _scratchpad,
           layout: layout,
           questionId: question.id,
           questionNumberLabel: 'Soru ${_currentIndex + 1} / ${_questions.length}',
           previewText: mathToPlainText(question.text).replaceAll(RegExp(r'\s+'), ' ').trim(),
           questionContent: scratchQuestionContent,
           answerStrip: ScratchpadAnswerStrip(
             statuses: [for (var i = 0; i < question.options.length; i++) _getOptionStatus(i)],
             eliminated: eliminatedSet,
             selectionEnabled: _isExamMode || !_isAnswered,
             onSelect: _onOptionTap,
             onToggleEliminate: _toggleEliminateOption,
             onPrevious: _currentIndex > 0 ? _previousQuestion : null,
             primaryAction: buttonAction,
             primaryIcon: buttonIcon,
             primaryLabel: buttonLabel,
             compact: layout == ScratchpadLayout.phone,
           ),
           answerRevealed: !_isExamMode && _isAnswered,
           explanationKey: _scratchExplanationKey,
           onClose: _closeScratchpad,
         ),
       );
     },
   ),
   ```
10. Başka hiçbir mantık değişmez (gezinme metotları, süre, kayıt, `_persistProgress`). Karalama verisi `ActiveAttempt`'e **eklenmez**.

### 4.11 Testler

**`test/parity_fixtures_test.dart`** — yeni grup `Eşleniklik: Karalama kâğıdı (scratchpad.json)`:
- `constants`: her sabit `ScratchpadSpec` ile eşit (`penWidths` → `penThin/Medium/Thick`, `eraserSizes` → `eraserSmall/Large`, `eligibleLessons` liste eşitliği).
- `layout`: `ScratchpadRules.resolveLayout(w, h).name == expected`.
- `panelSizes`: `fn` adına göre ilgili fonksiyon, sonuç `expected` (double karşılaştırma).
- `eligibility`, `visibility` (`ScratchpadIntent.values.byName`, `ScratchpadLayout.values.byName`), `eraserHit` (noktalar `Offset(x, y)`), `appendPoint`.
- `prefs`: `ScratchpadPrefs.parse(raw).toJson()` == `expected` (Map eşitliği).
- `documentSequences`: yeni `ScratchpadDocument('q')`; her `op`: `add` → `currentPage.addStroke(ScratchStroke(id, tool: pen, ink: ink, width: 3.5, points: [Offset.zero, Offset(10, 10)]))` · `addMany` → `prefix + 1..count` · `undo`/`undoMany`/`redo` · `clear` · `erase` → `removeStrokes(ids.toSet())` · `addPage` · `goToPage`. Sonra `expected` alanları.

**`test/scratchpad_workspace_test.dart`** — `test/tablet_responsive_layout_test.dart` içindeki `QuizScreen` pompalama kalıbını (`tester.view.physicalSize`, `devicePixelRatio = 1`, `addTearDown(tester.view.reset)`, `ProviderScope` + `MaterialApp`) kopyala. Örnek sorular: `mat_t1`, `mat_t2` (ders `Matematik & Geometri`), `tar_t1` (ders `Tarih`); sıra `[mat_t1, tar_t1, mat_t2]`, `mode: QuizMode.exam`.
1. `Tarih` sorusunda `ScratchpadKeys.entryButton` yok; matematikte var.
2. Karala'ya bas → `1194×834`'te `ScratchpadKeys.sideBySide`, `820×1180`'de `ScratchpadKeys.stacked`, `390×844`'te `ScratchpadKeys.phone` bulunur.
3. Kâğıt ortasından `tester.startGesture(…, kind: PointerDeviceKind.stylus)` → `moveBy(Offset(30, 0))` × 3 → `up` → `tester.widget<ScratchpadWorkspace>(find.byType(ScratchpadWorkspace)).controller.page.strokes.length == 1`; "Kalem algılandı" SnackBar'ı görünür.
4. Ardından `kind: PointerDeviceKind.touch` ile çiz → çizgi sayısı hâlâ 1 (yalnızca kalem).
5. `Geri al` ipuçlu düğmeye bas → 0; `Yinele` → 1.
6. Şeritteki `ScratchpadKeys.pill(1)`'e dokun → B seçili (`OptionStatus.selected`); birincil düğme (Sonraki) → `tar_t1`: `ScratchpadWorkspace` yok. Bir sonraki → `mat_t2`: workspace tekrar var ve `controller.page.strokes` boş. Önceki ×2 → `mat_t1`: çizgi sayısı 1.
7. Kapat (`Karalama kâğıdını kapat`) → workspace yok, normal gövde var; Karala'ya tekrar bas → çizgi hâlâ 1.
8. `phone` düzeninde `ScratchpadKeys.questionToggle` → katman açılır (soru metni görünür); karartmaya dokun → kapanır.

### 4.12 Doğrulama ve teslim
1. `dart format` (yeni/değişen tüm `.dart` dosyaları).
2. `flutter analyze` → **0 sorun**.
3. `node tools/affected_tests.mjs --run`, ardından `flutter test test/parity_fixtures_test.dart test/scratchpad_workspace_test.dart`; commit öncesi tam `flutter test` (uzunsa arka planda, çıktı dosyaya).
4. Mümkünse iPad simülatöründe (yatay + dikey) ve bir telefon simülatöründe Karala → çiz → geri al → soru değiştir akışını göz ile doğrula; ekran görüntüsü al.
5. `graphify update .`
6. `docs/task-board.md` → TASK-194 satırında yalnız `Mobil de Yapıldı` = ✅, `Durum` yeniden hesaplanır (Web ❌ ise 🟡 **Kısmi (Web bekliyor)**).

---

## 5. 🌐 Web Kapsamı (`kadro-web` — Next.js)

> **Önemli teknik kısıt:** Eşleniklik testleri Node'un yerleşik TypeScript **tip silme** (type stripping) özelliğiyle çalışır (`scripts/ts-extensionless-resolve.mjs`). `src/domain/` dosyalarında `enum`, `namespace` ve **parametre özelliği** (`constructor(readonly x: T)`) **KULLANMA**; tür birlikleri (`"a" | "b"`) ve açık alan ataması kullan. `@/` takma adı ve uzantısız göreli import'lar desteklenir.

### 5.1 Dosya haritası

| Dosya | Durum | İçerik |
|---|---|---|
| `src/domain/scratchpad.ts` | YENİ | Türler, `SCRATCHPAD_SPEC`, saf kurallar, tercih ayrıştırma |
| `src/domain/scratchpad-document.ts` | YENİ | `ScratchStroke`, `ScratchPage`, `ScratchpadDocument`, `ScratchpadSession` |
| `tests/parity/scratchpad.test.ts` | YENİ | Fixture testleri |
| `package.json` | DEĞİŞİR | `test:parity` betiğine `tests/parity/scratchpad.test.ts` eklenir |
| `src/app/globals.css` | DEĞİŞİR | `--scratch-*` değişkenleri (§3.5) |
| `src/components/ui/dropdown-menu.tsx`, `src/components/ui/popover.tsx` | YENİ (yoksa) | `radix-ui` sarmalayıcıları |
| `src/features/quiz/scratchpad/use-scratchpad-prefs.ts` | YENİ | `localStorage` tercih kancası + `useIsClient` + `useViewportScratchpadLayout` |
| `src/features/quiz/scratchpad/scratchpad-render.ts` | YENİ | `readScratchPalette`, `traceSmoothPath`, `drawStroke` |
| `src/features/quiz/scratchpad/scratchpad-canvas.tsx` | YENİ | Çizim yüzeyi |
| `src/features/quiz/scratchpad/scratchpad-toolbar.tsx` | YENİ | Araç çubuğu |
| `src/features/quiz/scratchpad/scratchpad-answer-strip.tsx` | YENİ | Cevap şeridi |
| `src/features/quiz/scratchpad/scratchpad-overlay.tsx` | YENİ | Tam ekran katman + 3 düzen |
| `src/features/quiz/quiz-studio-workspace.tsx` | DEĞİŞİR | Entegrasyon (§5.11) |

İkonlar `@phosphor-icons/react` (projede kullanılan kütüphane): `PencilSimpleLine`, `Highlighter`, `Eraser`, `ArrowUUpLeft`, `ArrowUUpRight`, `Files`, `DotsThreeVertical`, `X`, `Plus`, `Check`, `Trash`, `CaretLeft`, `CaretUp`, `CaretDown`. Seçili araçta `weight="fill"`.

### 5.2 `src/domain/scratchpad.ts`

```ts
export type ScratchpadLayout = "phone" | "stacked" | "sideBySide";
export type ScratchpadIntent = "none" | "opened" | "closed";
export type ScratchTool = "pen" | "highlighter" | "eraser";
export type ScratchInk = "ink" | "blue" | "red" | "green";
export type ScratchPenWidth = "thin" | "medium" | "thick";
export type ScratchEraserMode = "partial" | "stroke";
export type ScratchEraserSize = "small" | "large";
export type ScratchBackground = "grid" | "ruled" | "plain";
export interface ScratchPoint { x: number; y: number }

export const SCRATCHPAD_ELIGIBLE_LESSONS: readonly string[] = [
  "Matematik & Geometri", "Matematik", "Geometri", "Sayısal Yetenek", "Sayısal Mantık",
  "İstatistik", "Muhasebe", "İktisat", "Fizik", "Kimya",
];

export const SCRATCHPAD_SPEC = {
  phoneMaxWidth: 600,
  sideBySidePanelRatio: 0.36, sideBySidePanelMin: 300, sideBySidePanelMax: 440,
  stackedPanelRatio: 0.38, stackedPanelMin: 200, stackedPanelMax: 420,
  phoneOverlayRatio: 0.65,
  penWidths: { thin: 2, medium: 3.5, thick: 6 } as Record<ScratchPenWidth, number>,
  highlighterWidth: 18, highlighterOpacity: 0.35,
  eraserSizes: { small: 16, large: 40 } as Record<ScratchEraserSize, number>,
  strokeEraserRadius: 10,
  maxPagesPerQuestion: 5, maxUndoPerPage: 100,
  minPointDistance: 1,
  gridSpacing: 24, ruledSpacing: 32,
} as const;

const clamp = (v: number, min: number, max: number) => Math.min(max, Math.max(min, v));
const dist = (a: ScratchPoint, b: ScratchPoint) => Math.hypot(b.x - a.x, b.y - a.y);

export function resolveScratchpadLayout(width: number, height: number): ScratchpadLayout {
  if (width < SCRATCHPAD_SPEC.phoneMaxWidth) return "phone";
  if (width > height) return "sideBySide";
  return "stacked";
}
export function sideBySidePanelWidth(width: number): number {
  return clamp(Math.round(width * SCRATCHPAD_SPEC.sideBySidePanelRatio), SCRATCHPAD_SPEC.sideBySidePanelMin, SCRATCHPAD_SPEC.sideBySidePanelMax);
}
export function stackedPanelHeight(height: number): number {
  return clamp(Math.round(height * SCRATCHPAD_SPEC.stackedPanelRatio), SCRATCHPAD_SPEC.stackedPanelMin, SCRATCHPAD_SPEC.stackedPanelMax);
}
export function phoneOverlayMaxHeight(height: number): number {
  return Math.round(height * SCRATCHPAD_SPEC.phoneOverlayRatio);
}
export function isScratchpadEligible(input: { lesson: string; hasFigure: boolean }): boolean {
  return input.hasFigure || SCRATCHPAD_ELIGIBLE_LESSONS.includes(input.lesson.trim());
}
export function shouldShowScratchpad(input: {
  intent: ScratchpadIntent; autoOpen: boolean; eligible: boolean; layout: ScratchpadLayout;
}): boolean {
  if (!input.eligible) return false;
  if (input.intent === "opened") return true;
  if (input.intent === "closed") return false;
  return input.autoOpen && input.layout !== "phone";
}
export function shouldAppendPoint(last: ScratchPoint, next: ScratchPoint): boolean {
  return dist(last, next) >= SCRATCHPAD_SPEC.minPointDistance;
}
export function canAddScratchPage(input: { pageCount: number; lastPageEmpty: boolean }): boolean {
  return input.pageCount < SCRATCHPAD_SPEC.maxPagesPerQuestion && !input.lastPageEmpty;
}
export function distanceToSegment(p: ScratchPoint, a: ScratchPoint, b: ScratchPoint): number {
  const abx = b.x - a.x, aby = b.y - a.y;
  const len2 = abx * abx + aby * aby;
  if (len2 === 0) return dist(p, a);
  const t = clamp(((p.x - a.x) * abx + (p.y - a.y) * aby) / len2, 0, 1);
  return dist(p, { x: a.x + abx * t, y: a.y + aby * t });
}
export function strokeHitByEraser(input: {
  points: readonly ScratchPoint[]; strokeWidth: number; center: ScratchPoint; radius: number;
}): boolean {
  const { points, strokeWidth, center, radius } = input;
  if (points.length === 0) return false;
  const threshold = radius + strokeWidth / 2;
  if (points.length === 1) return dist(center, points[0]) <= threshold;
  for (let i = 0; i < points.length - 1; i++) {
    if (distanceToSegment(center, points[i], points[i + 1]) <= threshold) return true;
  }
  return false;
}
export function sweepSamples(from: ScratchPoint, to: ScratchPoint, radius: number): ScratchPoint[] {
  const steps = Math.max(1, Math.ceil(dist(from, to) / (radius / 2)));
  const out: ScratchPoint[] = [];
  for (let i = 1; i <= steps; i++) {
    const t = i / steps;
    out.push({ x: from.x + (to.x - from.x) * t, y: from.y + (to.y - from.y) * t });
  }
  return out;
}

// --- Tercihler (§3.4) ---
export interface ScratchpadPrefs {
  v: 1; penWidth: ScratchPenWidth; penInk: ScratchInk; eraserMode: ScratchEraserMode;
  eraserSize: ScratchEraserSize; background: ScratchBackground; stylusOnly: boolean;
  stylusPromptShown: boolean; autoOpen: boolean; introSeen: boolean;
}
export const SCRATCHPAD_PREFS_STORAGE_KEY = "kadro_web_scratchpad_prefs_v1";
export const DEFAULT_SCRATCHPAD_PREFS: ScratchpadPrefs = {
  v: 1, penWidth: "medium", penInk: "ink", eraserMode: "partial", eraserSize: "small",
  background: "grid", stylusOnly: false, stylusPromptShown: false, autoOpen: false, introSeen: false,
};
function pick<T extends string>(allowed: readonly T[], value: unknown, fallback: T): T {
  return typeof value === "string" && (allowed as readonly string[]).includes(value) ? (value as T) : fallback;
}
export function parseScratchpadPrefs(raw: string | null | undefined): ScratchpadPrefs {
  if (!raw || !raw.trim()) return { ...DEFAULT_SCRATCHPAD_PREFS };
  let obj: unknown;
  try { obj = JSON.parse(raw); } catch { return { ...DEFAULT_SCRATCHPAD_PREFS }; }
  if (!obj || typeof obj !== "object" || Array.isArray(obj)) return { ...DEFAULT_SCRATCHPAD_PREFS };
  const o = obj as Record<string, unknown>;
  if (o.v !== 1) return { ...DEFAULT_SCRATCHPAD_PREFS };
  const d = DEFAULT_SCRATCHPAD_PREFS;
  return {
    v: 1,
    penWidth: pick(["thin", "medium", "thick"], o.penWidth, d.penWidth),
    penInk: pick(["ink", "blue", "red", "green"], o.penInk, d.penInk),
    eraserMode: pick(["partial", "stroke"], o.eraserMode, d.eraserMode),
    eraserSize: pick(["small", "large"], o.eraserSize, d.eraserSize),
    background: pick(["grid", "ruled", "plain"], o.background, d.background),
    stylusOnly: o.stylusOnly === true,
    stylusPromptShown: o.stylusPromptShown === true,
    autoOpen: o.autoOpen === true,
    introSeen: o.introSeen === true,
  };
}
export function serializeScratchpadPrefs(prefs: ScratchpadPrefs): string {
  return JSON.stringify(prefs);
}
```

### 5.3 `src/domain/scratchpad-document.ts`

Mantık §3.3 ve mobil `ScratchPage` ile **satır satır aynı**:

```ts
import { SCRATCHPAD_SPEC, canAddScratchPage, type ScratchInk, type ScratchPoint, type ScratchTool } from "./scratchpad";

export interface ScratchBounds { minX: number; minY: number; maxX: number; maxY: number }
export interface ScratchStroke {
  id: string; tool: ScratchTool; ink: ScratchInk; width: number; points: ScratchPoint[];
  bounds?: ScratchBounds; // çizgi bitince strokeBounds() ile doldurulur
}

/** Kalınlığın yarısı kadar genişletilmiş sınır kutusu (önbellekli). */
export function strokeBounds(s: ScratchStroke): ScratchBounds {
  if (s.bounds) return s.bounds;
  if (s.points.length === 0) return (s.bounds = { minX: 0, minY: 0, maxX: 0, maxY: 0 });
  let minX = s.points[0].x, maxX = minX, minY = s.points[0].y, maxY = minY;
  for (const p of s.points) { minX = Math.min(minX, p.x); maxX = Math.max(maxX, p.x); minY = Math.min(minY, p.y); maxY = Math.max(maxY, p.y); }
  const h = s.width / 2;
  return (s.bounds = { minX: minX - h, minY: minY - h, maxX: maxX + h, maxY: maxY + h });
}

type ScratchAction =
  | { type: "add"; stroke: ScratchStroke }
  | { type: "remove"; removed: Array<{ index: number; stroke: ScratchStroke }> }
  | { type: "clear"; previous: ScratchStroke[] };

export class ScratchPage {
  strokes: ScratchStroke[] = [];
  revision = 0;
  private undoStack: ScratchAction[] = [];
  private redoStack: ScratchAction[] = [];

  get isEmpty(): boolean { return this.strokes.length === 0; }
  get canUndo(): boolean { return this.undoStack.length > 0; }
  get canRedo(): boolean { return this.redoStack.length > 0; }

  addStroke(stroke: ScratchStroke): void { this.strokes.push(stroke); this.push({ type: "add", stroke }); }

  removeStrokes(ids: ReadonlySet<string>): void {
    const removed: Array<{ index: number; stroke: ScratchStroke }> = [];
    this.strokes.forEach((stroke, index) => { if (ids.has(stroke.id)) removed.push({ index, stroke }); });
    if (removed.length === 0) return;
    this.strokes = this.strokes.filter((s) => !ids.has(s.id));
    this.push({ type: "remove", removed });
  }

  clear(): void {
    if (this.strokes.length === 0) return;
    const previous = this.strokes.slice();
    this.strokes = [];
    this.push({ type: "clear", previous });
  }

  undo(): void {
    const action = this.undoStack.pop();
    if (!action) return;
    if (action.type === "add") this.strokes = this.strokes.filter((s) => s !== action.stroke);
    else if (action.type === "remove") for (const { index, stroke } of action.removed) this.strokes.splice(index, 0, stroke);
    else this.strokes = action.previous.slice();
    this.redoStack.push(action);
    this.revision++;
  }

  redo(): void {
    const action = this.redoStack.pop();
    if (!action) return;
    if (action.type === "add") this.strokes.push(action.stroke);
    else if (action.type === "remove") { const ids = new Set(action.removed.map((r) => r.stroke.id)); this.strokes = this.strokes.filter((s) => !ids.has(s.id)); }
    else this.strokes = [];
    this.undoStack.push(action);
    this.revision++;
  }

  private push(action: ScratchAction): void {
    this.undoStack.push(action);
    if (this.undoStack.length > SCRATCHPAD_SPEC.maxUndoPerPage) this.undoStack.shift();
    this.redoStack = [];
    this.revision++;
  }
}

export class ScratchpadDocument {
  readonly questionId: string;
  readonly pages: ScratchPage[] = [new ScratchPage()];
  currentPageIndex = 0;
  private strokeSeq = 0;

  constructor(questionId: string) { this.questionId = questionId; }

  get currentPage(): ScratchPage { return this.pages[this.currentPageIndex]; }
  get canAddPage(): boolean {
    return canAddScratchPage({ pageCount: this.pages.length, lastPageEmpty: this.pages[this.pages.length - 1].isEmpty });
  }
  nextStrokeId(): string { this.strokeSeq += 1; return `s${this.strokeSeq}`; }
  addPage(): boolean {
    if (!this.canAddPage) return false;
    this.pages.push(new ScratchPage());
    this.currentPageIndex = this.pages.length - 1;
    return true;
  }
  goToPage(index: number): void {
    if (index < 0 || index >= this.pages.length) return;
    this.currentPageIndex = index;
  }
}

/** Test oturumu boyunca soru kimliğine göre belgeler (yalnız bellekte). */
export class ScratchpadSession {
  private readonly documents = new Map<string, ScratchpadDocument>();
  documentFor(questionId: string): ScratchpadDocument {
    let doc = this.documents.get(questionId);
    if (!doc) { doc = new ScratchpadDocument(questionId); this.documents.set(questionId, doc); }
    return doc;
  }
}
```

### 5.4 Eşleniklik testi
- `tests/parity/scratchpad.test.ts`: `tests/parity/parity.test.ts` başındaki fixture yolu çözümlemesini (`KADRO_PARITY_FIXTURES` desteği dahil) aynen kopyala, `scratchpad.json`'ı oku ve mobil §4.11'deki bölümlerin aynısını test et (`constants` ↔ `SCRATCHPAD_SPEC` + `SCRATCHPAD_ELIGIBLE_LESSONS`, `layout`, `panelSizes`, `eligibility`, `visibility`, `eraserHit` (`[x,y]` → `{x,y}`), `appendPoint`, `prefs` (`assert.deepEqual(parseScratchpadPrefs(raw), expected)`), `documentSequences`).
- `package.json` `test:parity` betiğinin sonuna ` tests/parity/scratchpad.test.ts` ekle.

### 5.5 `globals.css`
`:root` bloğunun sonuna ve `.dark` bloğunun sonuna §3.5 tablosundaki değerlerle:

```css
/* :root */
--scratch-paper: #ffffff;
--scratch-grid: rgba(212, 221, 240, 0.6);
--scratch-ink: #141928;
--scratch-blue: #2140d4;
--scratch-red: #dc2626;
--scratch-green: #0e9f6e;
--scratch-highlighter: #e28400;

/* .dark */
--scratch-paper: #151b2e;
--scratch-grid: rgba(43, 53, 84, 0.6);
--scratch-ink: #f1f5fe;
--scratch-blue: #6c8cff;
--scratch-red: #f87171;
--scratch-green: #34d399;
--scratch-highlighter: #fbbf24;
```

### 5.6 UI ilkelleri
`src/components/ui/` altında `dropdown-menu.tsx` ve `popover.tsx` yoksa, `select.tsx` ile **aynı kalıpta** (`"use client"`, `import { DropdownMenu as DropdownMenuPrimitive } from "radix-ui"` / `import { Popover as PopoverPrimitive } from "radix-ui"`, `data-slot` öznitelikleri, `cn` ile Tailwind sınıfları) oluştur. Dışa aktarılacaklar: `DropdownMenu, DropdownMenuTrigger, DropdownMenuContent, DropdownMenuItem, DropdownMenuCheckboxItem, DropdownMenuRadioGroup, DropdownMenuRadioItem, DropdownMenuSeparator` ve `Popover, PopoverTrigger, PopoverContent`. İçerik: `z-50 rounded-xl border border-border bg-popover p-1 text-popover-foreground shadow-md`. Yeni npm paketi **eklenmez**.

### 5.7 `use-scratchpad-prefs.ts`

```ts
"use client";
// 1) useIsClient(): React.useSyncExternalStore(() => () => {}, () => true, () => false)
//    → hidrasyon güvenli "istemcide miyim" bayrağı (effect içinde setState yok).
// 2) useScratchpadPrefs(): [prefs, updatePrefs]
//    - useState lazy başlatıcı: typeof window !== "undefined" ise
//      parseScratchpadPrefs(localStorage.getItem(SCRATCHPAD_PREFS_STORAGE_KEY)) (try/catch), değilse DEFAULT.
//      (quiz-studio-workspace.tsx'teki fontSize lazy başlatıcısıyla aynı kalıp.)
//    - updatePrefs(next): setPrefs(next) + localStorage.setItem(KEY, serializeScratchpadPrefs(next)) (try/catch).
// 3) useViewportScratchpadLayout(): ScratchpadLayout
//    - useSyncExternalStore(subscribe = window "resize" dinleyicisi,
//      getSnapshot = () => resolveScratchpadLayout(window.innerWidth, window.innerHeight - 48),
//      getServerSnapshot = () => "phone"). Otomatik açılma kararında kullanılır.
```

### 5.8 `scratchpad-render.ts`

```ts
import { SCRATCHPAD_SPEC, type ScratchInk, type ScratchPoint } from "@/domain/scratchpad";
import type { ScratchStroke } from "@/domain/scratchpad-document";

export type ScratchPalette = Record<ScratchInk, string> & { highlighter: string };

export function readScratchPalette(el: Element): ScratchPalette {
  const cs = getComputedStyle(el);
  const v = (name: string) => cs.getPropertyValue(name).trim();
  return { ink: v("--scratch-ink"), blue: v("--scratch-blue"), red: v("--scratch-red"), green: v("--scratch-green"), highlighter: v("--scratch-highlighter") };
}

/** §3.6 orta nokta Bézier yumuşatması — mobildeki buildSmoothPath ile aynı. */
export function traceSmoothPath(ctx: CanvasRenderingContext2D, pts: readonly ScratchPoint[]): void {
  ctx.beginPath();
  ctx.moveTo(pts[0].x, pts[0].y);
  if (pts.length === 2) { ctx.lineTo(pts[1].x, pts[1].y); return; }
  for (let i = 1; i < pts.length - 1; i++) {
    ctx.quadraticCurveTo(pts[i].x, pts[i].y, (pts[i].x + pts[i + 1].x) / 2, (pts[i].y + pts[i + 1].y) / 2);
  }
  const last = pts[pts.length - 1];
  ctx.lineTo(last.x, last.y);
}

export function drawStroke(ctx: CanvasRenderingContext2D, s: ScratchStroke, palette: ScratchPalette): void {
  if (s.points.length === 0) return;
  ctx.save();
  ctx.lineCap = "round";
  ctx.lineJoin = "round";
  ctx.lineWidth = s.width;
  let color = palette[s.ink];
  if (s.tool === "eraser") ctx.globalCompositeOperation = "destination-out";
  else if (s.tool === "highlighter") { ctx.globalAlpha = SCRATCHPAD_SPEC.highlighterOpacity; color = palette.highlighter; }
  ctx.strokeStyle = color;
  ctx.fillStyle = color;
  if (s.points.length === 1) {
    const p = s.points[0];
    ctx.beginPath();
    ctx.arc(p.x, p.y, s.width / 2, 0, Math.PI * 2);
    ctx.fill();
  } else {
    traceSmoothPath(ctx, s.points);
    ctx.stroke();
  }
  ctx.restore();
}
```

### 5.9 `scratchpad-canvas.tsx`

**Yapı:** `div` (kapsayıcı, `relative h-full w-full overflow-hidden`, arka plan = kâğıt) içinde iki üst üste `canvas`: **mürekkep** (kaydedilmiş çizgiler) ve **canlı** (çizilmekte olan kalem/fosforlu). İşaretçi olayları canlı canvas'ta. Kâğıt deseni CSS ile:

```ts
const paperStyle: Record<ScratchBackground, React.CSSProperties> = {
  grid:  { backgroundColor: "var(--scratch-paper)", backgroundImage: "linear-gradient(to right, var(--scratch-grid) 1px, transparent 1px), linear-gradient(to bottom, var(--scratch-grid) 1px, transparent 1px)", backgroundSize: "24px 24px" },
  ruled: { backgroundColor: "var(--scratch-paper)", backgroundImage: "linear-gradient(to bottom, var(--scratch-grid) 1px, transparent 1px)", backgroundSize: "100% 32px" },
  plain: { backgroundColor: "var(--scratch-paper)" },
};
```

**Props:**
```ts
export interface ScratchpadCanvasProps {
  doc: ScratchpadDocument;            // ("document" adını KULLANMA: global document ile çakışır)
  tool: ScratchTool;
  prefs: ScratchpadPrefs;
  historyVersion: number;             // geri al/yinele/temizle/sayfa değişince artar → tam yeniden çizim
  onHistoryChange: () => void;        // çizgi eklendi/silindi → üst bileşen sayacı artırır
  onStylusDetected: () => void;       // her kalem dokunuşunda çağrılır; ilk-kez mantığı üstte
}
```

**Kurallar:**
- React state'i **yalnızca** props'tan gelir; kalem hareketi `useRef` ile tutulur, `requestAnimationFrame` ile çizilir. En güncel props `propsRef.current = props` ile tutulur (bayat closure olmasın).
- Ref'ler: `containerRef`, `inkRef`, `liveRef`, `sizeRef {w, h, dpr}`, `paletteRef`, `stateRef { pointerId: number | null, rect: DOMRect | null, stroke: ScratchStroke | null, strokeErasing: boolean, lastEraser: ScratchPoint | null, pendingErase: Set<string>, needsInkRedraw: boolean, erasedUpTo: number, raf: number | null }`.
- **Boyut:** `ResizeObserver(containerRef)` → `dpr = Math.min(window.devicePixelRatio || 1, 2)`; her iki canvas için `width = Math.round(w * dpr)`, `height = Math.round(h * dpr)`, `style.width/height = w/h px`; `ctx.setTransform(dpr, 0, 0, dpr, 0, 0)`; ardından `redrawInk()`. (Tuval ölçeklenmez; koordinatlar CSS px.)
- **`redrawInk()`:** mürekkep ctx'i temizle; `doc.currentPage.strokes` sırayla `drawStroke`, `pendingErase` içindekiler atlanır.
- **Yeniden çizim tetikleyicileri:** `useEffect([doc, doc.currentPageIndex, historyVersion, resolvedTheme])` → `paletteRef.current = readScratchPalette(containerRef.current)` + `redrawInk()`. `resolvedTheme` → `useTheme()` (`next-themes`).
- **pointerdown:** zaten aktif işaretçi varsa çık · `pointerType === "mouse" && button !== 0` ise çık · `pointerType === "pen"` ise `onStylusDetected()` · `pointerType === "touch" && prefs.stylusOnly` ise çık · `e.preventDefault()`, `setPointerCapture(e.pointerId)`, `rect = getBoundingClientRect()` · nokta `{x: clientX − rect.left, y: clientY − rect.top}` · `penEraser = pointerType === "pen" && (e.buttons & 32) !== 0` · etkin araç `penEraser ? "eraser" : tool` · etkin araç silgi ve `eraserMode === "stroke"` ise `strokeErasing = true`, `lastEraser = p`, `eraseAt(p)`; değilse `stroke = { id: doc.nextStrokeId(), tool, ink: prefs.penInk, width, points: [p] }` (`width`: kalem `penWidths[prefs.penWidth]`, fosforlu `highlighterWidth`, silgi `eraserSizes[prefs.eraserSize]`), `erasedUpTo = 0` · `scheduleFrame()`.
- **pointermove:** işaretçi eşleşmiyorsa çık. `const evs = e.nativeEvent.getCoalescedEvents?.() ?? []`; boşsa `[e.nativeEvent]`. Her olay için nokta hesapla: `strokeErasing` ise `sweepSamples(lastEraser, p, strokeEraserRadius)` her örnek için `eraseAt`, `lastEraser = p`; değilse `shouldAppendPoint(son, p)` ise `points.push(p)`. Sonra `scheduleFrame()`.
- **`eraseAt(c)`:** geçerli sayfadaki her çizgi için (`tool === "eraser"` veya zaten bekleyen ise atla) `strokeBounds` kutusu `strokeEraserRadius` kadar genişletilip `c`'yi içermiyorsa atla; `strokeHitByEraser(...)` ise `pendingErase.add(id)`, `needsInkRedraw = true`.
- **Kare (rAF):** `needsInkRedraw` ise `redrawInk()`. Canlı canvas'ı temizle. `stroke` varsa: kalem/fosforlu → `drawStroke(liveCtx, stroke)` (tüm yol her karede); silgi → mürekkep ctx'ine `points[max(0, erasedUpTo − 1) .. son]` alt dizisini `drawStroke` ile (aynı genişlik, `destination-out`) uygula ve `erasedUpTo = points.length`.
- **pointerup / pointercancel / lostpointercapture** (`finish(cancelled)`): işaretçi eşleşmiyorsa çık; `pointerId = null`; rAF iptal; canlı canvas temizle.
  - `strokeErasing` ise: iptal değilse ve `pendingErase` boş değilse `doc.currentPage.removeStrokes(new Set(pendingErase))`; `pendingErase.clear()`; `redrawInk()`; `onHistoryChange()`.
  - Değilse: `stroke` yoksa çık. İptalse `stroke = null` + `redrawInk()` (kısmi silginin canlı izini geri alır). Değilse `doc.currentPage.addStroke(stroke)`; kalem/fosforlu ise `drawStroke(inkCtx, stroke)`, silgi ise `redrawInk()`; `onHistoryChange()`.
- **Soru değişince** (`doc` değişti): aktif çizim varsa iptal et (state sıfırla, canlı temizle).
- Canlı canvas sınıfları: `absolute inset-0 touch-none select-none [-webkit-touch-callout:none]`; `aria-label="Karalama alanı"`, `role="img"`, `data-testid="scratch-canvas"`. Kapsayıcıya `overscroll-behavior: none`.

### 5.10 Araç çubuğu, cevap şeridi, katman

**`ScratchpadToolbar`** props: `{ tool, onToolChange, prefs, onPrefsChange, page: ScratchPage, doc, onUndo, onRedo, onClear, onAddPage, onGoToPage, onClose, compact }`. Kendi genişliğini `ResizeObserver` ile ölçer, §2.7 eşiklerini uygular. Tablo §4.8 ile **aynı** sıra, ikon, ipucu ve davranış; Flutter `MenuAnchor` yerine `DropdownMenu` (sayfa, ⋯) ve `Popover` (sıkışık moddaki kalem/silgi seçenekleri). Satır içi kalem seçenekleri: 4 renk düğmesi (`size-6 rounded-full`, dolgu `var(--scratch-<ink>)`, seçiliyse `ring-2 ring-foreground ring-offset-2 ring-offset-card`) + 3 kalınlık düğmesi (`size-7`, içte `size-1 / size-[7px] / size-3` `bg-foreground` daire). Silgi: iki küçük segment grubu (`Kısmi | Tüm çizgi`, `Küçük | Büyük`). Kök: `data-testid="scratch-toolbar"`, yükseklik `h-12` (telefon) / `h-[52px]`, `border-b border-border bg-muted/40 px-2`, düğmeler `Button variant="ghost" size="icon-sm"` (40 px), seçili araç `bg-primary/10 text-primary`. Kalınlık/renk seçimi aracı `"pen"`, silgi seçenekleri `"eraser"` yapar. `Sayfayı temizle` sonrası `toast("Sayfa temizlendi", { action: { label: "Geri Al", onClick: onUndo } })` (`sonner`).

**`ScratchpadAnswerStrip`** props: `{ statuses: Array<"normal" | "selected" | "correct" | "wrong">, eliminated: readonly number[], selectionEnabled, onSelect(i), onToggleEliminate(i), onPrevious?: () => void, primary: { label: string; shortLabel: string; onClick: () => void; kind: "confirm" | "next" | "finish" }, compact }`.
- Kök `data-testid="scratch-answer-strip"`, `h-14` (telefon) / `h-16`, `border-t border-border bg-card px-2 sm:px-3 flex items-center gap-2`.
- Önceki: `Button variant="outline" size="icon-sm"` + `CaretLeft`, `title="Önceki Soru"`, `disabled={!onPrevious}`.
- Haplar: `div.mx-auto flex w-full max-w-[320px] gap-1` içinde `button` (`data-testid="scratch-pill-{i}"`, `flex-1 h-10 sm:h-11 rounded-xl font-heading font-bold`). Renkler mevcut şık durumlarıyla aynı: normal `border border-border bg-muted/40 text-muted-foreground` · selected `bg-foreground text-background` · correct `bg-emerald text-white` · wrong `bg-destructive text-white` · elenmiş `line-through opacity-45`. `aria-pressed`, `aria-label="{harf} şıkkı"`.
- Tıklama `onSelect(i)` (selectionEnabled değilse yok). **Uzun basma:** `pointerdown`'da 500 ms zamanlayıcı → `onToggleEliminate(i)` + "uzun basıldı" bayrağı; `pointerup/pointerleave/pointercancel` ya da 10 px'ten fazla hareket zamanlayıcıyı iptal eder; bayrak varsa sonraki `click` yok sayılır. `onContextMenu` → `preventDefault()` + `onToggleEliminate(i)`.
- Birincil: `Button size="sm"`; `kind` ikonları `CheckCircle` (confirm, `bg-emerald text-white hover:bg-emerald/90` — mevcut Onayla düğmesiyle aynı), `ArrowRight` (next), `Trophy` (finish); metin `compact ? shortLabel : label`.

**`ScratchpadOverlay`** props:
```ts
{
  doc: ScratchpadDocument; questionNumber: number; totalQuestions: number; lessonLabel: string;
  timerLabel: string; timerDanger: boolean;
  tool: ScratchTool; onToolChange: (t: ScratchTool) => void;
  prefs: ScratchpadPrefs; onPrefsChange: (p: ScratchpadPrefs) => void;
  historyVersion: number; onHistoryChange: () => void;
  renderQuestionPanel: () => React.ReactNode;              // "scratch" varyantlı soru kartı + çözüm
  renderAnswerStrip: (compact: boolean) => React.ReactNode;
  previewText: string;                                       // düz metin önizleme
  questionId: string; answerRevealed: boolean;
  onStylusDetected: () => void; onClose: () => void;
}
```
- `createPortal(..., document.body)`; kök `div role="dialog" aria-modal="true" aria-label="Karalama kâğıdı" className="fixed inset-0 z-40 flex flex-col bg-background"`.
- Açıkken `document.documentElement.style.overflow = "hidden"` (kapanınca eski değer geri yüklenir).
- Başlık (`h-12 shrink-0 border-b border-border px-3 flex items-center justify-between gap-2`): solda `Soru {n} / {N}` (`font-mono text-xs font-semibold tabular-nums`) + `Badge variant="secondary"` ders adı; sağda süre hapı — stüdyo başlığındaki saat hapıyla **aynı sınıflar** (`timerDanger` ise `border-destructive/50 text-destructive`).
- Gövde `div ref={bodyRef} className="relative min-h-0 flex-1"`; `ResizeObserver` ile ölçülür → `layout = resolveScratchpadLayout(w, h)`; ölçülene kadar boş render.
- `expanded` durumu: başlangıç `layout !== "phone"`; `questionId` değişince (önceki değeri `useRef` ile karşılaştır, ilk render'da tetikleme) `true`; `answerRevealed` false→true olunca `true` + bir sonraki karede `document.getElementById("scratch-explanation")?.scrollIntoView({ behavior: "smooth", block: "nearest" })`; `sideBySide`'da her zaman açık kabul edilir.
- Düzenler §4.9 tablosuyla **birebir aynı ağaç**, Tailwind ile: `sideBySide` → `flex h-full` + sol panel `style={{ width: sideBySidePanelWidth(w) }} overflow-y-auto border-r border-border bg-card p-4` + sağ `flex min-w-0 flex-1 flex-col` (araç çubuğu, `relative min-h-0 flex-1` içinde tuval, şerit). `stacked` → `flex h-full flex-col`; açıkken panel `style={{ height: stackedPanelHeight(h) }}`. `phone` → başlık şeridi + `relative min-h-0 flex-1` (araç çubuğu + tuval; açıkken `absolute inset-0 bg-black/30` karartma ve `absolute inset-x-0 top-0 overflow-y-auto bg-card shadow-lg p-4` panel, `style={{ maxHeight: phoneOverlayMaxHeight(h) }}`) + şerit. Düzen kökleri `data-testid="scratch-layout-{layout}"`.
- Soru başlığı (`stacked`/`phone`): §4.9 `_ScratchQuestionHeader` ile aynı; önizleme `line-clamp-2`, düğme `data-testid="scratch-question-toggle"`, `title`/`aria-label` `Soruyu göster` / `Soruyu gizle`.

### 5.11 `quiz-studio-workspace.tsx` entegrasyonu (kesin değişiklikler)

1. **Durum** (diğer `useState`'lerin yanına):
   ```ts
   const scratchSessionRef = React.useRef<ScratchpadSession | null>(null);
   if (!scratchSessionRef.current) scratchSessionRef.current = new ScratchpadSession();
   const [scratchIntent, setScratchIntent] = React.useState<ScratchpadIntent>("none");
   const [scratchTool, setScratchTool] = React.useState<ScratchTool>("pen");
   const [scratchHistory, bumpScratchHistory] = React.useReducer((n: number) => n + 1, 0);
   const [scratchPrefs, setScratchPrefs] = useScratchpadPrefs();
   const isClient = useIsClient();
   const viewportScratchLayout = useViewportScratchpadLayout();
   ```
2. **Türetilmiş değerler** (`showExplanation` tanımının altına):
   ```ts
   const scratchEligible = !isReviewMode && !isFinished &&
     isScratchpadEligible({ lesson: activeQuestion.lesson, hasFigure: Boolean(activeQuestion.figureSvg) });
   const scratchVisible = isClient && shouldShowScratchpad({
     intent: scratchIntent, autoOpen: scratchPrefs.autoOpen, eligible: scratchEligible, layout: viewportScratchLayout,
   });
   const scratchDoc = scratchSessionRef.current.documentFor(activeQuestion.id);
   ```
3. **Eylemler:**
   ```ts
   const openScratchpad = () => {
     setScratchIntent("opened");
     if (!scratchPrefs.introSeen) setScratchPrefs({ ...scratchPrefs, introSeen: true });
   };
   const closeScratchpad = () => setScratchIntent("closed");
   const scratchUndo = () => { scratchDoc.currentPage.undo(); bumpScratchHistory(); };
   const scratchRedo = () => { scratchDoc.currentPage.redo(); bumpScratchHistory(); };
   const handleStylusDetected = () => {
     if (scratchPrefs.stylusPromptShown) return;
     setScratchPrefs({ ...scratchPrefs, stylusOnly: true, stylusPromptShown: true });
     toast("Kalem algılandı: parmak ve avuç dokunuşları artık çizmez. ⋯ menüsünden değiştirebilirsin.");
   };
   ```
4. **`toggleEliminate` imzası:** `(optIndex: number, e?: { preventDefault: () => void }) => void` olarak değiştir (`e?.preventDefault()`); mevcut çağrıları `toggleEliminate(optIdx, e)` olarak güncelle.
5. **`goNextOrFinish`:** `#quiz-next-question-btn` düğmesinin mevcut `onClick` gövdesini aynen `const goNextOrFinish = () => { … }` fonksiyonuna taşı ve düğmede `onClick={goNextOrFinish}` kullan.
6. **Soru kartı:** aktif soru kartı JSX'ini (`id="quiz-active-question-card"` olan `div`) `const renderQuestionCard = (variant: "page" | "scratch") => (…)` fonksiyonuna al:
   - `page`: bugünkü hâliyle aynı + başlıkta işaretle düğmesinden **önce** Karala düğmesi (aşağıda).
   - `scratch`: `id` verilmez; dış sınıf `rounded-2xl border border-border bg-card p-3`; "Alt Navigasyon Barı" bloğu (`mt-6 flex … border-t`) **render edilmez**; Karala düğmesi yok.
   - Karala düğmesi (`page` ve `scratchEligible` iken): `Button variant="outline" size="sm" className="relative h-7 gap-1.5 px-2 text-xs" onClick={openScratchpad} title="Karalama kâğıdı (K)" aria-label="Karalama kâğıdını aç" data-testid="scratch-entry-button"` → `<PencilSimpleLine className="size-3.5" aria-hidden="true" />` + `<span className="hidden sm:inline">Karala</span>` + `{isClient && !scratchPrefs.introSeen && <span className="absolute -right-0.5 -top-0.5 size-2 rounded-full bg-[var(--scratch-highlighter)]" aria-hidden="true" />}`.
7. **Çözüm bloğu:** aside'daki `showExplanation && (...)` JSX'ini `const renderExplanation = (id: string) => (…)` fonksiyonuna al (`id` parametresi kök `div`'e verilir). Aside: `renderExplanation("quiz-explanation-card")`. Kâğıt paneli: `renderExplanation("scratch-explanation")`.
8. **Şerit verisi:**
   ```ts
   const scratchStatuses = activeQuestion.options.map((_, i) => {
     const isSel = answers[currentIndex] === i;
     if (showExplanation) return i === activeQuestion.correctIndex ? "correct" : isSel ? "wrong" : "normal";
     return isSel ? "selected" : "normal";
   });
   const scratchPrimary =
     activeStudyMode === "learning" && !isLocked && answers[currentIndex] !== undefined
       ? { label: "Cevabı Onayla", shortLabel: "Onayla", onClick: confirmCurrentAnswer, kind: "confirm" as const }
       : currentIndex === questions.length - 1
         ? { label: "Testi Tamamla", shortLabel: "Bitir", onClick: goNextOrFinish, kind: "finish" as const }
         : { label: "Sonraki", shortLabel: "Sonraki", onClick: goNextOrFinish, kind: "next" as const };
   ```
   (Seçili şıkkı okuyan ifadeyi dosyadaki mevcut `selectedIdx` hesaplamasıyla aynı yap; yukarıdaki `answers[currentIndex]` onun karşılığıdır.)
9. **Render:** bileşenin döndürdüğü kök `div`'in sonuna:
   ```tsx
   {scratchVisible && (
     <ScratchpadOverlay
       doc={scratchDoc}
       questionNumber={currentIndex + 1}
       totalQuestions={questions.length}
       lessonLabel={activeQuestion.lesson}
       timerLabel={formatClock(remainingClock)}
       timerDanger={hasCountdown && remainingClock <= 300}
       tool={scratchTool}
       onToolChange={setScratchTool}
       prefs={scratchPrefs}
       onPrefsChange={setScratchPrefs}
       historyVersion={scratchHistory}
       onHistoryChange={bumpScratchHistory}
       renderQuestionPanel={() => (<>{renderQuestionCard("scratch")}{showExplanation && <div className="mt-3">{renderExplanation("scratch-explanation")}</div>}</>)}
       renderAnswerStrip={(compact) => (
         <ScratchpadAnswerStrip
           statuses={scratchStatuses}
           eliminated={eliminated[currentIndex] ?? []}
           selectionEnabled={!isLocked}
           onSelect={selectOption}
           onToggleEliminate={(i) => toggleEliminate(i)}
           onPrevious={currentIndex > 0 ? () => setCurrentIndex((i) => Math.max(0, i - 1)) : undefined}
           primary={scratchPrimary}
           compact={compact}
         />
       )}
       previewText={mathToPlainText(cleanQuestionText(activeQuestion.text)).replace(/\s+/g, " ").trim()}
       questionId={activeQuestion.id}
       answerRevealed={showExplanation}
       onStylusDetected={handleStylusDetected}
       onClose={closeScratchpad}
     />
   )}
   ```
   (`renderExplanation` kendi içinde `showExplanation` kontrolü yapıyorsa dıştaki koşulu kaldır; çift kontrol olmasın.)
10. **Klavye** — mevcut `onKeyDown` içinde, `INPUT/TEXTAREA/SELECT/contentEditable` kontrolünden hemen **sonra**, diğer tüm dallardan **önce**:
    ```ts
    const mod = e.metaKey || e.ctrlKey;
    const key = e.key.toLowerCase();
    if (scratchVisible) {
      if (mod && key === "z") { e.preventDefault(); if (e.shiftKey) scratchRedo(); else scratchUndo(); return; }
      if (mod && key === "y") { e.preventDefault(); scratchRedo(); return; }
      if (e.key === "Escape") { e.preventDefault(); closeScratchpad(); return; }
      if (!mod && !e.altKey) {
        if (key === "p") { e.preventDefault(); setScratchTool("pen"); return; }
        if (key === "h") { e.preventDefault(); setScratchTool("highlighter"); return; }
        if (key === "s") { e.preventDefault(); setScratchTool("eraser"); return; }
      }
    }
    if (scratchEligible && !mod && !e.altKey && key === "k") {
      e.preventDefault();
      if (scratchVisible) closeScratchpad(); else openScratchpad();
      return;
    }
    ```
    Efektin bağımlılık dizisine kullanılan yeni değerleri ekle (`scratchVisible`, `scratchEligible`, `scratchDoc`, `scratchPrefs`). Mevcut `F` dalına da `!mod` koşulu ekle (⌘F tarayıcı aramasını ele geçirmesin).
11. Klavye ipucu metni (`1–5 Şık · Enter Onayla · ← → Gez · F İşaretle`) uygun sorularda sonuna ` · K Karala` eklenir.
12. Başka hiçbir mantık değişmez; karalama verisi `active-attempt-sync` / Supabase'e **gönderilmez**.

### 5.12 Doğrulama ve teslim
1. `npm run lint` → 0 hata. `npx tsc --noEmit` → 0 hata.
2. `npm run test:parity` → yeşil (yeni `scratchpad.test.ts` dahil).
3. `npm run dev` ile tarayıcıda `/coz` üzerinden bir Matematik testi aç; **1440×900**, **820×1180** ve **390×844** boyutlarında: Karala → `scratch-layout-*` doğru → fareyle sürükleyerek çiz → ⌘/Ctrl+Z → sayfa ekle → Sonraki/Önceki ile soru değiştir (çizim soruya bağlı kalır) → koyu temaya geç (çizim renkleri dönüşür) → Esc. Ekran görüntüsü al.
4. `../kadro/docs/task-board.md` → TASK-194 satırında yalnız `Web de Yapıldı` = ✅; `Durum` yeniden hesaplanır.

---

## 6. ✅ Kabul Kriterleri

- [ ] Matematik sorusunda "Karala" görünür; Tarih/Türkçe sorusunda görünmez (şekilli soru hariç).
- [ ] Yatay tablet/masaüstünde soru solda dar panelde, kâğıt sağda; dikey tablette soru üstte daraltılabilir; telefonda soru şeridi kâğıdın üstüne açılır.
- [ ] Kalem (3 kalınlık × 4 renk), fosforlu, kısmi ve tüm çizgi silgisi, geri al/yinele, sayfayı temizle (+Geri Al), 5 sayfa çalışır.
- [ ] Apple Pencil / S-Pen ile ilk çizimde "yalnızca kalem" açılır; avuç izi bırakmaz; kalemin silgi ucu siler.
- [ ] Cevap şeridinden şık seçilir, uzun basınca elenir; Onayla/Sonraki/Bitir mevcut akışla aynı çalışır.
- [ ] Soru değiştirip geri dönünce çizim yerinde; kâğıt kapatılıp açılınca çizim yerinde; test bitince yok olur.
- [ ] Karışık denemede uygun olmayan soruda kâğıt gizlenir, matematik sorusunda geri gelir.
- [ ] Koyu/açık tema geçişinde kâğıt ve mürekkep renkleri doğru dönüşür.
- [ ] Çizim akıcı (kalem hareketinde widget/React yeniden kurulumu yok); sınav sayacı kâğıdı yeniden boyamaz.
- [ ] Android geri / iOS kenardan kaydırma / Web Esc önce kâğıdı kapatır.
- [ ] `docs/parity_fixtures/scratchpad.json` iki depodaki eşleniklik testlerinde yeşil.
- [ ] Supabase'e, `user_active_attempts`'e veya `web_sync_prompt.md`'ye hiçbir şey eklenmedi.

## 7. Bilinen Platform Farkları (kasıtlı)

| Konu | Mobil | Web | Neden |
|---|---|---|---|
| `K` kısayolu | Yok | Var | Mobil test ekranında genel klavye kısayolu altyapısı yok |
| Kâğıdın yeri | Scaffold gövdesi (AppBar ve sayaç görünür) | Tam ekran katman + kendi 48 px başlığı (sayaç görünür) | Web uygulama kabuğu (kenar çubuğu, yapışkan başlık) çizim alanını daraltır |
| Birincil düğme etiketi | `Cevabı Onayla / Sonraki Soru / Testi Bitir ve Sonucu Gör` | `Cevabı Onayla / Sonraki / Testi Tamamla` | Her platform kendi mevcut alt düğme metnini korur |
| Eleme jesti | Uzun basma | Uzun basma + sağ tık | Mevcut şık eleme davranışlarıyla aynı |

## 8. v2 Fikirleri (bu görevde YAPILMAZ)
- Basınca duyarlı kalınlık (`perfect_freehand` Dart + `perfect-freehand` npm — aynı algoritma, paket onayı gerekir).
- Karalamayı yanlış defterinde / test incelemesinde gösterme (Supabase Storage'a sıkıştırılmış JSON).
- Apple Pencil çift dokunma ile silgi, iki parmak dokunuşu ile geri al.
- Kement ile seçip taşıma, cetvel/düz çizgi aracı, yakınlaştırma.
- PRO'ya özel ek kâğıt temaları.
