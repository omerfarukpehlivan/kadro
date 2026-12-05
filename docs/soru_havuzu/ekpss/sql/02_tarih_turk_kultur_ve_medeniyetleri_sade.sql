-- =============================================================================
-- E-KPSS · Tarih · Türk Kültür ve Medeniyetleri · sade · 20 soru
-- Kaynak: docs/soru_havuzu/ekpss/02_tarih_turk_kultur_ve_medeniyetleri_sade.md (elle düzenlemeyin; derleyici üretir)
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
-- ekpss-tkm-sd-001
('23e1867e-785b-5ea8-ab13-464e8446ffa4', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 'Eski Türklerde mezara ne ad verilirdi?',
 '{"options":["Balbal","Kurgan","Otağ","Kurultay","Tuğ"],"correctIndex":1}'::jsonb,
 'Eski Türkler mezara kurgan derdi. Ölen kişi eşyalarıyla birlikte kurgana gömülürdü.',
 '"Balbal" sözcüğü de mezarla ilgilidir. Ama balbal, mezarın yanına dikilen taştır.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-tkm-sd-002
('7a56050e-c7b8-5df5-84f0-0df0e7f777bb', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 'Eski Türklerde devlet işleri bir mecliste konuşulurdu. Bu meclisin adı nedir?',
 '{"options":["Töre","Lonca","Vakıf","Kurultay","Otağ"],"correctIndex":3}'::jsonb,
 'Eski Türk devletlerinde meclise kurultay denirdi. Önemli devlet işleri burada konuşulurdu.',
 '"Töre" de devlet düzeniyle ilgili bir sözcüktür. Ama töre meclis değildir, uyulan kurallardır.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-tkm-sd-003
('2411f446-5437-592e-8244-5af7598d273d', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 'Eski Türklerde yazılı olmayan hukuk kurallarına ne denirdi?',
 '{"options":["Töre","Kurultay","Kut","Yuğ","Balbal"],"correctIndex":0}'::jsonb,
 'Eski Türklerin yazılı olmayan hukuk kurallarına töre denirdi. Herkes töreye uymak zorundaydı.',
 '"Kurultay" kuralların da konuşulduğu yerdir. Ama kurultay meclistir, kuralın adı töredir.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-tkm-sd-004
('77500dac-edad-56a3-978e-388ebf17f592', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 2,
 'Göçebe Türklerin içinde yaşadığı keçeden çadıra ne ad verilirdi?',
 '{"options":["Kümbet","Saray","Yurt","Medrese","Kervansaray"],"correctIndex":2}'::jsonb,
 'Göçebe Türkler keçe çadırlarda yaşardı. Bu çadıra yurt denirdi ve kolayca taşınırdı.',
 '"Kümbet" biçim olarak çadıra benzetilebilir. Ama kümbet taştan yapılan bir anıt mezardır.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-tkm-sd-005
('2ad8aa25-48e2-5a71-a849-889cb974a386', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 'Bilge Kağan döneminden kalan ünlü taş yazıtların adı nedir?',
 '{"options":["Kutadgu Bilig","Seyahatname","Mesnevi","Siyasetname","Orhun Yazıtları"],"correctIndex":4}'::jsonb,
 'Bilge Kağan döneminden kalan taşlara Orhun Yazıtları denir. Bu yazıtlar Türkçenin çok önemli kaynaklarıdır.',
 '"Kutadgu Bilig" de eski ve ünlü bir Türkçe eserdir. Ama o taş yazıt değil, bir kitaptır.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-tkm-sd-006
('84a9db16-5b09-55e7-8100-0f16a0c4de51', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 2,
 'Eski Türklerin çaldığı telli çalgı hangisidir?',
 '{"options":["Tuğ","Balbal","Kopuz","Töre","Otağ"],"correctIndex":2}'::jsonb,
 'Kopuz, eski Türklerin kullandığı telli bir çalgıdır. Destanlar çoğu zaman kopuz eşliğinde söylenirdi.',
 '"Tuğ" törenlerde görülen bir eşyadır. Ama tuğ çalgı değil, egemenlik işaretidir.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-tkm-sd-007
('a723c25c-6b27-5089-9ff2-0e7c49b1cb3c', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 'Yerleşik hayata geçip evler ve tapınaklar yapmasıyla bilinen Türk devleti hangisidir?',
 '{"options":["Uygurlar","Asya Hunları","Avarlar","Peçenekler","Kırgızlar"],"correctIndex":0}'::jsonb,
 'Uygurlar yerleşik hayata geçmeleriyle bilinir. Kalıcı evler ve tapınaklar yapmışlardır.',
 '"Asya Hunları" çok bilinen bir Türk devletidir. Ama Hunlar daha çok göçebe yaşamıştır.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-tkm-sd-008
('64054878-9aba-5ec7-ac02-31490217575a', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 'Yusuf Has Hacib''in yazdığı ünlü eser hangisidir?',
 '{"options":["Mesnevi","Seyahatname","Siyasetname","Orhun Yazıtları","Kutadgu Bilig"],"correctIndex":4}'::jsonb,
 'Yusuf Has Hacib, Kutadgu Bilig adlı eseri yazmıştır. Bu eser iyi yönetim hakkında öğütler verir.',
 '"Siyasetname" de devlet yönetimini anlatır. Ama onu Selçuklu veziri Nizamülmülk yazmıştır.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-tkm-sd-009
('a0ba73ec-1166-531c-95a7-512c2555e900', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 2,
 'Kaşgarlı Mahmud''un yazdığı Türkçe sözlüğün adı nedir?',
 '{"options":["Kutadgu Bilig","Atabetü''l-Hakayık","Divan-ı Hikmet","Divanü Lügati''t-Türk","Siyasetname"],"correctIndex":3}'::jsonb,
 'Kaşgarlı Mahmud, Divanü Lügati''t-Türk adlı sözlüğü yazmıştır. Eser Araplara Türkçe öğretmek için hazırlanmıştır.',
 '"Divan-ı Hikmet" adı da Divan sözcüğüyle başlar. Ama o, Ahmet Yesevi''nin şiirlerini içerir.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-tkm-sd-010
('c607f627-8b4e-5e3f-aa0e-bfe56fa10b36', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 'Türk-İslam devletlerinde ders verilen okullara ne ad verilirdi?',
 '{"options":["Kervansaray","Medrese","Kümbet","Bedesten","Darüşşifa"],"correctIndex":1}'::jsonb,
 'Türk-İslam devletlerinde okullara medrese denirdi. Öğrenciler burada din ve bilim dersleri görürdü.',
 '"Darüşşifa" içinde de bazen tıp öğretilirdi. Ama darüşşifa asıl olarak bir hastanedir.',
 array['ekpss_common']::text[], 'simplified', 10, false),
-- ekpss-tkm-sd-011
('6997d42c-0c1a-56df-9b85-b2cb80dc5a9f', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 'Tüccarlar uzun yolculukta bir yapıda dinlenirdi. Yol üstündeki bu yapının adı nedir?',
 '{"options":["Medrese","Kümbet","İmaret","Darüşşifa","Kervansaray"],"correctIndex":4}'::jsonb,
 'Yol üstündeki konaklama yapılarına kervansaray denirdi. Tüccarlar ve hayvanları burada güvenle dinlenirdi.',
 '"İmaret" de insanlara hizmet veren bir yapıdır. Ama imaret daha çok yemek dağıtılan yerdir.',
 array['ekpss_common']::text[], 'simplified', 11, false),
-- ekpss-tkm-sd-012
('8d660467-70d8-5571-a5c9-f5f08fef4dbc', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 2,
 'Selçuklu ve Osmanlı döneminde hastaların tedavi edildiği yapıya ne denirdi?',
 '{"options":["Bedesten","Darüşşifa","Kervansaray","Kümbet","Arasta"],"correctIndex":1}'::jsonb,
 'Hastaların tedavi edildiği yapıya darüşşifa denirdi. Darüşşifa bugünkü hastaneye benzer.',
 '"Kervansaray" içinde hasta yolculara da bakılabilirdi. Ama kervansarayın asıl işi konaklamadır.',
 array['ekpss_common']::text[], 'simplified', 12, false),
-- ekpss-tkm-sd-013
('3a2a5cec-fe3f-5069-9545-a15410ed4e4e', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 'Mesnevi adlı ünlü eseri kim yazmıştır?',
 '{"options":["Yunus Emre","Hacı Bektaş Veli","Mevlana","Ahi Evran","Nasreddin Hoca"],"correctIndex":2}'::jsonb,
 'Mesnevi, Mevlana Celaleddin Rumi''nin ünlü eseridir. Mevlana Konya''da yaşamıştır.',
 '"Yunus Emre" de aynı yüzyılın ünlü bir şairidir. Ama Mesnevi adlı eser Mevlana''nındır.',
 array['ekpss_common']::text[], 'simplified', 13, false),
-- ekpss-tkm-sd-014
('36071fe6-d6e2-5541-a131-80a1fe04a4af', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 'Anadolu''da esnafın kurduğu dayanışma teşkilatı hangisidir?',
 '{"options":["Ahilik","Enderun","Divan","Tımar","Kurultay"],"correctIndex":0}'::jsonb,
 'Ahilik, Anadolu''daki esnaf teşkilatıdır. Ahiler dürüst çalışmaya ve meslek eğitimine önem verirdi.',
 '"Enderun" da insan yetiştiren bir kurumdur. Ama Enderun, Osmanlı sarayındaki okuldur.',
 array['ekpss_common']::text[], 'simplified', 14, false),
-- ekpss-tkm-sd-015
('1734a461-c19a-5977-a553-221152b1fefc', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 'Osmanlı Devleti''nde önemli devlet işleri hangi kurulda görüşülürdü?',
 '{"options":["Lonca","Medrese","Ahilik","Divan-ı Hümayun","Enderun"],"correctIndex":3}'::jsonb,
 'Osmanlı Devleti''nde önemli işler Divan-ı Hümayun''da görüşülürdü. Divan bir yönetim kuruludur.',
 '"Enderun" da sarayın içinde yer alır. Ama Enderun kurul değil, saray okuludur.',
 array['ekpss_common']::text[], 'simplified', 15, false),
-- ekpss-tkm-sd-016
('74867bf8-6141-5979-9314-69a7769e6f9f', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 2,
 'Osmanlı Devleti''nde padişahtan sonra en yetkili görevli kimdi?',
 '{"options":["Kadı","Defterdar","Sadrazam","Nişancı","Subaşı"],"correctIndex":2}'::jsonb,
 'Padişahtan sonra en yetkili kişi sadrazamdı. Sadrazam, padişahın mührünü taşırdı.',
 '"Defterdar" da divanda bulunan önemli bir görevlidir. Ama defterdar yalnız para işlerine bakardı.',
 array['ekpss_common']::text[], 'simplified', 16, false),
-- ekpss-tkm-sd-017
('a2633d2d-4fd9-5694-8a16-9da2776b6c38', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 'Süleymaniye ve Selimiye camilerini yapan ünlü mimar kimdir?',
 '{"options":["Ali Kuşçu","Evliya Çelebi","Piri Reis","Katip Çelebi","Mimar Sinan"],"correctIndex":4}'::jsonb,
 'Süleymaniye ve Selimiye camilerini Mimar Sinan yapmıştır. Selimiye Camii Edirne''dedir.',
 '"Ali Kuşçu" da Osmanlı döneminin ünlü bir ismidir. Ama Ali Kuşçu mimar değil, gök bilimcidir.',
 array['ekpss_common']::text[], 'simplified', 17, false),
-- ekpss-tkm-sd-018
('33756fe6-be27-50e7-8d2c-6902e2557a0f', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 'Bir kişi malını halkın yararı için sürekli bağışlıyor. Bu hayır kurumunun adı nedir?',
 '{"options":["Tımar","Vakıf","Lonca","Divan","İltizam"],"correctIndex":1}'::jsonb,
 'Halkın yararına mal bağışlanan kuruma vakıf denir. Çeşme, köprü ve aşevi vakıfla yaşatılırdı.',
 '"Lonca" da yardımlaşma yapan bir kuruluştur. Ama lonca, aynı işi yapan esnafın örgütüdür.',
 array['ekpss_common']::text[], 'simplified', 18, false),
-- ekpss-tkm-sd-019
('d9f8849f-72b1-50fc-8e5e-333b4f28db55', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 2,
 'Çizdiği dünya haritasıyla tanınan Osmanlı denizcisi kimdir?',
 '{"options":["Evliya Çelebi","Mimar Sinan","Barbaros Hayreddin Paşa","Piri Reis","Ali Kuşçu"],"correctIndex":3}'::jsonb,
 'Piri Reis, çizdiği dünya haritasıyla tanınan bir denizcidir. Kitab-ı Bahriye adlı eseri de vardır.',
 '"Barbaros Hayreddin Paşa" da çok ünlü bir denizcidir. Ama o daha çok deniz zaferleriyle tanınır.',
 array['ekpss_common']::text[], 'simplified', 19, false),
-- ekpss-tkm-sd-020
('ff5e5bd8-ef83-5de4-9273-e588c4793ff6', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 2,
 'Gezdiği yerleri Seyahatname adlı kitapta anlatan gezgin kimdir?',
 '{"options":["Evliya Çelebi","Katip Çelebi","Piri Reis","Ali Kuşçu","Naima"],"correctIndex":0}'::jsonb,
 'Seyahatname''yi Evliya Çelebi yazmıştır. Kitapta gezdiği şehirleri ve insanları anlatır.',
 '"Katip Çelebi" adı Evliya Çelebi ile karıştırılabilir. Ama Katip Çelebi daha çok bilim kitapları yazmıştır.',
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
--   '23e1867e-785b-5ea8-ab13-464e8446ffa4',
--   '7a56050e-c7b8-5df5-84f0-0df0e7f777bb',
--   '2411f446-5437-592e-8244-5af7598d273d',
--   '77500dac-edad-56a3-978e-388ebf17f592',
--   '2ad8aa25-48e2-5a71-a849-889cb974a386',
--   '84a9db16-5b09-55e7-8100-0f16a0c4de51',
--   'a723c25c-6b27-5089-9ff2-0e7c49b1cb3c',
--   '64054878-9aba-5ec7-ac02-31490217575a',
--   'a0ba73ec-1166-531c-95a7-512c2555e900',
--   'c607f627-8b4e-5e3f-aa0e-bfe56fa10b36',
--   '6997d42c-0c1a-56df-9b85-b2cb80dc5a9f',
--   '8d660467-70d8-5571-a5c9-f5f08fef4dbc',
--   '3a2a5cec-fe3f-5069-9545-a15410ed4e4e',
--   '36071fe6-d6e2-5541-a131-80a1fe04a4af',
--   '1734a461-c19a-5977-a553-221152b1fefc',
--   '74867bf8-6141-5979-9314-69a7769e6f9f',
--   'a2633d2d-4fd9-5694-8a16-9da2776b6c38',
--   '33756fe6-be27-50e7-8d2c-6902e2557a0f',
--   'd9f8849f-72b1-50fc-8e5e-333b4f28db55',
--   'ff5e5bd8-ef83-5de4-9273-e588c4793ff6'
-- );
