# Sınavist — Yayın Öncesi Kalan İşler Takip Listesi

> **Son güncelleme:** 2026-12-06 (akşam)  
> **Durum özeti:** KPSS B Grubu ve E-KPSS (tüm 9 engel grubu) kod, içerik ve canlı SQL migration'ları (`17`–`21`, `33`, `34`) tamamlandı ve doğrulandı. Aşağıdaki maddeler yayın öncesi ve sonrası kalan son kalemlerdir.

---

## 🔴 1. Yayın Öncesi Zorunlu İşler (Sırayla Bitirilecekler)

| Sıra | Görev | Başlık | Kim Yapacak? | Somut Adım / Beklenen Çıktı | İlgili Dosya | Durum |
|---:|---|---|---|---|---|---|
| 1 | **TASK-164** | **Mağaza Uyumluluk Kapısı (`app-store-audit`)** | Ajan ✅ → Kullanıcı | Paket kimliği `com.sinavist.app` olarak güncellendi, yeni `app-release.aab` (93.8 MB) derlendi; `sinavist.com.tr` + `destek@sinavist.com.tr` + RevenueCat (`com.sinavist.app`) + Supabase (`com.sinavist.app://login-callback`) hazır (✅). Play Console (`7551714940383361229`) kimlik onayı sonrası: telefon doğrulama, uygulama/abonelik kurulumu, AAB yükleme ve 12 testçi × 14 gün kapalı test yapılacak | `docs/task-board.md` | 🔄 AAB & paneller hazır, Play kimlik onayı bekleniyor |
| 2 | **TASK-212** | **Mağaza Vitrini (Metinler, Ekran Görüntüleri & Özellik Grafiği)** | Ajan + Kullanıcı | Metinler (`docs/store/google_play.md`, `app_store.md`), `512×512` ikon, `1024×500` özellik grafiği, iPhone 6.9" (10) ve iPad 13" (3) ekran görüntüleri hazır (✅). Kalan: Play için 1080×1920 kırpma, E-KPSS deneme ve dolu İstatistik ekranı, PRO fiyatlarını mağaza fiyatıyla doğrulama | `docs/store/gorseller.md` | 🔄 Büyük kısmı tamam |
| 3 | **TASK-208** | **KVKK m.6 Veri Sorumlusu & Hukukçu Onayı** | Kullanıcı ✅ | `legal-config.json` veri sorumlusu (`Sınavist Geliştirme Ekibi`, `Başakşehir, İstanbul, Türkiye`, `destek@sinavist.com.tr`) ile doldurulup mobil + web metinleri üretildi ve yayınlandı (`[DOLDURULACAK]` yok; şirketleşme sonrası güncellenebilir) | `docs/legal/legal-config.json` | ✅ Tamamlandı |
| 4 | **TASK-188 / TASK-192** | **Apple ile Giriş Panel Ayarları & `revoke-apple-token` Secrets** | Kullanıcı | `20_apple_oauth_tokens.sql` canlıda kurulu (✅) ve `revoke-apple-token` Edge Function deploy edildi (`ACTIVE` v1 ✅). Apple Developer destek yanıtı (`Case ID: 103035463542`) sonrası üyelik tamamlanıp App ID + Services ID + `.p8` + Secrets (`APPLE_*`) girilecek | `docs/apple_sign_in_setup.md` | 🔄 Fonksiyon deploy ✅, Apple destek yanıtı bekleniyor |
| 5 | **TASK-203** | **E-KPSS Uçtan Uca Elle Doğrulama** | Kullanıcı (+ Ajan destek) | Mobil ve webde E-KPSS (Genel + İşitme-1/Zihinsel) seçilip 60 soruluk deneme bitirme ve puan hesaplayıcı akışı uçtan uca elle denenir | `docs/task-board.md` | 🔄 Kod hazır, elle deneme bekliyor |
| 6 | **TASK-201** | **E-KPSS Ekran Okuyucu Cihaz Denemesi** | Kullanıcı | Fiziksel iOS (VoiceOver) / Android (TalkBack) cihazında ders, test, deneme akışı ve LaTeX Türkçe okunuşu sesli dinlenip doğrulanır; web erişilebilirlik turu tamamlanır | `docs/soru_havuzu/ekpss/ERISILEBILIRLIK.md` | 🔄 Kod & otomatik test hazır, cihaz denemesi bekliyor |
| 7 | **TASK-210** | **Kişi Eseri Notlarla Telif Benzerlik Taraması** | Kullanıcı (PDF) → Ajan | `docs/soru_kaynaklari/README.md` içindeki "Kişi eseri" işaretli PDF'ler sağlandığında soru havuzuyla metin benzerliği taranır, kopya görünen sorular yenilenir | `docs/soru_kaynaklari/README.md` | ⏳ PDF bekleniyor |

---

## 🟡 2. Yayın Sonrası / Ertelenen İşler

| Görev | Başlık | Kapsam / Not | Durum |
|---|---|---|---|
| **TASK-193 (Web ADIM 3)** | **Web Reklam Adaptörü & Çerez Onayı** | Google Ad Manager hesabı açılınca web tarafında reklam adaptörü ve çerez onayı bağlanır (karar motoru & mobil hazır) | ⏸️ Hesap bekleniyor |
| **TASK-40 / 99 / 152** | **Web Ödeme (`iyzico`) & Vercel Billing** | `06_web_subscriptions.sql` uygulandı; web kredi kartı ödeme akışı kullanıcı kararıyla ertelendi | ⏸️ Ertelendi |
| **TASK-139, 142–144** | **Diğer Sınav Aileleri (DHBT, MEB-AGS + ÖABT, KPSS A)** | "Çok yakında" kilidinde; v1 yayını sonrası açılacak | ⏸️ İleri Faz |
| **İleri Faz** | **Pazar 20:00 Türkiye Geneli Canlı KPSS Denemesi** | Eş zamanlı canlı deneme ve Türkiye sıralaması | ⏸️ Kullanıcı onayı bekliyor |
| **İçerik İyileştirme** | **Yayın Sonrası İçerik Bakımı** | Türkçe / Matematik / Coğrafya tam okuması (örneklemler temizdi), konu anlatımı şekillerinin sözlü açıklaması, Güncel sorularının dönemsel yenilenmesi | ⏸️ Yayın Sonrası |

---

## ✅ Canlı Veritabanı Hızlı Kontrol Özeti (2026-12-06)

| Bileşen | Canlı Durum |
|---|---|
| `17_task187_resume_and_quiz_rpc.sql` (`user_active_attempts`) | ✅ Kurulu |
| `18_task190_mock_exams.sql` (`mock_exams`) | ✅ Kurulu |
| `19_task189_sync_bundle_mistakes_guest_import.sql` (`user_mistakes`) | ✅ Kurulu |
| `20_task192_apple_oauth_tokens.sql` (`apple_oauth_tokens`) | ✅ Kurulu |
| `21_task193_ad_policy.sql` (`user_ad_state`) | ✅ Kurulu |
| `33_task209_vatandaslik_guncel_fixes.sql` (57 düzeltme) | ✅ Kurulu & Doğrulandı |
| `34_task204_ekpss_sade_activate_and_tarih.sql` (360 aktif sade) | ✅ Kurulu & Doğrulandı |
| `revoke-apple-token` Supabase Edge Function | ✅ Deploy edildi (`ACTIVE` v1, Apple secrets bekliyor) |

---

## 🧭 Kritik Yol ve Yeni Maddeler (2026-12-06 akşam)

| Madde | Kim | Not |
|---|---|---|
| Play kapalı test (14 gün) | Kullanıcı | En uzun kalem; Play Console onayı gelir gelmez başlatılmalı. Testçi sayısı (12/20) Play'den teyit edilmeli |
| Gerçek cihazda giriş, senkron, satın alma, reklam denemesi | Kullanıcı | `7031356` (Supabase başlatma düzeltmesi) sonrası bir kez doğrulanmalı |
| PRO fiyatlarını mağaza fiyatıyla karşılaştır | Kullanıcı | Ekran görüntüsünde 89/499/349 ₺ simülatör değeri |
| Eski `docs/store_listing.md` sil | Ajan | `docs/store/` tek kaynak |
| "Konu Anlatımı" kartı ilk girişte görünmeyebiliyor | Ajan (küçük) | Supabase hazır olmadan sorgulanıp boş önbelleğe alınıyor; sağlayıcı yenilenmeli |

**Bugün bitenler:** mağaza metinleri, ikon ve özellik grafiği, App Store boyutunda ekran görüntüleri, Supabase başlatma düzeltmesi (`7031356`), bölüm özetlerinde ham LaTeX düzeltmesi (`3b8a5de`).
