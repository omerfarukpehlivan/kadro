# 🌍 Global EdTech Araştırması, Soru Çeşitlendirme & Supabase Raporlama Mimarisi

> [!IMPORTANT]
> **Mimari Karar Güncellemesi:** Projede `.NET Web API` katmanı tamamen iptal edilmiştir. Uygulama doğrudan **Supabase (`supabase_flutter` — Auth, PostgreSQL, Row Level Security ve Analitik RPC Fonksiyonları)** üzerinden çalışacaktır.

---

## 1. En Büyük Eğitim Şirketleri Kullanıcıyı Nasıl Tutuyor? (Benchmark)

Dünyanın en yüksek kullanıcı tutundurma (retention) ve gelir oranına sahip 4 eğitim devini incelediğimizde ortak sır şudur: **Kimse üst üste 50 tane 5 şıklı klasik test sorusu çözmek istemez; beyin yorulur (cognitive fatigue) ve kullanıcı uygulamadan çıkar.**

| Şirket | Değerleme / Ölçek | Temel Tutundurma (Retention) Sırrı | Kadro'ya (KPSS Genel Kültür) Uyarlaması |
|---|---|---|---|
| **Duolingo** | \$15B+ | **Karma Mikro-Etkileşim:** Tek bir 3 dakikalık derste eşleştirme, boşluk doldurma ve çoktan seçmeliyi harmanlar. **Seri (Streak)** ve **Lig Tablosu** ile kayıp korkusu (loss aversion) yaratır. | Konu çalışırken sadece 5 şıklı soru değil; araya **Boşluk Doldurma**, **Doğru/Yanlış** ve **Eşleştirme** serpiştirmek. |
| **Quizlet** | \$1B+ | **Match (Eşleştirme) Mini-Oyunu:** Kavramları zamana karşı birbiriyle eşleştirip yok etme oyunu; ezber derslerinde bağımlılık yapar. | Tarih (Padişah-Islahat, Antlaşma-Madde) ve Coğrafya (Dağ-Bölge, Maden-İl) için **"Zamana Karşı Eşleştir"** modu! |
| **Brilliant.org** | \$500M+ | **Sürükle / Sırala / Keşfet:** Pasif okuma yerine kullanıcıya parçaları sıraya dizdirir ve anında görsel geri bildirim verir. | Tarih savaşları/olayları için **"Kronolojik Zaman Tüneli Sıralama"** ve Vatandaşlık için **"Normlar Hiyerarşisi Sıralama"**. |
| **UWorld** | \$1B+ (Tıp/Hukuk Sınavları) | **Derin Analitik & Süre Raporlaması:** Sadece doğru/yanlışı değil, her soruda kaç saniye harcandığını ve hangi çeldirici şıkka düşüldüğünü kaydeder. | Supabase'de her sorunun çözüm süresini (`time_spent_sec`) ve seçilen şıkkı kaydedip **"Zaman Tuzakların & Zayıf Karnen"** raporu sunmak. |

---

## 2. Sadece 5 Şıklı Soru Değil! Kadro İçin 5 Yeni Etkileşimli Soru & Oyun Modu

KPSS Genel Kültür (Tarih, Coğrafya, Vatandaşlık, Güncel Bilgiler) sözel ve bilgi ağırlıklı olduğu için aşağıdaki **5 etkileşimli format** bu müfredata kusursuz oturur:

### ⚡ Mod 1: "60 Saniyede Pençe" — Doğru / Yanlış Hızlı Düello (`true_false`)
- **Nasıl Çalışır:** Ekrana tek cümlelik net bir KPSS bilgisi gelir (Örn: *"Türkiye'de en fazla bor rezervi Karadeniz Bölgesi'ndedir"*). Kullanıcı 60 saniye içinde **DOĞRU** veya **YANLIŞ** butonuna basar (veya kartı sağa/sola kaydırır).
- **Neden Bağımlılık Yapar:** Otobüste, sırada beklerken 1 dakikada 15-20 hap bilgiyi test etmeyi sağlar. Üst üste 5 doğru yapınca **"5x Kombo!"** verir.

### 🧩 Mod 2: Kavram Eşleştirme Tahtası (`matching` — Quizlet Match Tarzı)
- **Nasıl Çalışır:** Ekranda 4 sol (Kavram), 4 sağ (Karşılığı) olmak üzere 8 kutu vardır:
  - *Tarih Örneği:* `Lozan` ↔ `Kapitülasyonların Kaldırılması`, `Mondros` ↔ `7. ve 24. Madde`, `Mudanya` ↔ `Doğu Trakya'nın Savaşsız Alınması`.
  - *Coğrafya Örneği:* `Divriği` ↔ `Demir`, `Murgul` ↔ `Bakır`, `Seydişehir` ↔ `Boksit`.
- **Neden Bağımlılık Yapar:** Doğru eşleşen kutular yeşil parlayıp kaybolur; kullanıcı kendi süre rekorunu (`14.2 saniye!`) kırmaya çalışır.

### ✍️ Mod 3: Cümle Tamamlama / Boşluk Doldurma (`fill_blank` — Duolingo Tarzı)
- **Nasıl Çalışır:** Soru metninde kritik kavram boş bırakılır:
  - *"TBMM tarafından seçilen ilk Cumhurbaşkanı ______'dır, ilk Meclis Sözcüsü/Başkanı da aynı kişidir."*
  - Altta 4 tıklanabilir kelime taşı (`Mustafa Kemal Atatürk`, `İsmet İnönü`, `Fethi Okyar`, `Kazım Karabekir`) bulunur; dokununca boşluğa animasyonla yerleşir.

### ⏳ Mod 4: Kronolojik / Hiyerarşik Sıralama (`ordering` — Zaman Tüneli)
- **Nasıl Çalışır:** KPSS Tarih'te her yıl çıkan *"Aşağıdaki gelişmelerin kronolojik sıralaması nasıldır?"* ve Vatandaşlık'taki *"Mahkemeler / Normlar hiyerarşisi"* soruları için özel mod!
- Karışık verilen 4 kartı kullanıcı yukarı/aşağı taşıyarak (`ReorderableListView` veya sıra numarası seçerek) doğru tarihsel sıraya dizer.

### 🎯 Mod 5: "Karma Akıllı Oturum" (Mixed Workout)
- Kullanıcı bir konuya (Örn: *İslamiyet Öncesi Türk Tarihi*) girdiğinde 10 sorunun:
  - İlk 2'si **Doğru/Yanlış** (Isınma),
  - 3. ve 4.'sü **Boşluk Doldurma & Eşleştirme** (Kavrama),
  - Son 6'sı **ÖSYM Tarzı 5 Şıklı Soru** (Sınav Provası) olarak gelir!

---

## 3. Güçlü Raporlama İçin Supabase PostgreSQL Veritabanı Mimarisi

*"Giriş yapan kullanıcı çözdüğü testleri, doğru/yanlışını, gelişimini detaylı görebilsin, raporlama elimiz çok güçlü olsun"* hedefin için Supabase üzerinde kuracağımız **6 Çekirdek Tablo ve Analitik Yapı**:

```mermaid
erDiagram
    PROFILES ||--o{ QUIZ_SESSIONS : "çözer"
    PROFILES ||--o{ QUESTION_ATTEMPT_LOGS : "cevaplar"
    PROFILES ||--o{ USER_TOPIC_MASTERY : "ustalaşır"
    PROFILES ||--o{ STUDY_TASKS : "planlar"
    LESSONS ||--|{ TOPICS : "içerir"
    TOPICS ||--|{ QUESTIONS : "barındırır"
    QUIZ_SESSIONS ||--|{ QUESTION_ATTEMPT_LOGS : "detaylandırır"
    QUESTIONS ||--o{ QUESTION_ATTEMPT_LOGS : "kaydedilir"

    PROFILES {
        uuid id PK "auth.users.id"
        text display_name
        int daily_goal_questions
        int current_streak_days
        int longest_streak_days
        int total_xp
        boolean is_pro
        timestamptz last_study_date
    }

    QUESTIONS {
        uuid id PK
        text lesson_code "TARIH, COGRAFYA, VATANDASLIK, GUNCEL"
        uuid topic_id FK
        text question_type "multiple_choice, true_false, matching, fill_blank, ordering"
        int difficulty "1 (Kolay) - 3 (Zor)"
        text prompt_text
        jsonb interaction_data "Şıklar, eşleşme çiftleri veya sıralama öğeleri"
        text explanation
    }

    QUIZ_SESSIONS {
        uuid id PK
        uuid user_id FK
        text session_mode "topic_quiz, full_exam_60, speed_true_false, matching_game, mistake_review"
        text lesson_code
        uuid topic_id FK
        int total_questions
        int correct_count
        int wrong_count
        int empty_count
        numeric net_score "correct - (wrong / 4.0)"
        int duration_seconds
        timestamptz completed_at
    }

    QUESTION_ATTEMPT_LOGS {
        uuid id PK
        uuid session_id FK
        uuid user_id FK
        uuid question_id FK
        text lesson_code
        uuid topic_id FK
        boolean is_correct
        boolean is_empty
        jsonb user_answer "Seçilen şık veya eşleştirme"
        int time_spent_seconds "Soruda harcanan saniye"
        boolean is_resolved_in_mistakes "Yanlış defterinde temizlendi mi?"
        timestamptz attempted_at
    }

    USER_TOPIC_MASTERY {
        uuid id PK
        uuid user_id FK
        uuid topic_id FK
        int total_solved
        int total_correct
        numeric mastery_score "0..100 ustalık puanı"
        timestamptz next_review_at "Aralıklı tekrar (SRS) tarihi"
    }
```

### 📊 Bu Veritabanı İle Kullanıcıya Sunacağımız 5 "Vurucu" Rapor:
1. **Geçmiş Testler & Deneme Arşivi (`quiz_sessions`):**
   - Kullanıcının çözdüğü her testin tarihi, süresi, Doğru/Yanlış/Boş sayısı, Neti ve tıklayınca **o testteki soruları ve kendi verdiği cevapları tekrar inceleyebilmesi**!
2. **Konu Isı Haritası (Topic Mastery Heatmap — `user_topic_mastery`):**
   - Örneğin Tarih'teki 8 konudan hangisi **Yeşil (%80+ Usta)**, hangisi **Sarı (%50-79 Gelişiyor)**, hangisi **Kırmızı (<%50 Acil Çalışılmalı)**.
3. **Süre & Hız Analizi (`question_attempt_logs.time_spent_seconds`):**
   - *"Coğrafya sorularını ortalama **18 saniyede**, Tarih sorularını **44 saniyede** çözüyorsun. Gerçek sınavda (65 dk / 60 soru) soru başına **65 saniye** hakkın var, hızın harika!"*
4. **Net Gelişim Grafiği (Haftalık / Aylık Çizgi Grafik):**
   - Kullanıcının ilk çözdüğü denemeden bugüne Genel Kültür netinin (`32.5 Net` → `48.75 Net`) yükseliş grafiği.
5. **Akıllı "Unutma Eğrisi" Hatırlatıcısı (`next_review_at`):**
   - *"Osmanlı Dağılma Dönemi konusunu 10 gündür tekrar etmedin, hafıza gücün %62'ye düştü. Hemen 5 soruluk hızlı tekrar yap!"*
