import 'package:flutter_test/flutter_test.dart';
import 'package:kadro/features/profile/data/user_preferences_notifier.dart';
import 'package:kadro/features/quiz/data/models/quiz_font_size.dart';

void main() {
  group('Soru yazı boyutu (web ile eşlenik)', () {
    test('Büyük = yüksek okunabilirlik; diğerleri değil', () {
      expect(
        const UserPreferencesState(quizFontSize: QuizFontSize.large)
            .highReadabilityMode,
        isTrue,
      );
      expect(const UserPreferencesState().highReadabilityMode, isFalse);
      expect(
        const UserPreferencesState(quizFontSize: QuizFontSize.compact)
            .highReadabilityMode,
        isFalse,
      );
    });

    test('JSON gidiş-dönüş ve eski kayıt uyumluluğu', () {
      final saved = const UserPreferencesState(
        quizFontSize: QuizFontSize.compact,
      ).toJson();
      expect(
        UserPreferencesState.fromJson(saved).quizFontSize,
        QuizFontSize.compact,
      );
      // Eski sürümde yalnızca highReadabilityMode vardı.
      final legacy = <String, dynamic>{'highReadabilityMode': true};
      expect(
        UserPreferencesState.fromJson(legacy).quizFontSize,
        QuizFontSize.large,
      );
      expect(
        UserPreferencesState.fromJson(<String, dynamic>{}).quizFontSize,
        QuizFontSize.standard,
      );
    });
  });
}
