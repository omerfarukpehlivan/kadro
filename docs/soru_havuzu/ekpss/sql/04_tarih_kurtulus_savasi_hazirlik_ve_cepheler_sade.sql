-- =============================================================================
-- E-KPSS · Tarih · Kurtuluş Savaşı Hazırlık ve Cepheler · sade · 30 soru
-- Kaynak: docs/soru_havuzu/ekpss/04_tarih_kurtulus_savasi_hazirlik_ve_cepheler_sade.md (elle düzenlemeyin; derleyici üretir)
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
 array['ekpss_common']::text[], 'simplified', 20, false),
-- ekpss-ksv-sd-021
('6865e5a9-124a-5a5b-94de-81d836437272', 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'multiple_choice', 1,
 'Kurtuluş Savaşı''nda Güney Cephesi''nde hangi devletle savaşıldı?',
 '{"options":["Fransa","Yunanistan","Ermenistan","Rusya","Bulgaristan"],"correctIndex":0}'::jsonb,
 'Güney Cephesi''nde bölge halkı Fransa ve iş birlikçilerine karşı direndi. Düzenli ordu olmadan büyük başarı kazanıldı.',
 '"Yunanistan" ile Batı Cephesi''nde savaşıldı. Güney Cephesi''nde karşılaşılan işgalci devlet ise Fransa''dır.',
 array['ekpss_common']::text[], 'simplified', 21, false),
-- ekpss-ksv-sd-022
('52e59524-e506-530c-bb8f-bf5d70cbff72', 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'multiple_choice', 1,
 'Güney Cephesi''ndeki direnişi nedeniyle "Kahraman" unvanı alan şehir hangisidir?',
 '{"options":["Antep","Maraş","Urfa","Adana","Mersin"],"correctIndex":1}'::jsonb,
 'Maraş halkı işgale karşı büyük bir direniş gösterdi. Bu nedenle şehre 1973 yılında "Kahraman" unvanı verildi.',
 '"Antep" şehri direnişi nedeniyle "Gazi" unvanını aldı. "Kahraman" unvanı ise Maraş şehrine verilmiştir.',
 array['ekpss_common']::text[], 'simplified', 22, false),
-- ekpss-ksv-sd-023
('3f6d4f2b-a1d9-569f-8a68-dde4b2c3d8cc', 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'multiple_choice', 1,
 'Güney Cephesi''ndeki direnişi nedeniyle "Şanlı" unvanı alan şehir hangisidir?',
 '{"options":["Maraş","Antep","Urfa","Hatay","Kilis"],"correctIndex":2}'::jsonb,
 'Urfa halkı kendi gücüyle işgalcileri şehirden çıkardı. Bu kahramanlık nedeniyle şehre 1984 yılında "Şanlı" unvanı verildi.',
 '"Maraş" şehrine "Kahraman" unvanı verilmiştir. "Şanlı" unvanını alan Güney Cephesi şehri ise Urfa''dır.',
 array['ekpss_common']::text[], 'simplified', 23, false),
-- ekpss-ksv-sd-024
('cabdc468-d7f6-5aa4-b4ad-dbfa9c67421e', 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'multiple_choice', 1,
 'İstiklal Marşı Türkiye Büyük Millet Meclisi''nde hangi yıl kabul edildi?',
 '{"options":["1919","1920","1922","1921","1923"],"correctIndex":3}'::jsonb,
 'İstiklal Marşı 12 Mart 1921 tarihinde Meclis tarafından kabul edildi. Sözlerini Mehmet Akif Ersoy yazdı.',
 '"1920" Türkiye Büyük Millet Meclisi''nin açıldığı yıldır. İstiklal Marşı ise bir yıl sonra, 1921''de kabul edildi.',
 array['ekpss_common']::text[], 'simplified', 24, false),
-- ekpss-ksv-sd-025
('065f8bde-0b7f-5d0f-93b3-403062e0384a', 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'multiple_choice', 2,
 'İstiklal Marşı''nın günümüzde okunan bestesini kim yaptı?',
 '{"options":["Mehmet Akif Ersoy","Ali Rıfat Çağatay","Cemal Reşit Rey","Ahmet Adnan Saygun","Osman Zeki Üngör"],"correctIndex":4}'::jsonb,
 'İstiklal Marşı''nın günümüzde çalınan bestesini Osman Zeki Üngör yaptı. Bu beste 1930 yılından beri kullanılıyor.',
 '"Mehmet Akif Ersoy" İstiklal Marşı''nın sözlerini yazan şairdir. Günümüzdeki besteyi yapan sanatçı ise Osman Zeki Üngör''dür.',
 array['ekpss_common']::text[], 'simplified', 25, false),
-- ekpss-ksv-sd-026
('1fc6b555-c465-5aa2-93bf-698ccb264ffa', 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'multiple_choice', 2,
 'Kurtuluş Savaşı''nda Sovyet Rusya ile imzalanan dostluk antlaşması hangisidir?',
 '{"options":["Moskova Antlaşması","Gümrü Antlaşması","Ankara Antlaşması","Mudanya Ateşkesi","Sevr Antlaşması"],"correctIndex":0}'::jsonb,
 'Moskova Antlaşması, 16 Mart 1921 tarihinde Sovyet Rusya ile imzalandı. Böylece doğu güvenliği ve diplomatik destek güçlendi.',
 '"Gümrü Antlaşması" Doğu Cephesi''nde Ermenistan ile imzalandı. Sovyet Rusya ile imzalanan antlaşma Moskova Antlaşması''dır.',
 array['ekpss_common']::text[], 'simplified', 26, false),
-- ekpss-ksv-sd-027
('e061b00f-2bfd-567a-9cba-b214ed300a65', 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'multiple_choice', 2,
 'Türkiye''nin doğu sınırını kesin olarak belirleyen 1921 antlaşması hangisidir?',
 '{"options":["Gümrü Antlaşması","Kars Antlaşması","Ankara Antlaşması","Lozan Antlaşması","Mudanya Ateşkesi"],"correctIndex":1}'::jsonb,
 'Kars Antlaşması, Sakarya Zaferi''nden sonra 13 Ekim 1921''de imzalandı. Bu antlaşma ile doğu sınırımız kesinleşti.',
 '"Gümrü Antlaşması" doğuda imzalanan ilk antlaşmadır. Doğu sınırını kesin olarak çizen ise Kars Antlaşması''dır.',
 array['ekpss_common']::text[], 'simplified', 27, false),
-- ekpss-ksv-sd-028
('dc8e4704-ada7-5d1b-b7da-b64c05a30220', 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'multiple_choice', 2,
 'Güney Cephesi''ndeki savaşı bitiren 1921 tarihli antlaşma hangisidir?',
 '{"options":["Moskova Antlaşması","Kars Antlaşması","Ankara Antlaşması","Gümrü Antlaşması","Lozan Antlaşması"],"correctIndex":2}'::jsonb,
 '1921 Ankara Antlaşması Fransa ile imzalandı. Bu antlaşma ile Güney Cephesi''ndeki savaş sona erdi.',
 '"Kars Antlaşması" doğu sınırını kesinleştiren antlaşmadır. Güney Cephesi''ni kapatan ise Fransa ile yapılan Ankara Antlaşması''dır.',
 array['ekpss_common']::text[], 'simplified', 28, false),
-- ekpss-ksv-sd-029
('c4d7ffec-ca7b-5520-99dd-8c2f5fa3ec2f', 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'multiple_choice', 1,
 'Kurtuluş Savaşı''nda dünyaya doğru haber vermek için kurulan ajans hangisidir?',
 '{"options":["İrade-i Milliye","Hakimiyet-i Milliye","Ceride-i Resmiye","Anadolu Ajansı","Albayrak Gazetesi"],"correctIndex":3}'::jsonb,
 'Anadolu Ajansı, Mustafa Kemal''in öncülüğünde 6 Nisan 1920''de kuruldu. Kurtuluş mücadelesinin sesini dünyaya duyurdu.',
 '"Hakimiyet-i Milliye" Ankara''da çıkarılan bir gazetedir. Haber ajansı olarak kurulan kurum ise Anadolu Ajansı''dır.',
 array['ekpss_common']::text[], 'simplified', 29, false),
-- ekpss-ksv-sd-030
('f1e13d88-f9f5-54ad-8b41-d4aebf48ce22', 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'multiple_choice', 1,
 'Büyük Taarruz''da 9 Eylül 1922 günü düşmandan kurtarılan şehir hangisidir?',
 '{"options":["Ankara","Samsun","Erzurum","Sivas","İzmir"],"correctIndex":4}'::jsonb,
 'Türk ordusu Büyük Taarruz''da hızla ilerledi. 9 Eylül 1922 günü İzmir düşman işgalinden kurtarıldı.',
 '"Samsun" Kurtuluş Savaşı''nın başladığı 19 Mayıs 1919 ile anılır. 9 Eylül 1922 günü kurtarılan şehir ise İzmir''dir.',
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
--   'f5d67c14-4319-5ac9-ab50-5fe752ac3596',
--   '22ef8961-2118-5e4e-903b-9f156d9dd4b9',
--   '5da100e4-06af-5dd9-9158-daf7cef5d37b',
--   'd3964f71-beb2-51ba-89de-04a6eb4d777d',
--   '44e7f188-918d-52e5-87e6-98a99ede8d95',
--   'b58706a0-6829-5128-b98e-bd647f9db81c',
--   '85cba911-9893-53a7-8695-27de285a441e',
--   '2b248088-2543-5126-a136-8ed4022556d5',
--   'ee6a9744-ca2a-5ff8-802f-5e9ac9a094b3',
--   '2555293f-db6f-541f-887f-8b71a0191921',
--   'cd8151b3-b866-58e9-9786-d3e9d110562b',
--   '54975df4-f457-574c-ac4d-7871d835f650',
--   '1d3ec9a5-b81f-55b1-b255-a65567fb0861',
--   'd9da4e38-c6c9-54bf-8393-7814e19a753b',
--   '7bd0a89e-e228-578e-8978-e1b9c9eb7577',
--   'e7fcff52-845e-58e6-8dbd-32d59a23c1c5',
--   '603d946b-8f3c-5055-a2be-93c28e1e14b2',
--   '3e352332-0bf9-5721-a185-ab79d48a21ca',
--   'a08fd62f-e6ac-5690-b0e2-b23a341d3c46',
--   'e2f5dc16-3406-5858-9ae6-5ef022516a7b',
--   '6865e5a9-124a-5a5b-94de-81d836437272',
--   '52e59524-e506-530c-bb8f-bf5d70cbff72',
--   '3f6d4f2b-a1d9-569f-8a68-dde4b2c3d8cc',
--   'cabdc468-d7f6-5aa4-b4ad-dbfa9c67421e',
--   '065f8bde-0b7f-5d0f-93b3-403062e0384a',
--   '1fc6b555-c465-5aa2-93bf-698ccb264ffa',
--   'e061b00f-2bfd-567a-9cba-b214ed300a65',
--   'dc8e4704-ada7-5d1b-b7da-b64c05a30220',
--   'c4d7ffec-ca7b-5520-99dd-8c2f5fa3ec2f',
--   'f1e13d88-f9f5-54ad-8b41-d4aebf48ce22'
-- );
