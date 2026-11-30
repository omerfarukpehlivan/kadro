# 🦅 Tuğrul Evreni (`TASK-68`) — 12 Özgün Maskot Modu & Etkileşimli Koçluk Galerisi

> [!TIP]
> **Tap-to-Inspire Etkileşimi:** Uygulama içindeki her [`MascotCoachBanner`](file:///d:/projelerim/gunisigi/lib/shared/widgets/mascot_coach_banner.dart) bileşeni artık etkileşimlidir. Kullanıcı Tuğrul'a veya **💡 Tüyo Al** rozetine dokunduğunda maskot `150ms` yaylanarak tepki verir ve o moda özel **4 farklı KPSS hafıza şifresi / ÖSYM çeldirici tüyosu** (toplam **48 özgün tüyo**) arasında geçiş yapar.

---

## 1. Ana Koçluk & Aksiyon Modları (4 Mod)

````carousel
![Akademik Baş Koç Tuğrul](C:/Users/omere/.gemini/antigravity/brain/7659dc06-6206-4b54-aa10-47d283068cd1/tugrul_coach_1793551725594.jpg)
**1. `MascotMood.coach` — Akademik Baş Koç**
- **Kullanıldığı Ekran:** [`HomeScreen`](file:///d:/projelerim/gunisigi/lib/features/home/presentation/home_screen.dart) (Günlük hedef henüz tamamlanmadığında) & [`LessonsScreen`](file:///d:/projelerim/gunisigi/lib/features/lessons/presentation/lessons_screen.dart) (Tümü filtresi)
<!-- slide -->
![Seri Ateşi Tuğrul](C:/Users/omere/.gemini/antigravity/brain/7659dc06-6206-4b54-aa10-47d283068cd1/tugrul_streak_1794063993934.jpg)
**2. `MascotMood.streak` — Seri Ateşi Muhafızı (YENİ)**
- **Kullanıldığı Ekran:** [`HomeScreen`](file:///d:/projelerim/gunisigi/lib/features/home/presentation/home_screen.dart) (Günlük hedef tamamlandığında otomatik olarak bu moda dönüşür)
<!-- slide -->
![Çeldirici Dedektifi Tuğrul](C:/Users/omere/.gemini/antigravity/brain/7659dc06-6206-4b54-aa10-47d283068cd1/tugrul_detective_1793551760674.jpg)
**3. `MascotMood.detective` — ÖSYM Çeldirici Dedektifi**
- **Kullanıldığı Ekran:** [`MistakesScreen`](file:///d:/projelerim/gunisigi/lib/features/mistakes/presentation/mistakes_screen.dart) (Yanlışlarım & Çeldirici Laboratuvarı)
<!-- slide -->
![Zafer & PRO Tuğrul](C:/Users/omere/.gemini/antigravity/brain/7659dc06-6206-4b54-aa10-47d283068cd1/tugrul_victory_1793551743798.jpg)
**4. `MascotMood.victory` & `MascotMood.pro` — Zafer & Kadro PRO**
- **Kullanıldığı Ekran:** [`QuizResultScreen`](file:///d:/projelerim/gunisigi/lib/features/quiz/presentation/quiz_result_screen.dart) & [`PaywallScreen`](file:///d:/projelerim/gunisigi/lib/features/paywall/presentation/paywall_screen.dart)
````

---

## 2. KPSS Genel Kültür Branş Uzmanı Modları (4 Yeni Özgün İllüstrasyon)

````carousel
![Tarihçi Tuğrul](C:/Users/omere/.gemini/antigravity/brain/7659dc06-6206-4b54-aa10-47d283068cd1/tugrul_history_1794063832553.jpg)
**5. `MascotMood.history` — Tarih Vak'anüvisi Tuğrul (YENİ)**
- **Kullanıldığı Ekran:** [`LessonsScreen`](file:///d:/projelerim/gunisigi/lib/features/lessons/presentation/lessons_screen.dart) (Tarih — 27 Soru)
- **Örnek Tüyo:** *"Islahat Fermanı ile Tanzimat Fermanı'nı karıştırma: Gayrimüslimlere memurluk hakkı Islahat Fermanı (1856) ile verildi!"*
<!-- slide -->
![Coğrafyacı Tuğrul](C:/Users/omere/.gemini/antigravity/brain/7659dc06-6206-4b54-aa10-47d283068cd1/tugrul_geography_1794063851045.jpg)
**6. `MascotMood.geography` — Coğrafya Kaşifi Tuğrul (YENİ)**
- **Kullanıldığı Ekran:** [`LessonsScreen`](file:///d:/projelerim/gunisigi/lib/features/lessons/presentation/lessons_screen.dart) (Coğrafya — 18 Soru)
- **Örnek Tüyo:** *"Karadeniz'de dağlar kıyıya paralel uzandığı için boyuna kıyı tipi görülür, falez fazladır ve kıta sahanlığı dardır."*
<!-- slide -->
![Hukukçu Tuğrul](C:/Users/omere/.gemini/antigravity/brain/7659dc06-6206-4b54-aa10-47d283068cd1/tugrul_citizenship_1794063869286.jpg)
**7. `MascotMood.citizenship` — Anayasa Hukukçusu Tuğrul (YENİ)**
- **Kullanıldığı Ekran:** [`LessonsScreen`](file:///d:/projelerim/gunisigi/lib/features/lessons/presentation/lessons_screen.dart) (Vatandaşlık — 9 Soru)
- **Örnek Tüyo:** *"Yönetmelik çıkarabilenler sadece 3 tanedir: Cumhurbaşkanı, Bakanlıklar ve Kamu Tüzel Kişileri!"*
<!-- slide -->
![Diplomasi Muhabiri Tuğrul](C:/Users/omere/.gemini/antigravity/brain/7659dc06-6206-4b54-aa10-47d283068cd1/tugrul_current_1794063888199.jpg)
**8. `MascotMood.current` — Küresel Muhabir Tuğrul (YENİ)**
- **Kullanıldığı Ekran:** [`LessonsScreen`](file:///d:/projelerim/gunisigi/lib/features/lessons/presentation/lessons_screen.dart) (Güncel Bilgiler — 6 Soru)
- **Örnek Tüyo:** *"UNESCO Dünya Mirası Listesi'ne Türkiye'den son eklenen alanları (Gordion, Ahlat, Anadolu'nun Ahşap Direkli Camileri) mutlaka not al."*
````

---

## 3. Çalışma Alanı, Deneme & Veri Analisti Modları (3 Yeni Özgün İllüstrasyon)

````carousel
![Pratik Antrenörü Tuğrul](C:/Users/omere/.gemini/antigravity/brain/7659dc06-6206-4b54-aa10-47d283068cd1/tugrul_practice_academic_1794065613202.jpg)
**9. `MascotMood.practice` — Hedef & Soru Antrenörü Tuğrul (YENİ — Akademik Versiyon)**
- **Kullanıldığı Ekran:** [`PracticeHubScreen`](file:///d:/projelerim/gunisigi/lib/features/practice/presentation/practice_hub_screen.dart) (Çalışma Türleri & Antrenman Sahası)
<!-- slide -->
![Sınav Gözetmeni Tuğrul](C:/Users/omere/.gemini/antigravity/brain/7659dc06-6206-4b54-aa10-47d283068cd1/tugrul_exam_1794063937359.jpg)
**10. `MascotMood.exam` — Baş Gözetmen Tuğrul (YENİ)**
- **Kullanıldığı Ekran:** [`ExamsScreen`](file:///d:/projelerim/gunisigi/lib/features/exams/presentation/exams_screen.dart) (60 Soruluk KPSS Deneme Merkezi)
<!-- slide -->
![Veri Analisti Tuğrul](C:/Users/omere/.gemini/antigravity/brain/7659dc06-6206-4b54-aa10-47d283068cd1/tugrul_analyst_1794063967726.jpg)
**11. `MascotMood.analyst` — Baş Stratejist & Veri Analisti Tuğrul (YENİ)**
- **Kullanıldığı Ekran:** [`StatsScreen`](file:///d:/projelerim/gunisigi/lib/features/stats/presentation/stats_screen.dart) (İstatistik) & [`StudyPlannerScreen`](file:///d:/projelerim/gunisigi/lib/features/planner/presentation/study_planner_screen.dart) (Akıllı Çalışma Planlayıcı)
````
