# TASK-204 — E-KPSS İşitme-1 ve Zihinsel Sade Havuz Okuması & Tarih Güçlendirme

- **Tarih:** 2026-12-06
- **Kapsam:** Pasif 300 sade sorunun tamamı (`03`–`25`, 23 dosya) okundu; Tarih için 40 yeni sade soru eklendi; 360 sade sorunun tamamını aktif eden migration hazırlandı (`docs/supabase_migrations/34_task204_ekpss_sade_activate_and_tarih.sql`).
- **Derleyici doğrulaması:** `node tools/ekpss/compile_questions.mjs --check` ve `node --test tools/ekpss/compile_questions.test.mjs` → 400 soru (40 standart + 360 sade), 0 hata, 10/10 test geçti, tüm dosyalarda doğru şık dağılımı tam %20.

## 1. Pasif 300 Sade Soru Okuması Özeti

| Alan | Dosyalar | Okunan | Düzeltilen |
|---|---|---:|---:|
| Tarih (İnkılap & Kurtuluş) | `03`–`04` | 50 | 0 |
| Vatandaşlık | `05`–`07` | 30 | 2 |
| Coğrafya | `08`–`10` | 30 | 1 |
| Güncel Bilgiler | `11`–`13` | 30 | 0 |
| Türkçe | `14`–`19` | 80 | 7 |
| Matematik & Geometri | `20`–`25` | 80 | 5 |
| **Toplam** | **23 dosya** | **300** | **15** |

### Düzeltilen 15 Soru

| Kimlik | Dosya | Bulgu ve Düzeltme |
|---|---|---|
| `ekpss-thk-sd-001` | `05_vatandaslik_temel_hukuk_kavramlari_sade.md` | 2017'de kaldırılan `Tüzük` çeldiricisi `Yönerge` ile değiştirildi. |
| `ekpss-idr-sd-002` | `07_vatandaslik_idare_hukuku_sade.md` | 5442 m.27 gereği kaymakam ilçede devleti temsil etmez (vali eder); kök `"İlçenin en büyük yönetim amiri kimdir?"` olarak düzeltildi. |
| `ekpss-ysi-sd-008` | `08_cografya_yer_sekilleri_ve_iklim_sade.md` | TDK yazımı: `doğu batı` → `doğu-batı`. |
| `ekpss-sza-sd-010` | `14_turkce_sozcukte_anlam_sade.md` | TDK bitişik yazım hatası (`Ağır başlı`) giderildi; C şıkkı `"Ağır bir görev üstlendi."` yapıldı. |
| `ekpss-cma-sd-004` | `15_turkce_cumlede_anlam_sade.md` | Hayıflanma örneği (`gelmediği için`) pişmanlık örneğine (`geç yatmasaydım`) çevrildi. |
| `ekpss-cma-sd-008` | `15_turkce_cumlede_anlam_sade.md` | TDK yazımı: `Şikayet` → `Şikâyet`. |
| `ekpss-cma-sd-013` | `15_turkce_cumlede_anlam_sade.md` | Tuzakta TDK yazımı: `şikayet` → `şikâyet`. |
| `ekpss-cma-sd-015` | `15_turkce_cumlede_anlam_sade.md` | Tuzakta TDK yazımı: `şikayet` → `şikâyet`. |
| `ekpss-pay-sd-010` | `16_turkce_paragrafta_anlam_ve_yapi_sade.md` | TDK yazımı: `rüzgar` / `Rüzgarın` → `rüzgâr` / `Rüzgârın`. |
| `ekpss-nkt-sd-004` | `18_turkce_noktalama_isaretleri_sade.md` | Açıklamada `eşya adları` → `meyve adları`. |
| `ekpss-tks-sd-018` | `20_matematik_temel_kavramlar_sade.md` | Açıklamada `Bundan küçük sayılar üç basamaklıdır` ifadesi `Bir önceki sayı olan 999 üç basamaklıdır` olarak düzeltildi. |
| `ekpss-bbk-sd-010` | `21_matematik_bolme_bolunebilme_sade.md` | 48 şıkkıyla muğlaklığı gidermek için köke `en az` eklendi. |
| `ekpss-ras-sd-006` | `22_matematik_rasyonel_ve_ondalik_sade.md` | Tuzakta aşırı genelleme (`Çarpmada sayı büyümelidir`) → `10 ile çarpınca sayı büyür`. |
| `ekpss-yih-sd-008` | `24_matematik_problemler_sade.md` | Tuzakta aritmetik hata (`190` kalan para değil, `200 - 10` hatasıdır) düzeltildi. |
| `ekpss-oro-sd-002` | `25_matematik_carpanlar_ve_oran_oranti_sade.md` | Tuzakta anlatım bozukluğu (`Oran korunmak için` → `Oranı korumak için`) giderildi. |

## 2. Yeni Eklenen 40 Sade Tarih Sorusu

- `02_tarih_turk_kultur_ve_medeniyetleri_sade.md`: `ekpss-tkm-sd-021`..`030` (+10 soru; toplam 30, A–E 6/6/6/6/6)
- `03_tarih_ataturk_ilke_ve_inkilaplari_sade.md`: `ekpss-aii-sd-031`..`050` (+20 soru; toplam 50, A–E 10/10/10/10/10)
- `04_tarih_kurtulus_savasi_hazirlik_ve_cepheler_sade.md`: `ekpss-ksv-sd-021`..`030` (+10 soru; toplam 30, A–E 6/6/6/6/6)

## 3. İşitme-1 & Zihinsel Havuz Yeterliliği (Migration 34 Sonrası)

| Ders | Deneme Kotası | 10 Deneme Hedefi | Ortak (`NULL`) | Aktif Sade | Toplam | Tekrarsız Deneme |
|---|---:|---:|---:|---:|---:|---:|
| Türkçe | 15 | 150 | 319 | 80 | **399** | 26,6 ✅ |
| Matematik & Geometri | 15 | 150 | 309 | 80 | **389** | 25,9 ✅ |
| Tarih | 13 (10 İnk. + 3 Kültür) | 130 (100 + 30) | 21 | 110 (80 + 30) | **131** (101 + 30) | 10,0 ✅ |
| Güncel Bilgiler | 6 | 60 | 140 | 30 | **170** | 28,3 ✅ |
| Vatandaşlık | 6 | 60 | 92 | 30 | **122** | 20,3 ✅ |
| Coğrafya | 5 | 50 | 57 | 30 | **87** | 17,4 ✅ |
| **Toplam** | **60** | **600** | **938** | **360** | **1.298** | **≥ 10 ✅** |
