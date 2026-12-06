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

## Alınan ekran görüntüleri
**iPhone** (`ekran_iphone/`, iPhone 18 Pro simülatörü, 1206×2622): 01 ana sayfa · 02 çözüm + ÖSYM Çeldirici Tuzağı · 03 denemeler · 04 dersler · 05 PRO · 06 E-KPSS seçimi ve açık rıza · 07 pratik (çalışma türleri) · 08 yanlış defteri · 09 konu anlatımı (Tarih) · 10 Matematik formüllü soru
**iPad** (`ekran_ipad/`, iPad Pro 11" M5, 1668×2420): 01 ana sayfa · 02 denemeler

## Eksikler ve uyarılar
- `05_pro.png`: fiyatlar simülatörde görünen değerlerdir; mağaza fiyatlarıyla doğrulanmadan kullanılmamalı.
- Konu anlatımı girişi önceden görünmüyordu; neden `SupabaseConfig.initializeSafely` 4 sn zaman aşımında bayrağı kalıcı `false` bırakmasıydı. Düzeltildi (`lib/core/config/supabase_config.dart`); 09 bu düzeltmeden sonra alındı.
- E-KPSS deneme ekranı alınmadı: engel grubu açık rızası gerektiriyor, kutu işaretlenmedi.
- Dolu İstatistik ekranı alınmadı (hesapta yeterli çözüm yok). Yanlış defteri 1 soruluk.
- Boyut: iPhone görüntüleri 1206×2622; App Store 6.9" (1320×2868 / 1290×2796) veya 6.5" ister. iPad 13" (2064×2752) yerine 11" alındı. Yüklemeden önce doğru boyutlu simülatörde yeniden alınmalı. Play için 9:16'ya kırpılır.
- Kullanılmaması gerekenler: "Hızlı Kurulum" ve sınav ailesi listesi (A Grubu/DHBT/MEB-AGS "Çok Yakında" görünür).
- Görüntüler yeni kurulmuş misafir profilinden; "1/45" gibi sayaçlar ve tek yanlış soru gerçekçi görünmeyebilir.
