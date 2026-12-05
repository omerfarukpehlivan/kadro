-- =============================================================================
-- E-KPSS · Vatandaşlık · İdare Hukuku · sade · 10 soru
-- Kaynak: docs/soru_havuzu/ekpss/07_vatandaslik_idare_hukuku_sade.md (elle düzenlemeyin; derleyici üretir)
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
-- ekpss-idr-sd-001
('deb49fe3-566a-5a28-b216-f3368e5736f1', 'Vatandaşlık', 'İdare Hukuku', 'multiple_choice', 1,
 'Bir ilin en büyük yönetim amiri kimdir?',
 '{"options":["Vali","Kaymakam","Muhtar","Belediye Başkanı","Müdür"],"correctIndex":0}'::jsonb,
 'İlin en büyük yönetim amiri validir. Vali ilde devleti temsil eder.',
 '"Belediye Başkanı" da ilde önemli bir görevlidir. Ama o belediyeyi yönetir, devleti temsil etmez.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-idr-sd-002
('05f37c45-c2b7-5506-9bf1-9bb204532b67', 'Vatandaşlık', 'İdare Hukuku', 'multiple_choice', 1,
 'İlçede devleti temsil eden yönetici kimdir?',
 '{"options":["Vali","Muhtar","Kaymakam","Zabıta","Hakim"],"correctIndex":2}'::jsonb,
 'İlçenin yönetim amiri kaymakamdır. Kaymakam valiye bağlı çalışır.',
 '"Vali" de bir yönetim amiridir. Ama vali ilçenin değil, ilin başındadır.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-idr-sd-003
('fd161565-873c-51fa-8b76-b6783581c99c', 'Vatandaşlık', 'İdare Hukuku', 'multiple_choice', 1,
 'Köy yönetiminin başında kim bulunur?',
 '{"options":["Kaymakam","Muhtar","Vali","Bekçi","İmam"],"correctIndex":1}'::jsonb,
 'Köy yönetiminin başında muhtar bulunur. Muhtarı köyde yaşayan seçmenler seçer.',
 '"Kaymakam" köylerle de ilgilenir. Ama kaymakam köyün değil, ilçenin yöneticisidir.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-idr-sd-004
('f3d5e4a1-67af-53ad-a1b1-0d707df6741f', 'Vatandaşlık', 'İdare Hukuku', 'multiple_choice', 1,
 'Belediye başkanını kim seçer?',
 '{"options":["Vali","Kaymakam","Bakanlar","O yerdeki seçmenler","Meclis Başkanı"],"correctIndex":3}'::jsonb,
 'Belediye başkanını o yerdeki seçmenler seçer. Seçim yerel seçimlerde yapılır.',
 '"Vali" ilde yetkili bir yöneticidir. Ama belediye başkanını vali değil, seçmenler belirler.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-idr-sd-005
('f1ffd1c3-71dc-53ea-81a1-3a56c5c98ce9', 'Vatandaşlık', 'İdare Hukuku', 'multiple_choice', 1,
 'Yerel seçimler Anayasaya göre kaç yılda bir yapılır?',
 '{"options":["4","6","3","7","5"],"correctIndex":4}'::jsonb,
 'Yerel seçimler beş yılda bir yapılır. Belediye başkanları ve muhtarlar seçilir.',
 '"4" yıl bazı eski seçim dönemlerini akla getirir. Yerel seçimler için süre beş yıldır.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-idr-sd-006
('c645b9d5-d498-5e55-afbe-f0b02853f156', 'Vatandaşlık', 'İdare Hukuku', 'multiple_choice', 2,
 'Türkiye’de valiler kim tarafından atanır?',
 '{"options":["Halk","Cumhurbaşkanı","Kaymakam","Belediye Meclisi","Yargıtay"],"correctIndex":1}'::jsonb,
 'Valileri Cumhurbaşkanı atar. Vali, halkın oyuyla seçilerek göreve gelmez.',
 '"Halk" belediye başkanını ve muhtarı seçer. Vali ise atama ile göreve gelir.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-idr-sd-007
('d900143a-ffaa-520a-9319-01437077ee34', 'Vatandaşlık', 'İdare Hukuku', 'multiple_choice', 2,
 'Aşağıdakilerden hangisi bir yerel yönetim kuruluşudur?',
 '{"options":["Bakanlık","Valilik","Kaymakamlık","Büyükelçilik","Belediye"],"correctIndex":4}'::jsonb,
 'Belediye bir yerel yönetim kuruluşudur. Organlarını yöre halkı seçer.',
 '"Valilik" ilde bulunan bir kurumdur. Ama valilik merkezi yönetimin taşradaki birimidir.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-idr-sd-008
('3b72c8e4-e9e7-55ff-b526-13b7935f5838', 'Vatandaşlık', 'İdare Hukuku', 'multiple_choice', 2,
 'Yönetimin işlemlerine karşı açılan davaya genellikle hangi mahkeme bakar?',
 '{"options":["İdare mahkemesi","Aile mahkemesi","İş mahkemesi","Ceza mahkemesi","Ticaret mahkemesi"],"correctIndex":0}'::jsonb,
 'Yönetimin işlemlerine karşı idare mahkemesine gidilir. Böylece yönetim yargıyla denetlenir.',
 '"Ceza mahkemesi" de devletle ilgili bir mahkeme gibi görünür. Ama ceza mahkemesi suçlara bakar.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-idr-sd-009
('e699ded5-1c41-58ed-a471-b162cae92960', 'Vatandaşlık', 'İdare Hukuku', 'multiple_choice', 2,
 'Vatandaşların yönetimle ilgili şikayetlerini inceleyen, Meclise bağlı kurum hangisidir?',
 '{"options":["Sayıştay","Merkez Bankası","Diyanet İşleri","Kamu Denetçiliği Kurumu","Kızılay"],"correctIndex":3}'::jsonb,
 'Bu işi Kamu Denetçiliği Kurumu yapar. Kuruma ombudsmanlık da denir.',
 '"Sayıştay" da Meclis adına çalışan bir kurumdur. Ama Sayıştay kamu hesaplarını denetler.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-idr-sd-010
('33025ecd-dc21-5c53-96d9-605039f1d9fd', 'Vatandaşlık', 'İdare Hukuku', 'multiple_choice', 1,
 'Mahalle yönetiminde halkın seçtiği görevli kimdir?',
 '{"options":["Vali","Kaymakam","Muhtar","Müftü","Savcı"],"correctIndex":2}'::jsonb,
 'Mahallede halkın seçtiği görevli muhtardır. Muhtar bazı belge işlerinde yardımcı olur.',
 '"Kaymakam" mahallelerin bağlı olduğu ilçeyi yönetir. Ama kaymakamı mahalle halkı seçmez.',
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
--   'deb49fe3-566a-5a28-b216-f3368e5736f1',
--   '05f37c45-c2b7-5506-9bf1-9bb204532b67',
--   'fd161565-873c-51fa-8b76-b6783581c99c',
--   'f3d5e4a1-67af-53ad-a1b1-0d707df6741f',
--   'f1ffd1c3-71dc-53ea-81a1-3a56c5c98ce9',
--   'c645b9d5-d498-5e55-afbe-f0b02853f156',
--   'd900143a-ffaa-520a-9319-01437077ee34',
--   '3b72c8e4-e9e7-55ff-b526-13b7935f5838',
--   'e699ded5-1c41-58ed-a471-b162cae92960',
--   '33025ecd-dc21-5c53-96d9-605039f1d9fd'
-- );
