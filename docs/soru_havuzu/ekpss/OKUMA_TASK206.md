# Tarih Okuması (TASK-206)

**Tarih:** 2026-12-06 · **Okuyan:** yapay zekâ ajanı (Claude). Alan uzmanı okuması değildir.

## Kapsam
- E-KPSS'ye paylaşılan İnkılap Tarihi sorularından `TASK-202` örnekleminde okunmayan **118 sorunun tamamı** (`Türk Kültür ve Medeniyetleri` `TASK-198`'de okunmuştu).
- Ek olarak tüm havuz, çeldirici açıklamasında kişi adlı kaynak atfı için tarandı.
- Olgular genel bilgiyle denetlendi; yalnız Maarif Teşkilatı Kanunu tarihi web kaynağından doğrulandı.

## Olgu ve ifade hataları (14)

| Kimlik | Sorun | Düzeltme |
|---|---|---|
| `09d5cb86` | Hatay Meclisi'nin katılma kararı 23 Haziran yazılmış | 29 Haziran 1939 |
| `1607852b` | Millet Mektepleri 24 Kasım 1928'de "açılmış" | Yönetmelik 24 Kasım, dersler 1 Ocak 1929 |
| `61806717` | Atatürk sözleri "ölüm döşeğindeyken" söylemiş gibi | İfade çıkarıldı |
| `681cbcdb` | İkili davet konferans görüşmeleri sırasında yapılmış gibi | Konferansa davet olarak düzeltildi |
| `6e46a4d4` | İki doğru cevap (İnönü de TBMM Başkanlığı yapmadı) | Soru "hangisi yapmıştır" biçimine çevrildi; doğru şık yine A |
| `71486614` | Hıfzıssıhha kuruluşu 1930 | 1928 |
| `9705cbdb` | Yarışma "Milletler Cemiyeti teşvikiyle", ilk güzellik kraliçesi | Kök yeniden yazıldı |
| `9ea9c15f` | Anlamsız şık ("21 yaşından 22 yaşına") | Seçmen yaşı 18'den 22'ye |
| `a86dc2d5` | 1928 için "Mimar Sinan" adı | Güzel Sanatlar Akademisi |
| `f7644fa7` | Türk Ocakları 1932'de kapatılmış | 1931 |
| `b6f4174a` | Maarif Teşkilatı Kanunu 2 Mart 1926 | 22 Mart 1926 ([Boğaziçi arşivi](https://digitalarchive.library.bogazici.edu.tr/items/af157ae0-e45f-42ad-b288-bf6d7040cf79/full), [DergiPark](https://dergipark.org.tr/en/download/article-file/2293325)) |
| `2d8c3b99` | Karabekir'in Kafkasya Cephesi'nde hiç bulunmadığı iddiası | Açıklama ve tuzak yeniden yazıldı; cevap aynı |
| `3677a521` | Hıyanet-i Vataniye "I. TBMM'nin ilk kanunu" | İlk kanun Ağnam Resmi'ne ilişkin |
| `ae7479c2` | İzmir'in işgalinin ilk protestosu Havza | Maşatlık ve Fatih mitingleri daha önce; açıklama ve tuzak yeniden yazıldı; cevap aynı |

## Kişi eseri kaynak atfı (15 soru)
15 aktif sorunun çeldirici açıklamasında "Ramazan Yetgin notlarında…" cümlesi vardı:
`068ba555`, `2d4e74ae`, `2d8c3b99`, `361aedb7`, `5fcfc5b4`, `7bef7bfc`, `9013cea0`, `a546f69e`, `a622bf64`, `ae7479c2`, `b376b2c6`, `b7ea3fc8`, `d9c45076`, `efc60dbe`, `f1fa0f1c`.
`docs/soru_kaynaklari/README.md` bu notları "Kişi eseri" olarak işaretler. Açıklamalar atıfsız yeniden yazıldı.

## Sonuç
- Migration: `docs/supabase_migrations/31_task206_tarih_content_fixes.sql` (27 soru; 14 + 15, ikisi ortak). `sample_questions.json` aynı düzeltmeleri aldı (`9ea9c15f` yerel yedekte yok).
- Yerelde canlı veri kopyasıyla PGlite'ta denendi; **2026-12-06'da canlıda `31` ve `26` çalıştırıldı ve salt okuma ile doğrulandı.** Ardından `26` çalışınca `6e46a4d4` ve `9705cbdb` sade kitapçıklara da açılır (`source_variant` boşalır; kural gereği).

## Açık riskler
- Okunan 118 sorunun 14'ü hatalıydı (yaklaşık %12). E-KPSS'ye paylaşılmayan KPSS B Tarih sorularının büyük bölümü (yaklaşık 520) okunmadı.
- Atıf kaldırıldı, ancak bu soruların içeriğinin söz konusu notlardan ne ölçüde türetildiği denetlenmedi.
- `docs/soru_havuzu/tarih/` altındaki eski içerik SQL'leri ve notlarda atıf duruyor; bu SQL'ler yeniden çalıştırılmamalıdır.
- `0c437cca` ile `153916b3` birbirine çok yakın iki soru; `869da56b` ve `0161f0e1` çeldirici ifadeleri tartışmaya açık. Değiştirilmedi.
