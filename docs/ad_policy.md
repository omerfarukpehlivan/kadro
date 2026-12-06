# 📺 Sınavist Reklam Politikası — Kademeli Reklam Yükü (Mobil ↔ Web Ortak)

> **Durum:** Taslak v1 · 2026-12-05 · **Kapsam:** Mobil (`kadro`, Flutter) + Web (`kadro-web`, Next.js)
> **Tek kaynak:** Reklam sıklığı, zamanlaması ve reklamla kazanılan soru hakkı kuralları yalnızca bu dosyada tanımlanır. Sayısal değerler yayında `app_config.ad_policy` (Supabase) ile ayarlanır; varsayılanları bu dosyadaki §10.1 JSON'udur.
> **Uygulama görevi:** `docs/task-board.md` → `TASK-193` (⏳ Planlandı · 📱 ❌ · 🌐 ❌).

---

## 1. Özet

| Kullanıcının durumu | Reklam deneyimi |
|---|---|
| **İlk 3 aktif gün (Balayı)** | **Hiç reklam yok.** Günlük 30 soru bitince **reklamsız "Hoş geldin hediyesi" +20 soru** (günde 1 kez). |
| **4.–10. aktif gün (Alışma)** | Yalnızca kullanıcının **kendi seçtiği** ödüllü reklam: kota bitince "Kısa reklam izle, +20 soru" (günde en çok 5). |
| **11. aktif gün ve 14. takvim günü sonrası (Düzenli)** | Ödüllü reklam + *(açılırsa)* test sonucundan çıkarken **günde en çok 2 geçiş reklamı**. |
| **25. aktif gün ve 30. takvim günü sonrası (Olgun)** | Ödüllü reklam + *(açılırsa)* **günde en çok 4 geçiş reklamı**. |
| **Sınavist PRO** | **Hiçbir zaman reklam yok.** |

**Hiçbir fazda:** soru çözerken, test sonucu görülmeden önce, uygulama açılışında/kapanışında, deneme sınavında reklam gösterilmez. Banner, uygulama açılış reklamı (*app open*) ve yerel (*native*) reklam kullanılmaz.

Geçiş reklamları yayında **kapalı başlar** (`interstitials_enabled: false`). Elde tutma (retention) ölçümü oturduktan sonra kontrollü deneyle açılır (§13).

---

## 2. Neden Kademeli? (Sektörde Oturmuş Yaklaşım)

Mobil oyun ve uygulama sektöründe yeni kullanıcıyı kaçırmamak için kullanılan yöntemlerin ortak noktaları:

1. **İlk deneyim reklamsızdır (FTUE — First Time User Experience).** Kullanıcı ürünün değerini görmeden reklamla karşılaşırsa ilk gün kaybı (D1 churn) artar. Unity/ironSource verisine göre ilk geçiş reklamını geciktiren oyunlarda elde tutma ve kullanıcı başı gelir daha iyi çıkıyor; casual/midcore türlerde ilk geçiş reklamı için **en az iki hafta beklenmesi** öneriliyor.
2. **Takvim süresi + etkileşim birlikte kapı olur.** Yalnızca "kaç gün geçti" değil, "kaç gün gerçekten kullandı" da ölçülür. Seyrek gelen kullanıcı hâlâ "yeni" sayılır.
3. **Reklamlar arası bekleme süresi (cooldown) ve günlük tavan** konur; sıklık zamanla artar ama tavanı vardır.
4. **Ödüllü reklam en az rahatsız eden biçimdir**, çünkü kullanıcı kendisi seçer. Google Play'in reklam politikası da kullanıcının kendi seçtiği ödüllü reklamları kesintiye uğratan reklam saymaz.
5. **Ödeme yapan kullanıcıya reklam gösterilmez.** Kaybedilen gelir, kullanıcıyı kaybetmenin maliyetinden düşüktür.
6. **Sayıları kendi verin belirler.** Eşikler kohort verisiyle A/B testinde ayarlanır. Tek bir evrensel rakam yoktur.

**Bizim bağlamımız:** KPSS adayı aylarca, çoğu zaman her gün çalışır. Bu yüzden kullanıcı ömrü uzundur ve ilk haftalarda kaybedilen az miktardaki reklam geliri, elde tutmadaki küçük bir artışla bile geri gelir. Öte yandan uygulama **odak gerektiren bir çalışma aracıdır**. Bu nedenle oyunlardan daha temkinli davranırız: soru çözümü hiçbir koşulda bölünmez.

---

## 3. Değişmez İlkeler

1. **Soru çözümü kutsaldır.** Soru ekranında, test sürerken ve test sonucu görülmeden önce hiçbir reklam gösterilmez.
2. **Önce değer, sonra reklam.** Kullanıcı ilk günlerinde ürünün değerini reklamsız yaşar.
3. **Seçim kullanıcının.** Ödüllü reklam her zaman isteğe bağlıdır. Geçiş reklamı yalnızca doğal bir molada (test sonucundan çıkarken) gösterilir.
4. **Az reklam her zaman serbest, fazla reklam asla.** Ortak karar fonksiyonu (§11) bir üst sınır verir. Platform envanter yokluğu, rıza yokluğu veya teknik kısıt nedeniyle daha az reklam gösterebilir ama izin verilenden fazlasını gösteremez.
5. **Tek hesap, tek reklam durumu.** Faz ve sayaçlar Supabase'de tutulur. Telefonda 2 geçiş reklamı gören kullanıcı, aynı gün webde sıfırdan başlamaz.
6. **Ödül sunucuda verilir.** Ek soru hakkını istemci kendi yazmaz; RPC sınırları kontrol ederek tanımlar (§10.3).
7. **Şeffaflık.** Balayı bittiğinde kullanıcıya bir kez nazikçe açıklanır (§6.3). Reklamlar her zaman "Reklam" olarak anlaşılır.
8. **Ayarlanabilirlik.** Tüm eşikler `app_config.ad_policy` üzerinden sürüm çıkarmadan değişir. `enabled: false` tüm reklamları kapatan acil durum anahtarıdır.

---

## 4. Terimler ve Ölçüler

| Terim | Tanım |
|---|---|
| **Türkiye günü** | `Europe/Istanbul` saat dilimine göre takvim günü (`YYYY-MM-DD`). Mevcut günlük kota ve seri kurallarıyla aynı. Tüm günlük sayaçlar bu günle sıfırlanır. |
| **Aktif gün** | En az 1 soruya cevap verilen Türkiye günü. Konu anlatımı okumak, kontrol soruları ve uygulamayı açmak tek başına aktif gün yapmaz. |
| **`activeDays`** | Toplam aktif gün sayısı (bugün, soru çözüldüyse dahil). İlk soru çözüldüğü gün `1` olur. |
| **`tenureDays`** | `bugün − firstActiveDate` (gün). İlk aktif gün `0`. |
| **Ödüllü reklam (rewarded)** | Kullanıcının "Kısa reklam izle" diyerek başlattığı, izlenince +20 soru veren tam ekran reklam. |
| **Geçiş reklamı (interstitial)** | Kullanıcı test sonucu ekranından çıkarken araya giren, kapatılabilir tam ekran reklam. |
| **Hoş geldin hediyesi** | Balayı fazında, kota bitince reklamsız verilen +20 soru (günde 1). |
| **Doğal mola** | Bir içerik bölümünün bittiği an. Bizde yalnızca **test sonuç ekranından çıkış** doğal mola sayılır. |
| **Test türleri** | `topic_test` (konu testi), `mistake_review` (yanlış defteri testi), `branch_mock` (branş denemesi), `mock_exam` (120 soruluk sabit deneme sınavı), `lesson_check` (konu anlatımı kontrol soruları). |

---

## 5. Kullanıcı Yaşam Döngüsü Fazları

Faz, her karar anında `activeDays` ve `tenureDays` değerlerinden yeniden hesaplanır. Ayrıca saklanmaz.

| Faz | Koşul | Hoş geldin hediyesi | Ödüllü reklam | Geçiş reklamı (tavan / en kısa ara / her N testte bir) | Kullanıcı algısı |
|---|---|---|---|---|---|
| `pro` | PRO abonelik (deneme süresi dahil) aktif | — | Yok | Yok | Reklamsız |
| `honeymoon` — **Balayı** | `activeDays ≤ 3` | ✅ +20, günde 1 | Yalnızca hediye kullanıldıktan sonra, isteğe bağlı | **Yok** | "Bu uygulama reklamsız" |
| `warmup` — **Alışma** | `activeDays 4–10` **veya** `tenureDays < 14` | — | ✅ +20, günde en çok 5 | **Yok** | "Reklam yalnızca ben istersem" |
| `regular` — **Düzenli** | `activeDays ≥ 11` **ve** `tenureDays ≥ 14` | — | ✅ | 2 / 20 dk / her 3 testte | "Ara sıra kısa bir reklam" |
| `mature` — **Olgun** | `activeDays ≥ 25` **ve** `tenureDays ≥ 30` | — | ✅ | 4 / 10 dk / her 2 testte | Standart ücretsiz deneyim |

> **Not:** Balayındaki ödüllü reklam bir **emniyet supabıdır**: Yalnızca günde 50 sorudan fazla çözmek isteyen çok istekli kullanıcı görür ve onu da kendisi seçer. Ortalama kullanıcı balayında hiç reklam görmez.

### 5.1 Örnek yolculuk: her gün çalışan bir aday

| Takvim günü | `activeDays` | Faz | Ne yaşar? |
|---|---|---|---|
| 1–3 | 1–3 | Balayı | Sıfır reklam. 30 soru bitince tek dokunuşla reklamsız +20. |
| 4 | 4 | Alışma | Kota ilk bittiğinde bir kez "Hoş geldin dönemin bitti" kartı. Ardından isteğe bağlı ödüllü reklam veya PRO. |
| 5–14 | 5–14 | Alışma | Yalnızca kendi seçtiği ödüllü reklam. `tenureDays < 14` olduğu için geçiş reklamı yok. |
| 15–30 | 15–30 | Düzenli | *(Açıksa)* günün ilk testi hariç, her 3 testte bir, en az 20 dk arayla, günde en çok 2 geçiş reklamı. |
| 31+ | 31+ | Olgun | *(Açıksa)* her 2 testte bir, en az 10 dk arayla, günde en çok 4 geçiş reklamı. |

Haftada 2 gün çalışan biri ise yaklaşık 2. haftanın sonuna kadar balayında, 6. haftaya kadar alışma fazında, 13. haftaya kadar düzenli fazda kalır. Seyrek gelen kullanıcı, kendi seçmediği bir reklamla çok geç karşılaşır.

---

## 6. Günlük Soru Kotası ve Kota Bitince Akış

### 6.1 Kota kuralları

- **Temel ücretsiz kota:** Türkiye günü başına `30` soru (mevcut kural, değişmez).
- **Ödüllü reklam:** Her izleme `+20` soru. Günde en çok `5` kez (her fazda aynı).
- **Hoş geldin hediyesi:** Yalnızca balayında, günde `1` kez `+20` soru, reklamsız.
- **Günlük üst sınırlar:** Balayında `30 + 20 + 5×20 = 150`. Diğer fazlarda `30 + 5×20 = 130`.
- **Kotaya sayılmayanlar:** Konu anlatımı kontrol soruları (`lesson_check`, mevcut kural).
- Ek hak yalnızca **o Türkiye günü** için geçerlidir. Ertesi gün limit tekrar `30` olur.

### 6.2 Kota bitince gösterilen ekran

```mermaid
flowchart TD
  A[Kullanıcı kotayı doldurdu] --> B{PRO mu?}
  B -- Evet --> Z[Devam eder, ekran yok]
  B -- Hayır --> C{Faz = Balayı ve bugün hediye alınmadı mı?}
  C -- Evet --> D["Hoş geldin hediyesi: +20 soru (reklamsız)<br/>+ PRO kartı ikincil"]
  C -- Hayır --> E{Bugün ödüllü hak kaldı mı? ve reklam açık mı?}
  E -- Evet --> F["Kısa reklam izle (+20 soru)<br/>+ PRO kartı + Yarın 30 yeni soru"]
  E -- Hayır --> G["PRO'ya geç<br/>+ Yarın 30 yeni soru seni bekliyor"]
  F -- Reklam yüklenemedi / desteklenmiyor --> G2["Şu an reklam bulunamadı, birazdan tekrar dene<br/>+ PRO + yarın"]
```

`quotaOffer` (§11) değeri ekranı belirler:

| `quotaOffer` | Birincil eylem | İkincil | Metin önerisi |
|---|---|---|---|
| `welcome_gift` | "Hediyeni al: +20 soru" | PRO kartı | "Yeni başladığın için bugünlük hediyemiz: 20 soru daha, reklamsız." |
| `rewarded` | "Kısa reklam izle (+20 soru)" | PRO kartı, "Yarın devam et" | "Bugünkü 30 ücretsiz sorunu bitirdin. Kısa bir reklamla 20 soru daha çözebilirsin." Kalan hak: "Bugün 3 hakkın kaldı". |
| `pro_only` | "Sınavist PRO'ya geç" | "Yarın devam et" | "Bugünlük ücretsiz hakların bitti. Yarın 30 yeni soru seni bekliyor." |

### 6.3 Balayı bitiş bildirimi (tek seferlik)

`warmup` fazında kota **ilk kez** bittiğinde, ödüllü reklam teklifinin üstünde bir kez şu kart gösterilir: *"Hoş geldin dönemin bitti. Sınavist'i ücretsiz kullanmaya devam etmek için kota dolunca kısa bir reklam izleyebilir ya da PRO ile reklamsız çalışabilirsin."* Bu bayrak (`warmupNoticeSeen`) bir UX ayrıntısıdır ve cihazda yerel tutulması yeterlidir.

### 6.4 Ödüllü reklam başarısızlık kuralları

| Durum | Davranış | Günlük sayaca yazılır mı? |
|---|---|---|
| Reklam izlendi, ödül olayı geldi | +20 tanımlanır | Evet |
| Kullanıcı reklamı yarıda kapattı | Ödül yok, buton tekrar aktif | Hayır |
| Kullanıcı dokundu ama reklam **gösterilemedi** (`failedToShow`) | Kullanıcı mağdur edilmez, +20 tanımlanır (mevcut davranış) | Evet |
| Reklam yüklenmemiş / envanter yok / platform desteklemiyor | Buton pasif: "Şu an reklam bulunamadı". Hak verilmez. | Hayır |
| Rıza yok (UMP `canRequestAds = false`) | Ödüllü teklif gizlenir, `pro_only` ekranı gösterilir | — |

---

## 7. Geçiş Reklamı (Interstitial) Kuralları

> Yayında **kapalı başlar.** §13'teki deneyle ve elde tutma koruma eşikleriyle açılır.

### 7.1 İzin verilen tek yer

**Test sonuç ekranından çıkış:** Kullanıcı `topic_test`, `mistake_review` veya `branch_mock` sonucunu **gördükten sonra** "Kapat / Listeye dön / Devam" eylemine bastığında, gezinme gerçekleşmeden önce gösterilir. Reklam kapanınca kullanıcı gitmek istediği ekrana gider.

### 7.2 Yasak yerler (hiçbir fazda)

- Soru ekranı ve test süresince (sorular arası geçişler dahil)
- Test bitip **sonuç gösterilmeden önce**
- `mock_exam` (120 soruluk deneme sınavı): ne başında ne sonunda. Aday 130 dakika emek verdi.
- `lesson_check`, konu anlatımı okuma, bilgi kartları, haritalar, mini oyunlar
- Uygulama açılışı, splash, uygulamadan çıkış, arka plandan dönüş
- Onboarding, paywall, ayarlar, hesap ve ödeme ekranları
- Bildirime veya derin bağlantıya (deep link) dokunarak açılan ilk ekran
- Ödüllü reklam az önce izlendiyse (bkz. kural 11)

### 7.3 Karar sırası

Kurallar sırayla değerlendirilir. İlk takılan kural reklamı engeller ve `reason` kodu döner (test ve hata ayıklama için).

| # | Kural | Engel kodu |
|---|---|---|
| 1 | PRO ise | `pro` |
| 2 | `enabled` veya `interstitials_enabled` kapalı | `disabled` |
| 3 | Kullanıcının deney kovası (`bucket`) ≥ `interstitial_rollout_percent` | `rollout` |
| 4 | Faz `honeymoon` veya `warmup` | `phase` |
| 5 | Uzun aradan dönüş penceresi (§8.1) | `winback` |
| 6 | PRO bitişinin ilk 7 günü (§8.2) | `pro_grace` |
| 7 | Son test türü izinli değil (`mock_exam`, `lesson_check` veya test yok) | `placement` |
| 8 | Testte cevaplanan soru < `10` | `short_quiz` |
| 9 | Günün ilk testi (`quizzesToday ≤ 1`) | `first_quiz_of_day` |
| 10 | Başarı oranı `doğru / cevaplanan < 0,40` (zor geçen testten sonra ceza gibi hissettirmesin) | `tough_result` |
| 11 | Son ödüllü reklamın üzerinden `30` dk geçmedi | `rewarded_cooldown` |
| 12 | Bugünkü geçiş reklamı sayısı ≥ faz tavanı | `daily_cap` |
| 13 | Son geçiş reklamından bu yana faz aralığı (`20`/`10` dk) dolmadı | `cooldown` |
| 14 | Son geçiş reklamından bu yana tamamlanan uygun test sayısı < `N` (`3`/`2`) | `every_n` |
| — | Hiçbiri takılmadı | `show = true` |

**Sayaç güncellemesi:**
- İzinli türde (`topic_test`, `mistake_review`, `branch_mock`) ve en az `10` cevaplı her tamamlanan test `quizzesSinceLastInterstitial` değerini `+1` artırır. Bu artış karar verilmeden önce yapılır, yani şu anki test de sayılır.
- Reklam **gerçekten gösterildiğinde** (impression): `interstitialsToday +1`, `lastInterstitialAt = şimdi`, `quizzesSinceLastInterstitial = 0`.
- Karar `show = true` dese de reklam yüklenmemişse gösterilmez ve sayaçlar değişmez (ilke 4).

### 7.4 Sunum kuralları

- Reklam her zaman kapatılabilir olmalı. Google Play, 15 saniyeden sonra kapatılamayan tam ekran reklamı yasaklar. Bu yüzden AdMob geçiş reklamı biriminde reklam türü önce yalnızca **görsel (statik)** olarak açılır; video türü ancak §13 deneyiyle ve ayrı ölçülerek eklenir.
- Geçiş reklamı yalnızca `regular`/`mature` fazında önceden yüklenir (gereksiz veri tüketimini önler).
- Reklam kapanınca sonuç verileri kaybolmaz. Kullanıcı gitmek istediği ekrana gider.

---

## 8. Özel Durumlar

### 8.1 Uzun aradan dönen kullanıcı (Win-back)
- Arada **en az 7 tam pasif gün** varsa (`bugün − sonAktifGün ≥ 8`), dönüş günü `lapseReturnDate` olarak kaydedilir.
- `bugün − lapseReturnDate < 2` (dönüş günü ve ertesi gün) olduğu sürece **geçiş reklamı gösterilmez**. Ödüllü reklam normal çalışır.
- Balayı **yeniden açılmaz** ve hoş geldin hediyesi geri gelmez (kötüye kullanım önlemi).

### 8.2 PRO'dan ücretsize düşen kullanıcı
- PRO bitişinden (`proExpiredDate`) sonraki **7 gün** geçiş reklamı gösterilmez. Tekrar abone olma ihtimali yüksek olan bu kullanıcıyı reklamla itmeyiz.
- Faz yine `activeDays`/`tenureDays` ile hesaplanır (PRO günleri aktif gün sayılır).

### 8.3 Misafir (oturumsuz) kullanıcı
- Reklam durumu cihazda yerel tutulur (mobil `LocalStorageService`, web `localStorage`).
- Misafir verisi hesaba aktarılırken (TASK-189 misafir aktarımı) birleştirme kuralı: `activeDays = max(hesap, misafir)`, `firstActiveDate = min(hesap, misafir)`. Günlük sayaçlarda her alan için `max` kullanılır.

### 8.4 Yeni hesap açarak balayını tekrarlama
- Cihaz düzeyinde yüksek su işareti tutulur: `kadro_device_ad_state` anahtarı (mobilde `LocalStorageService`, webde `localStorage`) içinde o cihazda görülen en büyük `activeDays` ve en eski `firstActiveDate` saklanır.
- Karar girdisi `max(hesap, cihaz)` ile beslenir. Bu, mevcut cihaz günlük kota korumasıyla (TASK-118) aynı yaklaşımdır.

### 8.5 Çevrimdışı kullanım
- Ödüllü ve geçiş reklamı ağ gerektirir; çevrimdışıyken teklif edilmez.
- Çevrimdışı tamamlanan testler `SyncOutbox` kuyruğuyla gönderilir; aktif gün ve test sayaçları sunucuda güncellenir.

### 8.6 Saat ve tarih hileleri
- Günlük sayaçların ve `activeDays`'in otoritesi sunucu saatidir (`now() at time zone 'Europe/Istanbul'`). Cihaz saatini ileri almak fazı ilerletmez veya kotayı sıfırlamaz.

### 8.7 Rıza ve gizlilik
- Mevcut kurallar aynen geçerlidir: UMP rıza formu, iOS'ta ATT istenmez ve yalnızca kişiselleştirilmemiş reklam gösterilir, Android'de kişiselleştirme yalnızca açık rızayla verilir (`AdService.buildAdRequest`).
- Rıza yüzünden reklam istenemeyen kullanıcı "az reklam" tarafında kalır. Kotası `30` (+ balayı hediyesi) ile sınırlıdır ve PRO teklifi görür.

---

## 9. Mobil ↔ Web Eşleniklik

### 9.1 Ortak olan (birebir aynı)

| Parça | Mobil | Web |
|---|---|---|
| Karar fonksiyonu (§11) | `lib/core/services/ad_policy.dart` (saf Dart, Flutter bağımsız) | `src/domain/ad-policy.ts` (saf TS) |
| Ayarlar | `app_config.ad_policy` (yoksa §10.1 varsayılanları koddan) | Aynı |
| Kullanıcı durumu | `user_ad_state` tablosu + RPC'ler (§10) | Aynı |
| Eşleniklik testleri | `test/parity_fixtures_test.dart` → `docs/parity_fixtures/ad_policy.json` | `npm run test:parity` → aynı JSON |
| Metinler (§6.2) | Aynı Türkçe metinler | Aynı |

### 9.2 Platforma göre değişen (reklam teslim adaptörü)

| Konu | 📱 Mobil | 🌐 Web |
|---|---|---|
| Ödüllü reklam | AdMob Rewarded (mevcut `AdService`) | Google Ad Manager **GPT Rewarded** (`googletag.defineOutOfPageSlot(..., OutOfPageFormat.REWARDED)`). Google Ad Manager hesabı gerekir. Yalnızca mobil uyumlu sayfalarda çalışır; desteklenmeyen ortamda `null` döner, bu durumda ilke 4 gereği teklif gösterilmez. |
| Geçiş reklamı | AdMob Interstitial (yeni reklam birimi, `--dart-define ADMOB_*_INTERSTITIAL_ID`) | Yalnızca GPT interstitial **§7.1'deki tek noktayla sınırlanabiliyorsa** açılır. Sınırlanamıyorsa webde geçiş reklamı kapalı kalır (ilke 4'e uygun). |
| Rıza | UMP + iOS'ta yalnızca kişiselleştirilmemiş reklam | Reklamdan **önce** çerez bildirimi gerçek bir onay penceresine dönüşmeli (KVKK açık rıza; AEA/BK trafiği için Google sertifikalı CMP). Onay yoksa reklam yok. |
| Ödül doğrulama | AdMob SSV (sunucu tarafı doğrulama) ileride Edge Function ile eklenebilir | GPT'de sunucu tarafı doğrulama **yok**. Tek koruma RPC tavanlarıdır (§10.3). En kötü durumda kötüye kullanım günde 100 soruyla sınırlıdır; kabul edilebilir. |

### 9.3 Web reklamı gelene kadar (geçiş dönemi)
- Web aynı karar fonksiyonunu çalıştırır. `quotaOffer = rewarded` olsa bile envanter olmadığı için `pro_only` ekranını gösterir. Ek metin: *"Mobil uygulamada kısa bir reklamla 20 soru daha kazanabilirsin."*
- Hoş geldin hediyesi reklam gerektirmediği için **webde de aynen çalışır.**

---

## 10. Veri ve Supabase Sözleşmesi (`docs/supabase_migrations/21_task193_ad_policy.sql`)

### 10.1 `app_config.ad_policy` (jsonb) varsayılanı

```json
{
  "version": 1,
  "enabled": true,
  "base_daily_free_limit": 30,
  "reward_amount": 20,
  "rewarded_daily_cap": 5,
  "rewarded_min_interval_seconds": 60,
  "honeymoon_active_days": 3,
  "welcome_gift_amount": 20,
  "interstitials_enabled": false,
  "interstitial_rollout_percent": 0,
  "regular": { "min_active_days": 11, "min_tenure_days": 14, "daily_cap": 2, "min_gap_minutes": 20, "every_n_quizzes": 3 },
  "mature":  { "min_active_days": 25, "min_tenure_days": 30, "daily_cap": 4, "min_gap_minutes": 10, "every_n_quizzes": 2 },
  "interstitial_quiz_kinds": ["topic_test", "mistake_review", "branch_mock"],
  "min_quiz_answered": 10,
  "tough_result_accuracy": 0.4,
  "rewarded_interstitial_cooldown_minutes": 30,
  "lapse_inactive_days": 7,
  "winback_days": 2,
  "pro_grace_days": 7
}
```

İstemci `app_config` okunamazsa bu değerleri kullanır. Kodda aynı varsayılan sabit bulunur ve parity testi kod sabitinin bu JSON ile aynı olduğunu da doğrular.

### 10.2 `user_ad_state` tablosu (kullanıcı başına 1 satır)

| Kolon | Tür | Açıklama |
|---|---|---|
| `user_id` | `uuid` PK → `auth.users` | |
| `first_active_date` | `date` | İlk aktif Türkiye günü |
| `active_days` | `int` default 0 | Toplam aktif gün |
| `last_active_date` | `date` | Son aktif gün |
| `lapse_return_date` | `date` null | Son uzun aradan dönüş günü |
| `pro_expired_date` | `date` null | Son PRO bitişi |
| `bucket` | `smallint` | `0–99`, satır oluşurken sunucuda rastgele atanır, değişmez (deney kovası) |
| `ad_day` | `date` | Günlük sayaçların ait olduğu gün; farklıysa sayaçlar `0` sayılır |
| `welcome_gift_claimed` | `bool` | `ad_day` için |
| `rewarded_today` | `int` | `ad_day` için |
| `last_rewarded_at` | `timestamptz` null | |
| `interstitials_today` | `int` | `ad_day` için |
| `last_interstitial_at` | `timestamptz` null | |
| `quizzes_today` | `int` | `ad_day` için, tür fark etmez |
| `quizzes_since_last_interstitial` | `int` | İzinli türde ve ≥ 10 cevaplı testler |
| `updated_at` | `timestamptz` | |

**RLS:** Kullanıcı yalnızca kendi satırını **okur**. Yazma yalnızca aşağıdaki `security definer` RPC'lerle yapılır.

### 10.3 RPC'ler

| RPC | Ne yapar | Sunucu kontrolleri |
|---|---|---|
| `record_quiz_result` (mevcut, genişler) | `p_session.quiz_kind` alanını alır (yoksa test geçiş reklamına uygun sayılmaz); aktif gün, `last_active_date`, `lapse_return_date`, `quizzes_today`, `quizzes_since_last_interstitial` günceller | Türkiye günü sunucuda hesaplanır |
| `claim_welcome_gift(p_event_id uuid)` | `daily_free_limit += welcome_gift_amount` | PRO değil, `active_days ≤ honeymoon_active_days`, bugün alınmamış, `p_event_id` ile tekrar gönderime dayanıklı |
| `claim_ad_reward(p_event_id uuid, p_platform text)` | `daily_free_limit += reward_amount`, `rewarded_today += 1` | PRO değil, `enabled`, `rewarded_today < rewarded_daily_cap`, son ödülden ≥ 60 sn, idempotent |
| `record_interstitial(p_event_id uuid, p_platform text)` | `interstitials_today += 1`, `last_interstitial_at = now()`, `quizzes_since_last_interstitial = 0` | Idempotent |
| Açılış paketi (TASK-189) | `user_ad_state` + `app_config.ad_policy` açılışta istemciye gelir | — |

> **Önemli değişiklik:** İstemci artık `daily_free_limit` değerini doğrudan yazmaz (bugün `rewardExtraQuestions` → `syncUserPreferences` ile yazıyor). Limit yalnızca RPC'lerle artar. Çevrimdışıyken mobil, ödülü yerelde hemen tanımlar ve RPC çağrısını `SyncOutbox`'a koyar. Sunucu tavanı aşılmışsa bir sonraki eşitlemede limit sunucu değerine çekilir.

---

## 11. Karar Fonksiyonu (Ortak Sözde Kod)

İki platform bu fonksiyonu **birebir** uygular. Fonksiyon saftır: ağ, saat ve depolama erişimi yoktur; `today` ve `now` dışarıdan verilir.

```ts
type Phase = 'pro' | 'honeymoon' | 'warmup' | 'regular' | 'mature';
type QuotaOffer = 'none' | 'welcome_gift' | 'rewarded' | 'pro_only';

interface AdPolicyInput {
  isPro: boolean;
  today: string;                       // 'YYYY-MM-DD' (Türkiye)
  activeDays: number;                  // max(hesap, cihaz)
  firstActiveDate: string;             // min(hesap, cihaz)
  lapseReturnDate: string | null;
  proExpiredDate: string | null;
  bucket: number;                      // 0–99
  dailySolved: number;
  dailyFreeLimit: number;
  welcomeGiftClaimedToday: boolean;
  rewardedToday: number;
  interstitialsToday: number;
  minutesSinceLastInterstitial: number | null;
  minutesSinceLastRewarded: number | null;
  quizzesToday: number;                // şu anki test dahil
  quizzesSinceLastInterstitial: number;// şu anki test dahil (uygunsa)
  lastQuiz: { kind: string; answered: number; correct: number } | null;
}

function resolvePhase(s, c): Phase {
  if (s.isPro) return 'pro';
  const tenure = daysBetween(s.firstActiveDate, s.today);
  if (s.activeDays <= c.honeymoon_active_days) return 'honeymoon';
  if (s.activeDays >= c.mature.min_active_days && tenure >= c.mature.min_tenure_days) return 'mature';
  if (s.activeDays >= c.regular.min_active_days && tenure >= c.regular.min_tenure_days) return 'regular';
  return 'warmup';
}

function resolveQuota(s, c, phase) {
  if (phase === 'pro') return { exhausted: false, offer: 'none', rewardedRemaining: 0 };
  const exhausted = s.dailySolved >= s.dailyFreeLimit;
  const rewardedRemaining = c.enabled ? Math.max(0, c.rewarded_daily_cap - s.rewardedToday) : 0;
  let offer: QuotaOffer = 'none';
  if (exhausted) {
    if (phase === 'honeymoon' && !s.welcomeGiftClaimedToday) offer = 'welcome_gift';
    else if (rewardedRemaining > 0) offer = 'rewarded';
    else offer = 'pro_only';
  }
  return { exhausted, offer, rewardedRemaining };
}

function resolveInterstitial(s, c, phase): { show: boolean; reason: string } {
  const no = (reason: string) => ({ show: false, reason });
  if (phase === 'pro') return no('pro');
  if (!c.enabled || !c.interstitials_enabled) return no('disabled');
  if (s.bucket >= c.interstitial_rollout_percent) return no('rollout');
  if (phase === 'honeymoon' || phase === 'warmup') return no('phase');
  if (s.lapseReturnDate && daysBetween(s.lapseReturnDate, s.today) < c.winback_days) return no('winback');
  if (s.proExpiredDate && daysBetween(s.proExpiredDate, s.today) < c.pro_grace_days) return no('pro_grace');
  const q = s.lastQuiz;
  if (!q || !c.interstitial_quiz_kinds.includes(q.kind)) return no('placement');
  if (q.answered < c.min_quiz_answered) return no('short_quiz');
  if (s.quizzesToday <= 1) return no('first_quiz_of_day');
  if (q.correct / q.answered < c.tough_result_accuracy) return no('tough_result');
  if (s.minutesSinceLastRewarded !== null &&
      s.minutesSinceLastRewarded < c.rewarded_interstitial_cooldown_minutes) return no('rewarded_cooldown');
  const p = c[phase];                  // c.regular | c.mature
  if (s.interstitialsToday >= p.daily_cap) return no('daily_cap');
  if (s.minutesSinceLastInterstitial !== null &&
      s.minutesSinceLastInterstitial < p.min_gap_minutes) return no('cooldown');
  if (s.quizzesSinceLastInterstitial < p.every_n_quizzes) return no('every_n');
  return { show: true, reason: 'ok' };
}

// Dışa açılan tek giriş noktası
function resolveAdPolicy(s: AdPolicyInput, c = DEFAULT_AD_POLICY) {
  const phase = resolvePhase(s, c);
  return { phase, ...resolveQuota(s, c, phase), interstitial: resolveInterstitial(s, c, phase) };
}
```

- `daysBetween(a, b)` = `b − a` (gün, Türkiye tarihleri, saat yok).
- Uzun aradan dönüş tespiti fonksiyonda değil, `record_quiz_result` içinde yapılır: `today − last_active_date ≥ lapse_inactive_days + 1` ise `lapse_return_date = today`.

---

## 12. Eşleniklik Test Vakaları (`docs/parity_fixtures/ad_policy.json`)

Aşağıdaki vakalar fixture'a girdi → beklenen çıktı olarak yazılır. Belirtilmeyen alanlar "nötr" varsayılandır: ücretsiz, `bucket 0`, `interstitials_enabled: true` ve `interstitial_rollout_percent: 100` (yalnızca fixture için), kota dolmamış, sayaçlar `0`, son test `topic_test` 20 cevap / 14 doğru, `quizzesToday 3`, `quizzesSinceLastInterstitial 3`.

| # | Girdi (fark) | Beklenen |
|---|---|---|
| 1 | `isPro: true`, kota dolu | `phase pro`, `offer none`, `interstitial.reason pro` |
| 2 | `activeDays 1`, kota dolu, hediye alınmadı | `phase honeymoon`, `offer welcome_gift` |
| 3 | `activeDays 3`, kota dolu, hediye alındı, `rewardedToday 0` | `phase honeymoon`, `offer rewarded`, `rewardedRemaining 5` |
| 4 | `activeDays 4`, `tenure 3`, kota dolu | `phase warmup`, `offer rewarded`, `interstitial.reason phase` |
| 5 | `activeDays 12`, `tenure 12` | `phase warmup` (takvim kapısı), `interstitial.reason phase` |
| 6 | `activeDays 11`, `tenure 14` | `phase regular`, `interstitial.show true` |
| 7 | #6 + `rewardedToday 5`, kota dolu | `offer pro_only`, `rewardedRemaining 0` |
| 8 | #6 + `quizzesToday 1` | `first_quiz_of_day` |
| 9 | #6 + son test `mock_exam` | `placement` |
| 10 | #6 + son test 9 cevap | `short_quiz` |
| 11 | #6 + 20 cevap / 7 doğru (0,35) | `tough_result` |
| 12 | #6 + `minutesSinceLastRewarded 12` | `rewarded_cooldown` |
| 13 | #6 + `interstitialsToday 2` | `daily_cap` |
| 14 | #6 + `minutesSinceLastInterstitial 19` | `cooldown` |
| 15 | #6 + `quizzesSinceLastInterstitial 2` | `every_n` |
| 16 | `activeDays 25`, `tenure 30`, `interstitialsToday 3`, `minutesSinceLastInterstitial 10`, `quizzesSinceLastInterstitial 2` | `phase mature`, `show true` |
| 17 | #16 + `lapseReturnDate = today − 1` | `winback` |
| 18 | #16 + `lapseReturnDate = today − 2` | `show true` |
| 19 | #16 + `proExpiredDate = today − 6` | `pro_grace` |
| 20 | #16 + `bucket 50`, `interstitial_rollout_percent 50` | `rollout` |
| 21 | Varsayılan config (`interstitials_enabled false`), #16 girdisi | `disabled` |
| 22 | `enabled false`, `activeDays 6`, kota dolu | `offer pro_only`, `rewardedRemaining 0` |

Ayrıca: kod içindeki varsayılan sabit == §10.1 JSON (fixture'da `default_config` olarak tutulur).

---

## 13. Ölçüm, Deney ve Geri Alma

### 13.1 İzlenecek metrikler
- **Elde tutma:** D1, D7, D30 (aynı haftada başlayan kullanıcı kohortları)
- **Etkileşim:** Kullanıcı başı günlük çözülen soru, haftalık aktif gün
- **Gelir:** PRO dönüşüm oranı, ödüllü reklam izleme oranı (kota bitenlerin yüzde kaçı izliyor), günlük aktif kullanıcı başı reklam geliri (ARPDAU)
- **Rahatsızlık sinyali:** Geçiş reklamından sonraki 1 dakika içinde uygulamayı kapatma oranı

Elde tutma ve etkileşim, yeni bir analitik SDK'sı eklenmeden Supabase verisinden (`quiz_sessions`, `user_ad_state`) SQL ile hesaplanır. Gelir AdMob / Ad Manager panelinden okunur.

### 13.2 Yayın planı
1. **Yayın (Hafta 0):** Balayı + ödüllü reklam açık, `interstitials_enabled: false`. 4 hafta taban çizgisi toplanır.
2. **Deney (Hafta 4+):** `interstitials_enabled: true`, `interstitial_rollout_percent: 20`. Kova `< 20` olan `regular/mature` kullanıcılar deney grubu, diğerleri kontrol grubudur.
3. **Koruma eşikleri (herhangi biri aşılırsa yüzde 0'a dönülür):**
   - Deney grubunda D30 elde tutma, kontrolden **2 puandan fazla** düşük
   - Günlük çözülen soru **%5'ten fazla** düşük
   - PRO dönüşümü anlamlı biçimde düşük
4. Eşikler aşılmazsa yüzde `50` → `100` olarak genişletilir. Faz eşikleri (gün sayıları) de aynı yöntemle ayarlanır.

### 13.3 Değişiklik disiplini
- `app_config.ad_policy` değişiklikleri bu dosyanın **§17 Değişiklik Günlüğü**'ne tarih ve gerekçeyle yazılır.
- Varsayılanlar (koddaki sabit + §10.1) değişirse `ad_policy.json` fixture'ı güncellenir ve iki depoda parity testleri yeşil olmalıdır.

---

## 14. Mağaza ve Hukuk Uyumluluğu

| Kaynak | Kural | Bizdeki karşılığı |
|---|---|---|
| Google Play — Better Ads Experiences | Kullanıcı başka bir şey yapmayı seçmişken beklenmedik tam ekran reklam yasak; 15 sn sonra kapatılamayan tam ekran reklam yasak; doğal molalar serbest; kullanıcının seçtiği ödüllü reklam muaf | §7.1 tek doğal mola, §7.2 yasaklar, §7.4 kapatılabilir statik biçimle başlangıç |
| AdMob geçiş reklamı yönergeleri | Uygulama açılışında/kapanışında ve her kullanıcı eyleminden sonra geçiş reklamı gösterilmez | §7.2 + günlük tavan ve "her N testte bir" kuralı |
| Apple App Review 2.5.18 | Reklam yalnızca ana uygulamada; yaş derecelendirmesine uygun; hedefleme bilgisine uygulamadan çıkmadan erişim; **uygunsuz reklamı bildirme imkânı** | Widget veya bildirimde reklam yok. **Eklenecek:** Profil > Hukuki & Gizlilik altında "Uygunsuz bir reklam bildir" (`destek@sinavist.com.tr`). |
| KVKK / UMP / ATT | Kişiselleştirme yalnızca açık rızayla | Mevcut `AdService` kuralları korunur (§8.7). Web reklamından önce çerez onayı (§9.2). |
| Kullanıcı metinleri | — | Webde reklam gelince `legal_texts` içindeki "yalnızca mobil uygulamada" ifadeleri ve web çerez bildirimi ("reklam çerezi kullanmıyoruz") güncellenir. Hoş geldin hediyesi Kullanım Koşulları'nın kota maddesine eklenebilir. |

---

## 15. Mevcut Kodla Farklar (Uygulamada Dikkat)

1. **Kota kapısı şu an kapalı:** `lib/features/quiz/presentation/quiz_screen.dart:758` → `_bypassDailyQuestionLimit = true`. Yayında `false` olmalı, yoksa bu politikanın hiçbir parçası devreye girmez.
2. **Paywall her zaman reklam butonu gösteriyor:** `PaywallScreen`, `AdService.isRewardedAdSupported` doğruysa ödüllü reklam butonunu gösteriyor. `quotaOffer` değerine göre davranmalı: balayında hediye önce gelmeli, tavanda `pro_only` gösterilmeli.
3. **Ödül istemcide yazılıyor:** `UserPreferencesNotifier.rewardExtraQuestions` limiti yerelde artırıp buluta yazıyor. `claim_ad_reward` RPC'sine taşınmalı (§10.3).
4. **Webde yanlış vaat:** `kadro-web/src/features/pro/pro-workspace.tsx` SSS metni ücretsiz web kullanıcısının ödüllü reklam izleyebildiğini söylüyor; webde reklam yok. Web reklamı gelene kadar metin §9.3'e göre düzeltilmeli.
5. **Geçiş reklamı birimi yok:** AdMob'da interstitial reklam birimleri açılmalı; kimlikler `--dart-define` ile verilmeli (`config/release.example.json`'a anahtar eklenir).

---

## 16. Uygulama Görevi — `TASK-193`

Uygulama adımları, Ortak Sözleşme ve kabul kriterleri `docs/task-board.md` içindeki **`TASK-193: Kademeli Reklam Politikası`** paketindedir (durum ve platform kolonları da orada izlenir). Bu dosya kuralları, görev paketi uygulamayı tanımlar; ikisi çelişirse kurallar için bu dosya geçerlidir.

---

## 17. Değişiklik Günlüğü

| Tarih | Sürüm | Değişiklik | Gerekçe |
|---|---|---|---|
| 2026-12-05 | v1 | İlk taslak: 4 faz, hoş geldin hediyesi, geçiş reklamı kapalı başlangıç | Yeni kullanıcı kaybını azaltmak, reklamsız ilk izlenim |
| 2026-12-05 | v1.1 | Uygulama görevi `TASK-193` olarak task board'a eklendi; migration adı `21_task193_ad_policy.sql`; `record_quiz_result` için `quiz_kind` alanı | Görev panosu ile hizalama |

---

### Kaynaklar
- Google Play Console Yardım — [Better Ads Experiences / beklenmedik reklamlar](https://support.google.com/googleplay/android-developer/answer/12271244)
- Google Ad Manager — [Rewarded ads for web](https://support.google.com/admanager/answer/9116812) · [GPT ödüllü reklam örneği](https://developers.google.com/publisher-tag/samples/display-rewarded-ad?hl=tr)
- Unity — [Best practices for maximizing revenue from interstitial ads](https://unity.com/blog/best-practices-for-maximizing-revenue-from-interstitial-ads-in-your-app)
- Adjust — [Guide to mobile video ads in gaming apps](https://www.adjust.com/blog/guide-to-mobile-video-ads-in-gaming-apps/)
- Apple — [App Review Guidelines (2.5.18)](https://developer.apple.com/app-store/review/guidelines/)
