import 'dart:math';

/// RFC 4122 sürüm 4 (rastgele) UUID üretir.
///
/// Web/Angular karşılığı: tarayıcıdaki `crypto.randomUUID()`.
/// Test oturumu ve yarım test kaydı için istemcide kimlik üretmek, aynı kaydın
/// çevrimdışı kuyruktan ikinci kez gönderilmesini sunucuda zararsız kılar
/// (idempotency: aynı id → aynı satır).
String generateUuidV4([Random? random]) {
  final rng = random ?? Random.secure();
  final bytes = List<int>.generate(16, (_) => rng.nextInt(256));
  bytes[6] = (bytes[6] & 0x0f) | 0x40; // sürüm 4
  bytes[8] = (bytes[8] & 0x3f) | 0x80; // RFC 4122 varyantı
  final hex = bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  return '${hex.substring(0, 8)}-${hex.substring(8, 12)}-'
      '${hex.substring(12, 16)}-${hex.substring(16, 20)}-${hex.substring(20)}';
}

/// Metnin geçerli bir UUID olup olmadığını kontrol eder.
bool isUuid(String value) => _uuidPattern.hasMatch(value.trim());

final RegExp _uuidPattern = RegExp(
  r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$',
  caseSensitive: false,
);
