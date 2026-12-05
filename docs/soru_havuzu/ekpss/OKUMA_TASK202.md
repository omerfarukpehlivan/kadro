# E-KPSS İçerik Kontrolü (TASK-202)

**Tarih:** 2026-12-06 · **Okuyan:** yapay zekâ ajanı (Claude). Alan uzmanı okuması değildir.

## Yöntem
- **Otomatik tarama:** canlıda E-KPSS'ye açık 1.865 aktif soru (aynı şık, şık sayısı, boş açıklama, harf atfı, taslak kalıntısı, görsel atfı). İşaretlenenler elle bakıldığında yanlış alarmdı.
- **Paylaşılan sorulardan örneklem:** ders başına 30, toplam 180 (`sha256("task202" + id)` sırasına göre; `Türk Kültür ve Medeniyetleri` hariç, o `TASK-198`'de tamamı okundu).
- **Pasif sade sorulardan örneklem:** ders başına 5, toplam 30 (kalan okuma `TASK-204`).
- Matematik örnekleminin 30 sorusu tek tek çözüldü. `61. Antalya Altın Portakal` sorusu web kaynağından doğrulandı; diğer olgular genel bilgiyle denetlendi.

## Sonuç

| Ders | Okunan paylaşılan | Hatalı |
|---|---:|---:|
| Türkçe | 30 | 1 (anlatım) |
| Matematik | 30 | 0 |
| Tarih (İnkılap) | 30 | **4** |
| Coğrafya | 30 | 0 (+ bilinen tombolo) |
| Vatandaşlık | 30 | 1 (açıklamada yıl) |
| Güncel | 30 | 0 |
| Pasif sade (6 ders) | 30 | 0 |

## Bulgular (hepsi `30_task202_content_fixes.sql` ile düzeltildi; 2026-12-06'da canlıda doğrulandı)

| Kimlik | Ders | Sorun | Düzeltme |
|---|---|---|---|
| `3178033d` | Coğrafya | Tombolo sorusunun kökü hatalı (zirvede dalga aşındırması); İnceburun tombolo değil | Kök yeniden yazıldı, şık `Sinop Boztepe Yarımadası` |
| `6c191cfe` | Tarih | Kök Romanya'yı II. Balkan Savaşı'nı "başlatan" gösteriyor | "ve savaşı başlatan" çıkarıldı |
| `2de89060` | Tarih | İki doğru şık (1928 tarihli iki şık aynı değişiklik) | Bir şık `Seçmen yaşının 18'den 22'ye yükseltilmesi (1934)` |
| `0c5d3fed` | Tarih | Orman Çiftliği "vasiyetiyle" bağışlanmadı (1937 bağışı) | "daha sonra Hazine'ye bağışladığı" |
| `1c522b9a` | Tarih | Yanlış şık `Mehmet Rifat Efendi` doğru cevapla aynı kişi | `Mustafa Sabri Efendi` |
| `8e758cc0` | Türkçe | Çeldirici açıklaması bozuk ("Okula ünlüyle biter") | Cümle düzeltildi |
| `0f91ce5f` | Vatandaşlık | Jandarma'nın MGK'dan çıkış yılı 2016 yazılmış | 2017 Anayasa değişikliği |

## Açık riskler
- **Tarih:** örneklemde 30 sorudan 4'ü hatalı (yaklaşık %13). E-KPSS'ye paylaşılan İnkılap sorularının kalanı (yaklaşık 118) ve KPSS B Tarih havuzunun geri kalanı okunmadı; tamamının okunması önerilir.
- Diğer derslerde örneklem yaklaşık %7–15'tir; kalan sorular okunmadı.
- Bazı Tarih açıklamalarında tartışmalı kesin ifadeler var (ör. `7a025a99`: hilafetin siyasi güç olarak yalnız iki antlaşmada kullanıldığı); soru ve cevap doğru olduğu için değiştirilmedi.
- Güncel soruları zamanla eskir.
- Eski içerik SQL'leri ve üreticiler güncellenmedi; yeniden çalıştırılmamalıdır.
