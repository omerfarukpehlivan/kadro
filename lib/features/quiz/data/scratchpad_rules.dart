import 'dart:math' as math;
import 'dart:ui' show Offset;

import 'package:flutter/foundation.dart' show clampDouble;

/// Karalama kâğıdının yerleşim düzeni (TASK-194). Ekran türüne değil gövde ölçüsüne göre seçilir.
///
/// Web/Angular Karşılığı: `ScratchpadLayout` tür birliği (`src/domain/scratchpad.ts`).
enum ScratchpadLayout { phone, stacked, sideBySide }

/// Kullanıcının bu test oturumundaki karalama kâğıdı niyeti.
///
/// Web/Angular Karşılığı: `ScratchpadIntent` tür birliği (`src/domain/scratchpad.ts`).
enum ScratchpadIntent { none, opened, closed }

/// Çizim aracı; aynı zamanda kayıtlı çizginin türüdür (`eraser` = kısmi silgi çizgisi).
enum ScratchTool { pen, highlighter, eraser }

/// Anlamsal mürekkep rengi token'ı (tema değişiminde doğru renge dönüşür).
enum ScratchInk { ink, blue, red, green }

/// Kalem uç kalınlığı seçenekleri.
enum ScratchPenWidth { thin, medium, thick }

/// Silgi çalışma modu: kısmi silme (`partial`) veya tüm çizgi silme (`stroke`).
enum ScratchEraserMode { partial, stroke }

/// Kısmi silgi çap boyutu.
enum ScratchEraserSize { small, large }

/// Kâğıt arka plan deseni: kareli, çizgili veya düz.
enum ScratchBackground { grid, ruled, plain }

/// Ortak sabitler — `docs/parity_fixtures/scratchpad.json` `constants` ile birebir aynı.
///
/// Web/Angular Karşılığı: `SCRATCHPAD_SPEC` ve `SCRATCHPAD_ELIGIBLE_LESSONS`.
class ScratchpadSpec {
  ScratchpadSpec._();

  static const double phoneMaxWidth = 600;
  static const double sideBySidePanelRatio = 0.36;
  static const double sideBySidePanelMin = 300;
  static const double sideBySidePanelMax = 440;
  static const double stackedPanelRatio = 0.38;
  static const double stackedPanelMin = 200;
  static const double stackedPanelMax = 420;
  static const double phoneOverlayRatio = 0.65;

  static const double penThin = 2;
  static const double penMedium = 3.5;
  static const double penThick = 6;
  static const double highlighterWidth = 18;
  static const double highlighterOpacity = 0.35;
  static const double eraserSmall = 16;
  static const double eraserLarge = 40;
  static const double strokeEraserRadius = 10;
  static const int maxPagesPerQuestion = 5;
  static const int maxUndoPerPage = 100;
  static const double minPointDistance = 1;
  static const double gridSpacing = 24;
  static const double ruledSpacing = 32;

  static const List<String> eligibleLessons = [
    'Matematik & Geometri',
    'Matematik',
    'Geometri',
    'Sayısal Yetenek',
    'Sayısal Mantık',
    'İstatistik',
    'Muhasebe',
    'İktisat',
    'Fizik',
    'Kimya',
  ];

  /// Kalem kalınlık enum değerini mantıksal piksel cinsinden döner.
  static double penWidthOf(ScratchPenWidth w) => switch (w) {
    ScratchPenWidth.thin => penThin,
    ScratchPenWidth.medium => penMedium,
    ScratchPenWidth.thick => penThick,
  };

  /// Kısmi silgi boyut enum değerini mantıksal piksel çapı olarak döner.
  static double eraserSizeOf(ScratchEraserSize s) => switch (s) {
    ScratchEraserSize.small => eraserSmall,
    ScratchEraserSize.large => eraserLarge,
  };
}

/// Karalama kâğıdının saf (yan etkisiz) kuralları.
///
/// Web/Angular Karşılığı: `src/domain/scratchpad.ts` saf domain fonksiyonları.
class ScratchpadRules {
  ScratchpadRules._();

  /// Gövde genişlik ve yüksekliğine göre 3 yerleşim düzeninden birini seçer.
  static ScratchpadLayout resolveLayout(double width, double height) {
    if (width < ScratchpadSpec.phoneMaxWidth) return ScratchpadLayout.phone;
    if (width > height) return ScratchpadLayout.sideBySide;
    return ScratchpadLayout.stacked;
  }

  /// Yan yana düzende sol soru panelinin genişliğini hesaplar (`300..440`).
  static double sideBySidePanelWidth(double width) => clampDouble(
    (width * ScratchpadSpec.sideBySidePanelRatio).roundToDouble(),
    ScratchpadSpec.sideBySidePanelMin,
    ScratchpadSpec.sideBySidePanelMax,
  );

  /// Üst üste düzende açık soru panelinin yüksekliğini hesaplar (`200..420`).
  static double stackedPanelHeight(double height) => clampDouble(
    (height * ScratchpadSpec.stackedPanelRatio).roundToDouble(),
    ScratchpadSpec.stackedPanelMin,
    ScratchpadSpec.stackedPanelMax,
  );

  /// Telefon düzeninde kâğıt üstüne açılan soru katmanının maksimum yüksekliği.
  static double phoneOverlayMaxHeight(double height) =>
      (height * ScratchpadSpec.phoneOverlayRatio).roundToDouble();

  /// Sorunun karalama kâğıdına uygun olup olmadığını belirler.
  static bool isEligible({required String lesson, required bool hasFigure}) =>
      hasFigure || ScratchpadSpec.eligibleLessons.contains(lesson.trim());

  /// Niyet, otomatik açma tercihi, uygunluk ve düzene göre görünürlüğü hesaplar.
  static bool shouldShow({
    required ScratchpadIntent intent,
    required bool autoOpen,
    required bool eligible,
    required ScratchpadLayout layout,
  }) {
    if (!eligible) return false;
    return switch (intent) {
      ScratchpadIntent.opened => true,
      ScratchpadIntent.closed => false,
      ScratchpadIntent.none => autoOpen && layout != ScratchpadLayout.phone,
    };
  }

  /// Yeni nokta son noktadan en az `minPointDistance` (1 px) uzaksa `true` döner.
  static bool shouldAppendPoint(Offset last, Offset next) =>
      (next - last).distance >= ScratchpadSpec.minPointDistance;

  /// Belgeye yeni sayfa eklenip eklenemeyeceğini denetler (en çok 5, son sayfa dolu).
  static bool canAddPage({
    required int pageCount,
    required bool lastPageEmpty,
  }) => pageCount < ScratchpadSpec.maxPagesPerQuestion && !lastPageEmpty;

  /// Bir [p] noktasının [a]-[b] doğru parçasına en kısa Öklid uzaklığını döner.
  static double distanceToSegment(Offset p, Offset a, Offset b) {
    final ab = b - a;
    final len2 = ab.dx * ab.dx + ab.dy * ab.dy;
    if (len2 == 0) return (p - a).distance;
    final t = clampDouble(
      ((p.dx - a.dx) * ab.dx + (p.dy - a.dy) * ab.dy) / len2,
      0,
      1,
    );
    return (p - Offset(a.dx + ab.dx * t, a.dy + ab.dy * t)).distance;
  }

  /// Tüm çizgi silgisinin bir çizgiye isabet edip etmediğini kontrol eder.
  static bool strokeHitByEraser({
    required List<Offset> points,
    required double strokeWidth,
    required Offset center,
    required double radius,
  }) {
    if (points.isEmpty) return false;
    final threshold = radius + strokeWidth / 2;
    if (points.length == 1) {
      return (center - points.first).distance <= threshold;
    }
    for (var i = 0; i < points.length - 1; i++) {
      if (distanceToSegment(center, points[i], points[i + 1]) <= threshold) {
        return true;
      }
    }
    return false;
  }

  /// Hızlı silgi hareketinde atlamayı önlemek için ara örnekleme noktaları üretir.
  static List<Offset> sweepSamples(Offset from, Offset to, double radius) {
    final d = (to - from).distance;
    final steps = math.max(1, (d / (radius / 2)).ceil());
    return [for (var i = 1; i <= steps; i++) Offset.lerp(from, to, i / steps)!];
  }
}
