-- =============================================================================
-- E-KPSS · Coğrafya · Türkiye'de Nüfus ve Yerleşme · sade · 10 soru
-- Kaynak: docs/soru_havuzu/ekpss/09_cografya_nufus_ve_yerlesme_sade.md (elle düzenlemeyin; derleyici üretir)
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
-- ekpss-nfy-sd-001
('5221e342-bea0-5e63-b0a3-d85e3fc5b2f6', 'Coğrafya', 'Türkiye''de Nüfus ve Yerleşme', 'multiple_choice', 1,
 'Türkiye’nin nüfusu en kalabalık ili hangisidir?',
 '{"options":["Ankara","İzmir","Bursa","Antalya","İstanbul"],"correctIndex":4}'::jsonb,
 'En kalabalık ilimiz İstanbul’dur. İş olanakları nüfusu bu şehre çeker.',
 '"Ankara" başkent olduğu için akla gelebilir. Ama nüfusu en kalabalık il İstanbul’dur.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-nfy-sd-002
('dfb3b0dd-0e9b-557f-bc01-73322b39c8b2', 'Coğrafya', 'Türkiye''de Nüfus ve Yerleşme', 'multiple_choice', 1,
 'İstanbul’dan sonra nüfusu en kalabalık ilimiz hangisidir?',
 '{"options":["İzmir","Bursa","Ankara","Adana","Konya"],"correctIndex":2}'::jsonb,
 'İkinci en kalabalık il Ankara’dır. Ankara aynı zamanda başkentimizdir.',
 '"İzmir" de çok kalabalık bir şehirdir. Ama nüfus sıralamasında Ankara’dan sonra gelir.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-nfy-sd-003
('84d158c8-0c1a-5261-b95c-a71695ef2388', 'Coğrafya', 'Türkiye''de Nüfus ve Yerleşme', 'multiple_choice', 1,
 'Türkiye’de nüfusu en kalabalık coğrafi bölge hangisidir?',
 '{"options":["Marmara","İç Anadolu","Ege","Akdeniz","Karadeniz"],"correctIndex":0}'::jsonb,
 'En kalabalık bölge Marmara’dır. Sanayi ve ticaret burada çok gelişmiştir.',
 '"İç Anadolu" geniş bir bölgedir. Ama geniş olmak en kalabalık olmak demek sayılmaz.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-nfy-sd-004
('04661a18-26c0-5929-bbeb-1b6ff59a2b20', 'Coğrafya', 'Türkiye''de Nüfus ve Yerleşme', 'multiple_choice', 2,
 'Türkiye’de nüfus bilgilerini açıklayan resmi kurum hangisidir?',
 '{"options":["Türk Dil Kurumu","Merkez Bankası","Orman Genel Müdürlüğü","Türkiye İstatistik Kurumu","Türk Hava Kurumu"],"correctIndex":3}'::jsonb,
 'Nüfus bilgilerini Türkiye İstatistik Kurumu açıklar. Kısa adı TÜİK’tir.',
 '"Türk Dil Kurumu" adı benzer görünebilir. Ama o kurum Türkçe üzerinde çalışır.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-nfy-sd-005
('cdaacfea-5312-53dd-9245-72cb0ba2dbc6', 'Coğrafya', 'Türkiye''de Nüfus ve Yerleşme', 'multiple_choice', 1,
 'İnsanların ülke içinde köyden şehre taşınmasına ne denir?',
 '{"options":["Dış göç","İç göç","Mübadele","Turizm","Seyahat"],"correctIndex":1}'::jsonb,
 'Ülke içindeki taşınmaya iç göç denir. İnsanlar çoğu zaman iş için göç eder.',
 '"Dış göç" de bir göç türüdür. Ama dış göçte kişi başka ülkeye gider.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-nfy-sd-006
('432a91b9-5323-5e22-94a0-142918cc68a4', 'Coğrafya', 'Türkiye''de Nüfus ve Yerleşme', 'multiple_choice', 1,
 'Köyden şehre göçün en yaygın nedeni hangisidir?',
 '{"options":["Temiz hava arayışı","Geniş tarla isteği","İş bulma isteği","Sessizlik arayışı","Hayvan besleme isteği"],"correctIndex":2}'::jsonb,
 'En yaygın neden iş bulma isteğidir. Şehirlerde eğitim ve sağlık olanakları da fazladır.',
 '"Geniş tarla isteği" tarımla ilgilidir. Şehre giden kişi çoğunlukla tarım dışı iş arar.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-nfy-sd-007
('d4273876-1b62-5157-b612-513176fbaa07', 'Coğrafya', 'Türkiye''de Nüfus ve Yerleşme', 'multiple_choice', 2,
 'İyi eğitim görmüş kişilerin çalışmak için başka ülkeye gitmesine ne denir?',
 '{"options":["İç göç","Mevsimlik göç","Zorunlu iskan","Beyin göçü","Mübadele"],"correctIndex":3}'::jsonb,
 'Bu duruma beyin göçü denir. Ülke yetişmiş insan gücünü kaybeder.',
 '"Mevsimlik göç" de çalışmak için yapılır. Ama mevsimlik göç kısa sürelidir.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-nfy-sd-008
('b8e4805e-81cb-5849-8335-35628135f596', 'Coğrafya', 'Türkiye''de Nüfus ve Yerleşme', 'multiple_choice', 1,
 'Halkı çoğunlukla tarım ve hayvancılıkla uğraşan küçük yerleşme hangisidir?',
 '{"options":["Büyükşehir","Köy","Liman kenti","Sanayi sitesi","Başkent"],"correctIndex":1}'::jsonb,
 'Bu küçük yerleşmeye köy denir. Köyde geçim çoğunlukla toprağa bağlıdır.',
 '"Sanayi sitesi" de küçük bir alan olabilir. Ama orada tarım değil, üretim atölyeleri bulunur.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-nfy-sd-009
('8fa5fde5-6c27-59c7-b8d8-6936dc7bd59e', 'Coğrafya', 'Türkiye''de Nüfus ve Yerleşme', 'multiple_choice', 2,
 'Cumhuriyet döneminin ilk genel nüfus sayımı hangi yılda yapıldı?',
 '{"options":["1923","1935","1950","1960","1927"],"correctIndex":4}'::jsonb,
 'İlk genel nüfus sayımı 1927 yılında yapıldı. Böylece ülkenin nüfusu öğrenildi.',
 '"1923" Cumhuriyet’in ilan edildiği yıldır. İlk sayım ise dört yıl sonra yapıldı.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-nfy-sd-010
('9aacc955-5c3a-5bfd-92e0-26e1b43e9c9b', 'Coğrafya', 'Türkiye''de Nüfus ve Yerleşme', 'multiple_choice', 1,
 'Aşağıdaki bölgelerden hangisinde nüfus yoğunluğu en azdır?',
 '{"options":["Doğu Anadolu","Marmara","Ege","Akdeniz","Güneydoğu Anadolu"],"correctIndex":0}'::jsonb,
 'Nüfus yoğunluğu en az bölge Doğu Anadolu’dur. Dağlık yapı ve soğuk iklim bunda etkilidir.',
 '"Güneydoğu Anadolu" da doğuya yakındır. Ama bu bölgenin nüfus yoğunluğu daha yüksektir.',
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
--   '5221e342-bea0-5e63-b0a3-d85e3fc5b2f6',
--   'dfb3b0dd-0e9b-557f-bc01-73322b39c8b2',
--   '84d158c8-0c1a-5261-b95c-a71695ef2388',
--   '04661a18-26c0-5929-bbeb-1b6ff59a2b20',
--   'cdaacfea-5312-53dd-9245-72cb0ba2dbc6',
--   '432a91b9-5323-5e22-94a0-142918cc68a4',
--   'd4273876-1b62-5157-b612-513176fbaa07',
--   'b8e4805e-81cb-5849-8335-35628135f596',
--   '8fa5fde5-6c27-59c7-b8d8-6936dc7bd59e',
--   '9aacc955-5c3a-5bfd-92e0-26e1b43e9c9b'
-- );
