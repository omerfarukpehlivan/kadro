/// Tek bir profil güncellemesinde (`profiles.total_xp`) izin verilen
/// maksimum XP artışı (`TASK-186` Ortak Sözleşme: 120 soruluk deneme × 15 XP).
///
/// Web/Angular Karşılığı: `MAX_XP_PER_PROFILE_UPDATE = 1800` (`src/domain/question.ts`).
const int maxXpPerProfileUpdate = 1800;

/// Tek bir soru cevabından kazanılan XP değerini döner:
/// doğru 15, yanlış 5, boş 0.
///
/// Web/Angular Karşılığı: `calculateEarnedXp` birim kuralı (`src/domain/question.ts`).
int xpForAnswer({required bool isCorrect, bool isEmpty = false}) {
  if (isEmpty) return 0;
  return isCorrect ? 15 : 5;
}

/// Bir test/oturum sonucundaki doğru ve yanlış sayılarından toplam XP'yi hesaplar.
/// Yalnızca `quiz_sessions.earned_xp` bilgi alanı için kullanılır; XP kullanıcıya
/// yalnızca cevap başına (`recordAnswer`) bir kez verilir.
///
/// Web/Angular Karşılığı: `calculateEarnedXp(correct, wrong)` (`src/domain/question.ts`).
int xpForResult({required int correct, required int wrong}) {
  final safeCorrect = correct < 0 ? 0 : correct;
  final safeWrong = wrong < 0 ? 0 : wrong;
  return safeCorrect * 15 + safeWrong * 5;
}

/// Tek bir profil güncellemesinde XP artışını `0..1800` aralığına sınırlar.
///
/// Web/Angular Karşılığı: `capXpForProfileUpdate(rawXp)` (`src/domain/question.ts`).
int capXpForProfileUpdate(int rawXp) {
  if (rawXp <= 0) return 0;
  if (rawXp >= maxXpPerProfileUpdate) return maxXpPerProfileUpdate;
  return rawXp;
}
