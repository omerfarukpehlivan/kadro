-- =============================================================================
-- 31_task206_tarih_content_fixes.sql — TASK-206: Tarih okumasında bulunan hatalar
-- =============================================================================
-- 27 Tarih sorusu: olgu / ifade hataları ve çeldirici açıklamalarındaki kişi eseri
-- kaynak atfı düzeltilir. Doğru şık harfleri değişmez.
-- Bulgular: docs/soru_havuzu/ekpss/OKUMA_TASK206.md
-- Bir soru ne eski ne yeni haliyle bulunamazsa hiçbir satır değişmez. Idempotenttir.
-- Metin karşılaştırması satır sonu türünden (CRLF / LF) bağımsızdır.
-- Ardından 26_task141_ekpss_sharing_rules.sql yeniden çalıştırılır.
-- Editör "RLS" uyarısı gösterirse "Run without RLS" seçin.
-- =============================================================================

begin;

drop table if exists pg_temp.task206_fix;
create temp table task206_fix (
  id uuid primary key,
  eski_prompt_text text, yeni_prompt_text text,
  eski_interaction_data jsonb, yeni_interaction_data jsonb,
  eski_explanation text, yeni_explanation text,
  eski_distractor_trap text, yeni_distractor_trap text
) on commit preserve rows;

insert into task206_fix (id, eski_prompt_text, yeni_prompt_text, eski_interaction_data, yeni_interaction_data, eski_explanation, yeni_explanation, eski_distractor_trap, yeni_distractor_trap) values
  ('068ba555-03db-4436-bf61-df49492a108b',
   '10 Ağustos 1920 Sevr Barış Antlaşması''nı Osmanlı Devleti''ne zorla kabul ettirmek amacıyla İngilizlerin desteğiyle Yunan ordusunun Milne Hattı''nı aşarak Bursa ve Uşak''ı işgal etmesi üzerine;

Bursa''nın işgalinin yarattığı derin teessür ve matem sebebiyle TBMM riyaset (başkanlık) kürsüsüne örtülen ve Bursa kurtarılıncaya kadar kaldırılmayan simgesel örtüye ne ad verilmiştir?',
   '10 Ağustos 1920 Sevr Barış Antlaşması''nı Osmanlı Devleti''ne zorla kabul ettirmek amacıyla İngilizlerin desteğiyle Yunan ordusunun Milne Hattı''nı aşarak Bursa ve Uşak''ı işgal etmesi üzerine;

Bursa''nın işgalinin yarattığı derin teessür ve matem sebebiyle TBMM riyaset (başkanlık) kürsüsüne örtülen ve Bursa kurtarılıncaya kadar kaldırılmayan simgesel örtüye ne ad verilmiştir?',
   '{"options": ["Gülbank Örtüsü", "Hilafet Sancağı", "İstiklal Bayrağı", "Puşide-i Siyah (Siyah Örtü)", "Matem-i Milli"], "correctIndex": 3}'::jsonb,
   '{"options": ["Gülbank Örtüsü", "Hilafet Sancağı", "İstiklal Bayrağı", "Puşide-i Siyah (Siyah Örtü)", "Matem-i Milli"], "correctIndex": 3}'::jsonb,
   'Bursa''nın işgali üzerine TBMM meclis kürsüsüne Puşide-i Siyah (Kara Örtü) örtülmüş ve 2 yıl boyunca kurtuluşa kadar orada tutulmuştur.',
   'Bursa''nın işgali üzerine TBMM meclis kürsüsüne Puşide-i Siyah (Kara Örtü) örtülmüş ve 2 yıl boyunca kurtuluşa kadar orada tutulmuştur.',
   'Ramazan Yetgin notlarında özel olarak geçen bir KPSS soru kalıbıdır: "Bursa''nın işgali üzerine meclis kürsüsüne Puşide-i Siyah (siyah örtü) serilmiştir."',
   'Bursa''nın işgali üzerine Meclis kürsüsüne "Puşide-i Siyah" (siyah örtü) serilmiştir. Benzer anlam çağrıştıran diğer adlar çeldiricidir.'),
  ('09d5cb86-633f-4e29-9ff0-4425d4d1f365',
   '2 Eylül 1938''de kurulan Bağımsız Hatay Cumhuriyeti''nin Cumhurbaşkanı ve Başbakanı aşağıdakilerden hangisinde doğru eşleştirilmiştir?',
   '2 Eylül 1938''de kurulan Bağımsız Hatay Cumhuriyeti''nin Cumhurbaşkanı ve Başbakanı aşağıdakilerden hangisinde doğru eşleştirilmiştir?',
   '{"options": ["Abdurrahman Melek - Tayfur Sökmen", "Şükrü Saraçoğlu - Suat Davaz", "Cemal Gürsel - Nihat Erim", "Tayfur Sökmen - Abdurrahman Melek", "İsmet İnönü - Celal Bayar"], "correctIndex": 3}'::jsonb,
   '{"options": ["Abdurrahman Melek - Tayfur Sökmen", "Şükrü Saraçoğlu - Suat Davaz", "Cemal Gürsel - Nihat Erim", "Tayfur Sökmen - Abdurrahman Melek", "İsmet İnönü - Celal Bayar"], "correctIndex": 3}'::jsonb,
   'Bağımsız Hatay Cumhuriyeti''nin ilk ve tek Cumhurbaşkanı Tayfur Sökmen; Başbakanı ise Abdurrahman Melek''tir. Hatay Meclisi 23 Haziran 1939''da anavatana katılma kararı almıştır.',
   'Bağımsız Hatay Cumhuriyeti''nin ilk ve tek Cumhurbaşkanı Tayfur Sökmen; Başbakanı ise Abdurrahman Melek''tir. Hatay Meclisi 29 Haziran 1939''da anavatana katılma kararı almıştır.',
   'Cumhurbaşkanı Tayfur Sökmen, Başbakan Abdurrahman Melek''tir. İsimlerin yer değiştirmesine dikkat edilmelidir.',
   'Cumhurbaşkanı Tayfur Sökmen, Başbakan Abdurrahman Melek''tir. İsimlerin yer değiştirmesine dikkat edilmelidir.'),
  ('1607852b-c15d-4b1a-9e6a-b14cc3a93705',
   '1 Kasım 1928 tarihinde Türk harflerinin kabul edilmesinin ardından, yeni harfleri halka öğretmek ve okuma-yazma seferberliğini yurt geneline yaymak amacıyla 24 Kasım 1928''de açılan ve Atatürk''e ''Başöğretmen'' unvanı verilen eğitim kurumları aşağıdakilerden hangisidir?',
   '1 Kasım 1928 tarihinde Türk harflerinin kabul edilmesinin ardından, yeni harfleri halka öğretmek ve okuma-yazma seferberliğini yurt geneline yaymak amacıyla yönetmeliği 24 Kasım 1928''de yayımlanan, derslerine 1 Ocak 1929''da başlanan ve Atatürk''ün ''Başöğretmen''i kabul edildiği eğitim kurumları aşağıdakilerden hangisidir?',
   '{"options": ["Halkevleri", "Millet Mektepleri", "Köy Enstitüleri", "Darülfünun", "Musiki Muallim Mektebi"], "correctIndex": 1}'::jsonb,
   '{"options": ["Halkevleri", "Millet Mektepleri", "Köy Enstitüleri", "Darülfünun", "Musiki Muallim Mektebi"], "correctIndex": 1}'::jsonb,
   'Yeni Türk Harflerinin Kabulü Kanunu 1 Kasım 1928''de çıkmıştır. Harfleri yetişkin halka öğretmek amacıyla 24 Kasım 1928''de Millet Mektepleri açılmış ve Mustafa Kemal Atatürk bu kurumun ''Başöğretmeni'' ilan edilmiştir (Bu nedenle her 24 Kasım Öğretmenler Günü olarak kutlanır).',
   'Yeni Türk Harflerinin Kabulü Kanunu 1 Kasım 1928''de çıkmıştır. Harfleri yetişkin halka öğretmek amacıyla 24 Kasım 1928''de Millet Mektepleri Yönetmeliği yayımlanmış ve Mustafa Kemal Atatürk bu okulların ''Başöğretmeni'' kabul edilmiştir (24 Kasım bu nedenle Öğretmenler Günü''dür). Dersler 1 Ocak 1929''da başlamıştır.',
   'Halkevleri (1932) ve Köy Enstitüleri (1940) ile karıştırılır. Harf inkılabı sonrası okuma yazma kursları niteliğinde açılan teşkilat Millet Mektepleri''dir.',
   'Halkevleri (1932) ve Köy Enstitüleri (1940) ile karıştırılır. Harf inkılabı sonrası okuma yazma kursları niteliğinde açılan teşkilat Millet Mektepleri''dir.'),
  ('2d4e74ae-a185-44c1-bce0-9ebbcef3be7a',
   'Sultan Abdülmecit döneminde Hariciye Nazırı Mustafa Reşit Paşa tarafından Gülhane Parkı''nda okunarak ilan edilen 1839 Tanzimat Fermanı (Gülhane Hatt-ı Hümayunu) ile ilgili aşağıdaki bilgilerden hangisi yanlıştır?',
   'Sultan Abdülmecit döneminde Hariciye Nazırı Mustafa Reşit Paşa tarafından Gülhane Parkı''nda okunarak ilan edilen 1839 Tanzimat Fermanı (Gülhane Hatt-ı Hümayunu) ile ilgili aşağıdaki bilgilerden hangisi yanlıştır?',
   '{"options": ["Padişah kendi gücünden başka kanun gücünün üstünlüğünü kabul etmiş ve anayasacılığa geçişin ilk aşaması sayılmıştır.", "Gayrimüslim tebaaya ilk kez il meclislerine üye seçilme ve siyasi parti kurma hakkı verilmiştir.", "Dil, din ve ırk ayrımı gözetmeksizin ''bütün tebaanın'' (herkesin) can, mal, namus ve mülkiyet güvenliği kanun teminatı altına alınmıştır.", "İlan edilmesinde Avrupalı devletlerin doğrudan askeri ve diplomatik bir baskısı bulunmamaktadır.", "İlanında temel hedef Osmanlıcılık fikriyle azınlıkların devlete bağlılığını artırmak ve Mısır meselesinde Londra Konferansı''nda Avrupa desteğini almaktır."], "correctIndex": 1}'::jsonb,
   '{"options": ["Padişah kendi gücünden başka kanun gücünün üstünlüğünü kabul etmiş ve anayasacılığa geçişin ilk aşaması sayılmıştır.", "Gayrimüslim tebaaya ilk kez il meclislerine üye seçilme ve siyasi parti kurma hakkı verilmiştir.", "Dil, din ve ırk ayrımı gözetmeksizin ''bütün tebaanın'' (herkesin) can, mal, namus ve mülkiyet güvenliği kanun teminatı altına alınmıştır.", "İlan edilmesinde Avrupalı devletlerin doğrudan askeri ve diplomatik bir baskısı bulunmamaktadır.", "İlanında temel hedef Osmanlıcılık fikriyle azınlıkların devlete bağlılığını artırmak ve Mısır meselesinde Londra Konferansı''nda Avrupa desteğini almaktır."], "correctIndex": 1}'::jsonb,
   'İl genel meclislerine üye olma hakkı Tanzimat Fermanı''nda değil, 1856 Islahat Fermanı''nda verilmiştir; siyasi parti hakkı ise 1908 II. Meşrutiyet sonrasıdır.',
   'İl genel meclislerine üye olma hakkı Tanzimat Fermanı''nda değil, 1856 Islahat Fermanı''nda verilmiştir; siyasi parti hakkı ise 1908 II. Meşrutiyet sonrasıdır.',
   'Ramazan Yetgin şifresi: Metinde "Herkes / Bütün tebaa" diyorsa Tanzimat Fermanı; doğrudan "Gayrimüslim" diyorsa Islahat Fermanı''dır.',
   'Metinde "herkes" ya da "bütün tebaa" vurgusu Tanzimat Fermanı''nı düşündürmelidir; doğrudan gayrimüslimlere tanınan yeni haklar ise Islahat Fermanı''nın (1856) konusudur.'),
  ('2d8c3b99-9092-46f1-bde9-741616edfcf6',
   'I. Dünya Savaşı''nda Enver Paşa komutasında açılan, Kars, Ardahan ve Batum''u geri almak, Turancılık (Pantürkizm) ülküsüyle Orta Asya Türkleri ile birleşmek ve Bakü petrollerine ulaşmak amacıyla taarruz edilen Kafkasya Cephesi ile ilgili aşağıdaki bilgilerden hangisi yanlıştır?',
   'I. Dünya Savaşı''nda Enver Paşa komutasında açılan, Kars, Ardahan ve Batum''u geri almak, Turancılık (Pantürkizm) ülküsüyle Orta Asya Türkleri ile birleşmek ve Bakü petrollerine ulaşmak amacıyla taarruz edilen Kafkasya Cephesi ile ilgili aşağıdaki bilgilerden hangisi yanlıştır?',
   '{"options": ["Hasan İzzet Paşa''nın kış şartları uyarısına rağmen başlatılan Sarıkamış Harekâtı ağır bir donma felaketiyle sonuçlanmıştır.", "Bu cephede Türk ordularına Doğu Cephesi Komutanı sıfatıyla Kazım Karabekir Paşa komuta etmiştir.", "Ruslarla iş birliği yapan Ermenilerin katliamları üzerine 1915 yılında Sevk ve İskân (Tehcir) Kanunu çıkarılmıştır.", "16. Kolordu Komutanı Tuğgeneral Mustafa Kemal Muş ve Bitlis''i Rus işgalinden geri alarak Altın Kılıç madalyası kazanmıştır.", "1918 Brest-Litovsk Antlaşması ile Çarlık Rusyası savaştan çekilmiş ve Elviye-i Selase (Kars, Ardahan, Batum) Osmanlı''ya verilmiştir."], "correctIndex": 1}'::jsonb,
   '{"options": ["Hasan İzzet Paşa''nın kış şartları uyarısına rağmen başlatılan Sarıkamış Harekâtı ağır bir donma felaketiyle sonuçlanmıştır.", "Bu cephede Türk ordularına Doğu Cephesi Komutanı sıfatıyla Kazım Karabekir Paşa komuta etmiştir.", "Ruslarla iş birliği yapan Ermenilerin katliamları üzerine 1915 yılında Sevk ve İskân (Tehcir) Kanunu çıkarılmıştır.", "16. Kolordu Komutanı Tuğgeneral Mustafa Kemal Muş ve Bitlis''i Rus işgalinden geri alarak Altın Kılıç madalyası kazanmıştır.", "1918 Brest-Litovsk Antlaşması ile Çarlık Rusyası savaştan çekilmiş ve Elviye-i Selase (Kars, Ardahan, Batum) Osmanlı''ya verilmiştir."], "correctIndex": 1}'::jsonb,
   'Kafkasya Cephesi''nde Kazım Karabekir yer almamıştır! Kazım Karabekir Kurtuluş Savaşı sırasında (1920) TBMM Doğu Cephesi Komutanı olarak 15. Kolordu''nun başında Ermenilerle savaşacaktır. Kafkas Cephesi komutanları Enver Paşa, Ahmet İzzet Paşa ve Mustafa Kemal''dir.',
   '''Doğu Cephesi Komutanlığı'' I. Dünya Savaşı''nın Kafkasya Cephesi''ne değil, Kurtuluş Savaşı''na ait bir görevdir: Kazım Karabekir 1920''de TBMM''nin Doğu Cephesi Komutanı olarak Ermenilere karşı harekâtı yönetmiştir. Karabekir I. Dünya Savaşı''nın son döneminde Kafkasya Cephesi''nde kolordu komutanlığı yapmış, ancak bu unvanı taşımamıştır.',
   'Ramazan Yetgin notlarında kalın harflerle altı çizilen uyarı: "DİKKAT! Kafkasya Cephesi''nde Kazım Karabekir YOKTUR! Karabekir Kurtuluş Savaşı Doğu Cephesi''ndedir."',
   'Karabekir''in 1918''de Erzurum''un geri alınmasındaki rolünü bilen aday şıkkı doğru sanabilir. Oysa ''Doğu Cephesi Komutanı'' unvanı Kurtuluş Savaşı dönemine aittir.'),
  ('361aedb7-d6c4-49c4-8e11-39da46e8bd20',
   'Karahanlılar Dönemi''nde sosyal devlet ve kurumsal teşkilatlanma alanında birçok önemli müessese vücuda getirilmiştir.
I. Bimarhane adı verilen akıl ve ruh hastalıklarının da tedavi edildiği tam teşekküllü hastaneler inşa etmeleri
II. Tamgaç Buğra Han döneminde Semerkant''ta ilk Türk-İslam medresesini açarak dünya tarihinde ilk kez burslu öğrencilik sistemini başlatmaları
III. Yalnızca ticari konaklama değil; sınır güvenliği, gaza üssü ve İslamiyeti yayma merkezi işlevi gören "Ribat" kervansaraylarını kurmaları

Yukarıda verilen kurumsal gelişmelerden hangileri Karahanlılar Devleti''ne aittir?',
   'Karahanlılar Dönemi''nde sosyal devlet ve kurumsal teşkilatlanma alanında birçok önemli müessese vücuda getirilmiştir.
I. Bimarhane adı verilen akıl ve ruh hastalıklarının da tedavi edildiği tam teşekküllü hastaneler inşa etmeleri
II. Tamgaç Buğra Han döneminde Semerkant''ta ilk Türk-İslam medresesini açarak dünya tarihinde ilk kez burslu öğrencilik sistemini başlatmaları
III. Yalnızca ticari konaklama değil; sınır güvenliği, gaza üssü ve İslamiyeti yayma merkezi işlevi gören "Ribat" kervansaraylarını kurmaları

Yukarıda verilen kurumsal gelişmelerden hangileri Karahanlılar Devleti''ne aittir?',
   '{"options": ["Yalnız I", "I ve II", "I ve III", "II ve III", "I, II ve III"], "correctIndex": 4}'::jsonb,
   '{"options": ["Yalnız I", "I ve II", "I ve III", "II ve III", "I, II ve III"], "correctIndex": 4}'::jsonb,
   'Verilen üç öncül de Karahanlılara aittir: Bimarhane (hastane), Semerkant Medresesi ve ilk burslu öğrencilik sistemi ile sınır boylarında çok işlevli Ribat kervansarayları Karahanlıların Türk-İslam medeniyetine kazandırdığı kurumsal anıtlardır.',
   'Verilen üç öncül de Karahanlılara aittir: Bimarhane (hastane), Semerkant Medresesi ve ilk burslu öğrencilik sistemi ile sınır boylarında çok işlevli Ribat kervansarayları Karahanlıların Türk-İslam medeniyetine kazandırdığı kurumsal anıtlardır.',
   'Ramazan Yetgin notlarında özel olarak vurgulanan kural: "Maristan derse Tolunoğulları, Bimarhane/Bimaristan derse Karahanlılar." Aday bu iki hastane ismini birbirine karıştırırsa I. öncülü eleyerek hata yapar.',
   'Hastane adı olan "Maristan"ı yalnız Tolunoğulları ile ilişkilendiren aday I. öncülü eleyebilir. Karahanlılar da hastane (bimarhane) kurmuştur.'),
  ('3677a521-333f-40ec-ac43-feaaac4776db',
   'I. TBMM''ye karşı çıkan iç ayaklanmaları bastırmak, asker kaçaklarını cezalandırmak ve meclisin otoritesini korumak amacıyla 29 Nisan 1920''de çıkarılan kanun ve üyeleri milletvekillerinden oluşan olağanüstü mahkemeler hangisinde doğru eşleştirilmiştir?',
   'I. TBMM''ye karşı çıkan iç ayaklanmaları bastırmak, asker kaçaklarını cezalandırmak ve meclisin otoritesini korumak amacıyla 29 Nisan 1920''de çıkarılan kanun ve üyeleri milletvekillerinden oluşan olağanüstü mahkemeler hangisinde doğru eşleştirilmiştir?',
   '{"options": ["Takrir-i Sükun Kanunu - Divan-ı Harp", "Teşvik-i Sanayi Kanunu - Yüce Divan", "Firariler Kanunu - Nizamiye Mahkemesi", "Men-i İsrafat Kanunu - Asliye Ceza", "Hıyanet-i Vataniye Kanunu - İstiklal Mahkemeleri"], "correctIndex": 4}'::jsonb,
   '{"options": ["Takrir-i Sükun Kanunu - Divan-ı Harp", "Teşvik-i Sanayi Kanunu - Yüce Divan", "Firariler Kanunu - Nizamiye Mahkemesi", "Men-i İsrafat Kanunu - Asliye Ceza", "Hıyanet-i Vataniye Kanunu - İstiklal Mahkemeleri"], "correctIndex": 4}'::jsonb,
   'I. TBMM Hıyanet-i Vataniye Kanunu''nu çıkarmış ve üyeleri bizzat milletvekillerinden oluşan İstiklal Mahkemeleri''ni kurarak ''Yargı'' yetkisini de doğrudan kullanmıştır.',
   'I. TBMM Hıyanet-i Vataniye Kanunu''nu çıkarmış ve üyeleri bizzat milletvekillerinden oluşan İstiklal Mahkemeleri''ni kurarak ''Yargı'' yetkisini de doğrudan kullanmıştır.',
   'Takrir-i Sükun Kanunu ve İstiklal Mahkemeleri''nin ikinci dönemi 1925 Şeyh Sait İsyanı ile ilgilidir. I. TBMM''nin kurduğu ilk kanun Hıyanet-i Vataniye''dir.',
   'Takrir-i Sükun Kanunu ve İstiklal Mahkemeleri''nin ikinci dönemi 1925 Şeyh Sait İsyanı ile ilgilidir. Hıyanet-i Vataniye Kanunu I. TBMM''nin ilk kanunlarındandır; Meclisin ilk kanunu ise Ağnam Resmi''ne ilişkindir.'),
  ('5fcfc5b4-e8d5-46e2-8143-362afe3ffbf7',
   'Osmanlı Devleti''nde Saliyaneli eyaletlerde ve mukataa arazilerde uygulanan İltizam Sistemi ile ilgili kavramlar hakkında aşağıdaki eşleştirmelerden hangisi yanlıştır?',
   'Osmanlı Devleti''nde Saliyaneli eyaletlerde ve mukataa arazilerde uygulanan İltizam Sistemi ile ilgili kavramlar hakkında aşağıdaki eşleştirmelerden hangisi yanlıştır?',
   '{"options": ["İhaleyi kazanan vergi mültezimi  →  Mültezim", "İltizam hakkının mültezime ömür boyu verilmesi usulü  →  Malikhane", "İhaleye giriş bedeli veya peşin ödenen teminat bedeli  →  Muaccele", "Vergi ihalesini kazanan kişinin devlete verdiği yıllık faizli borç  →  Düyun", "Tanzimat sonrasında iltizam kaldırılınca vergileri toplamakla görevlendirilen memur  →  Muhassıl"], "correctIndex": 3}'::jsonb,
   '{"options": ["İhaleyi kazanan vergi mültezimi  →  Mültezim", "İltizam hakkının mültezime ömür boyu verilmesi usulü  →  Malikhane", "İhaleye giriş bedeli veya peşin ödenen teminat bedeli  →  Muaccele", "Vergi ihalesini kazanan kişinin devlete verdiği yıllık faizli borç  →  Düyun", "Tanzimat sonrasında iltizam kaldırılınca vergileri toplamakla görevlendirilen memur  →  Muhassıl"], "correctIndex": 3}'::jsonb,
   'İltizam sisteminde devlete verilen peşin paraya borç veya faiz denmez; açık artırma bedelidir. Ömür boyu iltizama "Malikhane", peşinata "Muaccele", vergi toplayan kişiye "Mültezim", iltizam kaldırıldıktan sonra kurulan vergi memurluğuna ise "Muhassıl" denir.',
   'İltizam sisteminde devlete verilen peşin paraya borç veya faiz denmez; açık artırma bedelidir. Ömür boyu iltizama "Malikhane", peşinata "Muaccele", vergi toplayan kişiye "Mültezim", iltizam kaldırıldıktan sonra kurulan vergi memurluğuna ise "Muhassıl" denir.',
   'Ramazan Yetgin notlarında özel uyarıyla geçen "KPSS Kesin Çıkar" konusudur: Muaccele (peşinat), Malikhane (ömür boyu iltizam), Muhassıl (sistem kalkınca vergiyi toplayan memur).',
   'Muaccele (peşinat), Malikâne (ömür boyu iltizam) ve Muhassıl (vergiyi toplayan memur) kavramları karıştırılır. "Düyun" borçlar demektir; iltizamda ihaleyi kazananın faizli yıllık borcuna verilen bir ad değildir.'),
  ('61806717-f9d9-4307-8620-4e2679c1b2be',
   'Mustafa Kemal Atatürk''ün ölüm döşeğindeyken Hatay meselesi için söylediği;
''Kırk asırlık Türk yurdu düşman elinde esir kalamaz!'' ve ''Hatay benim şahsi meselemdir.''
sözleri aşağıdaki Atatürk ilkelerinden en çok hangisinin tavizsiz bir yansımasıdır?',
   'Mustafa Kemal Atatürk''ün Hatay meselesi için söylediği;
''Kırk asırlık Türk yurdu düşman elinde esir kalamaz!'' ve ''Hatay benim şahsi meselemdir.''
sözleri aşağıdaki Atatürk ilkelerinden en çok hangisinin tavizsiz bir yansımasıdır?',
   '{"options": ["Devletçilik", "Milliyetçilik ve Bağımsızlık", "Laiklik", "İnkılapçılık", "Batıcılık"], "correctIndex": 1}'::jsonb,
   '{"options": ["Devletçilik", "Milliyetçilik ve Bağımsızlık", "Laiklik", "İnkılapçılık", "Batıcılık"], "correctIndex": 1}'::jsonb,
   'Atatürk''ün sağlığını hiçe sayarak Adana ve Mersin''e gidip askeri tatbikat yaptırması, Hatay''daki Türk soydaşlarını kurtarma azmi doğrudan ''Milliyetçilik ve Milli Bağımsızlık'' ilkesinin şahikasıdır.',
   'Atatürk''ün sağlığını hiçe sayarak Adana ve Mersin''e gidip askeri tatbikat yaptırması, Hatay''daki Türk soydaşlarını kurtarma azmi doğrudan ''Milliyetçilik ve Milli Bağımsızlık'' ilkesinin şahikasıdır.',
   'Toprak kazanma ve soydaşları koruma gayreti tartışmasız biçimde Milliyetçiliktir.',
   'Toprak kazanma ve soydaşları koruma gayreti tartışmasız biçimde Milliyetçiliktir.'),
  ('681cbcdb-54fc-4a9b-84b6-512eccaeee4f',
   'Lozan Barış Konferansı görüşmeleri sırasında İtilaf Devletleri''nin İstanbul Hükümeti ile TBMM Hükümeti''ni birlikte davet ederek Türk tarafında ikilik yaratmak istemesi üzerine 1 Kasım 1922 tarihinde TBMM tarafından alınan tarihi karar hangisidir?',
   'İtilaf Devletleri''nin Lozan Barış Konferansı''na İstanbul Hükümeti ile TBMM Hükümeti''ni birlikte davet ederek Türk tarafında ikilik yaratmak istemesi üzerine 1 Kasım 1922 tarihinde TBMM tarafından alınan tarihi karar hangisidir?',
   '{"options": ["Cumhuriyetin ilan edilmesi", "Halifeliğin kaldırılması", "Saltanatın kaldırılması", "Ankara''nın başkent yapılması", "Takrir-i Sükun Kanunu''nun kabulü"], "correctIndex": 2}'::jsonb,
   '{"options": ["Cumhuriyetin ilan edilmesi", "Halifeliğin kaldırılması", "Saltanatın kaldırılması", "Ankara''nın başkent yapılması", "Takrir-i Sükun Kanunu''nun kabulü"], "correctIndex": 2}'::jsonb,
   '1 Kasım 1922''de TBMM saltanatı kaldırarak 623 yıllık Osmanlı Devleti''nin siyasi varlığına resmen son vermiştir. Halifelik ise siyasi yetkilerinden arındırılarak sembolik olarak devam ettirilmiştir.',
   '1 Kasım 1922''de TBMM saltanatı kaldırarak 623 yıllık Osmanlı Devleti''nin siyasi varlığına resmen son vermiştir. Halifelik ise siyasi yetkilerinden arındırılarak sembolik olarak devam ettirilmiştir.',
   'Saltanat 1 Kasım 1922''de; halifelik ise 3 Mart 1924''te kaldırılmıştır. İkisi aynı gün kaldırılmamıştır.',
   'Saltanat 1 Kasım 1922''de; halifelik ise 3 Mart 1924''te kaldırılmıştır. İkisi aynı gün kaldırılmamıştır.'),
  ('6e46a4d4-d437-492f-af4a-77f6f7d7ef6d',
   'Mustafa Kemal Atatürk''ün cumhurbaşkanlığı döneminde (1923-1938) görev yapan TBMM Başkanları arasında aşağıdakilerden hangisi yer almaz?',
   'Mustafa Kemal Atatürk''ün cumhurbaşkanlığı döneminde (1923-1938) aşağıdakilerden hangisi TBMM Başkanlığı yapmıştır?',
   '{"options": ["Fevzi Çakmak", "Ali Fethi Okyar", "Kazım Özalp", "Abdülhalik Renda", "İsmet İnönü"], "correctIndex": 0}'::jsonb,
   '{"options": ["Abdülhalik Renda", "Fevzi Çakmak", "Celal Bayar", "Recep Peker", "İsmet İnönü"], "correctIndex": 0}'::jsonb,
   'Fevzi Çakmak ordunun başındadır (Genelkurmay Başkanıdır), hiçbir zaman TBMM Başkanlığı yapmamıştır. Atatürk döneminde TBMM Başkanlığı yapanlar: Ali Fethi Okyar (ilk başkan), Kazım Özalp ve Abdülhalik Renda''dır.',
   'Atatürk''ün cumhurbaşkanlığı döneminde TBMM Başkanlığı yapanlar Ali Fethi Okyar, Kazım Özalp ve Abdülhalik Renda''dır. Renda 1935''ten itibaren uzun yıllar bu görevi sürdürmüştür.',
   'Mareşal Fevzi Çakmak 1921''den 1944''e kadar aralıksız Genelkurmay Başkanlığı yapmıştır; meclis başkanı olmamıştır.',
   'İsmet İnönü, Celal Bayar ve Recep Peker dönemin tanınmış devlet adamları oldukları için akla gelebilir; ancak bu dönemde TBMM Başkanlığı yapmamışlardır. Fevzi Çakmak ise Genelkurmay Başkanıdır.'),
  ('71486614-4eb7-471e-9708-1807d62830af',
   '1930 yılında Dr. Refik Saydam''ın Sağlık Bakanlığı döneminde kurulan, aşı ve serum üreterek bulaşıcı hastalıklarla (tifo, kolera, kuduz) mücadelede dünyaca ünlü bir merkez haline gelen sağlık enstitüsü hangisidir?',
   '1928 yılında Dr. Refik Saydam''ın Sağlık Bakanlığı döneminde kurulan, aşı ve serum üreterek bulaşıcı hastalıklarla (tifo, kolera, kuduz) mücadelede dünyaca ünlü bir merkez haline gelen sağlık enstitüsü hangisidir?',
   '{"options": ["Numune Hastanesi", "Refik Saydam Hıfzıssıhha Enstitüsü", "Hilal-i Ahmer Cemiyeti", "Verem Savaş Dispanseri", "Yeşilay Cemiyeti"], "correctIndex": 1}'::jsonb,
   '{"options": ["Numune Hastanesi", "Refik Saydam Hıfzıssıhha Enstitüsü", "Hilal-i Ahmer Cemiyeti", "Verem Savaş Dispanseri", "Yeşilay Cemiyeti"], "correctIndex": 1}'::jsonb,
   'Refik Saydam Hıfzıssıhha Enstitüsü, Cumhuriyetin aşı ve koruyucu sağlık politikasının kalesidir. Çin''e dahi kolera aşısı gönderecek düzeyde uluslararası başarı sağlamıştır.',
   'Refik Saydam Hıfzıssıhha Enstitüsü, Cumhuriyetin aşı ve koruyucu sağlık politikasının kalesidir. Çin''e dahi kolera aşısı gönderecek düzeyde uluslararası başarı sağlamıştır.',
   'Refik Saydam Türkiye Cumhuriyeti''nin ilk ve efsanevi Sağlık Bakanı''dır; enstitü onun adını taşır.',
   'Refik Saydam Türkiye Cumhuriyeti''nin ilk ve efsanevi Sağlık Bakanı''dır; enstitü onun adını taşır.'),
  ('7bef7bfc-88df-43e1-863b-e4affd325f24',
   'Osmanlı Beyliği''nin kısa sürede büyüyüp cihanşümul bir imparatorluğa dönüşmesinde jeopolitik konumunun yanı sıra uyguladığı istimalet (hoşgörü) ve iskân siyaseti belirleyici olmuştur. Ayrıca kuruluş yıllarında özellikle Bizans tekfurları ile çatışmaktan kaçınarak ''görünüşte dostça geçinme'' anlamına gelen bir dış politika taktiği izlenmiştir.

Osmanlı Devleti''nin kuruluş döneminde Bizans yerel yöneticileriyle uyguladığı bu uzlaşmacı ve esnek diplomatik taktiğe ne ad verilirdi?',
   'Osmanlı Beyliği''nin kısa sürede büyüyüp cihanşümul bir imparatorluğa dönüşmesinde jeopolitik konumunun yanı sıra uyguladığı istimalet (hoşgörü) ve iskân siyaseti belirleyici olmuştur. Ayrıca kuruluş yıllarında özellikle Bizans tekfurları ile çatışmaktan kaçınarak ''görünüşte dostça geçinme'' anlamına gelen bir dış politika taktiği izlenmiştir.

Osmanlı Devleti''nin kuruluş döneminde Bizans yerel yöneticileriyle uyguladığı bu uzlaşmacı ve esnek diplomatik taktiğe ne ad verilirdi?',
   '{"options": ["İstimalet", "Müdahale", "Müdârâ", "İskân", "Dirlik"], "correctIndex": 2}'::jsonb,
   '{"options": ["İstimalet", "Müdahale", "Müdârâ", "İskân", "Dirlik"], "correctIndex": 2}'::jsonb,
   'Müdârâ, Osmanlı Devleti''nin kuruluş yıllarında henüz askeri gücünün yetersiz olduğu evrede Bizans tekfurları ile iyi geçinme, durumu idare etme ve görünüşte dostane diplomasi yürütme siyasetine verilen addır. İstimalet ise fethedilen gayrimüslim halkın gönlünü kazanmaya dönük adalet ve hoşgörü politikasıdır.',
   'Müdârâ, Osmanlı Devleti''nin kuruluş yıllarında henüz askeri gücünün yetersiz olduğu evrede Bizans tekfurları ile iyi geçinme, durumu idare etme ve görünüşte dostane diplomasi yürütme siyasetine verilen addır. İstimalet ise fethedilen gayrimüslim halkın gönlünü kazanmaya dönük adalet ve hoşgörü politikasıdır.',
   'ÖSYM İstimalet (hoşgörü/kalp kazanma) ile Müdârâ (tekfurlarla görünüşte dostça geçinme taktiği) kavramlarını karşılaştırarak adayları yanıltır. Ramazan Yetgin notlarında "Müdârâ = Görünüşte dostça geçinme" şeklinde özel bir uyarıyla vurgulanmıştır.',
   'İstimalet (hoşgörüyle halkın gönlünü kazanma) ile Müdârâ (tekfurlarla görünüşte dostça geçinme) karıştırılır. Davranışın kime ve hangi amaçla yöneldiğine bakılmalıdır.'),
  ('9013cea0-0465-4f89-a796-907d4fb7b263',
   'Osmanlı aydınlarının ve vakanüvislerinin 17. yüzyıl için "Tereddi ve Tegayyür" (Bozulma ve Yozlaşma) tabirini kullandıkları Duraklama Dönemi''ne girilmesinde;

Aşağıdakilerden hangisi devletin iç dinamiklerinden kaynaklanan bir neden değil, dış (harici) bir neden olarak kabul edilir?',
   'Osmanlı aydınlarının ve vakanüvislerinin 17. yüzyıl için "Tereddi ve Tegayyür" (Bozulma ve Yozlaşma) tabirini kullandıkları Duraklama Dönemi''ne girilmesinde;

Aşağıdakilerden hangisi devletin iç dinamiklerinden kaynaklanan bir neden değil, dış (harici) bir neden olarak kabul edilir?',
   '{"options": ["Sancağa çıkma usulünün kaldırılarak tecrübesiz şehzadelerin ve küçük yaştaki çocukların tahta geçmesi", "Beşik ulemalığı sisteminin getirilmesiyle medreselerde eğitimin bozulması", "Tımar sisteminin bozulmasıyla eyalet ordusunun dağılması ve Celali isyanlarının çıkması", "Saray kadınlarının ve ocak ağalarının devlet yönetimine müdahale etmesi", "İmparatorluğun sınırlarının okyanuslar, çöller ve güçlü devletler gibi doğal sınırlara ulaşması"], "correctIndex": 4}'::jsonb,
   '{"options": ["Sancağa çıkma usulünün kaldırılarak tecrübesiz şehzadelerin ve küçük yaştaki çocukların tahta geçmesi", "Beşik ulemalığı sisteminin getirilmesiyle medreselerde eğitimin bozulması", "Tımar sisteminin bozulmasıyla eyalet ordusunun dağılması ve Celali isyanlarının çıkması", "Saray kadınlarının ve ocak ağalarının devlet yönetimine müdahale etmesi", "İmparatorluğun sınırlarının okyanuslar, çöller ve güçlü devletler gibi doğal sınırlara ulaşması"], "correctIndex": 4}'::jsonb,
   'İmparatorluğun sınırlarının çöl, okyanus, dağlar veya güçlü Avusturya/İran gibi "doğal sınırlara ulaşması", duraklamanın iç bünyeden değil coğrafi ve jeopolitik dış koşullarından kaynaklanan dış nedenidir. Diğer şıklar iç nedenlerdir.',
   'İmparatorluğun sınırlarının çöl, okyanus, dağlar veya güçlü Avusturya/İran gibi "doğal sınırlara ulaşması", duraklamanın iç bünyeden değil coğrafi ve jeopolitik dış koşullarından kaynaklanan dış nedenidir. Diğer şıklar iç nedenlerdir.',
   'Ramazan Yetgin notlarında özel uyarı: "Doğal sınırlara ulaşılması iç neden değil, dış nedendir!" Adaylar bu detayı gözden kaçırıp iç neden zannedebilir.',
   'Doğal sınırlara ulaşılması iç neden değil, dış nedendir. Bu ayrımı kaçıran aday onu da iç nedenler arasında sayar.'),
  ('9705cbdb-6179-4a17-a11f-161d10252e6d',
   '1932 yılında Milletler Cemiyeti''nin teşvikiyle başlatılan ve Türkiye''nin ilk güzellik kraliçesi seçildikten sonra Belçika''da düzenlenen yarışmada ''Dünya Güzellik Kraliçesi'' (Miss Universe) seçilen Türk kadını kimdir?',
   '1932 yılında Türkiye güzeli seçildikten sonra Belçika''da düzenlenen yarışmada Dünya Güzeli seçilen Türk kadını kimdir?',
   '{"options": ["Keriman Halis (Ece)", "Afife Jale", "Safiye Ayla", "Sabiha Gökçen", "Müfide İlhan"], "correctIndex": 0}'::jsonb,
   '{"options": ["Keriman Halis (Ece)", "Afife Jale", "Safiye Ayla", "Sabiha Gökçen", "Müfide İlhan"], "correctIndex": 0}'::jsonb,
   'Keriman Halis, 1932''de Belçika''da yapılan yarışmada Dünya Güzeli seçilmiştir. Atatürk kendisine ''Ece'' soyadını vermiştir.',
   'Keriman Halis, 1932''de Belçika''da yapılan yarışmada Dünya Güzeli seçilmiştir. Atatürk kendisine ''Ece'' soyadını vermiştir.',
   'Afife Jale ilk kadın tiyatro oyuncusudur; Keriman Halis Ece ise ilk dünya güzellik kraliçemizdir.',
   'Afife Jale ilk kadın tiyatro oyuncusudur; Keriman Halis Ece ise ilk dünya güzellik kraliçemizdir.'),
  ('9ea9c15f-9236-5dd2-9ffb-4f4906cb2588',
   '1924 Anayasası’nda yapılan değişikliklerin kronolojik sırası düşünüldüğünde aşağıdakilerden hangisi **en son** gerçekleşmiştir?',
   '1924 Anayasası’nda yapılan değişikliklerin kronolojik sırası düşünüldüğünde aşağıdakilerden hangisi **en son** gerçekleşmiştir?',
   '{"options": ["''Devletin dini İslam’dır'' hükmünün anayasadan çıkarılması", "Kadınlara milletvekili seçme ve seçilme hakkının tanınması", "Atatürk’ün 6 ilkesinin anayasaya eklenmesi", "Milletvekili yemin şeklinin ''vallahi'' yerine ''namusum üzerine'' olarak değiştirilmesi", "21 yaşından 22 yaşına seçmen yaşı düzenlemesi"], "correctIndex": 2}'::jsonb,
   '{"options": ["''Devletin dini İslam’dır'' hükmünün anayasadan çıkarılması", "Kadınlara milletvekili seçme ve seçilme hakkının tanınması", "Atatürk’ün 6 ilkesinin anayasaya eklenmesi", "Milletvekili yemin şeklinin ''vallahi'' yerine ''namusum üzerine'' olarak değiştirilmesi", "Seçmen yaşının 18''den 22''ye yükseltilmesi"], "correctIndex": 2}'::jsonb,
   '1924 Anayasası’nda: 1928’de ''Devletin dini İslam’dır'' maddesi çıkarıldı ve yemin değişti (A, D); 1934’te kadınlara milletvekili seçme-seçilme hakkı verildi (B, aynı yıl seçmen yaşı da 22 oldu); **1937 yılında** ise 6 Atatürk ilkesi anayasaya girerek Türkiye Cumhuriyeti’nin temel nitelikleri oldu (C).',
   '1924 Anayasası’nda: 1928’de ''Devletin dini İslam’dır'' maddesi çıkarıldı ve yemin değişti (A, D); 1934’te kadınlara milletvekili seçme-seçilme hakkı verildi (B, aynı yıl seçmen yaşı da 22 oldu); **1937 yılında** ise 6 Atatürk ilkesi anayasaya girerek Türkiye Cumhuriyeti’nin temel nitelikleri oldu (C).',
   'B şıkkı (1934) sıkça son değişiklik sanılır; oysa 6 ilkenin anayasaya girmesi 5 Şubat 1937 tarihindedir.',
   'B şıkkı (1934) sıkça son değişiklik sanılır; oysa 6 ilkenin anayasaya girmesi 5 Şubat 1937 tarihindedir.'),
  ('a546f69e-26e2-4368-b0a6-922df4fc4d94',
   'Osmanlı Devleti''nde kamu hizmetlerinin, bayındırlık işlerinin ve sosyal yardımlaşmanın finansmanı büyük ölçüde vakıf sistemiyle karşılanırdı.

Deprem, yangın, sel gibi doğal afetlerde hasar gören cami ve köprülerin onarılması, savaş zamanı ordunun acil ihtiyaçlarının karşılanması ve olağanüstü durumlarda vergisini ödeyemeyen yoksul köylüye kredi verilmesi amacıyla kurulan özel vakıf türü aşağıdakilerden hangisidir?',
   'Osmanlı Devleti''nde kamu hizmetlerinin, bayındırlık işlerinin ve sosyal yardımlaşmanın finansmanı büyük ölçüde vakıf sistemiyle karşılanırdı.

Deprem, yangın, sel gibi doğal afetlerde hasar gören cami ve köprülerin onarılması, savaş zamanı ordunun acil ihtiyaçlarının karşılanması ve olağanüstü durumlarda vergisini ödeyemeyen yoksul köylüye kredi verilmesi amacıyla kurulan özel vakıf türü aşağıdakilerden hangisidir?',
   '{"options": ["Mülk Vakfı", "Zürri Vakıf", "Darüşşafaka Vakfı", "Gureba Vakfı", "Avarız Vakfı"], "correctIndex": 4}'::jsonb,
   '{"options": ["Mülk Vakfı", "Zürri Vakıf", "Darüşşafaka Vakfı", "Gureba Vakfı", "Avarız Vakfı"], "correctIndex": 4}'::jsonb,
   'Avarız, olağanüstü durum anlamına gelir. Mahalle ve köylerde olağanüstü zamanlarda ortaya çıkan acil harcamaları, afet zararlarını ve fakirlerin vergilerini karşılamak üzere kurulan sandıklara Avarız Vakfı / Avarız Sandığı denirdi.',
   'Avarız, olağanüstü durum anlamına gelir. Mahalle ve köylerde olağanüstü zamanlarda ortaya çıkan acil harcamaları, afet zararlarını ve fakirlerin vergilerini karşılamak üzere kurulan sandıklara Avarız Vakfı / Avarız Sandığı denirdi.',
   'Avarız kelimesi sınavda genellikle "olağanüstü hal vergisi" olarak bilinir. Ramazan Yetgin notlarında vurgulanan Avarız Vakfı ise bu olağanüstü durumlara müdahale eden özel vakıf yapısıdır.',
   '"Avarız" çoğunlukla olağanüstü hâl vergisi olarak bilinir. Avarız Vakfı ise afet ve beklenmedik ihtiyaçları karşılamak için kurulan vakıftır.'),
  ('a622bf64-d361-45ed-af30-ab001caa8ac8',
   'Eski Türk devletlerinde kurultay meclisleri devletlerin siyasi ve kültürel yapılarına göre farklı isimlerle anılmıştır.

Aşağıdaki Türk devleti ve kullandığı meclis ismi eşleştirmelerinden hangisi yanlıştır?',
   'Eski Türk devletlerinde kurultay meclisleri devletlerin siyasi ve kültürel yapılarına göre farklı isimlerle anılmıştır.

Aşağıdaki Türk devleti ve kullandığı meclis ismi eşleştirmelerinden hangisi yanlıştır?',
   '{"options": ["Peçenekler  →  Komenton", "Tuna Bulgarları  →  Millet Meclisi", "Avrupa Hunları  →  Seçkinler Meclisi", "Hazarlar  →  İhtiyarlar Meclisi", "Tabgaçlar  →  Toy Meclisi"], "correctIndex": 4}'::jsonb,
   '{"options": ["Peçenekler  →  Komenton", "Tuna Bulgarları  →  Millet Meclisi", "Avrupa Hunları  →  Seçkinler Meclisi", "Hazarlar  →  İhtiyarlar Meclisi", "Tabgaçlar  →  Toy Meclisi"], "correctIndex": 4}'::jsonb,
   'Kuzey Çin''de 200 yıl egemen olan Türk devleti Tabgaçlar''ın meclisine "Nazırlar Meclisi" adı verilirdi. Toy Meclisi genel Türk kurultayıdır.
- Peçenekler: Komenton
- Tuna Bulgarları: Millet Meclisi
- Avrupa Hunları: Seçkinler Meclisi
- Hazarlar: İhtiyarlar Meclisi
- Tabgaçlar: Nazırlar Meclisi',
   'Kuzey Çin''de 200 yıl egemen olan Türk devleti Tabgaçlar''ın meclisine "Nazırlar Meclisi" adı verilirdi. Toy Meclisi genel Türk kurultayıdır.
- Peçenekler: Komenton
- Tuna Bulgarları: Millet Meclisi
- Avrupa Hunları: Seçkinler Meclisi
- Hazarlar: İhtiyarlar Meclisi
- Tabgaçlar: Nazırlar Meclisi',
   'ÖSYM son yıllarda Peçeneklerin meclisi olan "Komenton"u veya Hazarların "İhtiyarlar Meclisi"ni doğrudan eşleştirme sorusu olarak sormaktadır. Tabgaçların Nazırlar Meclisi Ramazan Yetgin notlarında özel uyarıyla vurgulanan kritik bir detaydır.',
   '"Toy" genel meclis adı olduğu için her Türk devletine yakıştırılabilir. Peçeneklerde Komenton, Hazarlarda İhtiyarlar Meclisi, Tabgaçlarda Nazırlar Meclisi adları ayırt edilmelidir.'),
  ('a86dc2d5-6dca-49c0-86cf-17a1a8d65d7b',
   'Osmanlı Devleti''nden kalan Sanayi-i Nefise Mektebi (Güzel Sanatlar Okulu), Cumhuriyet döneminde modernize edilerek 1928 yılında hangi saygın yükseköğretim kurumuna dönüştürülmüştür?',
   'Osmanlı Devleti''nden kalan Sanayi-i Nefise Mektebi (Güzel Sanatlar Okulu), Cumhuriyet döneminde modernize edilerek 1928 yılında hangi saygın yükseköğretim kurumuna dönüştürülmüştür?',
   '{"options": ["Marmara Güzel Sanatlar Fakültesi", "Gazi Eğitim Enstitüsü", "Musiki Muallim Mektebi", "Devlet Konservatuvarı", "Mimar Sinan Güzel Sanatlar Akademisi"], "correctIndex": 4}'::jsonb,
   '{"options": ["Marmara Güzel Sanatlar Fakültesi", "Gazi Eğitim Enstitüsü", "Musiki Muallim Mektebi", "Devlet Konservatuvarı", "Güzel Sanatlar Akademisi"], "correctIndex": 4}'::jsonb,
   'Osman Hamdi Bey''in 1882''de kurduğu Sanayi-i Nefise Mektebi, Cumhuriyet döneminde ''Güzel Sanatlar Akademisi''ne (günümüzde Mimar Sinan Güzel Sanatlar Üniversitesi) dönüştürülmüştür.',
   'Osman Hamdi Bey''in 1882''de kurduğu Sanayi-i Nefise Mektebi, Cumhuriyet döneminde ''Güzel Sanatlar Akademisi''ne (günümüzde Mimar Sinan Güzel Sanatlar Üniversitesi) dönüştürülmüştür.',
   'Musiki Muallim Mektebi müzik öğretmeni yetiştirmek için Ankara''da açılmıştır; Sanayi-i Nefise ise Mimar Sinan Güzel Sanatlar''a dönüşmüştür.',
   'Musiki Muallim Mektebi müzik öğretmeni yetiştirmek için Ankara''da açılmıştır; Sanayi-i Nefise ise Güzel Sanatlar Akademisi''ne dönüşmüştür; kurum ''Mimar Sinan'' adını sonraki yıllarda almıştır.'),
  ('ae7479c2-e2c2-4cdd-843b-82ab9fa7ac29',
   'Mondros Ateşkes Antlaşması''ndan sonra başlayan işgallere karşı Türk milletinin gösterdiği ilk tepkilerle ilgili aşağıdaki eşleştirmelerden hangisi yanlıştır?',
   'Mondros Ateşkes Antlaşması''ndan sonra başlayan işgallere karşı Türk milletinin gösterdiği ilk tepkilerle ilgili aşağıdaki eşleştirmelerden hangisi yanlıştır?',
   '{"options": ["İzmir''in işgalinin ilk protesto edildiği miting  →  Sultanahmet Mitingi", "Mondros''tan sonra ilk işgal edilen Osmanlı toprağı  →  Musul (İngiltere)", "Mondros''tan sonra Anadolu sınırları içinde ilk işgal edilen yer  →  Hatay-Dörtyol (Fransa)", "İşgallere karşı ilk silahlı halk direnişinin başladığı yer  →  Hatay-Dörtyol (Kara Hasan Paşa)", "İzmir''in işgaline karşı ilk kurşunu atan gazeteci  →  Hasan Tahsin (Osman Nevres)"], "correctIndex": 0}'::jsonb,
   '{"options": ["İzmir''in işgalinin ilk protesto edildiği miting  →  Sultanahmet Mitingi", "Mondros''tan sonra ilk işgal edilen Osmanlı toprağı  →  Musul (İngiltere)", "Mondros''tan sonra Anadolu sınırları içinde ilk işgal edilen yer  →  Hatay-Dörtyol (Fransa)", "İşgallere karşı ilk silahlı halk direnişinin başladığı yer  →  Hatay-Dörtyol (Kara Hasan Paşa)", "İzmir''in işgaline karşı ilk kurşunu atan gazeteci  →  Hasan Tahsin (Osman Nevres)"], "correctIndex": 0}'::jsonb,
   'İzmir''in işgalinin ilk protesto edildiği yer İstanbul değil; Mustafa Kemal''in talimatıyla düzenlenen Havza Mitingidir (Havza Genelgesi sonrası). Sultanahmet ve Kadıköy mitingleri (Halide Edip''in konuştuğu) Havza''dan sonra yapılmıştır.',
   'Sultanahmet Mitingi İzmir''in işgalini protesto eden ilk miting değildir. İşgalden önceki gece İzmir''de Maşatlık''ta toplanılmış, İstanbul''da da 19 Mayıs 1919''daki Fatih Mitingi 23 Mayıs''taki Sultanahmet Mitingi''nden önce yapılmıştır.',
   'Ramazan Yetgin notlarında kalın altı çizili uyarı: "İzmir''in işgalinin ilk protesto edildiği yer Havza''dır!" Sultanahmet en kalabalık olanıdır ama ilk değildir.',
   'Sultanahmet Mitingi kalabalığı ve Halide Edip''in konuşmasıyla akılda kaldığı için ''ilk miting'' sanılır. İzmir''in işgaline yönelik tepkiler bu mitingden önce başlamıştır.'),
  ('b376b2c6-29bc-4181-9b0a-9aad17353869',
   'Büyük Selçuklu Devleti''nde bulunmayıp yalnızca Anadolu Selçuklu Devleti''nde teşkilatlanan; ülke genelindeki ikta topraklarının dağıtımı, tahrir defterlerinin tutulması, mülk ve vakıf arazilerinin tahsisinden sorumlu olan ve Osmanlı Devleti''ndeki Nişancı makamının temeli kabul edilen divan ve başındaki görevli aşağıdakilerden hangisidir?',
   'Büyük Selçuklu Devleti''nde bulunmayıp yalnızca Anadolu Selçuklu Devleti''nde teşkilatlanan; ülke genelindeki ikta topraklarının dağıtımı, tahrir defterlerinin tutulması, mülk ve vakıf arazilerinin tahsisinden sorumlu olan ve Osmanlı Devleti''ndeki Nişancı makamının temeli kabul edilen divan ve başındaki görevli aşağıdakilerden hangisidir?',
   '{"options": ["Divan-ı Pervane – Pervaneci", "Divan-ı İstifa – Müstevfi", "Divan-ı Arz – Emir-i Arz", "Divan-ı Berid – Sahib-i Berid", "Divan-ı Tuğra – Münşi"], "correctIndex": 0}'::jsonb,
   '{"options": ["Divan-ı Pervane – Pervaneci", "Divan-ı İstifa – Müstevfi", "Divan-ı Arz – Emir-i Arz", "Divan-ı Berid – Sahib-i Berid", "Divan-ı Tuğra – Münşi"], "correctIndex": 0}'::jsonb,
   'Divan-ı Pervane ve başındaki Pervaneci, yalnızca Anadolu Selçuklu Devleti''nde var olan özel bir divandır. İkta topraklarının kaydını tutar, dağıtır ve beratlarını hazırlar. Bu makam Osmanlı''daki Nişancı''nın Selçuklu karşılığıdır (Muineddin Pervane bu makamın en bilinen simasıdır).',
   'Divan-ı Pervane ve başındaki Pervaneci, yalnızca Anadolu Selçuklu Devleti''nde var olan özel bir divandır. İkta topraklarının kaydını tutar, dağıtır ve beratlarını hazırlar. Bu makam Osmanlı''daki Nişancı''nın Selçuklu karşılığıdır (Muineddin Pervane bu makamın en bilinen simasıdır).',
   'Ramazan Yetgin notlarında ünlemle belirtilen "KPSS Kesin Soru" başlığıdır. Aday Divan-ı Pervane''nin Büyük Selçuklu''da da olduğunu zanneder; oysa sadece Türkiye Selçukluları''na özgüdür.',
   'Aday Pervane Divanı''nın Büyük Selçuklu''da da bulunduğunu sanabilir; bu divan Türkiye (Anadolu) Selçuklularına özgüdür.'),
  ('b6f4174a-2743-4f68-b22d-1876bc8f37e3',
   '3 Mart 1924 Tevhid-i Tedrisat Kanunu''ndan sonra 2 Mart 1926 tarihinde çıkarılan ve ilk, orta ve lise eğitiminin esaslarını belirleyen, müfredatı çağdaşlaştıran, yabancı dillerde eğitim veren okulları denetim altına alan kanun aşağıdakilerden hangisidir?',
   '3 Mart 1924 Tevhid-i Tedrisat Kanunu''ndan sonra 22 Mart 1926 tarihinde çıkarılan ve ilk, orta ve lise eğitiminin esaslarını belirleyen, müfredatı çağdaşlaştıran, yabancı dillerde eğitim veren okulları denetim altına alan kanun aşağıdakilerden hangisidir?',
   '{"options": ["Maarif Teşkilatı Hakkında Kanun", "Millet Mektepleri Kanunu", "Köy Enstitüleri Kanunu", "Tevhid-i Tedrisat Kanunu", "Harf İnkılabı Kanunu"], "correctIndex": 0}'::jsonb,
   '{"options": ["Maarif Teşkilatı Hakkında Kanun", "Millet Mektepleri Kanunu", "Köy Enstitüleri Kanunu", "Tevhid-i Tedrisat Kanunu", "Harf İnkılabı Kanunu"], "correctIndex": 0}'::jsonb,
   'Maarif Teşkilatı Hakkında Kanun (1926), Türkiye''deki eğitim kademelerini, öğretmen atamalarını ve ders müfredatlarını laik ve milli esaslara bağlayan temel eğitim nizamnamesidir.',
   'Maarif Teşkilatı Hakkında Kanun (1926), Türkiye''deki eğitim kademelerini, öğretmen atamalarını ve ders müfredatlarını laik ve milli esaslara bağlayan temel eğitim nizamnamesidir.',
   'Tevhid-i Tedrisat birlik kanunudur; maarifin iç teşkilatlanması ve müfredat yapısı ise 1926 Maarif Teşkilatı Kanunu iledir.',
   'Tevhid-i Tedrisat birlik kanunudur; maarifin iç teşkilatlanması ve müfredat yapısı ise 1926 Maarif Teşkilatı Kanunu iledir.'),
  ('b7ea3fc8-ba13-4eb8-899c-fe05d237a766',
   'İslamiyet öncesi Türklerin dini inanışları ve defin gelenekleriyle ilgili çeşitli kavramlar bulunmaktadır.

Aşağıdakilerden hangisi eski Türklerde ölümden sonra yaşamın (ahiret hayatının) varlığına doğrudan bir kanıt olarak GÖSTERİLEMEZ?',
   'İslamiyet öncesi Türklerin dini inanışları ve defin gelenekleriyle ilgili çeşitli kavramlar bulunmaktadır.

Aşağıdakilerden hangisi eski Türklerde ölümden sonra yaşamın (ahiret hayatının) varlığına doğrudan bir kanıt olarak GÖSTERİLEMEZ?',
   '{"options": ["Cenazenin ardından ölen kişinin arkasından \"Yuğ\" adı verilen yas ve cenaze törenlerinin düzenlenmesi", "Ölen kişinin mezarına hayattayken öldürdüğü düşman sayısı kadar taştan yontulmuş \"Balbal\" dikilmesi", "Mezar odaları olan \"Kurgan\"lara ölünün eşyaları, silahları ve atıyla birlikte gömülmesi", "İyilerin gideceğine inanılan cennet kavramı için \"Uçmağ\", kötülerin gideceği cehennem için \"Tamu\" tabirlerinin kullanılması", "Ölen kişinin cesedinin kefenlenerek (\"eşük\") mezar odasında koruma altına alınması"], "correctIndex": 0}'::jsonb,
   '{"options": ["Cenazenin ardından ölen kişinin arkasından \"Yuğ\" adı verilen yas ve cenaze törenlerinin düzenlenmesi", "Ölen kişinin mezarına hayattayken öldürdüğü düşman sayısı kadar taştan yontulmuş \"Balbal\" dikilmesi", "Mezar odaları olan \"Kurgan\"lara ölünün eşyaları, silahları ve atıyla birlikte gömülmesi", "İyilerin gideceğine inanılan cennet kavramı için \"Uçmağ\", kötülerin gideceği cehennem için \"Tamu\" tabirlerinin kullanılması", "Ölen kişinin cesedinin kefenlenerek (\"eşük\") mezar odasında koruma altına alınması"], "correctIndex": 0}'::jsonb,
   'Yuğ törenleri, sadece bir cenaze ve matem merasimidir; ölen bir yakının ardından üzüntüyü ifade etmek için yapılır. Yuğ töreninin yapılması tek başına ölümden sonra bir yaşam (ahiret) olduğuna kanıt oluşturmaz; dünyevi bir keder ritüelidir. Oysa Kurgan''a eşya koymak, Uçmağ (cennet), Tamu (cehennem) ve Balbal (ahirette hizmet edeceğine inanılan heykeller) doğrudan ahiret inancının kanıtıdır.',
   'Yuğ törenleri, sadece bir cenaze ve matem merasimidir; ölen bir yakının ardından üzüntüyü ifade etmek için yapılır. Yuğ töreninin yapılması tek başına ölümden sonra bir yaşam (ahiret) olduğuna kanıt oluşturmaz; dünyevi bir keder ritüelidir. Oysa Kurgan''a eşya koymak, Uçmağ (cennet), Tamu (cehennem) ve Balbal (ahirette hizmet edeceğine inanılan heykeller) doğrudan ahiret inancının kanıtıdır.',
   'ÖSYM''nin en meşhur mantık sorusudur. Ramazan Yetgin notlarında da kural olarak belirtilmiştir: "Yuğ = Ahiret inancı kanıtı değildir! Kurgan, Balbal, Uçmağ, Tamu = Ahiret inancı kanıtıdır."',
   'Kurgan, balbal ve Uçmağ-Tamu inancı ölümden sonraki yaşama işaret eder. Yuğ ise ölenin ardından yapılan yas törenidir; bu soruda ahiret inancının kanıtı sayılmaz.'),
  ('d9c45076-cc73-4616-a5bb-47781c45e236',
   'Anadolu Selçuklu Devleti ticareti canlandırmak ve Anadolu''yu uluslararası bir ticaret üssü haline getirmek amacıyla kapsamlı iktisadi politikalar uygulamıştır.

Aşağıdakilerden hangisi Anadolu Selçuklu Devleti''nin ticareti geliştirmeye yönelik uygulamalarından biri değildir?',
   'Anadolu Selçuklu Devleti ticareti canlandırmak ve Anadolu''yu uluslararası bir ticaret üssü haline getirmek amacıyla kapsamlı iktisadi politikalar uygulamıştır.

Aşağıdakilerden hangisi Anadolu Selçuklu Devleti''nin ticareti geliştirmeye yönelik uygulamalarından biri değildir?',
   '{"options": ["Kervanları haydutlarca soyulan veya batan tüccarların zararlarını devlet hazinesinden karşılayarak dünyada ilk kez devlet sigortacılığını başlatmaları", "Sinop, Antalya, Alanya (Alaiye) limanlarını fethedip Kırım''ın Sudak Limanı''na deniz aşırı sefer düzenlemeleri", "Venedik ve Kıbrıs Krallığı ile ticaret antlaşmaları yapıp düşük gümrük tarifesi uygulamaları", "Kayseri''de dünyanın ilk uluslararası fuarlarından biri olan ''Yabanlu Pazarı''nı kurmaları", "Düyun-u Umumiye İdaresi''ni kurarak yabancı tüccarların borçlarını tahsil etmelerine imkân tanımaları"], "correctIndex": 4}'::jsonb,
   '{"options": ["Kervanları haydutlarca soyulan veya batan tüccarların zararlarını devlet hazinesinden karşılayarak dünyada ilk kez devlet sigortacılığını başlatmaları", "Sinop, Antalya, Alanya (Alaiye) limanlarını fethedip Kırım''ın Sudak Limanı''na deniz aşırı sefer düzenlemeleri", "Venedik ve Kıbrıs Krallığı ile ticaret antlaşmaları yapıp düşük gümrük tarifesi uygulamaları", "Kayseri''de dünyanın ilk uluslararası fuarlarından biri olan ''Yabanlu Pazarı''nı kurmaları", "Düyun-u Umumiye İdaresi''ni kurarak yabancı tüccarların borçlarını tahsil etmelerine imkân tanımaları"], "correctIndex": 4}'::jsonb,
   'Düyun-u Umumiye (Genel Borçlar İdaresi), 1881 yılında Osmanlı Devleti''nin Muharrem Kararnamesi ile iflas etmesi üzerine Avrupalı alacaklı devletler tarafından kurulmuş 19. yüzyıl kurumudur; Selçuklularla ilgisi yoktur.',
   'Düyun-u Umumiye (Genel Borçlar İdaresi), 1881 yılında Osmanlı Devleti''nin Muharrem Kararnamesi ile iflas etmesi üzerine Avrupalı alacaklı devletler tarafından kurulmuş 19. yüzyıl kurumudur; Selçuklularla ilgisi yoktur.',
   'Adaylar "devlet sigortacılığı" (A şıkkı) ve "Yabanlu Pazarı" (D şıkkı) gibi terimleri çok modern bulup seçeneklerde yanlış zannedebilir. Oysa bunlar Ramazan Yetgin notlarında ASD''nin ticari ilkleri olarak özel vurgulanan altın bilgilerdir.',
   '"Devlet sigortacılığı" ve "Yabanlu Pazarı" adaya fazla modern gelebilir; ikisi de Anadolu Selçuklularının ticareti geliştiren uygulamalarıdır. Düyun-u Umumiye ise Osmanlı''nın son döneminde kurulmuştur.'),
  ('efc60dbe-56e1-4fdc-8cdb-5c2da500918b',
   'Uygurlar, yerleşik hayata geçişleriyle birlikte Türk kültür ve medeniyet tarihine çok sayıda "ilk" kazandırmışlardır.

Aşağıdakilerden hangisi Uygurların Türk uygarlık tarihine kazandırdığı yeniliklerden biri değildir?',
   'Uygurlar, yerleşik hayata geçişleriyle birlikte Türk kültür ve medeniyet tarihine çok sayıda "ilk" kazandırmışlardır.

Aşağıdakilerden hangisi Uygurların Türk uygarlık tarihine kazandırdığı yeniliklerden biri değildir?',
   '{"options": ["\"Çav\" adı verilen kağıt parayı basarak faizle borç verme usulüyle ilk bankacılık faaliyetlerini başlatmaları", "Tahta harflerden oluşan hareketli matbaayı ve kütüphaneleri kurup örgün eğitim kurumlarını açmaları", "Türk tarihinde ilk kez düzenli posta teşkilatını (Berid Teşkilatı) kurarak merkezi otoriteyi güçlendirmeleri", "Töre kurallarını yazılı hale getirerek borçlar, kiralama ve ticaret hukukunu kayıt altına almaları", "Minyatür ve fresko sanatını geliştirip orta oyunu ve pandomim ile Türk tiyatrosunun temellerini atmaları"], "correctIndex": 2}'::jsonb,
   '{"options": ["\"Çav\" adı verilen kağıt parayı basarak faizle borç verme usulüyle ilk bankacılık faaliyetlerini başlatmaları", "Tahta harflerden oluşan hareketli matbaayı ve kütüphaneleri kurup örgün eğitim kurumlarını açmaları", "Türk tarihinde ilk kez düzenli posta teşkilatını (Berid Teşkilatı) kurarak merkezi otoriteyi güçlendirmeleri", "Töre kurallarını yazılı hale getirerek borçlar, kiralama ve ticaret hukukunu kayıt altına almaları", "Minyatür ve fresko sanatını geliştirip orta oyunu ve pandomim ile Türk tiyatrosunun temellerini atmaları"], "correctIndex": 2}'::jsonb,
   'Düzenli posta ve istihbarat teşkilatı olan "Berid Teşkilatı", İslam tarihinde Hz. Ömer ve Emeviler döneminde kurulmuş, Türk-İslam devletlerinde (Gazneliler, Büyük Selçuklu) kurumsallaşmıştır. İslamiyet öncesi Türk devletlerinde ise haberleşme atlı ulaklarla sağlanmış, ayrı bir resmi posta bürokrasisi teşkilatı kurulmamıştır. Diğer şıkların tamamı (Çav, matbaa, yazılı töre, minyatür/tiyatro) Uygurlara ait tartışmasız ilklerdir.',
   'Düzenli posta ve istihbarat teşkilatı olan "Berid Teşkilatı", İslam tarihinde Hz. Ömer ve Emeviler döneminde kurulmuş, Türk-İslam devletlerinde (Gazneliler, Büyük Selçuklu) kurumsallaşmıştır. İslamiyet öncesi Türk devletlerinde ise haberleşme atlı ulaklarla sağlanmış, ayrı bir resmi posta bürokrasisi teşkilatı kurulmamıştır. Diğer şıkların tamamı (Çav, matbaa, yazılı töre, minyatür/tiyatro) Uygurlara ait tartışmasız ilklerdir.',
   '"Çav" adlı kağıt para ve faizli borç/ipotek sözleşmeleri adaya şaşırtıcı ve "fazla modern" gelebilir; ancak bunlar Ramazan Yetgin ve MEB notlarında özellikle altı çizilen kesin Uygur kazanımlarıdır.',
   'Kâğıt para, faizli borç ve yazılı ticaret hukuku adaya Uygurlar için fazla modern gelebilir. Düzenli posta (Berid) teşkilatı ise Uygurların getirdiği bir yenilik değildir.'),
  ('f1fa0f1c-9f38-410d-9010-4d41764c29f6',
   'Yavuz Sultan Selim''in 1516 Mercidabık ve 1517 Ridaniye seferleriyle Memlük Devleti''ni ortadan kaldırmasının sonuçları ile ilgili aşağıdakilerden hangisi yanlıştır?',
   'Yavuz Sultan Selim''in 1516 Mercidabık ve 1517 Ridaniye seferleriyle Memlük Devleti''ni ortadan kaldırmasının sonuçları ile ilgili aşağıdakilerden hangisi yanlıştır?',
   '{"options": ["Halifelik makamı Osmanlı hanedanına geçmiş ve Osmanlı Devleti''nin teokratik yapısı güçlenmiştir.", "Avrupa''da Martin Luther öncülüğünde başlayan Reform hareketleri Osmanlı''nın desteğiyle tamamen engellenmiştir.", "Hicaz bölgesinin fethiyle Yavuz Sultan Selim ''Hadimü''l-Haremeyn'' (Mekke ve Medine''nin Hizmetkârı) unvanını almıştır.", "Baharat Yolu''nun denetimi tamamen Osmanlı Devleti''nin eline geçmiştir.", "Kutsal Emanetler İstanbul''a getirilerek Topkapı Sarayı Hırka-i Saadet Dairesi''nde muhafaza edilmiştir."], "correctIndex": 1}'::jsonb,
   '{"options": ["Halifelik makamı Osmanlı hanedanına geçmiş ve Osmanlı Devleti''nin teokratik yapısı güçlenmiştir.", "Avrupa''da Martin Luther öncülüğünde başlayan Reform hareketleri Osmanlı''nın desteğiyle tamamen engellenmiştir.", "Hicaz bölgesinin fethiyle Yavuz Sultan Selim ''Hadimü''l-Haremeyn'' (Mekke ve Medine''nin Hizmetkârı) unvanını almıştır.", "Baharat Yolu''nun denetimi tamamen Osmanlı Devleti''nin eline geçmiştir.", "Kutsal Emanetler İstanbul''a getirilerek Topkapı Sarayı Hırka-i Saadet Dairesi''nde muhafaza edilmiştir."], "correctIndex": 1}'::jsonb,
   'Mısır Seferi devam ederken Almanya''da Martin Luther Reform hareketlerini başlatmıştır; Osmanlı Reform''a engel olmamış, aksine Şarlken''in ve Katolik kilisesinin parçalanmasını kendi lehine görerek Protestanları desteklemiştir.',
   'Mısır Seferi devam ederken Almanya''da Martin Luther Reform hareketlerini başlatmıştır; Osmanlı Reform''a engel olmamış, aksine Şarlken''in ve Katolik kilisesinin parçalanmasını kendi lehine görerek Protestanları desteklemiştir.',
   'Ramazan Yetgin notlarında özel olarak geçen "Eş Zamanlı Tarih" bilgisidir: Ridaniye Savaşı yapıldığı sırada Avrupa''da Martin Luther Reform hareketini başlatmıştır.',
   'Mısır Seferi sırasında Avrupa''da Martin Luther''in Reform hareketi başlamıştır (1517). Eş zamanlılık, Osmanlı''nın bu hareketi engellediği anlamına gelmez.'),
  ('f7644fa7-d2dd-4efd-9a4a-2d719bbf8b02',
   '1932 yılında kapatılan Türk Ocakları''nın binaları ve mal varlığı devralınarak kurulan, halkı Cumhuriyet inkılapları etrafında bilinçlendirmek, kültürel ve sanatsal faaliyetleri tabana yaymak amacıyla faaliyet gösteren kurum ve resmi yayın organı aşağıdakilerden hangisidir?',
   '1931 yılında kapatılan Türk Ocakları''nın binaları ve mal varlığı devralınarak kurulan, halkı Cumhuriyet inkılapları etrafında bilinçlendirmek, kültürel ve sanatsal faaliyetleri tabana yaymak amacıyla faaliyet gösteren kurum ve resmi yayın organı aşağıdakilerden hangisidir?',
   '{"options": ["Halkevleri - Ülkü Dergisi", "Millet Mektepleri - İkdam", "Köy Muallim Mektebi - Kadro Dergisi", "Tercüme Odası - Ceride-i Havadis", "Anadolu Kulübü - Hakimiyet-i Milliye"], "correctIndex": 0}'::jsonb,
   '{"options": ["Halkevleri - Ülkü Dergisi", "Millet Mektepleri - İkdam", "Köy Muallim Mektebi - Kadro Dergisi", "Tercüme Odası - Ceride-i Havadis", "Anadolu Kulübü - Hakimiyet-i Milliye"], "correctIndex": 0}'::jsonb,
   'Halkevleri, 19 Şubat 1932''de kurulmuş ve 9 farklı çalışma şubesiyle (dil, tarih, edebiyat, güzel sanatlar, tiyatro, spor, içtimai yardım, halk dershaneleri, köycülük, müze ve sergi) halkın aydınlanmasına katkı sağlamıştır. Yayın organı ''Ülkü'' dergisidir.',
   'Halkevleri, 19 Şubat 1932''de kurulmuş ve 9 farklı çalışma şubesiyle (dil, tarih, edebiyat, güzel sanatlar, tiyatro, spor, içtimai yardım, halk dershaneleri, köycülük, müze ve sergi) halkın aydınlanmasına katkı sağlamıştır. Yayın organı ''Ülkü'' dergisidir.',
   'Kadro dergisi (Şevket Süreyya Aydemir, Yakup Kadri vb.) devleti ve Kemalizm''i kuramsallaştıran aydınların dergisidir; Halkevleri''nin resmi yayın organı Ülkü dergisidir.',
   'Kadro dergisi (Şevket Süreyya Aydemir, Yakup Kadri vb.) devleti ve Kemalizm''i kuramsallaştıran aydınların dergisidir; Halkevleri''nin resmi yayın organı Ülkü dergisidir.');

do $$
declare
  eksik int;
begin
  select count(*) into eksik
    from task206_fix t
   where not exists (
     select 1 from public.questions q
      where q.id = t.id
        and ((replace(coalesce(q.prompt_text, ''), chr(13), '') = t.eski_prompt_text and q.interaction_data = t.eski_interaction_data and replace(coalesce(q.explanation, ''), chr(13), '') = t.eski_explanation and replace(coalesce(q.distractor_trap, ''), chr(13), '') = t.eski_distractor_trap)
          or (replace(coalesce(q.prompt_text, ''), chr(13), '') = t.yeni_prompt_text and q.interaction_data = t.yeni_interaction_data and replace(coalesce(q.explanation, ''), chr(13), '') = t.yeni_explanation and replace(coalesce(q.distractor_trap, ''), chr(13), '') = t.yeni_distractor_trap)));
  if eksik > 0 then
    raise exception 'TASK-206: % soru beklenen haliyle bulunamadı; değişiklik yapılmadı.', eksik;
  end if;
end $$;

update public.questions q
   set prompt_text = t.yeni_prompt_text,
       interaction_data = t.yeni_interaction_data,
       explanation = t.yeni_explanation,
       distractor_trap = t.yeni_distractor_trap
  from task206_fix t
 where q.id = t.id
   and replace(coalesce(q.prompt_text, ''), chr(13), '') = t.eski_prompt_text and q.interaction_data = t.eski_interaction_data and replace(coalesce(q.explanation, ''), chr(13), '') = t.eski_explanation and replace(coalesce(q.distractor_trap, ''), chr(13), '') = t.eski_distractor_trap;

commit;

-- Beklenen sonuç: 27 düzeltilmiş soru.
select count(*) as duzeltilmis
  from public.questions q
  join task206_fix t on t.id = q.id
 where replace(coalesce(q.prompt_text, ''), chr(13), '') = t.yeni_prompt_text and q.interaction_data = t.yeni_interaction_data and replace(coalesce(q.explanation, ''), chr(13), '') = t.yeni_explanation and replace(coalesce(q.distractor_trap, ''), chr(13), '') = t.yeni_distractor_trap;
