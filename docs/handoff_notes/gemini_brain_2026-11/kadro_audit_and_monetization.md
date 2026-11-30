# Kadro — Eksik Analizi & Para Kazandırma Stratejisi

> [!NOTE]
> Bu rapor [GEMINI.md](file:///d:/projelerim/gunisigi/GEMINI.md), [task-board.md](file:///d:/projelerim/gunisigi/docs/task-board.md), [pubspec.yaml](file:///d:/projelerim/gunisigi/pubspec.yaml) ve kritik kod dosyaları incelenerek hazırlandı. Kod kalitesi ve UI tarafı iyi durumda (65/65 test, 0 analyzer hatası). Asıl açıklar **ürün, gelir altyapısı ve içerik** tarafında.

---

## 1. Durum özeti

Uygulama şu an **çok iyi görünen bir demo**. Mağazaya çıkıp para kazanmasını engelleyen 5 temel eksik var:

| # | Eksik | Neden kritik |
|---|---|---|
| 1 | **Soru havuzu yok denecek kadar az** (~14 yerel + 18 bulut soru) | KPSS adayı ilk gün tüketir ve uygulamayı siler. İçerik ürünün kendisi. |
| 2 | **Gerçek ödeme yok** | `upgradeToPro()` sadece state değiştiriyor; `pubspec.yaml`'da `in_app_purchase` / RevenueCat yok. |
| 3 | **Gerçek reklam yok** | "Reklam İzle (+20 Soru)" butonu reklam göstermeden hak veriyor; `google_mobile_ads` yok. |
| 4 | **Kalıcı yerel kayıt yok** | Riverpod state'i bellekte. Misafir kullanıcı uygulamayı kapatınca XP, seri, yanlış defteri, plan **siliniyor**. |
| 5 | **Bildirim yok** | "Günlük hatırlatma: Kapalı" sabit bir yazı. Eğitim uygulamalarında geri dönüşü en çok bildirim getirir. |

---

## 2. Tespit ettiğim hatalar (kodda doğrulandı)

> [!WARNING]
> Bunlar doğrudan gelir kaybına veya hileye yol açar.

1. **Onboarding ücretsiz limiti büyütüyor.** [`saveOnboardingGoals`](file:///d:/projelerim/gunisigi/lib/features/profile/data/user_preferences_notifier.dart) günlük hedefi `dailyFreeQuestionLimit` alanına yazıyor. Kullanıcı "100 Soru / Gün" seçince **günde 100 ücretsiz soru** kazanıyor. *Günlük hedef* ile *ücretsiz limit* ayrı alanlar olmalı.
2. **Günlük limit sıfırlanmıyor.** Paywall kontrolü `stats.totalSolved` değerine bakıyor ama gün değişince sıfırlayan bir mantık yok (`lastStudyDate` kontrolü yok). Uygulama yeniden açılınca da her şey sıfırlandığı için limit pratikte işlemiyor.
3. **Limit sadece `QuizScreen`'de var.** Mini oyunlar ve bilgi kartları sınırsız.
4. **Supabase RLS açığı: kullanıcı kendini PRO yapabilir.** `profiles` politikası `for all using (auth.uid() = id)`. Kullanıcı kendi satırında `is_pro = true` ve `total_xp = 999999` yazabilir. `is_pro` sadece sunucudan (ödeme webhook'u) değişmeli, XP de bir RPC fonksiyonuyla artmalı.
5. **TASK-36 liderlik tablosu bu haliyle çalışmaz (benim spesifikasyon hatam).** RLS kullanıcıya sadece kendi profilini okuma izni veriyor, bu yüzden sorgu hep tek satır döner. Sadece `display_name` + `total_xp` açan bir `security definer` RPC veya view gerekiyor. **TASK-36'yı alt ajana vermeden önce düzelteyim.**
6. **Seri (streak) hesaplanmıyor.** `streakDays` varsayılan değer olan `1`'de kalıyor.

---

## 3. Mağaza ve yasal zorunluluklar (yayın engeli)

- **Hesap silme:** Google Play ve App Store, hesap açılabilen uygulamalarda uygulama içinden hesap silmeyi zorunlu tutuyor.
- **KVKK aydınlatma metni + gizlilik politikası URL'si:** Kullanıcı verisi (test logları) tutulduğu için gerekli.
- **Ödeme kuralı:** Dijital içerik (PRO) **Google Play Billing / Apple IAP** ile satılmalı. iyzico veya PayTR ile uygulama içinde satış mağaza politikasına aykırı.
- **Apple ile Giriş:** iOS'ta Google ile giriş eklenirse Apple ile giriş de zorunlu olur.
- **Crash ve analitik:** Sentry/Crashlytics ve olay takibi (PostHog/Firebase Analytics) yok. Paywall dönüşüm oranını ölçemezsen fiyatı optimize edemezsin.

---

## 4. Para kazandırma önerileri

### 4.1 Gelir altyapısı (önce bu kurulmalı)
- **RevenueCat (`purchases_flutter`):** İki mağazayı tek API'de yönetir, abonelik durumunu Supabase'e webhook ile yazar (madde 2.4'ü de çözer), paywall A/B testi yapar.
- **AdMob (`google_mobile_ads`):** Sadece *ödüllü* reklam. Banner/geçiş reklamı eğitim deneyimini bozar ve PRO dönüşümünü düşürür.

### 4.2 Fiyatlandırma (Türkiye KPSS pazarı)
| Paket | Öneri | Mantık |
|---|---|---|
| Aylık | 79,90 TL (mevcut) | Referans fiyat |
| **Yıllık** | ~399 TL (aylık ~33 TL) | Asıl satılacak paket; "%58 indirim" etiketi |
| **"Sınava Kadar" paketi** | Tek seferlik, sınav tarihine kadar geçerli | KPSS adayı aylık değil "sınav dönemi" düşünür. Rakiplerden ayrışan kanca. |
| Deneme | 7 gün ücretsiz (yıllıkta) | Dönüşümü en çok artıran tek ayar |

### 4.3 Paywall'ı doğru anda göster
Şu an sadece limit dolunca çıkıyor. En yüksek dönüşüm **değer anlarında** olur:
- Test sonucu ekranında: *"Yanlış yaptığın 4 soruyu Akıllı Tekrar ile kalıcı öğren"* (PRO)
- Deneme sonrası: *"Türkiye geneli sıralamanı gör"* (PRO)
- Yanlış defterinde 10+ soru birikince

### 4.4 PRO'ya değer katacak özellikler
1. **Hafta sonu Türkiye geneli canlı deneme.** Herkes aynı saatte aynı 60 soruyu çözer, sonunda **yüzdelik dilim ve sıralama** görür. Türkiye'deki sınav kültüründe en güçlü bağlılık ve FOMO aracı bu. Supabase RPC ile yüzdelik hesaplanabilir.
2. **Aralıklı tekrar (SRS) yanlış defteri.** Yanlış soru 1, 3, 7 ve 14 gün sonra tekrar karşına çıkar. "Akıllı Yanlış Defteri" vaadini gerçek yapar.
3. **Seri dondurma (streak freeze).** Duolingo'nun en çok gelir getiren özelliklerinden biri. PRO'da haftada 1 hak.
4. **Konu bazlı zayıflık raporu + otomatik plan.** `user_topic_mastery` verisi zaten var; "Bu hafta en zayıf 3 konun" ve tek tıkla plana ekleme.
5. **Paylaşılabilir sonuç kartı.** Deneme netini Instagram hikâyesi formatında paylaşma. Bedava büyüme kanalı.

### 4.5 Büyüme / pazar genişletme
- **KPSS Önlisans ve Ortaöğretim:** Genel Kültür içeriği büyük ölçüde ortak, sadece soru dağılımı farklı. Aynı soru havuzuyla pazar 2-3 katına çıkar.
- **Genel Yetenek (Türkçe + Matematik):** Kullanıcı şu an GY için başka uygulama kullanmak zorunda. İleride PRO+ paketi olarak eklenebilir.
- **B2B:** Dershane ve kurslara toplu lisans + öğretmen paneli (sınıfın zayıf konuları).

---

## 5. İçerik (asıl rekabet avantajı)

- **Hedef:** Lansman için en az **1.500 Genel Kültür sorusu** (Tarih ~700, Coğrafya ~450, Vatandaşlık ~220, Güncel ~130), sonra 3.000+.
- **Üretim hattı:** Yapay zekâ taslak üretir → alan uzmanı kontrol edip onaylar → `questions` tablosuna `status = 'approved'` olarak girer. GEMINI.md'deki özgünlük kuralı (ÖSYM sorularını birebir kopyalamama) bu kontrol adımında uygulanır.
- **Basit yönetim paneli:** Soru ekleme/düzenleme ve onay (Supabase Studio başlangıçta yeterli, sonra küçük bir web paneli).
- **"Hatalı soru bildir" butonu:** Kalite güvencesi ve kullanıcı güveni için.
- **Güncel Bilgiler:** Haftalık içerik akışı. PRO'nun "her hafta yeni" vaadini bu taşır.

> [!TIP]
> `questions` tablosu şu an herkese (anon dahil) açık. Havuz büyüyünce tamamı tek sorguyla kopyalanabilir. PRO içerik için RLS'te `is_premium` kolonu ve sayfalı (limitli) erişim düşünülmeli.

---

## 6. Önerilen yol haritası

```mermaid
flowchart LR
  A["Faz A: Yayın Öncesi Zorunlular"] --> B["Faz B: Gelir"] --> C["Faz C: Bağlılık"] --> D["Faz D: Büyüme"]
```

| Faz | İçerik | Öncelik |
|---|---|---|
| **A — Yayın öncesi** | Yerel kalıcılık (Hive/SharedPreferences), günlük limit sıfırlama + onboarding hatası düzeltmesi, RLS sıkılaştırma (`is_pro` sadece sunucu, XP RPC), hesap silme, KVKK, crash/analitik, **içerik havuzu** | 🔴 P0 |
| **B — Gelir** | RevenueCat + yıllık/"Sınava Kadar" paketleri, 7 gün deneme, AdMob ödüllü reklam, değer anı paywall'ları | 🔴 P0 |
| **C — Bağlılık** | Yerel bildirimler (günlük hatırlatma, seri kaybı uyarısı), gerçek seri hesabı + seri dondurma, SRS yanlış defteri, hafta sonu canlı deneme + yüzdelik | 🟠 P1 |
| **D — Büyüme** | Paylaşılabilir sonuç kartı, Önlisans/Ortaöğretim, GY modülü, B2B | 🟡 P2 |

> [!IMPORTANT]
> **Dalga 12'yi (TASK-34..36) Faz A ve B'nin arkasına almanı öneririm.** Rozet ve liderlik tablosu güzel ama kalıcılık ve ödeme olmadan kullanıcı ertesi gün her şeyini kaybediyor ve gelir sıfır kalıyor.

---

## 7. Karar vermen gerekenler

1. **Yeni paket onayı** (GEMINI.md gereği): `hive_ce` veya `shared_preferences`, `purchases_flutter`, `google_mobile_ads`, `flutter_local_notifications`, `sentry_flutter`.
2. **Fiyat modeli:** Yıllık + "Sınava Kadar" paketine sıcak bakıyor musun?
3. **İçerik üretimi:** Soruları kim onaylayacak (sen, tanıdık bir öğretmen, ücretli uzman)?
