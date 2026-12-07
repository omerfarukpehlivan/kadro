/// Soru metni yazı boyutu. Web'deki "Soru Yazı Boyutu (Punto)" ile aynı üç
/// seçenek: Kompakt / Standart / Büyük.
///
/// [large] aynı zamanda "Yüksek Okunabilirlik (E-KPSS)" modudur: metin 1,2x
/// büyür ve kontrast çerçevesi güçlenir. Web'de de "Büyük" = yüksek
/// okunabilirlik olarak kaydedilir (`high_readability_mode`).
///
/// Angular/Web Karşılığı: `type QuizFontSize = "compact" | "standard" | "large"`.
enum QuizFontSize {
  compact('Kompakt', 'Küçük metin, ekranda daha çok soru', 0.92),
  standard('Standart', 'Varsayılan yazı boyutu', 1.0),
  large(
    'Büyük (Yüksek Okunabilirlik)',
    'Metni büyütür, kontrast çerçevesini güçlendirir (E-KPSS modu)',
    1.2,
  );

  final String label;
  final String description;

  /// Soru ekranında metne uygulanan ek ölçek çarpanı.
  final double scale;

  const QuizFontSize(this.label, this.description, this.scale);

  static QuizFontSize fromName(
    String? name, {
    bool legacyHighReadability = false,
  }) {
    for (final v in QuizFontSize.values) {
      if (v.name == name) return v;
    }
    return legacyHighReadability ? QuizFontSize.large : QuizFontSize.standard;
  }
}
