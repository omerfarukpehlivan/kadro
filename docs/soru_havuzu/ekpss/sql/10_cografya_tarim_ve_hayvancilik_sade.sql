-- =============================================================================
-- E-KPSS · Coğrafya · Türkiye'de Tarım ve Hayvancılık · sade · 10 soru
-- Kaynak: docs/soru_havuzu/ekpss/10_cografya_tarim_ve_hayvancilik_sade.md (elle düzenlemeyin; derleyici üretir)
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
-- ekpss-thy-sd-001
('0edc6bcd-9f64-5759-b31e-9ecfdc677277', 'Coğrafya', 'Türkiye''de Tarım ve Hayvancılık', 'multiple_choice', 1,
 'Türkiye’de çay en çok hangi ilde üretilir?',
 '{"options":["Adana","Rize","Konya","Malatya","Aydın"],"correctIndex":1}'::jsonb,
 'Çay en çok Rize’de üretilir. Bol yağış ve ılık hava çaya uygundur.',
 '"Adana" önemli bir tarım ilidir. Ama Adana’nın iklimi çay için uygun sayılmaz.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-thy-sd-002
('eb1004f9-5399-5b8d-b481-39d608a3b29e', 'Coğrafya', 'Türkiye''de Tarım ve Hayvancılık', 'multiple_choice', 1,
 'Türkiye’de fındık en çok hangi kıyılarda yetiştirilir?',
 '{"options":["Akdeniz kıyıları","Ege kıyıları","Marmara adaları","Van Gölü kıyıları","Karadeniz kıyıları"],"correctIndex":4}'::jsonb,
 'Fındık en çok Karadeniz kıyılarında yetiştirilir. Ordu ve Giresun fındığıyla ünlüdür.',
 '"Ege kıyıları" meyve ve zeytinle tanınır. Fındık için en uygun yer Karadeniz’dir.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-thy-sd-003
('c538efdc-da8e-5546-be74-c0ec75c00d83', 'Coğrafya', 'Türkiye''de Tarım ve Hayvancılık', 'multiple_choice', 2,
 'Türkiye’de en çok pamuk üreten il hangisidir?',
 '{"options":["Rize","Erzurum","Sinop","Şanlıurfa","Kastamonu"],"correctIndex":3}'::jsonb,
 'En çok pamuk Şanlıurfa’da üretilir. Sulama arttıkça pamuk üretimi de artmıştır.',
 '"Erzurum" büyük bir tarım ve hayvancılık ilidir. Ama soğuk iklimi pamuğa uygun değildir.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-thy-sd-004
('97e29ab1-85b9-502f-af27-123f999606a3', 'Coğrafya', 'Türkiye''de Tarım ve Hayvancılık', 'multiple_choice', 1,
 'Geniş tahıl alanlarıyla "tahıl ambarı" diye anılan ilimiz hangisidir?',
 '{"options":["Rize","Muğla","Konya","Artvin","Yalova"],"correctIndex":2}'::jsonb,
 'Konya geniş buğday alanlarıyla tanınır. Bu yüzden tahıl ambarı diye anılır.',
 '"Muğla" da tarım yapılan bir ilimizdir. Ama Muğla’nın arazisi geniş tahıl tarımına daha az uygundur.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-thy-sd-005
('0cea67bf-649d-5265-9a13-111420d44778', 'Coğrafya', 'Türkiye''de Tarım ve Hayvancılık', 'multiple_choice', 1,
 'Akdeniz kıyısında yetişen ve soğuğu sevmeyen meyve hangisidir?',
 '{"options":["Muz","Elma","Vişne","Ayva","Armut"],"correctIndex":0}'::jsonb,
 'Muz sıcak iklim ister ve soğuktan zarar görür. Mersin’in Anamur ilçesi muzla ünlüdür.',
 '"Elma" çok yetiştirilen bir meyvedir. Ama elma soğuk geçen yerlerde de yetişir.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-thy-sd-006
('910a372e-537e-5fe9-8ba1-0ac56152180b', 'Coğrafya', 'Türkiye''de Tarım ve Hayvancılık', 'multiple_choice', 1,
 'Bozkır alanlarda en yaygın beslenen hayvan hangisidir?',
 '{"options":["Manda","Deve","Ren geyiği","Koyun","At"],"correctIndex":3}'::jsonb,
 'Bozkırlarda en çok koyun beslenir. Koyun kısa otlardan iyi yararlanır.',
 '"Manda" da beslenen bir hayvandır. Ama manda sulak yerleri daha çok sever.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-thy-sd-007
('c00eef03-3617-5e32-8eed-c927472953eb', 'Coğrafya', 'Türkiye''de Tarım ve Hayvancılık', 'multiple_choice', 2,
 'Gür çayırlarda büyükbaş hayvancılığın yaygın olduğu yer neresidir?',
 '{"options":["Erzurum ve Kars çevresi","Şanlıurfa çevresi","Antalya kıyıları","Konya Ovası","Gediz Ovası"],"correctIndex":0}'::jsonb,
 'Erzurum ve Kars çevresinde yaz yağışları gür çayır oluşturur. Burada büyükbaş hayvancılık yaygındır.',
 '"Konya Ovası" hayvancılık da yapılan bir yerdir. Ama kurak otlaklarında daha çok koyun beslenir.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-thy-sd-008
('07524386-eff0-5839-958c-9f266e5d8352', 'Coğrafya', 'Türkiye''de Tarım ve Hayvancılık', 'multiple_choice', 1,
 'Güneydoğu Anadolu’da tarımda sulamayı artıran büyük proje hangisidir?',
 '{"options":["Marmaray","TOKİ","Yeşilay","TÜBİTAK","GAP"],"correctIndex":4}'::jsonb,
 'Bu proje Güneydoğu Anadolu Projesi, yani GAP’tır. Proje ile sulanan alanlar artmıştır.',
 '"Marmaray" da büyük bir projedir. Ama Marmaray İstanbul’da bir ulaşım projesidir.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-thy-sd-009
('6e6a779e-354e-5c97-a5f5-77b5cdab2464', 'Coğrafya', 'Türkiye''de Tarım ve Hayvancılık', 'multiple_choice', 1,
 'Toprağın dinlenmesi için bir süre ekilmeden bırakılmasına ne denir?',
 '{"options":["Gübreleme","Sulama","Nadas","Hasat","İlaçlama"],"correctIndex":2}'::jsonb,
 'Toprağı dinlenmeye bırakmaya nadas denir. Kurak yerlerde bu yönteme başvurulur.',
 '"Hasat" da tarımla ilgili bir sözcüktür. Ama hasat, olgunlaşan ürünün toplanmasıdır.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-thy-sd-010
('d45af33f-a237-5024-9859-2ba5f83d92cb', 'Coğrafya', 'Türkiye''de Tarım ve Hayvancılık', 'multiple_choice', 1,
 'Zeytin ağacı en çok hangi iklimin görüldüğü yerlerde yetişir?',
 '{"options":["Sert karasal iklim","Akdeniz iklimi","Kutup iklimi","Yüksek dağ iklimi","Çöl iklimi"],"correctIndex":1}'::jsonb,
 'Zeytin en çok Akdeniz ikliminde yetişir. Ege ve Akdeniz kıyıları zeytinle ünlüdür.',
 '"Sert karasal iklim" kışları çok soğuk geçer. Zeytin ağacı bu soğuktan zarar görür.',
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
--   '0edc6bcd-9f64-5759-b31e-9ecfdc677277',
--   'eb1004f9-5399-5b8d-b481-39d608a3b29e',
--   'c538efdc-da8e-5546-be74-c0ec75c00d83',
--   '97e29ab1-85b9-502f-af27-123f999606a3',
--   '0cea67bf-649d-5265-9a13-111420d44778',
--   '910a372e-537e-5fe9-8ba1-0ac56152180b',
--   'c00eef03-3617-5e32-8eed-c927472953eb',
--   '07524386-eff0-5839-958c-9f266e5d8352',
--   '6e6a779e-354e-5c97-a5f5-77b5cdab2464',
--   'd45af33f-a237-5024-9859-2ba5f83d92cb'
-- );
