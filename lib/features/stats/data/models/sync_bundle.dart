/// `get_sync_bundle` RPC'sinin döndürdüğü açılış paketi (`TASK-189`).
///
/// Açılışta profil, plan, oturumlar, yanlış defteri, kart tekrarları, konu
/// anlatımı ilerlemesi, ustalık ve yarım test tek istekte gelir. `since` ile
/// istendiğinde o andan beri değişmeyen bölümler pakette **yer almaz**; istemci
/// yalnızca pakette bulunan bölümleri yerel duruma uygular
/// (`docs/parity_fixtures/sync_bundle.json`).
///
/// Angular/Web karşılığı: uygulama açılışında tek `GET /bootstrap` çağrısı yapan
/// `APP_INITIALIZER` ve onun döndürdüğü DTO.
class SyncBundle {
  /// Paketin bilinen bölüm adları (sunucu sözleşmesiyle aynı sırada).
  static const List<String> sectionNames = [
    'profile',
    'planner',
    'sessions',
    'mistakes',
    'flashcard_reviews',
    'topic_lesson_progress',
    'mastery',
    'active_attempt',
  ];

  /// Sunucu saati: bir sonraki artımlı istekte `p_since` olarak gönderilir.
  final DateTime serverTime;

  /// Sunucunun çözdüğü aktif sınav kapsamı (`lisans_gygk` vb.).
  final String scope;

  final Map<String, dynamic> _raw;

  const SyncBundle._(this.serverTime, this.scope, this._raw);

  /// RPC yanıtını ayrıştırır; `server_time` yoksa veya biçim bozuksa `null`.
  static SyncBundle? tryParse(Object? raw) {
    if (raw is! Map) return null;
    final map = Map<String, dynamic>.from(raw);
    final rawTime = map['server_time'];
    final serverTime = rawTime is String ? DateTime.tryParse(rawTime) : null;
    if (serverTime == null) return null;
    final scope = (map['scope'] as String?)?.trim();
    return SyncBundle._(
      serverTime.toUtc(),
      (scope == null || scope.isEmpty) ? 'lisans_gygk' : scope,
      map,
    );
  }

  /// Bölüm pakette var mı? (Değişmeyen bölümlerin anahtarı yoktur.)
  bool has(String section) => _raw.containsKey(section);

  /// Pakette bulunan bölümlerin adları (sözleşme sırasıyla).
  List<String> get presentSections =>
      sectionNames.where(_raw.containsKey).toList(growable: false);

  Map<String, dynamic>? _map(Object? value) =>
      value is Map ? Map<String, dynamic>.from(value) : null;

  List<Map<String, dynamic>> _rows(Object? value) => value is List
      ? value
            .whereType<Map>()
            .map((e) => Map<String, dynamic>.from(e))
            .toList(growable: false)
      : const [];

  /// Profil satırı (planner_state hariç).
  Map<String, dynamic>? get profile => _map(_raw['profile']);

  /// `profiles.planner_state` (plan bölümü yoksa `null`).
  Map<String, dynamic>? get plannerState {
    final planner = _map(_raw['planner']);
    return planner == null ? null : _map(planner['planner_state']);
  }

  /// Çalışma planı görevleri (plan bölümü yoksa boş).
  List<Map<String, dynamic>> get studyTasks =>
      _rows(_map(_raw['planner'])?['study_tasks']);

  /// Kapsamdaki son 50 oturum.
  List<Map<String, dynamic>> get sessions => _rows(_raw['sessions']);

  /// Açık (çözülmemiş) yanlışlar: `user_mistakes` satırları.
  List<Map<String, dynamic>> get openMistakes =>
      _rows(_map(_raw['mistakes'])?['open']);

  /// Son değişimden bu yana çözülmüş yanlışlar: `{question_id, exam_scope, resolved_at}`.
  List<Map<String, dynamic>> get resolvedMistakes =>
      _rows(_map(_raw['mistakes'])?['resolved']);

  /// Kapsamdaki bilgi kartı Leitner kayıtları.
  List<Map<String, dynamic>> get flashcardReviews =>
      _rows(_raw['flashcard_reviews']);

  /// Konu anlatımı bölüm ilerlemeleri.
  List<Map<String, dynamic>> get topicLessonProgress =>
      _rows(_raw['topic_lesson_progress']);

  /// Kapsamdaki konu ustalık satırları.
  List<Map<String, dynamic>> get mastery => _rows(_raw['mastery']);

  /// Yarım test satırı (yoksa `null`).
  Map<String, dynamic>? get activeAttempt => _map(_raw['active_attempt']);

  /// Kullanıcının kademeli reklam durumu (`user_ad_state`, TASK-193).
  Map<String, dynamic>? get adState => _map(_raw['ad_state']);

  /// Sunucu reklam politikası yapılandırması (`app_config.ad_policy`, TASK-193).
  Map<String, dynamic>? get adPolicy => _map(_raw['ad_policy']);
}
