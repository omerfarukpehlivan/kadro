# Mobil ↔ Web Eşleniklik Denetimi (2026-12-07)

> **Yöntem:** İki depoda (`kadro`, `../kadro-web`) kullanıcıya görünen metinler, ekran/menü adları ve ortak iş kuralı eşikleri kaynak koddan taranıp karşılaştırıldı. Ekranlar tek tek tıklanarak gezilmedi; yalnızca kodda görünen metinler ve akışlar incelendi. Hiçbir düzeltme yapılmadı, bu liste karar içindir.
> **Önem:** 🔴 kullanıcı platform değiştirince şaşırır · 🟠 fark var, belirgin · 🟡 küçük.
> **Yön:** M = mobil değişir · W = web değişir · İ = ikisi · K = önce senin kararın.

## A. Hedef, Onboarding, Profil

| # | Konu | Mobil | Web | Önem | Yön |
|---|---|---|---|---|---|
| A1 | Hedefi değiştirme etiketi | Profil kartı: **Hedefi Düzenle**; seçici başlığı "KPSS Sınav Hedefini Seç"; buton "Seçili Sınav Hedefini Uygula" | Profil: **Hedef Kurulumu**; sihirbaz "Adım n / 3 · Hedef Kurulumu" | 🔴 | K (öneri: ilk kurulum "Hedef Kurulumu", sonradan değiştirme "Hedefi Düzenle", iki tarafta aynı) |
| A2 | Onboarding 1. adım başlığı | "Sınav & Müfredat" | "Hedef Sınav Seçimi" | 🟠 | İ |
| A3 | Onboarding son buton/atla | "Programımı Kur ve Başla", "Rotamı Oluştur", "Hızlı Kurulum", "Şimdilik Atla" | "Kuruluyor…", bitişte "Hedef kurulumu tamamlandı…" | 🟠 | K |
| A4 | Günlük hedef | "Günlük Hedef Belirle" / "Günlük hedef" | "Günlük Soru Hedefi" (30 / 50 / 100 Soru / Gün) | 🟠 | İ (öneri: "Günlük Soru Hedefi") |
| A5 | Soru çözüm modu | "Soru Çözüm Modu": Sınav mantığıyla optik gizli çözüm / Anında doğru-yanlış | "Sınav Modu (Gerçek Simülasyon)" / "Öğrenme Modu (Anında Analiz)" | 🟠 | İ |
| A6 | Okunabilirlik ayarı | "Yüksek Okunabilirlik (E-KPSS Modu)" anahtarı | "Soru Yazı Boyutu (Punto)": Kompakt / Standart / Büyük | 🟠 | K (iki farklı özellik; biri diğer platformda yok) |
| A7 | Tema | Sistem / açık / koyu seçimi | Tema anahtarı (`theme-toggle`) | 🟡 | doğrula |
| A8 | Hatırlatıcılar | "Hatırlatıcılar" bölümü, günlük bildirim | Yok (platform farkı) | 🟡 | 🚫 platforma özgü |
| A9 | Misafir adı | "Sınavist Misafiri" | "Misafir Aday" | 🟡 | İ |
| A10 | Hukuki satırlar | "Gizlilik Politikası & KVKK", "Kullanım Koşulları & Sözleşme" | "Gizlilik & KVKK", "Kullanım Koşulları" | 🟡 | İ |
| A11 | Çıkış | "Çıkış Yap" | Kodda "Çıkış" kısa etiketi var; "Çıkış Yap" geçmiyor | 🟡 | doğrula |
| A12 | E-KPSS kilidi | Kodda **aktif** (B Grubu + E-KPSS). Sen telefonda kilitli gördün | Aktif | 🔴 | doğrula (eski APK olabilir; yeni derlemeyle tekrar bak) |

## B. Ana sayfa, Dersler, Quiz, Denemeler, Menü

| # | Konu | Mobil | Web | Önem | Yön |
|---|---|---|---|---|---|
| B1 | Ana sayfa adı | Menü "Ana Sayfa" | Menü "Panel", başlık "Çalışma Paneli" | 🔴 | K |
| B2 | Dersler | "Dersler" | "Dersler & Konular" | 🟠 | İ |
| B3 | Yanlış Defteri konumu | Alt menüde yok; ekran adı "Yanlış Defteri" | Ana menüde var; başlık "Yanlış Defteri & Çeldirici Analizi" | 🟠 | K |
| B4 | Pratik | Menü "Pratik"; harita ekranı "Harita Atölyesi" | Menü "Harita & Pratik"; başlık "Harita, Bilgi Kartları & Hız Pratiği" | 🟠 | İ |
| B5 | Puan hesaplama | "KPSS Puan Hesaplama" | Menü "Puan Hesapla" | 🟡 | İ |
| B6 | Güncel bülten | "Aylık Güncel Bilgiler Bülteni" | "Aylık Güncel Bülten" | 🟡 | İ |
| B7 | Test arşivi | "Çözülen Testler Arşivi" | "Çözülen Testler & Oturum Dökümü" | 🟡 | İ |
| B8 | Bilgi kartı adı | "Hap Bilgi Kartları" (ekran), "Bilgi Kartları" (metin) | "Bilgi Kartları" | 🟡 | İ |
| B9 | Mini oyun adları | "60 Saniyede Doğru / Yanlış", "Kavram Eşleştir"; bazı yerde "60 Saniyede Pençe", "Kavram Eşleştirme" | "60 Saniyede Pençe (D/Y)", "Kavram Eşleştirme" | 🟠 | İ (mobilin kendi içinde de tutarsız) |
| B10 | Harita adı | "Harita Atölyesi" | "Türkiye Harita Atölyesi" ve "Türkiye Harita Pratiği" karışık | 🟡 | İ |
| B11 | Çeldirici adı | "ÖSYM Çeldirici Avı" | "Çeldirici Avı" | 🟡 | İ |
| B12 | Deneme/Quiz akışı | Yarım test "Devam Et" kartı | Yarım test kartı var | ✅ | — |

## C. İstatistik, Planlayıcı, Yanlış Defteri, Pratik

| # | Konu | Mobil | Web | Önem | Yön |
|---|---|---|---|---|---|
| C1 | İstatistik adı | "İstatistik" | "İstatistik & Lig"; başlık "Performans Analitiği & Haftalık Lig" | 🟠 | İ |
| C2 | Ders ustalık ısı haritası | Var: Usta (≥%80) / Gelişiyor (≥%50) / Kritik / Başlanmadı | **Yok.** Ders başarı çubuğu renkleri ≥%75 / ≥%50 eşiğiyle | 🔴 | K (eşik 80 mi 75 mi; web'e kart eklensin mi) |
| C3 | Isı haritası kaynağı | Bilgi kartı/eşleştirme artık sayılmıyor (düzeltildi) | Mastery yalnızca test cevaplarından (kartlar yazmıyor) | ✅ | — |
| C4 | Planlayıcı adı | "Çalışma Planlayıcın" | "Çalışma Planlayıcı" | 🟡 | İ |
| C5 | Plan görevi elle kapatma | Elle işaretlenebilir (`toggleTask`) | Elle işaretlenebilir (`toggleStudyTaskAction`) | 🔴 | İ (madde 12: gerçek işe bağlanacak) |
| C6 | Bildirdiğim sorular | Liste, durum yok | Liste + sekmeler (Bekleyenler / İncelendi / Tümü) + "İncelendi İşaretle" düğmesi | 🟠 | K (kullanıcı kendi raporunu "incelendi" yapabilmeli mi?) |
| C7 | Rozetler | "Başarı Madalyaları (x/y)" bölümü | ~~Web'de görünmüyor~~ **DÜZELTME:** Web'de Profil'de "Başarı Rozetleri" var; denetimde yanlış okunmuştu | ✅ | Madde 8 ile iki platformda 22 rozetli ortak kataloğa geçildi (`docs/parity_fixtures/achievements.json`) |

## D. PRO / Paywall

| # | Konu | Mobil | Web | Önem | Yön |
|---|---|---|---|---|---|
| D1 | Plan adları | Aylık Abonelik / Yıllık Abonelik / Sınava Kadar | Aylık Plan / Yıllık Plan / Sınav Dönemi | 🔴 | K |
| D2 | Plan rozetleri | "En Çok Tercih Edilen" / "Öğrenci Dostu" | "Önerilen · %53" / "Dönem Paketi" | 🟠 | K |
| D3 | Alt açıklamalar | "İstediğin zaman iptal et", "Aylık ~41 ₺ (%53 Tasarruf)", "Hedef sınav gününe kadar tek seferlik" | "Dilediğiniz zaman iptal edebilirsiniz", "Aylık ~41 ₺ (%53 Avantaj)", "Sınav tarihine kadar tek ödeme" | 🟠 | İ |
| D4 | Fayda listesi | "Sınırsız Soru & Sıfır Reklam", "Çevrimdışı Soru & Deneme İndirme" | "Sınırsız Soru", "Tüm Cihazlarda Tek Üyelik" | 🟠 | İ |
| D5 | Fiyatlar | 89 ₺ / 499 ₺ / 349 ₺ (kod sabiti) | Aynı sabitler; gerçek mağaza fiyatı doğrulanmadı | 🔴 | madde 5 |
| D6 | Satın alma | RevenueCat (mağaza) | Web ödeme ertelendi (iyzico) | 🟡 | 🚫 platforma özgü |

## E. Ortak dil (tüm uygulama)

| # | Konu | Mobil | Web | Önem | Yön |
|---|---|---|---|---|---|
| E1 | Hitap şekli | Ağırlıkla **sen** (≈735 "sen" ekli kelime / ≈101 "siz") | **Karışık** (≈236 sen / ≈213 siz). Planlayıcı, Yanlış Defteri, İstatistik, Pratik, Onboarding başlıkları "siz" | 🔴 | K (tek dil seçilmeli) |
| E2 | Mobilde kalan "siz" | Hesap silme onayı, misafir uyarısı, bazı başlıklar "siz" | — | 🟠 | M (E1 kararına göre) |
| E3 | Bu turda yazdığım rapor metinleri | "sen" dili ("işaretlediğin") | Web'de de "sen" yazıldı; komşu başlıklar "siz" | 🟠 | E1 kararına göre |

## Kararlar
- **A1:** Her yerde "Hedefi Düzenle" (sihirbaz başlığı "Hedef Kurulumu" kalır) — ✅ web uygulandı, mobil zaten öyleydi.
- **B1:** "Ana Sayfa" — ✅ web menü, başlıklar ve "Ana Sayfaya Dön/Git" düğmeleri güncellendi.
- **D1/D2/D3:** Web adları ve alt metinleri (Aylık Plan / Yıllık Plan / Sınav Dönemi; rozet "Dönem Paketi") — ✅ mobil + hukuki kaynak metin ("Sınav Dönemi" paketi) güncellendi.
- **B9:** "Kavram Eşleştirme" + "60 Saniyede Doğru / Yanlış" — ✅ iki platform.
- **E1 (2026-12-07):** Tek hitap dili **"siz"**. ✅ Mobil ve web kullanıcıya görünen metinler çevrildi (komut düğmeleri "Giriş Yap", "Git", "Geç", "Dön" gibi kısa eylem etiketleri ve mağaza/marka sloganı "Sınavın uzmanı ol." olduğu gibi bırakıldı; soru/ders içerik verisi, kod yorumları ve log metinleri kapsam dışı).

## Madde 6 karar turu (2026-12-07)
- **C2:** Web'e "Ders Ustalık Isı Haritası" kartı eklendi; Usta ≥%80 / Gelişiyor ≥%50 / Kritik; ders çubuk rengi %75 yerine %80 (ortak fixture `lesson_mastery.json`). ✅
- **A6:** Soru yazı boyutu iki platformda Kompakt / Standart / Büyük; Büyük = Yüksek Okunabilirlik. Mobilde anahtar yerine seçici. ✅ Soru yazı boyutu ve varsayılan çözüm modu hesapta (`user_metadata`) saklanır; mobil ve web aynı anahtarları (`quiz_font_size`, `default_quiz_mode`) okur/yazar. Tema cihaz/tarayıcı bazlı kalır (bilerek).
- **C6:** Web'den "İncelendi İşaretle" düğmesi kaldırıldı (kullanıcı kendi raporunu kapatamaz; veritabanı kuralı zaten izin vermiyordu); durum iki platformda salt okunur rozet. ✅
- **D4:** PRO faydaları ortak 5 madde + mobilde ek "Çevrimdışı indirme". ✅

## Önerilen sıra
1. ~~**E1** tek hitap dili kararı~~ → "siz" seçildi; toplu çeviri bekliyor.
2. **A1, B1, D1, D2** kullanıcı platform değiştirince en çok fark edilen adlar.
3. **C2, C7** ısı haritası ve rozet: web'e eklenmesi/eşik kararı.
4. **C5** madde 12 ile birlikte.
5. Kalan küçük ad farkları toplu temizlik.

## Denetimde kapsanmayanlar
Quiz sonuç ekranı ayrıntıları, deneme listesi filtreleri, bildirim izinleri akışı, erişilebilirlik etiketleri ve tüm hata mesajları satır satır karşılaştırılmadı.
