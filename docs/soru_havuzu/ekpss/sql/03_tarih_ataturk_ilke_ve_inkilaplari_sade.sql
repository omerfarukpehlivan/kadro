-- =============================================================================
-- E-KPSS · Tarih · Atatürk İlke ve İnkılapları · sade · 30 soru
-- Kaynak: docs/soru_havuzu/ekpss/03_tarih_ataturk_ilke_ve_inkilaplari_sade.md (elle düzenlemeyin; derleyici üretir)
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
-- ekpss-aii-sd-001
('e62a308c-f11b-5641-914d-cce3648f4c06', 'Tarih', 'Atatürk İlke ve İnkılapları', 'multiple_choice', 1,
 'Mustafa Kemal Atatürk hangi şehirde doğdu?',
 '{"options":["Manastır","Ankara","Selanik","İzmir","Samsun"],"correctIndex":2}'::jsonb,
 'Atatürk Selanik şehrinde doğdu. İlk öğrenimine de bu şehirde başladı.',
 '"Manastır" Atatürk''ün askeri lise okuduğu şehirdir. Atatürk''ün doğduğu şehir ise Selanik''tir.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-aii-sd-002
('dcf67cfe-481e-527d-ad59-7167b8ad45c9', 'Tarih', 'Atatürk İlke ve İnkılapları', 'multiple_choice', 1,
 'Atatürk hangi yılda doğdu?',
 '{"options":["1881","1893","1905","1919","1923"],"correctIndex":0}'::jsonb,
 'Mustafa Kemal Atatürk 1881 yılında doğdu. Doğduğu şehir Selanik''tir.',
 '"1919" Atatürk''ün Samsun''a çıktığı yıldır. Doğum yılı ise bundan çok öncedir.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-aii-sd-003
('f73ca0ba-8c4f-5f7d-8fde-e470a4ab1bfc', 'Tarih', 'Atatürk İlke ve İnkılapları', 'multiple_choice', 1,
 'Soyadı Kanunu ile Mustafa Kemal''e hangi soyadı verildi?',
 '{"options":["İnönü","Çakmak","Karabekir","Orbay","Atatürk"],"correctIndex":4}'::jsonb,
 'Meclis, Mustafa Kemal''e Atatürk soyadını verdi. Bu soyadını başka kimse kullanamaz.',
 '"İnönü" de Atatürk döneminde verilen ünlü bir soyadıdır. Ama bu soyadı İsmet Paşa''ya aittir.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-aii-sd-004
('7e06f467-9c48-5a61-821b-e2280a0ec0c0', 'Tarih', 'Atatürk İlke ve İnkılapları', 'multiple_choice', 1,
 'Türkiye''de Cumhuriyet hangi tarihte ilan edildi?',
 '{"options":["23 Nisan 1920","29 Ekim 1923","19 Mayıs 1919","30 Ağustos 1922","3 Mart 1924"],"correctIndex":1}'::jsonb,
 'Cumhuriyet 29 Ekim 1923 günü ilan edildi. Bu günü her yıl bayram olarak kutlarız.',
 '"23 Nisan 1920" de önemli bir bayram günüdür. Ama o gün Meclis açılmıştır.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-aii-sd-005
('17a6757b-e9fb-5e76-99eb-3fdbb65845f8', 'Tarih', 'Atatürk İlke ve İnkılapları', 'multiple_choice', 1,
 'Türkiye Cumhuriyeti''nin ilk cumhurbaşkanı kimdir?',
 '{"options":["İsmet İnönü","Celal Bayar","Fevzi Çakmak","Mustafa Kemal Atatürk","Kazım Karabekir"],"correctIndex":3}'::jsonb,
 'İlk cumhurbaşkanımız Mustafa Kemal Atatürk''tür. Cumhuriyet ilan edildiği gün bu göreve seçildi.',
 '"İsmet İnönü" de cumhurbaşkanlığı yapmıştır. Ama o ikinci cumhurbaşkanıdır.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-aii-sd-006
('5987846c-90a5-5f9b-8b4d-ccc3187b557a', 'Tarih', 'Atatürk İlke ve İnkılapları', 'multiple_choice', 2,
 'Cumhuriyet’in ilanından sonra ilk başbakanlık görevini kim üstlendi?',
 '{"options":["İsmet İnönü","Fethi Okyar","Celal Bayar","Refik Saydam","Rauf Orbay"],"correctIndex":0}'::jsonb,
 'Cumhuriyet''in ilk başbakanı İsmet İnönü''dür. İnönü daha sonra cumhurbaşkanı da oldu.',
 '"Fethi Okyar" da Atatürk döneminde başbakanlık yaptı. Ama ilk başbakan İsmet İnönü''dür.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-aii-sd-007
('3dad51b1-6910-57ea-ab8f-26c5487bd28d', 'Tarih', 'Atatürk İlke ve İnkılapları', 'multiple_choice', 2,
 'Saltanat hangi yıl kaldırıldı?',
 '{"options":["1920","1921","1922","1924","1928"],"correctIndex":2}'::jsonb,
 'Saltanat 1922 yılında Meclis kararıyla kaldırıldı. Böylece padişahlık dönemi sona erdi.',
 '"1924" halifeliğin kaldırıldığı yıldır. Saltanat ise ondan daha önce kaldırılmıştır.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-aii-sd-008
('f13d5a40-b20d-5b00-8618-e619d2165efb', 'Tarih', 'Atatürk İlke ve İnkılapları', 'multiple_choice', 2,
 'Halifelik hangi yıl kaldırıldı?',
 '{"options":["1920","1922","1923","1924","1928"],"correctIndex":3}'::jsonb,
 'Halifelik 3 Mart 1924 günü kaldırıldı. Bu adım laik devlet yolunda çok önemlidir.',
 '"1922" saltanatın kaldırıldığı yıldır. Halifelik ise daha sonra kaldırılmıştır.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-aii-sd-009
('bc551ff2-3f78-5307-a2a0-d6d5146d14c2', 'Tarih', 'Atatürk İlke ve İnkılapları', 'multiple_choice', 1,
 '1923 yılında hangi şehir Türkiye''nin başkenti oldu?',
 '{"options":["İstanbul","Ankara","Sivas","Erzurum","İzmir"],"correctIndex":1}'::jsonb,
 'Ankara 13 Ekim 1923 günü başkent oldu. Meclis de bu şehirdeydi.',
 '"İstanbul" Osmanlı Devleti''nin başkentiydi. Yeni Türk devletinin başkenti ise Ankara oldu.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-aii-sd-010
('b53955b6-fda2-5b5a-880a-54879a479269', 'Tarih', 'Atatürk İlke ve İnkılapları', 'multiple_choice', 1,
 'Yeni Türk harfleri hangi yıl kabul edildi?',
 '{"options":["1920","1923","1924","1934","1928"],"correctIndex":4}'::jsonb,
 'Yeni Türk harfleri 1928 yılında kabul edildi. Bu harfler okuma yazmayı kolaylaştırdı.',
 '"1923" Cumhuriyet''in ilan edildiği yıldır. Harf inkılabı ise beş yıl sonra yapıldı.',
 array['ekpss_common']::text[], 'simplified', 10, false),
-- ekpss-aii-sd-011
('edcd8d56-7038-5881-bdce-84166724bd02', 'Tarih', 'Atatürk İlke ve İnkılapları', 'multiple_choice', 2,
 'Millet Mektepleri halka en çok neyi öğretmek için açıldı?',
 '{"options":["Yeni harflerle okuma yazma","Yabancı dil konuşma","Askerlik bilgisi","Denizcilik mesleği","Resim sanatı"],"correctIndex":0}'::jsonb,
 'Millet Mektepleri yeni harfleri öğretmek için açıldı. Büyükler de burada okuma yazma öğrendi.',
 '"Yabancı dil konuşma" okulda öğrenilen bir beceridir. Ama Millet Mekteplerinin amacı yeni harfleri öğretmekti.',
 array['ekpss_common']::text[], 'simplified', 11, false),
-- ekpss-aii-sd-012
('7527f0b2-7fb5-5d1c-8d39-d5c63860114d', 'Tarih', 'Atatürk İlke ve İnkılapları', 'multiple_choice', 2,
 'Bütün okulları eğitim bakanlığına bağlayan kanun hangisidir?',
 '{"options":["Medeni Kanun","Soyadı Kanunu","Kabotaj Kanunu","Tevhid-i Tedrisat Kanunu","Şapka Kanunu"],"correctIndex":3}'::jsonb,
 'Tevhid-i Tedrisat Kanunu eğitimde birlik sağladı. Bütün okullar aynı bakanlığa bağlandı.',
 '"Medeni Kanun" da önemli bir yeniliktir. Ama o kanun aile ve kişi haklarını düzenler.',
 array['ekpss_common']::text[], 'simplified', 12, false),
-- ekpss-aii-sd-013
('3f457d9e-33be-583d-b898-5adf488a9e2c', 'Tarih', 'Atatürk İlke ve İnkılapları', 'multiple_choice', 1,
 'Türk Medeni Kanunu hazırlanırken hangi ülkenin kanunu örnek alındı?',
 '{"options":["İtalya","Almanya","İsviçre","Fransa","İngiltere"],"correctIndex":2}'::jsonb,
 'Türk Medeni Kanunu İsviçre örnek alınarak hazırlandı. Kanun 1926 yılında kabul edildi.',
 '"İtalya" o yıllarda ceza kanunu için örnek alındı. Medeni Kanun için ise İsviçre seçildi.',
 array['ekpss_common']::text[], 'simplified', 13, false),
-- ekpss-aii-sd-014
('31527b58-641c-560a-9c16-f9669944225e', 'Tarih', 'Atatürk İlke ve İnkılapları', 'multiple_choice', 2,
 'Medeni Kanun ile evlilik konusunda hangi kural geldi?',
 '{"options":["Çok eşle evlilik","Küçük yaşta evlilik","Nikahsız aile kurma","Yalnız dini nikah","Tek eşle evlilik"],"correctIndex":4}'::jsonb,
 'Medeni Kanun tek eşle evlilik kuralını getirdi. Resmi nikah da zorunlu oldu.',
 '"Yalnız dini nikah" eski uygulamaları akla getirebilir. Yeni kanunda ise resmi nikah zorunludur.',
 array['ekpss_common']::text[], 'simplified', 14, false),
-- ekpss-aii-sd-015
('377ef65b-5469-5876-98b0-d1f0e4ecb53f', 'Tarih', 'Atatürk İlke ve İnkılapları', 'multiple_choice', 2,
 'Kadınlar milletvekili seçme ve seçilme hakkını hangi yıl kazandı?',
 '{"options":["1923","1934","1926","1930","1946"],"correctIndex":1}'::jsonb,
 'Türk kadını bu hakkı 1934 yılında kazandı. Kadınlar ertesi yıl Meclise girdi.',
 '"1930" kadınların belediye seçimlerine katılma yılıdır. Milletvekili seçimi hakkı ise daha sonra verildi.',
 array['ekpss_common']::text[], 'simplified', 15, false),
-- ekpss-aii-sd-016
('cd45a9f3-878b-5d8c-832b-b63852e21148', 'Tarih', 'Atatürk İlke ve İnkılapları', 'multiple_choice', 1,
 '1925 yılında çıkan kanunla hangi başlığın giyilmesi kabul edildi?',
 '{"options":["Fes","Sarık","Şapka","Kalpak","Külah"],"correctIndex":2}'::jsonb,
 '1925 yılında Şapka Kanunu çıkarıldı. Atatürk şapkayı halka kendisi tanıttı.',
 '"Fes" Osmanlı döneminde yaygın bir başlıktı. Yeni kanunla fesin yerini şapka aldı.',
 array['ekpss_common']::text[], 'simplified', 16, false),
-- ekpss-aii-sd-017
('26b947fa-87ed-5d68-a21d-c61187f2ea32', 'Tarih', 'Atatürk İlke ve İnkılapları', 'multiple_choice', 2,
 'Takvim, saat ve ölçülerdeki yenilikler en çok neyi kolaylaştırdı?',
 '{"options":["Diğer ülkelerle ilişkileri","Saray törenlerini","Göçebe yaşamı","Padişah seçimini","Aşiret düzenini"],"correctIndex":0}'::jsonb,
 'Yeni takvim, saat ve ölçüler birçok ülkede kullanılıyordu. Böylece ticaret ve yazışmalar kolaylaştı.',
 '"Saray törenlerini" seçeneği eski dönemi akla getirir. Bu yenilikler yapıldığında saltanat artık kaldırılmıştı.',
 array['ekpss_common']::text[], 'simplified', 17, false),
-- ekpss-aii-sd-018
('3144440d-6471-5ee4-8270-720310efbb77', 'Tarih', 'Atatürk İlke ve İnkılapları', 'multiple_choice', 1,
 'Yeni ölçü sisteminde uzunluk için hangi birim kabul edildi?',
 '{"options":["Arşın","Okka","Endaze","Dirhem","Metre"],"correctIndex":4}'::jsonb,
 'Uzunluk ölçüsü olarak metre kabul edildi. Böylece ülkenin her yerinde aynı ölçü kullanıldı.',
 '"Arşın" eskiden kullanılan bir uzunluk ölçüsüdür. Yeni sistemde onun yerine metre geldi.',
 array['ekpss_common']::text[], 'simplified', 18, false),
-- ekpss-aii-sd-019
('ebda1d4b-dc6e-590b-b67a-342a33294df1', 'Tarih', 'Atatürk İlke ve İnkılapları', 'multiple_choice', 2,
 '1925 yılında köylüyü rahatlatmak için hangi vergi kaldırıldı?',
 '{"options":["Gelir vergisi","Gümrük vergisi","Emlak vergisi","Aşar vergisi","Veraset vergisi"],"correctIndex":3}'::jsonb,
 'Aşar vergisi üründen alınan ağır bir vergiydi. Bu vergi kaldırılınca köylü rahatladı.',
 '"Gümrük vergisi" dışarıdan gelen mallardan alınır. Köylünün ürününden alınan vergi ise aşardır.',
 array['ekpss_common']::text[], 'simplified', 19, false),
-- ekpss-aii-sd-020
('c0b1a2be-73ca-57d6-bebb-f892c1f65288', 'Tarih', 'Atatürk İlke ve İnkılapları', 'multiple_choice', 2,
 'Türk kıyılarında gemi işletme hakkını Türklere veren kanun hangisidir?',
 '{"options":["Teşvik-i Sanayi Kanunu","Kabotaj Kanunu","Soyadı Kanunu","Medeni Kanun","Maarif Teşkilatı Kanunu"],"correctIndex":1}'::jsonb,
 'Bu hak Kabotaj Kanunu ile Türklere verildi. 1 Temmuz günü Denizcilik Bayramı olarak kutlanır.',
 '"Teşvik-i Sanayi Kanunu" da ekonomiyle ilgilidir. Ama o kanun fabrikaları desteklemek için çıkarılmıştır.',
 array['ekpss_common']::text[], 'simplified', 20, false),
-- ekpss-aii-sd-021
('c6992158-90bc-502a-8327-d6a4c1f3848b', 'Tarih', 'Atatürk İlke ve İnkılapları', 'multiple_choice', 1,
 'Türk tarihini araştırmak için hangi kurum kuruldu?',
 '{"options":["Türk Dil Kurumu","Türk Hava Kurumu","Kızılay","Merkez Bankası","Türk Tarih Kurumu"],"correctIndex":4}'::jsonb,
 'Türk Tarih Kurumu tarih araştırmaları yapmak için kuruldu. Atatürk bu çalışmalara çok önem verdi.',
 '"Türk Dil Kurumu" adı çok benzer bir kurumdur. Ama o kurum Türk dili üzerinde çalışır.',
 array['ekpss_common']::text[], 'simplified', 21, false),
-- ekpss-aii-sd-022
('52e63aff-6c32-5c92-a055-edbb4e586a33', 'Tarih', 'Atatürk İlke ve İnkılapları', 'multiple_choice', 1,
 'Türkçeyi araştırmak ve geliştirmek için 1932 yılında hangi kurum kuruldu?',
 '{"options":["Türk Tarih Kurumu","Halkevleri","Türk Dil Kurumu","Millet Mektepleri","Köy Enstitüleri"],"correctIndex":2}'::jsonb,
 'Türk Dil Kurumu 1932 yılında kuruldu. Kurum Türkçenin gelişmesi için çalışır.',
 '"Millet Mektepleri" yeni harfleri öğretmek için açılmıştı. Dil araştırması yapan kurum ise Türk Dil Kurumu''dur.',
 array['ekpss_common']::text[], 'simplified', 22, false),
-- ekpss-aii-sd-023
('c270962f-d58d-5cf8-b1be-3268a88a858f', 'Tarih', 'Atatürk İlke ve İnkılapları', 'multiple_choice', 1,
 'Din ve devlet işlerinin birbirinden ayrılmasını anlatan ilke hangisidir?',
 '{"options":["Laiklik","Devletçilik","Halkçılık","Milliyetçilik","İnkılapçılık"],"correctIndex":0}'::jsonb,
 'Din ve devlet işlerinin ayrılmasına laiklik denir. Laik devlette herkes inancında özgürdür.',
 '"Devletçilik" adında devlet sözcüğü geçer. Ama bu ilke daha çok ekonomiyle ilgilidir.',
 array['ekpss_common']::text[], 'simplified', 23, false),
-- ekpss-aii-sd-024
('dd60458d-73f5-54c4-8194-a4af06aa20ea', 'Tarih', 'Atatürk İlke ve İnkılapları', 'multiple_choice', 1,
 'Yöneticilerin halk tarafından seçilmesine en çok önem veren ilke hangisidir?',
 '{"options":["Devletçilik","Laiklik","İnkılapçılık","Cumhuriyetçilik","Milliyetçilik"],"correctIndex":3}'::jsonb,
 'Cumhuriyetçilik halkın kendi yöneticilerini seçmesini savunur. Bu ilkede egemenlik millete aittir.',
 '"Milliyetçilik" de millet kavramıyla ilgilidir. Ama o ilke millet sevgisini ve birliğini anlatır.',
 array['ekpss_common']::text[], 'simplified', 24, false),
-- ekpss-aii-sd-025
('778eac7b-77e7-5fcd-9e9d-173e3c851ae0', 'Tarih', 'Atatürk İlke ve İnkılapları', 'multiple_choice', 1,
 'Millet sevgisini, birlik ve beraberliği öne çıkaran ilke hangisidir?',
 '{"options":["Laiklik","Milliyetçilik","Devletçilik","İnkılapçılık","Cumhuriyetçilik"],"correctIndex":1}'::jsonb,
 'Milliyetçilik millet sevgisini ve birliği öne çıkarır. Atatürk milliyetçiliği birleştirici bir anlayıştır.',
 '"Cumhuriyetçilik" de milletle ilgili bir ilkedir. Ama o ilke daha çok yönetim biçimini anlatır.',
 array['ekpss_common']::text[], 'simplified', 25, false),
-- ekpss-aii-sd-026
('faf7bcde-800e-51a6-addd-e1f33fd986c1', 'Tarih', 'Atatürk İlke ve İnkılapları', 'multiple_choice', 2,
 'Hiçbir kişiye ve gruba ayrıcalık tanınmamasını savunan ilke hangisidir?',
 '{"options":["Halkçılık","Devletçilik","Laiklik","İnkılapçılık","Milliyetçilik"],"correctIndex":0}'::jsonb,
 'Halkçılık herkesin kanun önünde eşit olmasını savunur. Bu ilkede ayrıcalıklı sınıf kabul edilmez.',
 '"Milliyetçilik" toplumu birleştiren bir ilkedir. Ayrıcalıksız eşitliği doğrudan anlatan ilke ise halkçılıktır.',
 array['ekpss_common']::text[], 'simplified', 26, false),
-- ekpss-aii-sd-027
('9c2af6d0-2848-59a7-b784-3741bc74fb7c', 'Tarih', 'Atatürk İlke ve İnkılapları', 'multiple_choice', 2,
 'Halkın gücünün yetmediği büyük yatırımları devletin yapmasını savunan ilke hangisidir?',
 '{"options":["Halkçılık","Laiklik","Milliyetçilik","Cumhuriyetçilik","Devletçilik"],"correctIndex":4}'::jsonb,
 'Devletçilik ilkesinde devlet büyük yatırımları kendisi yapar. Böylece ekonominin gelişmesi amaçlanır.',
 '"Halkçılık" halkın yararını gözeten bir ilkedir. Ama yatırımları devletin yapmasını anlatan ilke devletçiliktir.',
 array['ekpss_common']::text[], 'simplified', 27, false),
-- ekpss-aii-sd-028
('82e0cfd1-1d29-5e31-a4bb-c9fb1d786588', 'Tarih', 'Atatürk İlke ve İnkılapları', 'multiple_choice', 1,
 'Yeniliklere açık olmayı ve çağa ayak uydurmayı savunan ilke hangisidir?',
 '{"options":["Devletçilik","Laiklik","İnkılapçılık","Halkçılık","Cumhuriyetçilik"],"correctIndex":2}'::jsonb,
 'İnkılapçılık yeniliklere açık olmayı savunur. Bu ilke toplumun sürekli gelişmesini ister.',
 '"Laiklik" ilkesi de yeni bir düzenle ilgilidir. Ama sürekli yenilenmeyi anlatan ilke inkılapçılıktır.',
 array['ekpss_common']::text[], 'simplified', 28, false),
-- ekpss-aii-sd-029
('b152f268-6206-5659-911a-33581472104d', 'Tarih', 'Atatürk İlke ve İnkılapları', 'multiple_choice', 1,
 'Atatürk''ün Kurtuluş Savaşı yıllarını anlattığı ünlü eseri hangisidir?',
 '{"options":["Safahat","Nutuk","Çalıkuşu","Yaban","Ateşten Gömlek"],"correctIndex":1}'::jsonb,
 'Atatürk bu yılları Nutuk adlı eserinde anlatır. Nutuk önemli bir tarih kaynağıdır.',
 '"Ateşten Gömlek" de Kurtuluş Savaşı''nı anlatan bir kitaptır. Ama onu Halide Edip Adıvar yazmıştır.',
 array['ekpss_common']::text[], 'simplified', 29, false),
-- ekpss-aii-sd-030
('29e9ff02-9293-5b19-beec-2d40319fdc3d', 'Tarih', 'Atatürk İlke ve İnkılapları', 'multiple_choice', 1,
 'Atatürk hangi tarihte hayatını kaybetti?',
 '{"options":["29 Ekim 1938","23 Nisan 1938","19 Mayıs 1939","10 Kasım 1938","30 Ağustos 1940"],"correctIndex":3}'::jsonb,
 'Atatürk 10 Kasım 1938 günü İstanbul''da hayatını kaybetti. Bu günde her yıl onu anarız.',
 '"29 Ekim 1938" tarihi Cumhuriyet Bayramı gününü akla getirir. Atatürk''ü andığımız gün ise 10 Kasım''dır.',
 array['ekpss_common']::text[], 'simplified', 30, false)
on conflict (id) do update set
  lesson = excluded.lesson, topic = excluded.topic, question_type = excluded.question_type,
  difficulty = excluded.difficulty, prompt_text = excluded.prompt_text,
  interaction_data = excluded.interaction_data, explanation = excluded.explanation,
  distractor_trap = excluded.distractor_trap, exam_scopes = excluded.exam_scopes,
  source_variant = excluded.source_variant, order_index = excluded.order_index;

commit;

-- Yayına alma (yalnızca PLAN.md §4 kod işleri tamamlandıktan sonra):
-- update public.questions set is_active = true where id in (
--   'e62a308c-f11b-5641-914d-cce3648f4c06',
--   'dcf67cfe-481e-527d-ad59-7167b8ad45c9',
--   'f73ca0ba-8c4f-5f7d-8fde-e470a4ab1bfc',
--   '7e06f467-9c48-5a61-821b-e2280a0ec0c0',
--   '17a6757b-e9fb-5e76-99eb-3fdbb65845f8',
--   '5987846c-90a5-5f9b-8b4d-ccc3187b557a',
--   '3dad51b1-6910-57ea-ab8f-26c5487bd28d',
--   'f13d5a40-b20d-5b00-8618-e619d2165efb',
--   'bc551ff2-3f78-5307-a2a0-d6d5146d14c2',
--   'b53955b6-fda2-5b5a-880a-54879a479269',
--   'edcd8d56-7038-5881-bdce-84166724bd02',
--   '7527f0b2-7fb5-5d1c-8d39-d5c63860114d',
--   '3f457d9e-33be-583d-b898-5adf488a9e2c',
--   '31527b58-641c-560a-9c16-f9669944225e',
--   '377ef65b-5469-5876-98b0-d1f0e4ecb53f',
--   'cd45a9f3-878b-5d8c-832b-b63852e21148',
--   '26b947fa-87ed-5d68-a21d-c61187f2ea32',
--   '3144440d-6471-5ee4-8270-720310efbb77',
--   'ebda1d4b-dc6e-590b-b67a-342a33294df1',
--   'c0b1a2be-73ca-57d6-bebb-f892c1f65288',
--   'c6992158-90bc-502a-8327-d6a4c1f3848b',
--   '52e63aff-6c32-5c92-a055-edbb4e586a33',
--   'c270962f-d58d-5cf8-b1be-3268a88a858f',
--   'dd60458d-73f5-54c4-8194-a4af06aa20ea',
--   '778eac7b-77e7-5fcd-9e9d-173e3c851ae0',
--   'faf7bcde-800e-51a6-addd-e1f33fd986c1',
--   '9c2af6d0-2848-59a7-b784-3741bc74fb7c',
--   '82e0cfd1-1d29-5e31-a4bb-c9fb1d786588',
--   'b152f268-6206-5659-911a-33581472104d',
--   '29e9ff02-9293-5b19-beec-2d40319fdc3d'
-- );
