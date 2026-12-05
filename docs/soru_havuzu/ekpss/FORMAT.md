# E-KPSS Soru Yazım Biçimi (TASK-141)

```
docs/soru_havuzu/ekpss/NN_ders_konu_varyant.md ──► tools/ekpss/compile_questions.mjs ──► sql/*.sql ──► Supabase SQL Editor
```

## Dosya şablonu

```markdown
---
ders: Tarih
konu: Türk Kültür ve Medeniyetleri
kod: tkm
varyant: sade          # standart | sade
---

### ekpss-tkm-sd-001   # standart dosyada: ekpss-tkm-st-001
- zorluk: 1
- dogru: B

**Soru:**
…

**Şıklar:**
A) …
B) …
C) …
D) …
E) …

**Açıklama:**
…

**Çeldirici Tuzağı:**
Aday "yanlış şıkkın metni" seçeneğine yönelebilir. …
```

Kimlik sırayla gider ve `order_index` olur. Bir kez verilen kimlik değiştirilmez; veritabanı UUID'si ondan üretilir.

## Derleyicinin denetimleri

| Her soru | Yalnız `sade` | Yalnız `standart` |
|---|---|---|
| 5 farklı şık, zorluk 1–3, doğru A–E | zorluk 1–2 | kök en çok 350 karakter |
| Açıklama ≥ 60, tuzak ≥ 40 karakter | kök en çok 2 cümle, 160 karakter | |
| Tuzak yanlış bir şıkkı `"metniyle"` anar; harf atfı yok | kök, açıklama ve tuzakta cümle en çok 12 sözcük | |
| LaTeX, Markdown, HTML, `->`, emoji yok | şık en çok 4 sözcük | |
| Kökte şekil, grafik, harita, tablo, görsel atfı yok | olumsuz kök ve öncül yok | |
| Dosyada her doğru şık harfi %15–25 (10+ soruda) | | |

## Matematik: cevap doğrulaması

`ders: Matematik & Geometri` dosyalarında her soruda `- dogru:` satırının altına `- dogrulama:` yazılır. İfade cevabı sorudaki verilerden hesaplar (ifade dili: `docs/soru_havuzu/matematik/FORMAT.md` §5). Beş şık sayı olmalı, ikisi eşit olmamalı ve doğru şık sonuca eşit olmalıdır. Sözel cevapta `yok` yazılır. E-KPSS sorularında LaTeX kullanılmaz; işlemler düz metinle yazılır (`×`, `÷`, `3/4`).

Derleyicinin denetlemedikleri, yazarın sorumluluğu: olgu doğruluğu, tek doğru cevap, günlük sözcük kullanımı, özgünlük.

## Veritabanı eşlemesi

| Alan | Değer |
|---|---|
| `exam_scopes` | zorluk 1–2 `ekpss_common`, zorluk 3 `ekpss_lisans` |
| `source_variant` | `standart` → `standard`, `sade` → `simplified` |
| `disability_variant`, `education_level` | `NULL` |
| `is_active` | `false` (yayına alma ayrı adım, PLAN.md §4) |

## Komutlar

```bash
node tools/ekpss/compile_questions.mjs --check
```

```bash
node tools/ekpss/compile_questions.mjs
```

```bash
node --test tools/ekpss/compile_questions.test.mjs
```
