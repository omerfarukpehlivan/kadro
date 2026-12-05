-- =============================================================================
-- E-KPSS · Güncel Bilgiler · Kültür, Sanat ve Edebiyat · sade · 10 soru
-- Kaynak: docs/soru_havuzu/ekpss/13_guncel_kultur_sanat_ve_edebiyat_sade.md (elle düzenlemeyin; derleyici üretir)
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
-- ekpss-kse-sd-001
('604a1f58-c45e-5fa9-82fc-67f5c196b54e', 'Güncel Bilgiler', 'Kültür, Sanat ve Edebiyat', 'multiple_choice', 1,
 'Nobel Edebiyat Ödülü kazanan ilk Türk yazar kimdir?',
 '{"options":["Yaşar Kemal","Aziz Nesin","Elif Şafak","Orhan Pamuk","Sabahattin Ali"],"correctIndex":3}'::jsonb,
 'Bu ödülü kazanan ilk Türk yazar Orhan Pamuk’tur. Ödülü 2006 yılında aldı.',
 '"Yaşar Kemal" dünyaca tanınan bir yazarımızdır. Ama Nobel ödülünü Orhan Pamuk kazandı.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-kse-sd-002
('8d1d03a2-8f4d-5998-b202-f730377e99b7', 'Güncel Bilgiler', 'Kültür, Sanat ve Edebiyat', 'multiple_choice', 1,
 'Çalıkuşu romanının yazarı kimdir?',
 '{"options":["Reşat Nuri Güntekin","Halide Edip Adıvar","Yakup Kadri Karaosmanoğlu","Ömer Seyfettin","Peyami Safa"],"correctIndex":0}'::jsonb,
 'Çalıkuşu romanını Reşat Nuri Güntekin yazdı. Romanın kahramanı öğretmen Feride’dir.',
 '"Halide Edip Adıvar" da ünlü romanlar yazmıştır. Ama Çalıkuşu Reşat Nuri’nin eseridir.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-kse-sd-003
('6502c678-5598-5ef8-b3b9-72fa5940b420', 'Güncel Bilgiler', 'Kültür, Sanat ve Edebiyat', 'multiple_choice', 1,
 'İnce Memed romanının yazarı kimdir?',
 '{"options":["Orhan Kemal","Kemal Tahir","Necati Cumalı","Fakir Baykurt","Yaşar Kemal"],"correctIndex":4}'::jsonb,
 'İnce Memed romanını Yaşar Kemal yazdı. Roman birçok dile çevrilmiştir.',
 '"Orhan Kemal" adı Yaşar Kemal ile karıştırılabilir. Ama İnce Memed Yaşar Kemal’in eseridir.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-kse-sd-004
('b610bdf1-0c30-5d8e-a55f-bc12d5da08e5', 'Güncel Bilgiler', 'Kültür, Sanat ve Edebiyat', 'multiple_choice', 1,
 'Safahat adlı şiir kitabının şairi kimdir?',
 '{"options":["Namık Kemal","Orhan Veli","Mehmet Akif Ersoy","Nazım Hikmet","Cahit Sıtkı Tarancı"],"correctIndex":2}'::jsonb,
 'Safahat, Mehmet Akif Ersoy’un şiir kitabıdır. Akif aynı zamanda İstiklal Marşı’nın şairidir.',
 '"Namık Kemal" de vatan şiirleriyle tanınır. Ama Safahat Mehmet Akif’in eseridir.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-kse-sd-005
('30fc9f9a-bd4b-53f7-9e65-8f2713f9eb05', 'Güncel Bilgiler', 'Kültür, Sanat ve Edebiyat', 'multiple_choice', 1,
 '"Uzun İnce Bir Yoldayım" türküsüyle tanınan halk ozanı kimdir?',
 '{"options":["Karacaoğlan","Aşık Veysel","Neşet Ertaş","Dadaloğlu","Köroğlu"],"correctIndex":1}'::jsonb,
 'Bu türkü Aşık Veysel’e aittir. Aşık Veysel Sivaslı bir halk ozanıdır.',
 '"Neşet Ertaş" da çok sevilen bir halk sanatçısıdır. Ama bu türkü Aşık Veysel’indir.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-kse-sd-006
('a6202dad-a757-5fac-827c-6d4542ce170d', 'Güncel Bilgiler', 'Kültür, Sanat ve Edebiyat', 'multiple_choice', 2,
 'Kaplumbağa Terbiyecisi adlı ünlü resmi kim yapmıştır?',
 '{"options":["Osman Hamdi Bey","İbrahim Çallı","Bedri Rahmi Eyüboğlu","Levni","Abidin Dino"],"correctIndex":0}'::jsonb,
 'Bu resmi Osman Hamdi Bey yapmıştır. Osman Hamdi Bey müzecilikte de öncüdür.',
 '"İbrahim Çallı" da ünlü bir ressamımızdır. Ama Kaplumbağa Terbiyecisi Osman Hamdi Bey’indir.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-kse-sd-007
('8cfd387f-c910-5f1e-a488-a3d2f751f575', 'Güncel Bilgiler', 'Kültür, Sanat ve Edebiyat', 'multiple_choice', 2,
 'İstiklal Marşı’nın bugün okunan bestesi kime aittir?',
 '{"options":["Mehmet Akif Ersoy","Cemal Reşit Rey","Ahmet Adnan Saygun","Dede Efendi","Osman Zeki Üngör"],"correctIndex":4}'::jsonb,
 'Bugün okunan besteyi Osman Zeki Üngör yapmıştır. Sözler ise Mehmet Akif Ersoy’undur.',
 '"Mehmet Akif Ersoy" marşın sözlerini yazmıştır. Beste ise Osman Zeki Üngör’e aittir.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-kse-sd-008
('f0dfb7ea-3a48-5b4d-b69a-a8b0e47ab0ca', 'Güncel Bilgiler', 'Kültür, Sanat ve Edebiyat', 'multiple_choice', 1,
 'Perdede deriden yapılan renkli tasvirlerle oynatılan geleneksel oyun hangisidir?',
 '{"options":["Meddah","Karagöz","Orta oyunu","Kukla","Köy seyirlik oyunu"],"correctIndex":1}'::jsonb,
 'Bu gölge oyununun adı Karagöz’dür. Karagöz ve Hacivat oyunun ana kişileridir.',
 '"Orta oyunu" da geleneksel bir oyundur. Ama orta oyununu canlı oyuncular oynar.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-kse-sd-009
('157d1ae9-1c55-5e45-a1e0-2a94b351bd06', 'Güncel Bilgiler', 'Kültür, Sanat ve Edebiyat', 'multiple_choice', 1,
 'Su üzerine serpilen boyanın kağıda alınmasıyla yapılan sanat hangisidir?',
 '{"options":["Hat","Tezhip","Minyatür","Ebru","Çini"],"correctIndex":3}'::jsonb,
 'Bu sanatın adı ebrudur. Ustalar boyayı özel bir su üzerine serper.',
 '"Tezhip" de kağıt üzerinde yapılan bir süslemedir. Ama tezhip altın ve boyayla elle işlenir.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-kse-sd-010
('25156b4d-864f-5d2a-a589-947e15712386', 'Güncel Bilgiler', 'Kültür, Sanat ve Edebiyat', 'multiple_choice', 2,
 'Kış Uykusu filmiyle Cannes’da Altın Palmiye kazanan yönetmen kimdir?',
 '{"options":["Yılmaz Güney","Zeki Demirkubuz","Nuri Bilge Ceylan","Semih Kaplanoğlu","Ferzan Özpetek"],"correctIndex":2}'::jsonb,
 'Ödülü Nuri Bilge Ceylan kazandı. Kış Uykusu 2014 yılında bu ödülü aldı.',
 '"Yılmaz Güney" de Cannes’da büyük ödül kazanmıştır. Ama Kış Uykusu Nuri Bilge Ceylan’ındır.',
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
--   '604a1f58-c45e-5fa9-82fc-67f5c196b54e',
--   '8d1d03a2-8f4d-5998-b202-f730377e99b7',
--   '6502c678-5598-5ef8-b3b9-72fa5940b420',
--   'b610bdf1-0c30-5d8e-a55f-bc12d5da08e5',
--   '30fc9f9a-bd4b-53f7-9e65-8f2713f9eb05',
--   'a6202dad-a757-5fac-827c-6d4542ce170d',
--   '8cfd387f-c910-5f1e-a488-a3d2f751f575',
--   'f0dfb7ea-3a48-5b4d-b69a-a8b0e47ab0ca',
--   '157d1ae9-1c55-5e45-a1e0-2a94b351bd06',
--   '25156b4d-864f-5d2a-a589-947e15712386'
-- );
