# 🎯 Sınavist

**KPSS hazırlık uygulaması (mobil & tablet).** Konu anlatımı oku, konu testi çöz, bilgi kartlarıyla tekrar et, yanlışlarını yeniden çöz, süreli denemelerle netini ve puanını takip et.

![Flutter](https://img.shields.io/badge/Flutter-3.50-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.13-0175C2?logo=dart&logoColor=white)
![Supabase](https://img.shields.io/badge/backend-Supabase-3FCF8E?logo=supabase&logoColor=white)
![Platform](https://img.shields.io/badge/platform-Android-3DDC84?logo=android&logoColor=white)
![Durum](https://img.shields.io/badge/durum-yay%C4%B1n%20haz%C4%B1rl%C4%B1%C4%9F%C4%B1-orange)

---

## 📖 Proje hakkında

Sınavist (eski çalışma adı Kadro), Flutter + Supabase (Auth, PostgreSQL, RLS) ile geliştirilen ticari bir KPSS / MEB-AGS hazırlık uygulamasının **mobil ve tablet** istemcisidir (`com.omer.kadro`). Angular deneyimli bir geliştiricinin Flutter'ı öğrenirken büyüttüğü bir proje olarak başladı; öğrenme notları [`docs/flutter-ogrenme-rehberi.md`](docs/flutter-ogrenme-rehberi.md) içinde.

Web istemcisi ayrı depodadır: [`kadro-web`](https://github.com/omerfarukpehlivan/kadro-web) (Next.js). İki istemci aynı Supabase projesini ve aynı iş kurallarını paylaşır.

> Proje "Günışığı" adlı bir günlük uygulaması olarak başladı ve KPSS uygulamasına dönüştü. Eski hali Git geçmişinde.

## 📚 Sınav kapsamı

**Aktif:** KPSS B Grubu GY-GK — Lisans (P1/P2/P3), Ön Lisans (P93), Ortaöğretim (P94).

| Bölüm | Dersler | Soru |
|---|---|---|
| Genel Yetenek | Türkçe (30), Matematik & Geometri (30) | 60 |
| Genel Kültür | Tarih (27), Coğrafya (18), Vatandaşlık (9), Güncel Bilgiler (6) | 60 |
| **Toplam** | 130 dakika · 4 yanlış 1 doğruyu götürür | **120** |

**Çok yakında (altyapı hazır, seçime kilitli):** E-KPSS, DHBT, MEB-AGS + ÖABT, KPSS A Grubu.

## ✨ Özellikler

- 📝 **Konu testleri** — 10'luk testler, öğrenme / sınav modu, "⚠️ ÖSYM Çeldirici Tuzağı" açıklamaları
- 📘 **Konu anlatımı** — bölümlü anlatım, LaTeX matematik ve SVG şekiller
- 🃏 **Bilgi kartları** — Leitner tekrar aralıkları
- 📕 **Yanlış defteri** — ders filtresi ve yalnızca yanlışlardan test
- ⏱️ **Deneme sınavları** — tam GY-GK, GK provası, branş denemeleri; puan hesaplayıcı
- 🗺️ **Harita atölyesi & mini oyunlar** — 81 il dilsiz harita, kavram eşleştirme, doğru/yanlış düellosu
- 📊 **İstatistik** — ders ustalığı, net trendi, haftalık lig
- 🗓️ **Çalışma planlayıcı** ve günlük hedef / seri
- 💎 **Sınavist PRO** — RevenueCat abonelik; ücretsiz planda günlük 30 soru + ödüllü reklamla +20

## 🗂️ Proje yapısı

Kod **feature-first** düzende. Kurallar: [`GEMINI.md`](GEMINI.md) · tasarım sistemi: [`design-system/kadro/MASTER.md`](design-system/kadro/MASTER.md).

```text
lib/
├── main.dart
├── app/            # Tema, router (go_router), uygulama kabuğu ve kabuk widget'ları
├── core/           # config, constants, network, services, utils, legal
├── features/       # Her özellik: data/ (model + repository) ve presentation/ (ekranlar)
│   ├── auth, onboarding, home, lessons, topic_lessons, quiz, exams,
│   ├── flashcards, mistakes, practice, games, map_practice, current_affairs,
│   └── planner, stats, score_calculator, reports, profile
└── shared/widgets/ # Ortak UI bileşenleri (TactileCard, TugrulAvatar, MathText ...)
```

Diğer klasörler: `assets/` (soru JSON'ları, maskot), `docs/` (görev panosu, Supabase şeması ve migration'lar, eşleniklik fixture'ları), `tools/` (Node yardımcı betikleri), `scripts/` (soru üretim betikleri), `test/`.

## 🚀 Çalıştırma

**Gerekenler:** Flutter SDK (stable) ve bir Android emülatörü, iOS Simulator ya da gerçek cihaz.

```bash
git clone https://github.com/omerfarukpehlivan/kadro.git
cd kadro
flutter pub get
flutter run
```

Web istemcisiyle eşleniklik testleri için iki depoyu **yan yana** klonla (`kadro/` ve `kadro-web/`).

### Kontroller

```bash
dart format lib test              # biçimlendir
flutter analyze                   # statik analiz (0 sorun)
node tools/affected_tests.mjs --run   # yalnızca etkilenen testler
flutter test                      # tüm testler
```

## 🧭 Görevler

Mobil ve web için tek görev panosu: [`docs/task-board.md`](docs/task-board.md).

## ⚖️ İçerik

Uygulamadaki sorular özgündür. ÖSYM'nin çıkmış sorularının telif hakkı ÖSYM'ye aittir ve bu projede kullanılmaz.

## 🔁 Angular'dan Flutter'a kısa sözlük

| Angular / Web | Flutter |
|---|---|
| Component | `Widget` |
| Template | `build()` metodu |
| `signal.set()` / change detection | `setState()` / Riverpod |
| Service | Riverpod `Provider` / `Notifier` |
| `input()` / `output()` | Constructor parametresi / callback (`ValueChanged<T>`) |
| `<ng-content>` | `child` / `children` |
| `<router-outlet>` | `go_router` (`StatefulShellRoute`) |
| `@for` | Liste içinde `for` |
| `display: flex` | `Row`, `Column` |
| CSS değişkenleriyle tema | `ThemeData` + `Theme.of(context)` |

## 👤 Geliştirici

**Ömer Faruk Pehlivan** · [@omerfarukpehlivan](https://github.com/omerfarukpehlivan)
