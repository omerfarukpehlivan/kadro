# Kadro — Makine Devir Raporu

- **Kaynak makine:** `OMERFARUKPHLVN` (Windows 11 Pro)
- **Tarih:** 2026-11-30
- **Handoff dalı (iki depoda aynı ad):** `handoff/OMERFARUKPHLVN-2026-11-30`
- **Yapılmayanlar:** Silme, reset, rebase, force-push ve `master`'a push yapılmadı.

---

## 1. Git envanteri

### 1.1 `kadro` (mobil) — `C:\Users\omere\projelerim\gunisigi`
| Kalem | Durum |
|---|---|
| Origin | `github.com/omerfarukpehlivan/kadro` |
| Yerel `master` | `0df03b6` (TASK-181), `origin/master`'ın **8 commit gerisinde**, önde commit yok |
| Origin'de olmayan commit | Yok |
| Stash | Yok |
| Worktree | Yalnızca ana çalışma kopyası |
| Yalnızca yerelde olan dal | `backup_before_d_merge` (`fc985ee`). Commit zaten `origin/master` geçmişinde; dal adı **aynı adla push'landı**. |
| Commit edilmemiş iş | 28 değişik + 4 izlenmeyen dosya. Hepsi **TASK-182 mobil performans** işi (Gemini, 2026-11-25). Handoff dalına tek commit olarak alındı. |

### 1.2 `kadro-web` — `C:\Users\omere\projelerim\kadro-web`
| Kalem | Durum |
|---|---|
| Origin | `github.com/omerfarukpehlivan/kadro-web` |
| Yerel `master` | `d612a9d` (TASK-181), `origin/master`'ın **9 commit gerisinde**, önde commit yok |
| Origin'de olmayan commit / stash / ek worktree / yerel dal | Yok |
| Commit edilmemiş iş | 5 silinen Next başlangıç SVG'si, 6 değişik dosya, 1 yeni dosya (`topic-lesson-overview-list.tsx`). Hepsi **TASK-182 web performans** işi. Handoff dalına tek commit olarak alındı. |

### 1.3 Eski kopyalar (D: sürücüsü yedekleri, yalnızca raporlandı, dokunulmadı)
| Yol | HEAD | Değerlendirme |
|---|---|---|
| `D:\C_Yedek\projelerim\gunisigi` | `768655e` (2026-11-10) | HEAD origin'de var. 102 dosyalık commit edilmemiş değişiklik TASK-107–155 dönemine ait; bu iş sonradan `2aaba28`/`824eac4` ile origin'e girdi. `pomodoro_studio_screen.dart` daha sonra bilinçli olarak kaldırıldı. **Aktarılacak bir şey yok.** |
| `D:\C_Yedek_Guncel\projelerim\gunisigi` | `768655e` | Bir üstteki satırla birebir aynı. **Aktarılacak bir şey yok.** |
| `D:\C_Yedek_Guncel\projelerim\kadro` | `96a7b3a` (2026-10-25) | Temiz, origin'de var. |

> Yedek depolar farklı bir Windows kullanıcı SID'sine ait. Git bu yüzden "dubious ownership" uyarısı veriyor; okumak için `git -c safe.directory=* …` gerekir. Global ayar değiştirilmedi.

---

## 2. Handoff dallarına taşınanlar

### `kadro` → `handoff/OMERFARUKPHLVN-2026-11-30`
1. **`wip(handoff): TASK-182 mobil performans değişiklikleri (incelenmemiş)`**
   - 12 maskot PNG'si 1024 px JPEG'den (~500 KB) **512 px PNG'ye (~110 KB)** indirildi (`tools/optimize_mascots.mjs`).
   - `main.dart` içindeki başlangıç okumaları paralelleştirildi.
   - Supabase `.select()` çağrılarına kolon listesi eklendi: `question_repository`, `cloud_sync_repository`, `current_affairs_repository`, `app_config_service`, `topic_lesson_repository`.
   - Widget düzeltmeleri: `turkey_map`, `climate_chart`, `population_pyramid`, `question_figure`, `tugrul_avatar`, `stats_screen`, `mistakes_screen`.
   - `pubspec.yaml`: `flutter_launcher_icons` ve `flutter_native_splash` kaynağı `design-system/kadro/source/tugrul_coach_1024.png` olarak değiştirildi (yeni dosya).
   - Yeni dosyalar: `test/task182_performance_test.dart`, `docs/gorev_istemleri/TASK-182_gemini.md`.
   - `docs/task-board.md` içinde TASK-182 **Web ✅ / Mobil ✅ / 🟢 Tamamlandı** olarak işaretlenmiş (aşağıdaki uyarıya bakın).
2. **`docs(handoff): …`** (rapor commit'i)
   - `HANDOFF_REPORT.md`
   - `docs/handoff_assets/mascot_1024/` (13 orijinal maskot)
   - `docs/handoff_notes/` (agent notları)

### `kadro-web` → `handoff/OMERFARUKPHLVN-2026-11-30`
1. **`wip(handoff): TASK-182 web performans değişiklikleri (incelenmemiş)`**
   - `public/{file,globe,next,vercel,window}.svg` silindi.
   - `question-visual-aid` dinamik içe aktarmaya çevrildi.
   - `cloud-sync-repository.ts` kolon seçimi eklendi.
   - Konu anlatımı listesi ayrı bileşene bölündü.
   - `tugrul-avatar.tsx` güncellendi.
2. Bu raporun bir kopyası (`HANDOFF_REPORT.md`).

> ⚠️ **TASK-182 incelenmedi.** İstem dosyasındaki akış "Gemini uygular → Claude inceler → kullanıcı onaylarsa commit" şeklinde. İnceleme adımı yapılmadı. Bu makinede `flutter analyze`, `flutter test`, `npm run lint` ve `npm run test:parity` **çalıştırılmadı**. Commit'ler bilerek `wip` önekiyle atıldı.

**Birleşme denemesi** (`git merge-tree`): İki handoff dalı da güncel `origin/master` ile **çakışmasız** birleşiyor.

---

## 3. Commit edilmeyen gizli dosyalar (yalnızca yol ve anahtar adları)

| Depo | Yol | İçerik (yalnızca anahtar adları) | Not |
|---|---|---|---|
| kadro | `android/app/upload-keystore.jks` | Android **upload / imza anahtarı** (2,7 KB, 2026-11-09) | **Kritik.** Kaybolursa Play Console'dan upload key sıfırlaması gerekir. Güvenli kanalla taşıyın (şifreli USB veya parola yöneticisi). |
| kadro | `android/key.properties` | `storePassword`, `keyPassword`, `keyAlias`, `storeFile` | Keystore ile birlikte taşınmalı. |
| kadro | `android/local.properties` | `flutter.sdk`, `sdk.dir`, `flutter.buildMode`, `flutter.versionName`, `flutter.versionCode` | Makineye özel; taşımaya gerek yok, Flutter yeniden üretir. |
| kadro-web | `.env.local` | `NEXT_PUBLIC_SUPABASE_URL`, `NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY`, `NEXT_PUBLIC_SITE_URL` | `.env.example` takip ediliyor ve gerçek anahtar içermiyor (yalnızca herkese açık site URL'si var). |

Aranıp **bulunmayanlar:** `google-services.json`, `GoogleService-Info.plist`, `*.p8`, `*.p12`, `*.mobileprovision`, `*.pem`, servis hesabı JSON'ları. Handoff commit'lerindeki diff'ler JWT, `sb_secret`, `service_role`, parola ve AdMob kimliği kalıplarına karşı tarandı; eşleşme çıkmadı.

---

## 4. Depo dışı varlıklar

### 4.1 Tuğrul maskot kaynakları (→ `docs/handoff_assets/mascot_1024/` içine kopyalandı)
- **Kaynak:** `D:\C_Yedek\Gelistirici_ve_Ayarlar\Antigravity_Gemini\brain\7659dc06-…\tugrul_*.jpg` (Gemini'nin ürettiği orijinaller).
- **Hepsi 1024×1024 JPEG, alfa kanalı yok.** 1024 px'ten büyük veya şeffaf arka planlı sürüm **bulunamadı**. PSD, AI, Figma veya SVG kaynağı da yok.

| Dosya | Boyut | Not |
|---|---|---|
| `tugrul_analyst.jpg` | 459 KB | `origin/master:assets/images/mascot/tugrul_analyst.png` ile byte düzeyinde aynı |
| `tugrul_citizenship.jpg` | 522 KB | aynı |
| `tugrul_coach.jpg` | 483 KB | aynı; ayrıca `design-system/kadro/source/tugrul_coach_1024.png` ile de aynı |
| `tugrul_current.jpg` | 513 KB | aynı |
| `tugrul_detective.jpg` | 500 KB | aynı |
| `tugrul_exam.jpg` | 475 KB | aynı |
| `tugrul_geography.jpg` | 529 KB | aynı |
| `tugrul_history.jpg` | 494 KB | aynı |
| `tugrul_practice_academic.jpg` | 456 KB | Repodaki `tugrul_practice.png` ile aynı |
| `tugrul_practice.jpg` | 535 KB | **Eşsiz.** Kullanılmayan ilk "practice" varyantı. |
| `tugrul_pro.jpg` | 503 KB | aynı |
| `tugrul_streak.jpg` | 511 KB | aynı |
| `tugrul_victory.jpg` | 519 KB | aynı |

> Not: `origin/master`'daki "PNG" maskotlar aslında JPEG içerikli. Git aynı içeriği tek blob olarak sakladığı için kopyalar repoya yalnızca ~535 KB ekliyor.

### 4.2 Ekran görüntüleri (yalnızca listelendi, kopyalanmadı)
- `C:\Users\omere\OneDrive\Resimler\Screenshots 1\` altında **42 PNG** var (2026-11-12 → 2026-11-26, 4–283 KB, 116×200 ile 1916×940 arası).
  - Çoğu küçük masaüstü kırpması. Hangilerinin Kadro'ya ait olduğu dosya adından anlaşılamıyor ve kişisel içerik barındırabilirler.
  - Gerekirse elle seçilip taşınmalı.
  - En büyükleri: `2026-11-16 180738` (1916×906), `2026-11-18 005317` (1913×939), `2026-11-17 235912` (1663×940), `2026-11-16 175558` (1588×895).
- `D:\C_Yedek\Pictures\Screenshots\`: 16 PNG (2026-11-07 → 11-11), eski döneme ait.
- `~/.gemini/antigravity/brain/*/browser_sandbox/screenshots/`: Gemini'nin tarayıcı test ekran görüntüleri. Hata ayıklama artığı oldukları için taşınmadı.

### 4.3 Mağaza görselleri ve ikon kaynakları
- Feature graphic, Play Store veya App Store ekran görüntüsü seti **bulunamadı**.
- Uygulama ikonu `flutter_launcher_icons` ile maskottan üretiliyor; kaynak `design-system/kadro/source/tugrul_coach_1024.png`.

---

## 5. Agent bağlamı ve notlar

### 5.1 Claude Code hafızası (→ `docs/handoff_notes/claude_memory/`)
Kaynak: `~/.claude/projects/C--Users-omere-projelerim-gunisigi/memory/`. Diğer makinede klasör adı farklı olacağından (`…-kadro`) hafıza otomatik yüklenmez. Dosyaları oradaki `~/.claude/projects/<proje>/memory/` klasörüne elle kopyalayın.
- **respond-in-turkish:** Kullanıcıyla her zaman Türkçe konuşulur (buton ve özetler dahil).
- **web-split-nextjs:** Bu repo yalnızca mobil; web Next.js'te. `kIsWeb` vb. kodlar geri eklenmez.
- **release-gate-last:** TASK-164 (mağaza/yayın kapısı) en son yapılacaktı. Mac'ten gelen 8 commit TASK-164 adımlarına başlamış; bu kararın güncellenmesi gerekebilir.
- **soru-uretimi-onay-sormadan-devam:** GY Türkçe soru partileri arasında onay sorulmaz. Supabase'e yükleme ve commit yapılmaz.
- **windows-claude-app-install-quirks:** Yalnızca bu Windows makinesine özel; Mac'te geçersiz.
- `D:\projelerim\gunisigi` ve `D:\projelerim\kadro` Claude proje klasörlerinde hafıza boş.

### 5.2 Gemini / Antigravity notları (→ `docs/handoff_notes/gemini_brain_2026-11/`)
Kaynak: `D:\C_Yedek\Gelistirici_ve_Ayarlar\Antigravity_Gemini\brain\`. Güncel `~/.gemini/antigravity/brain` içinde Kadro'ya ait not yok.
| Dosya | Tarih | Özet |
|---|---|---|
| `gemini_task_board_2026-11-01.md` | 11-01 | İlk "anayasa" ve TASK-03…05 paketleri. Tarihsel; güncel kaynak `docs/task-board.md`. |
| `edtech_research_and_supabase_architecture.md` | 11-02 | EdTech benchmark'ı, 5 etkileşimli mod (D/Y düellosu, eşleştirme, boşluk doldurma, sıralama, karma) ve raporlama şeması. |
| `kadro_audit_and_monetization.md` | 11-02 | Hata analizi, mağaza/yasal zorunluluklar, fiyatlandırma ve paywall zamanlaması önerileri. |
| `tarih_soru_havuzu_genisletme_plani.md` | 11-03 | Tarih konu bazlı hedef soru tablosu. |
| `tugrul_mascot_showcase.md` | 11-07 | TASK-68: 12 maskot modunun tanımı. |
| `kadro_master_roadmap_and_learning_strategy.md` | 11-09 | TASK-81–93 tamamlanan işler ve yol haritası. |
| `TASK_gunisigi_anti_ai_slop.md` | 11-11 | TASK-107 "AI slop" temizliği ve editoryal tasarım sistemi. Bugünkü `MASTER.md`'nin öncülü. |

Android Studio agent konuşmaları (`~/.android/studio/agent/conversations/{gunisigi,kadro}-*`) yalnızca `project.properties` içeriyor; taşınmadı.

### 5.3 Task board
- **TASK-182:** Bu makinede yapıldı (Gemini). Handoff dalında `🟢 Tamamlandı (Eşlenik)` olarak işaretli, ancak **inceleme ve doğrulama yapılmadı**. Kurala göre mobil depoda yalnızca Mobil kolonu işaretlenmeli. Web kolonu, web dalı incelenip birleşince `✅` yapılmalı. İnceleme bitene kadar `🟡` daha doğru olur.
- Panoya işlenmemiş başka iş bulunamadı.

---

## 6. Ortam

| Araç | Bu makine (Windows) |
|---|---|
| Flutter | 3.47.8 stable (daha yeni sürüm var uyarısı veriyor) |
| Dart | 3.13.7 (`pubspec`: `sdk: ^3.13.7`) |
| Node / npm | v26.13.1 / 11.20.0 |
| Android SDK | `C:\Android\Sdk`: build-tools 36.0.0, platforms 34/35/36/37.0 |
| JDK | Android Studio JBR, OpenJDK 25.0.4 |
| Gradle / AGP / Kotlin | 9.3.1 / 9.1.1 / 2.4.0 (origin/master) |
| Next / React / TS (web) | 16.4.6 / 19.3.0 / ^5 |
| Xcode | Yok (Windows) |
| Python | python.org 3.12 + `uv`, yalnızca graphify için |

- **Supabase projesi:** `kadroDB`, URL `https://axfxciyuvcdbavhzsfwu.supabase.co`.
- **Supabase migration kontrolü:** Veritabanının migration tablosunda yalnızca 3 kayıt var:
  - `add_leaderboard_rpc_and_optimize_rls_indexes`
  - `add_daily_quota_columns_to_profiles`
  - `task180_b_group_polish`

  Üçünün karşılığı da repoda bulunuyor (`05_multi_exam_architecture.sql`, `13_task180_b_group_polish.sql`, `docs/supabase_schema.sql`). Ancak `01`–`12` arası migration'lar büyük olasılıkla SQL Editor'dan uygulandığı için migration tablosunda görünmüyor. Bu yüzden "uygulanmış ama dosyası olmayan değişiklik" kesin olarak dışlanamaz. **Şüphe yok, ama doğrulama da yapılamadı.** Gerekirse `generate_typescript_types` çıktısı `docs/supabase_schema.sql` ile karşılaştırılabilir.
- **Makineye özel yapılandırma:**
  - `.claude/launch.json` yok.
  - `.vscode/` yok.
  - `.claude/` (CLAUDE.md, commands, skills) zaten repoda.
  - `graphify-out/` git-ignored; yeni makinede `graphify update .` ile yeniden üretilir.

---

## 7. Diğer makinede yapılacaklar

1. **Gizli dosyaları güvenli kanalla taşıyın:**
   - `android/app/upload-keystore.jks` ve `android/key.properties` (kadro)
   - `.env.local` (kadro-web)
2. **Mobil:**
   ```
   git fetch origin
   git switch master && git pull --ff-only
   git switch -c review/task-182 origin/handoff/OMERFARUKPHLVN-2026-11-30
   flutter pub get && flutter analyze && node tools/affected_tests.mjs --run
   ```
   - Diff'i inceleyin. Özellikle `pubspec.yaml` ikon ve splash yolları, maskot küçültmesi ve `task-board.md` işaretleri.
   - Temizse `master`'a birleştirin (çakışma beklenmiyor).
   - Sonra `dart run flutter_launcher_icons` ve `flutter_native_splash` çıktılarının değişip değişmediğine bakın.
3. **Web:** Aynı adımlar (`npm ci && npm run lint && npm run build && npm run test:parity`), sonra `master`'a birleştirin.
4. **Task board:** TASK-182 kolonlarını inceleme sonucuna göre düzeltin.
5. **Claude hafızası:** `docs/handoff_notes/claude_memory/*.md` dosyalarını yeni makinenin `~/.claude/projects/<proje-yolu>/memory/` klasörüne kopyalayın. Windows'a özel `windows-claude-app-install-quirks`'i atlayın ve `release-gate-last`'i güncelleyin.
6. **Birleştikten sonra:** İsterseniz `handoff/*` ve `backup_before_d_merge` uzak dallarını silebilirsiniz. Bu makinede silinmedi.
7. **Ekran görüntüleri:** OneDrive `Screenshots 1` klasöründen gerekli olanları elle seçin. OneDrive senkronuysa diğer makinede zaten görünür.
