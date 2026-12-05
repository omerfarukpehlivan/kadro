-- =============================================================================
-- E-KPSS · Matematik & Geometri · Temel Kavramlar ve Sayı Basamakları · sade · 20 soru
-- Kaynak: docs/soru_havuzu/ekpss/20_matematik_temel_kavramlar_sade.md (elle düzenlemeyin; derleyici üretir)
--
-- Sorular PASİF yüklenir (is_active = false): istemcilerde kapsam süzmeyen sorgu
-- yolları olduğu için aktif satırlar B Grubu kullanıcılarına sızabilir (PLAN.md §4).
-- Dosya idempotenttir; tekrar çalıştırmak is_active değerini değiştirmez.
-- =============================================================================

begin;

insert into public.questions (
  id, lesson, topic, question_type, difficulty,
  prompt_text, interaction_data, explanation, distractor_trap,
  exam_scopes, source_variant, order_index, is_active
) values
-- ekpss-tks-sd-001
('19d3b018-8bb6-5815-a12a-d9586774064c', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 1,
 'Ayşe’nin 14 kalemi var, annesi 9 kalem daha alıyor. Toplam kaç kalem olur?',
 '{"options":["22","24","23","5","126"],"correctIndex":2}'::jsonb,
 'Kalemler bir araya geldiği için toplama yapılır. 14 ile 9 toplanınca 23 eder.',
 '"5" sayısı çıkarma yapınca bulunur. Burada yeni kalem eklendiği için toplamak gerekir.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-tks-sd-002
('c8575d00-7096-558c-8d48-53c83605d92d', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 1,
 'Sepette 32 elma vardı ve 15 tanesi yenildi. Sepette kaç elma kaldı?',
 '{"options":["17","47","18","16","27"],"correctIndex":0}'::jsonb,
 'Yenen elmalar sepetten eksilir. 32 sayısından 15 çıkarılınca 17 kalır.',
 '"47" sayısı toplama yapınca bulunur. Elmalar yendiği için çıkarma yapılmalıdır.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-tks-sd-003
('ee178f47-52e3-50f3-9737-947882495882', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 1,
 'Her kutuda 6 yumurta var. 4 kutuda kaç yumurta bulunur?',
 '{"options":["10","18","28","2","24"],"correctIndex":4}'::jsonb,
 'Dört kutuda altışar yumurta vardır. 6 ile 4 çarpılınca 24 bulunur.',
 '"10" sayısı 6 ile 4 toplanınca çıkar. Eşit gruplar için çarpma yapılır.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-tks-sd-004
('3d7b54d5-f8fd-5be1-aa9e-b72ff036fa26', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 1,
 '36 şeker 4 çocuğa eşit paylaştırılıyor. Her çocuk kaç şeker alır?',
 '{"options":["8","9","32","40","6"],"correctIndex":1}'::jsonb,
 'Eşit paylaştırmada bölme yapılır. 36 sayısı 4’e bölününce 9 bulunur.',
 '"32" sayısı çıkarma yapınca bulunur. Eşit paylaşım için bölmek gerekir.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-tks-sd-005
('85dee937-a2de-5672-b3bc-4f3542b05b1f', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 2,
 '8 + 2 × 5 işleminin sonucu kaçtır?',
 '{"options":["50","15","20","18","21"],"correctIndex":3}'::jsonb,
 'Önce çarpma yapılır ve 10 bulunur. Sonra 8 eklenince sonuç 18 olur.',
 '"50" sonucu önce toplama yapılırsa çıkar. İşlem sırasında çarpma önce yapılmalıdır.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-tks-sd-006
('2b949f63-9035-5841-a098-04b0111b5927', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 1,
 '(9 + 6) × 3 işleminin sonucu kaçtır?',
 '{"options":["27","45","18","42","54"],"correctIndex":1}'::jsonb,
 'Önce parantez içi toplanır ve 15 bulunur. Sonra 3 ile çarpılınca 45 olur.',
 '"27" sonucu parantez dikkate alınmazsa bulunur. Önce parantezin içi hesaplanmalıdır.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-tks-sd-007
('8eda0d4e-f690-5b9d-a5b8-7126cc0edf5e', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 1,
 '47 sayısında 4 rakamının basamak değeri kaçtır?',
 '{"options":["4","400","47","7","40"],"correctIndex":4}'::jsonb,
 '4 rakamı onlar basamağındadır. Bu yüzden basamak değeri 40 olur.',
 '"4" rakamın kendi değeridir. Basamak değeri ise bulunduğu yere göre hesaplanır.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-tks-sd-008
('6998b04e-472a-5871-9a06-b067315064a4', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 1,
 '3 yüzlük, 5 onluk ve 2 birlikten oluşan sayı kaçtır?',
 '{"options":["325","532","235","352","10"],"correctIndex":3}'::jsonb,
 'Üç yüzlük 300, beş onluk 50 eder. Bunlara 2 eklenince 352 bulunur.',
 '"325" sayısında onlar ve birler yer değiştirmiştir. Beş onluk onlar basamağına yazılır.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-tks-sd-009
('454eb951-7d03-59e5-8c7e-f8a314214377', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 1,
 '17 sayısından büyük ilk çift sayı kaçtır?',
 '{"options":["18","19","16","20","17"],"correctIndex":0}'::jsonb,
 '17 sayısından sonra 18 gelir. 18 ikiye tam bölündüğü için çifttir.',
 '"16" sayısı da çifttir. Ama 16 sayısı 17’den küçüktür.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-tks-sd-010
('793490ba-6c07-508e-803e-7e6cd70d15a2', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 1,
 '24 sayısından büyük ilk tek sayı kaçtır?',
 '{"options":["26","23","25","27","22"],"correctIndex":2}'::jsonb,
 '24 sayısından hemen sonra 25 gelir. 25 ikiye tam bölünmediği için tektir.',
 '"23" sayısı da tektir. Ama 23 sayısı 24’ten küçüktür.',
 array['ekpss_common']::text[], 'simplified', 10, false),
-- ekpss-tks-sd-011
('278e1064-fae4-5709-9343-c3b7663f51ea', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 2,
 'Ardışık üç sayının en küçüğü 8’dir. Bu üç sayının toplamı kaçtır?',
 '{"options":["24","26","30","27","17"],"correctIndex":3}'::jsonb,
 'Ardışık sayılar 8, 9 ve 10 olur. Bu üç sayının toplamı 27 eder.',
 '"24" sayısı 8 üç kez toplanınca bulunur. Ardışık sayılar birer birer artar.',
 array['ekpss_common']::text[], 'simplified', 11, false),
-- ekpss-tks-sd-012
('2d67cddf-87f4-56b7-9fc9-4039f8e1caea', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 1,
 '2, 5, 8, 11 diye giden dizide sıradaki sayı kaçtır?',
 '{"options":["13","14","12","15","22"],"correctIndex":1}'::jsonb,
 'Sayılar her adımda üçer artıyor. 11 sayısına 3 eklenince 14 bulunur.',
 '"13" sayısı ikişer artış varsayılırsa bulunur. Dizide artış her adımda üçtür.',
 array['ekpss_common']::text[], 'simplified', 12, false),
-- ekpss-tks-sd-013
('cce02029-e2d3-5a6b-ae65-fcb2196970bd', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 1,
 '6 ve 1 rakamlarını birer kez kullanan en büyük sayı kaçtır?',
 '{"options":["16","66","11","7","61"],"correctIndex":4}'::jsonb,
 'Büyük rakam onlar basamağına yazılır. Böylece en büyük sayı 61 olur.',
 '"66" sayısında 6 rakamı iki kez kullanılmıştır. Her rakam yalnız bir kez yazılmalıdır.',
 array['ekpss_common']::text[], 'simplified', 13, false),
-- ekpss-tks-sd-014
('7cd443ae-1d74-502c-ba18-977bf3cd4683', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 1,
 '100 sayısından 37 çıkarılırsa kaç kalır?',
 '{"options":["63","73","67","137","53"],"correctIndex":0}'::jsonb,
 '100 sayısından önce 30, sonra 7 çıkarılır. Geriye 63 sayısı kalır.',
 '"73" sonucu onluk bozmayı unutunca bulunur. Sonucu toplama ile kontrol edebilirsiniz.',
 array['ekpss_common']::text[], 'simplified', 14, false),
-- ekpss-tks-sd-015
('ae8f98e4-b744-5213-a5d3-1af89d078815', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 2,
 '5 sayısının 3 fazlasının 2 katı kaçtır?',
 '{"options":["11","13","16","10","30"],"correctIndex":2}'::jsonb,
 'Önce 5 sayısının 3 fazlası bulunur, bu 8 eder. 8 sayısının 2 katı 16 olur.',
 '"11" sonucu yalnız 3 sayısı ikiyle çarpılınca bulunur. Önce 5 ile 3 toplanmalıdır.',
 array['ekpss_common']::text[], 'simplified', 15, false),
-- ekpss-tks-sd-016
('645b8bd6-8f2a-5f20-8b07-9bea2d090161', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 2,
 'Otobüste 28 yolcu vardı; 9 kişi indi, 5 kişi bindi. Otobüste kaç yolcu oldu?',
 '{"options":["32","14","42","19","24"],"correctIndex":4}'::jsonb,
 'İnen 9 kişi çıkarılır ve 19 bulunur. Binen 5 kişi eklenince 24 olur.',
 '"19" sayısında binen yolcular unutulmuştur. Sonradan binen 5 kişi de eklenmelidir.',
 array['ekpss_common']::text[], 'simplified', 16, false),
-- ekpss-tks-sd-017
('4cb8f769-ff65-5d9c-b704-db791cfda809', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 2,
 '20 - 12 ÷ 4 işleminin sonucu kaçtır?',
 '{"options":["2","17","8","5","23"],"correctIndex":1}'::jsonb,
 'Önce bölme yapılır ve 3 bulunur. 20 sayısından 3 çıkınca 17 kalır.',
 '"2" sonucu önce çıkarma yapılırsa bulunur. İşlem sırasında bölme önce gelir.',
 array['ekpss_common']::text[], 'simplified', 17, false),
-- ekpss-tks-sd-018
('7b047162-fdbc-5fa9-bff5-b226d6ad7b5b', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 2,
 'Dört basamaklı en küçük doğal sayı kaçtır?',
 '{"options":["9999","100","1111","1000","1001"],"correctIndex":3}'::jsonb,
 'Dört basamaklı doğal sayılar 1000 ile başlar. Bir önceki sayı olan 999 üç basamaklıdır.',
 '"1111" dört basamaklıdır ama en küçüğü sayılmaz. 1000 sayısı ondan daha küçüktür.',
 array['ekpss_common']::text[], 'simplified', 18, false),
-- ekpss-tks-sd-019
('19f12060-008e-5cd3-94ce-3fc5c8651ecf', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 1,
 'Sınıfta 3 sıra ve her sırada 8 öğrenci var. Sınıfta kaç öğrenci vardır?',
 '{"options":["24","11","21","32","5"],"correctIndex":0}'::jsonb,
 'Her sırada sekiz öğrenci oturuyor. 3 ile 8 çarpılınca 24 öğrenci bulunur.',
 '"11" sayısı 3 ile 8 toplanınca çıkar. Eşit sıralar için çarpma yapılır.',
 array['ekpss_common']::text[], 'simplified', 19, false),
-- ekpss-tks-sd-020
('00894ab7-d8b5-5208-9867-e8de1eabc1bd', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 2,
 '-3 + 10 işleminin sonucu kaçtır?',
 '{"options":["13","-7","7","-13","30"],"correctIndex":2}'::jsonb,
 'Sayı doğrusunda eksi 3’ten on adım sağa gidilir. Varılan sayı 7 olur.',
 '"13" sonucu eksi işareti unutulursa bulunur. Eksi 3 sayısı sıfırın solundadır.',
 array['ekpss_common']::text[], 'simplified', 20, false)
on conflict (id) do update set
  lesson = excluded.lesson, topic = excluded.topic, question_type = excluded.question_type,
  difficulty = excluded.difficulty, prompt_text = excluded.prompt_text,
  interaction_data = excluded.interaction_data, explanation = excluded.explanation,
  distractor_trap = excluded.distractor_trap, exam_scopes = excluded.exam_scopes,
  source_variant = excluded.source_variant, order_index = excluded.order_index;

commit;

-- Yayına alma (yalnızca PLAN.md §4 kod işleri tamamlandıktan sonra):
-- update public.questions set is_active = true where id in (
--   '19d3b018-8bb6-5815-a12a-d9586774064c',
--   'c8575d00-7096-558c-8d48-53c83605d92d',
--   'ee178f47-52e3-50f3-9737-947882495882',
--   '3d7b54d5-f8fd-5be1-aa9e-b72ff036fa26',
--   '85dee937-a2de-5672-b3bc-4f3542b05b1f',
--   '2b949f63-9035-5841-a098-04b0111b5927',
--   '8eda0d4e-f690-5b9d-a5b8-7126cc0edf5e',
--   '6998b04e-472a-5871-9a06-b067315064a4',
--   '454eb951-7d03-59e5-8c7e-f8a314214377',
--   '793490ba-6c07-508e-803e-7e6cd70d15a2',
--   '278e1064-fae4-5709-9343-c3b7663f51ea',
--   '2d67cddf-87f4-56b7-9fc9-4039f8e1caea',
--   'cce02029-e2d3-5a6b-ae65-fcb2196970bd',
--   '7cd443ae-1d74-502c-ba18-977bf3cd4683',
--   'ae8f98e4-b744-5213-a5d3-1af89d078815',
--   '645b8bd6-8f2a-5f20-8b07-9bea2d090161',
--   '4cb8f769-ff65-5d9c-b704-db791cfda809',
--   '7b047162-fdbc-5fa9-bff5-b226d6ad7b5b',
--   '19f12060-008e-5cd3-94ce-3fc5c8651ecf',
--   '00894ab7-d8b5-5208-9867-e8de1eabc1bd'
-- );
