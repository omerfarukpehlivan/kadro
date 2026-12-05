-- E-KPSS: sql/ klasöründeki 25 dosyanın birleşimi (360 soru, TASK-141). Elle düzenlemeyin.
-- Sorular PASİF yüklenir (is_active = false). Sabit kimlikli ve idempotenttir.
-- Supabase SQL Editor'da tek seferde çalıştırın; sonuçta 360 görünmelidir.

begin;

-- >>> 01_tarih_turk_kultur_ve_medeniyetleri_standart.sql
insert into public.questions (
  id, lesson, topic, question_type, difficulty,
  prompt_text, interaction_data, explanation, distractor_trap,
  exam_scopes, source_variant, order_index, is_active
) values
-- ekpss-tkm-st-001
('3ca2b3cb-7141-56ed-83dc-3137a360a833', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 2,
 'İslamiyet öncesi Türk devletlerinde Gök Tanrı''nın verdiğine inanılan yönetme yetkisi, kan yoluyla hükümdarın bütün erkek çocuklarına geçmiş sayılırdı.

Bu anlayışın en belirgin sonucu aşağıdakilerden hangisidir?',
 '{"options":["Kurultayın bütünüyle ortadan kalkması","Yazılı hukuk düzenine geçilmesi","Taht kavgalarının sık yaşanması","Ordunun ücretli askerlerden kurulması","Yerleşik şehir hayatının yaygınlaşması"],"correctIndex":2}'::jsonb,
 'Yönetme yetkisi (kut) hanedanın bütün erkek üyelerinde bulunduğu kabul edildiği için her şehzade tahtta hak iddia edebilmiştir. Belirli bir veraset kuralı olmaması taht kavgalarına ve devletlerin zayıflamasına yol açmıştır.',
 'Yetkinin Tanrı''dan geldiği düşüncesi, adayı hükümdarın tek söz sahibi olduğu sonucuna ve "Kurultayın bütünüyle ortadan kalkması" seçeneğine götürebilir. Oysa kurultay varlığını sürdürmüştür; kut anlayışının doğrudan etkisi veraset alanındadır.',
 array['ekpss_common']::text[], 'standard', 1, false),
-- ekpss-tkm-st-002
('3bd40c51-e9fa-5315-8158-3dfac30cbfb6', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 'İslamiyet öncesi Türklerde ölen kişi, "kurgan" adı verilen mezara silahları ve günlük eşyalarıyla birlikte gömülürdü.

Bu uygulama aşağıdakilerden hangisinin göstergesidir?',
 '{"options":["Ölümden sonra yaşama inanıldığının","Tarımın temel geçim kaynağı olduğunun","Yerleşik hayata tümüyle geçildiğinin","Mirasın yazılı yasalarla paylaştırıldığının","Sınıf ayrımının dinî kurallarla korunduğunun"],"correctIndex":0}'::jsonb,
 'Ölünün eşyalarıyla birlikte gömülmesi, bu eşyaların başka bir hayatta kullanılacağı düşüncesini yansıtır. Bu durum eski Türklerde ahiret inancının bulunduğunu gösterir.',
 'Mezarın kalıcı bir yapı olması, adayı "Yerleşik hayata tümüyle geçildiğinin" seçeneğine yöneltebilir. Göçebe topluluklar da anıtsal mezar yapabilir; sorudaki ayırt edici bilgi eşyaların ölüyle birlikte gömülmesidir.',
 array['ekpss_common']::text[], 'standard', 2, false),
-- ekpss-tkm-st-003
('170d8951-efe9-56fb-a8ef-f48800e1fd6d', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 'Bilge Kağan ve Kül Tigin adına dikilen, Türk tarihinin ve Türkçenin en önemli yazılı kaynaklarından sayılan Orhun Yazıtları hangi devlet döneminden kalmıştır?',
 '{"options":["Asya Hun Devleti","Uygur Devleti","Avar Kağanlığı","II. Köktürk (Kutluk) Devleti","Hazar Kağanlığı"],"correctIndex":3}'::jsonb,
 'Bilge Kağan ve Kül Tigin, II. Köktürk (Kutluk) Devleti''nin yöneticileridir. Onlar adına dikilen Orhun Yazıtları bu dönemden günümüze ulaşmıştır.',
 'Orhun bölgesinde daha sonra Uygurlar da egemen olduğu için aday "Uygur Devleti" seçeneğine yönelebilir. Yazıtlarda adı geçen Bilge Kağan ve Kül Tigin ise Köktürk hanedanındandır.',
 array['ekpss_common']::text[], 'standard', 3, false),
-- ekpss-tkm-st-004
('8297b599-6c27-574b-9cf7-c9ddeed55281', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 'Aşağıdakilerden hangisi Uygurların yerleşik hayata geçtiğini en açık biçimde gösterir?',
 '{"options":["At üstünde savaşma becerisini geliştirmeleri","Kalıcı tapınaklar ve evler yapmaları","Taşınabilir süs eşyaları üretmeleri","Keçeden yapılmış çadırlarda barınmaları","Hayvan sürüleriyle yaylalar arasında göç etmeleri"],"correctIndex":1}'::jsonb,
 'Kalıcı tapınak ve ev yapımı, topluluğun belirli bir yerde sürekli oturduğunu gösterir. Mimari ve şehircilik, yerleşik hayatın en açık belirtileridir.',
 'Sanat eseri üretimi gelişmişlik belirtisi gibi göründüğü için aday "Taşınabilir süs eşyaları üretmeleri" seçeneğine yönelebilir. Taşınabilir eserler ise daha çok göçebe yaşamın özelliğidir.',
 array['ekpss_common']::text[], 'standard', 4, false),
-- ekpss-tkm-st-005
('ecb35a9f-a00b-543d-a82e-f889f8bfd7c1', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 'İslamiyet öncesinde Türklerin kullandığı, her yılın bir hayvanın adıyla anıldığı takvim aşağıdakilerden hangisidir?',
 '{"options":["Celali Takvimi","Hicri Takvim","Rumi Takvim","Miladi Takvim","On İki Hayvanlı Takvim"],"correctIndex":4}'::jsonb,
 'On İki Hayvanlı Takvim''de yıllar sırayla on iki hayvanın adıyla anılır ve döngü her on iki yılda bir yeniden başlar.',
 'Türk adıyla anılan eski takvimleri karıştıran aday "Celali Takvimi" seçeneğine gidebilir. Celali Takvimi, Büyük Selçuklu Sultanı Melikşah döneminde, yani İslamiyet''ten sonra hazırlanmıştır.',
 array['ekpss_common']::text[], 'standard', 5, false),
-- ekpss-tkm-st-006
('7654efe8-adf2-5529-9102-8f295ba3fd76', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 'Türkçeyi devlet ve edebiyat dili olarak öne çıkaran, Yusuf Has Hacib''in Kutadgu Bilig adlı eserinin yazıldığı ilk Müslüman Türk devleti aşağıdakilerden hangisidir?',
 '{"options":["Karahanlılar","Gazneliler","Büyük Selçuklu Devleti","Tolunoğulları","Memlükler"],"correctIndex":0}'::jsonb,
 'Kutadgu Bilig, Karahanlılar döneminde Türkçe olarak yazılmış ve Karahanlı hükümdarına sunulmuştur. Karahanlılar Türk dilini ve kültürünü korumalarıyla tanınır.',
 'En bilinen ilk Türk-İslam devletlerinden olduğu için aday "Büyük Selçuklu Devleti" seçeneğine yönelebilir. Selçuklularda resmî yazışma dili Farsça, bilim dili ise Arapça ağırlıklıdır.',
 array['ekpss_common']::text[], 'standard', 6, false),
-- ekpss-tkm-st-007
('72d50b4e-b3eb-5f95-95ff-bf42190b76d2', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 'Kaşgarlı Mahmud''un Divanü Lügati''t-Türk adlı eserini yazmaktaki başlıca amacı aşağıdakilerden hangisidir?',
 '{"options":["Hükümdara devlet yönetimi konusunda öğüt vermek","Selçuklu hanedanının soy ağacını belgelemek","Araplara Türkçe öğretmek ve Türkçenin zenginliğini göstermek","Tasavvuf düşüncesini şiir yoluyla halka anlatmak","Gezip gördüğü ülkelerin yönetim biçimlerini karşılaştırmak"],"correctIndex":2}'::jsonb,
 'Eser, Türkçe sözcükleri Arapça açıklamalarla veren bir sözlüktür. Araplara Türkçe öğretmeyi ve Türkçenin güçlü bir dil olduğunu göstermeyi amaçlar.',
 'Aynı dönemin iki ünlü eserini karıştıran aday "Hükümdara devlet yönetimi konusunda öğüt vermek" seçeneğine gidebilir. Bu amaç, Yusuf Has Hacib''in Kutadgu Bilig adlı eserine aittir.',
 array['ekpss_common']::text[], 'standard', 7, false),
-- ekpss-tkm-st-008
('a36d581f-54fa-5626-97e8-0ec5e9dc6f5b', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 2,
 'Büyük Selçuklularda bazı toprakların vergi geliri, hizmet karşılığı olarak komutan ve görevlilere bırakılır; onlar da bu gelirle asker yetiştirirdi.

İkta adı verilen bu uygulamanın devlete sağladığı başlıca yarar aşağıdakilerden hangisidir?',
 '{"options":["Toprakların kalıcı olarak özel mülkiyete geçirilmesi","Merkezdeki bütün görevlilerin seçimle belirlenmesi","Deniz ticaretinin yabancı tüccarlara kapatılması","Hükümdarlık yetkisinin komutanlar arasında paylaşılması","Hazineden para harcanmadan asker beslenmesi"],"correctIndex":4}'::jsonb,
 'İkta sahibi, kendisine bırakılan vergi geliriyle hem geçimini sağlar hem de savaşa hazır asker yetiştirir. Böylece devlet hazinesinden ödeme yapmadan askerî güç elde eder.',
 'Toprağın komutanlara verilmesi, adayı "Toprakların kalıcı olarak özel mülkiyete geçirilmesi" seçeneğine yöneltebilir. İktada toprağın mülkiyeti devlette kalır; görevliye bırakılan yalnızca gelirdir.',
 array['ekpss_common']::text[], 'standard', 8, false),
-- ekpss-tkm-st-009
('ed414160-f550-5a16-8834-c87a15f74f8b', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 2,
 'Büyük Selçuklular döneminde Bağdat''ta açılan, öğrencilerine barınma ve burs imkânı sağlayan Nizamiye Medresesi''nin kurulmasına öncülük eden devlet adamı kimdir?',
 '{"options":["Gazali","Nizamülmülk","Ömer Hayyam","Yusuf Has Hacib","Kaşgarlı Mahmud"],"correctIndex":1}'::jsonb,
 'Nizamiye Medreseleri, Büyük Selçuklu veziri Nizamülmülk''ün öncülüğünde kurulmuş ve adını da ondan almıştır.',
 'Nizamiye Medresesi ile adı birlikte anıldığı için aday "Gazali" seçeneğine yönelebilir. Gazali bu medresede ders vermiş bir bilgindir; kuruluşa öncülük eden devlet adamı vezir Nizamülmülk''tür.',
 array['ekpss_common']::text[], 'standard', 9, false),
-- ekpss-tkm-st-010
('4600ee77-060d-5d9a-bb25-e143a4c6dc77', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 'Selçuklularda şehzadelerin yetiştirilmesi ve devlet işlerine hazırlanmasıyla görevli deneyimli devlet adamına ne ad verilirdi?',
 '{"options":["Hacib","Amid","Müstevfi","Atabey","Şıhne"],"correctIndex":3}'::jsonb,
 'Atabey, sancağa gönderilen şehzadenin eğitiminden ve yönetim tecrübesi kazanmasından sorumlu deneyimli devlet adamıdır.',
 'Saraydaki yüksek görevlileri karıştıran aday "Hacib" seçeneğine yönelebilir. Hacib, hükümdar ile hükümet arasındaki ilişkileri ve saray protokolünü düzenleyen görevlidir.',
 array['ekpss_common']::text[], 'standard', 10, false),
-- ekpss-tkm-st-011
('55dc5b68-a2f7-5a2c-83e4-a81630af9536', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 'Anadolu Selçuklularının ticaret yolları üzerine belirli aralıklarla kervansaraylar yaptırmasının başlıca amacı aşağıdakilerden hangisidir?',
 '{"options":["Göçebe toplulukları askere almak","Tüccarların güvenle konaklamasını sağlayıp ticareti canlandırmak","Hanedan üyeleri için yazlık saraylar oluşturmak","Medrese öğrencilerine sürekli barınak sağlamak","Yabancı tüccarların Anadolu''ya girişini engellemek"],"correctIndex":1}'::jsonb,
 'Kervansaraylar yolcu ve tüccarlara güvenli konaklama imkânı sunar. Yol güvenliği ve hizmet arttıkça ticaret de canlanır.',
 '"Saray" sözcüğü adayı "Hanedan üyeleri için yazlık saraylar oluşturmak" seçeneğine çekebilir. Kervansaray, hanedan konutu değil, yol üzerindeki konaklama yapısıdır.',
 array['ekpss_common']::text[], 'standard', 11, false),
-- ekpss-tkm-st-012
('8726aa51-8076-5e5c-86ec-c3a0b3cddc97', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 'Anadolu''da Ahi Evran''ın öncülüğünde gelişen, esnaf ve zanaatkârları bir araya getiren, çırak, kalfa ve usta düzeniyle meslek eğitimi veren teşkilat aşağıdakilerden hangisidir?',
 '{"options":["Enderun","İkta","Yeniçeri Ocağı","Divan","Ahilik"],"correctIndex":4}'::jsonb,
 'Ahilik, Anadolu''da esnaf dayanışmasını, meslek ahlakını ve usta-çırak eğitimini düzenleyen teşkilattır.',
 'Eğitim vurgusu, adayı "Enderun" seçeneğine yöneltebilir. Enderun, Osmanlı sarayında devlet görevlisi yetiştiren okuldur; esnaf teşkilatı değildir.',
 array['ekpss_common']::text[], 'standard', 12, false),
-- ekpss-tkm-st-013
('60730b95-1177-52ea-9fc6-5ecac4d5a1e4', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 2,
 'Anadolu Selçukluları döneminde Kayseri''de yaptırılan, hasta tedavisi ile tıp eğitiminin bir arada yürütüldüğü yapı aşağıdakilerden hangisidir?',
 '{"options":["Gevher Nesibe Darüşşifası","Karatay Medresesi","İnce Minareli Medrese","Döner Kümbet","Sultan Han"],"correctIndex":0}'::jsonb,
 'Kayseri''deki Gevher Nesibe Darüşşifası ve Tıp Medresesi, tedavi ile tıp öğretimini aynı yapı topluluğunda birleştirmesiyle bilinir.',
 'Kayseri''deki bir Selçuklu eseri olduğu için aday "Döner Kümbet" seçeneğine yönelebilir. Kümbet anıt mezardır; hastane veya okul işlevi taşımaz.',
 array['ekpss_common']::text[], 'standard', 13, false),
-- ekpss-tkm-st-014
('6280748c-3592-549d-be5f-3014f68868c6', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 2,
 'Sivas ilinde Mengücekliler döneminde yapılan, taş süslemeli kapılarıyla ünlü ve UNESCO Dünya Mirası Listesi''nde yer alan eser aşağıdakilerden hangisidir?',
 '{"options":["Gök Medrese","Çifte Minareli Medrese","Divriği Ulu Camii ve Darüşşifası","Malabadi Köprüsü","Mama Hatun Kümbeti"],"correctIndex":2}'::jsonb,
 'Divriği Ulu Camii ve Darüşşifası, Mengücekliler döneminden kalma bir yapıdır. Taş işçiliğiyle tanınır ve UNESCO Dünya Mirası Listesi''ndedir.',
 'Sivas denince akla geldiği için aday "Gök Medrese" seçeneğine yönelebilir. Gök Medrese Anadolu Selçuklu dönemi eseridir; Mengücekli yapısı olarak sorulan eser Divriği''dedir.',
 array['ekpss_common']::text[], 'standard', 14, false),
-- ekpss-tkm-st-015
('5a339bc5-09ba-5a44-87cf-9015f870601f', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 2,
 'Osmanlı Divan-ı Hümayunu''nda ferman ve beratlara padişahın tuğrasını çeken, toprak kayıtlarıyla ilgili işleri de yürüten üye aşağıdakilerden hangisidir?',
 '{"options":["Defterdar","Kazasker","Sadrazam","Nişancı","Kaptan-ı Derya"],"correctIndex":3}'::jsonb,
 'Nişancı, resmî belgelere tuğra çeker ve arazi kayıtlarını tutan defterlerden sorumludur.',
 '"Kayıt" ve "defter" sözcükleri adayı "Defterdar" seçeneğine yöneltebilir. Defterdar maliye işlerinden, yani gelir ve giderlerden sorumludur; tuğra çekmek Nişancı''nın görevidir.',
 array['ekpss_common']::text[], 'standard', 15, false),
-- ekpss-tkm-st-016
('9e304cf5-8dcc-5513-a64e-885466a1b782', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 2,
 'Osmanlı Divan-ı Hümayunu''nda yargı ve eğitim işleriyle ilgilenen, kadı ve müderris atamalarında yetkili olan divan üyesi kimdir?',
 '{"options":["Kazasker","Şeyhülislam","Defterdar","Reisülküttab","Yeniçeri Ağası"],"correctIndex":0}'::jsonb,
 'Kazasker, divanda adalet ve eğitim alanını temsil eder; kadı ve müderrislerin atanmasıyla ilgilenir.',
 'İlmiye sınıfının en tanınan makamı olduğu için aday "Şeyhülislam" seçeneğine yönelebilir. Şeyhülislam fetva makamıdır ve divanın doğal üyesi değildir; sorudaki divan görevlisi Kazasker''dir.',
 array['ekpss_common']::text[], 'standard', 16, false),
-- ekpss-tkm-st-017
('1f14d922-691d-5219-9055-66aeb53fcc33', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 'Osmanlı Devleti''nde kişilerin mal ve gelirlerini hayır amacıyla sürekli olarak bağışlamasına dayanan; cami, çeşme, köprü ve imaret gibi hizmetleri yaşatan kurum hangisidir?',
 '{"options":["Lonca","İltizam","Müsadere","Tımar","Vakıf"],"correctIndex":4}'::jsonb,
 'Vakıf, bir mal veya gelirin kamu yararına ayrılmasıdır. Osmanlı''da pek çok sosyal, dinî ve eğitim hizmeti vakıflar aracılığıyla sürdürülmüştür.',
 'Dayanışma ve ortak yarar çağrışımı adayı "Lonca" seçeneğine götürebilir. Lonca esnaf örgütüdür; mal bağışına dayanan hayır kurumu vakıftır.',
 array['ekpss_common']::text[], 'standard', 17, false),
-- ekpss-tkm-st-018
('1fce0c2f-3458-5c79-a499-b5099ce0594f', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 'Osmanlı Devleti''nde devşirme yoluyla alınan yetenekli gençlerin sarayda eğitilerek yönetim görevlerine hazırlandığı okul aşağıdakilerden hangisidir?',
 '{"options":["Sahn-ı Seman Medresesi","Sıbyan Mektebi","Rüştiye","Enderun Mektebi","Darülfünun"],"correctIndex":3}'::jsonb,
 'Enderun Mektebi saray içinde yer alır ve devşirme kökenli gençleri devlet yöneticisi olarak yetiştirir.',
 'Osmanlı''nın yüksek eğitim kurumu olarak bilindiği için aday "Sahn-ı Seman Medresesi" seçeneğine yönelebilir. Sahn-ı Seman, ilmiye sınıfı için eğitim veren bir medresedir; saray okulu değildir.',
 array['ekpss_common']::text[], 'standard', 18, false),
-- ekpss-tkm-st-019
('f7343541-29d0-5044-aac8-9118719dbd78', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 2,
 'Mimar Sinan''ın "ustalık eserim" diye nitelendirdiği yapı aşağıdakilerden hangisidir?',
 '{"options":["Şehzade Camii","Selimiye Camii","Süleymaniye Camii","Sultan Ahmet Camii","Mihrimah Sultan Camii"],"correctIndex":1}'::jsonb,
 'Mimar Sinan; Şehzade Camii''ni çıraklık, Süleymaniye''yi kalfalık, Edirne''deki Selimiye Camii''ni ise ustalık eseri olarak nitelendirmiştir.',
 'Büyüklüğü ve ünü nedeniyle aday "Süleymaniye Camii" seçeneğine yönelebilir. Süleymaniye, Sinan''ın kalfalık eseri olarak anılır.',
 array['ekpss_common']::text[], 'standard', 19, false),
-- ekpss-tkm-st-020
('99691b5a-7549-51b4-a693-f9d1c71c4276', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 2,
 'Lale Devri''nde İbrahim Müteferrika ile Said Efendi''nin öncülüğünde kurulan matbaada basılan ilk eser aşağıdakilerden hangisidir?',
 '{"options":["Cihannüma","Seyahatname","Vankulu Lügati","Takvim-i Vekayi","Kamus-ı Türki"],"correctIndex":2}'::jsonb,
 'Müteferrika matbaasında basılan ilk eser, Arapçadan Türkçeye bir sözlük olan Vankulu Lügati''dir.',
 'Aynı matbaada basılan tanınmış eserlerden olduğu için aday "Cihannüma" seçeneğine yönelebilir. Kâtip Çelebi''nin Cihannüma''sı bu matbaada daha sonra basılmıştır; ilk eser Vankulu Lügati''dir.',
 array['ekpss_common']::text[], 'standard', 20, false),
-- ekpss-tkm-st-021
('82903c9a-456e-5755-94e2-f94952f2b40d', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 'İslamiyet öncesi Türklerde mezarın başına dikilen ve ölen kişinin savaşta yendiği düşmanları temsil ettiğine inanılan taşlara ne ad verilir?',
 '{"options":["Kurgan","Balbal","Tuğ","Otağ","Örgin"],"correctIndex":1}'::jsonb,
 'Mezarın çevresine veya başına dikilen taşlara balbal denir. Bu taşların ölen kişinin öldürdüğü düşmanları temsil ettiğine inanılırdı.',
 'Mezarla ilgili iki terimi karıştıran aday "Kurgan" seçeneğine yönelebilir. Kurgan mezarın kendisidir; mezara dikilen taşlar ise balbaldır.',
 array['ekpss_common']::text[], 'standard', 21, false),
-- ekpss-tkm-st-022
('b7af4e44-75c6-5b46-b3a1-a5db70bc45c4', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 2,
 'İslamiyet öncesi Türk devletlerinde kağan da yazılı olmayan hukuk kuralları olan töreye uymak zorundaydı.

Bu bilgi aşağıdakilerden hangisini gösterir?',
 '{"options":["Yasaların yazılı hâle getirildiğini","Hükümdarların halk oyuyla seçildiğini","Din adamlarının devleti yönettiğini","Törenin hiçbir zaman değiştirilemediğini","Hükümdarın yetkisinin sınırsız olmadığını"],"correctIndex":4}'::jsonb,
 'Hükümdarın da törelere bağlı olması, istediği her şeyi yapamayacağı anlamına gelir. Yani hükümdarlık yetkisi kurallarla sınırlanmıştır.',
 'Törenin güçlü bağlayıcılığı adayı "Törenin hiçbir zaman değiştirilemediğini" seçeneğine götürebilir. Töre, kurultayda görüşülerek yeni koşullara göre değiştirilebilirdi.',
 array['ekpss_common']::text[], 'standard', 22, false),
-- ekpss-tkm-st-023
('19ca44c1-e9c3-5448-a220-544a7cd70c7c', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 'Asya Hunları ve Köktürklerde ülkenin doğu ve batı olarak ikiye ayrılıp hanedan üyelerince yönetilmesine ne ad verilir?',
 '{"options":["İkili teşkilat","Onlu sistem","İkta sistemi","Millet sistemi","Tımar sistemi"],"correctIndex":0}'::jsonb,
 'Ülkenin iki kanada ayrılarak yönetilmesi ikili teşkilat olarak adlandırılır. Doğu kanadı genellikle üstün sayılmış ve kağan tarafından yönetilmiştir.',
 'Sayı çağrışımı adayı "Onlu sistem" seçeneğine yöneltebilir. Onlu sistem ordunun onluk birliklere ayrılmasıdır; ülke yönetiminin bölünmesi değildir.',
 array['ekpss_common']::text[], 'standard', 23, false),
-- ekpss-tkm-st-024
('0e563e70-4fdf-544c-a1ad-2579d2c12f9d', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 'Orhun Yazıtları''nın yazımında kullanılan ve Türklere özgü ilk millî alfabe kabul edilen yazı sistemi aşağıdakilerden hangisidir?',
 '{"options":["Uygur alfabesi","Soğd alfabesi","Kiril alfabesi","Köktürk alfabesi","Arap alfabesi"],"correctIndex":3}'::jsonb,
 'Orhun Yazıtları Köktürk (Orhun) alfabesiyle yazılmıştır. Bu alfabe Türklerin kendilerine özgü ilk millî alfabesi sayılır.',
 'Eski Türk alfabelerini karıştıran aday "Uygur alfabesi" seçeneğine yönelebilir. Uygur alfabesi daha sonra yaygınlaşmıştır; Orhun Yazıtları''nın alfabesi Köktürk alfabesidir.',
 array['ekpss_common']::text[], 'standard', 24, false),
-- ekpss-tkm-st-025
('5d7bd4c0-2964-578a-b2db-1babf215329c', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 'Dünyanın en uzun destanlarından biri olan Manas Destanı aşağıdaki Türk topluluklarından hangisiyle özdeşleşmiştir?',
 '{"options":["Uygurlar","Hazarlar","Kırgızlar","Avarlar","Peçenekler"],"correctIndex":2}'::jsonb,
 'Manas Destanı Kırgız Türklerinin destanıdır ve sözlü gelenek içinde kuşaktan kuşağa aktarılmıştır.',
 'Kültürel gelişmişlikleriyle bilindikleri için aday "Uygurlar" seçeneğine yönelebilir. Uygurlarla Türeyiş ve Göç destanları anılır; Manas ise Kırgızlarındır.',
 array['ekpss_common']::text[], 'standard', 25, false),
-- ekpss-tkm-st-026
('a55cdcb9-bb6d-5820-aea2-18bc3099f294', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 2,
 'Dünyanın bilinen en eski düğümlü halılarından biri, Orta Asya''daki hangi arkeolojik buluntu alanından çıkarılmıştır?',
 '{"options":["Anav","Esik Kurganı","Afanasyevo","Andronovo","Pazırık Kurganları"],"correctIndex":4}'::jsonb,
 'Altay bölgesindeki Pazırık kurganlarından çıkarılan halı, bilinen en eski düğümlü halılar arasında yer alır.',
 'Ünlü bir kurgan olduğu için aday "Esik Kurganı" seçeneğine yönelebilir. Esik Kurganı altın elbiseli adam buluntusuyla tanınır; halı Pazırık''tan çıkmıştır.',
 array['ekpss_common']::text[], 'standard', 26, false),
-- ekpss-tkm-st-027
('98fb4959-dab0-5c7e-8201-f0ac7ed8963d', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 'Orta Asya''da tasavvuf düşüncesini Türkçe şiirleriyle yayan ve "Divan-ı Hikmet" adlı eserle anılan şahsiyet kimdir?',
 '{"options":["Yunus Emre","Ahmet Yesevi","Hacı Bektaş Veli","Yusuf Has Hacib","Edip Ahmet Yükneki"],"correctIndex":1}'::jsonb,
 'Ahmet Yesevi''nin hikmet adı verilen şiirleri Divan-ı Hikmet adlı eserde toplanmıştır.',
 'Türkçe tasavvuf şiiri denince akla geldiği için aday "Yunus Emre" seçeneğine yönelebilir. Yunus Emre daha sonraki dönemde Anadolu''da yaşamıştır; Divan-ı Hikmet Ahmet Yesevi''ye aittir.',
 array['ekpss_common']::text[], 'standard', 27, false),
-- ekpss-tkm-st-028
('766115de-f12b-592a-948d-5d982fc8c32c', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 2,
 'Karahanlı döneminde yazılan ve doğru sözlülük, cömertlik, bilginin değeri gibi ahlak konularında öğütler veren "Atabetü''l-Hakayık" adlı eser kime aittir?',
 '{"options":["Kaşgarlı Mahmud","Yusuf Has Hacib","Ahmet Yesevi","Edip Ahmet Yükneki","Nizamülmülk"],"correctIndex":3}'::jsonb,
 'Atabetü''l-Hakayık, Edip Ahmet Yükneki tarafından yazılmış bir ahlak ve öğüt kitabıdır.',
 'Aynı dönemde öğüt veren bir eser yazdığı için aday "Yusuf Has Hacib" seçeneğine yönelebilir. Yusuf Has Hacib''in eseri Kutadgu Bilig''dir.',
 array['ekpss_common']::text[], 'standard', 28, false),
-- ekpss-tkm-st-029
('7304d105-6b22-577b-ae4e-84d77cf2e85e', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 'Büyük Selçuklu veziri Nizamülmülk''ün devlet yönetimine ilişkin görüş ve öğütlerini topladığı eser aşağıdakilerden hangisidir?',
 '{"options":["Siyasetname","Kutadgu Bilig","Mesnevi","Kabusname","Seyahatname"],"correctIndex":0}'::jsonb,
 'Siyasetname, Nizamülmülk''ün hükümdara devlet yönetimi hakkında öğütler verdiği eserdir.',
 'Yönetim öğütleri içerdiği için aday "Kutadgu Bilig" seçeneğine yönelebilir. Kutadgu Bilig Karahanlı döneminde Yusuf Has Hacib tarafından yazılmıştır.',
 array['ekpss_common']::text[], 'standard', 29, false),
-- ekpss-tkm-st-030
('de1c576a-4042-570c-8382-be7dbe66637b', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 2,
 '"El-Kanun fi''t-Tıb" adlı eseri yüzyıllarca Avrupa üniversitelerinde de ders kitabı olarak okutulan Türk-İslam dünyası bilgini kimdir?',
 '{"options":["Farabi","Biruni","İbn Sina","Harezmi","Uluğ Bey"],"correctIndex":2}'::jsonb,
 'İbn Sina''nın tıp alanındaki El-Kanun fi''t-Tıb adlı eseri uzun süre temel başvuru kitabı olmuştur.',
 'Aynı kültür çevresinin büyük bilginlerinden olduğu için aday "Farabi" seçeneğine yönelebilir. Farabi daha çok felsefe ve mantık çalışmalarıyla tanınır.',
 array['ekpss_common']::text[], 'standard', 30, false),
-- ekpss-tkm-st-031
('9085b86b-be99-5618-ac46-69fa4c5ad22c', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 '13. ve 14. yüzyıllarda Anadolu''da tasavvuf düşüncesini halkın anlayacağı sade bir Türkçeyle şiirlerine yansıtan şair kimdir?',
 '{"options":["Mevlana","Baki","Fuzuli","Yunus Emre","Ali Şir Nevai"],"correctIndex":3}'::jsonb,
 'Yunus Emre, sade Türkçe ile söylediği ilahi ve şiirlerle tasavvuf düşüncesini geniş halk kesimlerine ulaştırmıştır.',
 'Aynı dönemin büyük mutasavvıfı olduğu için aday "Mevlana" seçeneğine yönelebilir. Mevlana eserlerini ağırlıklı olarak Farsça yazmıştır.',
 array['ekpss_common']::text[], 'standard', 31, false),
-- ekpss-tkm-st-032
('b9495aa1-8f50-53e5-9bad-5e3000f1252d', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 '1277 yılında divanda, sarayda ve çarşıda Türkçeden başka dil kullanılmamasını istediği kabul edilen beylik yöneticisi kimdir?',
 '{"options":["Karamanoğlu Mehmet Bey","Osman Bey","Aydınoğlu Umur Bey","Dulkadiroğlu Alaüddevle Bey","Eretna Bey"],"correctIndex":0}'::jsonb,
 'Karamanoğlu Mehmet Bey''in 1277 tarihli buyruğu, Türkçenin resmî ve günlük hayatta öne çıkarılmasının simgesi kabul edilir.',
 'En bilinen beylik kurucusu olduğu için aday "Osman Bey" seçeneğine yönelebilir. Türkçe ile ilgili 1277 buyruğu Karamanoğlu Mehmet Bey''e aittir.',
 array['ekpss_common']::text[], 'standard', 32, false),
-- ekpss-tkm-st-033
('a9227e30-330a-53a8-8231-94d4fcc19088', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 'Bir caminin çevresinde medrese, imaret, darüşşifa ve hamam gibi yapıların birlikte yer aldığı yapı topluluğuna ne ad verilir?',
 '{"options":["Bedesten","Kervansaray","Kümbet","Arasta","Külliye"],"correctIndex":4}'::jsonb,
 'Külliye, genellikle bir cami merkez olacak biçimde eğitim, sağlık ve sosyal hizmet yapılarının bir arada kurulduğu topluluktur.',
 'Pek çok yapıyla birlikte anılan çarşıyı düşünen aday "Bedesten" seçeneğine yönelebilir. Bedesten değerli malların satıldığı kapalı çarşıdır; yapı topluluğunun adı değildir.',
 array['ekpss_common']::text[], 'standard', 33, false),
-- ekpss-tkm-st-034
('5c7bddc9-b922-5f68-b7ea-c24ff8409961', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 2,
 'Osmanlı Devleti''nde gayrimüslim topluluklar din ve mezheplerine göre örgütlenir; inanç, eğitim ve aile hukuku işlerini kendi önderleri aracılığıyla yürütürdü.

Bu uygulama aşağıdakilerden hangisidir?',
 '{"options":["İskân siyaseti","Devşirme sistemi","Millet sistemi","İltizam sistemi","İstimalet siyaseti"],"correctIndex":2}'::jsonb,
 'Toplulukların dinî aidiyetlerine göre örgütlenip kendi iç işlerinde serbest bırakılması Osmanlı millet sistemidir.',
 'Hoşgörü anlayışıyla ilişkili olduğu için aday "İstimalet siyaseti" seçeneğine yönelebilir. İstimalet, fethedilen yerlerde halkın gönlünü kazanma siyasetidir; sorudaki örgütlenme biçiminin adı millet sistemidir.',
 array['ekpss_common']::text[], 'standard', 34, false),
-- ekpss-tkm-st-035
('8b193295-0506-5ab3-b201-47f82d7caebb', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 2,
 'Osmanlı Devleti''nde halkın zarar görmemesi için temel tüketim mallarına resmî makamlarca en yüksek satış fiyatı belirlenmesine ne ad verilirdi?',
 '{"options":["Gedik","Narh","Avarız","Tağşiş","Mukataa"],"correctIndex":1}'::jsonb,
 'Narh, resmî makamların bir mal için belirlediği tavan fiyattır. Amaç aşırı fiyat artışını önlemektir.',
 'Esnaf düzeniyle ilgili olduğu için aday "Gedik" seçeneğine yönelebilir. Gedik, belirli bir mesleği yapma veya dükkân açma hakkıdır; fiyat belirleme değildir.',
 array['ekpss_common']::text[], 'standard', 35, false),
-- ekpss-tkm-st-036
('3c6f9b7c-f1f3-5ebf-90f7-4c764a36b881', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 'Osmanlı Devleti''nde kazalarda davalara bakan, evlenme ve miras gibi işlemleri kayda geçiren, şehrin yönetiminden de sorumlu olan görevli kimdir?',
 '{"options":["Subaşı","Sancak beyi","Kadı","Muhtesip","Müderris"],"correctIndex":2}'::jsonb,
 'Kadı, kazada yargı görevini yürütür; ayrıca belge düzenleme ve yerel yönetimle ilgili görevleri vardır. Tuttuğu kayıtlar şer''iye sicillerinde toplanır.',
 'Şehirde güvenlik görevi yaptığı için aday "Subaşı" seçeneğine yönelebilir. Subaşı asayişi sağlar; davaları karara bağlayan görevli kadıdır.',
 array['ekpss_common']::text[], 'standard', 36, false),
-- ekpss-tkm-st-037
('e782e47d-2929-5f26-9c60-64e943e62a2d', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 2,
 'Osmanlı Devleti''nde görevden alınan veya ölen bazı devlet görevlilerinin mallarına devlet tarafından el konulması uygulamasına ne ad verilir?',
 '{"options":["İltizam","İkta","Cizye","Müsadere","Vakıf"],"correctIndex":3}'::jsonb,
 'Müsadere, devlet görevlilerinin mal varlığına devletin el koymasıdır.',
 'Gelir toplamayla ilgili terimleri karıştıran aday "İltizam" seçeneğine yönelebilir. İltizam, vergi toplama hakkının bedel karşılığında kişilere verilmesidir.',
 array['ekpss_common']::text[], 'standard', 37, false),
-- ekpss-tkm-st-038
('314e0118-771d-564e-ae12-97370f05978f', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 2,
 'Lale Devri''nde yaşayan ve şenlik sahnelerini anlatan "Surname" resimleriyle tanınan ünlü minyatür sanatçısı kimdir?',
 '{"options":["Matrakçı Nasuh","Levni","Nakkaş Osman","Şeyh Hamdullah","Osman Hamdi Bey"],"correctIndex":1}'::jsonb,
 'Levni, 18. yüzyılın başında yaşamış ve Surname-i Vehbi için yaptığı minyatürlerle tanınmıştır.',
 'Ünlü bir minyatür ustası olduğu için aday "Nakkaş Osman" seçeneğine yönelebilir. Nakkaş Osman 16. yüzyılda yaşamıştır; Lale Devri sanatçısı Levni''dir.',
 array['ekpss_common']::text[], 'standard', 38, false),
-- ekpss-tkm-st-039
('cd6b9893-b885-5fc2-ae6e-d9bebbb4c61b', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 1,
 'II. Mahmud döneminde yayımlanmaya başlayan ve Osmanlı Devleti''nin ilk resmî gazetesi kabul edilen yayın aşağıdakilerden hangisidir?',
 '{"options":["Ceride-i Havadis","Tercüman-ı Ahval","Tasvir-i Efkâr","İrade-i Milliye","Takvim-i Vekayi"],"correctIndex":4}'::jsonb,
 'Takvim-i Vekayi 1831 yılında yayımlanmaya başlamış ve devletin resmî gazetesi olmuştur.',
 'İlk özel Türk gazetelerinden olduğu için aday "Tercüman-ı Ahval" seçeneğine yönelebilir. Tercüman-ı Ahval özel girişimle çıkarılmıştır; ilk resmî gazete Takvim-i Vekayi''dir.',
 array['ekpss_common']::text[], 'standard', 39, false),
-- ekpss-tkm-st-040
('df3549d5-b308-5c36-b5ff-85c82e70bc33', 'Tarih', 'Türk Kültür ve Medeniyetleri', 'multiple_choice', 2,
 'Fatih Sultan Mehmet''in İstanbul''da yaptırdığı külliyede yer alan ve dönemin en yüksek düzeyli eğitim kurumlarından sayılan medreseler hangisidir?',
 '{"options":["Sahn-ı Seman Medreseleri","Süleymaniye Medreseleri","Nizamiye Medreseleri","Mustansıriye Medresesi","İznik Orhaniye Medresesi"],"correctIndex":0}'::jsonb,
 'Fatih Külliyesi''ndeki sekiz medrese Sahn-ı Seman adıyla anılır ve dönemin yüksek öğretim kurumlarıdır.',
 'Osmanlı''nın tanınmış yüksek medreseleri olduğu için aday "Süleymaniye Medreseleri" seçeneğine yönelebilir. Süleymaniye Medreseleri Kanuni Sultan Süleyman döneminde kurulmuştur.',
 array['ekpss_common']::text[], 'standard', 40, false)
on conflict (id) do update set
  lesson = excluded.lesson, topic = excluded.topic, question_type = excluded.question_type,
  difficulty = excluded.difficulty, prompt_text = excluded.prompt_text,
  interaction_data = excluded.interaction_data, explanation = excluded.explanation,
  distractor_trap = excluded.distractor_trap, exam_scopes = excluded.exam_scopes,
  source_variant = excluded.source_variant, order_index = excluded.order_index;

-- >>> 02_tarih_turk_kultur_ve_medeniyetleri_sade.sql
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

-- >>> 03_tarih_ataturk_ilke_ve_inkilaplari_sade.sql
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

-- >>> 04_tarih_kurtulus_savasi_hazirlik_ve_cepheler_sade.sql
insert into public.questions (
  id, lesson, topic, question_type, difficulty,
  prompt_text, interaction_data, explanation, distractor_trap,
  exam_scopes, source_variant, order_index, is_active
) values
-- ekpss-ksv-sd-001
('f5d67c14-4319-5ac9-ab50-5fe752ac3596', 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'multiple_choice', 1,
 'Mustafa Kemal Samsun''a hangi tarihte çıktı?',
 '{"options":["23 Nisan 1920","19 Mayıs 1919","29 Ekim 1923","30 Ağustos 1922","15 Mayıs 1919"],"correctIndex":1}'::jsonb,
 'Mustafa Kemal 19 Mayıs 1919 günü Samsun''a çıktı. Kurtuluş mücadelesi için çalışmaya başladı.',
 '"15 Mayıs 1919" İzmir''in işgal edildiği gündür. Mustafa Kemal Samsun''a dört gün sonra çıktı.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-ksv-sd-002
('22ef8961-2118-5e4e-903b-9f156d9dd4b9', 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'multiple_choice', 1,
 'Osmanlı Devleti Birinci Dünya Savaşı sonunda hangi ateşkesi imzaladı?',
 '{"options":["Mudanya","Gümrü","Lozan","Mondros","Ankara"],"correctIndex":3}'::jsonb,
 'Osmanlı Devleti 1918 yılında Mondros Ateşkesi''ni imzaladı. Bu ateşkesten sonra işgaller başladı.',
 '"Mudanya" da bir ateşkesin adıdır. Ama Mudanya, Kurtuluş Savaşı''nın sonunda imzalanmıştır.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-ksv-sd-003
('5da100e4-06af-5dd9-9158-daf7cef5d37b', 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'multiple_choice', 1,
 'İzmir 1919 yılında hangi devlet tarafından işgal edildi?',
 '{"options":["Yunanistan","Fransa","Rusya","Ermenistan","Bulgaristan"],"correctIndex":0}'::jsonb,
 'İzmir 15 Mayıs 1919 günü Yunanistan tarafından işgal edildi. Halk bu işgale büyük tepki gösterdi.',
 '"Fransa" daha çok güneydeki şehirlerde işgal yaptı. İzmir''e asker çıkaran devlet ise Yunanistan''dır.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-ksv-sd-004
('d3964f71-beb2-51ba-89de-04a6eb4d777d', 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'multiple_choice', 2,
 'Milletin bağımsızlığını yine milletin azim ve kararının kurtaracağı ilk hangi metinde açıklandı?',
 '{"options":["Misak-ı Milli","Teşkilat-ı Esasiye","Havza Genelgesi","Lozan Antlaşması","Amasya Genelgesi"],"correctIndex":4}'::jsonb,
 'Bu düşünce Amasya Genelgesi''nde açıkça yazıldı. Genelge 1919 yılında yayımlandı.',
 '"Havza Genelgesi" de aynı dönemde yayımlandı. Ama bu ünlü söz Amasya Genelgesi''nde yer alır.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-ksv-sd-005
('44e7f188-918d-52e5-87e6-98a99ede8d95', 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'multiple_choice', 1,
 '23 Temmuz 1919 günü Doğu Anadolu''da hangi kongre toplandı?',
 '{"options":["Sivas Kongresi","Balıkesir Kongresi","Erzurum Kongresi","Alaşehir Kongresi","İzmir İktisat Kongresi"],"correctIndex":2}'::jsonb,
 'Erzurum Kongresi 23 Temmuz 1919 günü toplandı. Mustafa Kemal kongreye başkan seçildi.',
 '"Sivas Kongresi" de aynı yıl toplanmıştır. Ama Sivas Kongresi eylül ayında yapıldı.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-ksv-sd-006
('b58706a0-6829-5128-b98e-bd647f9db81c', 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'multiple_choice', 2,
 'Yurttaki yararlı cemiyetler hangi kongrede tek çatı altında birleştirildi?',
 '{"options":["Sivas Kongresi","Erzurum Kongresi","Balıkesir Kongresi","Alaşehir Kongresi","Nazilli Kongresi"],"correctIndex":0}'::jsonb,
 'Cemiyetler Sivas Kongresi''nde birleştirildi. Yeni cemiyet bütün yurdu temsil etti.',
 '"Erzurum Kongresi" de önemli kararlar almıştır. Ama bütün yurttaki cemiyetler Sivas''ta birleşti.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-ksv-sd-007
('85cba911-9893-53a7-8695-27de285a441e', 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'multiple_choice', 1,
 'Türkiye Büyük Millet Meclisi hangi tarihte açıldı?',
 '{"options":["19 Mayıs 1919","29 Ekim 1923","30 Ağustos 1922","4 Eylül 1919","23 Nisan 1920"],"correctIndex":4}'::jsonb,
 'Meclis 23 Nisan 1920 günü Ankara''da açıldı. Bu günü bayram olarak kutlarız.',
 '"29 Ekim 1923" Cumhuriyet''in ilan edildiği gündür. Meclis ise Cumhuriyet''ten önce açıldı.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-ksv-sd-008
('2b248088-2543-5126-a136-8ed4022556d5', 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'multiple_choice', 1,
 'Türkiye Büyük Millet Meclisi''nin ilk başkanı kimdir?',
 '{"options":["İsmet Paşa","Fevzi Paşa","Mustafa Kemal Paşa","Kazım Karabekir Paşa","Refet Paşa"],"correctIndex":2}'::jsonb,
 'Meclisin ilk başkanı Mustafa Kemal Paşa''dır. Meclis açıldıktan sonra bu göreve seçildi.',
 '"İsmet Paşa" da Meclis döneminin önemli bir komutanıdır. Ama Meclis başkanlığına Mustafa Kemal Paşa seçildi.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-ksv-sd-009
('ee6a9744-ca2a-5ff8-802f-5e9ac9a094b3', 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'multiple_choice', 2,
 'Kurtuluş Savaşı''nda Doğu Cephesi''nin komutanı kimdi?',
 '{"options":["İsmet Paşa","Kazım Karabekir Paşa","Ali Fuat Paşa","Fahrettin Paşa","Refet Paşa"],"correctIndex":1}'::jsonb,
 'Doğu Cephesi''nin komutanı Kazım Karabekir Paşa''ydı. Bu cephede Ermenilere karşı başarı kazanıldı.',
 '"İsmet Paşa" da ünlü bir cephe komutanıdır. Ama İsmet Paşa Batı Cephesi''nde görev yaptı.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-ksv-sd-010
('2555293f-db6f-541f-887f-8b71a0191921', 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'multiple_choice', 2,
 'Meclis hükümetinin imzaladığı ilk antlaşma hangisidir?',
 '{"options":["Moskova Antlaşması","Ankara Antlaşması","Lozan Antlaşması","Gümrü Antlaşması","Kars Antlaşması"],"correctIndex":3}'::jsonb,
 'İlk antlaşma 1920 yılında imzalanan Gümrü Antlaşması''dır. Bu antlaşma Ermenistan ile yapıldı.',
 '"Moskova Antlaşması" da Meclis döneminde imzalandı. Ama Moskova Antlaşması Gümrü''den sonra yapıldı.',
 array['ekpss_common']::text[], 'simplified', 10, false),
-- ekpss-ksv-sd-011
('cd8151b3-b866-58e9-9786-d3e9d110562b', 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'multiple_choice', 1,
 'Güney Cephesi''ndeki direnişi nedeniyle "Gazi" unvanı verilen şehir hangisidir?',
 '{"options":["Maraş","Urfa","Adana","Mersin","Antep"],"correctIndex":4}'::jsonb,
 'Antep halkı işgale karşı büyük bir direniş gösterdi. Bu nedenle şehre Gazi unvanı verildi.',
 '"Maraş" da direnişiyle ünlü bir şehirdir. Ama Maraş''a verilen unvan Kahraman''dır.',
 array['ekpss_common']::text[], 'simplified', 11, false),
-- ekpss-ksv-sd-012
('54975df4-f457-574c-ac4d-7871d835f650', 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'multiple_choice', 2,
 'Düzenli ordunun Batı Cephesi''ndeki ilk başarısı hangi savaştır?',
 '{"options":["Sakarya Savaşı","Birinci İnönü Savaşı","Büyük Taarruz","Çanakkale Savaşı","Kütahya-Eskişehir Savaşı"],"correctIndex":1}'::jsonb,
 'Düzenli ordu ilk başarısını Birinci İnönü Savaşı''nda kazandı. Bu zafer Meclise güveni artırdı.',
 '"Sakarya Savaşı" da büyük bir zaferdir. Ama Sakarya, İnönü savaşlarından sonra yapıldı.',
 array['ekpss_common']::text[], 'simplified', 12, false),
-- ekpss-ksv-sd-013
('1d3ec9a5-b81f-55b1-b255-a65567fb0861', 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'multiple_choice', 2,
 'Sakarya Zaferi''nden sonra Meclis, Mustafa Kemal''e hangi unvanı verdi?',
 '{"options":["Başöğretmen","Atatürk","Cumhurbaşkanı","Gazi","Başvekil"],"correctIndex":3}'::jsonb,
 'Meclis, Mustafa Kemal''e Gazi unvanını verdi. Ona mareşal rütbesi de verildi.',
 '"Atatürk" Mustafa Kemal''in soyadıdır. Bu soyadı savaştan yıllar sonra, 1934''te verildi.',
 array['ekpss_common']::text[], 'simplified', 13, false),
-- ekpss-ksv-sd-014
('d9da4e38-c6c9-54bf-8393-7814e19a753b', 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'multiple_choice', 1,
 '30 Ağustos günü kazanılan zafer her yıl hangi bayramla kutlanır?',
 '{"options":["Zafer Bayramı","Cumhuriyet Bayramı","Gençlik ve Spor Bayramı","Denizcilik Bayramı","Ulusal Egemenlik Bayramı"],"correctIndex":0}'::jsonb,
 '30 Ağustos günü Zafer Bayramı olarak kutlanır. Bu zafer 1922 yılında kazanıldı.',
 '"Cumhuriyet Bayramı" da ulusal bayramlarımızdandır. Ama Cumhuriyet Bayramı 29 Ekim günüdür.',
 array['ekpss_common']::text[], 'simplified', 14, false),
-- ekpss-ksv-sd-015
('7bd0a89e-e228-578e-8978-e1b9c9eb7577', 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'multiple_choice', 2,
 'Kurtuluş Savaşı''nın silahlı dönemini bitiren ateşkes hangisidir?',
 '{"options":["Mondros Ateşkesi","Erzincan Ateşkesi","Mudanya Ateşkesi","Lozan Antlaşması","Sevr Antlaşması"],"correctIndex":2}'::jsonb,
 'Silahlı mücadele 1922 yılında Mudanya Ateşkesi ile sona erdi. Ardından barış görüşmeleri başladı.',
 '"Mondros Ateşkesi" Birinci Dünya Savaşı sonunda imzalandı. Kurtuluş Savaşı''nı bitiren ateşkes ise Mudanya''dır.',
 array['ekpss_common']::text[], 'simplified', 15, false),
-- ekpss-ksv-sd-016
('e7fcff52-845e-58e6-8dbd-32d59a23c1c5', 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'multiple_choice', 1,
 'Yeni Türk devletinin bağımsızlığını dünyaya kabul ettiren 1923 antlaşması hangisidir?',
 '{"options":["Sevr Antlaşması","Lozan Antlaşması","Gümrü Antlaşması","Moskova Antlaşması","Ankara Antlaşması"],"correctIndex":1}'::jsonb,
 'Lozan Antlaşması 24 Temmuz 1923 günü imzalandı. Bu antlaşma Türkiye''nin bağımsızlığını kabul ettirdi.',
 '"Sevr Antlaşması" Osmanlı hükümetine kabul ettirilmek istenen ağır antlaşmadır. Bağımsızlığı sağlayan antlaşma ise Lozan''dır.',
 array['ekpss_common']::text[], 'simplified', 16, false),
-- ekpss-ksv-sd-017
('603d946b-8f3c-5055-a2be-93c28e1e14b2', 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'multiple_choice', 2,
 'Lozan görüşmelerinde Türk heyetine kim başkanlık etti?',
 '{"options":["Rauf Bey","Fethi Bey","Kazım Karabekir Paşa","Fevzi Paşa","İsmet Paşa"],"correctIndex":4}'::jsonb,
 'Lozan''da Türk heyetinin başkanı İsmet Paşa''ydı. İsmet Paşa o sırada dışişlerinden sorumluydu.',
 '"Rauf Bey" o sırada hükümetin başındaydı. Ama Lozan''a giden heyetin başkanı İsmet Paşa''dır.',
 array['ekpss_common']::text[], 'simplified', 17, false),
-- ekpss-ksv-sd-018
('3e352332-0bf9-5721-a185-ab79d48a21ca', 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'multiple_choice', 1,
 'Osmanlı hükümetinin 1920 yılında imzaladığı çok ağır antlaşma hangisidir?',
 '{"options":["Sevr Antlaşması","Lozan Antlaşması","Gümrü Antlaşması","Kars Antlaşması","Ankara Antlaşması"],"correctIndex":0}'::jsonb,
 'Osmanlı hükümeti 1920 yılında Sevr Antlaşması''nı imzaladı. Türk milleti bu antlaşmayı kabul etmedi.',
 '"Lozan Antlaşması" bağımsızlığımızı sağlayan antlaşmadır. Ağır şartlar taşıyan antlaşma ise Sevr''dir.',
 array['ekpss_common']::text[], 'simplified', 18, false),
-- ekpss-ksv-sd-019
('a08fd62f-e6ac-5690-b0e2-b23a341d3c46', 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'multiple_choice', 1,
 'İstiklal Marşı''nın şairi kimdir?',
 '{"options":["Namık Kemal","Ziya Gökalp","Mehmet Akif Ersoy","Yahya Kemal Beyatlı","Tevfik Fikret"],"correctIndex":2}'::jsonb,
 'İstiklal Marşı''nı Mehmet Akif Ersoy yazdı. Meclis marşı 1921 yılında kabul etti.',
 '"Namık Kemal" de vatan şiirleriyle tanınan bir şairdir. Ama o İstiklal Marşı yazılmadan önce ölmüştür.',
 array['ekpss_common']::text[], 'simplified', 19, false),
-- ekpss-ksv-sd-020
('e2f5dc16-3406-5858-9ae6-5ef022516a7b', 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'multiple_choice', 1,
 'İşgallere karşı halkın kurduğu silahlı direniş birliklerine ne denir?',
 '{"options":["Yeniçeri Ocağı","Hilafet Ordusu","Nizam-ı Cedid","Kuvayımilliye","Redif Birlikleri"],"correctIndex":3}'::jsonb,
 'Halkın kurduğu direniş birliklerine Kuvayımilliye denir. Bu birlikler düzenli ordu kurulana kadar savaştı.',
 '"Hilafet Ordusu" da aynı yıllarda kurulmuştur. Ama o ordu milli mücadeleye karşı kurulmuştur.',
 array['ekpss_common']::text[], 'simplified', 20, false)
on conflict (id) do update set
  lesson = excluded.lesson, topic = excluded.topic, question_type = excluded.question_type,
  difficulty = excluded.difficulty, prompt_text = excluded.prompt_text,
  interaction_data = excluded.interaction_data, explanation = excluded.explanation,
  distractor_trap = excluded.distractor_trap, exam_scopes = excluded.exam_scopes,
  source_variant = excluded.source_variant, order_index = excluded.order_index;

-- >>> 05_vatandaslik_temel_hukuk_kavramlari_sade.sql
insert into public.questions (
  id, lesson, topic, question_type, difficulty,
  prompt_text, interaction_data, explanation, distractor_trap,
  exam_scopes, source_variant, order_index, is_active
) values
-- ekpss-thk-sd-001
('3c0874ee-0354-5c0d-a6ec-8a87f5a2bba7', 'Vatandaşlık', 'Temel Hukuk Kavramları', 'multiple_choice', 1,
 'Türkiye’de en üstün yazılı hukuk kuralı hangisidir?',
 '{"options":["Kanun","Anayasa","Yönetmelik","Genelge","Tüzük"],"correctIndex":1}'::jsonb,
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

-- >>> 06_vatandaslik_yasama_yurutme_ve_yargi_sade.sql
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

-- >>> 07_vatandaslik_idare_hukuku_sade.sql
insert into public.questions (
  id, lesson, topic, question_type, difficulty,
  prompt_text, interaction_data, explanation, distractor_trap,
  exam_scopes, source_variant, order_index, is_active
) values
-- ekpss-idr-sd-001
('deb49fe3-566a-5a28-b216-f3368e5736f1', 'Vatandaşlık', 'İdare Hukuku', 'multiple_choice', 1,
 'Bir ilin en büyük yönetim amiri kimdir?',
 '{"options":["Vali","Kaymakam","Muhtar","Belediye Başkanı","Müdür"],"correctIndex":0}'::jsonb,
 'İlin en büyük yönetim amiri validir. Vali ilde devleti temsil eder.',
 '"Belediye Başkanı" da ilde önemli bir görevlidir. Ama o belediyeyi yönetir, devleti temsil etmez.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-idr-sd-002
('05f37c45-c2b7-5506-9bf1-9bb204532b67', 'Vatandaşlık', 'İdare Hukuku', 'multiple_choice', 1,
 'İlçede devleti temsil eden yönetici kimdir?',
 '{"options":["Vali","Muhtar","Kaymakam","Zabıta","Hakim"],"correctIndex":2}'::jsonb,
 'İlçenin yönetim amiri kaymakamdır. Kaymakam valiye bağlı çalışır.',
 '"Vali" de bir yönetim amiridir. Ama vali ilçenin değil, ilin başındadır.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-idr-sd-003
('fd161565-873c-51fa-8b76-b6783581c99c', 'Vatandaşlık', 'İdare Hukuku', 'multiple_choice', 1,
 'Köy yönetiminin başında kim bulunur?',
 '{"options":["Kaymakam","Muhtar","Vali","Bekçi","İmam"],"correctIndex":1}'::jsonb,
 'Köy yönetiminin başında muhtar bulunur. Muhtarı köyde yaşayan seçmenler seçer.',
 '"Kaymakam" köylerle de ilgilenir. Ama kaymakam köyün değil, ilçenin yöneticisidir.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-idr-sd-004
('f3d5e4a1-67af-53ad-a1b1-0d707df6741f', 'Vatandaşlık', 'İdare Hukuku', 'multiple_choice', 1,
 'Belediye başkanını kim seçer?',
 '{"options":["Vali","Kaymakam","Bakanlar","O yerdeki seçmenler","Meclis Başkanı"],"correctIndex":3}'::jsonb,
 'Belediye başkanını o yerdeki seçmenler seçer. Seçim yerel seçimlerde yapılır.',
 '"Vali" ilde yetkili bir yöneticidir. Ama belediye başkanını vali değil, seçmenler belirler.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-idr-sd-005
('f1ffd1c3-71dc-53ea-81a1-3a56c5c98ce9', 'Vatandaşlık', 'İdare Hukuku', 'multiple_choice', 1,
 'Yerel seçimler Anayasaya göre kaç yılda bir yapılır?',
 '{"options":["4","6","3","7","5"],"correctIndex":4}'::jsonb,
 'Yerel seçimler beş yılda bir yapılır. Belediye başkanları ve muhtarlar seçilir.',
 '"4" yıl bazı eski seçim dönemlerini akla getirir. Yerel seçimler için süre beş yıldır.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-idr-sd-006
('c645b9d5-d498-5e55-afbe-f0b02853f156', 'Vatandaşlık', 'İdare Hukuku', 'multiple_choice', 2,
 'Türkiye’de valiler kim tarafından atanır?',
 '{"options":["Halk","Cumhurbaşkanı","Kaymakam","Belediye Meclisi","Yargıtay"],"correctIndex":1}'::jsonb,
 'Valileri Cumhurbaşkanı atar. Vali, halkın oyuyla seçilerek göreve gelmez.',
 '"Halk" belediye başkanını ve muhtarı seçer. Vali ise atama ile göreve gelir.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-idr-sd-007
('d900143a-ffaa-520a-9319-01437077ee34', 'Vatandaşlık', 'İdare Hukuku', 'multiple_choice', 2,
 'Aşağıdakilerden hangisi bir yerel yönetim kuruluşudur?',
 '{"options":["Bakanlık","Valilik","Kaymakamlık","Büyükelçilik","Belediye"],"correctIndex":4}'::jsonb,
 'Belediye bir yerel yönetim kuruluşudur. Organlarını yöre halkı seçer.',
 '"Valilik" ilde bulunan bir kurumdur. Ama valilik merkezi yönetimin taşradaki birimidir.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-idr-sd-008
('3b72c8e4-e9e7-55ff-b526-13b7935f5838', 'Vatandaşlık', 'İdare Hukuku', 'multiple_choice', 2,
 'Yönetimin işlemlerine karşı açılan davaya genellikle hangi mahkeme bakar?',
 '{"options":["İdare mahkemesi","Aile mahkemesi","İş mahkemesi","Ceza mahkemesi","Ticaret mahkemesi"],"correctIndex":0}'::jsonb,
 'Yönetimin işlemlerine karşı idare mahkemesine gidilir. Böylece yönetim yargıyla denetlenir.',
 '"Ceza mahkemesi" de devletle ilgili bir mahkeme gibi görünür. Ama ceza mahkemesi suçlara bakar.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-idr-sd-009
('e699ded5-1c41-58ed-a471-b162cae92960', 'Vatandaşlık', 'İdare Hukuku', 'multiple_choice', 2,
 'Vatandaşların yönetimle ilgili şikayetlerini inceleyen, Meclise bağlı kurum hangisidir?',
 '{"options":["Sayıştay","Merkez Bankası","Diyanet İşleri","Kamu Denetçiliği Kurumu","Kızılay"],"correctIndex":3}'::jsonb,
 'Bu işi Kamu Denetçiliği Kurumu yapar. Kuruma ombudsmanlık da denir.',
 '"Sayıştay" da Meclis adına çalışan bir kurumdur. Ama Sayıştay kamu hesaplarını denetler.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-idr-sd-010
('33025ecd-dc21-5c53-96d9-605039f1d9fd', 'Vatandaşlık', 'İdare Hukuku', 'multiple_choice', 1,
 'Mahalle yönetiminde halkın seçtiği görevli kimdir?',
 '{"options":["Vali","Kaymakam","Muhtar","Müftü","Savcı"],"correctIndex":2}'::jsonb,
 'Mahallede halkın seçtiği görevli muhtardır. Muhtar bazı belge işlerinde yardımcı olur.',
 '"Kaymakam" mahallelerin bağlı olduğu ilçeyi yönetir. Ama kaymakamı mahalle halkı seçmez.',
 array['ekpss_common']::text[], 'simplified', 10, false)
on conflict (id) do update set
  lesson = excluded.lesson, topic = excluded.topic, question_type = excluded.question_type,
  difficulty = excluded.difficulty, prompt_text = excluded.prompt_text,
  interaction_data = excluded.interaction_data, explanation = excluded.explanation,
  distractor_trap = excluded.distractor_trap, exam_scopes = excluded.exam_scopes,
  source_variant = excluded.source_variant, order_index = excluded.order_index;

-- >>> 08_cografya_yer_sekilleri_ve_iklim_sade.sql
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

-- >>> 09_cografya_nufus_ve_yerlesme_sade.sql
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

-- >>> 10_cografya_tarim_ve_hayvancilik_sade.sql
insert into public.questions (
  id, lesson, topic, question_type, difficulty,
  prompt_text, interaction_data, explanation, distractor_trap,
  exam_scopes, source_variant, order_index, is_active
) values
-- ekpss-thy-sd-001
('0edc6bcd-9f64-5759-b31e-9ecfdc677277', 'Coğrafya', 'Türkiye''de Tarım ve Hayvancılık', 'multiple_choice', 1,
 'Türkiye’de çay en çok hangi ilde üretilir?',
 '{"options":["Adana","Rize","Konya","Malatya","Aydın"],"correctIndex":1}'::jsonb,
 'Çay en çok Rize’de üretilir. Bol yağış ve ılık hava çaya uygundur.',
 '"Adana" önemli bir tarım ilidir. Ama Adana’nın iklimi çay için uygun sayılmaz.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-thy-sd-002
('eb1004f9-5399-5b8d-b481-39d608a3b29e', 'Coğrafya', 'Türkiye''de Tarım ve Hayvancılık', 'multiple_choice', 1,
 'Türkiye’de fındık en çok hangi kıyılarda yetiştirilir?',
 '{"options":["Akdeniz kıyıları","Ege kıyıları","Marmara adaları","Van Gölü kıyıları","Karadeniz kıyıları"],"correctIndex":4}'::jsonb,
 'Fındık en çok Karadeniz kıyılarında yetiştirilir. Ordu ve Giresun fındığıyla ünlüdür.',
 '"Ege kıyıları" meyve ve zeytinle tanınır. Fındık için en uygun yer Karadeniz’dir.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-thy-sd-003
('c538efdc-da8e-5546-be74-c0ec75c00d83', 'Coğrafya', 'Türkiye''de Tarım ve Hayvancılık', 'multiple_choice', 2,
 'Türkiye’de en çok pamuk üreten il hangisidir?',
 '{"options":["Rize","Erzurum","Sinop","Şanlıurfa","Kastamonu"],"correctIndex":3}'::jsonb,
 'En çok pamuk Şanlıurfa’da üretilir. Sulama arttıkça pamuk üretimi de artmıştır.',
 '"Erzurum" büyük bir tarım ve hayvancılık ilidir. Ama soğuk iklimi pamuğa uygun değildir.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-thy-sd-004
('97e29ab1-85b9-502f-af27-123f999606a3', 'Coğrafya', 'Türkiye''de Tarım ve Hayvancılık', 'multiple_choice', 1,
 'Geniş tahıl alanlarıyla "tahıl ambarı" diye anılan ilimiz hangisidir?',
 '{"options":["Rize","Muğla","Konya","Artvin","Yalova"],"correctIndex":2}'::jsonb,
 'Konya geniş buğday alanlarıyla tanınır. Bu yüzden tahıl ambarı diye anılır.',
 '"Muğla" da tarım yapılan bir ilimizdir. Ama Muğla’nın arazisi geniş tahıl tarımına daha az uygundur.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-thy-sd-005
('0cea67bf-649d-5265-9a13-111420d44778', 'Coğrafya', 'Türkiye''de Tarım ve Hayvancılık', 'multiple_choice', 1,
 'Akdeniz kıyısında yetişen ve soğuğu sevmeyen meyve hangisidir?',
 '{"options":["Muz","Elma","Vişne","Ayva","Armut"],"correctIndex":0}'::jsonb,
 'Muz sıcak iklim ister ve soğuktan zarar görür. Mersin’in Anamur ilçesi muzla ünlüdür.',
 '"Elma" çok yetiştirilen bir meyvedir. Ama elma soğuk geçen yerlerde de yetişir.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-thy-sd-006
('910a372e-537e-5fe9-8ba1-0ac56152180b', 'Coğrafya', 'Türkiye''de Tarım ve Hayvancılık', 'multiple_choice', 1,
 'Bozkır alanlarda en yaygın beslenen hayvan hangisidir?',
 '{"options":["Manda","Deve","Ren geyiği","Koyun","At"],"correctIndex":3}'::jsonb,
 'Bozkırlarda en çok koyun beslenir. Koyun kısa otlardan iyi yararlanır.',
 '"Manda" da beslenen bir hayvandır. Ama manda sulak yerleri daha çok sever.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-thy-sd-007
('c00eef03-3617-5e32-8eed-c927472953eb', 'Coğrafya', 'Türkiye''de Tarım ve Hayvancılık', 'multiple_choice', 2,
 'Gür çayırlarda büyükbaş hayvancılığın yaygın olduğu yer neresidir?',
 '{"options":["Erzurum ve Kars çevresi","Şanlıurfa çevresi","Antalya kıyıları","Konya Ovası","Gediz Ovası"],"correctIndex":0}'::jsonb,
 'Erzurum ve Kars çevresinde yaz yağışları gür çayır oluşturur. Burada büyükbaş hayvancılık yaygındır.',
 '"Konya Ovası" hayvancılık da yapılan bir yerdir. Ama kurak otlaklarında daha çok koyun beslenir.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-thy-sd-008
('07524386-eff0-5839-958c-9f266e5d8352', 'Coğrafya', 'Türkiye''de Tarım ve Hayvancılık', 'multiple_choice', 1,
 'Güneydoğu Anadolu’da tarımda sulamayı artıran büyük proje hangisidir?',
 '{"options":["Marmaray","TOKİ","Yeşilay","TÜBİTAK","GAP"],"correctIndex":4}'::jsonb,
 'Bu proje Güneydoğu Anadolu Projesi, yani GAP’tır. Proje ile sulanan alanlar artmıştır.',
 '"Marmaray" da büyük bir projedir. Ama Marmaray İstanbul’da bir ulaşım projesidir.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-thy-sd-009
('6e6a779e-354e-5c97-a5f5-77b5cdab2464', 'Coğrafya', 'Türkiye''de Tarım ve Hayvancılık', 'multiple_choice', 1,
 'Toprağın dinlenmesi için bir süre ekilmeden bırakılmasına ne denir?',
 '{"options":["Gübreleme","Sulama","Nadas","Hasat","İlaçlama"],"correctIndex":2}'::jsonb,
 'Toprağı dinlenmeye bırakmaya nadas denir. Kurak yerlerde bu yönteme başvurulur.',
 '"Hasat" da tarımla ilgili bir sözcüktür. Ama hasat, olgunlaşan ürünün toplanmasıdır.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-thy-sd-010
('d45af33f-a237-5024-9859-2ba5f83d92cb', 'Coğrafya', 'Türkiye''de Tarım ve Hayvancılık', 'multiple_choice', 1,
 'Zeytin ağacı en çok hangi iklimin görüldüğü yerlerde yetişir?',
 '{"options":["Sert karasal iklim","Akdeniz iklimi","Kutup iklimi","Yüksek dağ iklimi","Çöl iklimi"],"correctIndex":1}'::jsonb,
 'Zeytin en çok Akdeniz ikliminde yetişir. Ege ve Akdeniz kıyıları zeytinle ünlüdür.',
 '"Sert karasal iklim" kışları çok soğuk geçer. Zeytin ağacı bu soğuktan zarar görür.',
 array['ekpss_common']::text[], 'simplified', 10, false)
on conflict (id) do update set
  lesson = excluded.lesson, topic = excluded.topic, question_type = excluded.question_type,
  difficulty = excluded.difficulty, prompt_text = excluded.prompt_text,
  interaction_data = excluded.interaction_data, explanation = excluded.explanation,
  distractor_trap = excluded.distractor_trap, exam_scopes = excluded.exam_scopes,
  source_variant = excluded.source_variant, order_index = excluded.order_index;

-- >>> 11_guncel_unesco_miras_listesi_sade.sql
insert into public.questions (
  id, lesson, topic, question_type, difficulty,
  prompt_text, interaction_data, explanation, distractor_trap,
  exam_scopes, source_variant, order_index, is_active
) values
-- ekpss-unm-sd-001
('c17da124-b3c3-5cfb-9e77-c0f67e7be07d', 'Güncel Bilgiler', 'UNESCO Miras Listesi', 'multiple_choice', 1,
 'Göbeklitepe hangi ilimizdedir?',
 '{"options":["Diyarbakır","Mardin","Şanlıurfa","Gaziantep","Adıyaman"],"correctIndex":2}'::jsonb,
 'Göbeklitepe Şanlıurfa’dadır. Burada çok eski dikili taşlar bulunur.',
 '"Adıyaman" ünlü Nemrut Dağı ile tanınır. Göbeklitepe ise Şanlıurfa’dadır.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-unm-sd-002
('13cc82fe-8a8c-545c-aace-819ee389be5b', 'Güncel Bilgiler', 'UNESCO Miras Listesi', 'multiple_choice', 1,
 'Beyaz travertenleriyle ünlü Pamukkale hangi ilimizdedir?',
 '{"options":["Aydın","Muğla","Burdur","Denizli","Uşak"],"correctIndex":3}'::jsonb,
 'Pamukkale Denizli ilindedir. Yanında Hierapolis antik kenti bulunur.',
 '"Aydın" Denizli’ye komşu bir ildir. Pamukkale ise Denizli sınırları içindedir.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-unm-sd-003
('7d174f9f-5158-56cf-9d21-e1809b656a08', 'Güncel Bilgiler', 'UNESCO Miras Listesi', 'multiple_choice', 1,
 'Peribacalarıyla ünlü Göreme hangi ilimizdedir?',
 '{"options":["Kayseri","Nevşehir","Niğde","Aksaray","Kırşehir"],"correctIndex":1}'::jsonb,
 'Göreme Nevşehir ilindedir. Bölge Kapadokya adıyla da bilinir.',
 '"Kayseri" de Kapadokya’ya yakın bir ildir. Ama Göreme Nevşehir’e bağlıdır.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-unm-sd-004
('8e75a6aa-e776-58f8-be0c-c8e223fd9032', 'Güncel Bilgiler', 'UNESCO Miras Listesi', 'multiple_choice', 1,
 'Dev taş heykelleriyle ünlü Nemrut Dağı UNESCO alanı hangi ilimizdedir?',
 '{"options":["Adıyaman","Bitlis","Malatya","Elazığ","Siirt"],"correctIndex":0}'::jsonb,
 'Bu alan Adıyaman ilindedir. Heykeller Kommagene Krallığı döneminden kalmıştır.',
 '"Bitlis" ilinde de Nemrut adlı bir dağ vardır. Heykelli Nemrut Dağı ise Adıyaman’dadır.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-unm-sd-005
('f8c699c6-640c-51d5-b1ee-cdac2163896b', 'Güncel Bilgiler', 'UNESCO Miras Listesi', 'multiple_choice', 1,
 'Tarihi evleriyle UNESCO listesinde yer alan Safranbolu hangi ildedir?',
 '{"options":["Kastamonu","Bartın","Bolu","Zonguldak","Karabük"],"correctIndex":4}'::jsonb,
 'Safranbolu Karabük iline bağlıdır. İlçe eski Türk evleriyle ünlüdür.',
 '"Kastamonu" da tarihi evleriyle bilinir. Ama Safranbolu Karabük’ün ilçesidir.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-unm-sd-006
('78f92f0a-4d6d-5854-98a0-9515744bff6b', 'Güncel Bilgiler', 'UNESCO Miras Listesi', 'multiple_choice', 1,
 'UNESCO listesindeki Selimiye Camii hangi ilimizdedir?',
 '{"options":["İstanbul","Edirne","Bursa","Konya","Kırklareli"],"correctIndex":1}'::jsonb,
 'Selimiye Camii Edirne şehrindedir. Bu ünlü camiyi Mimar Sinan yapmıştır.',
 '"İstanbul" Mimar Sinan’ın birçok eserini barındırır. Selimiye Camii ise Edirne’dedir.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-unm-sd-007
('aef723a8-5b6e-5222-8c49-8700db2aa3e2', 'Güncel Bilgiler', 'UNESCO Miras Listesi', 'multiple_choice', 1,
 'Efes antik kenti hangi ilimizdedir?',
 '{"options":["Manisa","Muğla","İzmir","Balıkesir","Antalya"],"correctIndex":2}'::jsonb,
 'Efes antik kenti İzmir’in Selçuk ilçesindedir. Celsus Kütüphanesi burada bulunur.',
 '"Antalya" da çok sayıda antik kente sahiptir. Efes ise İzmir’dedir.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-unm-sd-008
('0348c0db-5030-5c7a-bec4-f35e508d61fb', 'Güncel Bilgiler', 'UNESCO Miras Listesi', 'multiple_choice', 1,
 'Truva antik kenti hangi ilimizdedir?',
 '{"options":["Balıkesir","Tekirdağ","İzmir","Yalova","Çanakkale"],"correctIndex":4}'::jsonb,
 'Truva antik kenti Çanakkale’dedir. Kent tahta at öyküsüyle tanınır.',
 '"Balıkesir" Çanakkale’ye komşu bir ildir. Truva ise Çanakkale sınırlarındadır.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-unm-sd-009
('e37e483d-dc6d-5af5-a70d-122eba9bb837', 'Güncel Bilgiler', 'UNESCO Miras Listesi', 'multiple_choice', 2,
 'Hititlerin başkenti Hattuşa hangi ilimizdedir?',
 '{"options":["Çorum","Ankara","Yozgat","Amasya","Tokat"],"correctIndex":0}'::jsonb,
 'Hattuşa antik kenti Çorum ilindedir. Burası eskiden Hititlerin başkentiydi.',
 '"Ankara" ilinde de Hitit eserleri sergilenir. Hattuşa kentinin yeri ise Çorum’dur.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-unm-sd-010
('8e76b0f7-f49b-5153-840b-3dbb95a49438', 'Güncel Bilgiler', 'UNESCO Miras Listesi', 'multiple_choice', 2,
 'UNESCO listesindeki Ani antik kenti hangi ilimizdedir?',
 '{"options":["Ardahan","Iğdır","Erzurum","Kars","Ağrı"],"correctIndex":3}'::jsonb,
 'Ani antik kenti Kars ilindedir. Kent eski ticaret yolları üzerindeydi.',
 '"Erzurum" tarihi eserleri bol bir ildir. Ani ise Kars’ın sınır bölgesindedir.',
 array['ekpss_common']::text[], 'simplified', 10, false)
on conflict (id) do update set
  lesson = excluded.lesson, topic = excluded.topic, question_type = excluded.question_type,
  difficulty = excluded.difficulty, prompt_text = excluded.prompt_text,
  interaction_data = excluded.interaction_data, explanation = excluded.explanation,
  distractor_trap = excluded.distractor_trap, exam_scopes = excluded.exam_scopes,
  source_variant = excluded.source_variant, order_index = excluded.order_index;

-- >>> 12_guncel_onemli_gunler_ve_zirveler_sade.sql
insert into public.questions (
  id, lesson, topic, question_type, difficulty,
  prompt_text, interaction_data, explanation, distractor_trap,
  exam_scopes, source_variant, order_index, is_active
) values
-- ekpss-ogz-sd-001
('c552c479-fcdf-5e37-8b6e-5c826033b6fc', 'Güncel Bilgiler', 'Önemli Günler ve Zirveler', 'multiple_choice', 1,
 'Dünya Engelliler Günü hangi tarihtedir?',
 '{"options":["3 Aralık","10 Aralık","8 Mart","5 Haziran","7 Nisan"],"correctIndex":0}'::jsonb,
 'Dünya Engelliler Günü 3 Aralık’tır. Bu günde engelli haklarına dikkat çekilir.',
 '"10 Aralık" İnsan Hakları Günü’dür. Engelliler Günü ise bir hafta önce, 3 Aralık’tadır.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-ogz-sd-002
('369043fa-62dd-5218-b82f-b4a1e16a7f52', 'Güncel Bilgiler', 'Önemli Günler ve Zirveler', 'multiple_choice', 1,
 'Dünya Çevre Günü hangi tarihtedir?',
 '{"options":["22 Mart","7 Nisan","1 Mayıs","4 Ekim","5 Haziran"],"correctIndex":4}'::jsonb,
 'Dünya Çevre Günü 5 Haziran’dır. Bu günde çevreyi koruma konusu öne çıkar.',
 '"22 Mart" Dünya Su Günü’dür. Çevre Günü ise 5 Haziran’da kutlanır.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-ogz-sd-003
('315ae170-9358-5569-9bc8-067d161ac54e', 'Güncel Bilgiler', 'Önemli Günler ve Zirveler', 'multiple_choice', 1,
 'Dünya Kadınlar Günü hangi tarihtedir?',
 '{"options":["8 Mayıs","18 Mart","8 Mart","25 Kasım","5 Aralık"],"correctIndex":2}'::jsonb,
 'Dünya Kadınlar Günü 8 Mart’tır. Bu günde kadın hakları gündeme gelir.',
 '"5 Aralık" Türk kadınına milletvekili seçme hakkının verildiği gündür. Dünya Kadınlar Günü ise 8 Mart’tır.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-ogz-sd-004
('532c544b-e126-5675-9b24-58bdffcf9cc9', 'Güncel Bilgiler', 'Önemli Günler ve Zirveler', 'multiple_choice', 1,
 'Türkiye’de Öğretmenler Günü hangi tarihte kutlanır?',
 '{"options":["10 Kasım","24 Kasım","23 Nisan","5 Ekim","19 Mayıs"],"correctIndex":1}'::jsonb,
 'Öğretmenler Günü 24 Kasım’da kutlanır. Bu tarih Atatürk’ün başöğretmenliğiyle ilgilidir.',
 '"10 Kasım" Atatürk’ü andığımız gündür. Öğretmenler Günü ise 24 Kasım’dır.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-ogz-sd-005
('bcc0b348-8daf-538c-8c3e-5dc7925a08e1', 'Güncel Bilgiler', 'Önemli Günler ve Zirveler', 'multiple_choice', 2,
 'Dünya Sağlık Günü hangi tarihtedir?',
 '{"options":["14 Mart","1 Aralık","14 Kasım","7 Nisan","31 Mayıs"],"correctIndex":3}'::jsonb,
 'Dünya Sağlık Günü 7 Nisan’dır. Bu tarih Dünya Sağlık Örgütü’nün kuruluşuyla ilgilidir.',
 '"14 Mart" Türkiye’de Tıp Bayramı’dır. Dünya Sağlık Günü ise 7 Nisan’dadır.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-ogz-sd-006
('3bb1d478-9715-59dd-8f6a-7de7070ca0bf', 'Güncel Bilgiler', 'Önemli Günler ve Zirveler', 'multiple_choice', 1,
 'İnsan Hakları Günü hangi tarihtedir?',
 '{"options":["3 Aralık","20 Kasım","10 Aralık","1 Eylül","24 Ekim"],"correctIndex":2}'::jsonb,
 'İnsan Hakları Günü 10 Aralık’tır. İnsan Hakları Evrensel Beyannamesi bu gün kabul edildi.',
 '"20 Kasım" Dünya Çocuk Hakları Günü’dür. İnsan Hakları Günü ise 10 Aralık’tır.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-ogz-sd-007
('21693192-c474-588a-a78f-be880316c317', 'Güncel Bilgiler', 'Önemli Günler ve Zirveler', 'multiple_choice', 2,
 'İstiklal Marşı’nın kabulü her yıl hangi tarihte anılır?',
 '{"options":["18 Mart","12 Mart","23 Nisan","29 Ekim","30 Ağustos"],"correctIndex":1}'::jsonb,
 'İstiklal Marşı 12 Mart 1921 günü kabul edildi. Bu günde Mehmet Akif Ersoy da anılır.',
 '"18 Mart" Çanakkale Zaferi’nin anıldığı gündür. Marşın kabulü ise 12 Mart’ta anılır.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-ogz-sd-008
('eec86569-7fac-5ef2-8233-125a0e72ecb9', 'Güncel Bilgiler', 'Önemli Günler ve Zirveler', 'multiple_choice', 1,
 'Çanakkale Deniz Zaferi hangi tarihte anılır?',
 '{"options":["12 Mart","25 Nisan","26 Ağustos","18 Mart","9 Eylül"],"correctIndex":3}'::jsonb,
 'Çanakkale Deniz Zaferi 18 Mart günü anılır. Zafer 1915 yılında kazanılmıştır.',
 '"26 Ağustos" Büyük Taarruz’un başladığı gündür. Çanakkale Deniz Zaferi ise 18 Mart’tadır.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-ogz-sd-009
('7cb5ae87-b3cf-5fe7-96e9-7de2b022a713', 'Güncel Bilgiler', 'Önemli Günler ve Zirveler', 'multiple_choice', 1,
 'Demokrasi ve Milli Birlik Günü hangi tarihte anılır?',
 '{"options":["30 Ağustos","19 Mayıs","1 Mayıs","23 Temmuz","15 Temmuz"],"correctIndex":4}'::jsonb,
 'Demokrasi ve Milli Birlik Günü 15 Temmuz’dur. 2016 yılındaki darbe girişimine direniş anılır.',
 '"30 Ağustos" Zafer Bayramı’dır. Demokrasi ve Milli Birlik Günü ise 15 Temmuz’dur.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-ogz-sd-010
('66e7c5a8-aa9c-5de2-bba3-bc5c74b55d40', 'Güncel Bilgiler', 'Önemli Günler ve Zirveler', 'multiple_choice', 2,
 'Dünya Su Günü hangi tarihtedir?',
 '{"options":["22 Mart","5 Haziran","21 Mart","22 Nisan","16 Ekim"],"correctIndex":0}'::jsonb,
 'Dünya Su Günü 22 Mart’tır. Bu günde suyu korumanın önemi anlatılır.',
 '"22 Nisan" Dünya Günü olarak bilinir. Dünya Su Günü ise 22 Mart’tadır.',
 array['ekpss_common']::text[], 'simplified', 10, false)
on conflict (id) do update set
  lesson = excluded.lesson, topic = excluded.topic, question_type = excluded.question_type,
  difficulty = excluded.difficulty, prompt_text = excluded.prompt_text,
  interaction_data = excluded.interaction_data, explanation = excluded.explanation,
  distractor_trap = excluded.distractor_trap, exam_scopes = excluded.exam_scopes,
  source_variant = excluded.source_variant, order_index = excluded.order_index;

-- >>> 13_guncel_kultur_sanat_ve_edebiyat_sade.sql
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

-- >>> 14_turkce_sozcukte_anlam_sade.sql
insert into public.questions (
  id, lesson, topic, question_type, difficulty,
  prompt_text, interaction_data, explanation, distractor_trap,
  exam_scopes, source_variant, order_index, is_active
) values
-- ekpss-sza-sd-001
('ae660841-eea6-542c-9420-dd0d12463d6b', 'Türkçe', 'Sözcükte Anlam', 'multiple_choice', 1,
 '“Yaşlı adam parkta dinleniyor.” cümlesinde “yaşlı” yerine hangisi gelebilir?',
 '{"options":["Genç","İhtiyar","Hasta","Yorgun","Küçük"],"correctIndex":1}'::jsonb,
 '“İhtiyar” sözcüğü “yaşlı” ile aynı anlama gelir. Bunlar eş anlamlı sözcüklerdir.',
 '"Yorgun" sözcüğü dinlenen biri için akla gelebilir. Ama yorgun, yaşlı anlamına gelmez.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-sza-sd-002
('fbdc8a60-9835-55d5-8449-fef63929a097', 'Türkçe', 'Sözcükte Anlam', 'multiple_choice', 1,
 '“Doktor beni dikkatle muayene etti.” cümlesinde “doktor” yerine hangisi gelir?',
 '{"options":["Hemşire","Eczacı","Öğretmen","Hekim","Hasta"],"correctIndex":3}'::jsonb,
 '“Hekim” ile “doktor” aynı mesleği anlatır. Bu iki sözcük eş anlamlıdır.',
 '"Hemşire" de sağlık alanında çalışır. Ama hemşire ile doktor farklı mesleklerdir.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-sza-sd-003
('4ea608d1-8f98-578b-b2bd-89a538a9b44b', 'Türkçe', 'Sözcükte Anlam', 'multiple_choice', 1,
 '“Annemin yaptığı börek çok lezzetli.” cümlesinde “lezzetli” sözcüğünün eş anlamlısı hangisidir?',
 '{"options":["Leziz","Sıcak","Taze","Büyük","Yağlı"],"correctIndex":0}'::jsonb,
 '“Leziz” sözcüğü tadı güzel demektir. Bu yüzden lezzetli ile eş anlamlıdır.',
 '"Taze" de yiyecekler için güzel bir özelliktir. Ama taze, yeni yapılmış demektir.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-sza-sd-004
('a6b6555a-48e5-50e7-9ae6-0af52b1f9118', 'Türkçe', 'Sözcükte Anlam', 'multiple_choice', 1,
 '“Odanın kapısı açık kalmış.” cümlesindeki “açık” sözcüğünün karşıtı hangisidir?',
 '{"options":["Aydınlık","Geniş","Boş","Temiz","Kapalı"],"correctIndex":4}'::jsonb,
 'Açık olan bir kapının karşıtı kapalı kapıdır. Bunlar zıt anlamlı sözcüklerdir.',
 '"Aydınlık" açık renkleri akla getirebilir. Ama kapı için açığın karşıtı kapalıdır.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-sza-sd-005
('82cb939c-d2dd-51aa-90d7-d2f9ae816a01', 'Türkçe', 'Sözcükte Anlam', 'multiple_choice', 1,
 '“Okul çantam bugün çok ağır.” cümlesinde “ağır” sözcüğünün zıt anlamlısı hangisidir?',
 '{"options":["Büyük","Dolu","Hafif","Yavaş","Eski"],"correctIndex":2}'::jsonb,
 'Ağırlığı az olan şeye hafif denir. Hafif, ağır sözcüğünün zıddıdır.',
 '"Yavaş" sözcüğü ağır hareket eden biri için kullanılır. Çantanın ağırlığında ise zıt sözcük hafiftir.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-sza-sd-006
('64ca672b-2b55-557a-95e9-8e7e94c2fa36', 'Türkçe', 'Sözcükte Anlam', 'multiple_choice', 1,
 '“Dayım çok cömert bir insandır.” cümlesinde “cömert” sözcüğünün zıddı hangisidir?',
 '{"options":["Neşeli","Çalışkan","Cimri","Sakin","Dürüst"],"correctIndex":2}'::jsonb,
 'Cömert kişi paylaşmayı sever. Paylaşmaktan kaçınan kişiye ise cimri denir.',
 '"Dürüst" de insanlar için kullanılan bir özelliktir. Ama dürüstlüğün cömertlikle zıtlığı bulunmaz.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-sza-sd-007
('0cf9f77a-6c38-5491-93db-a62e36231263', 'Türkçe', 'Sözcükte Anlam', 'multiple_choice', 1,
 'Hangi cümlede “yüz” sözcüğü sayı anlamında kullanılmıştır?',
 '{"options":["Kitap yüz sayfa.","Yüzünü güzelce yıka.","Denizde biraz yüz.","Yüzü hemen kızardı.","Gölde yüz istersen."],"correctIndex":0}'::jsonb,
 '“Kitap yüz sayfa” cümlesinde sayfa sayısı söylenir. Burada yüz bir sayıdır.',
 '"Yüzünü güzelce yıka." cümlesinde aynı sözcük geçer. Orada yüz, vücudun bir bölümüdür.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-sza-sd-008
('857e2f92-96a6-53dc-8433-3b895eb823bc', 'Türkçe', 'Sözcükte Anlam', 'multiple_choice', 1,
 'Hangi cümlede “gül” sözcüğü bir çiçeği anlatır?',
 '{"options":["Bana bakıp gül.","Fotoğrafta biraz gül.","Şakama sen de gül.","Mutluysan hemen gül.","Bahçede gül açtı."],"correctIndex":4}'::jsonb,
 'Bahçede açan gül bir çiçektir. Diğer cümlelerde gülmek eylemi anlatılır.',
 '"Bana bakıp gül." cümlesinde de aynı sesler vardır. Orada ise gülmek isteniyor.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-sza-sd-009
('b2d8cb3a-4f71-572a-ac8a-f15a6247d52d', 'Türkçe', 'Sözcükte Anlam', 'multiple_choice', 2,
 'Hangi cümlede “sıcak” sözcüğü mecaz anlamda kullanılmıştır?',
 '{"options":["Çorba henüz sıcak.","Bize çok sıcak davrandı.","Sıcak süt içtim.","Hava bugün sıcak.","Fırın hâlâ sıcak."],"correctIndex":1}'::jsonb,
 'İnsanın sıcak davranması içten ve samimi olmasıdır. Burada ısı anlatılmaz.',
 '"Sıcak süt içtim." cümlesinde sütün ısısı anlatılır. Bu, sözcüğün gerçek anlamıdır.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-sza-sd-010
('7e1b573e-37a8-5439-b3c5-69eb8198b6e0', 'Türkçe', 'Sözcükte Anlam', 'multiple_choice', 2,
 'Hangi cümlede “ağır” sözcüğü gerçek anlamıyla kullanılmıştır?',
 '{"options":["Sözleri çok ağırdı.","Ağır bir suçlama yaptı.","Ağır başlı biridir.","Bu koli çok ağır.","Ağır sözler söyledi."],"correctIndex":3}'::jsonb,
 'Kolinin ağır olması tartıda çok gelmesidir. Bu, sözcüğün gerçek anlamıdır.',
 '"Sözleri çok ağırdı." cümlesinde kırıcı sözler anlatılır. Orada ağır mecaz anlamdadır.',
 array['ekpss_common']::text[], 'simplified', 10, false),
-- ekpss-sza-sd-011
('36169923-e647-5bb6-8e4f-1d77f139ebd0', 'Türkçe', 'Sözcükte Anlam', 'multiple_choice', 1,
 '“Haberi duyunca ağzı kulaklarına vardı.” cümlesindeki kişi nasıl hissediyor?',
 '{"options":["Çok korkmuş","Çok yorgun","Çok kızgın","Çok mutlu","Çok üşümüş"],"correctIndex":3}'::jsonb,
 '“Ağzı kulaklarına varmak” çok sevinmek demektir. Kişinin yüzü gülmekten genişler.',
 '"Çok korkmuş" kişi için farklı deyimler kullanılır. Bu deyim büyük bir sevinci anlatır.',
 array['ekpss_common']::text[], 'simplified', 11, false),
-- ekpss-sza-sd-012
('a662804a-cb50-53f8-b9d4-667782153407', 'Türkçe', 'Sözcükte Anlam', 'multiple_choice', 2,
 '“Karşısındaki manzarayı görünce gözlerine inanamadı.” cümlesi hangi duyguyu anlatır?',
 '{"options":["Sıkılma","Şaşkınlık","Özlem","Utanma","Kıskançlık"],"correctIndex":1}'::jsonb,
 'Gözlerine inanamayan kişi çok şaşırmıştır. Gördüğü şeyi beklemiyordur.',
 '"Özlem" bir kişiyi veya yeri aramaktır. Bu deyim ise beklenmedik bir şeye şaşırmayı anlatır.',
 array['ekpss_common']::text[], 'simplified', 12, false),
-- ekpss-sza-sd-013
('f1988c99-9bbf-5592-beeb-02dee736b46a', 'Türkçe', 'Sözcükte Anlam', 'multiple_choice', 1,
 '“Eli açık” deyimi nasıl bir insanı anlatır?',
 '{"options":["Tembel","Sakar","Meraklı","Utangaç","Cömert"],"correctIndex":4}'::jsonb,
 'Eli açık kişi, sahip olduklarını başkalarıyla paylaşır. Yani cömert bir insandır.',
 '"Sakar" kişi elindekileri sık sık düşürür. Eli açık deyimi ise paylaşmayı anlatır.',
 array['ekpss_common']::text[], 'simplified', 13, false),
-- ekpss-sza-sd-014
('13944cca-c940-5d66-883b-6edc0d8f805e', 'Türkçe', 'Sözcükte Anlam', 'multiple_choice', 2,
 '“Kulak kesilmek” deyiminin anlamı hangisidir?',
 '{"options":["Dikkatle dinlemek","Kulağı ağrımak","Duymazdan gelmek","Yüksek sesle konuşmak","Sır saklamak"],"correctIndex":0}'::jsonb,
 'Kulak kesilen kişi bütün dikkatini sese verir. Her sözü duymaya çalışır.',
 '"Duymazdan gelmek" bu deyimin tam tersine yakındır. Kulak kesilmek dikkatle dinlemektir.',
 array['ekpss_common']::text[], 'simplified', 14, false),
-- ekpss-sza-sd-015
('ff5fa40d-e18d-58c4-8216-f21213513429', 'Türkçe', 'Sözcükte Anlam', 'multiple_choice', 2,
 '“Burnu havada” deyimi hangi özelliği anlatır?',
 '{"options":["Hasta olmayı","Merhametli olmayı","Kibirli olmayı","Çalışkan olmayı","Korkak olmayı"],"correctIndex":2}'::jsonb,
 'Burnu havada kişi kendini herkesten üstün görür. Bu davranışa kibir denir.',
 '"Hasta olmayı" seçeneği burun sözcüğünden dolayı düşünülebilir. Deyim ise sağlıkla ilgili olmayıp kibri anlatır.',
 array['ekpss_common']::text[], 'simplified', 15, false),
-- ekpss-sza-sd-016
('c405d473-9f7e-5ba0-9082-2cdb6925df7a', 'Türkçe', 'Sözcükte Anlam', 'multiple_choice', 1,
 '“Damlaya damlaya göl olur.” atasözü neyi öğütler?',
 '{"options":["Yüzmeyi","Acele etmeyi","Gezmeyi","Susmayı","Biriktirmeyi"],"correctIndex":4}'::jsonb,
 'Küçük birikimler zamanla büyük bir miktar olur. Atasözü tutumlu olmayı öğütler.',
 '"Yüzmeyi" seçeneği göl sözcüğü yüzünden akla gelebilir. Atasözü ise biriktirmeyi anlatır.',
 array['ekpss_common']::text[], 'simplified', 16, false),
-- ekpss-sza-sd-017
('b839898e-3967-5bcd-a837-a87ae03c2524', 'Türkçe', 'Sözcükte Anlam', 'multiple_choice', 2,
 '“Ağaç yaşken eğilir.” atasözü neyin önemini anlatır?',
 '{"options":["Ağaç budamanın","Orman korumanın","Erken yaşta eğitimin","Meyve toplamanın","Spor yapmanın"],"correctIndex":2}'::jsonb,
 'İnsan küçük yaşta daha kolay eğitilir. Atasözü erken eğitimin önemini anlatır.',
 '"Ağaç budamanın" seçeneği sözcüklere bakınca doğru sanılabilir. Atasözü aslında insan eğitimini anlatır.',
 array['ekpss_common']::text[], 'simplified', 17, false),
-- ekpss-sza-sd-018
('52b7e3fe-8493-5cf3-9c19-afa8d03d96c5', 'Türkçe', 'Sözcükte Anlam', 'multiple_choice', 1,
 '“Bir elin nesi var, iki elin sesi var.” atasözü neyi anlatır?',
 '{"options":["Müzik sevgisini","İş birliğini","Temizliği","Tutumlu olmayı","Sabırlı olmayı"],"correctIndex":1}'::jsonb,
 'Birlikte çalışınca işler daha iyi yapılır. Atasözü iş birliğinin gücünü anlatır.',
 '"Müzik sevgisini" seçeneği ses sözcüğünden dolayı düşünülebilir. Atasözü ise birlikte çalışmayı anlatır.',
 array['ekpss_common']::text[], 'simplified', 18, false),
-- ekpss-sza-sd-019
('21d43e6d-da27-568b-9676-0186bd0fdbaf', 'Türkçe', 'Sözcükte Anlam', 'multiple_choice', 1,
 '“Elma, armut ve kiraz” sözcüklerinin hepsini kapsayan sözcük hangisidir?',
 '{"options":["Sebze","Çiçek","İçecek","Meyve","Tahıl"],"correctIndex":3}'::jsonb,
 'Elma, armut ve kiraz birer meyvedir. Meyve sözcüğü hepsini içine alır.',
 '"Sebze" de bitkilerden elde edilen bir yiyecektir. Ama sayılanların hepsi meyvedir.',
 array['ekpss_common']::text[], 'simplified', 19, false),
-- ekpss-sza-sd-020
('1ca89ecd-5dcc-5eeb-a1a6-f4935be4a38c', 'Türkçe', 'Sözcükte Anlam', 'multiple_choice', 1,
 '“Masa, sandalye ve dolap” sözcüklerinin ortak adı hangisidir?',
 '{"options":["Mobilya","Giysi","Taşıt","Kırtasiye","Oyuncak"],"correctIndex":0}'::jsonb,
 'Masa, sandalye ve dolap ev eşyasıdır. Bunların ortak adı mobilyadır.',
 '"Kırtasiye" okul ve büro malzemelerini anlatır. Sayılan eşyalar ise mobilyadır.',
 array['ekpss_common']::text[], 'simplified', 20, false)
on conflict (id) do update set
  lesson = excluded.lesson, topic = excluded.topic, question_type = excluded.question_type,
  difficulty = excluded.difficulty, prompt_text = excluded.prompt_text,
  interaction_data = excluded.interaction_data, explanation = excluded.explanation,
  distractor_trap = excluded.distractor_trap, exam_scopes = excluded.exam_scopes,
  source_variant = excluded.source_variant, order_index = excluded.order_index;

-- >>> 15_turkce_cumlede_anlam_sade.sql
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
 '“Keşke dün seninle gelseydim.” cümlesinde hangi duygu vardır?',
 '{"options":["Sevinç","Korku","Gurur","Pişmanlık","Öfke"],"correctIndex":3}'::jsonb,
 'Kişi dün gelmediği için üzülüyor. “Keşke” sözcüğü pişmanlığı gösterir.',
 '"Sevinç" mutlu bir olay karşısında duyulur. Bu cümlede kaçırılan bir şeye üzülme vardır.',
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
 '{"options":["Pişmanlık","Tahmin","Rica","Övgü","Şikayet"],"correctIndex":2}'::jsonb,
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
 '"Yakınma" bir durumdan şikayet etmektir. Bu cümlede ise beğeni anlatılır.',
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
 '"Kutluyor" sözü sevinçli olaylar için kullanılır. Bu cümlede bir şikayet vardır.',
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

-- >>> 16_turkce_paragrafta_anlam_ve_yapi_sade.sql
insert into public.questions (
  id, lesson, topic, question_type, difficulty,
  prompt_text, interaction_data, explanation, distractor_trap,
  exam_scopes, source_variant, order_index, is_active
) values
-- ekpss-pay-sd-001
('87019ea5-204c-55c9-b939-5350816b54ce', 'Türkçe', 'Paragrafta Anlam ve Yapı', 'multiple_choice', 1,
 'Elif her akşam yatmadan önce on sayfa kitap okur. Bu cümleye göre Elif’in alışkanlığı nedir?',
 '{"options":["Resim yapmak","Televizyon izlemek","Müzik dinlemek","Kitap okumak","Günlük yazmak"],"correctIndex":3}'::jsonb,
 'Cümlede Elif’in her akşam kitap okuduğu anlatılır. Düzenli yapılan bu iş alışkanlıktır.',
 '"Günlük yazmak" da yatmadan önce yapılabilir. Ama cümlede Elif’in kitap okuduğu söyleniyor.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-pay-sd-002
('9856c035-6490-5b8d-ae56-2ebb12d59e2d', 'Türkçe', 'Paragrafta Anlam ve Yapı', 'multiple_choice', 1,
 'Mahalle parkına yeni ağaçlar dikildi, banklar boyandı ve çöp kutuları kondu. Burada asıl anlatılan nedir?',
 '{"options":["Ağaçların kesilmesi","Parkın güzelleştirilmesi","Parkın kapatılması","Çöplerin birikmesi","Yeni yol yapılması"],"correctIndex":1}'::jsonb,
 'Sayılan işlerin hepsi parkı daha iyi duruma getirir. Asıl konu parkın güzelleştirilmesidir.',
 '"Parkın kapatılması" için cümlede bir bilgi bulunmaz. Yapılan işler parkı güzelleştirmek içindir.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-pay-sd-003
('d60e8c4c-cabf-566f-a700-6afa693d855d', 'Türkçe', 'Paragrafta Anlam ve Yapı', 'multiple_choice', 2,
 'Karıncalar yaz boyunca yiyecek toplar ve kışın bunları kullanır. Bu cümleden karıncalar için ne anlaşılır?',
 '{"options":["Kışın göç ettikleri","Yazın uyudukları","Yalnız yaşadıkları","Hiç yiyecek saklamadıkları","Hazırlıklı davrandıkları"],"correctIndex":4}'::jsonb,
 'Karıncalar kış gelmeden yiyecek biriktirir. Bu da hazırlıklı davrandıklarını gösterir.',
 '"Yazın uyudukları" bilgisi cümleyle çelişir. Karıncalar yaz boyunca yiyecek toplamaktadır.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-pay-sd-004
('f905e871-4430-546f-9487-9a71068a2b75', 'Türkçe', 'Paragrafta Anlam ve Yapı', 'multiple_choice', 1,
 'Ali bisiklete binerken her zaman kaskını takar. Bu davranış Ali’nin neye önem verdiğini gösterir?',
 '{"options":["Güvenliğe","Süslenmeye","Yarışmaya","Para biriktirmeye","Erken kalkmaya"],"correctIndex":0}'::jsonb,
 'Kask, kazada başı korur. Ali bu davranışla güvenliğine önem verdiğini gösterir.',
 '"Yarışmaya" önem verdiği cümlede anlatılmaz. Kask takmak korunmak içindir.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-pay-sd-005
('f37075ab-56b0-590c-bbd6-7fc940ac55b2', 'Türkçe', 'Paragrafta Anlam ve Yapı', 'multiple_choice', 1,
 'Fırından yeni çıkan ekmeğin kokusu bütün sokağı sarmıştı. Bu cümlede hangi duyu öne çıkar?',
 '{"options":["Görme","İşitme","Koklama","Dokunma","Tatma"],"correctIndex":2}'::jsonb,
 'Cümlede ekmeğin kokusundan söz edilir. Kokuyu koklama duyusu ile alırız.',
 '"Tatma" ekmek denince akla gelebilir. Ama cümlede ekmeğin tadı değil, kokusu anlatılır.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-pay-sd-006
('a44c5e33-8de1-5575-9f96-2d43514a376b', 'Türkçe', 'Paragrafta Anlam ve Yapı', 'multiple_choice', 1,
 'Dedem bahçesinde domates, biber ve salatalık yetiştirir. Bu cümleye en uygun başlık hangisidir?',
 '{"options":["Dedemin Eski Evi","Dedemin Sebze Bahçesi","Pazarda Bir Gün","Meyve Ağaçları","Yemek Tarifleri"],"correctIndex":1}'::jsonb,
 'Cümle dedenin yetiştirdiği sebzeleri anlatır. Bu yüzden en uygun başlık sebze bahçesidir.',
 '"Meyve Ağaçları" başlığı bahçeyle ilgili görünür. Ama sayılan ürünler sebzedir.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-pay-sd-007
('ef2f4fcf-2bc3-5a64-9842-f127b2aa7fa6', 'Türkçe', 'Paragrafta Anlam ve Yapı', 'multiple_choice', 1,
 'Musluğu boşa akıtmamak, suyu korumanın en kolay yollarından biridir. Bu cümlenin konusu nedir?',
 '{"options":["Musluk tamiri","Deniz kirliliği","Yağmur ölçümü","Su tasarrufu","Yüzme dersi"],"correctIndex":3}'::jsonb,
 'Cümlede suyun boşa harcanmaması anlatılır. Konu su tasarrufudur.',
 '"Musluk tamiri" musluk sözcüğü yüzünden düşünülebilir. Cümlede onarımdan söz edilmez.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-pay-sd-008
('fea14216-4ab0-5138-9297-465adf871236', 'Türkçe', 'Paragrafta Anlam ve Yapı', 'multiple_choice', 2,
 'Zeynep sınavdan önce düzenli çalıştı, erken uyudu ve kahvaltı yaptı. Zeynep için hangisi söylenebilir?',
 '{"options":["Sınava geç kaldı","Hiç ders çalışmadı","Sınava iyi hazırlandı","Gece uyumadı","Sınavı unuttu"],"correctIndex":2}'::jsonb,
 'Zeynep hem ders çalışmış hem de dinlenmiştir. Bu, iyi hazırlandığını gösterir.',
 '"Gece uyumadı" seçeneği cümleye aykırıdır. Cümlede Zeynep’in erken uyuduğu söyleniyor.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-pay-sd-009
('e7790111-585f-54ef-9103-1083b95d47c9', 'Türkçe', 'Paragrafta Anlam ve Yapı', 'multiple_choice', 2,
 'Durakta bekleyenler sıraya girdi ve yaşlılara öncelik verdi. Bu davranış neyi gösterir?',
 '{"options":["Saygılı olmayı","Aceleci olmayı","Kavgacı olmayı","Unutkan olmayı","Sabırsız olmayı"],"correctIndex":0}'::jsonb,
 'Sıraya girmek ve öncelik vermek saygılı davranışlardır. İnsanlar birbirini gözetmiştir.',
 '"Aceleci olmayı" gösteren biri sırayı beklemez. Bu kişiler düzenli ve saygılı davranmıştır.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-pay-sd-010
('2dd4784f-c96f-5e16-b1c5-8e0b7ee09ce6', 'Türkçe', 'Paragrafta Anlam ve Yapı', 'multiple_choice', 1,
 'Gökyüzü karardı, rüzgar hızlandı ve uzaktan gök gürledi. Birazdan ne olması beklenir?',
 '{"options":["Güneş açması","Havanın ısınması","Çiçeklerin solması","Rüzgarın durması","Yağmur yağması"],"correctIndex":4}'::jsonb,
 'Kararan gökyüzü ve gök gürültüsü yağışın habercisidir. Birazdan yağmur beklenir.',
 '"Güneş açması" bu belirtilerle uyuşmaz. Anlatılanlar yaklaşan yağmuru gösterir.',
 array['ekpss_common']::text[], 'simplified', 10, false)
on conflict (id) do update set
  lesson = excluded.lesson, topic = excluded.topic, question_type = excluded.question_type,
  difficulty = excluded.difficulty, prompt_text = excluded.prompt_text,
  interaction_data = excluded.interaction_data, explanation = excluded.explanation,
  distractor_trap = excluded.distractor_trap, exam_scopes = excluded.exam_scopes,
  source_variant = excluded.source_variant, order_index = excluded.order_index;

-- >>> 17_turkce_yazim_kurallari_sade.sql
insert into public.questions (
  id, lesson, topic, question_type, difficulty,
  prompt_text, interaction_data, explanation, distractor_trap,
  exam_scopes, source_variant, order_index, is_active
) values
-- ekpss-yzm-sd-001
('a146d28c-b1a2-5720-a1d2-445814a04c04', 'Türkçe', 'Yazım Kuralları', 'multiple_choice', 1,
 '“Bugün evde ___ kaldım.” cümlesindeki boşluğa hangi yazım gelmelidir?',
 '{"options":["yalnız","yanlız","yalınız","yanlıs","yalnıs"],"correctIndex":0}'::jsonb,
 'Sözcüğün doğru yazımı “yalnız” biçimindedir. Sözcük “yalın” kökünden gelir.',
 '"yanlız" yazımı çok sık yapılan bir yanlıştır. Doğrusunda önce “l” harfi gelir.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-yzm-sd-002
('e18f7ba5-5cd9-5f3f-959d-8c2c126b1524', 'Türkçe', 'Yazım Kuralları', 'multiple_choice', 1,
 '“Toplantıya ___ zamanında geldi.” cümlesinde boşluğa hangi yazım gelir?',
 '{"options":["herkez","herkeş","herkes","her kes","herkis"],"correctIndex":2}'::jsonb,
 'Doğru yazım “herkes” biçimindedir. Sözcük bitişik yazılır ve sonu “s” harfidir.',
 '"herkez" yazımı söyleyişten kaynaklanan bir yanlıştır. Sözcüğün sonunda “s” bulunur.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-yzm-sd-003
('6401f567-c13e-583a-beaa-c278c904f0b2', 'Türkçe', 'Yazım Kuralları', 'multiple_choice', 2,
 '“Otobüsün ___ bize yol gösterdi.” cümlesinde doğru yazım hangisidir?',
 '{"options":["şöförü","şoforü","soförü","şöforü","şoförü"],"correctIndex":4}'::jsonb,
 'Doğru yazım “şoför” biçimindedir. İlk hecede “o”, ikinci hecede “ö” vardır.',
 '"şöförü" yazımında iki hecede de “ö” kullanılmıştır. İlk hecede “o” olmalıdır.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-yzm-sd-004
('0b2d08e9-41ae-532b-b6f3-bf446d1f733d', 'Türkçe', 'Yazım Kuralları', 'multiple_choice', 1,
 '“Kütüphanede ___ kitap var.” cümlesine hangi yazım uygundur?',
 '{"options":["bir çok","birçok","bircok","bir cok","bir-çok"],"correctIndex":1}'::jsonb,
 '“Birçok” sözcüğü bitişik yazılır. Sözcük çok sayıda anlamına gelir.',
 '"bir çok" biçiminde ayrı yazmak sık görülen bir yanlıştır. Doğrusu bitişik yazımdır.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-yzm-sd-005
('24eb1f15-1420-5ef1-8ee8-60bbc5b946e6', 'Türkçe', 'Yazım Kuralları', 'multiple_choice', 1,
 '“Çantamda ___ hazır.” cümlesinde boşluğa hangi yazım gelmelidir?',
 '{"options":["herşey","her-şey","hersey","her şey","her şeğ"],"correctIndex":3}'::jsonb,
 '“Her şey” iki ayrı sözcük olarak yazılır. Araya çizgi konmaz.',
 '"herşey" biçiminde bitişik yazmak yanlıştır. İki sözcük ayrı yazılmalıdır.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-yzm-sd-006
('9eb4a4e1-e984-564a-8bcd-9121f88ae989', 'Türkçe', 'Yazım Kuralları', 'multiple_choice', 2,
 '“Yarın ben ___ geleceğim.” cümlesinde “dahi” anlamındaki sözcük nasıl yazılır?',
 '{"options":["’de","-de","de","te","’te"],"correctIndex":2}'::jsonb,
 '“Dahi” anlamındaki “de” ayrı yazılır. Önüne kesme işareti veya çizgi konmaz.',
 '"’de" biçiminde kesme işareti kullanmak yanlıştır. Bağlaç olan “de” tek başına yazılır.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-yzm-sd-007
('855f36d2-9b63-5dd2-b280-7aab3db4f0a3', 'Türkçe', 'Yazım Kuralları', 'multiple_choice', 1,
 'Soru ekinin doğru yazıldığı seçenek hangisidir?',
 '{"options":["Geldin mi?","Geldinmi?","Geldin-mi?","Geldin’mi?","Geldimi sen?"],"correctIndex":0}'::jsonb,
 'Soru eki “mi” önceki sözcükten ayrı yazılır. Araya başka işaret konmaz.',
 '"Geldinmi?" yazımında soru eki bitişik yazılmıştır. Ek ayrı yazılmalıdır.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-yzm-sd-008
('8e5903b0-9e2a-583b-8923-36e8a888fbc4', 'Türkçe', 'Yazım Kuralları', 'multiple_choice', 2,
 'Sayıdan sonra gelen ek hangi seçenekte doğru yazılmıştır?',
 '{"options":["1923te","1923,te","1923-te","1923’de","1923’te"],"correctIndex":4}'::jsonb,
 'Sayılara gelen ekler kesme işaretiyle ayrılır. “Üç” ile bittiği için ek “te” olur.',
 '"1923’de" yazımında kesme işareti vardır. Ama sert ünsüzden sonra ek “te” olmalıdır.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-yzm-sd-009
('8c525ace-77b4-5c7c-ab06-7895e9a6133c', 'Türkçe', 'Yazım Kuralları', 'multiple_choice', 2,
 '“Ki” ekinin doğru yazıldığı cümle hangisidir?',
 '{"options":["Evde ki kedi uyuyor.","Ev deki kedi uyuyor.","Evde-ki kedi uyuyor.","Evdeki kedi uyuyor.","Evde’ki kedi uyuyor."],"correctIndex":3}'::jsonb,
 'Burada “ki” sözcüğe eklenen bir ektir. Bu yüzden “evdeki” bitişik yazılır.',
 '"Evde ki kedi uyuyor." cümlesinde ek ayrı yazılmıştır. Bu ek bitişik yazılmalıdır.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-yzm-sd-010
('e9c9c423-4802-5381-8be6-20d3b7f188f5', 'Türkçe', 'Yazım Kuralları', 'multiple_choice', 1,
 '“Sınavda hiç ___ yapmadım.” cümlesine hangi yazım uygundur?',
 '{"options":["yalnış","yanlış","yanlıs","yannış","yanliş"],"correctIndex":1}'::jsonb,
 'Doğru yazım “yanlış” biçimindedir. Sözcük “yanılmak” eylemiyle ilgilidir.',
 '"yalnış" yazımında harflerin yeri değişmiştir. Doğrusunda önce “n” harfi gelir.',
 array['ekpss_common']::text[], 'simplified', 10, false)
on conflict (id) do update set
  lesson = excluded.lesson, topic = excluded.topic, question_type = excluded.question_type,
  difficulty = excluded.difficulty, prompt_text = excluded.prompt_text,
  interaction_data = excluded.interaction_data, explanation = excluded.explanation,
  distractor_trap = excluded.distractor_trap, exam_scopes = excluded.exam_scopes,
  source_variant = excluded.source_variant, order_index = excluded.order_index;

-- >>> 18_turkce_noktalama_isaretleri_sade.sql
insert into public.questions (
  id, lesson, topic, question_type, difficulty,
  prompt_text, interaction_data, explanation, distractor_trap,
  exam_scopes, source_variant, order_index, is_active
) values
-- ekpss-nkt-sd-001
('dde800e7-612e-5666-a8e9-ac778f1a3e68', 'Türkçe', 'Noktalama İşaretleri', 'multiple_choice', 1,
 '“Yarın bize gelecek misin” cümlesinin sonuna hangi işaret konur?',
 '{"options":["Nokta","Virgül","İki nokta","Ünlem işareti","Soru işareti"],"correctIndex":4}'::jsonb,
 'Cümle bir soru sormaktadır. Soru cümlelerinin sonuna soru işareti konur.',
 '"Nokta" bildirme cümlelerinin sonuna gelir. Bu cümle ise soru soruyor.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-nkt-sd-002
('531121ae-ed4b-59e9-a450-4e11270724e2', 'Türkçe', 'Noktalama İşaretleri', 'multiple_choice', 1,
 '“Eyvah, cüzdanımı evde unuttum” cümlesinin sonuna hangi işaret konur?',
 '{"options":["Ünlem işareti","Soru işareti","Virgül","İki nokta","Kesme işareti"],"correctIndex":0}'::jsonb,
 '“Eyvah” sözü güçlü bir üzüntü anlatır. Bu tür cümlelerin sonuna ünlem konur.',
 '"Soru işareti" yalnız soru cümlelerinde kullanılır. Bu cümlede bir duygu anlatılıyor.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-nkt-sd-003
('aacea657-47b6-5188-b4e4-0802b79f64e7', 'Türkçe', 'Noktalama İşaretleri', 'multiple_choice', 1,
 '“Akşam yemeğini ailece yedik” cümlesi hangi işaretle bitmelidir?',
 '{"options":["Soru işareti","Virgül","Nokta","İki nokta","Kısa çizgi"],"correctIndex":2}'::jsonb,
 'Cümle tamamlanmış bir olayı bildirir. Bildirme cümlesinin sonuna nokta konur.',
 '"Virgül" cümle bitmeden kullanılan bir işarettir. Bu cümle ise tamamlanmıştır.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-nkt-sd-004
('0a946a55-ed67-5faf-8a6e-5eb8335c9dae', 'Türkçe', 'Noktalama İşaretleri', 'multiple_choice', 1,
 '“Pazardan elma___ armut ve üzüm aldım.” cümlesinde boşluğa ne gelir?',
 '{"options":["Nokta","İki nokta","Soru işareti","Virgül","Kesme işareti"],"correctIndex":3}'::jsonb,
 'Art arda sayılan eşya adları virgülle ayrılır. Elma ile armut arasına virgül gelir.',
 '"İki nokta" bir açıklama veya liste başlamadan önce kullanılır. Sayılan sözcükler arasına virgül konur.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-nkt-sd-005
('608b6c1f-243e-534e-b99d-ba28d5d2d856', 'Türkçe', 'Noktalama İşaretleri', 'multiple_choice', 2,
 'Özel adlara gelen çekim eklerini ayırmak için hangi işaret kullanılır?',
 '{"options":["Virgül","Kesme işareti","Kısa çizgi","İki nokta","Tırnak işareti"],"correctIndex":1}'::jsonb,
 'Özel adlara gelen çekim ekleri kesme işaretiyle ayrılır. “Ankara’ya” buna örnektir.',
 '"Kısa çizgi" daha çok satır sonunda sözcük bölerken kullanılır. Özel adın ekini kesme işareti ayırır.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-nkt-sd-006
('52a64eb3-512f-5683-83dd-da2fd09120a3', 'Türkçe', 'Noktalama İşaretleri', 'multiple_choice', 2,
 '“Çantamda şunlar var___ kalem, defter, silgi.” cümlesinde boşluğa ne gelir?',
 '{"options":["Soru işareti","Virgül","Ünlem işareti","İki nokta","Kesme işareti"],"correctIndex":3}'::jsonb,
 'Ardından örnekler sıralanacağı için iki nokta kullanılır. İşaret listeyi haber verir.',
 '"Virgül" listedeki sözcükleri birbirinden ayırır. Listenin başlayacağını ise iki nokta gösterir.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-nkt-sd-007
('6397cc5f-ccc2-505c-8992-eb976707e2e0', 'Türkçe', 'Noktalama İşaretleri', 'multiple_choice', 2,
 'Tamamlanmamış cümlelerin sonuna hangi işaret konur?',
 '{"options":["İki nokta","Üç nokta","Virgül","Kısa çizgi","Kesme işareti"],"correctIndex":1}'::jsonb,
 'Sözü yarım kalan cümlelerin sonuna üç nokta konur. Okur devamı olduğunu anlar.',
 '"İki nokta" açıklama yapılacağını haber verir. Yarım bırakılan sözü ise üç nokta gösterir.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-nkt-sd-008
('72ce1619-a8f4-5d3c-80c4-de16a75fb233', 'Türkçe', 'Noktalama İşaretleri', 'multiple_choice', 1,
 'Birinin sözünü olduğu gibi aktarırken hangi işaret kullanılır?',
 '{"options":["Tırnak işareti","Soru işareti","Kısa çizgi","Kesme işareti","Ünlem işareti"],"correctIndex":0}'::jsonb,
 'Başkasından aynen alınan söz tırnak içine yazılır. Böylece kime ait olduğu anlaşılır.',
 '"Kesme işareti" ekleri ayırmak için kullanılır. Aktarılan sözler tırnak içine alınır.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-nkt-sd-009
('200e51ca-9c28-5149-a51e-2ef1db3aabac', 'Türkçe', 'Noktalama İşaretleri', 'multiple_choice', 2,
 '“Saat 14___30’da buluşalım.” cümlesinde boşluğa hangi işaret gelmelidir?',
 '{"options":["Kesme işareti","Soru işareti","Ünlem işareti","Tırnak işareti","Nokta"],"correctIndex":4}'::jsonb,
 'Saat ile dakika arasına nokta konur. Bu nedenle doğru yazım “14.30” olur.',
 '"Kesme işareti" cümlede sayıdan sonra ek ayırmak için kullanılmıştır. Saat ile dakikayı nokta ayırır.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-nkt-sd-010
('ee4240fd-9efa-588c-8496-766800d429de', 'Türkçe', 'Noktalama İşaretleri', 'multiple_choice', 1,
 'Satır sonuna sığmayan sözcüğü bölerken hangi işaret kullanılır?',
 '{"options":["Virgül","Nokta","Kısa çizgi","İki nokta","Kesme işareti"],"correctIndex":2}'::jsonb,
 'Satır sonunda bölünen sözcüğe kısa çizgi konur. Sözcük alt satırda devam eder.',
 '"Virgül" cümle içinde sözcükleri veya ögeleri ayırır. Sözcük bölmek için kısa çizgi kullanılır.',
 array['ekpss_common']::text[], 'simplified', 10, false)
on conflict (id) do update set
  lesson = excluded.lesson, topic = excluded.topic, question_type = excluded.question_type,
  difficulty = excluded.difficulty, prompt_text = excluded.prompt_text,
  interaction_data = excluded.interaction_data, explanation = excluded.explanation,
  distractor_trap = excluded.distractor_trap, exam_scopes = excluded.exam_scopes,
  source_variant = excluded.source_variant, order_index = excluded.order_index;

-- >>> 19_turkce_sozcuk_turleri_sade.sql
insert into public.questions (
  id, lesson, topic, question_type, difficulty,
  prompt_text, interaction_data, explanation, distractor_trap,
  exam_scopes, source_variant, order_index, is_active
) values
-- ekpss-stu-sd-001
('8290271e-f219-5543-9f82-fa2321ef0e78', 'Türkçe', 'Sözcük Türleri (İsim, Sıfat, Zamir, Zarf, Edat, Fiil)', 'multiple_choice', 1,
 'Aşağıdaki sözcüklerden hangisi bir iş veya hareket bildirir?',
 '{"options":["masa","koştu","mavi","kalem","güzel"],"correctIndex":1}'::jsonb,
 '“Koştu” sözcüğü bir hareketi anlatır. İş ve hareket bildiren sözcüklere fiil denir.',
 '"kalem" bir nesnenin adıdır. Hareket bildiren sözcük ise koştu sözcüğüdür.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-stu-sd-002
('834b7901-d86c-5316-94ee-1a8f31f5fdea', 'Türkçe', 'Sözcük Türleri (İsim, Sıfat, Zamir, Zarf, Edat, Fiil)', 'multiple_choice', 1,
 'Aşağıdaki sözcüklerden hangisi bir nesnenin adıdır?',
 '{"options":["hızlı","ve","gülmek","kitap","çok"],"correctIndex":3}'::jsonb,
 '“Kitap” bir nesneye verilen addır. Varlıkları adlandıran sözcüklere isim denir.',
 '"hızlı" sözcüğü bir özelliği anlatır. Nesne adı olan sözcük kitaptır.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-stu-sd-003
('a08bb110-edef-57e7-ac62-4be9466fbcd8', 'Türkçe', 'Sözcük Türleri (İsim, Sıfat, Zamir, Zarf, Edat, Fiil)', 'multiple_choice', 1,
 '“Küçük kedi bahçede sessizce uyudu.” cümlesinde kediyi niteleyen sözcük hangisidir?',
 '{"options":["Küçük","Kedi","Bahçede","Sessizce","Uyudu"],"correctIndex":0}'::jsonb,
 '“Küçük” sözcüğü kedinin nasıl olduğunu anlatır. İsmi niteleyen sözcük sıfattır.',
 '"Sessizce" sözcüğü uyumanın nasıl olduğunu anlatır. Kediyi niteleyen sözcük küçüktür.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-stu-sd-004
('513aa9b1-acc1-5327-a9ed-f4134f8e2009', 'Türkçe', 'Sözcük Türleri (İsim, Sıfat, Zamir, Zarf, Edat, Fiil)', 'multiple_choice', 2,
 '“Yaşlı kaplumbağa bahçede yavaş yavaş ilerledi.” cümlesinde yapılışı anlatan söz hangisidir?',
 '{"options":["yaşlı","kaplumbağa","yavaş yavaş","bahçede","ilerledi"],"correctIndex":2}'::jsonb,
 '“Yavaş yavaş” sözü ilerlemenin nasıl olduğunu anlatır. Bu söz zarf görevindedir.',
 '"yaşlı" sözcüğü kaplumbağayı niteler. Hareketin nasıl yapıldığını yavaş yavaş sözü anlatır.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-stu-sd-005
('b8088681-b77d-5871-9e53-a82679b61a79', 'Türkçe', 'Sözcük Türleri (İsim, Sıfat, Zamir, Zarf, Edat, Fiil)', 'multiple_choice', 2,
 'Aşağıdaki sözcüklerden hangisi bir ismin yerini tutabilir?',
 '{"options":["okul","sarı","yüzmek","hemen","onlar"],"correctIndex":4}'::jsonb,
 '“Onlar” sözcüğü kişi adlarının yerine kullanılır. İsmin yerini tutan sözcüğe zamir denir.',
 '"okul" sözcüğü bir yerin adıdır. İsmin yerine geçen sözcük onlardır.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-stu-sd-006
('bb56eaca-fe72-5845-be2d-cf655ec2039d', 'Türkçe', 'Sözcük Türleri (İsim, Sıfat, Zamir, Zarf, Edat, Fiil)', 'multiple_choice', 2,
 '“Senin için sıcak çorba yaptım.” cümlesinde edat olan sözcük hangisidir?',
 '{"options":["için","Senin","sıcak","çorba","yaptım"],"correctIndex":0}'::jsonb,
 '“İçin” sözcüğü çorbanın kimin için yapıldığını bağlar. Bu sözcük bir edattır.',
 '"sıcak" sözcüğü çorbanın özelliğini anlatır. Edat olan sözcük ise için sözcüğüdür.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-stu-sd-007
('ec6bac4b-ed30-5ace-b1f5-5fb5ff79b9ab', 'Türkçe', 'Sözcük Türleri (İsim, Sıfat, Zamir, Zarf, Edat, Fiil)', 'multiple_choice', 1,
 '“Dün parkta uzun süre yürüdük.” cümlesinde zamanı bildiren sözcük hangisidir?',
 '{"options":["parkta","uzun","süre","yürüdük","Dün"],"correctIndex":4}'::jsonb,
 '“Dün” sözcüğü yürüyüşün ne zaman olduğunu söyler. Bu sözcük zaman zarfıdır.',
 '"parkta" sözcüğü yürünen yeri bildirir. Zamanı bildiren sözcük dündür.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-stu-sd-008
('d8cf9983-8558-5ec0-8244-c895c75bf052', 'Türkçe', 'Sözcük Türleri (İsim, Sıfat, Zamir, Zarf, Edat, Fiil)', 'multiple_choice', 1,
 'Aşağıdaki sözcüklerden hangisi birden çok varlığı anlatır?',
 '{"options":["kalem","ağaçlar","güneş","anne","okul"],"correctIndex":1}'::jsonb,
 '“Ağaçlar” sözcüğü “-lar” ekiyle birden çok ağacı anlatır. Bu çoğul bir isimdir.',
 '"okul" sözcüğünde çoğul eki bulunmaz. Birden çok varlığı ağaçlar sözcüğü anlatır.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-stu-sd-009
('fe48ec1f-c44e-5e83-96d6-e4a2d62654d4', 'Türkçe', 'Sözcük Türleri (İsim, Sıfat, Zamir, Zarf, Edat, Fiil)', 'multiple_choice', 1,
 'Aşağıdaki sözcüklerden hangisi özel isimdir?',
 '{"options":["şehir","nehir","Ankara","öğretmen","dağ"],"correctIndex":2}'::jsonb,
 '“Ankara” tek bir şehre verilen addır. Bu yüzden özel isimdir.',
 '"şehir" sözcüğü bütün şehirler için kullanılır. Tek bir yeri gösteren ad Ankara’dır.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-stu-sd-010
('7b1d51f4-2d53-5ae5-9739-cd43accd6d3e', 'Türkçe', 'Sözcük Türleri (İsim, Sıfat, Zamir, Zarf, Edat, Fiil)', 'multiple_choice', 1,
 '“Masada üç taze elma duruyor.” cümlesinde sayı bildiren sözcük hangisidir?',
 '{"options":["Masada","taze","elma","üç","duruyor"],"correctIndex":3}'::jsonb,
 '“Üç” sözcüğü elmaların sayısını bildirir. İsmin sayısını bildiren sözcük sıfattır.',
 '"taze" sözcüğü elmanın durumunu anlatır. Sayıyı bildiren sözcük üçtür.',
 array['ekpss_common']::text[], 'simplified', 10, false)
on conflict (id) do update set
  lesson = excluded.lesson, topic = excluded.topic, question_type = excluded.question_type,
  difficulty = excluded.difficulty, prompt_text = excluded.prompt_text,
  interaction_data = excluded.interaction_data, explanation = excluded.explanation,
  distractor_trap = excluded.distractor_trap, exam_scopes = excluded.exam_scopes,
  source_variant = excluded.source_variant, order_index = excluded.order_index;

-- >>> 20_matematik_temel_kavramlar_sade.sql
insert into public.questions (
  id, lesson, topic, question_type, difficulty,
  prompt_text, interaction_data, explanation, distractor_trap,
  exam_scopes, source_variant, order_index, is_active
) values
-- ekpss-tks-sd-001
('19d3b018-8bb6-5815-a12a-d9586774064c', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 1,
 'Ayşe’nin 14 kalemi var, annesi 9 kalem daha alıyor. Toplam kaç kalem olur?',
 '{"options":["22","24","23","5","126"],"correctIndex":2}'::jsonb,
 'Kalemler bir araya geldiği için toplama yapılır. 14 ile 9 toplanınca 23 eder.',
 '"5" sayısı çıkarma yapınca bulunur. Burada yeni kalem eklendiği için toplamak gerekir.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-tks-sd-002
('c8575d00-7096-558c-8d48-53c83605d92d', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 1,
 'Sepette 32 elma vardı ve 15 tanesi yenildi. Sepette kaç elma kaldı?',
 '{"options":["17","47","18","16","27"],"correctIndex":0}'::jsonb,
 'Yenen elmalar sepetten eksilir. 32 sayısından 15 çıkarılınca 17 kalır.',
 '"47" sayısı toplama yapınca bulunur. Elmalar yendiği için çıkarma yapılmalıdır.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-tks-sd-003
('ee178f47-52e3-50f3-9737-947882495882', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 1,
 'Her kutuda 6 yumurta var. 4 kutuda kaç yumurta bulunur?',
 '{"options":["10","18","28","2","24"],"correctIndex":4}'::jsonb,
 'Dört kutuda altışar yumurta vardır. 6 ile 4 çarpılınca 24 bulunur.',
 '"10" sayısı 6 ile 4 toplanınca çıkar. Eşit gruplar için çarpma yapılır.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-tks-sd-004
('3d7b54d5-f8fd-5be1-aa9e-b72ff036fa26', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 1,
 '36 şeker 4 çocuğa eşit paylaştırılıyor. Her çocuk kaç şeker alır?',
 '{"options":["8","9","32","40","6"],"correctIndex":1}'::jsonb,
 'Eşit paylaştırmada bölme yapılır. 36 sayısı 4’e bölününce 9 bulunur.',
 '"32" sayısı çıkarma yapınca bulunur. Eşit paylaşım için bölmek gerekir.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-tks-sd-005
('85dee937-a2de-5672-b3bc-4f3542b05b1f', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 2,
 '8 + 2 × 5 işleminin sonucu kaçtır?',
 '{"options":["50","15","20","18","21"],"correctIndex":3}'::jsonb,
 'Önce çarpma yapılır ve 10 bulunur. Sonra 8 eklenince sonuç 18 olur.',
 '"50" sonucu önce toplama yapılırsa çıkar. İşlem sırasında çarpma önce yapılmalıdır.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-tks-sd-006
('2b949f63-9035-5841-a098-04b0111b5927', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 1,
 '(9 + 6) × 3 işleminin sonucu kaçtır?',
 '{"options":["27","45","18","42","54"],"correctIndex":1}'::jsonb,
 'Önce parantez içi toplanır ve 15 bulunur. Sonra 3 ile çarpılınca 45 olur.',
 '"27" sonucu parantez dikkate alınmazsa bulunur. Önce parantezin içi hesaplanmalıdır.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-tks-sd-007
('8eda0d4e-f690-5b9d-a5b8-7126cc0edf5e', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 1,
 '47 sayısında 4 rakamının basamak değeri kaçtır?',
 '{"options":["4","400","47","7","40"],"correctIndex":4}'::jsonb,
 '4 rakamı onlar basamağındadır. Bu yüzden basamak değeri 40 olur.',
 '"4" rakamın kendi değeridir. Basamak değeri ise bulunduğu yere göre hesaplanır.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-tks-sd-008
('6998b04e-472a-5871-9a06-b067315064a4', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 1,
 '3 yüzlük, 5 onluk ve 2 birlikten oluşan sayı kaçtır?',
 '{"options":["325","532","235","352","10"],"correctIndex":3}'::jsonb,
 'Üç yüzlük 300, beş onluk 50 eder. Bunlara 2 eklenince 352 bulunur.',
 '"325" sayısında onlar ve birler yer değiştirmiştir. Beş onluk onlar basamağına yazılır.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-tks-sd-009
('454eb951-7d03-59e5-8c7e-f8a314214377', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 1,
 '17 sayısından büyük ilk çift sayı kaçtır?',
 '{"options":["18","19","16","20","17"],"correctIndex":0}'::jsonb,
 '17 sayısından sonra 18 gelir. 18 ikiye tam bölündüğü için çifttir.',
 '"16" sayısı da çifttir. Ama 16 sayısı 17’den küçüktür.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-tks-sd-010
('793490ba-6c07-508e-803e-7e6cd70d15a2', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 1,
 '24 sayısından büyük ilk tek sayı kaçtır?',
 '{"options":["26","23","25","27","22"],"correctIndex":2}'::jsonb,
 '24 sayısından hemen sonra 25 gelir. 25 ikiye tam bölünmediği için tektir.',
 '"23" sayısı da tektir. Ama 23 sayısı 24’ten küçüktür.',
 array['ekpss_common']::text[], 'simplified', 10, false),
-- ekpss-tks-sd-011
('278e1064-fae4-5709-9343-c3b7663f51ea', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 2,
 'Ardışık üç sayının en küçüğü 8’dir. Bu üç sayının toplamı kaçtır?',
 '{"options":["24","26","30","27","17"],"correctIndex":3}'::jsonb,
 'Ardışık sayılar 8, 9 ve 10 olur. Bu üç sayının toplamı 27 eder.',
 '"24" sayısı 8 üç kez toplanınca bulunur. Ardışık sayılar birer birer artar.',
 array['ekpss_common']::text[], 'simplified', 11, false),
-- ekpss-tks-sd-012
('2d67cddf-87f4-56b7-9fc9-4039f8e1caea', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 1,
 '2, 5, 8, 11 diye giden dizide sıradaki sayı kaçtır?',
 '{"options":["13","14","12","15","22"],"correctIndex":1}'::jsonb,
 'Sayılar her adımda üçer artıyor. 11 sayısına 3 eklenince 14 bulunur.',
 '"13" sayısı ikişer artış varsayılırsa bulunur. Dizide artış her adımda üçtür.',
 array['ekpss_common']::text[], 'simplified', 12, false),
-- ekpss-tks-sd-013
('cce02029-e2d3-5a6b-ae65-fcb2196970bd', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 1,
 '6 ve 1 rakamlarını birer kez kullanan en büyük sayı kaçtır?',
 '{"options":["16","66","11","7","61"],"correctIndex":4}'::jsonb,
 'Büyük rakam onlar basamağına yazılır. Böylece en büyük sayı 61 olur.',
 '"66" sayısında 6 rakamı iki kez kullanılmıştır. Her rakam yalnız bir kez yazılmalıdır.',
 array['ekpss_common']::text[], 'simplified', 13, false),
-- ekpss-tks-sd-014
('7cd443ae-1d74-502c-ba18-977bf3cd4683', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 1,
 '100 sayısından 37 çıkarılırsa kaç kalır?',
 '{"options":["63","73","67","137","53"],"correctIndex":0}'::jsonb,
 '100 sayısından önce 30, sonra 7 çıkarılır. Geriye 63 sayısı kalır.',
 '"73" sonucu onluk bozmayı unutunca bulunur. Sonucu toplama ile kontrol edebilirsiniz.',
 array['ekpss_common']::text[], 'simplified', 14, false),
-- ekpss-tks-sd-015
('ae8f98e4-b744-5213-a5d3-1af89d078815', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 2,
 '5 sayısının 3 fazlasının 2 katı kaçtır?',
 '{"options":["11","13","16","10","30"],"correctIndex":2}'::jsonb,
 'Önce 5 sayısının 3 fazlası bulunur, bu 8 eder. 8 sayısının 2 katı 16 olur.',
 '"11" sonucu yalnız 3 sayısı ikiyle çarpılınca bulunur. Önce 5 ile 3 toplanmalıdır.',
 array['ekpss_common']::text[], 'simplified', 15, false),
-- ekpss-tks-sd-016
('645b8bd6-8f2a-5f20-8b07-9bea2d090161', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 2,
 'Otobüste 28 yolcu vardı; 9 kişi indi, 5 kişi bindi. Otobüste kaç yolcu oldu?',
 '{"options":["32","14","42","19","24"],"correctIndex":4}'::jsonb,
 'İnen 9 kişi çıkarılır ve 19 bulunur. Binen 5 kişi eklenince 24 olur.',
 '"19" sayısında binen yolcular unutulmuştur. Sonradan binen 5 kişi de eklenmelidir.',
 array['ekpss_common']::text[], 'simplified', 16, false),
-- ekpss-tks-sd-017
('4cb8f769-ff65-5d9c-b704-db791cfda809', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 2,
 '20 - 12 ÷ 4 işleminin sonucu kaçtır?',
 '{"options":["2","17","8","5","23"],"correctIndex":1}'::jsonb,
 'Önce bölme yapılır ve 3 bulunur. 20 sayısından 3 çıkınca 17 kalır.',
 '"2" sonucu önce çıkarma yapılırsa bulunur. İşlem sırasında bölme önce gelir.',
 array['ekpss_common']::text[], 'simplified', 17, false),
-- ekpss-tks-sd-018
('7b047162-fdbc-5fa9-bff5-b226d6ad7b5b', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 2,
 'Dört basamaklı en küçük doğal sayı kaçtır?',
 '{"options":["9999","100","1111","1000","1001"],"correctIndex":3}'::jsonb,
 'Dört basamaklı sayılar 1000 ile başlar. Bundan küçük sayılar üç basamaklıdır.',
 '"1111" dört basamaklıdır ama en küçüğü sayılmaz. 1000 sayısı ondan daha küçüktür.',
 array['ekpss_common']::text[], 'simplified', 18, false),
-- ekpss-tks-sd-019
('19f12060-008e-5cd3-94ce-3fc5c8651ecf', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 1,
 'Sınıfta 3 sıra ve her sırada 8 öğrenci var. Sınıfta kaç öğrenci vardır?',
 '{"options":["24","11","21","32","5"],"correctIndex":0}'::jsonb,
 'Her sırada sekiz öğrenci oturuyor. 3 ile 8 çarpılınca 24 öğrenci bulunur.',
 '"11" sayısı 3 ile 8 toplanınca çıkar. Eşit sıralar için çarpma yapılır.',
 array['ekpss_common']::text[], 'simplified', 19, false),
-- ekpss-tks-sd-020
('00894ab7-d8b5-5208-9867-e8de1eabc1bd', 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'multiple_choice', 2,
 '-3 + 10 işleminin sonucu kaçtır?',
 '{"options":["13","-7","7","-13","30"],"correctIndex":2}'::jsonb,
 'Sayı doğrusunda eksi 3’ten on adım sağa gidilir. Varılan sayı 7 olur.',
 '"13" sonucu eksi işareti unutulursa bulunur. Eksi 3 sayısı sıfırın solundadır.',
 array['ekpss_common']::text[], 'simplified', 20, false)
on conflict (id) do update set
  lesson = excluded.lesson, topic = excluded.topic, question_type = excluded.question_type,
  difficulty = excluded.difficulty, prompt_text = excluded.prompt_text,
  interaction_data = excluded.interaction_data, explanation = excluded.explanation,
  distractor_trap = excluded.distractor_trap, exam_scopes = excluded.exam_scopes,
  source_variant = excluded.source_variant, order_index = excluded.order_index;

-- >>> 21_matematik_bolme_bolunebilme_sade.sql
insert into public.questions (
  id, lesson, topic, question_type, difficulty,
  prompt_text, interaction_data, explanation, distractor_trap,
  exam_scopes, source_variant, order_index, is_active
) values
-- ekpss-bbk-sd-001
('2e7fcf0d-f3d2-57d3-a631-1f38678d0d0c', 'Matematik & Geometri', 'Bölme-Bölünebilme ve EBOB-EKOK', 'multiple_choice', 1,
 '17 sayısı 5’e bölündüğünde kalan kaçtır?',
 '{"options":["3","2","1","5","12"],"correctIndex":1}'::jsonb,
 '17 içinde 5 sayısı üç kez vardır. 15 çıkarılınca geriye 2 kalır.',
 '"3" sayısı bölümdür. Soruda bölüm değil, kalan isteniyor.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-bbk-sd-002
('5bbd78b9-406d-51b7-ad46-9beb9ef4bc81', 'Matematik & Geometri', 'Bölme-Bölünebilme ve EBOB-EKOK', 'multiple_choice', 1,
 '48 sayısı 6’ya bölünürse bölüm kaç olur?',
 '{"options":["6","7","9","8","42"],"correctIndex":3}'::jsonb,
 '6 sayısı 8 ile çarpılınca 48 eder. Bu yüzden bölme işleminde bölüm 8 olur.',
 '"42" sayısı çıkarma yapınca bulunur. Bölüm için bölme işlemi yapılır.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-bbk-sd-003
('46084e29-9268-51d0-86d4-8790767147dc', 'Matematik & Geometri', 'Bölme-Bölünebilme ve EBOB-EKOK', 'multiple_choice', 2,
 'Bir bölmede bölen 7, bölüm 4 ve kalan 3’tür. Bölünen kaçtır?',
 '{"options":["31","28","25","14","33"],"correctIndex":0}'::jsonb,
 'Bölen ile bölüm çarpılır ve 28 bulunur. Kalan 3 eklenince 31 olur.',
 '"28" sayısında kalan unutulmuştur. Bölünen için kalan da eklenmelidir.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-bbk-sd-004
('f5b14a8a-7cd8-5631-b418-20a469a0e10c', 'Matematik & Geometri', 'Bölme-Bölünebilme ve EBOB-EKOK', 'multiple_choice', 2,
 '30’dan büyük olup 5’e kalansız bölünen ilk sayı kaçtır?',
 '{"options":["31","40","32","25","35"],"correctIndex":4}'::jsonb,
 '5’e bölünen sayıların sonu 0 veya 5 olur. 30’dan sonraki ilk sayı 35’tir.',
 '"40" sayısı da 5’e bölünür. Ama 30’dan sonra önce 35 gelir.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-bbk-sd-005
('cc3a83e7-e3d6-5389-b68c-18fa02fdaafd', 'Matematik & Geometri', 'Bölme-Bölünebilme ve EBOB-EKOK', 'multiple_choice', 1,
 '3’e kalansız bölünen en büyük iki basamaklı sayı kaçtır?',
 '{"options":["96","98","99","90","93"],"correctIndex":2}'::jsonb,
 'En büyük iki basamaklı sayı 99’dur. 99 sayısı 3’e kalansız bölünür.',
 '"96" sayısı da 3’e bölünür. Ama 99 sayısı ondan daha büyüktür.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-bbk-sd-006
('82922a3f-eb03-5002-9e61-76fd6d86af6e', 'Matematik & Geometri', 'Bölme-Bölünebilme ve EBOB-EKOK', 'multiple_choice', 2,
 '12 ve 18 sayılarının en büyük ortak böleni kaçtır?',
 '{"options":["6","36","3","2","30"],"correctIndex":0}'::jsonb,
 'İki sayıyı da bölen sayılar 1, 2, 3 ve 6’dır. En büyüğü 6 olur.',
 '"36" sayısı en küçük ortak kattır. Soruda ortak bölen isteniyor.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-bbk-sd-007
('cfc866c5-c4a1-52bd-85f6-120f897988ff', 'Matematik & Geometri', 'Bölme-Bölünebilme ve EBOB-EKOK', 'multiple_choice', 2,
 '4 ve 6 sayılarının en küçük ortak katı kaçtır?',
 '{"options":["24","2","12","10","18"],"correctIndex":2}'::jsonb,
 '4’ün ve 6’nın ortak ilk katı 12’dir. 12 her iki sayıya da bölünür.',
 '"24" sayısı da ortak kattır. Ama en küçük ortak kat 12’dir.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-bbk-sd-008
('c033839c-a5be-5a3b-b30f-4cd747aff1c9', 'Matematik & Geometri', 'Bölme-Bölünebilme ve EBOB-EKOK', 'multiple_choice', 1,
 '25 elma 4’erli paketlere konuluyor. Paketlenmeden kaç elma artar?',
 '{"options":["4","6","3","2","1"],"correctIndex":4}'::jsonb,
 'Altı pakete toplam 24 elma konur. Geriye pakete girmeyen 1 elma kalır.',
 '"6" sayısı dolan paket sayısıdır. Soruda artan elma soruluyor.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-bbk-sd-009
('3bc82554-8b9a-56da-bc98-08badadd02d5', 'Matematik & Geometri', 'Bölme-Bölünebilme ve EBOB-EKOK', 'multiple_choice', 2,
 '12 sayısının kaç tane pozitif böleni vardır?',
 '{"options":["4","6","5","8","12"],"correctIndex":1}'::jsonb,
 '12 sayısının bölenleri 1, 2, 3, 4, 6 ve 12’dir. Toplam altı bölen vardır.',
 '"4" yanıtında 1 ve 12 unutulmuş olabilir. Sayının kendisi de bir bölendir.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-bbk-sd-010
('e4a539a3-5839-53d8-93c6-0e4b700b4f9a', 'Matematik & Geometri', 'Bölme-Bölünebilme ve EBOB-EKOK', 'multiple_choice', 2,
 'İki zil 6 ve 8 dakikada bir çalıyor. Birlikte çaldıktan kaç dakika sonra yine birlikte çalarlar?',
 '{"options":["14","48","2","24","12"],"correctIndex":3}'::jsonb,
 '6 ve 8 sayılarının en küçük ortak katı aranır. Bu sayı 24 olur.',
 '"14" sayısı süreler toplanınca bulunur. Birlikte çalma için ortak kat gerekir.',
 array['ekpss_common']::text[], 'simplified', 10, false)
on conflict (id) do update set
  lesson = excluded.lesson, topic = excluded.topic, question_type = excluded.question_type,
  difficulty = excluded.difficulty, prompt_text = excluded.prompt_text,
  interaction_data = excluded.interaction_data, explanation = excluded.explanation,
  distractor_trap = excluded.distractor_trap, exam_scopes = excluded.exam_scopes,
  source_variant = excluded.source_variant, order_index = excluded.order_index;

-- >>> 22_matematik_rasyonel_ve_ondalik_sade.sql
insert into public.questions (
  id, lesson, topic, question_type, difficulty,
  prompt_text, interaction_data, explanation, distractor_trap,
  exam_scopes, source_variant, order_index, is_active
) values
-- ekpss-ras-sd-001
('9b070159-134d-5d2c-a87c-b2354a73616f', 'Matematik & Geometri', 'Rasyonel ve Ondalık Sayılar', 'multiple_choice', 1,
 '1/2 + 1/4 işleminin sonucu kaçtır?',
 '{"options":["2/6","1/6","3/4","1/8","2/4"],"correctIndex":2}'::jsonb,
 '1/2 kesri 2/4 olarak yazılır. 2/4 ile 1/4 toplanınca 3/4 eder.',
 '"2/6" sonucu paylar ve paydalar ayrı toplanınca çıkar. Önce paydalar eşitlenmelidir.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-ras-sd-002
('72891918-e829-5708-8d1a-e1f562c6357c', 'Matematik & Geometri', 'Rasyonel ve Ondalık Sayılar', 'multiple_choice', 1,
 '3/5 sayısından 1/5 çıkarılırsa sonuç kaç olur?',
 '{"options":["2/5","4/5","1/5","3/5","3/25"],"correctIndex":0}'::jsonb,
 'Paydalar aynı olduğu için paylar çıkarılır. 3 eksi 1 ile 2/5 bulunur.',
 '"4/5" sonucu toplama yapınca bulunur. Soruda çıkarma isteniyor.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-ras-sd-003
('4f3d2cb8-319e-5f5d-9c84-7d2663de5b32', 'Matematik & Geometri', 'Rasyonel ve Ondalık Sayılar', 'multiple_choice', 1,
 'Bir pastanın 1/3’ü yendi. Pastanın kaçta kaçı kaldı?',
 '{"options":["1/3","1/2","3/4","1/4","2/3"],"correctIndex":4}'::jsonb,
 'Pastanın tamamı 3/3 olarak düşünülür. 1/3 yenince geriye 2/3 kalır.',
 '"1/3" yenen kısımdır. Soruda kalan kısım soruluyor.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-ras-sd-004
('4c27992e-0990-5d00-91d7-86566a0f9d77', 'Matematik & Geometri', 'Rasyonel ve Ondalık Sayılar', 'multiple_choice', 1,
 '20 sayısının 1/4’ü kaçtır?',
 '{"options":["4","5","80","16","10"],"correctIndex":1}'::jsonb,
 'Çeyrek için 20 sayısı dört eşit parçaya bölünür. Her bir parça 5 eder.',
 '"80" sonucu 20 ile 4 çarpılınca çıkar. Bir sayının çeyreği için bölme yapılır.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-ras-sd-005
('37a745ba-6822-5cd6-970c-c045126f7d52', 'Matematik & Geometri', 'Rasyonel ve Ondalık Sayılar', 'multiple_choice', 1,
 '0,5 ile 0,25 sayılarının toplamı kaçtır?',
 '{"options":["0,3","0,525","7,5","0,75","0,25"],"correctIndex":3}'::jsonb,
 '0,50 ile 0,25 sayıları alt alta yazılıp toplanır. Toplama sonucu 0,75 olur.',
 '"0,3" sonucu basamaklar karıştırılınca bulunur. Virgüller alt alta gelmelidir.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-ras-sd-006
('f669423b-d20e-5eb9-8191-a0f5b251b8cf', 'Matematik & Geometri', 'Rasyonel ve Ondalık Sayılar', 'multiple_choice', 1,
 '2,4 sayısının 10 katı kaçtır?',
 '{"options":["240","0,24","12,4","2,5","24"],"correctIndex":4}'::jsonb,
 '10 ile çarpınca virgül bir basamak sağa kayar. Böylece 24 bulunur.',
 '"0,24" sonucu virgül sola kaydırılınca çıkar. Çarpmada sayı büyümelidir.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-ras-sd-007
('14e7229a-45b0-5e28-9dd4-e60a95a7374d', 'Matematik & Geometri', 'Rasyonel ve Ondalık Sayılar', 'multiple_choice', 1,
 '3/10 kesrinin ondalık yazılışı hangisidir?',
 '{"options":["3","0,3","0,03","3,1","1,3"],"correctIndex":1}'::jsonb,
 'Paydası 10 olan kesirde virgülden sonra bir basamak bulunur. Sonuç 0,3 olur.',
 '"0,03" sayısı 3/100 kesrine eşittir. Bu soruda payda 10 verilmiştir.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-ras-sd-008
('67565afa-56bb-5e05-aff9-77355bab6a7c', 'Matematik & Geometri', 'Rasyonel ve Ondalık Sayılar', 'multiple_choice', 2,
 '1/2 ile 2/3 kesirlerinin çarpımı kaçtır?',
 '{"options":["3/5","3/4","4/3","1/3","1/6"],"correctIndex":3}'::jsonb,
 'Paylar çarpılır ve paydalar çarpılır. 2/6 bulunur ve sadeleşince 1/3 olur.',
 '"3/5" sonucu paylar ve paydalar toplanınca çıkar. Çarpmada ikisi de çarpılır.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-ras-sd-009
('e1cc16b2-be63-52e9-9a3f-38fd207cb52c', 'Matematik & Geometri', 'Rasyonel ve Ondalık Sayılar', 'multiple_choice', 2,
 '4 sayısı 1/2’ye bölünürse sonuç kaç olur?',
 '{"options":["8","2","4","6","1/8"],"correctIndex":0}'::jsonb,
 '4 içinde kaç tane yarım olduğu bulunur. Dört bütünde sekiz yarım vardır.',
 '"2" sonucu 4 sayısı ikiye bölününce çıkar. Burada yarıma bölme yapılır.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-ras-sd-010
('b6a98e2e-2009-5c29-9abd-a4fb8f227f41', 'Matematik & Geometri', 'Rasyonel ve Ondalık Sayılar', 'multiple_choice', 2,
 'Bir yolun 2/5’i 40 metredir. Yolun tamamı kaç metredir?',
 '{"options":["16","80","100","200","60"],"correctIndex":2}'::jsonb,
 'Yolun 1/5’i 20 metre eder. Beş parçanın tamamı 100 metre olur.',
 '"16" sonucu 40 sayısının 2/5’i alınınca çıkar. Burada yolun tamamı aranıyor.',
 array['ekpss_common']::text[], 'simplified', 10, false)
on conflict (id) do update set
  lesson = excluded.lesson, topic = excluded.topic, question_type = excluded.question_type,
  difficulty = excluded.difficulty, prompt_text = excluded.prompt_text,
  interaction_data = excluded.interaction_data, explanation = excluded.explanation,
  distractor_trap = excluded.distractor_trap, exam_scopes = excluded.exam_scopes,
  source_variant = excluded.source_variant, order_index = excluded.order_index;

-- >>> 23_matematik_denklem_ve_sayi_problemleri_sade.sql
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

-- >>> 24_matematik_problemler_sade.sql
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
 '"190" lira indirimden sonra kalan paradır. Soruda yüzde 10’luk kısım soruluyor.',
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

-- >>> 25_matematik_carpanlar_ve_oran_oranti_sade.sql
insert into public.questions (
  id, lesson, topic, question_type, difficulty,
  prompt_text, interaction_data, explanation, distractor_trap,
  exam_scopes, source_variant, order_index, is_active
) values
-- ekpss-oro-sd-001
('e20963fc-ca6d-5627-9152-100aba0e7d8c', 'Matematik & Geometri', 'Çarpanlara Ayırma ve Oran-Orantı', 'multiple_choice', 1,
 '2 elma 10 lira ise 6 elma kaç liradır?',
 '{"options":["14","30","60","20","18"],"correctIndex":1}'::jsonb,
 'Bir elma 5 lira eder. 6 elma için 5 ile 6 çarpılır ve 30 bulunur.',
 '"60" sonucu 10 ile 6 çarpılınca çıkar. Önce bir elmanın fiyatı bulunmalıdır.',
 array['ekpss_common']::text[], 'simplified', 1, false),
-- ekpss-oro-sd-002
('835ba07a-67a3-51dd-a779-9b0d7bf8ccf2', 'Matematik & Geometri', 'Çarpanlara Ayırma ve Oran-Orantı', 'multiple_choice', 1,
 '1 bardak pirince 2 bardak su konuyor. 3 bardak pirince kaç bardak su konur?',
 '{"options":["5","4","3","9","6"],"correctIndex":4}'::jsonb,
 'Pirinç üç katına çıkınca su da üç katına çıkar. 2 ile 3 çarpılır ve 6 bulunur.',
 '"5" sonucu sayılar toplanınca bulunur. Oran korunmak için çarpma yapılır.',
 array['ekpss_common']::text[], 'simplified', 2, false),
-- ekpss-oro-sd-003
('6bc668dd-7795-5bb2-8237-c6ec64c53451', 'Matematik & Geometri', 'Çarpanlara Ayırma ve Oran-Orantı', 'multiple_choice', 2,
 '5 kalem 40 lira ise 8 kalem kaç liradır?',
 '{"options":["43","48","80","64","56"],"correctIndex":3}'::jsonb,
 'Bir kalem 8 lira eder. 8 kalem için 8 ile 8 çarpılır ve 64 bulunur.',
 '"43" sonucu 3 kalem için 3 lira eklenince çıkar. Her kalem 8 liradır.',
 array['ekpss_common']::text[], 'simplified', 3, false),
-- ekpss-oro-sd-004
('d1cc4d74-2a63-55d8-b6d3-80d3ab5d63ee', 'Matematik & Geometri', 'Çarpanlara Ayırma ve Oran-Orantı', 'multiple_choice', 2,
 'Kız sayısının erkek sayısına oranı 2/3’tür. 10 kız varsa kaç erkek vardır?',
 '{"options":["12","13","15","20","6"],"correctIndex":2}'::jsonb,
 'İki pay 10 kız ise bir pay 5 kişidir. Üç pay erkek sayısı 15 eder.',
 '"12" sonucu kız sayısına 2 eklenince bulunur. Önce bir pay bulunmalıdır.',
 array['ekpss_common']::text[], 'simplified', 4, false),
-- ekpss-oro-sd-005
('41675c35-0920-5d6c-bb89-391bfd85ba47', 'Matematik & Geometri', 'Çarpanlara Ayırma ve Oran-Orantı', 'multiple_choice', 2,
 '12 sayısının 18 sayısına oranı en sade hâliyle kaçtır?',
 '{"options":["2/3","3/2","1/3","1/2","3/4"],"correctIndex":0}'::jsonb,
 '12 ve 18 sayıları 6 ile sadeleştirilir. Sonuçta 2/3 kesri kalır.',
 '"3/2" sıralama ters yazılınca bulunur. İlk söylenen 12 sayısı paya yazılır.',
 array['ekpss_common']::text[], 'simplified', 5, false),
-- ekpss-oro-sd-006
('ff198aa7-7d33-5d2b-a488-41a72fc73342', 'Matematik & Geometri', 'Çarpanlara Ayırma ve Oran-Orantı', 'multiple_choice', 2,
 'x/4 = 6/8 ise x kaçtır?',
 '{"options":["2","6","12","3","32"],"correctIndex":3}'::jsonb,
 'Önce 6/8 kesri sadeleştirilir ve 3/4 olur. Bu yüzden x yerine 3 gelir.',
 '"6" sonucu paydalar farklıyken pay aynen alınırsa çıkar. Önce kesirler denk yapılmalıdır.',
 array['ekpss_common']::text[], 'simplified', 6, false),
-- ekpss-oro-sd-007
('221d78c8-ef98-5973-9bb6-80b7880f004b', 'Matematik & Geometri', 'Çarpanlara Ayırma ve Oran-Orantı', 'multiple_choice', 2,
 '5 × 7 + 5 × 3 işleminin sonucu kaçtır?',
 '{"options":["50","38","150","15","100"],"correctIndex":0}'::jsonb,
 'Ortak çarpan 5 dışarı alınır. 5 ile 10 çarpılınca 50 bulunur.',
 '"38" sonucu ikinci çarpma unutulunca bulunur. 5 ile 3 de çarpılmalıdır.',
 array['ekpss_common']::text[], 'simplified', 7, false),
-- ekpss-oro-sd-008
('2864c4b1-6cbc-5b08-a515-6e114d589540', 'Matematik & Geometri', 'Çarpanlara Ayırma ve Oran-Orantı', 'multiple_choice', 2,
 '4 musluk bir havuzu 6 saatte dolduruyor. Aynı özellikte 8 musluk kaç saatte doldurur?',
 '{"options":["12","10","2","4","3"],"correctIndex":4}'::jsonb,
 'Musluk sayısı iki katına çıkınca süre yarıya iner. 6 saatin yarısı 3 saattir.',
 '"12" sonucu süre de iki katına çıkarılırsa bulunur. Musluk artınca süre kısalır.',
 array['ekpss_common']::text[], 'simplified', 8, false),
-- ekpss-oro-sd-009
('45ff9e5a-51e3-5206-8531-3f6da2b1cf34', 'Matematik & Geometri', 'Çarpanlara Ayırma ve Oran-Orantı', 'multiple_choice', 2,
 '30 lira 1 ve 2 ile orantılı paylaşılıyor. Büyük pay kaç liradır?',
 '{"options":["10","15","20","28","25"],"correctIndex":2}'::jsonb,
 'Toplam üç eşit pay vardır ve bir pay 10 liradır. Büyük pay iki tanedir, yani 20 eder.',
 '"10" lira küçük olan paydır. Soruda büyük pay isteniyor.',
 array['ekpss_common']::text[], 'simplified', 9, false),
-- ekpss-oro-sd-010
('025070b3-8287-5820-bf37-2bf31473f414', 'Matematik & Geometri', 'Çarpanlara Ayırma ve Oran-Orantı', 'multiple_choice', 1,
 '6 × 6 - 4 × 4 işleminin sonucu kaçtır?',
 '{"options":["4","20","8","52","12"],"correctIndex":1}'::jsonb,
 'Önce çarpmalar yapılır, 36 ve 16 bulunur. 36 eksi 16 ile sonuç 20 olur.',
 '"4" sonucu önce 6 eksi 4 alınıp karesi hesaplanınca çıkar. Her çarpım ayrı hesaplanmalıdır.',
 array['ekpss_common']::text[], 'simplified', 10, false)
on conflict (id) do update set
  lesson = excluded.lesson, topic = excluded.topic, question_type = excluded.question_type,
  difficulty = excluded.difficulty, prompt_text = excluded.prompt_text,
  interaction_data = excluded.interaction_data, explanation = excluded.explanation,
  distractor_trap = excluded.distractor_trap, exam_scopes = excluded.exam_scopes,
  source_variant = excluded.source_variant, order_index = excluded.order_index;

commit;

select count(*) as pasif_ekpss_sorusu from public.questions
 where not is_active and exam_scopes && array['ekpss_common','ekpss_lisans'];
