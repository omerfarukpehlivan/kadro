-- =============================================================================
-- E-KPSS · Matematik & Geometri · Çarpanlara Ayırma ve Oran-Orantı · sade · 10 soru
-- Kaynak: docs/soru_havuzu/ekpss/25_matematik_carpanlar_ve_oran_oranti_sade.md (elle düzenlemeyin; derleyici üretir)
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
-- ekpss-oro-sd-001
('e20963fc-ca6d-5627-9152-100aba0e7d8c', 'Matematik & Geometri', 'Çarpanlara Ayırma ve Oran-Orantı', 'multiple_choice', 1,
 '2 elma 10 lira ise 6 elma kaç liradır?',
 '{"options":["14","30","60","20","18"],"correctIndex":1}'::jsonb,
 'Bir elma 5 lira eder. 6 elma için 5 ile 6 çarpılır ve 30 bulunur.',
 '"60" sonucu 10 ile 6 çarpılınca çıkar. Önce bir elmanın fiyatı bulunmalıdır.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-oro-sd-002
('835ba07a-67a3-51dd-a779-9b0d7bf8ccf2', 'Matematik & Geometri', 'Çarpanlara Ayırma ve Oran-Orantı', 'multiple_choice', 1,
 '1 bardak pirince 2 bardak su konuyor. 3 bardak pirince kaç bardak su konur?',
 '{"options":["5","4","3","9","6"],"correctIndex":4}'::jsonb,
 'Pirinç üç katına çıkınca su da üç katına çıkar. 2 ile 3 çarpılır ve 6 bulunur.',
 '"5" sonucu 2 ile 3 toplanınca bulunur. Oranı korumak için çarpma yapılır.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-oro-sd-003
('6bc668dd-7795-5bb2-8237-c6ec64c53451', 'Matematik & Geometri', 'Çarpanlara Ayırma ve Oran-Orantı', 'multiple_choice', 2,
 '5 kalem 40 lira ise 8 kalem kaç liradır?',
 '{"options":["43","48","80","64","56"],"correctIndex":3}'::jsonb,
 'Bir kalem 8 lira eder. 8 kalem için 8 ile 8 çarpılır ve 64 bulunur.',
 '"43" sonucu 3 kalem için 3 lira eklenince çıkar. Her kalem 8 liradır.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-oro-sd-004
('d1cc4d74-2a63-55d8-b6d3-80d3ab5d63ee', 'Matematik & Geometri', 'Çarpanlara Ayırma ve Oran-Orantı', 'multiple_choice', 2,
 'Kız sayısının erkek sayısına oranı 2/3’tür. 10 kız varsa kaç erkek vardır?',
 '{"options":["12","13","15","20","6"],"correctIndex":2}'::jsonb,
 'İki pay 10 kız ise bir pay 5 kişidir. Üç pay erkek sayısı 15 eder.',
 '"12" sonucu kız sayısına 2 eklenince bulunur. Önce bir pay bulunmalıdır.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-oro-sd-005
('41675c35-0920-5d6c-bb89-391bfd85ba47', 'Matematik & Geometri', 'Çarpanlara Ayırma ve Oran-Orantı', 'multiple_choice', 2,
 '12 sayısının 18 sayısına oranı en sade hâliyle kaçtır?',
 '{"options":["2/3","3/2","1/3","1/2","3/4"],"correctIndex":0}'::jsonb,
 '12 ve 18 sayıları 6 ile sadeleştirilir. Sonuçta 2/3 kesri kalır.',
 '"3/2" sıralama ters yazılınca bulunur. İlk söylenen 12 sayısı paya yazılır.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-oro-sd-006
('ff198aa7-7d33-5d2b-a488-41a72fc73342', 'Matematik & Geometri', 'Çarpanlara Ayırma ve Oran-Orantı', 'multiple_choice', 2,
 'x/4 = 6/8 ise x kaçtır?',
 '{"options":["2","6","12","3","32"],"correctIndex":3}'::jsonb,
 'Önce 6/8 kesri sadeleştirilir ve 3/4 olur. Bu yüzden x yerine 3 gelir.',
 '"6" sonucu paydalar farklıyken pay aynen alınırsa çıkar. Önce kesirler denk yapılmalıdır.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-oro-sd-007
('221d78c8-ef98-5973-9bb6-80b7880f004b', 'Matematik & Geometri', 'Çarpanlara Ayırma ve Oran-Orantı', 'multiple_choice', 2,
 '5 × 7 + 5 × 3 işleminin sonucu kaçtır?',
 '{"options":["50","38","150","15","100"],"correctIndex":0}'::jsonb,
 'Ortak çarpan 5 dışarı alınır. 5 ile 10 çarpılınca 50 bulunur.',
 '"38" sonucu ikinci çarpma unutulunca bulunur. 5 ile 3 de çarpılmalıdır.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-oro-sd-008
('2864c4b1-6cbc-5b08-a515-6e114d589540', 'Matematik & Geometri', 'Çarpanlara Ayırma ve Oran-Orantı', 'multiple_choice', 2,
 '4 musluk bir havuzu 6 saatte dolduruyor. Aynı özellikte 8 musluk kaç saatte doldurur?',
 '{"options":["12","10","2","4","3"],"correctIndex":4}'::jsonb,
 'Musluk sayısı iki katına çıkınca süre yarıya iner. 6 saatin yarısı 3 saattir.',
 '"12" sonucu süre de iki katına çıkarılırsa bulunur. Musluk artınca süre kısalır.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-oro-sd-009
('45ff9e5a-51e3-5206-8531-3f6da2b1cf34', 'Matematik & Geometri', 'Çarpanlara Ayırma ve Oran-Orantı', 'multiple_choice', 2,
 '30 lira 1 ve 2 ile orantılı paylaşılıyor. Büyük pay kaç liradır?',
 '{"options":["10","15","20","28","25"],"correctIndex":2}'::jsonb,
 'Toplam üç eşit pay vardır ve bir pay 10 liradır. Büyük pay iki tanedir, yani 20 eder.',
 '"10" lira küçük olan paydır. Soruda büyük pay isteniyor.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-oro-sd-010
('025070b3-8287-5820-bf37-2bf31473f414', 'Matematik & Geometri', 'Çarpanlara Ayırma ve Oran-Orantı', 'multiple_choice', 1,
 '6 × 6 - 4 × 4 işleminin sonucu kaçtır?',
 '{"options":["4","20","8","52","12"],"correctIndex":1}'::jsonb,
 'Önce çarpmalar yapılır, 36 ve 16 bulunur. 36 eksi 16 ile sonuç 20 olur.',
 '"4" sonucu önce 6 eksi 4 alınıp karesi hesaplanınca çıkar. Her çarpım ayrı hesaplanmalıdır.',
 array['ekpss_common']::text[], 'simplified', 10, false)
on conflict (id) do update set
  lesson = excluded.lesson, topic = excluded.topic, question_type = excluded.question_type,
  difficulty = excluded.difficulty, prompt_text = excluded.prompt_text,
  interaction_data = excluded.interaction_data, explanation = excluded.explanation,
  distractor_trap = excluded.distractor_trap, exam_scopes = excluded.exam_scopes,
  source_variant = excluded.source_variant, order_index = excluded.order_index;

commit;

-- Yayına alma (yalnızca PLAN.md §4 kod işleri tamamlandıktan sonra):
-- update public.questions set is_active = true where id in (
--   'e20963fc-ca6d-5627-9152-100aba0e7d8c',
--   '835ba07a-67a3-51dd-a779-9b0d7bf8ccf2',
--   '6bc668dd-7795-5bb2-8237-c6ec64c53451',
--   'd1cc4d74-2a63-55d8-b6d3-80d3ab5d63ee',
--   '41675c35-0920-5d6c-bb89-391bfd85ba47',
--   'ff198aa7-7d33-5d2b-a488-41a72fc73342',
--   '221d78c8-ef98-5973-9bb6-80b7880f004b',
--   '2864c4b1-6cbc-5b08-a515-6e114d589540',
--   '45ff9e5a-51e3-5206-8531-3f6da2b1cf34',
--   '025070b3-8287-5820-bf37-2bf31473f414'
-- );
