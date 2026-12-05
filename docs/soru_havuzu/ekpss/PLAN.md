# E-KPSS Soru Havuzu Planı (TASK-141)

> **Durum:** Plan onaylandı (2026-12-05). Parti 1–5 üretildi: §3'teki 360 sorunun tamamı (40 standart + 320 sade). Yüklemeyi kullanıcı yapar. Biçim: [FORMAT.md](FORMAT.md).
> **Veri:** 2026-12-05'te canlı `public.questions` salt okuma ile incelendi (3.480 aktif `multiple_choice`).

## 1. Hedef yapı (resmî)

| Test | Ders | Soru / sınav | Havuzdaki karşılığı |
|---|---|---|---|
| GY | Türkçe | 15 | Paylaşılabilir |
| GY | Matematik | 15 | Paylaşılabilir (geometri beklemede) |
| GK | Atatürk İlkeleri ve İnkılap Tarihi | 10 | Paylaşılabilir (2 konu) |
| GK | Türk Kültür ve Medeniyetleri | 3 | **Yeni üretilecek** |
| GK | Temel Yurttaşlık Bilgisi | 6 | Paylaşılabilir |
| GK | Türkiye Coğrafyası | 5 | Paylaşılabilir |
| GK | Güncel | 6 | Paylaşılabilir (önce §5 düzeltmesi) |

Kapsam dışı: Osmanlı siyasi tarihi, Çağdaş Türk ve Dünya Tarihi.

## 2. Paylaşım kuralı (Genel / Görme / İşitme-2 kitapçığı)

Şema değişikliği gerekmez. Seçilen B Grubu satırlarında:

| Alan | Değer | Neden |
|---|---|---|
| `exam_scopes` | zorluk 1–2 → `+ ekpss_common`; zorluk 3 → `+ ekpss_lisans` | Ortaöğretim ve ön lisans adayı zor soru görmesin (öneri, resmî kural değil) |
| `source_variant` | `'standard'` | İşitme-1 / Zihinsel seçimi `simplified` ister; `standard` satırlar onlara gitmez. B Grubu etkilenmez |
| `disability_variant` | `NULL` kalır | Dolu olursa soru **B Grubu'ndan kaybolur** (`Question.matchesSelection`) |

`source_variant` boş bırakılırsa paylaşılan her soru İşitme-1 ve Zihinsel adaylarına da görünür.

`disability_variant` kullanılamadığı için "yalnız Görme'den gizle" yapılamaz. Şekilli ve görsele atıflı sorular E-KPSS'ye hiç paylaşılmaz.

### Aday sayıları

| Ders | B Grubu | Aday | Tüm düzeyler | Yalnız lisans | Dışarıda kalan |
|---|---:|---:|---:|---:|---|
| Türkçe | 710 | 460 | 326 | 134 | 241 uzun (>350 karakter paragraf) veya Sözel Mantık, 9 görsel atfı |
| Matematik | 590 | 392 | 311 | 81 | 110 geometri konusu, 81 şekilli, 7 görsel atfı |
| Tarih (İnkılap) | 710 | 180 | 169 | 11 | 530 diğer 5 konu |
| Vatandaşlık | 630 | 530 | 426 | 104 | 100 Uluslararası Kuruluşlar |
| Coğrafya | 360 | 320 | 265 | 55 | 29 şekilli, 11 görsel atfı |
| Güncel | 480 | 472 | 356 | 116 | 8 görsel atfı |
| **Toplam** | **3.480** | **2.354** | **1.853** | **501** | 1.126 |

- Görsel atfı süzgeci anahtar sözcük taramasıdır. Paylaşım SQL'i, elle gözden geçirilmiş sabit kimlik listesiyle yazılacak.
- 350 karakter sınırı bizim eşiğimizdir; ÖSYM yalnızca "karmaşık ve uzun paragraf yok" der.
- Geometri: resmî tablo yalnızca "Matematik" diyor. Geometri sorulup sorulmadığı teyit edilene kadar dışarıda.
- Uluslararası Kuruluşlar: `konu_matrisi.md` §7 #9'a göre Yurttaşlık değil Güncel kapsamı. İlk paylaşımda dışarıda.
- Osmanlı öncesi ve Osmanlı kültür konularındaki kültür soruları paylaşılmaz. Konu adı farklı olduğu için kopya satır gerekirdi; Kültür ve Medeniyetleri sıfırdan, tek konu adıyla üretilecek.

## 3. Sıfırdan üretilecekler

| Paket | `source_variant` | `exam_scopes` | Soru |
|---|---|---|---:|
| Türk Kültür ve Medeniyetleri (standart) | `standard` | `ekpss_common` | 40 |
| Sade: Türkçe | `simplified` | `ekpss_common` | 80 |
| Sade: Matematik | `simplified` | `ekpss_common` | 80 |
| Sade: İnkılap Tarihi | `simplified` | `ekpss_common` | 50 |
| Sade: Kültür ve Medeniyetleri | `simplified` | `ekpss_common` | 20 |
| Sade: Yurttaşlık | `simplified` | `ekpss_common` | 30 |
| Sade: Coğrafya | `simplified` | `ekpss_common` | 30 |
| Sade: Güncel | `simplified` | `ekpss_common` | 30 |
| **Toplam** | | | **360** |

Sade sayılar yaklaşık 5 tekrarsız denemeye yeter.

**İşitme-1 ve Zihinsel:** ÖSYM bunları iki ayrı test olarak uygular. İlk dalgada öneri tek ortak sade havuzdur (`disability_variant = NULL`). Ayrışma gerekirse sonradan `isitme1` / `zihinsel` etiketli ek sorular yazılır.

**Engelli Hakları (5378):** Resmî tabloda yok, sınavda çıktığı teyitsiz (§7 #8). Bu planda üretilmiyor.

### Sade dil kuralları (taslak)

- Kök en çok 2 cümle ve 160 karakter; cümle başına en çok 12 sözcük.
- Günlük sözcükler. Zorunlu terim aynı cümlede açıklanır.
- Olumsuz kök ("değildir"), öncüllü (I, II, III) ve boşluk zinciri yok.
- 5 kısa şık; zorluk yalnızca 1–2.
- Şekil, grafik, tablo yok.
- `explanation` ve `distractor_trap` da sade dille yazılır.

Bu kurallar varsayımdır: yerel arşivde E-KPSS kitapçığı yok. 2026 EKPSS temel kitapçıkları indirilirse (ayrı onay) kalıp karşılaştırılıp güncellenir.

## 4. Yayından önce gereken kod işleri (bu görevin soru üretimi dışında)

E-KPSS şu an seçime kapalı (`TASK-179`), yani acil kullanıcı etkisi yok.

| # | Yer | Sorun |
|---|---|---|
| 1 | Mobil `_resolveEkpss` + web `curriculum.ts` | Konu adları havuzdakilerle eşleşmiyor; paylaşılan sorular konu testlerinde görünmez. Kapsam dışı Osmanlı ve Çağdaş konuları listede. GY "Yakında". |
| 2 | Web `studio-queries.ts` | `simplified` yalnız `isitme1` için isteniyor; mobil `zihinsel` için de istiyor. Web'de zihinsel adayı standart soru görür. |
| 3 | Web `studio-queries.ts` | Süzgeç boş dönerse süzülmemiş havuza düşüyor; kapsam dışı soru sızabilir. |
| 4 | Web `question.ts` `matchesExamSelection` | `preferred` verilmeyen yollarda `zihinsel` sade soruyu göremiyor (mobilde de aynı dal yalnız `isitme1`). |
| 5 | `docs/parity_fixtures` | `standard` / `simplified` görünürlük vakaları eklenmeli. |
| 6 | İçerik SQL'leri | Matematik SQL'i yeniden yüklenirse `exam_scopes` ezilir; paylaşım migration'ı sonrasında tekrar çalıştırılmalı. |
| 7 | Mobil `fetchDistractorHuntQuestions` ve web'de seçim süzmeyen havuz yolları (`public-cache.ts` konu sayıları ve deneme havuzu, `studio-queries.ts` yedeği) | Aktif E-KPSS satırları B Grubu kullanıcılarına görünebilir. Bu yüzden E-KPSS soruları `is_active = false` yüklenir; yayına alma bu iş bittikten sonra. |

Önerilen konu adları (mobil + web aynı):

- Tarih: `Atatürk İlke ve İnkılapları`, `Kurtuluş Savaşı Hazırlık ve Cepheler`, `Türk Kültür ve Medeniyetleri`
- Coğrafya, Vatandaşlık, Güncel, Türkçe, Matematik: B Grubu konu adları aynen.

## 5. Mevcut havuzda bulunan kalite sorunu

Doğru şık dağılımı bozuk ve iki istemcide de şık karıştırma bulunamadı:

| Ders (paylaşım adayları) | A | B | C | D | E |
|---|---:|---:|---:|---:|---:|
| Güncel | 452 | 18 | 2 | 0 | 0 |
| Vatandaşlık | 80 | 224 | 122 | 74 | 30 |
| Coğrafya | 130 | 84 | 43 | 33 | 30 |
| Tarih (İnkılap) | 82 | 41 | 15 | 11 | 31 |

Bu, yayındaki B Grubu'nu da etkiler. Güncel paylaşımı düzeltmeden yapılmamalı. Yeni E-KPSS partilerinde her harf yaklaşık %20 tutulacak.

## 6. Üretim sırası ve biçim

| Parti | İçerik | Soru |
|---|---|---:|
| **1 (üretildi)** | Türk Kültür ve Medeniyetleri: 20 standart + 20 sade | 40 |
| **2 (üretildi)** | Kültür kalan 20 standart + sade İnkılap 50 (`Atatürk İlke ve İnkılapları` 30, `Kurtuluş Savaşı Hazırlık ve Cepheler` 20) | 70 |
| **3 (üretildi)** | Sade Yurttaşlık, Coğrafya, Güncel (her derste 3 konu × 10; aşağıdaki not) | 90 |
| **4 (üretildi)** | Sade Türkçe: `Sözcükte Anlam` 20, `Cümlede Anlam` 20, `Paragrafta Anlam ve Yapı`, `Yazım Kuralları`, `Noktalama İşaretleri`, `Sözcük Türleri` 10'ar | 80 |
| **5 (üretildi)** | Sade Matematik: `Temel Kavramlar ve Sayı Basamakları` 20, `Denklem Çözme ve Sayı-Kesir Problemleri` 20, `Bölme-Bölünebilme ve EBOB-EKOK`, `Rasyonel ve Ondalık Sayılar`, `Yaş, İşçi, Hareket, Yüzde ve Karışım Problemleri`, `Çarpanlara Ayırma ve Oran-Orantı` 10'ar; her cevap hesapla doğrulandı | 80 |
| — | Paylaşım migration'ı (2.354 aday, elle gözden geçirme sonrası) | 0 yeni |

Parti 3 konuları: Yurttaşlık (`Temel Hukuk Kavramları`, `Yasama, Yürütme ve Yargı`, `İdare Hukuku`), Coğrafya (`Yer Şekilleri ve İklimi`, `Nüfus ve Yerleşme`, `Tarım ve Hayvancılık`), Güncel (`UNESCO Miras Listesi`, `Önemli Günler ve Zirveler`, `Kültür, Sanat ve Edebiyat`). Diğer konularda henüz sade soru yok. Güncel soruları kalıcı genel kültür olgularıdır; yakın dönem gündemi içermez.

- Kaynak: `docs/soru_havuzu/ekpss/*.md` (Matematik `FORMAT.md` düzeni + `varyant` alanı).
- SQL: küçük bir derleyici (`tools/ekpss/`) üretir; sabit kimlik, `on conflict` güncellemesi.
- Denetimler: 5 farklı şık, boş olmayan `explanation` ve `distractor_trap`, sade dil sınırları, şekil yasağı, şık dağılımı, havuzla mükerrer benzerliği, SQL'in yerel PostgreSQL'de (PGlite) iki kez çalışması.
- Telif: kaynaklar yalnızca olgu ve tarz referansı; tüm sorular özgün.
- Supabase'e yükleme kullanıcı tarafından SQL Editor'dan yapılır.

Parti 1 SQL'i soruları pasif yükler; her dosyanın sonunda yorum satırı olarak yayına alma komutu vardır. Yalnız `ekpss_common` etiketi tek başına yeterli koruma değildir (§4 #7).
