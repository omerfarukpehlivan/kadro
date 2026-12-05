-- =============================================================================
-- E-KPSS · Türkçe · Noktalama İşaretleri · sade · 10 soru
-- Kaynak: docs/soru_havuzu/ekpss/18_turkce_noktalama_isaretleri_sade.md (elle düzenlemeyin; derleyici üretir)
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
-- ekpss-nkt-sd-001
('dde800e7-612e-5666-a8e9-ac778f1a3e68', 'Türkçe', 'Noktalama İşaretleri', 'multiple_choice', 1,
 '“Yarın bize gelecek misin” cümlesinin sonuna hangi işaret konur?',
 '{"options":["Nokta","Virgül","İki nokta","Ünlem işareti","Soru işareti"],"correctIndex":4}'::jsonb,
 'Cümle bir soru sormaktadır. Soru cümlelerinin sonuna soru işareti konur.',
 '"Nokta" bildirme cümlelerinin sonuna gelir. Bu cümle ise soru soruyor.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-nkt-sd-002
('531121ae-ed4b-59e9-a450-4e11270724e2', 'Türkçe', 'Noktalama İşaretleri', 'multiple_choice', 1,
 '“Eyvah, cüzdanımı evde unuttum” cümlesinin sonuna hangi işaret konur?',
 '{"options":["Ünlem işareti","Soru işareti","Virgül","İki nokta","Kesme işareti"],"correctIndex":0}'::jsonb,
 '“Eyvah” sözü güçlü bir üzüntü anlatır. Bu tür cümlelerin sonuna ünlem konur.',
 '"Soru işareti" yalnız soru cümlelerinde kullanılır. Bu cümlede bir duygu anlatılıyor.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-nkt-sd-003
('aacea657-47b6-5188-b4e4-0802b79f64e7', 'Türkçe', 'Noktalama İşaretleri', 'multiple_choice', 1,
 '“Akşam yemeğini ailece yedik” cümlesi hangi işaretle bitmelidir?',
 '{"options":["Soru işareti","Virgül","Nokta","İki nokta","Kısa çizgi"],"correctIndex":2}'::jsonb,
 'Cümle tamamlanmış bir olayı bildirir. Bildirme cümlesinin sonuna nokta konur.',
 '"Virgül" cümle bitmeden kullanılan bir işarettir. Bu cümle ise tamamlanmıştır.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-nkt-sd-004
('0a946a55-ed67-5faf-8a6e-5eb8335c9dae', 'Türkçe', 'Noktalama İşaretleri', 'multiple_choice', 1,
 '“Pazardan elma___ armut ve üzüm aldım.” cümlesinde boşluğa ne gelir?',
 '{"options":["Nokta","İki nokta","Soru işareti","Virgül","Kesme işareti"],"correctIndex":3}'::jsonb,
 'Art arda sayılan meyve adları virgülle ayrılır. Elma ile armut arasına virgül gelir.',
 '"İki nokta" bir açıklama veya liste başlamadan önce kullanılır. Sayılan sözcükler arasına virgül konur.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-nkt-sd-005
('608b6c1f-243e-534e-b99d-ba28d5d2d856', 'Türkçe', 'Noktalama İşaretleri', 'multiple_choice', 2,
 'Özel adlara gelen çekim eklerini ayırmak için hangi işaret kullanılır?',
 '{"options":["Virgül","Kesme işareti","Kısa çizgi","İki nokta","Tırnak işareti"],"correctIndex":1}'::jsonb,
 'Özel adlara gelen çekim ekleri kesme işaretiyle ayrılır. “Ankara’ya” buna örnektir.',
 '"Kısa çizgi" daha çok satır sonunda sözcük bölerken kullanılır. Özel adın ekini kesme işareti ayırır.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-nkt-sd-006
('52a64eb3-512f-5683-83dd-da2fd09120a3', 'Türkçe', 'Noktalama İşaretleri', 'multiple_choice', 2,
 '“Çantamda şunlar var___ kalem, defter, silgi.” cümlesinde boşluğa ne gelir?',
 '{"options":["Soru işareti","Virgül","Ünlem işareti","İki nokta","Kesme işareti"],"correctIndex":3}'::jsonb,
 'Ardından örnekler sıralanacağı için iki nokta kullanılır. İşaret listeyi haber verir.',
 '"Virgül" listedeki sözcükleri birbirinden ayırır. Listenin başlayacağını ise iki nokta gösterir.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-nkt-sd-007
('6397cc5f-ccc2-505c-8992-eb976707e2e0', 'Türkçe', 'Noktalama İşaretleri', 'multiple_choice', 2,
 'Tamamlanmamış cümlelerin sonuna hangi işaret konur?',
 '{"options":["İki nokta","Üç nokta","Virgül","Kısa çizgi","Kesme işareti"],"correctIndex":1}'::jsonb,
 'Sözü yarım kalan cümlelerin sonuna üç nokta konur. Okur devamı olduğunu anlar.',
 '"İki nokta" açıklama yapılacağını haber verir. Yarım bırakılan sözü ise üç nokta gösterir.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-nkt-sd-008
('72ce1619-a8f4-5d3c-80c4-de16a75fb233', 'Türkçe', 'Noktalama İşaretleri', 'multiple_choice', 1,
 'Birinin sözünü olduğu gibi aktarırken hangi işaret kullanılır?',
 '{"options":["Tırnak işareti","Soru işareti","Kısa çizgi","Kesme işareti","Ünlem işareti"],"correctIndex":0}'::jsonb,
 'Başkasından aynen alınan söz tırnak içine yazılır. Böylece kime ait olduğu anlaşılır.',
 '"Kesme işareti" ekleri ayırmak için kullanılır. Aktarılan sözler tırnak içine alınır.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-nkt-sd-009
('200e51ca-9c28-5149-a51e-2ef1db3aabac', 'Türkçe', 'Noktalama İşaretleri', 'multiple_choice', 2,
 '“Saat 14___30’da buluşalım.” cümlesinde boşluğa hangi işaret gelmelidir?',
 '{"options":["Kesme işareti","Soru işareti","Ünlem işareti","Tırnak işareti","Nokta"],"correctIndex":4}'::jsonb,
 'Saat ile dakika arasına nokta konur. Bu nedenle doğru yazım “14.30” olur.',
 '"Kesme işareti" cümlede sayıdan sonra ek ayırmak için kullanılmıştır. Saat ile dakikayı nokta ayırır.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-nkt-sd-010
('ee4240fd-9efa-588c-8496-766800d429de', 'Türkçe', 'Noktalama İşaretleri', 'multiple_choice', 1,
 'Satır sonuna sığmayan sözcüğü bölerken hangi işaret kullanılır?',
 '{"options":["Virgül","Nokta","Kısa çizgi","İki nokta","Kesme işareti"],"correctIndex":2}'::jsonb,
 'Satır sonunda bölünen sözcüğe kısa çizgi konur. Sözcük alt satırda devam eder.',
 '"Virgül" cümle içinde sözcükleri veya ögeleri ayırır. Sözcük bölmek için kısa çizgi kullanılır.',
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
--   'dde800e7-612e-5666-a8e9-ac778f1a3e68',
--   '531121ae-ed4b-59e9-a450-4e11270724e2',
--   'aacea657-47b6-5188-b4e4-0802b79f64e7',
--   '0a946a55-ed67-5faf-8a6e-5eb8335c9dae',
--   '608b6c1f-243e-534e-b99d-ba28d5d2d856',
--   '52a64eb3-512f-5683-83dd-da2fd09120a3',
--   '6397cc5f-ccc2-505c-8992-eb976707e2e0',
--   '72ce1619-a8f4-5d3c-80c4-de16a75fb233',
--   '200e51ca-9c28-5149-a51e-2ef1db3aabac',
--   'ee4240fd-9efa-588c-8496-766800d429de'
-- );
