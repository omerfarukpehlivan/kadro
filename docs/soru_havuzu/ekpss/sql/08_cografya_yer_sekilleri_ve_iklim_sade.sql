-- =============================================================================
-- E-KPSS · Coğrafya · Türkiye'nin Yer Şekilleri ve İklimi · sade · 10 soru
-- Kaynak: docs/soru_havuzu/ekpss/08_cografya_yer_sekilleri_ve_iklim_sade.md (elle düzenlemeyin; derleyici üretir)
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
-- ekpss-ysi-sd-001
('578991a1-f19d-5e60-b8e0-8f4fe44c4aa9', 'Coğrafya', 'Türkiye''nin Yer Şekilleri ve İklimi', 'multiple_choice', 1,
 'Türkiye’nin en yüksek dağı hangisidir?',
 '{"options":["Erciyes Dağı","Uludağ","Süphan Dağı","Ağrı Dağı","Kaçkar Dağı"],"correctIndex":3}'::jsonb,
 'Türkiye’nin en yüksek dağı Ağrı Dağı’dır. Dağ Doğu Anadolu Bölgesi’ndedir.',
 '"Erciyes Dağı" İç Anadolu’nun en yüksek dağıdır. Ülkenin en yüksek dağı ise Ağrı’dır.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-ysi-sd-002
('8f66786e-0780-5b33-a4cc-71c0cae76305', 'Coğrafya', 'Türkiye''nin Yer Şekilleri ve İklimi', 'multiple_choice', 2,
 'Kaynağı ve ağzı Türkiye’de olan en uzun akarsu hangisidir?',
 '{"options":["Fırat","Kızılırmak","Sakarya","Dicle","Yeşilırmak"],"correctIndex":1}'::jsonb,
 'Kızılırmak ülke içinde doğup denize dökülen en uzun akarsudur. Sularını Karadeniz’e boşaltır.',
 '"Fırat" çok uzun bir akarsudur. Ama Fırat Türkiye sınırları dışında denize ulaşır.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-ysi-sd-003
('221059a6-fe40-50ba-88ca-65339e016b12', 'Coğrafya', 'Türkiye''nin Yer Şekilleri ve İklimi', 'multiple_choice', 1,
 'Ülkemizde kapladığı alan bakımından ilk sırada gelen göl hangisidir?',
 '{"options":["Tuz Gölü","Beyşehir Gölü","Eğirdir Gölü","İznik Gölü","Van Gölü"],"correctIndex":4}'::jsonb,
 'Türkiye’nin en büyük gölü Van Gölü’dür. Gölün suyu sodalıdır.',
 '"Tuz Gölü" büyüklükte ikinci sıradadır. En büyük göl ise Van Gölü’dür.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-ysi-sd-004
('1014d258-47ac-5d6b-adb0-a0a9300cdbc0', 'Coğrafya', 'Türkiye''nin Yer Şekilleri ve İklimi', 'multiple_choice', 1,
 'Akdeniz ikliminde yaz ve kış genellikle nasıl geçer?',
 '{"options":["Yaz kurak, kış yağışlı","Her mevsim karlı","Yaz yağışlı, kış kurak","Her mevsim kurak","Yaz serin, kış dondurucu"],"correctIndex":0}'::jsonb,
 'Akdeniz ikliminde yazlar sıcak ve kurak geçer. Kışlar ise ılık ve yağışlıdır.',
 '"Yaz yağışlı, kış kurak" ifadesi tam tersini anlatır. Akdeniz ikliminde yağış daha çok kışın düşer.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-ysi-sd-005
('f9e964e1-adb8-5f7f-b643-6074d1cac72e', 'Coğrafya', 'Türkiye''nin Yer Şekilleri ve İklimi', 'multiple_choice', 1,
 'Türkiye’de yıllık yağışı en fazla olan il hangisidir?',
 '{"options":["Konya","Antalya","Rize","Van","Edirne"],"correctIndex":2}'::jsonb,
 'En çok yağış alan il Rize’dir. Rize’de her mevsim yağış görülür.',
 '"Antalya" kış aylarında bol yağış alır. Ama yıllık toplamda Rize daha öndedir.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-ysi-sd-006
('065530bc-490f-5062-8984-51788bc6ad30', 'Coğrafya', 'Türkiye''nin Yer Şekilleri ve İklimi', 'multiple_choice', 1,
 'İç Anadolu’da ilkbaharda yeşerip yazın kuruyan bitki örtüsü hangisidir?',
 '{"options":["Maki","Orman","Çayır","Tundra","Bozkır"],"correctIndex":4}'::jsonb,
 'İç Anadolu’nun yaygın bitki örtüsü bozkırdır. Otlar yaz kuraklığında sararır.',
 '"Maki" de Türkiye’de yaygın bir bitki örtüsüdür. Ama maki Akdeniz ikliminde görülür.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-ysi-sd-007
('d64bdcfc-ac07-5dda-8bc7-f57664a1e1c5', 'Coğrafya', 'Türkiye''nin Yer Şekilleri ve İklimi', 'multiple_choice', 1,
 'Akdeniz kıyılarında yaygın olan kısa boylu, yeşil çalı topluluğu hangisidir?',
 '{"options":["Maki","Bozkır","Tayga","Savan","Tundra"],"correctIndex":0}'::jsonb,
 'Bu çalı topluluğuna maki denir. Maki yaz kuraklığına dayanıklıdır.',
 '"Bozkır" kuraklığa uyumlu bir bitki örtüsüdür. Ama bozkır çalılardan değil, otlardan oluşur.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-ysi-sd-008
('0ad6c222-92b8-5f17-83bb-774c2a17ea22', 'Coğrafya', 'Türkiye''nin Yer Şekilleri ve İklimi', 'multiple_choice', 2,
 'Türkiye’nin kuzeyinde doğu batı yönünde uzanan büyük deprem hattı hangisidir?',
 '{"options":["Doğu Anadolu Fayı","Ege graben sistemi","Kuzey Anadolu Fayı","Ölü Deniz Fayı","Toros kıvrımları"],"correctIndex":2}'::jsonb,
 'Bu hat Kuzey Anadolu Fayı’dır. Bu fay üzerinde büyük depremler yaşanmıştır.',
 '"Doğu Anadolu Fayı" da çok önemli bir hattır. Ama o güneybatıdan kuzeydoğuya doğru uzanır.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-ysi-sd-009
('90dd3f33-8d44-551c-8385-753b2653788c', 'Coğrafya', 'Türkiye''nin Yer Şekilleri ve İklimi', 'multiple_choice', 1,
 'Karadeniz kıyısı boyunca uzanan dağ sırasının adı nedir?',
 '{"options":["Toros Dağları","Kuzey Anadolu Dağları","Amanos Dağları","Aydın Dağları","Bozdağlar"],"correctIndex":1}'::jsonb,
 'Karadeniz kıyısındaki sıraya Kuzey Anadolu Dağları denir. Dağlar kıyıya paralel uzanır.',
 '"Toros Dağları" da kıyıya paralel uzanır. Ama Toroslar Akdeniz tarafındadır.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-ysi-sd-010
('3f332dfc-0039-5b0f-96d6-7f36eb34f441', 'Coğrafya', 'Türkiye''nin Yer Şekilleri ve İklimi', 'multiple_choice', 1,
 'Tuz Gölü hangi bölgede yer alır?',
 '{"options":["Ege","Karadeniz","Marmara","İç Anadolu","Güneydoğu Anadolu"],"correctIndex":3}'::jsonb,
 'Tuz Gölü İç Anadolu Bölgesi’ndedir. Gölden bol miktarda tuz elde edilir.',
 '"Ege" bölgesinde de tuz üretimi yapılır. Ama Tuz Gölü İç Anadolu’dadır.',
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
--   '578991a1-f19d-5e60-b8e0-8f4fe44c4aa9',
--   '8f66786e-0780-5b33-a4cc-71c0cae76305',
--   '221059a6-fe40-50ba-88ca-65339e016b12',
--   '1014d258-47ac-5d6b-adb0-a0a9300cdbc0',
--   'f9e964e1-adb8-5f7f-b643-6074d1cac72e',
--   '065530bc-490f-5062-8984-51788bc6ad30',
--   'd64bdcfc-ac07-5dda-8bc7-f57664a1e1c5',
--   '0ad6c222-92b8-5f17-83bb-774c2a17ea22',
--   '90dd3f33-8d44-551c-8385-753b2653788c',
--   '3f332dfc-0039-5b0f-96d6-7f36eb34f441'
-- );
