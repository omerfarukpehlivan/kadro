/// Yarım kalan bir testin cihazlar arası taşınabilir anlık görüntüsü (`TASK-187`).
///
/// Supabase `public.user_active_attempts` satırıyla birebir aynı alan adlarını
/// (snake_case) kullanır; web istemcisi de aynı biçimi okur/yazar
/// (`docs/parity_fixtures/active_attempt.json`).
///
/// Web/Angular karşılığı: sunucuya kaydedilen bir "form taslağı" (draft) DTO'su.
class ActiveAttempt {
  /// `exam_scope` değerinin ait olduğu sınav ailesinin anahtarı (`TASK-203`).
  ///
  /// "Kaldığınız yerden devam edin" kartı yalnız aktif aileye ait yarım testi
  /// gösterir; böylece E-KPSS'deyken açılan bir B Grubu testi E-KPSS
  /// istatistiğine yazılmaz. Web `examFamilyForScope` ile eşleniktir
  /// (`docs/parity_fixtures/active_attempt.json` → `familyCases`).
  static String examFamilyKeyForScope(String scope) {
    final s = scope.trim().toLowerCase();
    if (s.startsWith('ekpss')) return 'ekpss';
    if (s.startsWith('dhbt')) return 'dhbt';
    if (s.startsWith('meb_ags')) return 'meb_ags';
    if (s.startsWith('a_grubu')) return 'a_grubu';
    return 'b_grubu';
  }

  /// Bu yarım test verilen sınav ailesine (`KpssExamFamily.key`) mi ait?
  bool belongsToFamily(String familyKey) =>
      examFamilyKeyForScope(examScope) == familyKey;

  /// Deneme kimliği; test bitince aynı id `quiz_sessions.id` olarak kullanılır.
  final String attemptId;
  final String examScope;

  /// Kaydı son yazan platform: `mobile` veya `web`.
  final String platform;
  final String title;

  /// `topic_quiz`, `mock_exam`, `trap_hunt` vb.
  final String sessionMode;

  /// `learning` (çözümü anında gör) veya `exam` (sona kadar gizli).
  final String quizMode;

  /// Soruların sırası korunmuş kimlik listesi.
  final List<String> questionIds;

  /// Soru sırası → seçilen şık indeksi (0 tabanlı).
  final Map<int, int> answers;

  /// Öğrenme modunda onaylanmış (çözümü görülmüş) soru sıraları.
  final Set<int> confirmed;
  final Set<int> flagged;
  final int currentIndex;
  final int maxReachedIndex;

  /// Süreli testlerde toplam süre (saniye); süresizse `null`.
  final int? durationSeconds;
  final int elapsedSeconds;

  /// Ders/konu filtresi, deneme numarası, görev id'si gibi yardımcı bilgiler.
  final Map<String, dynamic> context;
  final DateTime startedAt;
  final DateTime updatedAt;

  const ActiveAttempt({
    required this.attemptId,
    required this.examScope,
    required this.platform,
    required this.title,
    required this.sessionMode,
    required this.quizMode,
    required this.questionIds,
    required this.answers,
    required this.confirmed,
    required this.flagged,
    required this.currentIndex,
    required this.maxReachedIndex,
    required this.durationSeconds,
    required this.elapsedSeconds,
    required this.context,
    required this.startedAt,
    required this.updatedAt,
  });

  /// Süreli testte kalan süre; süresizse `null`.
  int? get remainingSeconds {
    final total = durationSeconds;
    if (total == null || total <= 0) return null;
    return (total - elapsedSeconds).clamp(0, total);
  }

  /// Cevaplanmış (şık seçilmiş) soru sayısı.
  int get answeredCount => answers.length;

  bool get isExamMode => quizMode == 'exam';

  /// `context['lesson']` gibi yardımcı alanlar için güvenli okuma.
  String? contextString(String key) {
    final value = context[key];
    if (value == null) return null;
    final text = value.toString().trim();
    return text.isEmpty ? null : text;
  }

  int? contextInt(String key) {
    final value = context[key];
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '');
  }

  Map<String, dynamic> toJson() => {
    'attempt_id': attemptId,
    'exam_scope': examScope,
    'platform': platform,
    'title': title,
    'session_mode': sessionMode,
    'quiz_mode': quizMode,
    'question_ids': questionIds,
    'answers': {for (final e in answers.entries) '${e.key}': e.value},
    'confirmed': (confirmed.toList()..sort()),
    'flagged': (flagged.toList()..sort()),
    'current_index': currentIndex,
    'max_reached_index': maxReachedIndex,
    'duration_seconds': durationSeconds,
    'elapsed_seconds': elapsedSeconds,
    'context': context,
    'started_at': startedAt.toUtc().toIso8601String(),
    'updated_at': updatedAt.toUtc().toIso8601String(),
  };

  /// Supabase satırı veya yerel JSON'dan nesne üretir. Bozuk veride `null` döner.
  static ActiveAttempt? tryParse(Map<String, dynamic>? json) {
    if (json == null) return null;
    try {
      final ids =
          (json['question_ids'] as List?)
              ?.map((e) => e.toString())
              .where((e) => e.isNotEmpty)
              .toList() ??
          const <String>[];
      final attemptId = json['attempt_id']?.toString() ?? '';
      if (ids.isEmpty || attemptId.isEmpty) return null;

      final answers = <int, int>{};
      final rawAnswers = json['answers'];
      if (rawAnswers is Map) {
        for (final entry in rawAnswers.entries) {
          final index = int.tryParse(entry.key.toString());
          final option = entry.value is num
              ? (entry.value as num).toInt()
              : int.tryParse(entry.value?.toString() ?? '');
          if (index != null &&
              option != null &&
              index >= 0 &&
              index < ids.length &&
              option >= 0) {
            answers[index] = option;
          }
        }
      }

      Set<int> parseIndexSet(Object? raw) {
        if (raw is! List) return <int>{};
        return raw
            .map((e) => e is num ? e.toInt() : int.tryParse(e.toString()))
            .whereType<int>()
            .where((i) => i >= 0 && i < ids.length)
            .toSet();
      }

      int clampIndex(Object? raw) {
        final value = raw is num ? raw.toInt() : int.tryParse('$raw') ?? 0;
        return value.clamp(0, ids.length - 1);
      }

      final duration = json['duration_seconds'];
      final rawContext = json['context'];
      final now = DateTime.now().toUtc();
      return ActiveAttempt(
        attemptId: attemptId,
        examScope: (json['exam_scope'] as String?)?.trim().isNotEmpty == true
            ? (json['exam_scope'] as String).trim()
            : 'lisans_gk',
        platform: json['platform'] == 'web' ? 'web' : 'mobile',
        title: (json['title'] as String?)?.trim().isNotEmpty == true
            ? (json['title'] as String).trim()
            : 'Test',
        sessionMode: (json['session_mode'] as String?) ?? 'topic_quiz',
        quizMode: json['quiz_mode'] == 'exam' ? 'exam' : 'learning',
        questionIds: ids,
        answers: answers,
        confirmed: parseIndexSet(json['confirmed']),
        flagged: parseIndexSet(json['flagged']),
        currentIndex: clampIndex(json['current_index']),
        maxReachedIndex: clampIndex(json['max_reached_index']),
        durationSeconds: duration is num && duration > 0
            ? duration.toInt()
            : null,
        elapsedSeconds: (json['elapsed_seconds'] is num)
            ? (json['elapsed_seconds'] as num).toInt().clamp(0, 86400)
            : 0,
        context: rawContext is Map
            ? Map<String, dynamic>.from(rawContext)
            : <String, dynamic>{},
        startedAt:
            DateTime.tryParse(json['started_at']?.toString() ?? '')?.toUtc() ??
            now,
        updatedAt:
            DateTime.tryParse(json['updated_at']?.toString() ?? '')?.toUtc() ??
            now,
      );
    } catch (_) {
      return null;
    }
  }
}
