-- =============================================================================
-- E-KPSS · Vatandaşlık · Temel Hukuk Kavramları · sade · 10 soru
-- Kaynak: docs/soru_havuzu/ekpss/05_vatandaslik_temel_hukuk_kavramlari_sade.md (elle düzenlemeyin; derleyici üretir)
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
-- ekpss-thk-sd-001
('3c0874ee-0354-5c0d-a6ec-8a87f5a2bba7', 'Vatandaşlık', 'Temel Hukuk Kavramları', 'multiple_choice', 1,
 'Türkiye’de en üstün yazılı hukuk kuralı hangisidir?',
 '{"options":["Kanun","Anayasa","Yönetmelik","Genelge","Yönerge"],"correctIndex":1}'::jsonb,
 'En üstün yazılı hukuk kuralı Anayasa’dır. Diğer kurallar Anayasaya uygun olmalıdır.',
 '"Kanun" da çok önemli bir yazılı kuraldır. Ama kanunlar Anayasaya aykırı olamaz.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-thk-sd-002
('26cbba48-f6ed-55f4-ae56-17f1be3a1698', 'Vatandaşlık', 'Temel Hukuk Kavramları', 'multiple_choice', 1,
 'Türkiye Büyük Millet Meclisi’nin koyduğu yazılı kurala ne denir?',
 '{"options":["Genelge","Yönetmelik","Örf","Kanun","Gelenek"],"correctIndex":3}'::jsonb,
 'Meclisin koyduğu yazılı kurallara kanun denir. Kanunlar herkes için bağlayıcıdır.',
 '"Yönetmelik" de yazılı bir kuraldır. Ama yönetmeliği Meclis değil, yönetim kurumları çıkarır.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-thk-sd-003
('0330f8c5-e5d9-5d74-b15e-6f15298a6040', 'Vatandaşlık', 'Temel Hukuk Kavramları', 'multiple_choice', 1,
 'Hukuk kuralına uymayan kişiye devlet gücüyle uygulanan tepki nedir?',
 '{"options":["Yaptırım","Ehliyet","Vekalet","Gelenek","Dilekçe"],"correctIndex":0}'::jsonb,
 'Kurala uymayana uygulanan tepkiye yaptırım denir. Yaptırımı devlet gücü sağlar.',
 '"Ehliyet" de bir hukuk terimidir. Ama ehliyet, hak kullanabilme yeterliliğini anlatır.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-thk-sd-004
('03afd28c-2633-5a7b-9c24-8d1de65db97c', 'Vatandaşlık', 'Temel Hukuk Kavramları', 'multiple_choice', 1,
 'Türkiye’de bir kişi kaç yaşını doldurunca ergin sayılır?',
 '{"options":["15","16","21","25","18"],"correctIndex":4}'::jsonb,
 'Kişi on sekiz yaşını doldurunca ergin olur. Ergin kişi kendi işlemlerini yapabilir.',
 '"15" yaş bazı özel işlemlerde karşımıza çıkabilir. Ama genel erginlik yaşı on sekizdir.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-thk-sd-005
('d9c6bcb6-194c-5433-bf1b-68a334f3ee47', 'Vatandaşlık', 'Temel Hukuk Kavramları', 'multiple_choice', 2,
 'Bir insanın kişiliği genel olarak ne zaman başlar?',
 '{"options":["Okula başlayınca","On sekiz yaşında","Sağ doğduğu anda","Kimlik kartı alınca","Evlendiği zaman"],"correctIndex":2}'::jsonb,
 'Kişilik, çocuk sağ olarak doğduğu anda başlar. Her insan doğunca haklara sahip olur.',
 '"On sekiz yaşında" kişi ergin olur. Kişilik ise çok daha önce, doğumla başlar.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-thk-sd-006
('a7108acb-edda-5403-9b90-82b774962460', 'Vatandaşlık', 'Temel Hukuk Kavramları', 'multiple_choice', 1,
 'Suç işleyen kişiye mahkemenin uyguladığı yaptırım hangisidir?',
 '{"options":["Ceza","Tazminat","İptal","Ayıplama","Küsme"],"correctIndex":0}'::jsonb,
 'Suç işleyen kişiye ceza verilir. Cezaya ancak mahkeme karar verir.',
 '"Tazminat" da mahkemenin karar verdiği bir yaptırımdır. Ama tazminat bir zararı karşılamak içindir.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-thk-sd-007
('97523f8d-f49a-5bd8-a1b6-75d50285559c', 'Vatandaşlık', 'Temel Hukuk Kavramları', 'multiple_choice', 1,
 'Başkasına verilen zararı karşılamak için ödenen paraya ne denir?',
 '{"options":["Vergi","Harç","Tazminat","Maaş","Prim"],"correctIndex":2}'::jsonb,
 'Verilen zararı karşılayan ödemeye tazminat denir. Zarar gören kişi bunu isteyebilir.',
 '"Vergi" de ödenen bir paradır. Ama vergi, kamu giderleri için devlete ödenir.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-thk-sd-008
('2582836f-1477-5aa1-8328-534fa72b0b33', 'Vatandaşlık', 'Temel Hukuk Kavramları', 'multiple_choice', 1,
 'Mahkemede dava açarak hakkını arayan kişiye ne denir?',
 '{"options":["Davalı","Tanık","Hakim","Bilirkişi","Davacı"],"correctIndex":4}'::jsonb,
 'Dava açan kişiye davacı denir. Davacı mahkemeden hakkını ister.',
 '"Davalı" sözcüğü davacıya çok benzer. Ama davalı, kendisine karşı dava açılan kişidir.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-thk-sd-009
('6cf5de15-b92c-510f-ab51-1bce6576d93c', 'Vatandaşlık', 'Temel Hukuk Kavramları', 'multiple_choice', 2,
 'Aşağıdakilerden hangisi özel hukukun bir dalıdır?',
 '{"options":["Anayasa hukuku","Medeni hukuk","Ceza hukuku","İdare hukuku","Vergi hukuku"],"correctIndex":1}'::jsonb,
 'Medeni hukuk özel hukukun bir dalıdır. Aile, miras ve kişi konularını düzenler.',
 '"Ceza hukuku" kişilerin hayatıyla yakından ilgilidir. Ama ceza hukuku kamu hukukunun dalıdır.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-thk-sd-010
('22fcb4f9-8d83-53dc-b84c-b8b4b42212f4', 'Vatandaşlık', 'Temel Hukuk Kavramları', 'multiple_choice', 2,
 'Uzun süredir uygulanan ve uyulan yazısız hukuk kaynağı hangisidir?',
 '{"options":["Anayasa","Kanun","Yönetmelik","Örf ve adet","Mahkeme dilekçesi"],"correctIndex":3}'::jsonb,
 'Uzun süre uygulanan yazısız kurallar örf ve adettir. Hakim gerektiğinde bunlara başvurabilir.',
 '"Yönetmelik" de uyulması gereken bir kuraldır. Ama yönetmelik yazılı bir hukuk kaynağıdır.',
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
--   '3c0874ee-0354-5c0d-a6ec-8a87f5a2bba7',
--   '26cbba48-f6ed-55f4-ae56-17f1be3a1698',
--   '0330f8c5-e5d9-5d74-b15e-6f15298a6040',
--   '03afd28c-2633-5a7b-9c24-8d1de65db97c',
--   'd9c6bcb6-194c-5433-bf1b-68a334f3ee47',
--   'a7108acb-edda-5403-9b90-82b774962460',
--   '97523f8d-f49a-5bd8-a1b6-75d50285559c',
--   '2582836f-1477-5aa1-8328-534fa72b0b33',
--   '6cf5de15-b92c-510f-ab51-1bce6576d93c',
--   '22fcb4f9-8d83-53dc-b84c-b8b4b42212f4'
-- );
