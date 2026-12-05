-- =============================================================================
-- E-KPSS · Matematik & Geometri · Denklem Çözme ve Sayı-Kesir Problemleri · sade · 20 soru
-- Kaynak: docs/soru_havuzu/ekpss/23_matematik_denklem_ve_sayi_problemleri_sade.md (elle düzenlemeyin; derleyici üretir)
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
-- ekpss-dsk-sd-001
('d1e6776d-07f6-5c91-8242-e1e2482d955e', 'Matematik & Geometri', 'Denklem Çözme ve Sayı-Kesir Problemleri', 'multiple_choice', 1,
 'Bir sayının 5 fazlası 12’dir. Bu sayı kaçtır?',
 '{"options":["17","7","6","8","60"],"correctIndex":1}'::jsonb,
 'Fazlalığı geri almak için çıkarma yapılır. 12 eksi 5 ile 7 bulunur.',
 '"17" sonucu 5 eklenince çıkar. Sayıyı bulmak için 5 çıkarılmalıdır.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-dsk-sd-002
('83638eed-827d-5887-9383-08081025aa47', 'Matematik & Geometri', 'Denklem Çözme ve Sayı-Kesir Problemleri', 'multiple_choice', 1,
 'Bir sayının 3 eksiği 10’dur. Bu sayı kaçtır?',
 '{"options":["7","30","12","13","14"],"correctIndex":3}'::jsonb,
 'Sayıyı bulmak için eksilen 3 geri eklenir. 10 artı 3 ile 13 bulunur.',
 '"7" sonucu 3 bir daha çıkarılınca bulunur. Sayı 10’dan büyük olmalıdır.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-dsk-sd-003
('62246ec9-fb0a-5963-9d67-5bbfa8e934e1', 'Matematik & Geometri', 'Denklem Çözme ve Sayı-Kesir Problemleri', 'multiple_choice', 1,
 'Bir sayının 4 katı 28’dir. Bu sayı kaçtır?',
 '{"options":["7","24","32","112","8"],"correctIndex":0}'::jsonb,
 'Çarpma işleminin tersi bölmedir. 28 sayısı 4’e bölününce sonuç 7 çıkar.',
 '"112" sonucu 28 ile 4 çarpılınca bulunur. Sayıyı bulmak için bölmek gerekir.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-dsk-sd-004
('ce649ea5-276e-5ded-8753-3450c6750ad2', 'Matematik & Geometri', 'Denklem Çözme ve Sayı-Kesir Problemleri', 'multiple_choice', 1,
 'Bir sayının yarısı 15’tir. Bu sayı kaçtır?',
 '{"options":["7,5","17","13","45","30"],"correctIndex":4}'::jsonb,
 'Yarısı 15 olan sayının tamamı iki tane 15 eder. Aranan sayı 30 olur.',
 '"7,5" sonucu 15 ikiye bölününce çıkar. Burada sayının tamamı isteniyor.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-dsk-sd-005
('74cefcd6-69ac-560f-a67b-df1d487cb514', 'Matematik & Geometri', 'Denklem Çözme ve Sayı-Kesir Problemleri', 'multiple_choice', 1,
 'x + 9 = 20 ise x kaçtır?',
 '{"options":["29","9","11","10","12"],"correctIndex":2}'::jsonb,
 'Eşitliğin iki yanından 9 çıkarılır. Geriye x eşittir 11 kalır.',
 '"29" sonucu 20 ile 9 toplanınca bulunur. x için 9 çıkarılmalıdır.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-dsk-sd-006
('4ce6d059-fa28-5fa1-894a-7e316156279b', 'Matematik & Geometri', 'Denklem Çözme ve Sayı-Kesir Problemleri', 'multiple_choice', 1,
 '3x = 21 ise x kaçtır?',
 '{"options":["18","24","7","63","6"],"correctIndex":2}'::jsonb,
 'x sayısının 3 katı 21 verilmiş. 21 sayısı 3’e bölününce 7 bulunur.',
 '"18" sonucu 21’den 3 çıkarılınca bulunur. 3x ifadesi çarpma anlamı taşır.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-dsk-sd-007
('7f0aa4d7-9e64-54cb-a652-a5965cf26c1c', 'Matematik & Geometri', 'Denklem Çözme ve Sayı-Kesir Problemleri', 'multiple_choice', 2,
 '2x + 4 = 14 ise x kaçtır?',
 '{"options":["5","9","7","10","18"],"correctIndex":0}'::jsonb,
 'Önce 14’ten 4 çıkarılır ve 10 bulunur. 10 ikiye bölününce x 5 olur.',
 '"9" sonucu 4 çıkarmak yerine eklenince bulunur. Önce 4 çıkarılmalıdır.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-dsk-sd-008
('b84aacc3-5b91-58c0-97f8-4ef7ef643ada', 'Matematik & Geometri', 'Denklem Çözme ve Sayı-Kesir Problemleri', 'multiple_choice', 2,
 'Bir sayının 2 katının 1 fazlası 17’dir. Bu sayı kaçtır?',
 '{"options":["9","16","7","35","8"],"correctIndex":4}'::jsonb,
 'Önce 1 çıkarılır ve 16 bulunur. 16 ikiye bölününce sayı 8 olur.',
 '"9" sonucu 1 çıkarmak yerine eklenince bulunur. Fazlalık geri alınmalıdır.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-dsk-sd-009
('57d84a38-d56e-5ad7-a332-3f4e7ec6502b', 'Matematik & Geometri', 'Denklem Çözme ve Sayı-Kesir Problemleri', 'multiple_choice', 1,
 'Toplamları 30 olan iki sayıdan biri 18’dir. Diğeri kaçtır?',
 '{"options":["48","12","14","22","10"],"correctIndex":1}'::jsonb,
 'Toplamdan bilinen sayı çıkarılır. 30 eksi 18 ile 12 bulunur.',
 '"48" sonucu iki sayı toplanınca çıkar. 30 zaten iki sayının toplamıdır.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-dsk-sd-010
('7aa70105-a98d-5770-bdda-737e102239bb', 'Matematik & Geometri', 'Denklem Çözme ve Sayı-Kesir Problemleri', 'multiple_choice', 1,
 'İki kardeş 50 lirayı eşit paylaşıyor. Her biri kaç lira alır?',
 '{"options":["20","30","100","25","48"],"correctIndex":3}'::jsonb,
 'Elli liralık para iki eşit parçaya ayrılır. Her bir kardeşe 25 lira düşer.',
 '"100" sonucu 50 ikiyle çarpılınca bulunur. Paylaşmada bölme yapılır.',
 array['ekpss_common']::text[], 'simplified', 10, false),
-- ekpss-dsk-sd-011
('f64a53cd-150b-5f12-8ecf-6ecbddfa079f', 'Matematik & Geometri', 'Denklem Çözme ve Sayı-Kesir Problemleri', 'multiple_choice', 2,
 'Ali’nin parası Ece’ninkinin 2 katıdır. Toplam 60 lira ise Ece’nin kaç lirası vardır?',
 '{"options":["40","30","15","20","58"],"correctIndex":3}'::jsonb,
 'Ece bir pay, Ali iki pay alır. Üç pay 60 ise bir pay 20 olur.',
 '"40" Ali’nin parasıdır. Soruda Ece’nin parası isteniyor.',
 array['ekpss_common']::text[], 'simplified', 11, false),
-- ekpss-dsk-sd-012
('1929738e-bf1e-5057-8310-83dde4f60c82', 'Matematik & Geometri', 'Denklem Çözme ve Sayı-Kesir Problemleri', 'multiple_choice', 1,
 'Bir kitabın 1/4’ü 30 sayfadır. Kitap kaç sayfadır?',
 '{"options":["34","120","90","60","150"],"correctIndex":1}'::jsonb,
 'Dört eşit bölümün her biri 30 sayfadır. Kitabın tamamı 120 sayfa eder.',
 '"90" sayfa kitabın kalan üç bölümüdür. Soruda tüm kitap soruluyor.',
 array['ekpss_common']::text[], 'simplified', 12, false),
-- ekpss-dsk-sd-013
('37c55b6a-71ba-5a6b-8cd4-bf79fb063b17', 'Matematik & Geometri', 'Denklem Çözme ve Sayı-Kesir Problemleri', 'multiple_choice', 1,
 '3 defter 45 lira ise 1 defter kaç liradır?',
 '{"options":["42","48","135","12","15"],"correctIndex":4}'::jsonb,
 'Toplam para defter sayısına bölünür. 45 bölü 3 ile 15 bulunur.',
 '"135" sonucu 45 ile 3 çarpılınca çıkar. Bir defter daha ucuz olmalıdır.',
 array['ekpss_common']::text[], 'simplified', 13, false),
-- ekpss-dsk-sd-014
('2802c1d2-385f-530e-b564-30bcf8f2251e', 'Matematik & Geometri', 'Denklem Çözme ve Sayı-Kesir Problemleri', 'multiple_choice', 1,
 'Manav 80 kilo elmanın 50 kilosunu sattı. Geriye kaç kilo elma kaldı?',
 '{"options":["30","130","40","20","35"],"correctIndex":0}'::jsonb,
 'Satılan elma toplamdan çıkarılır. 80 eksi 50 ile 30 kilo kalır.',
 '"130" sonucu toplama yapınca bulunur. Satış olunca elma azalır.',
 array['ekpss_common']::text[], 'simplified', 14, false),
-- ekpss-dsk-sd-015
('2d10a347-4d29-503d-ab49-546b2b28df76', 'Matematik & Geometri', 'Denklem Çözme ve Sayı-Kesir Problemleri', 'multiple_choice', 2,
 'Ardışık iki doğal sayının toplamı 25’tir. Küçük sayı kaçtır?',
 '{"options":["13","11","12","24","15"],"correctIndex":2}'::jsonb,
 '25’ten 1 çıkarılır ve 24 bulunur. Yarısı olan 12 küçük sayıdır.',
 '"13" büyük olan sayıdır. Soruda küçük sayı isteniyor.',
 array['ekpss_common']::text[], 'simplified', 15, false),
-- ekpss-dsk-sd-016
('93d3ae78-d295-51a8-bb87-ce0b875f3c47', 'Matematik & Geometri', 'Denklem Çözme ve Sayı-Kesir Problemleri', 'multiple_choice', 2,
 'Bir sayının 6 katından 6 çıkarılınca 30 kalıyor. Bu sayı kaçtır?',
 '{"options":["4","5","36","24","6"],"correctIndex":4}'::jsonb,
 'Önce 30’a 6 eklenir ve 36 bulunur. 36 altıya bölününce 6 çıkar.',
 '"4" sonucu 30’dan 6 çıkarılıp bölününce bulunur. Çıkarılan sayı geri eklenmelidir.',
 array['ekpss_common']::text[], 'simplified', 16, false),
-- ekpss-dsk-sd-017
('24c27bd0-1434-5a36-964c-29e675b7b91b', 'Matematik & Geometri', 'Denklem Çözme ve Sayı-Kesir Problemleri', 'multiple_choice', 2,
 '100 lirayla tanesi 20 lira olan 3 kalem alınıyor. Geriye kaç lira kalır?',
 '{"options":["60","80","40","77","20"],"correctIndex":2}'::jsonb,
 'Üç kalem toplam 60 lira tutar. 100 liradan 60 çıkınca 40 kalır.',
 '"60" lira kalemlere ödenen paradır. Soruda geriye kalan para soruluyor.',
 array['ekpss_common']::text[], 'simplified', 17, false),
-- ekpss-dsk-sd-018
('27658785-762e-5f95-bca8-d02b0d7fde53', 'Matematik & Geometri', 'Denklem Çözme ve Sayı-Kesir Problemleri', 'multiple_choice', 1,
 'Sınıftaki 24 öğrencinin yarısı kızdır. Sınıfta kaç kız öğrenci vardır?',
 '{"options":["24","12","6","14","48"],"correctIndex":1}'::jsonb,
 'Yarısını bulmak için ikiye bölünür. 24 bölü 2 ile 12 bulunur.',
 '"48" sonucu 24 ikiyle çarpılınca çıkar. Yarım için bölme yapılır.',
 array['ekpss_common']::text[], 'simplified', 18, false),
-- ekpss-dsk-sd-019
('78eff504-4ce1-58ff-a26c-37e64816dea4', 'Matematik & Geometri', 'Denklem Çözme ve Sayı-Kesir Problemleri', 'multiple_choice', 1,
 'x/3 = 5 ise x kaçtır?',
 '{"options":["8","2","53","15","45"],"correctIndex":3}'::jsonb,
 'x sayısı 3’e bölününce 5 çıkıyor. Bu yüzden x, 5 ile 3’ün çarpımı olan 15’tir.',
 '"8" sonucu 5 ile 3 toplanınca bulunur. Bölmenin tersi çarpmadır.',
 array['ekpss_common']::text[], 'simplified', 19, false),
-- ekpss-dsk-sd-020
('9fc762c7-0956-5b0d-b43d-563d1bcc7db7', 'Matematik & Geometri', 'Denklem Çözme ve Sayı-Kesir Problemleri', 'multiple_choice', 1,
 'Bir sayıya kendisi eklenince 18 oluyor. Bu sayı kaçtır?',
 '{"options":["9","18","36","8","16"],"correctIndex":0}'::jsonb,
 'Aynı sayı iki kez toplanmış olur. 18 ikiye bölününce aranan sayı 9 bulunur.',
 '"36" sonucu 18 ikiyle çarpılınca çıkar. Sayı 18’den küçük olmalıdır.',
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
--   'd1e6776d-07f6-5c91-8242-e1e2482d955e',
--   '83638eed-827d-5887-9383-08081025aa47',
--   '62246ec9-fb0a-5963-9d67-5bbfa8e934e1',
--   'ce649ea5-276e-5ded-8753-3450c6750ad2',
--   '74cefcd6-69ac-560f-a67b-df1d487cb514',
--   '4ce6d059-fa28-5fa1-894a-7e316156279b',
--   '7f0aa4d7-9e64-54cb-a652-a5965cf26c1c',
--   'b84aacc3-5b91-58c0-97f8-4ef7ef643ada',
--   '57d84a38-d56e-5ad7-a332-3f4e7ec6502b',
--   '7aa70105-a98d-5770-bdda-737e102239bb',
--   'f64a53cd-150b-5f12-8ecf-6ecbddfa079f',
--   '1929738e-bf1e-5057-8310-83dde4f60c82',
--   '37c55b6a-71ba-5a6b-8cd4-bf79fb063b17',
--   '2802c1d2-385f-530e-b564-30bcf8f2251e',
--   '2d10a347-4d29-503d-ab49-546b2b28df76',
--   '93d3ae78-d295-51a8-bb87-ce0b875f3c47',
--   '24c27bd0-1434-5a36-964c-29e675b7b91b',
--   '27658785-762e-5f95-bca8-d02b0d7fde53',
--   '78eff504-4ce1-58ff-a26c-37e64816dea4',
--   '9fc762c7-0956-5b0d-b43d-563d1bcc7db7'
-- );
