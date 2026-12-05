-- =============================================================================
-- E-KPSS · Türkçe · Cümlede Anlam · sade · 20 soru
-- Kaynak: docs/soru_havuzu/ekpss/15_turkce_cumlede_anlam_sade.md (elle düzenlemeyin; derleyici üretir)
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
-- ekpss-cma-sd-001
('d985aeb8-fcd7-551f-92cc-a952c92e530b', 'Türkçe', 'Cümlede Anlam', 'multiple_choice', 1,
 '“Yağmur yağdığı için maç ertelendi.” cümlesinde maç neden ertelendi?',
 '{"options":["Hava ısındığı için","Oyuncular uyuduğu için","Yağmur yağdığı için","Saha boyandığı için","Seyirci coştuğu için"],"correctIndex":2}'::jsonb,
 'Cümlede maçın yağmur yüzünden ertelendiği söyleniyor. Yağmur burada nedendir.',
 '"Hava ısındığı için" ifadesi cümlede geçmez. Maçın ertelenmesine neden olan yağmurdur.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-cma-sd-002
('61f6328f-858f-5a36-bb90-85bd5545d202', 'Türkçe', 'Cümlede Anlam', 'multiple_choice', 1,
 '“Sınavı kazanmak için çok çalıştı.” cümlesinde çalışmanın amacı nedir?',
 '{"options":["Erken uyumak","Spor yapmak","Para biriktirmek","Tatile çıkmak","Sınavı kazanmak"],"correctIndex":4}'::jsonb,
 'Kişi sınavı kazanmayı hedefliyor. Çok çalışmasının amacı da budur.',
 '"Tatile çıkmak" bir amaç olabilir. Ama cümlede amaç sınavı kazanmaktır.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-cma-sd-003
('19913957-943a-57b3-bd50-1a08ed3341a8', 'Türkçe', 'Cümlede Anlam', 'multiple_choice', 2,
 '“Erken kalkarsan otobüse yetişirsin.” cümlesinde hangi anlam ilişkisi vardır?',
 '{"options":["Pişmanlık","Koşul","Şaşırma","Karşılaştırma","Yakınma"],"correctIndex":1}'::jsonb,
 'Otobüse yetişmek erken kalkma şartına bağlanmıştır. Bu bir koşul cümlesidir.',
 '"Pişmanlık" geçmişte yapılan bir işe üzülmektir. Bu cümlede ise bir şart söyleniyor.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-cma-sd-004
('e1dddd84-baca-5737-8231-d9cc98a081f8', 'Türkçe', 'Cümlede Anlam', 'multiple_choice', 1,
 '“Keşke dün o kadar geç yatmasaydım.” cümlesinde hangi duygu vardır?',
 '{"options":["Sevinç","Korku","Gurur","Pişmanlık","Öfke"],"correctIndex":3}'::jsonb,
 'Kişi dün geç yattığı için üzülüyor. “Keşke” sözcüğü pişmanlığı gösterir.',
 '"Sevinç" mutlu bir olay karşısında duyulur. Bu cümlede yapılan bir şeye üzülme vardır.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-cma-sd-005
('789f7e1a-8ad0-5351-a681-bab636bdfe39', 'Türkçe', 'Cümlede Anlam', 'multiple_choice', 1,
 '“Aa, sen de mi buradasın!” cümlesi hangi duyguyu anlatır?',
 '{"options":["Şaşırma","Üzülme","Sıkılma","Korkma","Utanma"],"correctIndex":0}'::jsonb,
 'Konuşan kişi karşısındakini orada beklemiyor. Cümle şaşkınlık anlatır.',
 '"Üzülme" duygusu için kötü bir olay gerekir. Burada beklenmedik bir karşılaşma var.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-cma-sd-006
('fc572dd9-5caf-56b1-aa2a-de2dcfecf2e3', 'Türkçe', 'Cümlede Anlam', 'multiple_choice', 2,
 '“Yarın hava güzel olur sanırım.” cümlesinde hangi anlam vardır?',
 '{"options":["Emir","Yasaklama","Teşekkür","Özür","Tahmin"],"correctIndex":4}'::jsonb,
 '“Sanırım” sözcüğü kesin bilgi verilmediğini gösterir. Kişi tahminde bulunuyor.',
 '"Emir" cümlesinde birine bir iş yaptırılır. Bu cümlede ise bir tahmin vardır.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-cma-sd-007
('086e0fdd-ecc2-5b2e-a4be-c52f9d48c080', 'Türkçe', 'Cümlede Anlam', 'multiple_choice', 1,
 '“Ayşe, kardeşinden daha hızlı koşar.” cümlesinde ne yapılmıştır?',
 '{"options":["Karşılaştırma","Rica","Uyarı","Dilek","Özür"],"correctIndex":0}'::jsonb,
 'Cümlede iki kişinin hızı yan yana değerlendirilir. Bu bir karşılaştırmadır.',
 '"Rica" birinden kibarca bir şey istemektir. Bu cümlede istek yoktur, iki kişi karşılaştırılır.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-cma-sd-008
('6ee14c81-4230-5449-8876-2635b84d3de6', 'Türkçe', 'Cümlede Anlam', 'multiple_choice', 1,
 '“Lütfen kapıyı yavaşça kapatır mısın?” cümlesi ne bildirir?',
 '{"options":["Pişmanlık","Tahmin","Rica","Övgü","Şikâyet"],"correctIndex":2}'::jsonb,
 '“Lütfen” sözcüğüyle kibarca bir istekte bulunuluyor. Bu cümle rica bildirir.',
 '"Tahmin" ileride olacak bir şeyi kestirmektir. Bu cümlede kibar bir istek vardır.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-cma-sd-009
('3ac50e5f-aaf5-5241-938b-540df87c7cc7', 'Türkçe', 'Cümlede Anlam', 'multiple_choice', 2,
 'Hangi cümle kişiden kişiye değişen bir görüş bildirir?',
 '{"options":["Su ısınınca buharlaşır.","Ankara başkentimizdir.","Bir hafta yedi gündür.","En güzel renk mavidir.","Karenin dört kenarı vardır."],"correctIndex":3}'::jsonb,
 'En güzel renk herkese göre farklı olabilir. Bu yüzden cümle özneldir.',
 '"Ankara başkentimizdir." cümlesi herkes için doğrulanabilir. Kişisel bir görüş taşımaz.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-cma-sd-010
('2f7bf8c2-1c89-5a6c-9492-ad9fe709281d', 'Türkçe', 'Cümlede Anlam', 'multiple_choice', 2,
 'Hangi cümle herkesçe kontrol edilebilen bir bilgi verir?',
 '{"options":["Kış en kötü mevsimdir.","Mart ayı 31 gündür.","Bu film çok sıkıcı.","Çilek harika bir meyvedir.","Mavi sana çok yakışıyor."],"correctIndex":1}'::jsonb,
 'Mart ayının gün sayısı takvimden kontrol edilebilir. Bu nesnel bir bilgidir.',
 '"Bu film çok sıkıcı." cümlesi kişisel bir düşüncedir. Başka biri filmi beğenebilir.',
 array['ekpss_common']::text[], 'simplified', 10, false),
-- ekpss-cma-sd-011
('5122a209-de55-5e9a-b2bb-d0ff8e0dd0e8', 'Türkçe', 'Cümlede Anlam', 'multiple_choice', 1,
 '“Hiç dinlenmeden çalıştı, bu yüzden çok yoruldu.” cümlesinde sonuç hangisidir?',
 '{"options":["Çok yorulması","Hiç dinlenmemesi","Erken uyanması","Evden çıkması","İşe başlaması"],"correctIndex":0}'::jsonb,
 'Dinlenmeden çalışmak nedendir. Bunun sonunda kişi çok yorulmuştur.',
 '"Hiç dinlenmemesi" yorgunluğun nedenidir. Soruda ise sonuç isteniyor.',
 array['ekpss_common']::text[], 'simplified', 11, false),
-- ekpss-cma-sd-012
('26cb2a96-3a1b-584d-98a0-201efdb81a18', 'Türkçe', 'Cümlede Anlam', 'multiple_choice', 2,
 '“Bir daha geç kalırsan seni beklemem.” cümlesi ne bildirir?',
 '{"options":["Övgü","Teşekkür","Uyarı","Kutlama","Dilek"],"correctIndex":2}'::jsonb,
 'Konuşan kişi geç kalmanın sonucunu önceden söylüyor. Bu bir uyarıdır.',
 '"Dilek" güzel bir şeyin olmasını istemektir. Bu cümlede karşıdaki kişi uyarılıyor.',
 array['ekpss_common']::text[], 'simplified', 12, false),
-- ekpss-cma-sd-013
('b292e327-cb44-593e-82e3-15a1f5c27213', 'Türkçe', 'Cümlede Anlam', 'multiple_choice', 1,
 '“Resmin gerçekten çok güzel olmuş.” cümlesi ne bildirir?',
 '{"options":["Yakınma","Korku","Yasak","Pişmanlık","Övgü"],"correctIndex":4}'::jsonb,
 'Konuşan kişi resmi beğendiğini söylüyor. Bu cümle övgü bildirir.',
 '"Yakınma" bir durumdan şikâyet etmektir. Bu cümlede ise beğeni anlatılır.',
 array['ekpss_common']::text[], 'simplified', 13, false),
-- ekpss-cma-sd-014
('703a2ed8-d463-585c-952f-bfe2e0829fdf', 'Türkçe', 'Cümlede Anlam', 'multiple_choice', 1,
 '“Umarım ameliyatın iyi geçer.” cümlesinde hangi anlam vardır?',
 '{"options":["Emir","Dilek","Karşılaştırma","Pişmanlık","Alay"],"correctIndex":1}'::jsonb,
 '“Umarım” sözcüğü güzel bir sonucun istendiğini gösterir. Bu bir dilek cümlesidir.',
 '"Emir" birine bir işi yapmasını söylemektir. Bu cümlede iyi bir sonuç diliyoruz.',
 array['ekpss_common']::text[], 'simplified', 14, false),
-- ekpss-cma-sd-015
('5fa44af4-dbb7-5d38-8bc4-a125daadc5ec', 'Türkçe', 'Cümlede Anlam', 'multiple_choice', 2,
 '“Yine odanı toplamamışsın.” diyen kişi ne yapıyor?',
 '{"options":["Kutluyor","Teşekkür ediyor","İzin istiyor","Yakınıyor","Özür diliyor"],"correctIndex":3}'::jsonb,
 '“Yine” sözcüğü aynı durumun tekrarlandığını gösterir. Kişi bundan yakınıyor.',
 '"Kutluyor" sözü sevinçli olaylar için kullanılır. Bu cümlede bir şikâyet vardır.',
 array['ekpss_common']::text[], 'simplified', 15, false),
-- ekpss-cma-sd-016
('fe6d4160-3022-5e64-9406-4e92e9aab2b9', 'Türkçe', 'Cümlede Anlam', 'multiple_choice', 1,
 '“Çok susadığım için …” cümlesi hangisiyle anlamlı tamamlanır?',
 '{"options":["montumu giydim","ışığı kapattım","kapıyı boyadım","su içtim","uykuya daldım"],"correctIndex":3}'::jsonb,
 'Susayan kişi su içer. Bu tamamlama neden ve sonuç ilişkisini kurar.',
 '"montumu giydim" sözü üşüme ile ilgilidir. Susama için uygun sonuç su içmektir.',
 array['ekpss_common']::text[], 'simplified', 16, false),
-- ekpss-cma-sd-017
('7cabd89d-92eb-5016-8e1f-2b3f7866fa54', 'Türkçe', 'Cümlede Anlam', 'multiple_choice', 1,
 '“Hava çok soğuktu, bu yüzden …” cümlesi nasıl tamamlanır?',
 '{"options":["denize girdik","kalın giyindik","pencereyi açtık","dondurma aradık","şapkayı çıkardık"],"correctIndex":1}'::jsonb,
 'Soğuk havada insanlar kalın giyinir. Bu tamamlama cümleyi anlamlı yapar.',
 '"denize girdik" sıcak havaya uygun bir davranıştır. Soğukta kalın giyinmek beklenir.',
 array['ekpss_common']::text[], 'simplified', 17, false),
-- ekpss-cma-sd-018
('30c6efbc-34bf-54df-a1f5-6fbeaaad6bee', 'Türkçe', 'Cümlede Anlam', 'multiple_choice', 1,
 '“Önce ellerini yıkadı, sonra sofraya oturdu.” cümlesinde ilk yapılan iş hangisidir?',
 '{"options":["Ellerini yıkamak","Sofraya oturmak","Yemek pişirmek","Bulaşık yıkamak","Sofrayı toplamak"],"correctIndex":0}'::jsonb,
 '“Önce” sözcüğü ilk yapılan işi gösterir. İlk iş elleri yıkamaktır.',
 '"Sofraya oturmak" cümlede ikinci sırada gelir. “Sonra” sözcüğü bunu gösterir.',
 array['ekpss_common']::text[], 'simplified', 18, false),
-- ekpss-cma-sd-019
('e5adeb12-a8e3-57d5-b3d5-ca86c7d33046', 'Türkçe', 'Cümlede Anlam', 'multiple_choice', 2,
 '“Pazara gittim ama domates alamadım.” cümlesine göre ne olmuştur?',
 '{"options":["Pazara gidilememiş","Domates satılmış","Domates alınamamış","Evde yemek yapılmış","Pazar yeri taşınmış"],"correctIndex":2}'::jsonb,
 'Kişi pazara gitmiş fakat domates alamamıştır. “Ama” sözcüğü beklentinin gerçekleşmediğini gösterir.',
 '"Pazara gidilememiş" seçeneği cümleye aykırıdır. Kişi pazara gittiğini açıkça söylüyor.',
 array['ekpss_common']::text[], 'simplified', 19, false),
-- ekpss-cma-sd-020
('676479d7-b428-594c-8098-6578e775881f', 'Türkçe', 'Cümlede Anlam', 'multiple_choice', 2,
 '“Kardeşim kadar sabırlı birini görmedim.” cümlesinde kardeş için ne söyleniyor?',
 '{"options":["Çok yaramaz olduğu","Hiç konuşmadığı","Sık sık kızdığı","Çabuk sıkıldığı","Çok sabırlı olduğu"],"correctIndex":4}'::jsonb,
 'Cümle kardeşin sabırda herkesten ileride olduğunu anlatır. Bu bir övgüdür.',
 '"Sık sık kızdığı" sabırlı olmanın tersine yakındır. Cümle kardeşin çok sabırlı olduğunu söylüyor.',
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
--   'd985aeb8-fcd7-551f-92cc-a952c92e530b',
--   '61f6328f-858f-5a36-bb90-85bd5545d202',
--   '19913957-943a-57b3-bd50-1a08ed3341a8',
--   'e1dddd84-baca-5737-8231-d9cc98a081f8',
--   '789f7e1a-8ad0-5351-a681-bab636bdfe39',
--   'fc572dd9-5caf-56b1-aa2a-de2dcfecf2e3',
--   '086e0fdd-ecc2-5b2e-a4be-c52f9d48c080',
--   '6ee14c81-4230-5449-8876-2635b84d3de6',
--   '3ac50e5f-aaf5-5241-938b-540df87c7cc7',
--   '2f7bf8c2-1c89-5a6c-9492-ad9fe709281d',
--   '5122a209-de55-5e9a-b2bb-d0ff8e0dd0e8',
--   '26cb2a96-3a1b-584d-98a0-201efdb81a18',
--   'b292e327-cb44-593e-82e3-15a1f5c27213',
--   '703a2ed8-d463-585c-952f-bfe2e0829fdf',
--   '5fa44af4-dbb7-5d38-8bc4-a125daadc5ec',
--   'fe6d4160-3022-5e64-9406-4e92e9aab2b9',
--   '7cabd89d-92eb-5016-8e1f-2b3f7866fa54',
--   '30c6efbc-34bf-54df-a1f5-6fbeaaad6bee',
--   'e5adeb12-a8e3-57d5-b3d5-ca86c7d33046',
--   '676479d7-b428-594c-8098-6578e775881f'
-- );
