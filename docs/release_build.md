# Mağaza Derlemesi (Google Play AAB)

Gerçek AdMob / RevenueCat kimlikleri ve yükleme anahtarı depoya girmez (TASK-164).
`flutter build appbundle` bu değerler olmadan **bilerek hata verir**; böylece test
reklam kimliğiyle ya da debug anahtarıyla imzalanmış bir paket Play'e yüklenemez.

## 1. Yükleme anahtarı (bir kez)

```bash
keytool -genkeypair -v -keystore android/app/upload-keystore.jks -alias upload -keyalg RSA -keysize 2048 -validity 10000
```

`android/key.properties.example` dosyasını `android/key.properties` olarak kopyalayıp
şifreleri gir. İkisi de `.gitignore` kapsamındadır; `.jks` dosyasını ve şifreleri
güvenli bir yerde yedekle (kaybolursa Play Console'dan anahtar sıfırlama gerekir).
Play Console'da **Play App Signing** açık olmalı.

## 2. Kimlikler

`config/release.example.json` dosyasını `config/release.json` olarak kopyalayıp doldur:

| Anahtar | Nereden |
|---|---|
| `ADMOB_ANDROID_APP_ID` | AdMob > Uygulamalar > Uygulama ayarları (`ca-app-pub-…~…`) |
| `ADMOB_ANDROID_REWARDED_ID` | AdMob > Reklam birimleri > Ödüllü (`ca-app-pub-…/…`) |
| `REVENUECAT_ANDROID_KEY` | RevenueCat > Project settings > API keys > Google Play (`goog_…`) |
| `SENTRY_DSN` | Sentry > Project settings > Client Keys (isteğe bağlı) |

## 3. Derleme

```bash
flutter build appbundle --release --dart-define-from-file=config/release.json
```

Çıktı: `build/app/outputs/bundle/release/app-release.aab`.

## Debug / yerel deneme

Kimlik verilmeden `flutter run` çalıştığında Google'ın test reklam kimlikleri
kullanılır, RevenueCat kapalı kalır (satın alma "kullanılamıyor" görünür).
Release modda (`flutter run --release`) kimlik verilmezse reklamlar kapalıdır.

# iOS (App Store) — hazırlık

Xcode ve Apple Developer hesabı gerekir. Kodda hazır olanlar (TASK-164):

- `ios/Runner/PrivacyInfo.xcprivacy` — uygulamanın gizlilik manifesti (takip yok;
  e-posta, ad, kullanıcı kimliği, satın alma geçmişi, uygulama etkileşimi,
  çökme verisi, reklam verisi). App Store Connect'teki gizlilik etiketleri bununla aynı doldurulur.
- `Info.plist`: `GADApplicationIdentifier`, Google'ın SKAdNetwork listesi,
  Google girişi dönüşü için `com.omer.kadro` URL şeması,
  `ITSAppUsesNonExemptEncryption = NO`.
- iOS'ta reklamlar kişiselleştirilmemiştir; bu yüzden ATT izin penceresi yoktur.
- Android'de kişiselleştirilmiş reklam yalnızca UMP rıza formunda rıza verilirse
  istenir; rıza formu çıkmayan bölgelerde (ör. Türkiye) kişiselleştirilmemiş reklam
  gösterilir (`AdService.buildAdRequest`, KVKK m.5/1 — gizlilik metniyle tutarlı).

AdMob iOS uygulama kimliği: `ios/Flutter/Secrets.xcconfig.example` dosyasını
`ios/Flutter/Secrets.xcconfig` olarak kopyalayıp gerçek kimliği gir (git'e girmez).
Reklam birimi ve RevenueCat anahtarı `config/release.json` içindeki
`ADMOB_IOS_REWARDED_ID` ve `REVENUECAT_IOS_KEY` alanlarından gelir:

```bash
flutter build ipa --release --dart-define-from-file=config/release.json
```

## iPad ve Mac

- **iPad:** Destekleniyor (`TARGETED_DEVICE_FAMILY = 1,2`, iPad'de dört yön ve
  çoklu pencere açık). App Store Connect'e 13" iPad ekran görüntüleri yüklenir;
  gönderimden önce iPad'de (dikey + yatay, Split View) test edilir.
- **Mac:** Ayrı macOS uygulaması yok. App Store Connect > Fiyatlandırma ve
  Bulunabilirlik > "iPhone ve iPad Uygulamaları Apple Silicon Mac'lerde" seçeneği
  **açık** bırakılır; aynı uygulama ve aynı abonelik Mac App Store'da görünür.
  Yalnızca Apple Silicon (M1+) Mac'ler; Intel Mac desteklenmez.
  Gönderimden önce bir Apple Silicon Mac'te Xcode ile "My Mac (Designed for iPad)"
  hedefinde çalıştırılıp test edilir: giriş (Google), satın alma ve geri yükleme,
  ödüllü reklam, bildirim izni, pencere yeniden boyutlandırma. Reklam SDK'sı
  başlatılamazsa uygulama çökmez, ama "+20 soru" butonu görünmeye devam eder ve
  basıldığında ödül vermeden kapanır; Mac'te reklam çalışmıyorsa bu davranış
  ayrıca ele alınmalıdır.
