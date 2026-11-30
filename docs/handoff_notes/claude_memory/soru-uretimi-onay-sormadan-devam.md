---
name: soru-uretimi-onay-sormadan-devam
description: Kadro GY Türkçe soru üretiminde kullanıcı partiler arası onay sorulmadan sırayla devam edilmesini istedi
metadata:
  type: feedback
---

GY Türkçe soru üretiminde 30'luk partileri üretince her seferinde onay sorma; sırayla üretmeye devam et (kullanıcı, 2026-11-21).

**Why:** Kullanıcı her partiyi onaylamaktan sıkıldı; kontrolü SQL dosyalarını sonradan gözden geçirerek yapacak.
**How to apply:** Parti sonunda kısa rapor ver ve bir sonraki partiyi yaz. Yine de Supabase'e yükleme, commit ve `lib/` değişikliği yapma. Dosya başlığına "ayrıca gözden geçirilmedi" notu düş. Hedef dağılım: docs/soru_havuzu/turkce/ altındaki dosyalardaki konu sayıları.
