-- =============================================================================
-- E-KPSS · Matematik & Geometri · Rasyonel ve Ondalık Sayılar · sade · 10 soru
-- Kaynak: docs/soru_havuzu/ekpss/22_matematik_rasyonel_ve_ondalik_sade.md (elle düzenlemeyin; derleyici üretir)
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
-- ekpss-ras-sd-001
('9b070159-134d-5d2c-a87c-b2354a73616f', 'Matematik & Geometri', 'Rasyonel ve Ondalık Sayılar', 'multiple_choice', 1,
 '1/2 + 1/4 işleminin sonucu kaçtır?',
 '{"options":["2/6","1/6","3/4","1/8","2/4"],"correctIndex":2}'::jsonb,
 '1/2 kesri 2/4 olarak yazılır. 2/4 ile 1/4 toplanınca 3/4 eder.',
 '"2/6" sonucu paylar ve paydalar ayrı toplanınca çıkar. Önce paydalar eşitlenmelidir.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-ras-sd-002
('72891918-e829-5708-8d1a-e1f562c6357c', 'Matematik & Geometri', 'Rasyonel ve Ondalık Sayılar', 'multiple_choice', 1,
 '3/5 sayısından 1/5 çıkarılırsa sonuç kaç olur?',
 '{"options":["2/5","4/5","1/5","3/5","3/25"],"correctIndex":0}'::jsonb,
 'Paydalar aynı olduğu için paylar çıkarılır. 3 eksi 1 ile 2/5 bulunur.',
 '"4/5" sonucu toplama yapınca bulunur. Soruda çıkarma isteniyor.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-ras-sd-003
('4f3d2cb8-319e-5f5d-9c84-7d2663de5b32', 'Matematik & Geometri', 'Rasyonel ve Ondalık Sayılar', 'multiple_choice', 1,
 'Bir pastanın 1/3’ü yendi. Pastanın kaçta kaçı kaldı?',
 '{"options":["1/3","1/2","3/4","1/4","2/3"],"correctIndex":4}'::jsonb,
 'Pastanın tamamı 3/3 olarak düşünülür. 1/3 yenince geriye 2/3 kalır.',
 '"1/3" yenen kısımdır. Soruda kalan kısım soruluyor.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-ras-sd-004
('4c27992e-0990-5d00-91d7-86566a0f9d77', 'Matematik & Geometri', 'Rasyonel ve Ondalık Sayılar', 'multiple_choice', 1,
 '20 sayısının 1/4’ü kaçtır?',
 '{"options":["4","5","80","16","10"],"correctIndex":1}'::jsonb,
 'Çeyrek için 20 sayısı dört eşit parçaya bölünür. Her bir parça 5 eder.',
 '"80" sonucu 20 ile 4 çarpılınca çıkar. Bir sayının çeyreği için bölme yapılır.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-ras-sd-005
('37a745ba-6822-5cd6-970c-c045126f7d52', 'Matematik & Geometri', 'Rasyonel ve Ondalık Sayılar', 'multiple_choice', 1,
 '0,5 ile 0,25 sayılarının toplamı kaçtır?',
 '{"options":["0,3","0,525","7,5","0,75","0,25"],"correctIndex":3}'::jsonb,
 '0,50 ile 0,25 sayıları alt alta yazılıp toplanır. Toplama sonucu 0,75 olur.',
 '"0,3" sonucu basamaklar karıştırılınca bulunur. Virgüller alt alta gelmelidir.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-ras-sd-006
('f669423b-d20e-5eb9-8191-a0f5b251b8cf', 'Matematik & Geometri', 'Rasyonel ve Ondalık Sayılar', 'multiple_choice', 1,
 '2,4 sayısının 10 katı kaçtır?',
 '{"options":["240","0,24","12,4","2,5","24"],"correctIndex":4}'::jsonb,
 '10 ile çarpınca virgül bir basamak sağa kayar. Böylece 24 bulunur.',
 '"0,24" sonucu virgül sola kaydırılınca çıkar. 10 ile çarpınca sayı büyür.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-ras-sd-007
('14e7229a-45b0-5e28-9dd4-e60a95a7374d', 'Matematik & Geometri', 'Rasyonel ve Ondalık Sayılar', 'multiple_choice', 1,
 '3/10 kesrinin ondalık yazılışı hangisidir?',
 '{"options":["3","0,3","0,03","3,1","1,3"],"correctIndex":1}'::jsonb,
 'Paydası 10 olan kesirde virgülden sonra bir basamak bulunur. Sonuç 0,3 olur.',
 '"0,03" sayısı 3/100 kesrine eşittir. Bu soruda payda 10 verilmiştir.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-ras-sd-008
('67565afa-56bb-5e05-aff9-77355bab6a7c', 'Matematik & Geometri', 'Rasyonel ve Ondalık Sayılar', 'multiple_choice', 2,
 '1/2 ile 2/3 kesirlerinin çarpımı kaçtır?',
 '{"options":["3/5","3/4","4/3","1/3","1/6"],"correctIndex":3}'::jsonb,
 'Paylar çarpılır ve paydalar çarpılır. 2/6 bulunur ve sadeleşince 1/3 olur.',
 '"3/5" sonucu paylar ve paydalar toplanınca çıkar. Çarpmada ikisi de çarpılır.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-ras-sd-009
('e1cc16b2-be63-52e9-9a3f-38fd207cb52c', 'Matematik & Geometri', 'Rasyonel ve Ondalık Sayılar', 'multiple_choice', 2,
 '4 sayısı 1/2’ye bölünürse sonuç kaç olur?',
 '{"options":["8","2","4","6","1/8"],"correctIndex":0}'::jsonb,
 '4 içinde kaç tane yarım olduğu bulunur. Dört bütünde sekiz yarım vardır.',
 '"2" sonucu 4 sayısı ikiye bölününce çıkar. Burada yarıma bölme yapılır.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-ras-sd-010
('b6a98e2e-2009-5c29-9abd-a4fb8f227f41', 'Matematik & Geometri', 'Rasyonel ve Ondalık Sayılar', 'multiple_choice', 2,
 'Bir yolun 2/5’i 40 metredir. Yolun tamamı kaç metredir?',
 '{"options":["16","80","100","200","60"],"correctIndex":2}'::jsonb,
 'Yolun 1/5’i 20 metre eder. Beş parçanın tamamı 100 metre olur.',
 '"16" sonucu 40 sayısının 2/5’i alınınca çıkar. Burada yolun tamamı aranıyor.',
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
--   '9b070159-134d-5d2c-a87c-b2354a73616f',
--   '72891918-e829-5708-8d1a-e1f562c6357c',
--   '4f3d2cb8-319e-5f5d-9c84-7d2663de5b32',
--   '4c27992e-0990-5d00-91d7-86566a0f9d77',
--   '37a745ba-6822-5cd6-970c-c045126f7d52',
--   'f669423b-d20e-5eb9-8191-a0f5b251b8cf',
--   '14e7229a-45b0-5e28-9dd4-e60a95a7374d',
--   '67565afa-56bb-5e05-aff9-77355bab6a7c',
--   'e1cc16b2-be63-52e9-9a3f-38fd207cb52c',
--   'b6a98e2e-2009-5c29-9abd-a4fb8f227f41'
-- );
