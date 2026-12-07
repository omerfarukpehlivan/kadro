# Sınavist PRO — Fiyatlandırma Kararı (2026-12-07)

> Kaynak: kullanıcı kararı (madde 5). Mağaza ürünleri henüz açılmadı; aşağıdaki liste ürün açılışının ve kod işinin tek referansıdır. Web ödeme akışı ertelendiği için fiyatlar web'de yalnızca bilgi amaçlıdır.

## Kararlar
| Plan | Fiyat | Not |
|---|---|---|
| Aylık (`kadro_pro_monthly`) | **40 ₺ / ay** | Otomatik yenilenen abonelik |
| Yıllık (`kadro_pro_yearly`) | **300 ₺ / yıl** | Aylık eşdeğeri 25 ₺; aylığa göre %38 avantaj. Önerilen plan |
| Ücretsiz deneme | **Yok** | Ücretsiz kota (günde 30 soru) deneme işlevi görür |
| Sınav Dönemi (tek ödeme) | Aşağıdaki merdiven | Seçilen sınav tarihine göre |

## Sınav Dönemi merdiveni (3 aylık dilimler)
Kullanıcı satın alırken sınavını seçer (ör. 2026 / 2027 sınav tarihi). Kalan süre **yukarı yuvarlanarak** dilime atanır; fiyat yıllık fiyatın (25 ₺/ay) kalan süre karşılığıdır. 15 ayın üzeri için 15 ay fiyatından %10 indirim uygulanır (karar: tarifteki gibi).

| Kalan süre | Ürün kimliği (öneri) | Fiyat |
|---|---|---|
| 1–3 ay | `kadro_pro_exam_3m` | 75 ₺ |
| 4–6 ay | `kadro_pro_exam_6m` | 150 ₺ |
| 7–9 ay | `kadro_pro_exam_9m` | 225 ₺ |
| 10–12 ay | `kadro_pro_exam_12m` | 300 ₺ |
| 13–15 ay | `kadro_pro_exam_15m` | 375 ₺ |
| 15 ay üzeri | `kadro_pro_exam_long` | 338 ₺ (375 ₺ − %10) |

**Bilinen tutarsızlık (bilerek kabul edildi):** 16+ ay kalan, 13–15 ay kalandan daha az öder (338 ₺ < 375 ₺). Karar verilirken kullanıcı bu durumu görüp tarifteki haliyle devam dedi.

**Apple notu:** App Store fiyatları sabit basamaklardan seçilir; yukarıdaki tutarlar Apple'ın izin verdiği en yakın fiyata yuvarlanır. Google Play'de tam tutar girilebilir.

## Geçerlilik
Sınav Dönemi PRO'su, seçilen **sınav tarihi + 7 gün** sonuna kadar geçerlidir. Bitiş tarihi sunucuda tutulur (iki platform aynı okur).

## Yapılanlar
- Aylık 40 ₺ ve Yıllık 300 ₺ kod sabitleri (mobil `PurchaseService`, web `subscription.ts`) ve "%38 avantaj" metinleri güncellendi. Canlı fiyat mağazadan (RevenueCat) okunur; bu sabitler yalnızca yedektir.

## Yapılacaklar (bu karardan doğan)
1. **Mağaza ürünleri (kullanıcı):** Google Play'de 2 abonelik (40 / 300 ₺) + 6 tek seferlik ürün; App Store Connect aynıları; RevenueCat'te ürün ve teklifler.
2. **Sınav Dönemi satın alma akışı (kod):** paywall'da sınav tarihi seçimi (açılır liste), kalan süreden dilim hesabı, doğru ürünün gösterilmesi. Şu an bu paketin fiyat metni (349 ₺) eski ve mağaza ürünü olmadığı için yer tutucudur.
3. **Sunucu geçerlilik (kod):** satın alma sonrası bitiş tarihini (sınav + 7 gün) Supabase'e yazan mantık; PRO yetki kontrolünün bu tarihe bakması. Şu an tek seferlik paketin bitiş tarihini belirleyen bir mantık doğrulanmadı.
4. **Hukuki metin:** "Sınav Dönemi paketi tek seferlik ödemedir ve otomatik yenilenmez" cümlesi geçerli; geçerlilik tarihi eklenirse metin güncellenir (hukuki onay gerekir).
5. **Mağaza vitrini ekran görüntüsü:** `docs/store/ekran_iphone_69/05_pro.png` eski fiyatları gösterir; yeni fiyatlarla yeniden alınmalı.
