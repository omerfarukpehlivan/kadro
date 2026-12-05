# E-KPSS Vatandaşlık Tam Okuması & Güncel Tarih Kontrolü (TASK-209)

**Tarih:** 2026-12-06 · **Okuyan:** yapay zekâ ajanı (Antigravity/Gemini). Alan uzmanı okuması değildir.

## Kapsam
E-KPSS'ye açık (`ekpss_common` + `ekpss_lisans`), aktif, çoktan seçmeli **Vatandaşlık (278 soru)** ve **Güncel Bilgiler (236 soru)** havuzunun tamamı: **514 soru** (kök, şıklar, doğru şık harfi, açıklama, çeldirici tuzağı).

| Ders | Okunan | Düzeltilen |
|---|---:|---:|
| Vatandaşlık | 278 | 23 |
| Güncel Bilgiler | 236 | 34 |
| **Toplam** | **514** | **57** |

## Doğrulama düzeyi
- Vatandaşlık soruları 1982 Anayasası (2017 değişiklikleri dahil), TMK, TBK, HMK (m. 382–383), 657 DMK, 5253 sayılı Dernekler Kanunu ve 3071 sayılı Dilekçe Kanunu'na göre denetlendi.
- Web'de doğrulanan güncel olgular (2026 itibarıyla):
  - Türkiye UNESCO Dünya Miras Listesi: Temmuz 2025'te Sardes ve Bin Tepe Lidya Tümülüsleri'nin eklenmesiyle **22 varlık** (20 kültürel + 2 karma).
  - Türkiye UNESCO Yaratıcı Şehirler Ağı: Ekim 2025'te Kahramanmaraş'ın (Edebiyat) katılımıyla **9 şehir** (Gaziantep, Hatay, Afyonkarahisar, Kütahya, Bursa, İstanbul, Kırşehir, Şanlıurfa, Kahramanmaraş).
  - Bulgaristan'ın Euro Bölgesi'ne geçişi: **1 Ocak 2026** (21. üye).
- Migration: `docs/supabase_migrations/33_task209_vatandaslik_guncel_fixes.sql` (yalnızca `14603b84` sorusunda doğru şık `A: 7` → `C: 9` güncellenmiştir; diğer 56 soruda doğru şık harfi değişmemiştir).

## Düzeltilen Vatandaşlık Soruları (23)
| Kimlik | Konu | Sorun |
|---|---|---|
| `401ea708` | 1982 Anayasası ve Temel İlkeler | D şıkkındaki 'hiçbir şekilde' ifadesi Anayasa m. 78 istisnası nedeniyle ikinci yanlış şık oluşturuyordu |
| `68b2dfad` | 1982 Anayasası ve Temel İlkeler | DGM 2017'de değil 2004'te kaldırıldığı için iki doğru şık oluşuyordu (KHK ve Tüzük ile değiştirildi) |
| `bbd6223a` | 1982 Anayasası ve Temel İlkeler | Tuzakta normal kanunların şekil denetiminin de 10 gün olduğu (m. 148/2) atlanmıştı |
| `4a9cb67c` | İdare Hukuku | İlk paragrafta İçişleri Bakanlığı'nın CBK çıkarabildiği gibi anayasal hata ve cevap sızıntısı vardı |
| `61ccee21` | İdare Hukuku | Açıklamada 2018'de kaldırılan 'Müsteşar' makamı güncel hiyerarşi örneği olarak verilmişti |
| `cc124774` | İdare Hukuku | Soru kökünde 'Türkiyede' yazım hatası (kesme işareti eksik) |
| `0bdb970b` | Temel Hak ve Ödevler | Basımevi güvencesi ve zapt/müsadere yasağı yanlış maddeye (m. 29) atfedilmişti (doğrusu m. 28/2 ve m. 30) |
| `116b2e99` | Temel Hak ve Ödevler | Dernek kurmada en az 7 kişi şartı Anayasa'da değil 5253 sayılı Kanun ve TMK'dadır |
| `1acf1962` | Temel Hak ve Ödevler | Kökte hem TBMM (60 gün) hem idari makamlar (30 gün) birlikte sorulup iki doğru şık oluşmuştu |
| `1bd2cc97` | Temel Hak ve Ödevler | Ölçülülüğün 3 alt unsuru B-C-D'de tükendiğinden E şıkkı (hakkın özü) da ayrı ölçüt olarak ikinci doğru oluyordu |
| `59041c03` | Temel Hak ve Ödevler | Açıklamada parti kapatma yeter sayısı 'üye tamsayısının 2/3'ü (15'te 10)' yazılmış (m. 149/3: toplantıya katılanların 2/3'ü) |
| `63a0072b` | Temel Hak ve Ödevler | B şıkkında memurların grev yasağı Anayasa m. 54'e atfedilmişti (doğrusu 657 sayılı DMK m. 27) |
| `6956d326` | Temel Hak ve Ödevler | Tuzakta memurların grev yasağı Anayasa'ya atfedilmişti (657 sayılı Kanun) |
| `01cbf200` | Temel Hukuk Kavramları | Doğru şıkkın Türkçesi ('borcun yenilenmesine') soru kökünde yazılıydı |
| `1467680a` | Temel Hukuk Kavramları | Kazai rüşte görevli mahkeme HMK m. 382-383'e göre Sulh Hukuk Mahkemesi'dir (eski 'Asliye Hukuk' düzeltildi) |
| `16ae476e` | Temel Hukuk Kavramları | B şıkkındaki 'Miras sözleşmesi yapmak' da TMK m. 503 gereği tam ehliyet istediğinden iki doğru şık oluşuyordu |
| `1fc865e1` | Temel Hukuk Kavramları | Açıklamada 'sınırlı ehliyetsizlerin' yerine yanlışlıkla 'sınırlı ehliyetlilerin' yazılmıştı |
| `3d7c6035` | Temel Hukuk Kavramları | Genel müsadere 1982'den beri yasaktı; 2004 değişikliğiyle yalnızca ölüm cezası tamamen kaldırıldı |
| `41ecedb9` | Temel Hukuk Kavramları | Açıklamadaki ifade evlat edinenin altsoyuyla da mirasçılık doğacağı anlamını verip TMK m. 500 ile çelişiyordu |
| `5eaca0a1` | Temel Hukuk Kavramları | Kök TMK m. 712 (olağan zamanaşımı) yerine m. 713 (tapu tescili / olağanüstü zamanaşımı) tanımını veriyordu |
| `60c06460` | Yasama, Yürütme ve Yargı | Kökte 2017 değişikliğiyle kaldırılan 'Cumhurbaşkanının tek başına yaptığı işlemler' istisnası yürürlükteymiş gibi yer alıyordu |
| `ca559086` | Yasama, Yürütme ve Yargı | Kökte 'TBMM seçimleri devam ederken' ifadesi, açıklama/tuzakta Anayasa m. 106/2 (1 yıl veya daha az / 60. günden sonraki ilk pazar) kuralı hatalıydı |
| `d1746608` | Yasama, Yürütme ve Yargı | Açıklama ve tuzakta 'tek kanun Bütçe Kanunu' denerek kökteki Kesinhesap Kanunu ve Anayasa m. 161/8 ile çelişilmişti |

## Düzeltilen Güncel Bilgiler Soruları (34)
| Kimlik | Konu | Sorun |
|---|---|---|
| `1c53a400` | Bilim ve Teknoloji Gelişmeleri | TOMTAŞ'ı Nuri Demirağ değil 1925'te Türk Tayyare Cemiyeti ve Junkers kurmuştur |
| `3b91680f` | Bilim ve Teknoloji Gelişmeleri | İlk Türk kadın astronom Dilhan Eryurt değil A şıkkındaki Nüzhet Gökdoğan'dır |
| `62b0f0f8` | Bilim ve Teknoloji Gelişmeleri | Oktay Sinanoğlu 26 değil 28 yaşında (1963) Yale'de tam profesör olmuştur |
| `0481f47b` | Kültür, Sanat ve Edebiyat | Abdurrahim Karakoç 2024'te değil 7 Haziran 2012'de vefat etmiştir |
| `08c154a8` | Kültür, Sanat ve Edebiyat | Muharrem Ertaş Cumhurbaşkanlığı Kültür ve Sanat Büyük Ödülü (Edebiyat) almamıştır |
| `2f7f1742` | Kültür, Sanat ve Edebiyat | Kökteki 'Koret Seramik Atölyesi' adı hatalı/uydurmaydı |
| `4cd0b793` | Kültür, Sanat ve Edebiyat | 'Yaşar Ne Yaşar Ne Yaşamaz' Yaşar Kemal'in değil Aziz Nesin'in eseridir |
| `7f34c0b0` | Kültür, Sanat ve Edebiyat | Şair Evlenmesi'ni Güllü Agop sahnelememiştir (Vatan yahut Silistre) ve açıklamada 'Gediktepe' yazılmıştı (Gedikpaşa) |
| `b924b416` | Kültür, Sanat ve Edebiyat | Ali Canip Yöntem Yedi Meşaleciler değil Milli Edebiyat / Genç Kalemler kurucusudur |
| `39f8bfb2` | Önemli Günler ve Zirveler | Açıklamada ressam Bedri Baykam için 'heykeltıraş' yazılmıştı |
| `22e7b073` | Önemli Günler ve Zirveler | Mayıs 2025 TDT Budapeşte Zirvesi için eskimiş gelecek zaman kipi kullanılmıştı |
| `3f5b743f` | Önemli Günler ve Zirveler | 2025 AB Dönem Başkanlıkları için eskimiş gelecek zaman kipi kullanılmıştı |
| `63d8a52e` | Önemli Günler ve Zirveler | 2025 G20 Dönem Başkanlığı için şimdiki zaman ('hangi ülkededir?') kullanılmıştı |
| `6f22c071` | Önemli Günler ve Zirveler | 2026 AB Dönem Başkanlıkları için gelecek zaman kipi kullanılmıştı |
| `9843e4e6` | Önemli Günler ve Zirveler | 2025 Lahey / 2026 Ankara NATO Zirveleri için gelecek zaman kipi kullanılmıştı |
| `a4b93cfa` | Önemli Günler ve Zirveler | Kasım 2025 COP30 Belém Zirvesi için eskimiş gelecek zaman kipi kullanılmıştı |
| `a9f1117b` | Önemli Günler ve Zirveler | Tuzakta 2025 G7 Kanada Zirvesi için eskimiş gelecek zaman kipi vardı |
| `345dad1e` | Spor ve Olimpiyatlar | Öznur Cüre Girdi Paris 2024 altınını karma takımda Sadık Savaş ile değil kadınlar bireysel makaralı yayda kazanmıştır |
| `3efdfb63` | Spor ve Olimpiyatlar | 2026 FIFA Dünya Kupası için gelecek zaman kipi kullanılmıştı |
| `65d0b67d` | Spor ve Olimpiyatlar | Kökte 'kadınlar 47 kg' sorulup erkek şampiyon Mahmut Bozteke cevaplanmış, şıklara astrofizikçi Feryal Özel konmuştu |
| `0daff6f8` | Türkiye ve Dünya Gündemi | 2025 G20 Güney Afrika Zirvesi için eskimiş gelecek zaman kipi kullanılmıştı |
| `0f07a445` | Türkiye ve Dünya Gündemi | Hırvatistan'ın Euro giriş yılı kökte 2024 (doğrusu 2023) ve Bulgaristan'ın 1 Ocak 2026 Euro geçişi 'hazırlık' olarak eski kalmıştı |
| `13776f33` | Türkiye ve Dünya Gündemi | Tuzakta Ocak 2025'te UAD Başkanlığından istifa eden Nawaf Salam hâlâ görevde gösteriliyordu |
| `18d60eff` | Türkiye ve Dünya Gündemi | Açıklama ve tuzakta 2025 COP30 için eskimiş gelecek zaman kipi kalmıştı |
| `5eb08c67` | Türkiye ve Dünya Gündemi | Açıklamada 2025 APEC Güney Kore Zirvesi için eskimiş gelecek zaman kipi kalmıştı |
| `64b9a330` | Türkiye ve Dünya Gündemi | Kökte Pekin merkezli AIIB tarif edilip Şanghay merkezli NDB cevaplanmış ve A şıkkında ipucu bırakılmıştı |
| `6b504e37` | Türkiye ve Dünya Gündemi | Kökte 'kurucu üye' sorulmuş ama D şıkkında 2004'te sonradan katılan Sırbistan yer alıyordu |
| `926d77f5` | Türkiye ve Dünya Gündemi | Açıklama ve tuzakta 2025 Polonya AB Dönem Başkanlığı için eskimiş gelecek zaman kipi kalmıştı |
| `96c5ab15` | Türkiye ve Dünya Gündemi | Nisan-Ekim 2025 EXPO Osaka için eskimiş gelecek zaman kipi kullanılmıştı |
| `e6275e1c` | Türkiye ve Dünya Gündemi | Açıklama ve tuzakta Ocak 2025'te istifa eden Nawaf Salam hâlâ UAD Başkanı olarak sunuluyordu |
| `0c2db86b` | UNESCO Miras Listesi | Açıklamada Temmuz 2025 (Sardes ve Bin Tepe) sonrası 22'ye (20 kültürel + 2 karma) çıkan UNESCO sayısı 21 olarak kalmıştı |
| `14603b84` | UNESCO Miras Listesi | UNESCO Yaratıcı Şehir sayısı A) 7 olarak eskimişti; Şanlıurfa (2023) ve Kahramanmaraş (2025) ile C) 9 yapıldı (correctIndex 0→2) |
| `214c8f9d` | UNESCO Miras Listesi | Kahramanmaraş'ın UNESCO Yaratıcı Şehirler Ağı (Edebiyat) yılı 2023 değil Ekim 2025'tir |
| `23e80e82` | Türkiye ve Dünya Gündemi | B şıkkında 'Kahir e' boşluk/yazım hatası |
