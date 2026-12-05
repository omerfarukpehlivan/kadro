-- =============================================================================
-- E-KPSS · Türkçe · Sözcük Türleri (İsim, Sıfat, Zamir, Zarf, Edat, Fiil) · sade · 10 soru
-- Kaynak: docs/soru_havuzu/ekpss/19_turkce_sozcuk_turleri_sade.md (elle düzenlemeyin; derleyici üretir)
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
-- ekpss-stu-sd-001
('8290271e-f219-5543-9f82-fa2321ef0e78', 'Türkçe', 'Sözcük Türleri (İsim, Sıfat, Zamir, Zarf, Edat, Fiil)', 'multiple_choice', 1,
 'Aşağıdaki sözcüklerden hangisi bir iş veya hareket bildirir?',
 '{"options":["masa","koştu","mavi","kalem","güzel"],"correctIndex":1}'::jsonb,
 '“Koştu” sözcüğü bir hareketi anlatır. İş ve hareket bildiren sözcüklere fiil denir.',
 '"kalem" bir nesnenin adıdır. Hareket bildiren sözcük ise koştu sözcüğüdür.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-stu-sd-002
('834b7901-d86c-5316-94ee-1a8f31f5fdea', 'Türkçe', 'Sözcük Türleri (İsim, Sıfat, Zamir, Zarf, Edat, Fiil)', 'multiple_choice', 1,
 'Aşağıdaki sözcüklerden hangisi bir nesnenin adıdır?',
 '{"options":["hızlı","ve","gülmek","kitap","çok"],"correctIndex":3}'::jsonb,
 '“Kitap” bir nesneye verilen addır. Varlıkları adlandıran sözcüklere isim denir.',
 '"hızlı" sözcüğü bir özelliği anlatır. Nesne adı olan sözcük kitaptır.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-stu-sd-003
('a08bb110-edef-57e7-ac62-4be9466fbcd8', 'Türkçe', 'Sözcük Türleri (İsim, Sıfat, Zamir, Zarf, Edat, Fiil)', 'multiple_choice', 1,
 '“Küçük kedi bahçede sessizce uyudu.” cümlesinde kediyi niteleyen sözcük hangisidir?',
 '{"options":["Küçük","Kedi","Bahçede","Sessizce","Uyudu"],"correctIndex":0}'::jsonb,
 '“Küçük” sözcüğü kedinin nasıl olduğunu anlatır. İsmi niteleyen sözcük sıfattır.',
 '"Sessizce" sözcüğü uyumanın nasıl olduğunu anlatır. Kediyi niteleyen sözcük küçüktür.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-stu-sd-004
('513aa9b1-acc1-5327-a9ed-f4134f8e2009', 'Türkçe', 'Sözcük Türleri (İsim, Sıfat, Zamir, Zarf, Edat, Fiil)', 'multiple_choice', 2,
 '“Yaşlı kaplumbağa bahçede yavaş yavaş ilerledi.” cümlesinde yapılışı anlatan söz hangisidir?',
 '{"options":["yaşlı","kaplumbağa","yavaş yavaş","bahçede","ilerledi"],"correctIndex":2}'::jsonb,
 '“Yavaş yavaş” sözü ilerlemenin nasıl olduğunu anlatır. Bu söz zarf görevindedir.',
 '"yaşlı" sözcüğü kaplumbağayı niteler. Hareketin nasıl yapıldığını yavaş yavaş sözü anlatır.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-stu-sd-005
('b8088681-b77d-5871-9e53-a82679b61a79', 'Türkçe', 'Sözcük Türleri (İsim, Sıfat, Zamir, Zarf, Edat, Fiil)', 'multiple_choice', 2,
 'Aşağıdaki sözcüklerden hangisi bir ismin yerini tutabilir?',
 '{"options":["okul","sarı","yüzmek","hemen","onlar"],"correctIndex":4}'::jsonb,
 '“Onlar” sözcüğü kişi adlarının yerine kullanılır. İsmin yerini tutan sözcüğe zamir denir.',
 '"okul" sözcüğü bir yerin adıdır. İsmin yerine geçen sözcük onlardır.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-stu-sd-006
('bb56eaca-fe72-5845-be2d-cf655ec2039d', 'Türkçe', 'Sözcük Türleri (İsim, Sıfat, Zamir, Zarf, Edat, Fiil)', 'multiple_choice', 2,
 '“Senin için sıcak çorba yaptım.” cümlesinde edat olan sözcük hangisidir?',
 '{"options":["için","Senin","sıcak","çorba","yaptım"],"correctIndex":0}'::jsonb,
 '“İçin” sözcüğü çorbanın kimin için yapıldığını bağlar. Bu sözcük bir edattır.',
 '"sıcak" sözcüğü çorbanın özelliğini anlatır. Edat olan sözcük ise için sözcüğüdür.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-stu-sd-007
('ec6bac4b-ed30-5ace-b1f5-5fb5ff79b9ab', 'Türkçe', 'Sözcük Türleri (İsim, Sıfat, Zamir, Zarf, Edat, Fiil)', 'multiple_choice', 1,
 '“Dün parkta uzun süre yürüdük.” cümlesinde zamanı bildiren sözcük hangisidir?',
 '{"options":["parkta","uzun","süre","yürüdük","Dün"],"correctIndex":4}'::jsonb,
 '“Dün” sözcüğü yürüyüşün ne zaman olduğunu söyler. Bu sözcük zaman zarfıdır.',
 '"parkta" sözcüğü yürünen yeri bildirir. Zamanı bildiren sözcük dündür.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-stu-sd-008
('d8cf9983-8558-5ec0-8244-c895c75bf052', 'Türkçe', 'Sözcük Türleri (İsim, Sıfat, Zamir, Zarf, Edat, Fiil)', 'multiple_choice', 1,
 'Aşağıdaki sözcüklerden hangisi birden çok varlığı anlatır?',
 '{"options":["kalem","ağaçlar","güneş","anne","okul"],"correctIndex":1}'::jsonb,
 '“Ağaçlar” sözcüğü “-lar” ekiyle birden çok ağacı anlatır. Bu çoğul bir isimdir.',
 '"okul" sözcüğünde çoğul eki bulunmaz. Birden çok varlığı ağaçlar sözcüğü anlatır.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-stu-sd-009
('fe48ec1f-c44e-5e83-96d6-e4a2d62654d4', 'Türkçe', 'Sözcük Türleri (İsim, Sıfat, Zamir, Zarf, Edat, Fiil)', 'multiple_choice', 1,
 'Aşağıdaki sözcüklerden hangisi özel isimdir?',
 '{"options":["şehir","nehir","Ankara","öğretmen","dağ"],"correctIndex":2}'::jsonb,
 '“Ankara” tek bir şehre verilen addır. Bu yüzden özel isimdir.',
 '"şehir" sözcüğü bütün şehirler için kullanılır. Tek bir yeri gösteren ad Ankara’dır.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-stu-sd-010
('7b1d51f4-2d53-5ae5-9739-cd43accd6d3e', 'Türkçe', 'Sözcük Türleri (İsim, Sıfat, Zamir, Zarf, Edat, Fiil)', 'multiple_choice', 1,
 '“Masada üç taze elma duruyor.” cümlesinde sayı bildiren sözcük hangisidir?',
 '{"options":["Masada","taze","elma","üç","duruyor"],"correctIndex":3}'::jsonb,
 '“Üç” sözcüğü elmaların sayısını bildirir. İsmin sayısını bildiren sözcük sıfattır.',
 '"taze" sözcüğü elmanın durumunu anlatır. Sayıyı bildiren sözcük üçtür.',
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
--   '8290271e-f219-5543-9f82-fa2321ef0e78',
--   '834b7901-d86c-5316-94ee-1a8f31f5fdea',
--   'a08bb110-edef-57e7-ac62-4be9466fbcd8',
--   '513aa9b1-acc1-5327-a9ed-f4134f8e2009',
--   'b8088681-b77d-5871-9e53-a82679b61a79',
--   'bb56eaca-fe72-5845-be2d-cf655ec2039d',
--   'ec6bac4b-ed30-5ace-b1f5-5fb5ff79b9ab',
--   'd8cf9983-8558-5ec0-8244-c895c75bf052',
--   'fe48ec1f-c44e-5e83-96d6-e4a2d62654d4',
--   '7b1d51f4-2d53-5ae5-9739-cd43accd6d3e'
-- );
