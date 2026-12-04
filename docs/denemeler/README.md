# Sınavist Sabit Denemeleri (TASK-190)

Bu klasör, **önceden hazırlanmış ve sırası sabit** deneme sınavlarının kaynak dosyalarını tutar. Eski denemeler konu testi havuzundan anlık seçiliyordu; bu yüzden aynı "Deneme #1" mobilde ve web'de farklı çıkıyor, sorular konu testlerinde de görünüyordu. Sabit denemede her soru bu deneme için yazılır, ÖSYM sırasıyla kaydedilir ve konu testlerine karışmaz.

```
docs/denemeler/<deneme>/deneme.json + NN_ders.md  ──►  tools/mock_exam/build_mock_exam.mjs  ──►  docs/supabase_migrations/NN_taskXXX_mock_exams.sql  ──►  Supabase SQL Editor
                                                        (doğrular + cevabı hesaplar + şekli çizer)
```

## Klasör düzeni

| Dosya | İçerik |
|---|---|
| `deneme.json` | Kimlik (`id`), soru kimliği öneki (`code`), başlık, süre, ÖSYM ders sırası, bölümler, kapsam, PRO bayrağı, üretilecek migration adı |
| `01_turkce.md` … `06_guncel.md` | Her ders için bir dosya; ön bilgide yalnızca `ders:` |

## Soru biçimi

Matematik soru biçimiyle aynıdır ([`docs/soru_havuzu/matematik/FORMAT.md`](../soru_havuzu/matematik/FORMAT.md)): `**Soru:**`, isteğe bağlı `**Şekil:**`, `**Şıklar:**` (tam 5), `**Açıklama:**`, `**Çeldirici Tuzağı:**`. Farklar:

- Kimlik sırayla verilir: `### gygk01-tr-01`, `gygk01-tr-02` … (`<code>-<ders kodu>-NN`). Veritabanı UUID'si bu kimlikten üretilir; **yayımlanmış bir kimlik değiştirilmez**, düzeltme aynı kimlikle yapılır.
- Her soruda `- konu:` (dersin kanonik konu adı) zorunludur.
- Sözel derslerde `- dogrulama:` yazılmayabilir; Matematik'te sayısal cevap **hesaplanarak** doğrulanır.
- Güncel Bilgiler'de `- tarih: YYYY-AA-GG` (olayın tarihi) ve `- kaynak:` (doğrulama kaynağı) zorunludur; soru kökü olayın yılını içerir.
- Çeldirici tuzağı en az bir **yanlış** şıkkı harfiyle anar ("B şıkkı (…), … adayı yakalar") ve adayın neden o şıkka gittiğini açıklar.

## Derleyicinin deneme düzeyinde denetledikleri

Toplam soru ve bölüm sayıları, ÖSYM ders sırası, sıralı kimlikler, kanonik konu, tekrar eden soru metni, cevap anahtarı dengesi (her harf ≈ toplamın 1/5'i), aynı harfin üst üste üç kez doğru olmaması, zorluk karışımı (kolay ≥ %15, zor %15–%35), LaTeX ve şekil kuralları, şekil SVG'sinin veritabanı güvenlik kuralına uyması.

## Komutlar

```bash
# Doğrula (hata varsa çıkış kodu 1)
node tools/mock_exam/build_mock_exam.mjs --check

# Görsel önizleme (_onizleme.html; git'e girmez)
node tools/mock_exam/build_mock_exam.mjs --check --preview

# Migration üret → deneme.json içindeki migrationFile
node tools/mock_exam/build_mock_exam.mjs
```

## Veri modeli (Ortak Sözleşme)

- `public.mock_exams`: yayımlanmış denemeler (`id`, başlık, süre, bölümler, `education_levels`, `is_pro`, `is_active`).
- `public.mock_exam_items`: `(exam_id, position)` → `question_id`, `section_id`. İstemciler soruları `position` sırasıyla okur.
- Deneme soruları `public.questions` tablosunda `question_type = 'mock_exam'` ile durur. Konu testleri, branş denemeleri ve oyunlar `question_type = 'multiple_choice'` filtrelediği için bu sorular oraya karışmaz; Yanlış Defteri ve deneme geçmişi soru kimliğiyle çalıştığı için bu sorularla da çalışır.
- Bir denemeyi geri çekmek için `update public.mock_exams set is_active = false where id = '...'` yeterlidir; istemciler "yüklenemedi" durumu gösterir.

## Yayımlananlar

| Kimlik | Başlık | Soru / Süre | Migration |
|---|---|---|---|
| `sinavist_gygk_01` | Sınavist KPSS GY-GK Denemesi 1 | 120 / 130 dk (Türkçe 30, Matematik 30, Tarih 27, Coğrafya 18, Vatandaşlık 9, Güncel 6) | `18_task190_mock_exams.sql` |
