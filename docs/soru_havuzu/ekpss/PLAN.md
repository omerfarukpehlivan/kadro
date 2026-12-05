# E-KPSS Soru Havuzu Planı (TASK-141)

> **Durum:** Plan onaylandı (2026-12-05). Parti 1–5 üretildi: §3'teki 360 sorunun tamamı (40 standart + 320 sade). 360 soru 2026-12-05'te Supabase'e **pasif** yüklendi (`00_tum_ekpss_yukleme.sql`; kullanıcı sayımı 360). Aynı gün `Türk Kültür ve Medeniyetleri` soruları (40 standart + 20 sade) `27_task198_activate_turk_kultur.sql` ile aktif edildi (`TASK-198`); kalan 300 sade soru pasif. Biçim: [FORMAT.md](FORMAT.md).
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

### Kurala dayalı paylaşım (güncel yöntem)

`docs/supabase_migrations/26_task141_ekpss_sharing_rules.sql` aşağıdaki sabit listenin yerini alır. 2026-12-05'te canlıda çalıştırıldı ve doğrulandı: standart kitapçık 1.569 (hatalı tombolo sorusu dışarıda), bunların 796'sı İşitme-1 / Zihinsel'e de açık (`source_variant = NULL`): Türkçe 319, Matematik 309, Vatandaşlık 92, Coğrafya 57, Tarih 19. Ölçütler dosyanın başındadır; sözcüklerin günlük dilde olup olmadığını ölçmez.

### Paylaşım listesi (`docs/supabase_migrations/24_task141_ekpss_shared_pool.sql`)

Üretici: `tools/ekpss/build_share_migration.mjs`. Supabase'de çalıştırıldı (2026-12-05); 1.570 satır doğrulandı.

| Ders | B Grubu | Paylaşılan | Tüm düzeyler | Yalnız lisans |
|---|---:|---:|---:|---:|
| Türkçe | 710 | 460 | 326 | 134 |
| Matematik | 590 | 386 | 309 | 77 |
| Tarih (İnkılap) | 710 | 148 | 141 | 7 |
| Vatandaşlık | 630 | 278 | 225 | 53 |
| Coğrafya | 360 | 298 | 255 | 43 |
| Güncel | 480 | 0 | 0 | 0 |
| **Toplam** | **3.480** | **1.570** | **1.256** | **314** |

Dışarıda kalan 1.910: Güncel 480 (doğru şık yığılması, düzeltilince eklenecek) · kapsam dışı konu 630 · 350 karakterden uzun kök 238 (artık tüm derslerde) · geometri 110 · şekilli 110 · birebir kopya 248 · Sözel Mantık 67 · görsele atıf 27.

- **Birebir kopyalar:** canlı B Grubu havuzunda 580 soru iki kez kayıtlı (Vatandaşlık 300, Güncel 240, Tarih 40). E-KPSS'ye her sorudan tek kopya gider. Temizlik migration'ı `25_task195_delete_duplicate_questions.sql` (2026-12-05'te çalıştırıldı) listedeki satırları korur; aşağıdaki sayılar temizlik öncesine aittir.
- **Gözden geçirme kapsamı:** görsel, biçim, geometri ve numaralı yer işareti taşıyan 111 aday ile işaretsizlerden rastgele 60 aday okundu; görsele dayanan soru bulunmadı. **Listenin tamamı tek tek okunmadı.**
- **Açık risk:** Matematik adaylarında LaTeX vardır. `TASK-201` ile Türkçe okunuş metni üretiliyor ve test ediliyor; gerçek ekran okuyucuyla dinlenmedi (`ERISILEBILIRLIK.md`).
- Geometri resmî tabloda ayrıca geçmediği için dışarıda. Uluslararası Kuruluşlar `konu_matrisi.md` §7 #9 gereği dışarıda.
- Güncel paylaşılmadığı için Genel / Görme / İşitme-2 adayında şu an Güncel sorusu yoktur.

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

**Gerçek sınavla karşılaştırma (2026-12-05):** 2026 EKPSS lisans kitapçıklarının yayımlanan %10'u (üç kitapçık, her birinden birkaç soru; telifli, depoya alınmadı) okundu. İşitme-1 ve Zihinsel sorularında bizim sınırlarımızın çok üstünde paragraflar, İşitme-1'de olumsuz kökler, hukuk terimi soran sorular var. Bu kurallarla yazılan 320 soru **gerçek sınavdan belirgin biçimde basittir**; temel alıştırma sayılmalı, sınav provası değil. Örneklem küçüktür ve yalnız lisans düzeyini kapsar.

Kılavuz (2026, bölüm 1.2 ve 3.1) ders ve soru sayılarını tüm kitapçıklar için tek tabloda verir; Engelli Hakları tabloda yoktur.

## 4. Yayından önce gereken kod işleri (bu görevin soru üretimi dışında)

E-KPSS şu an seçime kapalı (`TASK-179`), yani acil kullanıcı etkisi yok.

| # | Yer | Sorun | Durum |
|---|---|---|---|
| 1 | Mobil `_resolveEkpss` + web `curriculum.ts` | Konu adları havuzdakilerle eşleşmiyordu; paylaşılan sorular konu testlerinde görünmüyordu. Kapsam dışı Osmanlı ve Çağdaş konuları listedeydi; GY "Yakında" idi. | ✅ 2026-12-05. Geometri, sözel mantık ve Uluslararası Kuruluşlar listede yok; `Engelli Hakları` konusu kaldırıldı (soru yok). |
| 2 | Web `studio-queries.ts` | `simplified` yalnız `isitme1` için isteniyordu. | ✅ `TASK-196`: varyant seçimden türetilir (`preferredSourceVariantFor`). |
| 3 | Web `studio-queries.ts` | Süzgeç boş dönerse süzülmemiş havuza düşülüyordu. | ✅ `TASK-196`: yedekler kaldırıldı. |
| 4 | Web `question.ts` `matchesExamSelection` + mobil `Question.matchesSelection` | `preferred` verilmeyen yollarda `zihinsel` sade soruyu göremiyordu. | ✅ `TASK-196`: iki istemcide `İşitme-1` ve `Zihinsel` sade + `NULL` görür, `standard` görmez. |
| 5 | `docs/parity_fixtures` | `standard` / `simplified` görünürlük vakaları yoktu. | ✅ `TASK-196`: `question_visibility.json`. |
| 6 | İçerik SQL'leri | Matematik SQL'i yeniden yüklenirse `exam_scopes` ezilir; paylaşım migration'ı sonrasında tekrar çalıştırılmalı. | ⚠️ Açık (işletim kuralı). |
| 7 | Mobil çeldirici avı ve web'de seçim süzmeyen havuz yolları | Aktif E-KPSS satırları B Grubu kullanıcılarına görünebilirdi. | ✅ `TASK-196`: kod tarafı kapandı. E-KPSS soruları yine de `is_active = false` kalır; yayına alma `TASK-198` / `TASK-204`. |

`TASK-196` öncesi yayımlanmış istemci sürümleri bu süzgeçleri içermez; E-KPSS satırları aktifleştirilmeden önce güncel sürümler yayında olmalıdır.

Önerilen konu adları (mobil + web aynı):

- Tarih: `Atatürk İlke ve İnkılapları`, `Kurtuluş Savaşı Hazırlık ve Cepheler`, `Türk Kültür ve Medeniyetleri`
- Coğrafya, Vatandaşlık, Güncel, Türkçe, Matematik: B Grubu konu adları aynen.

## 5. Mevcut havuzda bulunan kalite sorunu

**Güncel (2026-12-05, `TASK-199`):** Güncel dağılımı üreticide düzeltildi ve `26` kuralına eklendi; 2026-12-06'da canlıda `28` ve `26` çalıştırıldı ve doğrulandı (paylaşılan Güncel 236, 140'ı İşitme-1 / Zihinsel'e de açık). `TASK-205`: Tarih, Coğrafya ve Vatandaşlık için `29_task205_option_balance.sql` 2026-12-06'da canlıda çalıştırıldı ve doğrulandı (her harf %20). Aşağıdaki tablo düzeltme öncesine aittir.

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
| **— (hazır)** | Paylaşım migration'ı (1.570 soru; Güncel hariç) | 0 yeni |

Parti 3 konuları: Yurttaşlık (`Temel Hukuk Kavramları`, `Yasama, Yürütme ve Yargı`, `İdare Hukuku`), Coğrafya (`Yer Şekilleri ve İklimi`, `Nüfus ve Yerleşme`, `Tarım ve Hayvancılık`), Güncel (`UNESCO Miras Listesi`, `Önemli Günler ve Zirveler`, `Kültür, Sanat ve Edebiyat`). Diğer konularda henüz sade soru yok. Güncel soruları kalıcı genel kültür olgularıdır; yakın dönem gündemi içermez.

- Kaynak: `docs/soru_havuzu/ekpss/*.md` (Matematik `FORMAT.md` düzeni + `varyant` alanı).
- SQL: küçük bir derleyici (`tools/ekpss/`) üretir; sabit kimlik, `on conflict` güncellemesi.
- Denetimler: 5 farklı şık, boş olmayan `explanation` ve `distractor_trap`, sade dil sınırları, şekil yasağı, şık dağılımı, havuzla mükerrer benzerliği, SQL'in yerel PostgreSQL'de (PGlite) iki kez çalışması.
- Telif: kaynaklar yalnızca olgu ve tarz referansı; tüm sorular özgün.
- Supabase'e yükleme kullanıcı tarafından SQL Editor'dan yapılır.

Parti 1 SQL'i soruları pasif yükler; her dosyanın sonunda yorum satırı olarak yayına alma komutu vardır. Yalnız `ekpss_common` etiketi tek başına yeterli koruma değildir (§4 #7).
