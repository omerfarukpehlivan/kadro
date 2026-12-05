/// Misafir verisini hesaba aktarma paketi kuralları (`TASK-189`,
/// `import_guest_progress` RPC'si).
///
/// Misafirken biriken oturum, yanlış, kart tekrarı, konu anlatımı ilerlemesi ve
/// XP, giriş yapıldığında tek pakette sunucuya gönderilir. Sınırlar ve kesme
/// kuralı web'deki `src/domain/guest-import.ts` ile
/// `docs/parity_fixtures/guest_import.json` üzerinden eşleniktir.
///
/// Angular/Web karşılığı: bir HTTP isteğinin gövdesini kuran saf `PayloadBuilder`.
class GuestImportLimits {
  GuestImportLimits._();

  static const int sessions = 200;
  static const int mistakes = 300;
  static const int flashcardReviews = 1000;
  static const int topicLessons = 1000;
  static const int xpPer24h = 1800;
}

/// Sunucuya gönderilecek misafir aktarım paketi.
class GuestImportPayload {
  final int xp;
  final List<Map<String, dynamic>> sessions;
  final List<Map<String, dynamic>> mistakes;
  final List<Map<String, dynamic>> flashcardReviews;
  final List<Map<String, dynamic>> topicLessons;
  final Map<String, dynamic>? adState;

  const GuestImportPayload({
    required this.xp,
    required this.sessions,
    required this.mistakes,
    required this.flashcardReviews,
    required this.topicLessons,
    this.adState,
  });

  /// Paket kurallarını uygular: XP en az 0; listeler [dateOf] alanına göre
  /// en yeniden eskiye sıralanıp sınırda kesilir.
  factory GuestImportPayload.build({
    required int xp,
    List<Map<String, dynamic>> sessions = const [],
    List<Map<String, dynamic>> mistakes = const [],
    List<Map<String, dynamic>> flashcardReviews = const [],
    List<Map<String, dynamic>> topicLessons = const [],
    Map<String, dynamic>? adState,
  }) {
    return GuestImportPayload(
      xp: xp < 0 ? 0 : xp,
      sessions: newestFirst(
        sessions,
        'completed_at',
        GuestImportLimits.sessions,
      ),
      mistakes: newestFirst(
        mistakes,
        'last_wrong_at',
        GuestImportLimits.mistakes,
      ),
      flashcardReviews: newestFirst(
        flashcardReviews,
        'last_reviewed_at',
        GuestImportLimits.flashcardReviews,
      ),
      topicLessons: newestFirst(
        topicLessons,
        'last_opened_at',
        GuestImportLimits.topicLessons,
      ),
      adState: adState,
    );
  }

  /// Aktarılacak hiçbir şey yoksa `true`.
  bool get isEmpty =>
      xp <= 0 &&
      sessions.isEmpty &&
      mistakes.isEmpty &&
      flashcardReviews.isEmpty &&
      topicLessons.isEmpty &&
      (adState == null || adState!.isEmpty);

  /// RPC gövdesi (`p_payload`).
  Map<String, dynamic> toJson(String importId) => {
    'import_id': importId,
    'xp': xp,
    'sessions': sessions,
    'mistakes': mistakes,
    'flashcard_reviews': flashcardReviews,
    'topic_lessons': topicLessons,
    if (adState != null && adState!.isNotEmpty) 'ad_state': adState,
  };

  /// [rows] listesini [field] tarihine göre en yeniden eskiye sıralar ve
  /// [limit] kadarını bırakır (tarihi olmayanlar en sona).
  static List<Map<String, dynamic>> newestFirst(
    List<Map<String, dynamic>> rows,
    String field,
    int limit,
  ) {
    DateTime? at(Map<String, dynamic> row) {
      final raw = row[field];
      return raw is String ? DateTime.tryParse(raw) : null;
    }

    final sorted = List<Map<String, dynamic>>.from(rows)
      ..sort((a, b) {
        final da = at(a);
        final db = at(b);
        if (da == null && db == null) return 0;
        if (da == null) return 1;
        if (db == null) return -1;
        return db.compareTo(da);
      });
    return sorted.length > limit ? sorted.sublist(0, limit) : sorted;
  }
}
