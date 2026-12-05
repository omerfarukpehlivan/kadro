-- =============================================================================
-- E-KPSS · Tarih · Türk Kültür ve Medeniyetleri · standart · 20 soru
-- Kaynak: docs/soru_havuzu/ekpss/01_tarih_turk_kultur_ve_medeniyetleri_standart.md (elle düzenlemeyin; derleyici üretir)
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
 array['ekpss_common']::text[], 'standard', 20, false)
on conflict (id) do update set
  lesson = excluded.lesson, topic = excluded.topic, question_type = excluded.question_type,
  difficulty = excluded.difficulty, prompt_text = excluded.prompt_text,
  interaction_data = excluded.interaction_data, explanation = excluded.explanation,
  distractor_trap = excluded.distractor_trap, exam_scopes = excluded.exam_scopes,
  source_variant = excluded.source_variant, order_index = excluded.order_index;

commit;

-- Yayına alma (yalnızca PLAN.md §4 kod işleri tamamlandıktan sonra):
-- update public.questions set is_active = true where id in (
--   '3ca2b3cb-7141-56ed-83dc-3137a360a833',
--   '3bd40c51-e9fa-5315-8158-3dfac30cbfb6',
--   '170d8951-efe9-56fb-a8ef-f48800e1fd6d',
--   '8297b599-6c27-574b-9cf7-c9ddeed55281',
--   'ecb35a9f-a00b-543d-a82e-f889f8bfd7c1',
--   '7654efe8-adf2-5529-9102-8f295ba3fd76',
--   '72d50b4e-b3eb-5f95-95ff-bf42190b76d2',
--   'a36d581f-54fa-5626-97e8-0ec5e9dc6f5b',
--   'ed414160-f550-5a16-8834-c87a15f74f8b',
--   '4600ee77-060d-5d9a-bb25-e143a4c6dc77',
--   '55dc5b68-a2f7-5a2c-83e4-a81630af9536',
--   '8726aa51-8076-5e5c-86ec-c3a0b3cddc97',
--   '60730b95-1177-52ea-9fc6-5ecac4d5a1e4',
--   '6280748c-3592-549d-be5f-3014f68868c6',
--   '5a339bc5-09ba-5a44-87cf-9015f870601f',
--   '9e304cf5-8dcc-5513-a64e-885466a1b782',
--   '1f14d922-691d-5219-9055-66aeb53fcc33',
--   '1fce0c2f-3458-5c79-a499-b5099ce0594f',
--   'f7343541-29d0-5044-aac8-9118719dbd78',
--   '99691b5a-7549-51b4-a693-f9d1c71c4276'
-- );
