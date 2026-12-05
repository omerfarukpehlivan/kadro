-- =============================================================================
-- E-KPSS · Vatandaşlık · Yasama, Yürütme ve Yargı · sade · 10 soru
-- Kaynak: docs/soru_havuzu/ekpss/06_vatandaslik_yasama_yurutme_ve_yargi_sade.md (elle düzenlemeyin; derleyici üretir)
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
-- ekpss-yyy-sd-001
('834664a8-055b-5d63-ac3e-a239d66724c9', 'Vatandaşlık', 'Yasama, Yürütme ve Yargı', 'multiple_choice', 1,
 'Türkiye’de kanun yapma yetkisi kime aittir?',
 '{"options":["Anayasa Mahkemesi","Bakanlıklar","Türkiye Büyük Millet Meclisi","Valilikler","Danıştay"],"correctIndex":2}'::jsonb,
 'Kanun yapma yetkisi Türkiye Büyük Millet Meclisi’nindir. Bu yetkiye yasama yetkisi denir.',
 '"Anayasa Mahkemesi" kanunlarla yakından ilgilidir. Ama mahkeme kanun yapmaz, kanunları denetler.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-yyy-sd-002
('4d2da8ec-9623-56ab-83a9-64d07b05cfc7', 'Vatandaşlık', 'Yasama, Yürütme ve Yargı', 'multiple_choice', 1,
 'Türkiye Büyük Millet Meclisi kaç milletvekilinden oluşur?',
 '{"options":["600","450","550","500","400"],"correctIndex":0}'::jsonb,
 'Mecliste altı yüz milletvekili vardır. Milletvekillerini halk seçer.',
 '"550" sayısı eskiden geçerliydi. 2017 değişikliğiyle sayı altı yüze çıktı.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-yyy-sd-003
('978de204-5883-55d2-875a-bdac2eccf9a9', 'Vatandaşlık', 'Yasama, Yürütme ve Yargı', 'multiple_choice', 1,
 'Milletvekili genel seçimleri kural olarak kaç yılda bir yapılır?',
 '{"options":["4","6","7","3","5"],"correctIndex":4}'::jsonb,
 'Milletvekili seçimleri beş yılda bir yapılır. Cumhurbaşkanı seçimi de aynı gün yapılır.',
 '"4" yıl daha önceki dönemde uygulanıyordu. Şimdiki Anayasaya göre süre beş yıldır.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-yyy-sd-004
('436e2f0b-4b5f-569b-afdb-3c29366a9b80', 'Vatandaşlık', 'Yasama, Yürütme ve Yargı', 'multiple_choice', 1,
 'Türkiye’de Cumhurbaşkanını kim seçer?',
 '{"options":["Milletvekilleri","Halk","Bakanlar","Valiler","Yargıçlar"],"correctIndex":1}'::jsonb,
 'Cumhurbaşkanını doğrudan halk seçer. Seçmenler sandıkta oy kullanır.',
 '"Milletvekilleri" eskiden Cumhurbaşkanını seçiyordu. Bugün bu seçimi doğrudan halk yapar.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-yyy-sd-005
('0f8d3bc0-7461-5659-87a9-826497904f29', 'Vatandaşlık', 'Yasama, Yürütme ve Yargı', 'multiple_choice', 1,
 'Bir kişi en erken kaç yaşında milletvekili olabilir?',
 '{"options":["21","25","30","18","40"],"correctIndex":3}'::jsonb,
 'On sekiz yaşını dolduran kişi milletvekili seçilebilir. Diğer yasal şartları da taşımalıdır.',
 '"25" yaş eskiden aranan bir sınırdı. Anayasa değişikliğiyle yaş on sekize indi.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-yyy-sd-006
('faf2e3b5-7823-54d9-89f5-326bdf3f2280', 'Vatandaşlık', 'Yasama, Yürütme ve Yargı', 'multiple_choice', 2,
 'Cumhurbaşkanlığına aday olacak kişi en az kaç yaşında olmalıdır?',
 '{"options":["18","25","30","35","40"],"correctIndex":4}'::jsonb,
 'Cumhurbaşkanı adayı en az kırk yaşında olmalıdır. Ayrıca yükseköğrenim görmüş olması gerekir.',
 '"18" yaş milletvekili seçilmek için yeterlidir. Cumhurbaşkanlığı için yaş sınırı daha yüksektir.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-yyy-sd-007
('5dc548d4-c47b-5134-be9d-f434f5b1b34b', 'Vatandaşlık', 'Yasama, Yürütme ve Yargı', 'multiple_choice', 1,
 'Anayasaya göre yürütme yetkisi ve görevi kime aittir?',
 '{"options":["Meclis Başkanı","Cumhurbaşkanı","Anayasa Mahkemesi","Yargıtay","Muhtarlar"],"correctIndex":1}'::jsonb,
 'Yürütme yetkisi ve görevi Cumhurbaşkanına aittir. Kanunların uygulanması yürütmenin işidir.',
 '"Meclis Başkanı" devletin önemli bir makamıdır. Ama Meclis Başkanı yasama organında görev yapar.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-yyy-sd-008
('c8c7fbbb-df13-59bb-8e58-602ac442bc25', 'Vatandaşlık', 'Yasama, Yürütme ve Yargı', 'multiple_choice', 1,
 'Türkiye’de yargı yetkisini kim kullanır?',
 '{"options":["Bakanlar","Milletvekilleri","Valiler","Bağımsız mahkemeler","Belediye meclisleri"],"correctIndex":3}'::jsonb,
 'Yargı yetkisini bağımsız ve tarafsız mahkemeler kullanır. Mahkemeler Türk milleti adına karar verir.',
 '"Milletvekilleri" yasama organında görev yapar. Uyuşmazlıklarda karar vermek mahkemelerin işidir.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-yyy-sd-009
('7ecb1892-27b9-5d56-9c44-fa2abccb59c2', 'Vatandaşlık', 'Yasama, Yürütme ve Yargı', 'multiple_choice', 2,
 'Kanunların Anayasaya uygunluğunu hangi kurum denetler?',
 '{"options":["Anayasa Mahkemesi","Danıştay","Yargıtay","Sayıştay","Seçim Kurulu"],"correctIndex":0}'::jsonb,
 'Bu denetimi Anayasa Mahkemesi yapar. Anayasaya aykırı kanun iptal edilebilir.',
 '"Danıştay" da yüksek bir mahkemedir. Ama Danıştay yönetimle ilgili davalara bakar.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-yyy-sd-010
('c277d314-22e9-553b-875e-b4c015afdfc3', 'Vatandaşlık', 'Yasama, Yürütme ve Yargı', 'multiple_choice', 2,
 'Anayasa Mahkemesi’nde toplam kaç üye görev yapar?',
 '{"options":["11","17","15","21","13"],"correctIndex":2}'::jsonb,
 'Anayasa Mahkemesi on beş üyeden oluşur. Üyelerin görev süresi on iki yıldır.',
 '"17" sayısı eski düzenlemede geçerliydi. 2017 değişikliğinden sonra üye sayısı on beştir.',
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
--   '834664a8-055b-5d63-ac3e-a239d66724c9',
--   '4d2da8ec-9623-56ab-83a9-64d07b05cfc7',
--   '978de204-5883-55d2-875a-bdac2eccf9a9',
--   '436e2f0b-4b5f-569b-afdb-3c29366a9b80',
--   '0f8d3bc0-7461-5659-87a9-826497904f29',
--   'faf2e3b5-7823-54d9-89f5-326bdf3f2280',
--   '5dc548d4-c47b-5134-be9d-f434f5b1b34b',
--   'c8c7fbbb-df13-59bb-8e58-602ac442bc25',
--   '7ecb1892-27b9-5d56-9c44-fa2abccb59c2',
--   'c277d314-22e9-553b-875e-b4c015afdfc3'
-- );
