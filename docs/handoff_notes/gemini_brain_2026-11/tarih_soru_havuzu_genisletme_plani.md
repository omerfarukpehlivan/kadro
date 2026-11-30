# 📜 KPSS Tarih Soru Havuzu Derinleştirme & Büyütme Yol Haritası

Bu plan, **Kadro** uygulamasının KPSS Lisans Tarih branşında mevcut **280 soruluk (her ünitede 4 test)** temel havuzu, masaüstündeki 14 PDF kaynak ve genişletilmiş ÖSYM kazanımları doğrultusunda **maksimum soru kapasitesine** ulaştırmak amacıyla hazırlanmıştır.

---

## 🎯 Mimari & Metodoloji Kuralları

1. **10'ar Soruluk Test Bütünlüğü:** Her ekleme tam 10'un katı olacak (10, 20, 30, 40 yeni soru). Böylece her eklenen paket doğrudan yeni bir numaralı test (`Test 5`, `Test 6`, `Test 7` ...) olarak kullanıcıya sunulacak.
2. **Pedagojik Zorluk Dengesi:**
   - Test 1 - 2: Temel / Kolay
   - Test 3 - 4: Orta / Kavrama
   - Test 5 - 7: Pekiştirme / ÖSYM Tipi Öncüllü
   - Test 8 - 10: İleri Düzey / "ÖSYM Çeldirici Tuzağı" (UWorld Modeli) Odaklı Usta Testler
3. **Şema & Doğrulama:** Doğrudan `docs/soru_havuzu/tarih/` altında `.sql` ek dosyaları üretilecek (`tools/validate_sql.py` ile tırnak ve JSON doğrulaması yapılacak).

---

## 📊 Konu Bazlı Hedef Soru Tablosu

| No | Resmi Ünite Adı | Mevcut (Test 1-4) | Hedeflenen Ek Soru | Toplam Hedef (Test Sayısı) | Öncelik / Odak Alanları |
|:---|:---|:---:|:---:|:---:|:---|
| **Ünite 1** | **İslamiyet Öncesi Türk Tarihi** | 40 | +40 Soru | **80 Soru (8 Test)** | Hazar-Musevilik, İtil Bulgarları-İslamiyet, Peçenek/Kuman Bizans ordusu, Orhun Yazıtları analiz, Sanat ve Kurgan buluntuları |
| **Ünite 2** | **İlk Türk-İslam Devletleri** | 40 | +40 Soru | **80 Soru (8 Test)** | Gazneliler, Karahanlılar, BSD savaşları (Dandanakan, Pasinler, Malazgirt), ASD teşkilatı, Ahilik, Beylikler dönemi mimari eserler |
| **Ünite 3** | **Osmanlı Kültür ve Uygarlığı** | 40 | +60 Soru | **100 Soru (10 Test)** | *En çok soru çıkan alan (ÖSYM her yıl 3-4 soru sorar).* Divan üyeleri, Taşra teşkilatı, Tımar/İltizam, Lonca, Sanat/Minyatür/Hattatlar, Ordu teşkilatı |
| **Ünite 4** | **Osmanlı Dağılma Dönemi** | 40 | +40 Soru | **80 Soru (8 Test)** | Tanzimat, Islahat, I. ve II. Meşrutiyet, Fikir akımları, Düyun-ı Umumiye, Trablusgarp ve Balkan Savaşları detayları |
| **Ünite 5** | **Kurtuluş Savaşı Hazırlık ve Cepheler** | 40 | +40 Soru | **80 Soru (8 Test)** | Genelgeler/Kongreler kronolojisi, I. TBMM yasaları, Doğu/Güney cepheleri, Batı cephesi savaşları ve antlaşmalar (Moskova, Ankara, Mudanya, Lozan) |
| **Ünite 6** | **Atatürk İlke ve İnkılapları** | 40 | +40 Soru | **80 Soru (8 Test)** | İnkılapların ilkelerle birebir eşleşmesi, Atatürk dönemi iktisat politikaları/fabrikalar, Çok partili hayat denemeleri, Türk Dış Politikası (Montrö, Sadabad, Hatay) |
| **Ünite 7** | **Çağdaş Türk ve Dünya Tarihi** | 40 | +40 Soru | **80 Soru (8 Test)** | Basmacı Hareketi detayları, II. Dünya Savaşı konferansları, Soğuk Savaş doktrinleri, Yumuşama çatışmaları, Kıbrıs ve Türk Cumhuriyetleri |
| **GENEL** | **KPSS Tarih Toplamı** | **280 Soru** | **+300 Soru** | **580 Soru (58 Test)** | **Eksiksiz KPSS Genel Kültür Tarih Kütüphanesi** |

---

## 📋 Uygulama Görev Listesi (Adım Adım İlerleme)

- [x] **TASK-T1:** `İslamiyet Öncesi Türk Tarihi` — +40 yeni soru (Test 5, 6, 7, 8) hazırlanması ve SQL üretimi (Tamamlandı: `01_islamiyet_oncesi_turk_tarihi_ek.sql`)
- [x] **TASK-T2:** `İlk Türk-İslam Devletleri` — +40 yeni soru (Test 5, 6, 7, 8) hazırlanması ve SQL üretimi (Tamamlandı: `02_ilk_turk_islam_devletleri_ek.sql`)
- [x] **TASK-T3:** `Osmanlı Kültür ve Uygarlığı` — +60 yeni soru (Test 5, 6, 7, 8, 9, 10) hazırlanması ve SQL üretimi (Tamamlandı: `03_osmanli_kultur_ve_uygarligi_ek.sql`)
- [x] **TASK-T4:** `Osmanlı Dağılma Dönemi` — +40 yeni soru (Test 5, 6, 7, 8) hazırlanması ve SQL üretimi (Tamamlandı: `04_osmanli_dagilma_donemi_ek.sql`)
- [x] **TASK-T5:** `Kurtuluş Savaşı Hazırlık ve Cepheler` — +40 yeni soru (Test 5, 6, 7, 8) hazırlanması ve SQL üretimi (Tamamlandı: `05_kurtulus_savasi_hazirlik_ve_cepheler_ek.sql`)
- [x] **TASK-T6:** `Atatürk İlke ve İnkılapları` — +40 yeni soru (Test 5, 6, 7, 8) hazırlanması ve SQL üretimi (Tamamlandı: `06_ataturk_ilke_ve_inkilaplari_ek.sql`)
- [x] **TASK-T7:** `Çağdaş Türk ve Dünya Tarihi` — +40 yeni soru (Test 5, 6, 7, 8) hazırlanması ve SQL üretimi (Tamamlandı: `07_cagdas_turk_ve_dunya_tarihi_ek.sql`)
- [x] **TASK-T8:** `tools/validate_sql.py` ile tüm yeni dosyaların tırnak, JSON ve zorluk seviyelerinin test edilmesi (Tamamlandı: 580/580 Soru %100 Hatasız)
