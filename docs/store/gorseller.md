# Görsel Listesi

| Varlık | Boyut | Dosya | Durum |
|---|---|---|---|
| Play uygulama simgesi | 512×512 PNG | `play_icon_512.png` | üretildi |
| Play özellik grafiği | 1024×500 | `feature_graphic_1024x500.png` | üretildi |
| Telefon ekran görüntüleri (Play) | 1080×1920, 4–8 adet | — | cihazdan alınacak |
| iPhone 6.9" / 6.5" | 1320×2868 / 1284×2778 | — | simülatörden alınacak |
| iPad 13" | 2064×2752 | — | simülatörden alınacak |

Ekran sırası: 1 Ana Sayfa (günlük hedef) · 2 Soru + Çeldirici Analizi · 3 Deneme paleti ve net karnesi · 4 Konu anlatımı (Matematik formülü) · 5 E-KPSS seçimi/denemesi · 6 Yanlış Defteri ve İstatistik · 7 Sınavist PRO.
Gösterilmez: açılış/giriş ekranı, kilitli "Çok yakında" aileler, kullanıcı verisi.

## Alınan ekran görüntüleri (App Store boyutunda)
Durum çubuğu 9:41, şarj dolu, kablosuz tam olarak sabitlendi. Hepsi misafir profilinden.

**iPhone 6.9"** (`ekran_iphone_69/`, iPhone 18 Pro Max, **1320×2868**):
01 ana sayfa · 02 çözüm + ÖSYM Çeldirici Tuzağı + Yanlış Defterine Eklendi · 03 denemeler · 04 dersler (6 ders) · 05 PRO · 07 pratik · 08 yanlış defteri · 09 konu anlatımı (Tarih) · 10 Matematik formüllü soru · 11 harita sorusu (ÖSYM Çeldirici Avı)
**iPad 13"** (`ekran_ipad_13/`, iPad Pro 13" M5, **2064×2752**): 01 ana sayfa · 02 denemeler · 03 dersler

## Eksikler ve uyarılar
- `05_pro.png`: fiyatlar (89/499/349 ₺) simülatörde görünen değerlerdir; mağaza fiyatlarıyla doğrulanmadan kullanma.
- E-KPSS deneme ekranı ve dolu İstatistik alınmadı (E-KPSS engel grubu açık rızası gerektirir; istatistik için yeterli çözüm yok).
- Play için 1080×1920 (9:16) gerekir; iPhone görüntüleri kırpılıp küçültülerek kullanılabilir.
- **Kullanma:** Konu anlatımı bölüm ekranının üst özet kartı (`Bölüm 3...`) ham LaTeX gösteriyor (`$1$`, `$2, 3, 5, ... \ldots$`). Aynı metin aşağıda doğru render ediliyor. Bu ekran mağaza görüntüsü olarak alınmadı; düzeltilmeli.
- Kullanılmaması gerekenler: "Hızlı Kurulum" ve sınav ailesi listesi (A Grubu/DHBT/MEB-AGS "Çok Yakında" görünür).
- Simülatörde ilk açılışta, Supabase hazır olmadan girilen konuda "Konu Anlatımı" kartı bir süre görünmeyebiliyor; ikinci girişte görünüyor.
