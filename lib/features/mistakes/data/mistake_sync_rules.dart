/// Yanlış defterinin bulut ↔ cihaz birleştirme kuralları (`TASK-189`).
///
/// Saf (pure) fonksiyonlardır; web'deki `src/domain/mistake-sync.ts` ile
/// `docs/parity_fixtures/sync_bundle.json` üzerinden birebir eşleniktir.
///
/// Angular/Web karşılığı: bileşenden bağımsız, test edilebilir bir
/// `merge-strategy.ts` yardımcı modülü.
class MistakeLeitnerState {
  final int box;
  final DateTime nextReviewAt;
  final int streak;

  const MistakeLeitnerState({
    required this.box,
    required this.nextReviewAt,
    required this.streak,
  });
}

/// [resolveMistakeMerge] sonucu: hangi kaynağın kazandığı ve Leitner durumu.
class MistakeMergeResult {
  /// `'local'` veya `'cloud'`.
  final String source;
  final MistakeLeitnerState state;

  const MistakeMergeResult(this.source, this.state);
}

class MistakeSyncRules {
  MistakeSyncRules._();

  /// Buluttaki açık kayıt ile yerel kaydı birleştirir.
  ///
  /// Kural: yerel kayıt yoksa, yerelin değişiklik zamanı yoksa ya da bulut
  /// `updated_at >= yerel değişiklik zamanı` ise bulut kazanır; aksi halde yerel.
  static MistakeMergeResult resolveMistakeMerge({
    MistakeLeitnerState? local,
    DateTime? localChangedAt,
    required MistakeLeitnerState cloud,
    required DateTime? cloudUpdatedAt,
  }) {
    if (local == null ||
        localChangedAt == null ||
        cloudUpdatedAt == null ||
        !cloudUpdatedAt.isBefore(localChangedAt)) {
      return MistakeMergeResult('cloud', cloud);
    }
    return MistakeMergeResult('local', local);
  }

  /// Bulutta çözülmüş bir soru yerelden silinmeli mi?
  ///
  /// Yerelde değişiklik zamanı yoksa veya çözüm ondan daha yeni/eşitse silinir;
  /// yerelde çözümden sonra yeniden yanlış yapıldıysa kalır.
  static bool shouldRemoveResolved({
    required DateTime? localChangedAt,
    required DateTime resolvedAt,
  }) {
    if (localChangedAt == null) return true;
    return !resolvedAt.isBefore(localChangedAt);
  }
}
