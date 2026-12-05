-- =============================================================================
-- E-KPSS · Güncel Bilgiler · UNESCO Miras Listesi · sade · 10 soru
-- Kaynak: docs/soru_havuzu/ekpss/11_guncel_unesco_miras_listesi_sade.md (elle düzenlemeyin; derleyici üretir)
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
-- ekpss-unm-sd-001
('c17da124-b3c3-5cfb-9e77-c0f67e7be07d', 'Güncel Bilgiler', 'UNESCO Miras Listesi', 'multiple_choice', 1,
 'Göbeklitepe hangi ilimizdedir?',
 '{"options":["Diyarbakır","Mardin","Şanlıurfa","Gaziantep","Adıyaman"],"correctIndex":2}'::jsonb,
 'Göbeklitepe Şanlıurfa’dadır. Burada çok eski dikili taşlar bulunur.',
 '"Adıyaman" ünlü Nemrut Dağı ile tanınır. Göbeklitepe ise Şanlıurfa’dadır.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-unm-sd-002
('13cc82fe-8a8c-545c-aace-819ee389be5b', 'Güncel Bilgiler', 'UNESCO Miras Listesi', 'multiple_choice', 1,
 'Beyaz travertenleriyle ünlü Pamukkale hangi ilimizdedir?',
 '{"options":["Aydın","Muğla","Burdur","Denizli","Uşak"],"correctIndex":3}'::jsonb,
 'Pamukkale Denizli ilindedir. Yanında Hierapolis antik kenti bulunur.',
 '"Aydın" Denizli’ye komşu bir ildir. Pamukkale ise Denizli sınırları içindedir.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-unm-sd-003
('7d174f9f-5158-56cf-9d21-e1809b656a08', 'Güncel Bilgiler', 'UNESCO Miras Listesi', 'multiple_choice', 1,
 'Peribacalarıyla ünlü Göreme hangi ilimizdedir?',
 '{"options":["Kayseri","Nevşehir","Niğde","Aksaray","Kırşehir"],"correctIndex":1}'::jsonb,
 'Göreme Nevşehir ilindedir. Bölge Kapadokya adıyla da bilinir.',
 '"Kayseri" de Kapadokya’ya yakın bir ildir. Ama Göreme Nevşehir’e bağlıdır.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-unm-sd-004
('8e75a6aa-e776-58f8-be0c-c8e223fd9032', 'Güncel Bilgiler', 'UNESCO Miras Listesi', 'multiple_choice', 1,
 'Dev taş heykelleriyle ünlü Nemrut Dağı UNESCO alanı hangi ilimizdedir?',
 '{"options":["Adıyaman","Bitlis","Malatya","Elazığ","Siirt"],"correctIndex":0}'::jsonb,
 'Bu alan Adıyaman ilindedir. Heykeller Kommagene Krallığı döneminden kalmıştır.',
 '"Bitlis" ilinde de Nemrut adlı bir dağ vardır. Heykelli Nemrut Dağı ise Adıyaman’dadır.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-unm-sd-005
('f8c699c6-640c-51d5-b1ee-cdac2163896b', 'Güncel Bilgiler', 'UNESCO Miras Listesi', 'multiple_choice', 1,
 'Tarihi evleriyle UNESCO listesinde yer alan Safranbolu hangi ildedir?',
 '{"options":["Kastamonu","Bartın","Bolu","Zonguldak","Karabük"],"correctIndex":4}'::jsonb,
 'Safranbolu Karabük iline bağlıdır. İlçe eski Türk evleriyle ünlüdür.',
 '"Kastamonu" da tarihi evleriyle bilinir. Ama Safranbolu Karabük’ün ilçesidir.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-unm-sd-006
('78f92f0a-4d6d-5854-98a0-9515744bff6b', 'Güncel Bilgiler', 'UNESCO Miras Listesi', 'multiple_choice', 1,
 'UNESCO listesindeki Selimiye Camii hangi ilimizdedir?',
 '{"options":["İstanbul","Edirne","Bursa","Konya","Kırklareli"],"correctIndex":1}'::jsonb,
 'Selimiye Camii Edirne şehrindedir. Bu ünlü camiyi Mimar Sinan yapmıştır.',
 '"İstanbul" Mimar Sinan’ın birçok eserini barındırır. Selimiye Camii ise Edirne’dedir.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-unm-sd-007
('aef723a8-5b6e-5222-8c49-8700db2aa3e2', 'Güncel Bilgiler', 'UNESCO Miras Listesi', 'multiple_choice', 1,
 'Efes antik kenti hangi ilimizdedir?',
 '{"options":["Manisa","Muğla","İzmir","Balıkesir","Antalya"],"correctIndex":2}'::jsonb,
 'Efes antik kenti İzmir’in Selçuk ilçesindedir. Celsus Kütüphanesi burada bulunur.',
 '"Antalya" da çok sayıda antik kente sahiptir. Efes ise İzmir’dedir.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-unm-sd-008
('0348c0db-5030-5c7a-bec4-f35e508d61fb', 'Güncel Bilgiler', 'UNESCO Miras Listesi', 'multiple_choice', 1,
 'Truva antik kenti hangi ilimizdedir?',
 '{"options":["Balıkesir","Tekirdağ","İzmir","Yalova","Çanakkale"],"correctIndex":4}'::jsonb,
 'Truva antik kenti Çanakkale’dedir. Kent tahta at öyküsüyle tanınır.',
 '"Balıkesir" Çanakkale’ye komşu bir ildir. Truva ise Çanakkale sınırlarındadır.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-unm-sd-009
('e37e483d-dc6d-5af5-a70d-122eba9bb837', 'Güncel Bilgiler', 'UNESCO Miras Listesi', 'multiple_choice', 2,
 'Hititlerin başkenti Hattuşa hangi ilimizdedir?',
 '{"options":["Çorum","Ankara","Yozgat","Amasya","Tokat"],"correctIndex":0}'::jsonb,
 'Hattuşa antik kenti Çorum ilindedir. Burası eskiden Hititlerin başkentiydi.',
 '"Ankara" ilinde de Hitit eserleri sergilenir. Hattuşa kentinin yeri ise Çorum’dur.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-unm-sd-010
('8e76b0f7-f49b-5153-840b-3dbb95a49438', 'Güncel Bilgiler', 'UNESCO Miras Listesi', 'multiple_choice', 2,
 'UNESCO listesindeki Ani antik kenti hangi ilimizdedir?',
 '{"options":["Ardahan","Iğdır","Erzurum","Kars","Ağrı"],"correctIndex":3}'::jsonb,
 'Ani antik kenti Kars ilindedir. Kent eski ticaret yolları üzerindeydi.',
 '"Erzurum" tarihi eserleri bol bir ildir. Ani ise Kars’ın sınır bölgesindedir.',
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
--   'c17da124-b3c3-5cfb-9e77-c0f67e7be07d',
--   '13cc82fe-8a8c-545c-aace-819ee389be5b',
--   '7d174f9f-5158-56cf-9d21-e1809b656a08',
--   '8e75a6aa-e776-58f8-be0c-c8e223fd9032',
--   'f8c699c6-640c-51d5-b1ee-cdac2163896b',
--   '78f92f0a-4d6d-5854-98a0-9515744bff6b',
--   'aef723a8-5b6e-5222-8c49-8700db2aa3e2',
--   '0348c0db-5030-5c7a-bec4-f35e508d61fb',
--   'e37e483d-dc6d-5af5-a70d-122eba9bb837',
--   '8e76b0f7-f49b-5153-840b-3dbb95a49438'
-- );
