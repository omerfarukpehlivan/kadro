# Sınavist — Yayın Öncesi Kalan İşler Takip Listesi

> **Son güncelleme:** 2026-12-06  
> **Durum özeti:** KPSS B Grubu ve E-KPSS (tüm 9 engel grubu) kod, içerik ve canlı SQL migration'ları (`17`–`21`, `33`, `34`) tamamlandı ve doğrulandı. Aşağıdaki maddeler yayın öncesi ve sonrası kalan son kalemlerdir.

---

## 🔴 1. Yayın Öncesi Zorunlu İşler (Sırayla Bitirilecekler)

| Sıra | Görev | Başlık | Kim Yapacak? | Somut Adım / Beklenen Çıktı | İlgili Dosya | Durum |
|---:|---|---|---|---|---|---|
| 1 | **TASK-164** | **Mağaza Uyumluluk Kapısı (`app-store-audit`)** | Ajan ✅ → Kullanıcı | Kod/yapılandırma + web yasal sayfalar denetlenip düzeltildi (2026-12-06). Kalan: `sinavist.app` DNS/Vercel yayını, Play Console / App Store Connect formları ve cihaz release testi | `docs/task-board.md` | 🔄 Kod hazır, panel & yayın bekliyor |
| 2 | **TASK-208** | **KVKK m.6 Veri Sorumlusu & Hukukçu Onayı** | Kullanıcı → Ajan | `legal-config.json` içine `controllerName` ve `controllerAddress` yazılır → `node tools/legal/build_legal_texts.mjs` çalıştırılır → gizlilik/çerez/rıza metinleri hukukçuya onaylatılır | `docs/legal/legal-config.json` | 🔄 Kod hazır, veri sorumlusu & onay bekliyor |
| 3 | **TASK-188 / TASK-192** | **Apple ile Giriş Panel Ayarları & `revoke-apple-token` Deploy** | Kullanıcı + Ajan | Apple Developer + Supabase Auth Apple provider ayarları tamamlanır; `revoke-apple-token` Edge Function deploy edilip Apple gizli değişkenleri eklenir (`20` SQL canlıda kurulu, Edge Function henüz deploy değil) | `docs/apple_sign_in_setup.md` | 🔄 Kod & SQL hazır, panel/deploy bekliyor |
| 4 | **TASK-203** | **E-KPSS Uçtan Uca Elle Doğrulama** | Kullanıcı (+ Ajan destek) | Mobil ve webde E-KPSS (Genel + İşitme-1/Zihinsel) seçilip 60 soruluk deneme bitirme ve puan hesaplayıcı akışı uçtan uca elle denenir | `docs/task-board.md` | 🔄 Kod hazır, elle deneme bekliyor |
| 5 | **TASK-201** | **E-KPSS Ekran Okuyucu Cihaz Denemesi** | Kullanıcı | Fiziksel iOS (VoiceOver) / Android (TalkBack) cihazında ders, test, deneme akışı ve LaTeX Türkçe okunuşu sesli dinlenip doğrulanır; web erişilebilirlik turu tamamlanır | `docs/soru_havuzu/ekpss/ERISILEBILIRLIK.md` | 🔄 Kod & otomatik test hazır, cihaz denemesi bekliyor |
| 6 | **TASK-210** | **Kişi Eseri Notlarla Telif Benzerlik Taraması** | Kullanıcı (PDF) → Ajan | `docs/soru_kaynaklari/README.md` içindeki "Kişi eseri" işaretli PDF'ler sağlandığında soru havuzuyla metin benzerliği taranır, kopya görünen sorular yenilenir | `docs/soru_kaynaklari/README.md` | ⏳ PDF bekleniyor |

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
| `revoke-apple-token` Supabase Edge Function | ❌ Henüz deploy edilmedi (Sıra #3) |
