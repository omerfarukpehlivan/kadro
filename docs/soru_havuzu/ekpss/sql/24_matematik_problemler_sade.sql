-- =============================================================================
-- E-KPSS · Matematik & Geometri · Yaş, İşçi, Hareket, Yüzde ve Karışım Problemleri · sade · 10 soru
-- Kaynak: docs/soru_havuzu/ekpss/24_matematik_problemler_sade.md (elle düzenlemeyin; derleyici üretir)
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
-- ekpss-yih-sd-001
('40b68e54-1f16-5ca9-bbb9-266666b0602d', 'Matematik & Geometri', 'Yaş, İşçi, Hareket, Yüzde ve Karışım Problemleri', 'multiple_choice', 1,
 'Ayşe 12 yaşında. Ayşe 5 yıl sonra kaç yaşında olur?',
 '{"options":["7","60","15","22","17"],"correctIndex":4}'::jsonb,
 'Yıllar geçtikçe insanın yaşı artar. 12 artı 5 ile yeni yaş 17 bulunur.',
 '"7" sonucu çıkarma yapınca bulunur. Gelecek yıllar için toplama yapılır.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-yih-sd-002
('f9f062b2-57c5-559d-9b3a-68eba88f30e6', 'Matematik & Geometri', 'Yaş, İşçi, Hareket, Yüzde ve Karışım Problemleri', 'multiple_choice', 1,
 'Ali 20 yaşında. Ali 4 yıl önce kaç yaşındaydı?',
 '{"options":["24","5","16","80","18"],"correctIndex":2}'::jsonb,
 'Geçmişteki yaş bugünkünden daha küçüktür. 20 eksi 4 ile 16 bulunur.',
 '"24" yaşı Ali’nin 4 yıl sonraki yaşıdır. Soruda geçmiş soruluyor.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-yih-sd-003
('3268ee62-2195-50de-9ccf-936381e8d766', 'Matematik & Geometri', 'Yaş, İşçi, Hareket, Yüzde ve Karışım Problemleri', 'multiple_choice', 1,
 'Bir anne 40, kızı 15 yaşındadır. Aralarındaki yaş farkı kaçtır?',
 '{"options":["25","55","35","20","30"],"correctIndex":0}'::jsonb,
 'Yaş farkı için büyükten küçük çıkarılır. 40 eksi 15 ile 25 bulunur.',
 '"55" yaşların toplamıdır. Fark için çıkarma yapılmalıdır.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-yih-sd-004
('706d4c4b-e668-5ab5-b976-a64fc564657f', 'Matematik & Geometri', 'Yaş, İşçi, Hareket, Yüzde ve Karışım Problemleri', 'multiple_choice', 2,
 'Bir usta bir işi 6 günde bitiriyor. Usta 1 günde işin kaçta kaçını yapar?',
 '{"options":["6","1/3","1/2","1/6","5/6"],"correctIndex":3}'::jsonb,
 'İşin tamamı altı eşit güne bölünür. Bir günde işin 1/6’sı yapılır.',
 '"5/6" bir gün sonunda kalan iştir. Soruda yapılan bölüm isteniyor.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-yih-sd-005
('98eb1d9b-8b4f-54fe-a4e8-ab3c8ab07252', 'Matematik & Geometri', 'Yaş, İşçi, Hareket, Yüzde ve Karışım Problemleri', 'multiple_choice', 2,
 'Aynı hızla çalışan 2 işçi bir işi 8 günde yapıyor. Bu işi 4 işçi kaç günde yapar?',
 '{"options":["16","4","10","6","2"],"correctIndex":1}'::jsonb,
 'İşçi sayısı iki katına çıkınca süre yarıya iner. 8 günün yarısı 4 gündür.',
 '"16" sonucu süre iki katına çıkarılınca bulunur. İşçi artınca süre azalır.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-yih-sd-006
('41e3efbb-5bb8-579f-a9da-6eab8575f1a0', 'Matematik & Geometri', 'Yaş, İşçi, Hareket, Yüzde ve Karışım Problemleri', 'multiple_choice', 1,
 'Saatte 60 kilometre giden araç 3 saatte kaç kilometre yol alır?',
 '{"options":["20","63","180","120","240"],"correctIndex":2}'::jsonb,
 'Her saat 60 kilometre gidilir. 60 ile 3 çarpılınca 180 bulunur.',
 '"20" sonucu 60 sayısı 3’e bölününce çıkar. Yol için çarpma yapılır.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-yih-sd-007
('e66f4d0e-5f4f-522a-bf7f-a1db9e045dd3', 'Matematik & Geometri', 'Yaş, İşçi, Hareket, Yüzde ve Karışım Problemleri', 'multiple_choice', 1,
 '150 kilometre yolu 3 saatte alan araç saatte kaç kilometre gider?',
 '{"options":["450","147","153","50","60"],"correctIndex":3}'::jsonb,
 'Hız için toplam yol geçen süreye bölünür. 150 bölü 3 ile 50 bulunur.',
 '"450" sonucu yol ile süre çarpılınca çıkar. Hız için bölme yapılır.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-yih-sd-008
('e5699059-c8d5-5dd2-8b08-f0a2c2334248', 'Matematik & Geometri', 'Yaş, İşçi, Hareket, Yüzde ve Karışım Problemleri', 'multiple_choice', 1,
 '200 liranın yüzde 10’u kaç liradır?',
 '{"options":["10","20","190","2","40"],"correctIndex":1}'::jsonb,
 'Yüzde 10, sayının onda biri demektir. 200’ün onda biri 20 eder.',
 '"190" sayısı 200’den doğrudan 10 çıkarılınca bulunur. Soruda yüzde 10 hesaplanır.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-yih-sd-009
('8f429913-d0c7-5e8c-a7fd-b94398098cd2', 'Matematik & Geometri', 'Yaş, İşçi, Hareket, Yüzde ve Karışım Problemleri', 'multiple_choice', 2,
 '80 liralık gömleğe yüzde 25 indirim yapılıyor. Gömleğin yeni fiyatı kaç liradır?',
 '{"options":["55","20","100","75","60"],"correctIndex":4}'::jsonb,
 '80 liranın yüzde 25’i 20 liradır. 80 eksi 20 ile yeni fiyat 60 olur.',
 '"20" lira yalnız indirim miktarıdır. Yeni fiyat için indirim çıkarılmalıdır.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-yih-sd-010
('51228ce6-a85a-533d-9ec8-59f7d254e6af', 'Matematik & Geometri', 'Yaş, İşçi, Hareket, Yüzde ve Karışım Problemleri', 'multiple_choice', 2,
 '20 gramlık tuzlu suyun 5 gramı tuzdur. Karışımın yüzde kaçı tuzdur?',
 '{"options":["25","15","20","5","50"],"correctIndex":0}'::jsonb,
 'Tuz, yirmi gramlık karışımın beş gramıdır. Bu oran yüzde 25 eder.',
 '"5" tuzun gram olarak miktarıdır. Soruda yüzde oranı isteniyor.',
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
--   '40b68e54-1f16-5ca9-bbb9-266666b0602d',
--   'f9f062b2-57c5-559d-9b3a-68eba88f30e6',
--   '3268ee62-2195-50de-9ccf-936381e8d766',
--   '706d4c4b-e668-5ab5-b976-a64fc564657f',
--   '98eb1d9b-8b4f-54fe-a4e8-ab3c8ab07252',
--   '41e3efbb-5bb8-579f-a9da-6eab8575f1a0',
--   'e66f4d0e-5f4f-522a-bf7f-a1db9e045dd3',
--   'e5699059-c8d5-5dd2-8b08-f0a2c2334248',
--   '8f429913-d0c7-5e8c-a7fd-b94398098cd2',
--   '51228ce6-a85a-533d-9ec8-59f7d254e6af'
-- );
