/// Ana sayfanın en üstündeki karşılama metnini saate ve kullanıcının adına göre üretir.
///
/// Web/Angular benzetmesi: Bileşenin dışında tutulan saf bir `pipe` gibidir; aynı
/// saat ve isimle her zaman aynı metni döner, bu yüzden widget'tan bağımsız test edilir.
class HomeGreeting {
  HomeGreeting._();

  /// Gerçek bir isim taşımayan, kimlik doğrulama katmanının yer tutucu adları.
  static const Set<String> _placeholderNames = {
    'Memur Adayı',
    'Google ile Giriş Yapan Aday',
    'Apple ile Giriş Yapan Aday',
  };

  /// Kullanıcı adı veya e-posta parçası gibi görünen değerleri ayıklar
  /// (ör. `pehlivan.omer`, `aday_2027`).
  static final RegExp _handleLike = RegExp(r'[@._\d]');

  /// Saate göre selam: 05:00–11:59 "Günaydın", 12:00–17:59 "Hoş geldiniz",
  /// 18:00–04:59 "İyi akşamlar".
  static String salutationFor(DateTime time) {
    final hour = time.hour;
    if (hour >= 5 && hour < 12) return 'Günaydın';
    if (hour >= 12 && hour < 18) return 'Hoş geldiniz';
    return 'İyi akşamlar';
  }

  /// Görünen addan hitapta kullanılacak ilk adı çıkarır.
  ///
  /// Ad yoksa, yer tutucuysa veya kullanıcı adı / e-posta gibi görünüyorsa `null`
  /// döner; böylece "Günaydın, pehlivan.omer" gibi yapay bir hitap oluşmaz.
  static String? firstNameFrom(String? displayName) {
    final trimmed = displayName?.trim() ?? '';
    if (trimmed.isEmpty || _placeholderNames.contains(trimmed)) return null;
    if (_handleLike.hasMatch(trimmed)) return null;

    final first = trimmed.split(RegExp(r'\s+')).first;
    if (first.length < 2) return null;
    return _capitalizeTurkish(first);
  }

  /// "İyi akşamlar, Ömer" ya da ad bilinmiyorsa yalnızca "İyi akşamlar".
  static String build({required DateTime time, String? displayName}) {
    final salutation = salutationFor(time);
    final name = firstNameFrom(displayName);
    return name == null ? salutation : '$salutation, $name';
  }

  /// Dart'ın `toUpperCase` metodu Türkçe değildir ("i" → "I" yapar); ilk harfi
  /// Türkçe kurala göre büyütür ("i" → "İ", "ı" → "I").
  static String _capitalizeTurkish(String word) {
    final head = word.substring(0, 1);
    final upperHead = switch (head) {
      'i' => 'İ',
      'ı' => 'I',
      _ => head.toUpperCase(),
    };
    return '$upperHead${word.substring(1)}';
  }
}
