import 'package:flutter/material.dart';
import 'package:kadro/core/services/purchase_service.dart';
import 'package:kadro/shared/widgets/legal_document_viewer_screen.dart';

/// Paywall'da satın alma butonunun hemen altında duran zorunlu abonelik
/// bilgilendirmesi (Apple 3.1.2, Google Play Abonelik politikası — TASK-164).
///
/// Seçili plana göre fiyat, dönem, otomatik yenileme ve iptal yolunu söyler;
/// Kullanım Koşulları ve Gizlilik Politikası bağlantılarını gösterir.
class SubscriptionTermsNotice extends StatelessWidget {
  final SubscriptionPlan plan;

  /// Mağazadan (StoreKit / Play Billing) gelen yerelleştirilmiş fiyat metni.
  /// Boşsa [SubscriptionPlan.priceText] varsayılanına düşer.
  final String? localizedPrice;

  const SubscriptionTermsNotice({
    super.key,
    required this.plan,
    this.localizedPrice,
  });

  /// Seçili plan için gösterilecek bilgilendirme metni.
  ///
  /// [isIos] mağaza adını ve iptal yolunu belirler.
  static String termsText(
    SubscriptionPlan plan, {
    required bool isIos,
    String? localizedPrice,
  }) {
    final store = isIos ? 'App Store' : 'Google Play';
    final cancelPath = isIos
        ? 'Ayarlar > Apple Kimliği > Abonelikler'
        : 'Google Play Store > Ödemeler ve abonelikler > Abonelikler';
    final effectivePrice =
        (localizedPrice != null && localizedPrice.trim().isNotEmpty)
            ? localizedPrice.trim()
            : plan.priceText.split(' /').first;
    switch (plan) {
      case SubscriptionPlan.monthly:
      case SubscriptionPlan.yearly:
        final period = plan == SubscriptionPlan.monthly ? 'ay' : 'yıl';
        return 'Ödeme, satın alma onayıyla $store hesabınızdan alınır. '
            'Abonelik her $period $effectivePrice olarak '
            'otomatik yenilenir; dönem bitiminden en az 24 saat önce iptal '
            'edilmezse yeni dönem ücretlendirilir. İstediğin zaman '
            '$cancelPath menüsünden iptal edebilirsin.';
      case SubscriptionPlan.lifetime:
        return 'Tek seferlik ödemedir ($effectivePrice) ve otomatik yenilenmez. Ödeme, satın '
            'alma onayıyla $store hesabınızdan alınır; PRO erişimi hedef '
            'sınav gününe kadar geçerlidir.';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    // `Theme.of(context).platform`, testlerde de değiştirilebilen platform
    // bilgisidir (Angular'da enjekte edilen bir `PLATFORM_ID` gibi).
    final isIos = theme.platform == TargetPlatform.iOS;
    final linkStyle = theme.textTheme.labelSmall?.copyWith(
      color: colorScheme.primary,
      fontWeight: FontWeight.w600,
      decoration: TextDecoration.underline,
    );

    return Column(
      key: const ValueKey('paywall_subscription_terms'),
      children: [
        Text(
          termsText(plan, isIos: isIos, localizedPrice: localizedPrice),
          textAlign: TextAlign.center,
          style: theme.textTheme.labelSmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w400,
            height: 1.4,
          ),
        ),
        Wrap(
          alignment: WrapAlignment.center,
          children: [
            TextButton(
              onPressed: () =>
                  LegalDocumentViewerScreen.showTermsOfService(context),
              child: Text('Kullanım Koşulları', style: linkStyle),
            ),
            TextButton(
              onPressed: () =>
                  LegalDocumentViewerScreen.showPrivacyPolicy(context),
              child: Text('Gizlilik Politikası', style: linkStyle),
            ),
          ],
        ),
      ],
    );
  }
}
