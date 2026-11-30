import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

/// Google AdMob Ödüllü Video Reklam (Rewarded Ad) Servisi.
///
/// Günlük 30 soru limiti bittiğinde kullanıcıya +20 soru hakkı kazandırır.
///
/// Reklam yüklenmeden önce Google UMP (User Messaging Platform) ile kullanıcı
/// rızası toplanır (AB/GDPR ve KVKK). Rıza yoksa SDK başlatılmaz ve reklam
/// istenmez (TASK-164).
///
/// Reklam birimi kimlikleri koda yazılmaz; derleme sırasında
/// `--dart-define` (ya da `--dart-define-from-file`) ile verilir. Web'deki
/// `.env` / `environment.prod.ts` dosyalarının Flutter'daki karşılığıdır.
class AdService {
  static bool _isInitialized = false;
  static bool _mockMode = false;
  static RewardedAd? _rewardedAd;
  static bool _isLoading = false;
  static bool _canRequestAds = false;
  static ConsentStatus _consentStatus = ConsentStatus.unknown;

  /// Profilde "Reklam tercihlerini değiştir" girişinin gösterilip
  /// gösterilmeyeceği. UMP, kullanıcının bölgesine göre belirler.
  ///
  /// `ValueNotifier`, Angular'daki bir `signal()` gibi dinlenebilir tek değerdir.
  static final ValueNotifier<bool> privacyOptionsRequired = ValueNotifier(
    false,
  );

  static const String _androidRewardedId = String.fromEnvironment(
    'ADMOB_ANDROID_REWARDED_ID',
  );
  static const String _iosRewardedId = String.fromEnvironment(
    'ADMOB_IOS_REWARDED_ID',
  );

  /// Google'ın herkese açık test reklam birimleri (yalnızca debug/profile).
  static const String _androidTestRewardedId =
      'ca-app-pub-3940256099942544/5224354917';
  static const String _iosTestRewardedId =
      'ca-app-pub-3940256099942544/1712485313';

  static bool get _isMobilePlatform =>
      !kIsWeb && (Platform.isAndroid || Platform.isIOS);
  static bool get _isFlutterTest =>
      !kIsWeb && Platform.environment.containsKey('FLUTTER_TEST');

  /// Test senaryolarında mock modu etkinleştirir.
  static void enableMockMode() {
    _mockMode = true;
  }

  /// Testler arası reklam servis durumunu sıfırlar.
  @visibleForTesting
  static void resetForTest() {
    _isInitialized = false;
    _mockMode = false;
    _rewardedAd = null;
    _isLoading = false;
    _canRequestAds = false;
    _consentStatus = ConsentStatus.unknown;
    privacyOptionsRequired.value = false;
  }

  /// Ödüllü reklamların mevcut ortamda desteklenip desteklenmediğini döner.
  static bool get isRewardedAdSupported {
    if (_mockMode) return true;
    if (_isFlutterTest) return true;
    return _isMobilePlatform && rewardedAdUnitId.isNotEmpty;
  }

  /// Platforma göre ödüllü reklam birimi kimliği.
  ///
  /// Release derlemede `--dart-define` ile kimlik verilmediyse boş döner ve
  /// reklam kapalı kalır; test kimliği hiçbir zaman mağaza sürümüne girmez.
  static String get rewardedAdUnitId {
    if (kIsWeb) return '';
    if (Platform.isAndroid) {
      return _resolveUnitId(_androidRewardedId, _androidTestRewardedId);
    }
    if (Platform.isIOS) {
      return _resolveUnitId(_iosRewardedId, _iosTestRewardedId);
    }
    return '';
  }

  static String _resolveUnitId(String configured, String testId) {
    if (configured.isNotEmpty) return configured;
    return kReleaseMode ? '' : testId;
  }

  /// Rızayı toplar, izin varsa Mobile Ads SDK'yı zaman aşımı korumasıyla başlatır.
  static Future<void> initializeSafely() async {
    if (_mockMode) return;
    try {
      if (!_isMobilePlatform || _isFlutterTest) {
        _isInitialized = false;
        return;
      }
      if (rewardedAdUnitId.isEmpty) {
        debugPrint('AdMob: reklam birimi kimliği verilmedi, reklamlar kapalı.');
        return;
      }

      await _gatherConsent();
      await _refreshConsentState();
      await _initializeSdkIfAllowed();
    } catch (e) {
      debugPrint('AdMob initialize hatası (reklamlar kapalı): $e');
      _isInitialized = false;
    }
  }

  /// UMP rıza bilgisini günceller ve gerekiyorsa rıza formunu gösterir.
  ///
  /// Ağ hatasında önceki oturumdan kalan rıza durumuyla devam edilir.
  static Future<void> _gatherConsent() async {
    final updated = Completer<void>();
    ConsentInformation.instance.requestConsentInfoUpdate(
      ConsentRequestParameters(),
      () => updated.complete(),
      (FormError error) {
        debugPrint('UMP rıza bilgisi güncellenemedi: ${error.message}');
        updated.complete();
      },
    );
    await updated.future.timeout(const Duration(seconds: 8));

    final dismissed = Completer<void>();
    await ConsentForm.loadAndShowConsentFormIfRequired((FormError? error) {
      if (error != null) {
        debugPrint('UMP rıza formu hatası: ${error.message}');
      }
      dismissed.complete();
    });
    await dismissed.future;
  }

  static Future<void> _refreshConsentState() async {
    _canRequestAds = await ConsentInformation.instance.canRequestAds();
    _consentStatus = await ConsentInformation.instance.getConsentStatus();
    final status = await ConsentInformation.instance
        .getPrivacyOptionsRequirementStatus();
    privacyOptionsRequired.value =
        status == PrivacyOptionsRequirementStatus.required;
  }

  static Future<void> _initializeSdkIfAllowed() async {
    if (!_canRequestAds) {
      debugPrint('AdMob: kullanıcı rızası yok, reklam istenmeyecek.');
      return;
    }
    if (_isInitialized) {
      loadRewardedAd();
      return;
    }
    await MobileAds.instance.initialize().timeout(const Duration(seconds: 5));
    _isInitialized = true;
    loadRewardedAd();
  }

  /// Profil > Hukuki & Gizlilik altındaki "Reklam tercihlerini değiştir"
  /// girişinden çağrılır; UMP gizlilik seçenekleri formunu açar.
  static Future<void> showPrivacyOptionsForm() async {
    if (_mockMode || !_isMobilePlatform || _isFlutterTest) return;
    try {
      final dismissed = Completer<void>();
      await ConsentForm.showPrivacyOptionsForm((FormError? error) {
        if (error != null) {
          debugPrint('UMP gizlilik seçenekleri hatası: ${error.message}');
        }
        dismissed.complete();
      });
      await dismissed.future;
      await _refreshConsentState();
      if (!_canRequestAds) {
        _rewardedAd?.dispose();
        _rewardedAd = null;
        return;
      }
      await _initializeSdkIfAllowed();
    } catch (e) {
      debugPrint('Reklam tercihleri açılamadı: $e');
    }
  }

  /// Reklam isteği: kişiselleştirme yalnızca açık rızayla.
  ///
  /// - iOS: App Tracking Transparency (ATT) izni istenmediği için her zaman
  ///   kişiselleştirilmemiş reklam (`PrivacyInfo.xcprivacy` içindeki
  ///   `NSPrivacyTracking = false` ile tutarlı, Apple 5.1.2).
  /// - Android: Yalnızca kullanıcı UMP rıza formunda rıza verdiyse
  ///   ([ConsentStatus.obtained]) normal istek gönderilir; SDK verilen
  ///   tercihleri (TCF) kendisi uygular. Rıza formu gösterilmeyen bölgelerde
  ///   (ör. Türkiye, `notRequired`) kişiselleştirilmemiş reklam istenir.
  ///   Gizlilik metnindeki "kişiselleştirilmiş reklam yalnızca açık
  ///   rızanızla" taahhüdü (KVKK m.5/1) bununla karşılanır.
  @visibleForTesting
  static AdRequest buildAdRequest({
    required bool isIos,
    required ConsentStatus consentStatus,
  }) {
    final personalizedAllowed =
        !isIos && consentStatus == ConsentStatus.obtained;
    return personalizedAllowed
        ? const AdRequest()
        : const AdRequest(nonPersonalizedAds: true);
  }

  /// Bir sonraki ödüllü video reklamı önceden belleğe yükler.
  static void loadRewardedAd() {
    if (_mockMode ||
        !_isInitialized ||
        !_canRequestAds ||
        _isLoading ||
        !_isMobilePlatform) {
      return;
    }
    _isLoading = true;

    RewardedAd.load(
      adUnitId: rewardedAdUnitId,
      request: buildAdRequest(
        isIos: Platform.isIOS,
        consentStatus: _consentStatus,
      ),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _rewardedAd = ad;
          _isLoading = false;
        },
        onAdFailedToLoad: (error) {
          debugPrint('Ödüllü reklam yüklenemedi: $error');
          _rewardedAd = null;
          _isLoading = false;
        },
      ),
    );
  }

  /// Ödüllü reklamı gösterir.
  /// Reklam izlendiğinde [onUserEarnedReward] geri çağrılır.
  static Future<void> showRewardedAd({
    required VoidCallback onUserEarnedReward,
    VoidCallback? onAdDismissed,
  }) async {
    if (_mockMode ||
        (!_isInitialized && _isFlutterTest) ||
        (_isInitialized && _rewardedAd == null && _isFlutterTest)) {
      // Test simülasyonu: 100ms sonra ödülü ver
      await Future<void>.delayed(const Duration(milliseconds: 100));
      onUserEarnedReward();
      onAdDismissed?.call();
      return;
    }

    if (!_isInitialized || _rewardedAd == null) {
      onAdDismissed?.call();
      return;
    }

    _rewardedAd!.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _rewardedAd = null;
        loadRewardedAd();
        onAdDismissed?.call();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        debugPrint('Reklam gösterilemedi: $error');
        ad.dispose();
        _rewardedAd = null;
        loadRewardedAd();
        // Hata durumunda kullanıcıyı mağdur etmemek için ödülü ver
        onUserEarnedReward();
        onAdDismissed?.call();
      },
    );

    await _rewardedAd!.show(
      onUserEarnedReward: (AdWithoutView ad, RewardItem reward) {
        onUserEarnedReward();
      },
    );
  }
}
