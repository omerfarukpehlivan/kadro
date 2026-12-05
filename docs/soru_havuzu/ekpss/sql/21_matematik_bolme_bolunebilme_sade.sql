-- =============================================================================
-- E-KPSS · Matematik & Geometri · Bölme-Bölünebilme ve EBOB-EKOK · sade · 10 soru
-- Kaynak: docs/soru_havuzu/ekpss/21_matematik_bolme_bolunebilme_sade.md (elle düzenlemeyin; derleyici üretir)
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
-- ekpss-bbk-sd-001
('2e7fcf0d-f3d2-57d3-a631-1f38678d0d0c', 'Matematik & Geometri', 'Bölme-Bölünebilme ve EBOB-EKOK', 'multiple_choice', 1,
 '17 sayısı 5’e bölündüğünde kalan kaçtır?',
 '{"options":["3","2","1","5","12"],"correctIndex":1}'::jsonb,
 '17 içinde 5 sayısı üç kez vardır. 15 çıkarılınca geriye 2 kalır.',
 '"3" sayısı bölümdür. Soruda bölüm değil, kalan isteniyor.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-bbk-sd-002
('5bbd78b9-406d-51b7-ad46-9beb9ef4bc81', 'Matematik & Geometri', 'Bölme-Bölünebilme ve EBOB-EKOK', 'multiple_choice', 1,
 '48 sayısı 6’ya bölünürse bölüm kaç olur?',
 '{"options":["6","7","9","8","42"],"correctIndex":3}'::jsonb,
 '6 sayısı 8 ile çarpılınca 48 eder. Bu yüzden bölme işleminde bölüm 8 olur.',
 '"42" sayısı çıkarma yapınca bulunur. Bölüm için bölme işlemi yapılır.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-bbk-sd-003
('46084e29-9268-51d0-86d4-8790767147dc', 'Matematik & Geometri', 'Bölme-Bölünebilme ve EBOB-EKOK', 'multiple_choice', 2,
 'Bir bölmede bölen 7, bölüm 4 ve kalan 3’tür. Bölünen kaçtır?',
 '{"options":["31","28","25","14","33"],"correctIndex":0}'::jsonb,
 'Bölen ile bölüm çarpılır ve 28 bulunur. Kalan 3 eklenince 31 olur.',
 '"28" sayısında kalan unutulmuştur. Bölünen için kalan da eklenmelidir.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-bbk-sd-004
('f5b14a8a-7cd8-5631-b418-20a469a0e10c', 'Matematik & Geometri', 'Bölme-Bölünebilme ve EBOB-EKOK', 'multiple_choice', 2,
 '30’dan büyük olup 5’e kalansız bölünen ilk sayı kaçtır?',
 '{"options":["31","40","32","25","35"],"correctIndex":4}'::jsonb,
 '5’e bölünen sayıların sonu 0 veya 5 olur. 30’dan sonraki ilk sayı 35’tir.',
 '"40" sayısı da 5’e bölünür. Ama 30’dan sonra önce 35 gelir.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-bbk-sd-005
('cc3a83e7-e3d6-5389-b68c-18fa02fdaafd', 'Matematik & Geometri', 'Bölme-Bölünebilme ve EBOB-EKOK', 'multiple_choice', 1,
 '3’e kalansız bölünen en büyük iki basamaklı sayı kaçtır?',
 '{"options":["96","98","99","90","93"],"correctIndex":2}'::jsonb,
 'En büyük iki basamaklı sayı 99’dur. 99 sayısı 3’e kalansız bölünür.',
 '"96" sayısı da 3’e bölünür. Ama 99 sayısı ondan daha büyüktür.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-bbk-sd-006
('82922a3f-eb03-5002-9e61-76fd6d86af6e', 'Matematik & Geometri', 'Bölme-Bölünebilme ve EBOB-EKOK', 'multiple_choice', 2,
 '12 ve 18 sayılarının en büyük ortak böleni kaçtır?',
 '{"options":["6","36","3","2","30"],"correctIndex":0}'::jsonb,
 'İki sayıyı da bölen sayılar 1, 2, 3 ve 6’dır. En büyüğü 6 olur.',
 '"36" sayısı en küçük ortak kattır. Soruda ortak bölen isteniyor.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-bbk-sd-007
('cfc866c5-c4a1-52bd-85f6-120f897988ff', 'Matematik & Geometri', 'Bölme-Bölünebilme ve EBOB-EKOK', 'multiple_choice', 2,
 '4 ve 6 sayılarının en küçük ortak katı kaçtır?',
 '{"options":["24","2","12","10","18"],"correctIndex":2}'::jsonb,
 '4’ün ve 6’nın ortak ilk katı 12’dir. 12 her iki sayıya da bölünür.',
 '"24" sayısı da ortak kattır. Ama en küçük ortak kat 12’dir.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-bbk-sd-008
('c033839c-a5be-5a3b-b30f-4cd747aff1c9', 'Matematik & Geometri', 'Bölme-Bölünebilme ve EBOB-EKOK', 'multiple_choice', 1,
 '25 elma 4’erli paketlere konuluyor. Paketlenmeden kaç elma artar?',
 '{"options":["4","6","3","2","1"],"correctIndex":4}'::jsonb,
 'Altı pakete toplam 24 elma konur. Geriye pakete girmeyen 1 elma kalır.',
 '"6" sayısı dolan paket sayısıdır. Soruda artan elma soruluyor.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-bbk-sd-009
('3bc82554-8b9a-56da-bc98-08badadd02d5', 'Matematik & Geometri', 'Bölme-Bölünebilme ve EBOB-EKOK', 'multiple_choice', 2,
 '12 sayısının kaç tane pozitif böleni vardır?',
 '{"options":["4","6","5","8","12"],"correctIndex":1}'::jsonb,
 '12 sayısının bölenleri 1, 2, 3, 4, 6 ve 12’dir. Toplam altı bölen vardır.',
 '"4" yanıtında 1 ve 12 unutulmuş olabilir. Sayının kendisi de bir bölendir.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-bbk-sd-010
('e4a539a3-5839-53d8-93c6-0e4b700b4f9a', 'Matematik & Geometri', 'Bölme-Bölünebilme ve EBOB-EKOK', 'multiple_choice', 2,
 'İki zil 6 ve 8 dakikada bir çalıyor. Birlikte çaldıktan en az kaç dakika sonra yine birlikte çalarlar?',
 '{"options":["14","48","2","24","12"],"correctIndex":3}'::jsonb,
 '6 ve 8 sayılarının en küçük ortak katı aranır. Bu sayı 24 olur.',
 '"14" sayısı süreler toplanınca bulunur. Birlikte çalma için ortak kat gerekir.',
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
--   '2e7fcf0d-f3d2-57d3-a631-1f38678d0d0c',
--   '5bbd78b9-406d-51b7-ad46-9beb9ef4bc81',
--   '46084e29-9268-51d0-86d4-8790767147dc',
--   'f5b14a8a-7cd8-5631-b418-20a469a0e10c',
--   'cc3a83e7-e3d6-5389-b68c-18fa02fdaafd',
--   '82922a3f-eb03-5002-9e61-76fd6d86af6e',
--   'cfc866c5-c4a1-52bd-85f6-120f897988ff',
--   'c033839c-a5be-5a3b-b30f-4cd747aff1c9',
--   '3bc82554-8b9a-56da-bc98-08badadd02d5',
--   'e4a539a3-5839-53d8-93c6-0e4b700b4f9a'
-- );
