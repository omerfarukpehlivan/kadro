-- =============================================================================
-- E-KPSS · Türkçe · Yazım Kuralları · sade · 10 soru
-- Kaynak: docs/soru_havuzu/ekpss/17_turkce_yazim_kurallari_sade.md (elle düzenlemeyin; derleyici üretir)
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
-- ekpss-yzm-sd-001
('a146d28c-b1a2-5720-a1d2-445814a04c04', 'Türkçe', 'Yazım Kuralları', 'multiple_choice', 1,
 '“Bugün evde ___ kaldım.” cümlesindeki boşluğa hangi yazım gelmelidir?',
 '{"options":["yalnız","yanlız","yalınız","yanlıs","yalnıs"],"correctIndex":0}'::jsonb,
 'Sözcüğün doğru yazımı “yalnız” biçimindedir. Sözcük “yalın” kökünden gelir.',
 '"yanlız" yazımı çok sık yapılan bir yanlıştır. Doğrusunda önce “l” harfi gelir.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-yzm-sd-002
('e18f7ba5-5cd9-5f3f-959d-8c2c126b1524', 'Türkçe', 'Yazım Kuralları', 'multiple_choice', 1,
 '“Toplantıya ___ zamanında geldi.” cümlesinde boşluğa hangi yazım gelir?',
 '{"options":["herkez","herkeş","herkes","her kes","herkis"],"correctIndex":2}'::jsonb,
 'Doğru yazım “herkes” biçimindedir. Sözcük bitişik yazılır ve sonu “s” harfidir.',
 '"herkez" yazımı söyleyişten kaynaklanan bir yanlıştır. Sözcüğün sonunda “s” bulunur.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-yzm-sd-003
('6401f567-c13e-583a-beaa-c278c904f0b2', 'Türkçe', 'Yazım Kuralları', 'multiple_choice', 2,
 '“Otobüsün ___ bize yol gösterdi.” cümlesinde doğru yazım hangisidir?',
 '{"options":["şöförü","şoforü","soförü","şöforü","şoförü"],"correctIndex":4}'::jsonb,
 'Doğru yazım “şoför” biçimindedir. İlk hecede “o”, ikinci hecede “ö” vardır.',
 '"şöförü" yazımında iki hecede de “ö” kullanılmıştır. İlk hecede “o” olmalıdır.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-yzm-sd-004
('0b2d08e9-41ae-532b-b6f3-bf446d1f733d', 'Türkçe', 'Yazım Kuralları', 'multiple_choice', 1,
 '“Kütüphanede ___ kitap var.” cümlesine hangi yazım uygundur?',
 '{"options":["bir çok","birçok","bircok","bir cok","bir-çok"],"correctIndex":1}'::jsonb,
 '“Birçok” sözcüğü bitişik yazılır. Sözcük çok sayıda anlamına gelir.',
 '"bir çok" biçiminde ayrı yazmak sık görülen bir yanlıştır. Doğrusu bitişik yazımdır.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-yzm-sd-005
('24eb1f15-1420-5ef1-8ee8-60bbc5b946e6', 'Türkçe', 'Yazım Kuralları', 'multiple_choice', 1,
 '“Çantamda ___ hazır.” cümlesinde boşluğa hangi yazım gelmelidir?',
 '{"options":["herşey","her-şey","hersey","her şey","her şeğ"],"correctIndex":3}'::jsonb,
 '“Her şey” iki ayrı sözcük olarak yazılır. Araya çizgi konmaz.',
 '"herşey" biçiminde bitişik yazmak yanlıştır. İki sözcük ayrı yazılmalıdır.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-yzm-sd-006
('9eb4a4e1-e984-564a-8bcd-9121f88ae989', 'Türkçe', 'Yazım Kuralları', 'multiple_choice', 2,
 '“Yarın ben ___ geleceğim.” cümlesinde “dahi” anlamındaki sözcük nasıl yazılır?',
 '{"options":["’de","-de","de","te","’te"],"correctIndex":2}'::jsonb,
 '“Dahi” anlamındaki “de” ayrı yazılır. Önüne kesme işareti veya çizgi konmaz.',
 '"’de" biçiminde kesme işareti kullanmak yanlıştır. Bağlaç olan “de” tek başına yazılır.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-yzm-sd-007
('855f36d2-9b63-5dd2-b280-7aab3db4f0a3', 'Türkçe', 'Yazım Kuralları', 'multiple_choice', 1,
 'Soru ekinin doğru yazıldığı seçenek hangisidir?',
 '{"options":["Geldin mi?","Geldinmi?","Geldin-mi?","Geldin’mi?","Geldimi sen?"],"correctIndex":0}'::jsonb,
 'Soru eki “mi” önceki sözcükten ayrı yazılır. Araya başka işaret konmaz.',
 '"Geldinmi?" yazımında soru eki bitişik yazılmıştır. Ek ayrı yazılmalıdır.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-yzm-sd-008
('8e5903b0-9e2a-583b-8923-36e8a888fbc4', 'Türkçe', 'Yazım Kuralları', 'multiple_choice', 2,
 'Sayıdan sonra gelen ek hangi seçenekte doğru yazılmıştır?',
 '{"options":["1923te","1923,te","1923-te","1923’de","1923’te"],"correctIndex":4}'::jsonb,
 'Sayılara gelen ekler kesme işaretiyle ayrılır. “Üç” ile bittiği için ek “te” olur.',
 '"1923’de" yazımında kesme işareti vardır. Ama sert ünsüzden sonra ek “te” olmalıdır.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-yzm-sd-009
('8c525ace-77b4-5c7c-ab06-7895e9a6133c', 'Türkçe', 'Yazım Kuralları', 'multiple_choice', 2,
 '“Ki” ekinin doğru yazıldığı cümle hangisidir?',
 '{"options":["Evde ki kedi uyuyor.","Ev deki kedi uyuyor.","Evde-ki kedi uyuyor.","Evdeki kedi uyuyor.","Evde’ki kedi uyuyor."],"correctIndex":3}'::jsonb,
 'Burada “ki” sözcüğe eklenen bir ektir. Bu yüzden “evdeki” bitişik yazılır.',
 '"Evde ki kedi uyuyor." cümlesinde ek ayrı yazılmıştır. Bu ek bitişik yazılmalıdır.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-yzm-sd-010
('e9c9c423-4802-5381-8be6-20d3b7f188f5', 'Türkçe', 'Yazım Kuralları', 'multiple_choice', 1,
 '“Sınavda hiç ___ yapmadım.” cümlesine hangi yazım uygundur?',
 '{"options":["yalnış","yanlış","yanlıs","yannış","yanliş"],"correctIndex":1}'::jsonb,
 'Doğru yazım “yanlış” biçimindedir. Sözcük “yanılmak” eylemiyle ilgilidir.',
 '"yalnış" yazımında harflerin yeri değişmiştir. Doğrusunda önce “n” harfi gelir.',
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
--   'a146d28c-b1a2-5720-a1d2-445814a04c04',
--   'e18f7ba5-5cd9-5f3f-959d-8c2c126b1524',
--   '6401f567-c13e-583a-beaa-c278c904f0b2',
--   '0b2d08e9-41ae-532b-b6f3-bf446d1f733d',
--   '24eb1f15-1420-5ef1-8ee8-60bbc5b946e6',
--   '9eb4a4e1-e984-564a-8bcd-9121f88ae989',
--   '855f36d2-9b63-5dd2-b280-7aab3db4f0a3',
--   '8e5903b0-9e2a-583b-8923-36e8a888fbc4',
--   '8c525ace-77b4-5c7c-ab06-7895e9a6133c',
--   'e9c9c423-4802-5381-8be6-20d3b7f188f5'
-- );
