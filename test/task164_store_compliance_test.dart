import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kadro/core/services/ad_service.dart';
import 'package:kadro/core/services/notification_service.dart';
import 'package:kadro/features/profile/presentation/widgets/profile_privacy_tiles.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// TASK-164: Bildirim izni ve reklam gizlilik seçenekleri girişleri.
void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    AdService.resetForTest();
  });

  Widget host(Widget child) => MaterialApp(
    home: Scaffold(body: ListView(children: [child])),
  );

  testWidgets(
    'Hatırlatma açılmak istenip izin alınamazsa anahtar kapalı kalır ve neden söylenir',
    (tester) async {
      await tester.pumpWidget(host(const DailyReminderTile()));
      await tester.pumpAndSettle();

      final switchFinder = find.byKey(
        const ValueKey('profile_daily_reminder_switch'),
      );
      expect(tester.widget<SwitchListTile>(switchFinder).value, isFalse);

      // Test ortamında platform eklentisi yok; izin "verilmedi" sayılır.
      await tester.tap(switchFinder);
      await tester.pumpAndSettle();

      expect(tester.widget<SwitchListTile>(switchFinder).value, isFalse);
      expect(find.textContaining('Bildirim izni verilmedi'), findsOneWidget);
      expect(await NotificationService.isDailyReminderEnabled(), isFalse);
    },
  );

  testWidgets(
    'Reklam tercihleri girişi yalnızca UMP gerekli dediğinde görünür',
    (tester) async {
      await tester.pumpWidget(host(const AdPrivacyOptionsTile()));
      expect(find.text('Reklam tercihlerini değiştir'), findsNothing);

      AdService.privacyOptionsRequired.value = true;
      await tester.pump();
      expect(find.text('Reklam tercihlerini değiştir'), findsOneWidget);
    },
  );
}
