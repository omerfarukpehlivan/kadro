-- =============================================================================
-- 32_task207_tarih_b_content_fixes.sql — TASK-207: KPSS B Tarih okumasında bulunan hatalar
-- =============================================================================
-- 75 Tarih sorusu: olgu, ifade ve çoklu doğru cevap hataları düzeltilir. Doğru şık harfleri değişmez.
-- Bulgular: docs/soru_havuzu/tarih/OKUMA_TASK207.md
-- Bir soru ne eski ne yeni haliyle bulunamazsa hiçbir satır değişmez. Idempotenttir.
-- Metin karşılaştırması satır sonu türünden (CRLF / LF) bağımsızdır.
-- Bu sorular E-KPSS'ye paylaşılmadığı için 26'nın yeniden çalıştırılması gerekmez.
-- Editör "RLS" uyarısı gösterirse "Run without RLS" seçin.
-- =============================================================================

begin;

drop table if exists pg_temp.task207_fix;
create temp table task207_fix (
  id uuid primary key,
  eski_prompt_text text, yeni_prompt_text text,
  eski_interaction_data jsonb, yeni_interaction_data jsonb,
  eski_explanation text, yeni_explanation text,
  eski_distractor_trap text, yeni_distractor_trap text
) on commit preserve rows;

insert into task207_fix (id, eski_prompt_text, yeni_prompt_text, eski_interaction_data, yeni_interaction_data, eski_explanation, yeni_explanation, eski_distractor_trap, yeni_distractor_trap) values
  ('02b12711-f1e3-4a70-9632-3bf28e68a119',
   '1945 yılında CHP içinde Toprak Reformu Kanunu tartışılırken Celal Bayar, Adnan Menderes, Fuat Köprülü ve Refik Koraltan tarafından parti yönetimine sunulan ve Demokrat Parti''nin kurulmasını tetikleyen tarihi muhalefet önergesi nedir?',
   '1945 yılında CHP içinde Toprak Reformu Kanunu tartışılırken Celal Bayar, Adnan Menderes, Fuat Köprülü ve Refik Koraltan tarafından parti yönetimine sunulan ve Demokrat Parti''nin kurulmasını tetikleyen tarihi muhalefet önergesi nedir?',
   '{"options": ["Dokuz Umde", "Misak-ı Maarif", "Dörtlü Takrir", "Hürriyet Bildirgesi", "Takrir-i Sükun"], "correctIndex": 2}'::jsonb,
   '{"options": ["Dokuz Umde", "Misak-ı Maarif", "Dörtlü Takrir", "Hürriyet Bildirgesi", "Takrir-i Sükun"], "correctIndex": 2}'::jsonb,
   'Dörtlü Takrir, CHP içinde demokratikleşme talep eden 4 milletvekilinin (C-A-F-E-R) verdiği önergedir. Önerge reddedilince ihraçlar yaşanmış ve 7 Ocak 1946''da Demokrat Parti kurulmuştur.',
   'Dörtlü Takrir, CHP içinde demokratikleşme talep eden 4 milletvekilinin verdiği önergedir. Önerge reddedilince ihraçlar yaşanmış ve 7 Ocak 1946''da Demokrat Parti kurulmuştur.',
   'Dörtlü Takrir DP''nin doğum belgesidir; Takrir-i Sükun ile karıştırılmamalıdır.',
   'Dörtlü Takrir DP''nin doğum belgesidir; Takrir-i Sükun ile karıştırılmamalıdır.'),
  ('042ca8ac-6b0a-45cf-b071-ee882553ded2',
   'Kösedağ Savaşı''ndan sonra Anadolu''da kurulan II. Dönem Türk Beylikleri ile ilgili olarak;
I. Karamanoğulları: Kendilerini Anadolu Selçuklu Devleti''nin mirasçısı görmüş, 1277''de Karamanoğlu Mehmet Bey Türkçeyi resmi dil ilan etmiştir.
II. Karesioğulları: Osmanlı Devleti''ne katılan ilk beylik olup Osmanlı donanmasının çekirdeğini oluşturmuş ve Rumeli''ye geçişi kolaylaştırmıştır.
III. Dulkadiroğulları: 1515 Turnadağ Savaşı ile Osmanlı Devleti''ne katılan son beylik olup Anadolu Türk siyasi birliğini kesinleştirmiştir.
IV. Aydınoğulları: Ege''de güçlü bir donanma kurmuş ve Türk tarihinde ilk kez Venedik''e ticari kapitülasyon tanımıştır.

yargılarından hangileri doğrudur?',
   'Kösedağ Savaşı''ndan sonra Anadolu''da kurulan II. Dönem Türk Beylikleri ile ilgili olarak;
I. Karamanoğulları: Kendilerini Anadolu Selçuklu Devleti''nin mirasçısı görmüş, 1277''de Karamanoğlu Mehmet Bey Türkçeyi resmi dil ilan etmiştir.
II. Karesioğulları: Osmanlı Devleti''ne katılan ilk beylik olup Osmanlı donanmasının çekirdeğini oluşturmuş ve Rumeli''ye geçişi kolaylaştırmıştır.
III. Dulkadiroğulları: 1515 Turnadağ Savaşı ile Osmanlı Devleti''ne katılan son beylik olup Anadolu Türk siyasi birliğini kesinleştirmiştir.
IV. Aydınoğulları: Umur Bey döneminde güçlü bir donanma ile Ege''de etkinlik göstermiştir.

yargılarından hangileri doğrudur?',
   '{"options": ["I ve II", "I, II ve III", "II, III ve IV", "I, III ve IV", "I, II, III ve IV"], "correctIndex": 4}'::jsonb,
   '{"options": ["I ve II", "I, II ve III", "II, III ve IV", "I, III ve IV", "I, II, III ve IV"], "correctIndex": 4}'::jsonb,
   'Verilen dört öncül de II. Beyliklere ait en kilit KPSS kazanımlarıdır. Karamanoğulları (resmi dil Türkçe), Karesioğulları (ilk katılan), Dulkadiroğulları (son katılan) ve Aydınoğulları (Venedik''e ilk kapitülasyon) tamamen doğrudur.',
   'Dört öncül de doğrudur: Karamanoğulları''nda Mehmet Bey Türkçeyi resmi dil ilan etmiş, Karesioğulları Osmanlı''ya katılan ilk beylik olmuş, Dulkadiroğulları 1515''te katılmış, Aydınoğulları ise Umur Bey döneminde denizlerde öne çıkmıştır.',
   'Adaylar "Türk tarihinde ilk kapitülasyonu Fatih veya Kanuni verdi" ezberine düşebilir. Oysa Türk tarihinde ilk kez yabancı bir devlete (Venedik) kapitülasyon tanıyan beylik Aydınoğulları''dır.',
   'Karesioğulları (Osmanlı''ya ilk katılan) ile Dulkadiroğulları (Turnadağ''la katılan) sırası ve Aydınoğulları''nın denizciliği karıştırılır.'),
  ('06330a7d-1f78-42b1-9359-fccee913325c',
   'Divan-ı Hümayun üyesi olan Kazaskerlik makamı ile ilgili olarak aşağıda verilen bilgilerden hangisi yanlıştır?',
   'Divan-ı Hümayun üyesi olan Kazaskerlik makamı ile ilgili olarak aşağıda verilen bilgilerden hangisi yanlıştır?',
   '{"options": ["Devşirme kökenli devlet adamları arasından padişah tarafından liyakatine göre atanır.", "İmparatorluk sınırlarının genişlemesiyle Rumeli ve Anadolu Kazaskeri olmak üzere sayıları ikiye çıkarılmıştır.", "Divandaki en yüksek temyiz hâkimidir; kadı kararlarına yapılan itirazları sonuçlandırır ve verdiği karar bozulamaz.", "Ülkedeki kadıların ve medreselerdeki müderrislerin atama, terfi ve azil işlemlerini yürütür.", "Tuttuğu günlük mahkeme ve tayin dosyalarına ''Ruznamçe'' adı verilir."], "correctIndex": 0}'::jsonb,
   '{"options": ["Devşirme kökenli devlet adamları arasından padişah tarafından liyakatine göre atanır.", "İmparatorluk sınırlarının genişlemesiyle Rumeli ve Anadolu Kazaskeri olmak üzere sayıları ikiye çıkarılmıştır.", "Divandaki en yüksek temyiz hâkimidir; kadı kararlarına yapılan itirazları sonuçlandırır ve verdiği karar bozulamaz.", "Ülkedeki kadıların ve medreselerdeki müderrislerin atama, terfi ve azil işlemlerini yürütür.", "Tuttuğu günlük mahkeme ve tayin dosyalarına ''Ruznamçe'' adı verilir."], "correctIndex": 0}'::jsonb,
   'İlmiye sınıfına mensup olan Kazasker ve Şeyhülislam olabilmek için kesinlikle Türk ve doğuştan Müslüman olma (ve medrese mezunu olma) şartı vardı. Devşirmeler ilmiye sınıfına (kazasker, şeyhülislam, müderris, kadı) asla giremezlerdi; devşirmeler Enderun''da yetişip Seyfiye ve Kalemiye''de görev alırlardı.',
   'İlmiye sınıfına mensup olan Kazasker ve Şeyhülislam olabilmek için medrese eğitimi almış Müslüman olmak gerekirdi. Devşirmeler ilmiye sınıfına (kazasker, şeyhülislam, müderris, kadı) asla giremezlerdi; devşirmeler Enderun''da yetişip Seyfiye ve Kalemiye''de görev alırlardı.',
   'ÖSYM''nin en kritik tuzaklarından biri: "Devşirmeler her makama gelebilir mi?" Sadrazam olabilirler ama asla Kazasker ve Şeyhülislam olamazlar! Doğuştan Müslüman olma şartı ilmiyenin kırmızı çizgisidir.',
   'ÖSYM''nin en kritik tuzaklarından biri: "Devşirmeler her makama gelebilir mi?" Sadrazam olabilirler ama asla Kazasker ve Şeyhülislam olamazlar! Doğuştan Müslüman olma şartı ilmiyenin kırmızı çizgisidir.'),
  ('0679237c-a0ca-441d-99d8-178eb4d96415',
   'II. Dünya Savaşı sırasında toplanan konferanslar ve içerikleriyle ilgili aşağıdaki eşleştirmelerden hangisi yanlıştır?',
   'II. Dünya Savaşı sırasında toplanan konferanslar ve içerikleriyle ilgili aşağıdaki eşleştirmelerden hangisi yanlıştır?',
   '{"options": ["Kazablanka Konferansı (1943) - Mihver devletlerin ''Kayıtsız Şartsız Teslim Alınması'' kararının alınması", "Kahire Konferansı (1943) - Türkiye''nin derhal savaşa girerek Balkanlar''a 500 bin asker göndermeyi taahhüt etmesi", "Yalta Konferansı (1945) - Almanya''nın 4 işgal bölgesine ayrılması ve BM kuruculuğu için Mihver''e savaş ilanı şartı", "San Francisco Konferansı (1945) - Birleşmiş Milletler Cemiyeti''nin resmen kurulması", "Potsdam Konferansı (1945) - Almanya''nın silahsızlandırılması ve savaş suçluları için Nürnberg Mahkemeleri kararı"], "correctIndex": 1}'::jsonb,
   '{"options": ["Kazablanka Konferansı (1943) - Mihver devletlerin ''Kayıtsız Şartsız Teslim Alınması'' kararının alınması", "Kahire Konferansı (1943) - Türkiye''nin derhal savaşa girerek Balkanlar''a 500 bin asker göndermeyi taahhüt etmesi", "Yalta Konferansı (1945) - Almanya''nın 4 işgal bölgesine ayrılması ve BM kuruculuğu için Mihver''e savaş ilanı şartı", "San Francisco Konferansı (1945) - Birleşmiş Milletler''in resmen kurulması", "Potsdam Konferansı (1945) - Almanya''nın silahsızlandırılması ve savaş suçluları için Nürnberg Mahkemeleri kararı"], "correctIndex": 1}'::jsonb,
   'Kahire Konferansı''nda Cumhurbaşkanı İsmet İnönü savaşa hemen girmeyi taahhüt etmemiş; Türk ordusuna modern teçhizat ve silah verilmesi şartını koşarak Türkiye''yi fiilen savaşın dışında tutmayı başarmıştır.',
   'Kahire Konferansı''nda Cumhurbaşkanı İsmet İnönü savaşa hemen girmeyi taahhüt etmemiş; Türk ordusuna modern teçhizat ve silah verilmesi şartını koşarak Türkiye''yi fiilen savaşın dışında tutmayı başarmıştır.',
   'İnönü Kahire ve Adana görüşmelerinde Müttefiklerin tüm baskılarına ustaca direnmiş ve savaşa fiilen katılmamıştır.',
   'İnönü Kahire ve Adana görüşmelerinde Müttefiklerin tüm baskılarına ustaca direnmiş ve savaşa fiilen katılmamıştır.'),
  ('08088b2b-61c4-4eb3-a0f5-e046e2bd87a8',
   'Son Osmanlı Mebusan Meclisi''nde Felah-ı Vatan grubu tarafından 12 Ocak 1920''de kabul edilen ve Türk bağımsızlık mücadelesinin asgari şartlarını içeren Misak-ı Millî (Milli Yemin) kararlarında;

I. Kapitülasyonların kesinlikle kaldırılması,
II. Boğazların dünya ticaretine açılması şartının Marmara ve İstanbul''un güvenliğine bağlanması,
III. Kars, Ardahan, Batum (Elviye-i Selase), Batı Trakya ve Arap vilayetlerinde gerekirse halk oylaması (plebisit) yapılması,
IV. Milli iradenin hakim kılınması amacıyla Cumhuriyet rejimine geçilmesi

konularından hangileri yer almaz?',
   'Son Osmanlı Mebusan Meclisi''nde Felah-ı Vatan grubu tarafından 28 Ocak 1920''de kabul edilen ve Türk bağımsızlık mücadelesinin asgari şartlarını içeren Misak-ı Millî (Milli Yemin) kararlarında;

I. Kapitülasyonların kesinlikle kaldırılması,
II. Boğazların dünya ticaretine açılması şartının Marmara ve İstanbul''un güvenliğine bağlanması,
III. Kars, Ardahan, Batum (Elviye-i Selase), Batı Trakya ve Arap vilayetlerinde gerekirse halk oylaması (plebisit) yapılması,
IV. Milli iradenin hakim kılınması amacıyla Cumhuriyet rejimine geçilmesi

konularından hangileri yer almaz?',
   '{"options": ["Yalnız I", "Yalnız IV", "I ve II", "II ve III", "III ve IV"], "correctIndex": 1}'::jsonb,
   '{"options": ["Yalnız I", "Yalnız IV", "I ve II", "II ve III", "III ve IV"], "correctIndex": 1}'::jsonb,
   'Misak-ı Millî kararlarında ULUSAL EGEMENLİK VE CUMHURİYETLE İLGİLİ HİÇBİR HÜKÜM YOKTUR! Misak-ı Millî yalnızca ulusal bağımsızlık ve vatan sınırları ile ilgilidir. Padişaha bağlı mebusların da oyunu alabilmek için rejim tartışmasından kaçınılmıştır.',
   'Misak-ı Millî kararlarında ULUSAL EGEMENLİK VE CUMHURİYETLE İLGİLİ HİÇBİR HÜKÜM YOKTUR! Misak-ı Millî yalnızca ulusal bağımsızlık ve vatan sınırları ile ilgilidir. Padişaha bağlı mebusların da oyunu alabilmek için rejim tartışmasından kaçınılmıştır.',
   'ÖSYM''nin en büyük ters köşe sorusudur: Misak-ı Millî''de kapitülasyon, boğazlar, azınlık, sınırlar ve halk oylaması vardır; ancak "milli egemenlik / cumhuriyet" maddesi kesinlikle yoktur!',
   'ÖSYM''nin en büyük ters köşe sorusudur: Misak-ı Millî''de kapitülasyon, boğazlar, azınlık, sınırlar ve halk oylaması vardır; ancak "milli egemenlik / cumhuriyet" maddesi kesinlikle yoktur!'),
  ('0aeb844d-67a1-4a15-bb69-8f3f357a9803',
   'Atatürk''ün son yıllarındaki başarılı diplomasi hamleleri ile ilgili;
I. İtalya''nın Orta Doğu ve Doğu Akdeniz''e yönelik yayılmacı tehditlerine karşı doğu sınırlarını korumak amacıyla Türkiye, İran, Irak ve Afganistan arasında Sadabad Paktı (1937) kurulmuştur.
II. Mustafa Kemal Atatürk''ün ''Şahsi meselemdir.'' ve ''Kırk asırlık Türk yurdu düşman elinde esir kalamaz.'' dediği Hatay, bağımsız bir cumhuriyet olduktan sonra 1939''da TBMM kararıyla Türkiye''ye katılmıştır.
III. Suriye, Hatay üzerindeki iddiaları ve Irak ile olan sınır ihtilafları sebebiyle Sadabad Paktı''na katılmamıştır.

Yukarıda verilen bilgilerden hangileri doğrudur?',
   'Atatürk''ün son yıllarındaki başarılı diplomasi hamleleri ile ilgili;
I. İtalya''nın Orta Doğu ve Doğu Akdeniz''e yönelik yayılmacı tehditlerine karşı doğu sınırlarını korumak amacıyla Türkiye, İran, Irak ve Afganistan arasında Sadabad Paktı (1937) kurulmuştur.
II. Mustafa Kemal Atatürk''ün ''Şahsi meselemdir.'' ve ''Kırk asırlık Türk yurdu düşman elinde esir kalamaz.'' dediği Hatay, bağımsız bir cumhuriyet olduktan sonra 1939''da TBMM kararıyla Türkiye''ye katılmıştır.
III. Sadabad Paktı''na katılan devletler birbirlerinin sınırlarına saygı göstermeyi taahhüt etmiştir.

Yukarıda verilen bilgilerden hangileri doğrudur?',
   '{"options": ["Yalnız I", "I ve II", "II ve III", "I ve III", "I, II ve III"], "correctIndex": 4}'::jsonb,
   '{"options": ["Yalnız I", "I ve II", "II ve III", "I ve III", "I, II ve III"], "correctIndex": 4}'::jsonb,
   'Verilen üç öncül de tarihsel olarak tamamen doğrudur. Sadabad Paktı Tahran''da imzalanmış; Türkiye, İran, Irak ve Afganistan katılmıştır (Suriye Hatay sorunu yüzünden katılmamıştır). Hatay 1938''de bağımsız devlet olmuş (İlk Cumhurbaşkanı Tayfur Sökmen, Başbakanı Abdurrahman Melek), 23 Haziran 1939''da anavatana katılmıştır.',
   'Üç öncül de doğrudur. Sadabad Paktı 1937''de Tahran''da Türkiye, İran, Irak ve Afganistan arasında imzalanmış; taraflar ortak sınırlarına saygı göstermeyi taahhüt etmiştir. Hatay 1938''de bağımsız devlet olmuş (Cumhurbaşkanı Tayfur Sökmen, Başbakan Abdurrahman Melek), Hatay Meclisi 29 Haziran 1939''da anavatana katılma kararı almıştır.',
   'Suriye''nin Sadabad Paktı''nda yer almadığı ve Hatay''ın 1939''da (Atatürk''ün vefatından hemen sonra) anavatana katıldığı bilgisi ÖSYM''nin en çok üzerinde durduğu detaylardandır.',
   'Hatay''ın katılımının 1939''da, yani Atatürk''ün vefatından sonra gerçekleştiğini gözden kaçıran aday II. öncülü yanlış sanabilir.'),
  ('0b4e1ad4-00e8-4455-b57a-8d6ac17f8aa6',
   '1914 yılında İstanbul''dan Kahire''ye uzanan tarihi hava seferi sırasında Şam yakınlarında uçakları düşerek şehit olan ve Türk havacılık tarihinin ''ilk hava şehitleri'' kabul edilen pilotlarımız kimlerdir?',
   '1914 yılında İstanbul''dan Kahire''ye uzanan tarihi hava seferi sırasında meydana gelen kazalarda şehit olan ve Türk havacılık tarihinin ''ilk hava şehitleri'' kabul edilen pilotlarımız kimlerdir?',
   '{"options": ["Cengiz Topel - Vecihi Hürkuş", "Fethi Bey - Sadık Bey - Nuri Bey", "Ahmet Ali Çelikten - Vecihi Hürkuş", "Sabiha Gökçen - Vecihi Hürkuş", "Mehmet Ali Bey - Mazlum Keyüsk"], "correctIndex": 1}'::jsonb,
   '{"options": ["Cengiz Topel - Vecihi Hürkuş", "Fethi Bey - Sadık Bey - Nuri Bey", "Ahmet Ali Çelikten - Vecihi Hürkuş", "Sabiha Gökçen - Vecihi Hürkuş", "Mehmet Ali Bey - Mazlum Keyüsk"], "correctIndex": 1}'::jsonb,
   'Yüzbaşı Fethi Bey ve Üsteğmen Sadık Bey Taberiye Gölü civarında şehit düşmüşlerdir. Muğla''nın Meğri kasabasına Fethi Bey''in anısına ''Fethiye'' adı verilmiştir.',
   'Yüzbaşı Fethi Bey ve Üsteğmen Sadık Bey Taberiye Gölü civarında şehit düşmüş, Nuri Bey ise Yafa açıklarında denize düşerek şehit olmuştur. Muğla''nın Meğri kasabasına Fethi Bey''in anısına ''Fethiye'' adı verilmiştir.',
   'Fethiye ilçesinin adı ilk hava şehidimiz Fethi Bey''den gelmektedir.',
   'Fethiye ilçesinin adı ilk hava şehidimiz Fethi Bey''den gelmektedir.'),
  ('0c256083-c782-4908-8423-853d0d8a0802',
   'Osmanlı padişahları Bey, Gazi, Han, Hakan, Padişah ve Hüdavendigar gibi pek çok unvan kullanmışlardır.

MEB müfredatı ve tarihsel kaynaklara göre Osmanlı Devleti tarihinde ilk kez "Sultan" unvanını kullanan padişah ve kullandığı tam unvan aşağıdakilerin hangisinde doğru verilmiştir?',
   'Osmanlı padişahları Bey, Gazi, Han, Hakan, Padişah ve Hüdavendigar gibi pek çok unvan kullanmışlardır.

Ders kitaplarındaki yaygın kabule göre Osmanlı Devleti tarihinde ilk kez "Sultan" unvanını kullanan padişah ve kullandığı tam unvan aşağıdakilerin hangisinde doğru verilmiştir?',
   '{"options": ["I. Murat – Sultanü''l-Azam", "Orhan Bey – Sultanü''l-Guzât (Gaziler Sultanı)", "Osman Bey – Fahrüddin", "Fatih Sultan Mehmet – Sultanü''l-Bahreyn", "Yıldırım Bayezid – Sultan-ı İklim-i Rum"], "correctIndex": 1}'::jsonb,
   '{"options": ["I. Murat – Sultanü''l-Azam", "Orhan Bey – Sultanü''l-Guzât (Gaziler Sultanı)", "Osman Bey – Fahrüddin", "Fatih Sultan Mehmet – Sultanü''l-Bahreyn", "Yıldırım Bayezid – Sultan-ı İklim-i Rum"], "correctIndex": 1}'::jsonb,
   '2015 MEB müfredat güncellemesi ve dönemin sikkeleri/kitabeleri doğrultusunda Osmanlı''da ilk kez ''Sultan'' unvanını kullanan padişah Orhan Bey''dir ve unvanı "Sultanü''l-Guzât" (Gazilerin Sultanı)dır. Yıldırım Bayezid ise Niğbolu Zaferi sonrasında halifeden "Sultan-ı İklim-i Rum" unvanını almıştır.',
   'Yaygın kabule göre Osmanlı''da "Sultan" unvanını ilk kullanan padişah Orhan Bey''dir; kendisi için "Sultanü''l-Guzât" (Gazilerin Sultanı) ifadesi kullanılmıştır. Yıldırım Bayezid ise Niğbolu Zaferi sonrasında "Sultan-ı İklim-i Rum" unvanıyla anılmıştır.',
   'Eski ders kitaplarında ilk sultan unvanı I. Murat olarak geçtiği için birçok aday doğrudan A şıkkına yönelir. Güncel akademik kaynaklarda ve KPSS''de ilk sultan unvanını kullanan Orhan Bey''dir.',
   'Bazı kaynaklarda ilk sultan olarak I. Murat anıldığı için aday A şıkkına yönelebilir. Şıklarda unvanın padişahla doğru eşleşip eşleşmediğine bakılmalıdır.'),
  ('1227fac6-b65f-4978-8d6a-ea08c6a318b1',
   '1877-1878 Osmanlı-Rus Savaşı (93 Harbi) sırasında; Plevne Kalesi''nde 6 ay boyunca olağanüstü bir savunma yaparak Rus ordularına geçit vermeyen ve "Plevne Kahramanı" olarak anılan Osmanlı komutanı ile Erzurum Aziziye Tabyası''nda halkı örgütleyerek Rus işgaline direnen kadın kahramanımız aşağıdakilerin hangisinde doğru eşleştirilmiştir?',
   '1877-1878 Osmanlı-Rus Savaşı (93 Harbi) sırasında; Plevne Kalesi''nde yaklaşık 5 ay boyunca olağanüstü bir savunma yaparak Rus ordularına geçit vermeyen ve "Plevne Kahramanı" olarak anılan Osmanlı komutanı ile Erzurum Aziziye Tabyası''nda halkı örgütleyerek Rus işgaline direnen kadın kahramanımız aşağıdakilerin hangisinde doğru eşleştirilmiştir?',
   '{"options": ["Gazi Ahmet Muhtar Paşa – Kara Fatma", "Mahmut Şevket Paşa – Gördesli Makbule", "Gazi Osman Paşa – Nene Hatun", "Enver Paşa – Şerife Bacı", "Rauf Orbay – Tayyar Rahime"], "correctIndex": 2}'::jsonb,
   '{"options": ["Gazi Ahmet Muhtar Paşa – Kara Fatma", "Mahmut Şevket Paşa – Gördesli Makbule", "Gazi Osman Paşa – Nene Hatun", "Enver Paşa – Şerife Bacı", "Rauf Orbay – Tayyar Rahime"], "correctIndex": 2}'::jsonb,
   'Plevne Kahramanı Gazi Osman Paşa''dır. Erzurum''da Aziziye Tabyaları''nı savunan ise 93 Harbi''nin simgesi Nene Hatun''dur. Nene Hatun Milli Mücadele''de değil, 93 Harbi''nde yer almıştır.',
   'Plevne Kahramanı Gazi Osman Paşa''dır. Erzurum''da Aziziye Tabyaları''nı savunan ise 93 Harbi''nin simgesi Nene Hatun''dur. Nene Hatun Milli Mücadele''de değil, 93 Harbi''nde yer almıştır.',
   'ÖSYM Nene Hatun''u sıklıkla Kurtuluş Savaşı kadın kahramanları arasına çeldirici olarak koyar. Nene Hatun yalnızca 1877-78 93 Harbi''nde mücadele etmiştir!',
   'ÖSYM Nene Hatun''u sıklıkla Kurtuluş Savaşı kadın kahramanları arasına çeldirici olarak koyar. Nene Hatun yalnızca 1877-78 93 Harbi''nde mücadele etmiştir!'),
  ('1289bd64-dab4-4247-9f5b-067da4606eeb',
   'I. Dünya Savaşı devam ederken İtilaf Devletleri Osmanlı topraklarını kendi aralarında paylaşmak amacıyla gizli antlaşmalar yapmışlardır.

1917 yılında Rusya''da meydana gelen Bolşevik İhtilali sonrasında iktidara gelen Sovyet hükümetinin Çarlık arşivlerindeki bu gizli paylaşım antlaşmalarını "Sarı Kitap" ile dünya kamuoyuna ifşa etmesinin ardından; İngiltere ve Fransa''nın İtalya''ya vaat ettiği İzmir ve çevresini 1919 Paris Barış Konferansı''nda Yunanistan''a devretmesi İtilaf Devletleri arasında aşağıdakilerden hangisine yol açmıştır?',
   'I. Dünya Savaşı devam ederken İtilaf Devletleri Osmanlı topraklarını kendi aralarında paylaşmak amacıyla gizli antlaşmalar yapmışlardır.

1917 yılında Rusya''da meydana gelen Bolşevik İhtilali sonrasında iktidara gelen Sovyet hükümetinin Çarlık arşivlerindeki bu gizli paylaşım antlaşmalarını dünya kamuoyuna ifşa etmesinin ardından; İngiltere ve Fransa''nın İtalya''ya vaat ettiği İzmir ve çevresini 1919 Paris Barış Konferansı''nda Yunanistan''a devretmesi İtilaf Devletleri arasında aşağıdakilerden hangisine yol açmıştır?',
   '{"options": ["İttifak bloğunun savaşı kazanmasına", "İtilaf Devletleri arasında ilk kez derin bir görüş ayrılığı ve çıkar çatışmasının doğmasına", "İtalya''nın derhal Osmanlı safına geçerek savaşa girmesine", "Mondros Ateşkes Antlaşması''nın iptal edilmesine", "Amerika Birleşik Devletleri''nin Milletler Cemiyeti''ni feshetmesine"], "correctIndex": 1}'::jsonb,
   '{"options": ["İttifak bloğunun savaşı kazanmasına", "İtilaf Devletleri arasında ilk kez derin bir görüş ayrılığı ve çıkar çatışmasının doğmasına", "İtalya''nın derhal Osmanlı safına geçerek savaşa girmesine", "Mondros Ateşkes Antlaşması''nın iptal edilmesine", "Amerika Birleşik Devletleri''nin Milletler Cemiyeti''ni feshetmesine"], "correctIndex": 1}'::jsonb,
   '1919 Paris Barış Konferansı''nda İngiltere, Doğu Akdeniz''de güçlü bir İtalya yerine kendi güdümünde zayıf bir Yunanistan görmeyi yeğlemiş ve İzmir''i İtalya''dan alıp Yunanlılara vermiştir. Bu durum İtilaf devletleri arasındaki ilk büyük çatlak ve görüş ayrılığı olmuştur (İtalya bu yüzden Kurtuluş Savaşı''nda TBMM ile çatışmamış ve ilk çekilen itilaf devleti olmuştur).',
   '1919 Paris Barış Konferansı''nda İngiltere, Doğu Akdeniz''de güçlü bir İtalya yerine kendi güdümünde zayıf bir Yunanistan görmeyi yeğlemiş ve İzmir''i İtalya''dan alıp Yunanlılara vermiştir. Bu durum İtilaf devletleri arasındaki ilk büyük çatlak ve görüş ayrılığı olmuştur (İtalya bu yüzden Kurtuluş Savaşı''nda TBMM ile çatışmamış ve ilk çekilen itilaf devleti olmuştur).',
   'ÖSYM "İtilaf devletleri arasındaki ilk görüş ayrılığı nerede yaşandı?" sorusunu sorar. Cevap kesinlikle 1919 Paris Barış Konferansı''dır (İzmir meselesi).',
   'ÖSYM "İtilaf devletleri arasındaki ilk görüş ayrılığı nerede yaşandı?" sorusunu sorar. Cevap kesinlikle 1919 Paris Barış Konferansı''dır (İzmir meselesi).'),
  ('1a9fb653-f17e-4f3d-8999-3878e108dc92',
   'Osmanlı şehzadeleri 7 yaşına geldiklerinde Harem''deki Şehzadegan Mektebi''nde "Bedi Besmele" töreniyle ilk derslerini alırlar; 12 yaşına geldiklerinde ise devlet tecrübesi kazanmaları amacıyla lalaları eşliğinde çeşitli şehzade sancaklarına vali olarak gönderilirlerdi.

Aşağıdakilerden hangisi Osmanlı Devleti''nde şehzadelerin gönderildiği sancak merkezleri arasında yer almaz?',
   'Osmanlı şehzadeleri 7 yaşına geldiklerinde Harem''deki Şehzadegan Mektebi''nde "Bedi Besmele" töreniyle ilk derslerini alırlar; 12 yaşına geldiklerinde ise devlet tecrübesi kazanmaları amacıyla lalaları eşliğinde çeşitli şehzade sancaklarına vali olarak gönderilirlerdi.

Aşağıdakilerden hangisi Osmanlı Devleti''nde şehzadelerin gönderildiği sancak merkezleri arasında yer almaz?',
   '{"options": ["Manisa", "Amasya", "Şam", "Kefe (Kırım)", "Trabzon"], "correctIndex": 2}'::jsonb,
   '{"options": ["Manisa", "Amasya", "Şam", "Kefe (Kırım)", "Trabzon"], "correctIndex": 2}'::jsonb,
   'Şehzadeler güvenlik ve merkeziyetçilik gereği Anadolu''da yer alan sancaklara gönderilirdi. Anadolu dışındaki tek istisnai şehzade sancağı Kırım''daki Kefe sancağıdır (Yavuz Sultan Selim burada bulunmuştur). Şam, Kahire veya Bağdat gibi uzak Arap eyaletlerine hiçbir zaman şehzade gönderilmemiştir.',
   'Şehzadeler güvenlik ve merkeziyetçilik gereği Anadolu''da yer alan sancaklara gönderilirdi. Anadolu dışındaki tek istisnai şehzade sancağı Kırım''daki Kefe sancağıdır (Kanuni Sultan Süleyman şehzadeliğinde burada bulunmuştur). Şam, Kahire veya Bağdat gibi uzak Arap eyaletlerine hiçbir zaman şehzade gönderilmemiştir.',
   'ÖSYM "Anadolu dışındaki tek şehzade sancağı neresidir?" sorusunu Kefe üzerinden sorar. Şam veya Halep gibi büyük merkezlerin sancak olduğu sanılsa da buralar şehzade sancağı yapılmamıştır.',
   'ÖSYM "Anadolu dışındaki tek şehzade sancağı neresidir?" sorusunu Kefe üzerinden sorar. Şam veya Halep gibi büyük merkezlerin sancak olduğu sanılsa da buralar şehzade sancağı yapılmamıştır.'),
  ('1dfea6e2-a352-442f-8098-baf94d799d61',
   '1444 yılında Macarlarla imzalanan Edirne-Segedin Antlaşması''nın ardından tahtı 12 yaşındaki oğlu II. Mehmet''e bırakan II. Murat döneminde; maaşlarının düşüklüğünü bahane eden yeniçerilerin Edirne''de başlattığı ve Osmanlı tarihindeki ilk yeniçeri isyanı kabul edilen ayaklanma aşağıdakilerden hangisidir?',
   '1444 yılında Macarlarla imzalanan Edirne-Segedin Antlaşması''nın ardından tahtı 12 yaşındaki oğlu II. Mehmet''e bırakan II. Murat''ın ardından, II. Mehmet''in ilk saltanatı sırasında; maaşlarının düşüklüğünü bahane eden yeniçerilerin Edirne''de başlattığı ve Osmanlı tarihindeki ilk yeniçeri isyanı kabul edilen ayaklanma aşağıdakilerden hangisidir?',
   '{"options": ["Çınar Vakası", "Şahkulu İsyanı", "Buçuktepe İsyanı", "Patrona Halil İsyanı", "Kabakçı Mustafa İsyanı"], "correctIndex": 2}'::jsonb,
   '{"options": ["Çınar Vakası", "Şahkulu İsyanı", "Buçuktepe İsyanı", "Patrona Halil İsyanı", "Kabakçı Mustafa İsyanı"], "correctIndex": 2}'::jsonb,
   'Edirne''de çıkan Buçuktepe İsyanı (1446), yeniçerilerin ulufe maaşlarına buçuk akçe zam almasıyla sonuçlanan tarihteki ilk yeniçeri isyanıdır. Bu isyan üzerine II. Murat tekrar tahta geçirilmiştir.',
   'Edirne''de çıkan Buçuktepe İsyanı (1446), yeniçerilerin ulufe maaşlarına buçuk akçe zam almasıyla sonuçlanan tarihteki ilk yeniçeri isyanıdır. Bu isyan üzerine II. Murat tekrar tahta geçirilmiştir.',
   'Adaylar ilk yeniçeri isyanı olarak Genç Osman''ı öldüren isyanı veya Çınar Vakası''nı düşünebilir. İlk yeniçeri ayaklanması kuruluş dönemindeki Buçuktepe İsyanı''dır.',
   'Adaylar ilk yeniçeri isyanı olarak Genç Osman''ı öldüren isyanı veya Çınar Vakası''nı düşünebilir. İlk yeniçeri ayaklanması kuruluş dönemindeki Buçuktepe İsyanı''dır.'),
  ('22c6878b-8491-4062-89e1-1bdc02ba7186',
   'Eski Türk toplumunun ve devlet teşkilatının temelini yazısız hukuk kuralları olan "Töre" oluştururdu. Töre; gelenekler, kurultay kararları ve kağanın buyrukları ile şekillenir ve gerektiğinde kurultay kararıyla değiştirilebilirdi. Ancak törenin hiçbir kağan veya meclis tarafından asla değiştirilemeyen dört temel evrensel ilkesi bulunmaktaydı.

Aşağıdakilerden hangisi törenin bu değişmez dört temel ilkesi arasında yer almaz?',
   'Eski Türk toplumunun ve devlet teşkilatının temelini yazısız hukuk kuralları olan "Töre" oluştururdu. Töre; gelenekler, kurultay kararları ve kağanın buyrukları ile şekillenir ve gerektiğinde kurultay kararıyla değiştirilebilirdi. Ancak törenin hiçbir kağan veya meclis tarafından asla değiştirilemeyen dört temel evrensel ilkesi bulunmaktaydı.

Aşağıdakilerden hangisi törenin bu değişmez dört temel ilkesi arasında yer almaz?',
   '{"options": ["Könilik (Adalet)", "Uzluk (İyilik / Faydalılık)", "Tüzlük (Eşitlik)", "Kutluluk (Teokrasi)", "Kişilik / İnsanlık"], "correctIndex": 3}'::jsonb,
   '{"options": ["Könilik (Adalet)", "Uzluk (İyilik / Faydalılık)", "Tüzlük (Eşitlik)", "Kutluluk (Teokrasi)", "Kişilik / İnsanlık"], "correctIndex": 3}'::jsonb,
   'Törenin asla değişmeyen ve anayasal güvence niteliğindeki dört ilkesi şunlardır:
1. Könilik: Adalet
2. Uzluk: İyilik, faydalılık, kamu yararı
3. Tüzlük: Kanun önünde eşitlik
4. Kişilik (İnsanlık): İnsaniyet ve evrensel merhamet
"Kutluluk" törenin değişmez ilkelerinden biri değildir.',
   'Törenin asla değişmeyen ve anayasal güvence niteliğindeki dört ilkesi şunlardır:
1. Könilik: Adalet
2. Uzluk: İyilik, faydalılık, kamu yararı
3. Tüzlük: Kanun önünde eşitlik
4. Kişilik (İnsanlık): İnsaniyet ve evrensel merhamet
"Kutluluk" törenin değişmez ilkelerinden biri değildir.',
   '2015 KPSS''de "Könilik (Adalet)" sorulmuştu. Şimdi adayların önüne "Uzluk" veya "Tüzlük" kavramları sıkça çeldirici olarak konulmaktadır. Kut inancıyla bu dört etik-hukuki ilke birbirine karıştırılmamalıdır.',
   'Törenin değişmez ilkeleri Könilik, Uzluk, Tüzlük ve Kişilik''tir. Kut inancıyla bu hukuki-ahlaki ilkeler karıştırılmamalıdır.'),
  ('24e3e318-456c-4dc6-aea5-ac0816acabd8',
   '14 Mayıs 1950 seçimlerinde Demokrat Parti''nin %53 oyla 408 milletvekili kazanarak 27 yıllık tek parti iktidarına sandık yoluyla kansız son vermesi Türk siyasi tarihinde ne adla anılır?',
   '14 Mayıs 1950 seçimlerinde Demokrat Parti''nin oyların yarıdan fazlasını alıp Meclis''te büyük çoğunluk kazanarak 27 yıllık tek parti iktidarına sandık yoluyla kansız son vermesi Türk siyasi tarihinde ne adla anılır?',
   '{"options": ["Beyaz İhtilal", "Kadife Devrim", "Hürriyet Devrimi", "Milli Birlik Günü", "Gül Devrimi"], "correctIndex": 0}'::jsonb,
   '{"options": ["Beyaz İhtilal", "Kadife Devrim", "Hürriyet Devrimi", "Milli Birlik Günü", "Gül Devrimi"], "correctIndex": 0}'::jsonb,
   '1950 iktidar değişimi kansız ve demokratik bir sandık devrimi olduğu için ''Beyaz İhtilal'' olarak nitelendirilmiştir. Celal Bayar Cumhurbaşkanı, Adnan Menderes Başbakan olmuştur.',
   '1950 iktidar değişimi kansız ve demokratik bir sandık devrimi olduğu için ''Beyaz İhtilal'' olarak nitelendirilmiştir. Celal Bayar Cumhurbaşkanı, Adnan Menderes Başbakan olmuştur.',
   'Kadife Devrim Çekoslovakya''dadır; Türkiye''deki 1950 seçimi ise Beyaz İhtilal''dir.',
   'Kadife Devrim Çekoslovakya''dadır; Türkiye''deki 1950 seçimi ise Beyaz İhtilal''dir.'),
  ('280ab09f-d691-4d06-a668-860c89aa6d6d',
   'Gazneli Mahmut, Abbasi halifesini Şii Büveyhoğulları''nın baskısından kurtarması üzerine halife tarafından ödüllendirilmiştir.

Abbasi Halifesi el-Kadir Billah tarafından Gazneli Mahmut''a verilen ve Türk tarihinde ilk kez bir Türk hükümdarı tarafından kullanılan unvan aşağıdakilerden hangisidir?',
   'Gazneli Mahmut, Sünni İslam''ı destekleyen siyaseti ve Hindistan seferleriyle tanınır. Abbasi Halifesi el-Kadir Billah döneminde Gazneli Mahmut''un aldığı ve Türk tarihinde ilk kez bir Türk hükümdarınca kullanılan unvan aşağıdakilerden hangisidir?',
   '{"options": ["Sultan", "Kağan", "Padişah", "Halife", "Şah"], "correctIndex": 0}'::jsonb,
   '{"options": ["Sultan", "Kağan", "Padişah", "Halife", "Şah"], "correctIndex": 0}'::jsonb,
   'Gazneli Mahmut, İslam dünyasına hizmetleri ve halifeyi koruması karşılığında halifeden ''Sultan'' unvanını alan ilk Türk hükümdarıdır.',
   'Gazneli Mahmut, İslam dünyasına hizmetleri karşılığında halifeden ''Sultan'' unvanını alan ilk Türk hükümdarıdır.',
   'Tuğrul Bey''e halife tarafından ''Doğunun ve Batının Sultanı'' denmiştir; ancak genel anlamda ''Sultan'' unvanını ilk kullanan hükümdar Gazneli Mahmut''tur.',
   'Tuğrul Bey''e halife tarafından ''Doğunun ve Batının Sultanı'' denmiştir; ancak genel anlamda ''Sultan'' unvanını ilk kullanan hükümdar Gazneli Mahmut''tur.'),
  ('2978e7f8-43f7-4b7b-8ac4-c8e38fe420bb',
   'Avrupa''da "Avicenna" ve "Tıbbın Hükümdarı" olarak bilinen, mikropların varlığını ve bulaşıcı hastalıkları Newton ve Pasteur''den asırlar önce açıklayan, kaleme aldığı "El-Kanun fi''t-Tıb" (Tıbbın Kanunu) eseri yüzyıllarca Avrupa üniversitelerinde ders kitabı okutulan Türk-İslam bilgini aşağıdakilerden hangisidir?',
   'Avrupa''da "Avicenna" ve "Tıbbın Hükümdarı" olarak bilinen, mikropların varlığını ve bulaşıcı hastalıkları Pasteur''den asırlar önce açıklayan, kaleme aldığı "El-Kanun fi''t-Tıb" (Tıbbın Kanunu) eseri yüzyıllarca Avrupa üniversitelerinde ders kitabı okutulan Türk-İslam bilgini aşağıdakilerden hangisidir?',
   '{"options": ["Zekeriya er-Razi", "İbnü''n-Nefs", "Cabir bin Hayyan", "Akşemseddin", "İbn Sina"], "correctIndex": 4}'::jsonb,
   '{"options": ["Zekeriya er-Razi", "İbnü''n-Nefs", "Cabir bin Hayyan", "Akşemseddin", "İbn Sina"], "correctIndex": 4}'::jsonb,
   'İbn Sina (Avicenna), tıp tarihinin en büyük dehalarındandır. El-Kanun fi''t-Tıb ve Kitabü''ş-Şifa en önemli eserleridir. Ayrıca fizikte ivme ve hareket konusunda "Kasr-ı Meyil" teorisini ortaya atmıştır.',
   'İbn Sina (Avicenna), tıp tarihinin en büyük dehalarındandır. El-Kanun fi''t-Tıb ve Kitabü''ş-Şifa en önemli eserleridir. Ayrıca fizikte ivme ve hareket konusunda "Kasr-ı Meyil" teorisini ortaya atmıştır.',
   'Zekeriya er-Razi (çiçek-kızamık farkı, El-Havi Ansiklopedisi) ile İbnü''n-Nefs (küçük kan dolaşımı) İbn Sina''nın en güçlü çeldiricileridir. Avicenna ve El-Kanun unvanları doğrudan İbn Sina''yı işaret eder.',
   'Zekeriya er-Razi (çiçek-kızamık farkı, El-Havi Ansiklopedisi) ile İbnü''n-Nefs (küçük kan dolaşımı) İbn Sina''nın en güçlü çeldiricileridir. Avicenna ve El-Kanun unvanları doğrudan İbn Sina''yı işaret eder.'),
  ('2a454ae3-e23b-490e-bff6-a0e75f5fff54',
   'Büyük Selçuklu Devleti''nin parçalanmasıyla ortaya çıkan ''Atabeylikler'' (hanedan hocalarının kurduğu bölgesel devletler) arasında aşağıdakilerden hangisi yer almaz?',
   'Büyük Selçuklu Devleti''nin parçalanmasıyla ortaya çıkan ''Atabeylikler'' (hanedan hocalarının kurduğu bölgesel devletler) arasında aşağıdakilerden hangisi yer almaz?',
   '{"options": ["Zengiler (Musul Atabeyliği)", "Danişmentliler (Sivas Atabeyliği)", "İldenizoğulları (Azerbaycan Atabeyliği)", "Salgurlular (Fars Atabeyliği)", "Böfiler / Tuğtekinliler (Şam Atabeyliği)"], "correctIndex": 1}'::jsonb,
   '{"options": ["Zengiler (Musul Atabeyliği)", "Danişmentliler (Sivas Atabeyliği)", "İldenizoğulları (Azerbaycan Atabeyliği)", "Salgurlular (Fars Atabeyliği)", "Böriler / Tuğteginliler (Şam Atabeyliği)"], "correctIndex": 1}'::jsonb,
   'Danişmentliler bir Atabeylik değil; Malazgirt sonrası Anadolu''da kurulan I. Dönem Türk Beyliğidir. Diğerleri ise Selçuklu şehzadelerini eğiten atabeylerin kurduğu atabeyliklerdir.',
   'Danişmentliler bir Atabeylik değil; Malazgirt sonrası Anadolu''da kurulan I. Dönem Türk Beyliğidir. Diğerleri ise Selçuklu şehzadelerini eğiten atabeylerin kurduğu atabeyliklerdir.',
   'ÖSYM ''Atabeylikler'' (Zengiler, İldenizliler, Salgurlular, Böritiginler, Erbilliler) ile ''Anadolu Beylikleri''ni (Danişment, Saltuk vb.) birbirinin çeldiricisi olarak sıkça sorar.',
   'ÖSYM ''Atabeylikler'' (Zengiler, İldenizliler, Salgurlular, Böriler, Erbilliler) ile ''Anadolu Beylikleri''ni (Danişment, Saltuk vb.) birbirinin çeldiricisi olarak sıkça sorar.'),
  ('337755cd-a3b2-4992-a626-ce91d185f3f2',
   'Osmanlı mimarisinde saray yapıları dönemlerin siyasi ve kültürel özelliklerini yansıtır.

Ağrı''nın Doğubeyazıt ilçesinde bulunan; yapımında Selçuklu, Osmanlı ve Barok mimari üsluplarının harmanlandığı ve dünya mimarlık tarihinde ilk kez merkezi ısıtma (kalorifer/sıcak su kanalları) sisteminin uygulandığı 18. yüzyıl saray külliyesi aşağıdakilerden hangisidir?',
   'Osmanlı mimarisinde saray yapıları dönemlerin siyasi ve kültürel özelliklerini yansıtır.

Ağrı''nın Doğubeyazıt ilçesinde bulunan; yapımında Selçuklu, Osmanlı ve Barok mimari üsluplarının harmanlandığı ve merkezi ısıtma düzeniyle ünlü 18. yüzyıl saray külliyesi aşağıdakilerden hangisidir?',
   '{"options": ["İshak Paşa Sarayı", "Topkapı Sarayı", "Dolmabahçe Sarayı", "Yıldız Sarayı", "Beylerbeyi Sarayı"], "correctIndex": 0}'::jsonb,
   '{"options": ["İshak Paşa Sarayı", "Topkapı Sarayı", "Dolmabahçe Sarayı", "Yıldız Sarayı", "Beylerbeyi Sarayı"], "correctIndex": 0}'::jsonb,
   'İshak Paşa Sarayı (Ağrı-Doğubeyazıt), Osmanlı Devleti''nin Lale Devri sonrasındaki batılılaşma etkilerini yansıtan, merkezi ısıtma teşkilatına sahip dünyadaki ilk saray örneğidir. UNESCO Dünya Mirası Geçici Listesi''ndedir.',
   'Ağrı Doğubeyazıt''taki İshak Paşa Sarayı, Osmanlı''nın Lale Devri sonrasındaki batılılaşma etkilerini yansıtır ve merkezi ısıtma düzeniyle tanınır. UNESCO Dünya Mirası Geçici Listesi''ndedir.',
   'Adaylar Dolmabahçe Sarayı''nı (tamamen batı tarzı) işaretleyebilir. Dünyada ilk ısıtma sistemine sahip saray Doğu Anadolu''daki İshak Paşa Sarayı''dır.',
   'Aday batı tarzındaki Dolmabahçe Sarayı''na yönelebilir. Doğu Anadolu''da Doğubeyazıt''ta bulunan ve ısıtma düzeniyle anılan yapı İshak Paşa Sarayı''dır.'),
  ('3465cdad-e5d0-5e0b-a557-cc9d13790a70',
   'İslamiyet öncesi Türk toplumunda yerleşik hayata geçen ilk devlet olan Uygurlarda görülen gelişmelerden hangisi diğerlerinin **sonucu** olarak ortaya çıkmıştır?',
   'İslamiyet öncesi Türk toplumunda yerleşik hayata geçen ilk devlet olan Uygurlarda görülen gelişmelerden hangisi yerleşik hayata geçişin doğrudan mimari sonucudur?',
   '{"options": ["Maniheizm dininin resmi din olarak benimsenmesi", "Hayvancılığın yanında tarım ve ticaretin gelişmesi", "Kalıcı mimari eserler, saraylar ve tapınaklar inşa edilmesi", "Hareketli harf sistemine dayalı matbaanın kullanılması", "Töre kurallarının yazılı hukuk metinlerine dönüştürülmesi"], "correctIndex": 2}'::jsonb,
   '{"options": ["Maniheizm dininin resmi din olarak benimsenmesi", "Hayvancılığın yanında tarım ve ticaretin gelişmesi", "Kalıcı mimari eserler, saraylar ve tapınaklar inşa edilmesi", "Hareketli harf sistemine dayalı matbaanın kullanılması", "Töre kurallarının yazılı hukuk metinlerine dönüştürülmesi"], "correctIndex": 2}'::jsonb,
   'Uygurların Bögü Kağan döneminde et yemeyi ve savaşmayı yasaklayan Maniheizm dinini kabul etmeleri (A), onları yerleşik hayata ve tarıma yöneltmiş; bunun doğrudan fiziksel sonucu olarak çadır (otag) kültüründen kalıcı saray, ev ve tapınak mimarisine (C) geçilmiştir.',
   'Uygurların Bögü Kağan döneminde et yemeyi ve savaşmayı yasaklayan Maniheizm dinini kabul etmeleri (A), onları yerleşik hayata ve tarıma yöneltmiş; bunun doğrudan fiziksel sonucu olarak çadır (otag) kültüründen kalıcı saray, ev ve tapınak mimarisine (C) geçilmiştir.',
   'A şıkkı (Maniheizm’in kabulü) sonuç değil, yerleşik yaşama ve kalıcı mimariye geçişi tetikleyen temel nedendir.',
   'A şıkkı (Maniheizm’in kabulü) sonuç değil, yerleşik yaşama ve kalıcı mimariye geçişi tetikleyen temel nedendir.'),
  ('363c5130-8a61-4eb1-acc4-942229be8ab1',
   '1897 Osmanlı-Yunan Savaşı''nda Ethem Paşa komutasındaki Türk ordusunun Yunan ordusunu kesin bir hezimete uğrattığı, Mustafa Kemal''in Manastır Askeri İdadisi''nde öğrenci iken savaşa katılmak için okuldan kaçtığı tarihi meydan savaşı hangisidir?',
   '1897 Osmanlı-Yunan Savaşı''nda Ethem Paşa komutasındaki Türk ordusunun Yunan ordusunu kesin bir hezimete uğrattığı, Mustafa Kemal''in Manastır Askeri İdadisi''nde öğrenci iken savaşa katılmak için okuldan kaçtığı tarihi meydan savaşı hangisidir?',
   '{"options": ["Tesalya Savaşı", "Dömeke Meydan Muharebesi", "Preveze Muharebesi", "Yanya Savaşı", "Kırkkilise Savaşı"], "correctIndex": 1}'::jsonb,
   '{"options": ["Tesalya Savaşı", "Dömeke Meydan Muharebesi", "Preveze Muharebesi", "Yanya Savaşı", "Kırkkilise Savaşı"], "correctIndex": 1}'::jsonb,
   '1897 Dömeke Meydan Savaşı, Osmanlı''nın meydanda kazandığı son büyük zaferdir. Mustafa Kemal 16 yaşındayken bu savaşa katılmak için arkadaşıyla okuldan kaçmış fakat yakalanarak geri getirilmiştir.',
   '1897 Dömeke Meydan Savaşı, Osmanlı''nın meydanda kazandığı son büyük zaferdir. Mustafa Kemal 16 yaşındayken bu savaşa katılmak için arkadaşıyla okuldan kaçmış fakat yakalanarak geri getirilmiştir.',
   'Mustafa Kemal''in gençliğinde ''Gidip savaşmak için can attım'' dediği savaş 1897 Dömeke Savaşı''dır.',
   'Mustafa Kemal''in Manastır İdadisi yıllarında cepheye gönüllü gitme girişimi 1897 Osmanlı-Yunan Savaşı ile ilgilidir; Dömeke bu savaşın belirleyici muharebesidir.'),
  ('38fc8b50-ee76-46f8-9f1e-0c9966b56c9d',
   'İlk dünya haritasını ceylan derisi üzerine çizen ve Akdeniz''in kıyılarını, limanlarını anlatan ''Kitab-ı Bahriye'' adlı muazzam coğrafya eserini Kanuni Sultan Süleyman''a sunan ünlü Osmanlı denizcisi kimdir?',
   '1513 tarihli ünlü dünya haritasını ceylan derisi üzerine çizen ve Akdeniz''in kıyılarını, limanlarını anlatan ''Kitab-ı Bahriye'' adlı muazzam coğrafya eserini Kanuni Sultan Süleyman''a sunan ünlü Osmanlı denizcisi kimdir?',
   '{"options": ["Seydi Ali Reis", "Piri Reis", "Murat Reis", "Ali Macar Reis", "Kemal Reis"], "correctIndex": 1}'::jsonb,
   '{"options": ["Seydi Ali Reis", "Piri Reis", "Murat Reis", "Ali Macar Reis", "Kemal Reis"], "correctIndex": 1}'::jsonb,
   'Piri Reis 1513 ve 1528 yıllarında iki dünya haritası çizmiş ve Kitab-ı Bahriye eserini kaleme almıştır.',
   'Piri Reis 1513 ve 1528 yıllarında iki dünya haritası çizmiş ve Kitab-ı Bahriye eserini kaleme almıştır.',
   'Seydi Ali Reis ''Mir''atü''l-Memalik'' (Ülkelerin Aynası) eserinin yazarıdır; Kitab-ı Bahriye ve ilk dünya haritası Piri Reis''e aittir.',
   'Seydi Ali Reis "Mir''atü''l-Memalik"in yazarıdır; Kitab-ı Bahriye ve 1513 tarihli dünya haritası Piri Reis''e aittir.'),
  ('3a0ec655-abd0-4f05-b61e-3873039f2c8f',
   '1955 yılında Selanik''te Atatürk''ün doğduğu evin bombalandığı yönündeki asılsız haberler üzerine İstanbul''da gayrimüslim vatandaşların ev ve iş yerlerinin yağmalanmasına yol açan ve sıkıyönetim ilan edilmesine sebep olan üzücü olaylar hangisidir?',
   '1955 yılında Selanik''te Atatürk''ün doğduğu evin bombalandığına ilişkin abartılı haberler üzerine İstanbul''da gayrimüslim vatandaşların ev ve iş yerlerinin yağmalanmasına yol açan ve sıkıyönetim ilan edilmesine sebep olan üzücü olaylar hangisidir?',
   '{"options": ["Razgrad Hadisesi", "6-7 Eylül Olayları", "Vagon-Li Olayı", "Menemen Olayı", "Kanlı Pazar"], "correctIndex": 1}'::jsonb,
   '{"options": ["Razgrad Hadisesi", "6-7 Eylül Olayları", "Vagon-Li Olayı", "Menemen Olayı", "Kanlı Pazar"], "correctIndex": 1}'::jsonb,
   '6-7 Eylül 1955 Olayları, Kıbrıs meselesinin tırmandığı dönemde provokasyonlar sonucu İstanbul''da Rum ve gayrimüslim vatandaşların mallarına yönelik kitlesel şiddet eylemleridir.',
   '6-7 Eylül 1955 Olayları, Kıbrıs meselesinin tırmandığı dönemde provokasyonlar sonucu İstanbul''da Rum ve gayrimüslim vatandaşların mallarına yönelik kitlesel şiddet eylemleridir.',
   '6-7 Eylül Olayları DP döneminde yaşanmış en büyük iç krizlerden biridir.',
   '6-7 Eylül Olayları DP döneminde yaşanmış en büyük iç krizlerden biridir.'),
  ('3d24fbe7-9048-479f-982a-d8f5043c1532',
   'Osmanlı Devleti''nde Batı tarzında askeri ıslahatları başlatan ilk padişah I. Mahmut''tur.

I. Mahmut döneminde Fransa''dan getirilen, Humbaracı Ocağı''nı modernize eden, kendisine kont unvanına izafeten "Humbaracı Ahmet Paşa" adı verilen ve 1734''te Batı tarzı ilk askeri teknik okul olan "Hendesehane"yi kuran yabancı uzman kimdir?',
   'Osmanlı Devleti''nde Batı tarzında askeri ıslahatları başlatan ilk padişah I. Mahmut''tur.

I. Mahmut döneminde Fransa''dan getirilen, Humbaracı Ocağı''nı modernize eden, "Humbaracı Ahmet Paşa" adını alan ve 1734''te Batı tarzı ilk askeri teknik okul olan "Hendesehane"yi kuran yabancı uzman kimdir?',
   '{"options": ["Baron de Tott", "Melling", "Helmuth von Moltke", "Comte de Bonneval", "Donizetti Paşa"], "correctIndex": 3}'::jsonb,
   '{"options": ["Baron de Tott", "Melling", "Helmuth von Moltke", "Comte de Bonneval", "Donizetti Paşa"], "correctIndex": 3}'::jsonb,
   'Comte de Bonneval Müslüman olarak Humbaracı Ahmet Paşa adını almıştır. Osmanlı''da Batı tarzı ilk teknik askeri okul olan Hendesehane''yi (mühendislik mektebi) açmıştır.',
   'Comte de Bonneval Müslüman olarak Humbaracı Ahmet Paşa adını almıştır. Osmanlı''da Batı tarzı ilk teknik askeri okul olan Hendesehane''yi (mühendislik mektebi) açmıştır.',
   'Baron de Tott (III. Mustafa dönemi Sürat Topçuları) ile Comte de Bonneval (I. Mahmut dönemi Hendesehane) sıklıkla karıştırılır.',
   'Baron de Tott (III. Mustafa dönemi Sürat Topçuları) ile Comte de Bonneval (I. Mahmut dönemi Hendesehane) sıklıkla karıştırılır.'),
  ('404f27f6-de8b-4923-9f13-f373895aff6f',
   'Asya Hun Hükümdarı Mete Han, MÖ 201''de Baideng Kuşatması''nda 320 bin kişilik Çin ordusunu taktiksel sahte ricat ve hilal manevrasıyla kuşatıp teslim almasına ve Çin İmparatorluğu''nu dize getirmesine rağmen, Çin topraklarını doğrudan ele geçirmemiş; bölgeyi yalnızca yıllık vergiye bağlamakla yetinmiştir.

Mete Han’ın bu askerî ve siyasi stratejisinin temel amacı aşağıdakilerden hangisidir?',
   'Asya Hun Hükümdarı Mete Han, MÖ 201''de Baideng Kuşatması''nda 320 bin kişilik Çin ordusunu taktiksel sahte ricat ve hilal manevrasıyla kuşatmasına ve Çin İmparatorluğu''nu dize getirmesine rağmen, Çin topraklarını doğrudan ele geçirmemiş; bölgeyi yalnızca yıllık vergiye bağlamakla yetinmiştir.

Mete Han’ın bu askerî ve siyasi stratejisinin temel amacı aşağıdakilerden hangisidir?',
   '{"options": ["İpek Yolu ticaretinin denetimini tamamen Çinli tüccarlara bırakmak", "Kalabalık Çin nüfusu karşısında Türk milletinin asimile olmasını ve benliğini kaybetmesini önlemek", "Hun ordusundaki asker sayısının taarruz harekâtı için yetersiz kalması", "Çin Seddi’ni aşabilecek kuşatma silahlarının henüz geliştirilememiş olması", "Batı Asya ve Roma İmparatorluğu üzerine yapılacak yeni seferlere yoğunlaşmak"], "correctIndex": 1}'::jsonb,
   '{"options": ["İpek Yolu ticaretinin denetimini tamamen Çinli tüccarlara bırakmak", "Kalabalık Çin nüfusu karşısında Türk milletinin asimile olmasını ve benliğini kaybetmesini önlemek", "Hun ordusundaki asker sayısının taarruz harekâtı için yetersiz kalması", "Çin Seddi’ni aşabilecek kuşatma silahlarının henüz geliştirilememiş olması", "Batı Asya ve Roma İmparatorluğu üzerine yapılacak yeni seferlere yoğunlaşmak"], "correctIndex": 1}'::jsonb,
   'Mete Han, kalabalık Çin nüfusu içerisine yerleşilmesi halinde Türklerin yerleşik kültüre uyum sağlayarak örf, adet ve savaşçı kimliklerini kaybedip eriyeceklerini (asimilasyona uğrayacaklarını) öngörmüştür. Bu nedenle Çin''i sadece dışarıdan baskı ve vergi altında tutmayı tercih etmiştir.',
   'Mete Han, kalabalık Çin nüfusu içerisine yerleşilmesi halinde Türklerin yerleşik kültüre uyum sağlayarak örf, adet ve savaşçı kimliklerini kaybedip eriyeceklerini (asimilasyona uğrayacaklarını) öngörmüştür. Bu nedenle Çin''i sadece dışarıdan baskı ve vergi altında tutmayı tercih etmiştir.',
   'Adaylar "askeri gücün yetersizliği" (C şıkkı) veya "Çin Seddi engeli" (D şıkkı) gibi lojistik şıklara yönelebilir. Oysa soru kökünde Mete Han''ın orduyu zaten yendiği açıkça belirtilmiştir; gerekçe askeri değil, demografik ve kültürel korunma (milli benlik) refleksidir.',
   'Adaylar "askeri gücün yetersizliği" (C şıkkı) veya "Çin Seddi engeli" (D şıkkı) gibi lojistik şıklara yönelebilir. Oysa soru kökünde Mete Han''ın orduyu zaten yendiği açıkça belirtilmiştir; gerekçe askeri değil, demografik ve kültürel korunma (milli benlik) refleksidir.'),
  ('45d5a473-2345-438c-abcb-d13d450b3f55',
   'Hünkar İskelesi Antlaşması''nın 8 yıllık süresinin dolması üzerine İngiltere, Rusya, Fransa, Avusturya ve Prusya''nın katılımıyla 1841 yılında imzalanan ve Boğazların uluslararası statüsünü belirleyen ilk uluslararası sözleşme aşağıdakilerden hangisidir?',
   'Hünkar İskelesi Antlaşması''nın 8 yıllık süresinin dolması üzerine İngiltere, Rusya, Fransa, Avusturya ve Prusya''nın katılımıyla 1841 yılında imzalanan ve Boğazların uluslararası statüsünü belirleyen ilk uluslararası sözleşme aşağıdakilerden hangisidir?',
   '{"options": ["Londra Boğazlar Sözleşmesi", "Hünkar İskelesi Antlaşması", "Paris Barış Antlaşması", "Kütahya Antlaşması", "Bükreş Antlaşması"], "correctIndex": 0}'::jsonb,
   '{"options": ["Londra Boğazlar Sözleşmesi", "Hünkar İskelesi Antlaşması", "Paris Barış Antlaşması", "Kütahya Antlaşması", "Bükreş Antlaşması"], "correctIndex": 0}'::jsonb,
   '1841 Londra Boğazlar Sözleşmesi ile Boğazlar barış zamanında tüm devletlerin savaş gemilerine kapatılmış, ticaret gemilerine açık tutulmuştur. Böylece Boğazlar uluslararası bir komisyonun ve devletlerin ortak garantörlüğüne girmiştir.',
   '1841 Londra Boğazlar Sözleşmesi ile Boğazlar barış zamanında tüm devletlerin savaş gemilerine kapatılmış, ticaret gemilerine açık tutulmuştur. Böylece Boğazlar uluslararası bir sözleşmeye ve büyük devletlerin ortak güvencesine bağlanmıştır.',
   'Boğazlar''ın Osmanlı tek taraflı kontrolünden çıkıp ''uluslararası statü'' kazandığı belge 1841 Londra Boğazlar Sözleşmesi''dir.',
   'Boğazlar''ın Osmanlı tek taraflı kontrolünden çıkıp ''uluslararası statü'' kazandığı belge 1841 Londra Boğazlar Sözleşmesi''dir.'),
  ('4cfcb8e9-ea4f-4e58-a076-6722b0948ae7',
   'I. Balkan Savaşı''nda Osmanlı ordusunun hezimete uğraması üzerine 30 Mayıs 1913''te imzalanan Londra Antlaşması''na göre Osmanlı Devleti''nin batı sınırı hangi hat olarak belirlenmiştir?',
   'I. Balkan Savaşı''nda Osmanlı ordusunun hezimete uğraması üzerine 30 Mayıs 1913''te imzalanan Londra Antlaşması''na göre Osmanlı Devleti''nin batı sınırı hangi hat olarak belirlenmiştir?',
   '{"options": ["Meriç Nehri", "Çatalca Hattı", "Karasu Hattı", "Midye - Enez Hattı", "Tuna Hattı"], "correctIndex": 3}'::jsonb,
   '{"options": ["Meriç Nehri", "Çatalca Hattı", "Karasu Hattı", "Midye - Enez Hattı", "Tuna Hattı"], "correctIndex": 3}'::jsonb,
   'Londra Antlaşması ile Osmanlı Midye-Enez hattının batısındaki tüm topraklarını (Edirne, Kırklareli dahil tüm Doğu ve Batı Trakya ile Makedonya) kaybetmiştir.',
   'Londra Antlaşması ile Osmanlı Devleti Midye-Enez hattının batısındaki topraklarını (Edirne, Kırklareli, Batı Trakya ve Makedonya) kaybetmiştir.',
   'I. Balkan sonu sınırı Midye-Enez''dir. II. Balkan''da Edirne geri alınınca sınır Meriç Nehri olmuştur.',
   'I. Balkan sonu sınırı Midye-Enez''dir. II. Balkan''da Edirne geri alınınca sınır Meriç Nehri olmuştur.'),
  ('4ecce6e2-95f7-4a5d-af14-fb045ff49f85',
   '1881 yılında ilan edilen ''Muharrem Kararnamesi'' ile Osmanlı Devleti''nin iflasını açıklaması üzerine, Avrupalı alacaklı devletlerin borçlarını doğrudan tahsil etmek amacıyla kurdukları ve devletin gelir kaynaklarına (tuz, tütün, ipek, damga pulu vb.) el koyan uluslararası teşkilat aşağıdakilerden hangisidir?',
   '1881 yılında ilan edilen ''Muharrem Kararnamesi'' ile Osmanlı borçlarının ödenmesinin yeniden düzenlenmesi üzerine, Avrupalı alacaklı devletlerin borçlarını doğrudan tahsil etmek amacıyla kurdukları ve devletin gelir kaynaklarına (tuz, tütün, ipek, damga pulu vb.) el koyan uluslararası teşkilat aşağıdakilerden hangisidir?',
   '{"options": ["Reji İdaresi", "Osmanlı Bankası", "Kapitülasyon Komisyonu", "Düyun-ı Umumiye İdaresi (Genel Borçlar İdaresi)", "Hilal-i Ahmer Cemiyeti"], "correctIndex": 3}'::jsonb,
   '{"options": ["Reji İdaresi", "Osmanlı Bankası", "Kapitülasyon Komisyonu", "Düyun-ı Umumiye İdaresi (Genel Borçlar İdaresi)", "Hilal-i Ahmer Cemiyeti"], "correctIndex": 3}'::jsonb,
   'Düyun-ı Umumiye İdaresi (1881), Osmanlı maliyesini doğrudan yöneterek gelirleri haczeden ''devlet içinde devlet'' niteliğinde bir sömürge kurumuydu. Ekonomik bağımsızlığı tamamen yok etmiştir.',
   'Düyun-ı Umumiye İdaresi (1881), Osmanlı maliyesini doğrudan yöneterek gelirleri haczeden ''devlet içinde devlet'' niteliğinde bir sömürge kurumuydu. Ekonomik bağımsızlığı tamamen yok etmiştir.',
   'Düyun-ı Umumiye''nin kuruluşu Muharrem Kararnamesi iledir. Ramazan Kararnamesi (1875) faizleri ödeyememe ilanıdır.',
   'Düyun-ı Umumiye''nin kuruluşu Muharrem Kararnamesi iledir. Ramazan Kararnamesi (1875) faizleri ödeyememe ilanıdır.'),
  ('5204d6bb-9225-4eef-800d-55ef1781655a',
   'Doğu Anadolu''da Ağrı Doğubayazıt''ta yer alan, inşası 99 yıl süren, Selçuklu, Osmanlı ve Barok mimarisinin harmanlandığı ve dünyada ilk kez ''merkezi kalorifer/ısıtma sisteminin'' uygulandığı tarihi saray hangisidir?',
   'Doğu Anadolu''da Ağrı Doğubayazıt''ta yer alan, inşası 99 yıl süren, Selçuklu, Osmanlı ve Barok mimarisinin harmanlandığı ve merkezi ısıtma düzeniyle ünlü tarihi saray hangisidir?',
   '{"options": ["Topkapı Sarayı", "İshak Paşa Sarayı", "Dolmabahçe Sarayı", "Beylerbeyi Sarayı", "Çırağan Sarayı"], "correctIndex": 1}'::jsonb,
   '{"options": ["Topkapı Sarayı", "İshak Paşa Sarayı", "Dolmabahçe Sarayı", "Beylerbeyi Sarayı", "Çırağan Sarayı"], "correctIndex": 1}'::jsonb,
   'İshak Paşa Sarayı, kartal yuvası gibi bir tepeye kurulmuş, içinde cami, kütüphane, harem ve zindanları bulunan, taş kanallarla sıcak su dolaştırılarak ısıtılan ilk saraydır.',
   'İshak Paşa Sarayı yüksek bir tepeye kurulmuş; cami, kütüphane, harem ve zindan bölümleri olan, merkezi ısıtma düzeniyle tanınan bir saraydır.',
   'ÖSYM İshak Paşa Sarayı''nı hem mimari sentezi hem de dünyadaki ilk merkezi ısıtma sistemi özelliğiyle sıkça sorgular.',
   'İshak Paşa Sarayı hem mimari üslup karışımı hem de ısıtma düzeniyle sorulur; İstanbul saraylarıyla karıştırılmamalıdır.'),
  ('524df88b-ee37-4064-ab38-6bd64818a070',
   'Osmanlı Devleti''nde posta ve haberleşme ağını sağlayan, at değiştirmek ve dinlenmek amacıyla ana ticaret yolları üzerinde kurulan menzil teşkilatına ve ulaklara ne ad verilirdi?',
   'Osmanlı Devleti''nde posta ve haberleşme ağını sağlayan, at değiştirmek ve dinlenmek amacıyla ana ticaret yolları üzerinde kurulan duraklara ve ulaklara dayalı haberleşme teşkilatına ne ad verilirdi?',
   '{"options": ["Derbent Teşkilatı", "Mekkari Taifesi", "Kapan Hanı", "Avarız Vakfı", "Menzil Teşkilatı"], "correctIndex": 4}'::jsonb,
   '{"options": ["Derbent Teşkilatı", "Mekkari Taifesi", "Kapan Hanı", "Avarız Vakfı", "Menzil Teşkilatı"], "correctIndex": 4}'::jsonb,
   'Menzil teşkilatı haberleşme, ferman nakli ve posta atlarının değişim merkezleridir. Derbentçiler yol/geçit güvenliğini sağlar; Mekkariler ise yük ve taşımacılık yapar.',
   'Menzil teşkilatı haberleşme, ferman nakli ve posta atlarının değişim merkezleridir. Derbentçiler yol/geçit güvenliğini sağlar; Mekkariler ise yük ve taşımacılık yapar.',
   'Derbent = Geçit güvenliği; Menzil = Posta/Haberleşme; Mekkari = Nakliye ve taşımacılıktır.',
   'Derbent = Geçit güvenliği; Menzil = Posta/Haberleşme; Mekkari = Nakliye ve taşımacılıktır.'),
  ('532714e1-3a69-4085-ac20-8ea6cbf415a3',
   '1964 yılında Kıbrıs''ta Erenköy direnişinde Türk köylerini bombalayan Rum hücumbotlarına hava harekatı düzenlerken uçağı isabet alan, paraşütle atladıktan sonra Rumlar tarafından işkenceyle şehit edilen ilk Türk Hava Harp şehidi yüzbaşımız kimdir?',
   '1964 yılında Kıbrıs''ta Erenköy direnişinde Türk köylerini bombalayan Rum hücumbotlarına hava harekatı düzenlerken uçağı isabet alan, paraşütle atladıktan sonra Rumlar tarafından işkenceyle şehit edilen Kıbrıs''ta şehit düşen ilk Türk savaş pilotu olan yüzbaşımız kimdir?',
   '{"options": ["Fethi Bey", "Sadık Bey", "Nuri Demirağ", "Cengiz Topel", "Vecihi Hürkuş"], "correctIndex": 3}'::jsonb,
   '{"options": ["Fethi Bey", "Sadık Bey", "Nuri Demirağ", "Cengiz Topel", "Vecihi Hürkuş"], "correctIndex": 3}'::jsonb,
   'Yüzbaşı Cengiz Topel, Kıbrıs semalarında şehit düşen ilk Türk pilotudur. Adı Türkiye''nin dört bir yanındaki okul ve kışlalara verilmiştir.',
   'Yüzbaşı Cengiz Topel, Kıbrıs semalarında şehit düşen ilk Türk pilotudur. Adı Türkiye''nin dört bir yanındaki okul ve kışlalara verilmiştir.',
   'Kıbrıs davasının hava şehidi Cengiz Topel''dir.',
   'Kıbrıs davasının hava şehidi Cengiz Topel''dir.'),
  ('53c2774e-f35e-4b01-b346-39c4429cf4d2',
   '1878 Berlin Antlaşması ile ''Elviye-i Selase'' (Üç Sancak) olarak bilinen ve savaş tazminatı karşılığı Rusya''ya bırakılan şehirlerimiz hangileridir?',
   '1878 Berlin Antlaşması ile ''Elviye-i Selase'' (Üç Sancak) olarak bilinen ve savaş tazminatı karşılığı Rusya''ya bırakılan şehirlerimiz hangileridir?',
   '{"options": ["Kars - Ardahan - Batum", "Erzurum - Van - Muş", "Trabzon - Rize - Artvin", "Diyarbakır - Bitlis - Siirt", "Sivas - Kars - Bayburt"], "correctIndex": 0}'::jsonb,
   '{"options": ["Kars - Ardahan - Batum", "Erzurum - Van - Muş", "Trabzon - Rize - Artvin", "Diyarbakır - Bitlis - Siirt", "Sivas - Kars - Bayburt"], "correctIndex": 0}'::jsonb,
   'Kars, Ardahan ve Batum (Elviye-i Selase), 1878 Berlin Antlaşması ile Rusya''ya bırakılmış, 1918 Brest-Litowsk ve 1921 Moskova/Kars antlaşmalarıyla tekrar anavatana katılmıştır.',
   'Kars, Ardahan ve Batum (Elviye-i Selase), 1878 Berlin Antlaşması ile Rusya''ya bırakılmış, 1918 Brest-Litovsk ile geri alınmıştır. Kars ve Ardahan 1921 Moskova ve Kars antlaşmalarıyla Türkiye''de kalmış, Batum ise Gürcistan''a bırakılmıştır.',
   'Doğubayazıt Berlin''de Osmanlı''ya geri verilmiştir; Rusya''da kalanlar Kars, Ardahan ve Batum''dur.',
   'Doğubayazıt Berlin''de Osmanlı''ya geri verilmiştir; Rusya''da kalanlar Kars, Ardahan ve Batum''dur.'),
  ('560ca2b1-04a6-4f49-967f-9e7daeafa588',
   'Türklerin göçebe bozkır kültüründen yerleşik kent kültürüne geçişi mimari, dini ve toplumsal alanda köklü değişimlere yol açmıştır.

Türk tarihinde yerleşik hayata geçen ilk Türk devleti ve bu dönemde Maniheizm tapınaklarına verilen isim aşağıdakilerden hangisinde doğru verilmiştir?',
   'Türklerin göçebe bozkır kültüründen yerleşik kent kültürüne geçişi mimari, dini ve toplumsal alanda köklü değişimlere yol açmıştır.

Türk tarihinde yerleşik hayata geçen ilk Türk devleti ve bu devletin Bögü Kağan döneminde benimsediği din aşağıdakilerden hangisinde doğru verilmiştir?',
   '{"options": ["Göktürkler - Kümbet", "Hunlar - Kurgan", "Uygurlar - Stupa", "Karluklar - Cami", "Avarlar - Katedral"], "correctIndex": 2}'::jsonb,
   '{"options": ["Göktürkler - Budizm", "Hunlar - Zerdüştlük", "Uygurlar - Maniheizm", "Karluklar - Hristiyanlık", "Avarlar - Musevilik"], "correctIndex": 2}'::jsonb,
   'Bögü Kağan döneminde Maniheizm''i kabul eden Uygurlar yerleşik hayata geçen ilk Türk devletidir. Mani dini tapınaklarına ''Stupa'' adı verilmiş, fresk (duvar resmi) ve minyatür sanatı gelişmiştir.',
   'Yerleşik hayata geçen ilk Türk devleti Uygurlardır; Bögü Kağan döneminde Maniheizm benimsenmiş, tapınak mimarisi, fresk ve minyatür sanatı gelişmiştir.',
   'Kümbet Türk-İslam mimarisinin anıt mezarıdır; Uygurların Mani tapınakları ise Stupa''dır.',
   'Maniheizm (Uygurlar) ile Budizm veya Musevilik (Hazarlar) eşleştirmeleri karıştırılır; yerleşik hayata geçen ilk devletle dini birlikte düşünülmelidir.'),
  ('583403ae-1ea1-4642-b8da-9f5126ff443f',
   '1936-1939 yılları arasında İspanya''da Cumhuriyetçiler ile General Francisco Franco liderliğindeki Milliyetçiler arasında kanlı bir iç savaş yaşanmıştır. Nazi Almanyası''nın Kondor Lejyonu uçakları 1937''de Guernica kasabasını bombalayarak binlerce masum sivili katletmiştir.

Bu insanlık dramını ve savaşın vahşetini kübist tarzda ölümsüzleştiren ''Guernica'' tablosunun sahibi dünyaca ünlü İspanyol ressam kimdir?',
   '1936-1939 yılları arasında İspanya''da Cumhuriyetçiler ile General Francisco Franco liderliğindeki Milliyetçiler arasında kanlı bir iç savaş yaşanmıştır. Nazi Almanyası''nın Kondor Lejyonu uçakları 1937''de Guernica kasabasını bombalayarak çok sayıda sivilin ölümüne yol açmıştır.

Bu insanlık dramını ve savaşın vahşetini kübist tarzda ölümsüzleştiren ''Guernica'' tablosunun sahibi dünyaca ünlü İspanyol ressam kimdir?',
   '{"options": ["Salvador Dali", "Francisco Goya", "Claude Monet", "Vincent van Gogh", "Pablo Picasso"], "correctIndex": 4}'::jsonb,
   '{"options": ["Salvador Dali", "Francisco Goya", "Claude Monet", "Vincent van Gogh", "Pablo Picasso"], "correctIndex": 4}'::jsonb,
   'Guernica tablosu, Pablo Picasso tarafından 1937 Paris Uluslararası Fuarı İspanya pavyonu için çizilmiştir. Tablo, savaşın yıkıcılığını ve faşizmin vahşetini anlatan modern sanatın en önemli başyapıtıdır.',
   'Guernica tablosu, Pablo Picasso tarafından 1937 Paris Uluslararası Fuarı İspanya pavyonu için çizilmiştir. Tablo, savaşın yıkıcılığını ve faşizmin vahşetini anlatan modern sanatın en önemli başyapıtıdır.',
   'Sürrealist ressam Salvador Dali ile kübist Picasso sıkça karıştırılır. Guernica tablosu tartışmasız biçimde Pablo Picasso''ya aittir.',
   'Sürrealist ressam Salvador Dali ile kübist Picasso sıkça karıştırılır. Guernica tablosu tartışmasız biçimde Pablo Picasso''ya aittir.'),
  ('5dacca31-c30d-4107-84ad-bedd53d9b704',
   'Osmanlı Devleti''nin denizcilik faaliyetleri ve donanması ile ilgili aşağıdaki ifadelerden hangisi yanlıştır?',
   'Osmanlı Devleti''nin denizcilik faaliyetleri ve donanması ile ilgili aşağıdaki ifadelerden hangisi yanlıştır?',
   '{"options": ["Osmanlı''nın denizcilikle tanışması Orhan Bey döneminde Karesioğulları Beyliği''nin fethiyle başlamıştır.", "İlk Osmanlı tersanesi Yıldırım Bayezid döneminde Gelibolu''da inşa edilmiştir.", "28 Eylül 1538 Preveze Deniz Zaferi Türk Deniz Kuvvetleri Günü olarak kutlanır.", "Osmanlı donanması tarihte ilk kez Çeşme''de Ruslar tarafından yakılmıştır.", "Osmanlı donanmasının en üst amiraline ve yöneticisine ''Kaptanıderya'' adı verilirdi."], "correctIndex": 3}'::jsonb,
   '{"options": ["Osmanlı''nın denizcilikle tanışması Orhan Bey döneminde Karesioğulları Beyliği''nin fethiyle başlamıştır.", "İlk büyük Osmanlı tersanesi Yıldırım Bayezid döneminde Gelibolu''da inşa edilmiştir.", "28 Eylül 1538 Preveze Deniz Zaferi Türk Deniz Kuvvetleri Günü olarak kutlanır.", "Osmanlı donanması tarihte ilk kez Çeşme''de Ruslar tarafından yakılmıştır.", "Osmanlı donanmasının en üst amiraline ve yöneticisine ''Kaptanıderya'' adı verilirdi."], "correctIndex": 3}'::jsonb,
   'Osmanlı donanması tarihte İLK KEZ Çeşme''de değil; 1571 yılında İnebahtı''da (Haçlılar tarafından) yakılmıştır. Kronolojik sıralama: 1571 İnebahtı (Haçlı), 1770 Çeşme (Rus), 1827 Navarin (İngiliz-Fransız-Rus), 1853 Sinop (Rus) baskınlarıdır.',
   'Osmanlı donanması tarihte İLK KEZ Çeşme''de değil; 1571 yılında İnebahtı''da (Haçlılar tarafından) yakılmıştır. Kronolojik sıralama: 1571 İnebahtı (Haçlı), 1770 Çeşme (Rus), 1827 Navarin (İngiliz-Fransız-Rus), 1853 Sinop (Rus) baskınlarıdır.',
   'Donanmanın yakıldığı İLK yer İnebahtı''dır (Sokullu''nun ''Biz Kıbrıs''ı alarak sizin kolunuzu kestik...'' dediği olay).',
   'Donanmanın yakıldığı İLK yer İnebahtı''dır (Sokullu''nun ''Biz Kıbrıs''ı alarak sizin kolunuzu kestik...'' dediği olay).'),
  ('5e47d615-70fa-4e15-bfb3-1352435a844a',
   'Osmanlı medreselerinde öğretim süresi 4 yıldı. Medreseye ilk başlayan öğrenciye "Softa (Suhte)", bir yıl sonra bilgili öğrenciye "Danişmend", mezun olup stajyer öğretmen olanlara "Muid" denirdi.

Muidlikten sonra müderrislik yapabilmek için atama sırası bekleyen aday öğretmenlere ne ad verilirdi?',
   'Osmanlı medreselerinde medreseye ilk başlayan öğrenciye "Softa (Suhte)", bir yıl sonra bilgili öğrenciye "Danişmend", mezun olup stajyer öğretmen olanlara "Muid" denirdi.

Muidlikten sonra müderrislik yapabilmek için atama sırası bekleyen aday öğretmenlere ne ad verilirdi?',
   '{"options": ["Muid", "Müderris", "Muid-i Sani", "Mülazım", "Müsteşar"], "correctIndex": 3}'::jsonb,
   '{"options": ["Muid", "Müderris", "Muid-i Sani", "Mülazım", "Müsteşar"], "correctIndex": 3}'::jsonb,
   'Medrese mezunu olup atama sırası bekleyen adaya Mülazım, bu bekleme sürecine ise Mülazemet Sistemi denirdi (Mülazemet süresi ortalama 21 gün ile birkaç ay arası değişirdi).',
   'Medrese mezunu olup atama sırası bekleyen adaya Mülazım, bu bekleme sürecine ise Mülazemet Sistemi denirdi',
   'Adaylar Muid (yeni mezun stajyer) ile Mülazım (atama bekleyen öğretmen) terimlerini karıştırır.',
   'Adaylar Muid (yeni mezun stajyer) ile Mülazım (atama bekleyen öğretmen) terimlerini karıştırır.'),
  ('6327ec5a-591a-4f77-97c8-5f0c639107ef',
   'Sıfır (0) rakamını ilk kez matematiksel işlemlerde kullanan, ''El-Kitabü''l-Muhtasar fi Hisabi''l-Cebr ve''l-Mukabele'' adlı eseriyle ''Cebir'' biliminin kurucusu kabul edilen Türk-İslam bilgini aşağıdakilerden hangisidir?',
   'Sıfır (0) rakamını ve ondalık sayı sistemini İslam dünyasında tanıtan, ''El-Kitabü''l-Muhtasar fi Hisabi''l-Cebr ve''l-Mukabele'' adlı eseriyle ''Cebir'' biliminin kurucusu kabul edilen Türk-İslam bilgini aşağıdakilerden hangisidir?',
   '{"options": ["Biruni", "Farabi", "Ömer Hayyam", "Harezmi", "Ali Kuşçu"], "correctIndex": 3}'::jsonb,
   '{"options": ["Biruni", "Farabi", "Ömer Hayyam", "Harezmi", "Ali Kuşçu"], "correctIndex": 3}'::jsonb,
   'Harezmi sıfır rakamını ve algoritma (ismini Harezmi''den alır) kavramını matematiğe kazandıran büyük cebir dâhisidir.',
   'Harezmi sıfır rakamını ve algoritma (ismini Harezmi''den alır) kavramını matematiğe kazandıran büyük cebir dâhisidir.',
   'Algoritma terimi Harezmi''nin Batı dillerindeki söylenişinden türemiştir.',
   'Algoritma terimi Harezmi''nin Batı dillerindeki söylenişinden türemiştir.'),
  ('663b3992-e92f-475f-accd-c67e4ef33bc4',
   'Sokullu Mehmet Paşa''nın Sadrazamlığı döneminde ortaya atılan ancak Mimar Sinan''ın vefatı ve Kırım hanlarının ilgisizliği nedeniyle tamamlanamayan Don-Volga Kanal Projesi''nin temel amaçları arasında aşağıdakilerden hangisi yer almaz?',
   'Sokullu Mehmet Paşa''nın Sadrazamlığı döneminde ortaya atılan ancak ağır kış koşulları ve Kırım Hanı''nın isteksizliği nedeniyle tamamlanamayan Don-Volga Kanal Projesi''nin temel amaçları arasında aşağıdakilerden hangisi yer almaz?',
   '{"options": ["Rusya''nın güneye inmesini ve Kafkaslara yayılmasını engellemek", "Kırım Hanlığı''nı Rus tehdidine karşı korumak", "Hazar Denizi ile Karadeniz''i birleştirerek Orta Asya Türkleri ile doğrudan irtibat kurmak", "Süveyş Kanalı üzerinden Baharat Yolu''nu yeniden canlandırmak", "İran üzerine yapılacak askeri seferlerde donanmadan faydalanmak ve İran''ı kuzeyden baskı altına almak"], "correctIndex": 3}'::jsonb,
   '{"options": ["Rusya''nın güneye inmesini ve Kafkaslara yayılmasını engellemek", "Kırım Hanlığı''nı Rus tehdidine karşı korumak", "Hazar Denizi ile Karadeniz''i birleştirerek Orta Asya Türkleri ile doğrudan irtibat kurmak", "Süveyş Kanalı üzerinden Baharat Yolu''nu yeniden canlandırmak", "İran üzerine yapılacak askeri seferlerde donanmadan faydalanmak ve İran''ı kuzeyden baskı altına almak"], "correctIndex": 3}'::jsonb,
   'Süveyş Kanalı Projesi, Akdeniz ile Kızıldeniz''i birleştirmeyi ve Baharat Yolu''nu canlandırmayı hedefleyen bambaşka bir güney projesidir; Don ve Volga ırmaklarıyla bir ilgisi yoktur.',
   'Süveyş Kanalı Projesi, Akdeniz ile Kızıldeniz''i birleştirmeyi ve Baharat Yolu''nu canlandırmayı hedefleyen bambaşka bir güney projesidir; Don ve Volga ırmaklarıyla bir ilgisi yoktur.',
   'ÖSYM Don-Volga Projesi ile Süveyş Kanalı Projesi''nin hedeflerini birbirine katarak çeldirici hazırlar. Don-Volga = Rusya, Orta Asya Türkleri ve İran odaklıdır.',
   'ÖSYM Don-Volga Projesi ile Süveyş Kanalı Projesi''nin hedeflerini birbirine katarak çeldirici hazırlar. Don-Volga = Rusya, Orta Asya Türkleri ve İran odaklıdır.'),
  ('697ef783-d843-4ebe-92e7-a9de17363066',
   'Büyük Selçuklu ve Anadolu Selçuklu devletlerinde bizzat Sultanın başkanlık ettiği; ağır siyasi suçların (vatana ihanet), devlet memurları hakkındaki suiistimal şikayetlerinin, vakıfların denetiminin ve kadı kararlarına yapılan itirazların görüşülüp kesin hükme bağlandığı en üst yüksek yargı divanı aşağıdakilerden hangisidir?',
   'Büyük Selçuklu ve Anadolu Selçuklu devletlerinde bizzat Sultanın başkanlık ettiği; ağır siyasi suçların (vatana ihanet), devlet memurları hakkındaki suiistimal şikayetlerinin, vakıfların denetiminin ve kadı kararlarına yapılan itirazların görüşülüp kesin hükme bağlandığı en üst yüksek yargı divanı aşağıdakilerden hangisidir?',
   '{"options": ["Divan-ı Pervane", "Divan-ı Berid", "Divan-ı Mezalim", "Divan-ı Has", "Divan-ı Mezarlık"], "correctIndex": 2}'::jsonb,
   '{"options": ["Divan-ı Pervane", "Divan-ı Berid", "Divan-ı Mezalim", "Divan-ı Has", "Divan-ı İşraf"], "correctIndex": 2}'::jsonb,
   'Divan-ı Mezalim, hükümdarın bizzat başkanlık ettiği, kadıların çözemediği veya itiraz edilen ağır davalara bakan, kamu görevlilerini denetleyen yüksek mahkemedir. Bu divan günümüzün Yargıtay ve Danıştay fonksiyonlarını icra eder.',
   'Divan-ı Mezalim, hükümdarın bizzat başkanlık ettiği, kadıların çözemediği veya itiraz edilen ağır davalara bakan, kamu görevlilerini denetleyen yüksek mahkemedir. Bu divan günümüzün Yargıtay ve Danıştay fonksiyonlarını icra eder.',
   'ÖSYM Divan-ı Mezalim''in başkanının Sultan olduğu bilgisini çok sorar. Birçok aday davalara Kadıü''l-Kudat''ın başkanlık ettiğini sanarak yanılır.',
   'ÖSYM Divan-ı Mezalim''in başkanının Sultan olduğu bilgisini çok sorar. Birçok aday davalara Kadıü''l-Kudat''ın başkanlık ettiğini sanarak yanılır.'),
  ('7218a10c-6b65-4b5b-b423-b2c8d4949133',
   'Ekim 1991''de Sovyetler Birliği''nden bağımsızlığını ilan eden Azerbaycan Cumhuriyeti''nin ikinci cumhurbaşkanı olan, ''Biz bir millet, iki devletiz'' anlayışını benimseyen ve Türk milliyetçiliğinin büyük lideri olan şahsiyet kimdir?',
   'Ekim 1991''de Sovyetler Birliği''nden bağımsızlığını ilan eden Azerbaycan Cumhuriyeti''nin ikinci cumhurbaşkanı olan, Azerbaycan Halk Cephesi''ne liderlik eden ve Türk milliyetçiliğinin büyük lideri olan şahsiyet kimdir?',
   '{"options": ["Haydar Aliyev", "İlham Aliyev", "Ebulfez Elçibey", "Ayaz Muttalibov", "Mehmet Emin Resulzade"], "correctIndex": 2}'::jsonb,
   '{"options": ["Haydar Aliyev", "İlham Aliyev", "Ebulfez Elçibey", "Ayaz Muttalibov", "Mehmet Emin Resulzade"], "correctIndex": 2}'::jsonb,
   'Ebulfez Elçibey, Azerbaycan Halk Cephesi lideri ve bağımsız Azerbaycan''ın seçilmiş cumhurbaşkanıdır. Rus ordusunu Azerbaycan''dan çıkaran liderdir.',
   'Ebulfez Elçibey, Azerbaycan Halk Cephesi lideri ve bağımsız Azerbaycan''ın seçilmiş cumhurbaşkanıdır. Rus ordusunu Azerbaycan''dan çıkaran liderdir.',
   'Mehmet Emin Resulzade 1918 ilk cumhuriyetin lideridir; 1992 bağımsız Azerbaycan''ın milli lideri ise Ebulfez Elçibey''dir.',
   'Mehmet Emin Resulzade 1918 ilk cumhuriyetin lideridir; 1992 bağımsız Azerbaycan''ın milli lideri ise Ebulfez Elçibey''dir.'),
  ('7a899294-272d-4696-9648-9b948de31e1a',
   'Nisan-Haziran 1945 tarihleri arasında toplanan ve 50 devletin katılımıyla Birleşmiş Milletler Antlaşması''nın (BM Şartı) imzalanarak BM teşkilatının resmen kurulduğu uluslararası konferans aşağıdakilerden hangisidir?',
   'Nisan-Haziran 1945 tarihleri arasında toplanan ve 50 devletin katılımıyla Birleşmiş Milletler Antlaşması''nın (BM Şartı) imzalanarak BM teşkilatının resmen kurulduğu uluslararası konferans aşağıdakilerden hangisidir?',
   '{"options": ["Bretton Woods Konferansı", "Potsdam Konferansı", "Kazablanka Konferansı", "San Francisco Konferansı", "Dumbarton Oaks Konferansı"], "correctIndex": 3}'::jsonb,
   '{"options": ["Bretton Woods Konferansı", "Potsdam Konferansı", "Kazablanka Konferansı", "San Francisco Konferansı", "Dumbarton Oaks Konferansı"], "correctIndex": 3}'::jsonb,
   'Birleşmiş Milletler Cemiyeti, 25 Nisan - 26 Haziran 1945 tarihleri arasında toplanan San Francisco Konferansı ile resmen kurulmuştur. Türkiye de 51 kurucu devletten biri olarak antlaşmayı imzalamıştır.',
   'Birleşmiş Milletler, 25 Nisan - 26 Haziran 1945 tarihleri arasında toplanan San Francisco Konferansı ile resmen kurulmuştur. Türkiye de 51 kurucu devletten biri olarak antlaşmayı imzalamıştır.',
   'Bretton Woods para ve ekonomi (IMF/Dünya Bankası) konferansıdır. Potsdam ise Almanya''nın tasfiyesi konferansıdır. BM''nin bizzat kurulduğu konferans San Francisco''dur.',
   'Bretton Woods para ve ekonomi (IMF/Dünya Bankası) konferansıdır. Potsdam ise Almanya''nın tasfiyesi konferansıdır. BM''nin bizzat kurulduğu konferans San Francisco''dur.'),
  ('7c345438-2ead-4033-be99-3070bff6632c',
   'Gazneli Devleti''nin en kudretli hükümdarı olan Gazneli Mahmut; Abbasi halifesini Şii Büveyhoğulları baskısından kurtarmış, bunun üzerine Abbasi Halifesi el-Kadir Billah tarafından kendisine çeşitli unvanlar ve hilatlar tevdi edilmiştir.

Buna göre, dünya tarihinde "Sultan" unvanını resmi olarak kullanan ilk hükümdar olan Gazneli Mahmut''a halife tarafından verilen diğer unvanlar aşağıdakilerin hangisinde doğru verilmiştir?',
   'Gazneli Devleti''nin en güçlü hükümdarı Gazneli Mahmut''a, Sünni İslam''ı destekleyen siyaseti üzerine Abbasi Halifesi el-Kadir Billah tarafından unvanlar verilmiştir. ''Sultan'' unvanını kullanan ilk Türk hükümdarı kabul edilen Mahmut''a halifenin verdiği diğer unvanlar aşağıdakilerin hangisinde doğru verilmiştir?',
   '{"options": ["Ebu''l-Feth – Doğunun ve Batının Hükümdarı", "Hadimü''l-Haremeyn – Seyfüddin", "İlteriş – Apa Tarkan", "Zamanın Yeganesi – Alemin Aslanı", "Kutluğ – Şanyü"], "correctIndex": 3}'::jsonb,
   '{"options": ["Ebu''l-Feth – Doğunun ve Batının Hükümdarı", "Hadimü''l-Haremeyn – Seyfüddin", "İlteriş – Apa Tarkan", "Yeminü''d-Devle – Eminü''l-Mille", "Kutluğ – Şanyü"], "correctIndex": 3}'::jsonb,
   'Abbasi Halifesi, kendisini Şii tehlikesinden koruyan Gazneli Mahmut''a ''Sultan'' unvanının yanında MEB müfredatında yer alan ''Zamanın Yeganesi (Yeminü''d-Devle)'' ve ''Alemin Aslanı'' unvanlarını vermiştir. ''Ebu''l-Feth'' Sultan Alparslan''a, ''Doğunun ve Batının Hükümdarı'' Tuğrul Bey''e aittir.',
   'Halife el-Kadir Billah, Gazneli Mahmut''a "Yeminü''d-Devle" (devletin sağ eli) ve "Eminü''l-Mille" (milletin güvenilir kişisi) unvanlarını vermiştir. "Ebu''l-Feth" Alparslan''a, "Doğunun ve Batının Hükümdarı" Tuğrul Bey''e aittir.',
   'ÖSYM halifelerin Türk hükümdarlarına verdiği unvanları sıklıkla birbiriyle eşleştirerek sorar: Tuğrul Bey = Doğunun ve Batının Hükümdarı; Alparslan = Ebu''l-Feth; Gazneli Mahmut = Sultan / Zamanın Yeganesi / Alemin Aslanı.',
   'Halifelerin Türk hükümdarlarına verdiği unvanlar karıştırılır: Tuğrul Bey "Doğunun ve Batının Hükümdarı", Alparslan "Ebu''l-Feth", Gazneli Mahmut "Yeminü''d-Devle".'),
  ('7e0c9a7e-8fec-455d-9222-39a5f2a296fa',
   'I. Dünya Savaşı''ndan sonra Çarlık Rusyası''nın yıkılmasıyla Türkistan''da kurulan Hokand Muhtariyeti''ni kanlı şekilde yıkan Bolşeviklere karşı başlayan ''Basmacı Hareketi''nin ilk kıvılcımını yakan ve yerel direniş liderlerine verilen tarihi unvan aşağıdakilerden hangisidir?',
   'I. Dünya Savaşı''ndan sonra Çarlık Rusyası''nın yıkılmasıyla Türkistan''da kurulan Hokand Muhtariyeti''ni kanlı şekilde yıkan Bolşeviklere karşı başlayan ''Basmacı Hareketi''nin ilk kıvılcımını yakan ve yerel direniş liderlerine verilen tarihi unvan aşağıdakilerden hangisidir?',
   '{"options": ["Ataman", "İnal", "Bahadır", "Koranbaşı", "Subaşı"], "correctIndex": 3}'::jsonb,
   '{"options": ["Ataman", "İnal", "Bahadır", "Korbaşı", "Subaşı"], "correctIndex": 3}'::jsonb,
   'Basmacı Hareketi''nde bağımsızlık için savaşan Türkistan direniş liderlerine ''Koranbaşı'' adı verilirdi (Ergaş Koranbaşı, Şir Muhammed Bek vb.).',
   'Basmacı Hareketi''nde bağımsızlık için savaşan Türkistan direniş liderlerine ''Korbaşı'' adı verilirdi (Ergaş Korbaşı, Şir Muhammed Bek vb.).',
   'Koranbaşı Basmacı Hareketi''ne özgü askeri-sivil yerel lider unvanıdır. Enver Paşa bu liderleri birleştirmiştir.',
   'Korbaşı Basmacı Hareketi''ne özgü askeri-sivil yerel lider unvanıdır. Enver Paşa bu liderleri birleştirmiştir.'),
  ('814d2d56-1cbb-4c02-94b0-a0f315b8d416',
   'Diyarbakır merkezli kurulan ve en parlak dönemini Uzun Hasan zamanında yaşayan Akkoyunlular;
I. Kur''an-ı Kerim''i ilk kez Türkçeye tercüme ettirmeleri,
II. Dede Korkut Hikayeleri''ni ilk kez yazılı hale getirmeleri,
III. Ali Kuşçu ve Celaleddin Devvani gibi ünlü astronom ve matematikçileri yetiştirmeleri

özelliklerinden hangilerine sahiptir?',
   'Diyarbakır merkezli kurulan ve en parlak dönemini Uzun Hasan zamanında yaşayan Akkoyunlular;
I. Kur''an-ı Kerim''i Türkçeye tercüme ettirmeleri,
II. Dede Korkut Hikayeleri''ni ilk kez yazılı hale getirmeleri,
III. Ali Kuşçu ve Celaleddin Devvani gibi bilginleri himaye etmeleri

özelliklerinden hangilerine sahiptir?',
   '{"options": ["Yalnız I", "I ve II", "I ve III", "II ve III", "I, II ve III"], "correctIndex": 4}'::jsonb,
   '{"options": ["Yalnız I", "I ve II", "I ve III", "II ve III", "I, II ve III"], "correctIndex": 4}'::jsonb,
   'Verilen üç öncül de Akkoyunlulara aittir: Kur''an''ı Türkçeye çevirmişler, Dede Korkut''u yazıya geçirmişler ve Ali Kuşçu gibi bilginleri himaye etmişlerdir. Uzun Hasan ayrıca Avrupa saraylarında "Küçük Türk" (Fatih ise "Büyük Türk") olarak anılmıştır.',
   'Verilen üç öncül de Akkoyunlulara aittir: Kur''an''ı Türkçeye çevirtmişler, Dede Korkut''u yazıya geçirmişler ve Ali Kuşçu gibi bilginleri himaye etmişlerdir. Uzun Hasan ayrıca Avrupa saraylarında "Küçük Türk" (Fatih ise "Büyük Türk") olarak anılmıştır.',
   'Adaylar Dede Korkut''un Kıpçaklar veya Osmanlılar tarafından yazıya geçirildiğini zannedebilir. Dede Korkut''u derleyip kitaplaştıran Akkoyunlular''dır.',
   'Adaylar Dede Korkut''un Kıpçaklar veya Osmanlılar tarafından yazıya geçirildiğini zannedebilir. Dede Korkut''u derleyip kitaplaştıran Akkoyunlular''dır.'),
  ('819f436d-ad2e-41ac-bb58-ee19ccf8c382',
   '1040 Dandanakan Savaşı sonrasında toplanan kurultayda bağımsızlığını resmen ilan eden Büyük Selçuklu Devleti; adını Selçuk Bey''den almakla birlikte devletin gerçek kurucusu Tuğrul Bey''dir.

Büyük Selçuklu Devleti ile ilgili olarak aşağıda verilen bilgilerden hangisi yanlıştır?',
   '1040 Dandanakan Savaşı sonrasında toplanan kurultayda bağımsızlığını resmen ilan eden Büyük Selçuklu Devleti; adını Selçuk Bey''den almakla birlikte devletin gerçek kurucusu Tuğrul Bey''dir.

Büyük Selçuklu Devleti ile ilgili olarak aşağıda verilen bilgilerden hangisi yanlıştır?',
   '{"options": ["Selçukluların bilinen en eski atası ''Demiryaylı'' lakaplı Dukak Bey''dir.", "Kuruluş döneminde başkent sırasıyla Nişabur, Rey ve İsfahan şehirlerine taşınmıştır.", "Devletin resmi yazışma dili ve edebiyat dili Farsça, bilim dili ise Arapça olmuştur.", "Oğuzların Üçoklar kolunun Kınık boyu tarafından kurulmuştur.", "Hükümdarları ilk kez ''Padişah'' unvanını kullanarak Orta Asya Türk unvanlarını tamamen terk etmiştir."], "correctIndex": 4}'::jsonb,
   '{"options": ["Selçukluların bilinen en eski atası ''Demiryaylı'' lakaplı Dukak Bey''dir.", "Kuruluş döneminde başkent sırasıyla Nişabur, Rey ve İsfahan şehirlerine taşınmıştır.", "Devletin resmi yazışma dili ve edebiyat dili Farsça, bilim dili ise Arapça olmuştur.", "Oğuzların Üçoklar kolunun Kınık boyu tarafından kurulmuştur.", "Hükümdarları ilk kez ''Padişah'' unvanını kullanarak Orta Asya Türk unvanlarını tamamen terk etmiştir."], "correctIndex": 4}'::jsonb,
   'Tarihte ilk kez ''Padişah'' unvanını kullanan hükümdar Gazneli Alp Tigin''dir; Osmanlılar ve Selçuklular da bu unvandan yararlanmıştır. Ancak Selçuklu hükümdarları Tuğrul, Çağrı, Alparslan gibi saf Türkçe isimleri ve Yabgu/Sultan unvanlarını kullanmış, Orta Asya geleneklerini tamamen terk etmemiştir.',
   'Selçuklu hükümdarları Sultan unvanını kullanmakla birlikte Tuğrul, Çağrı, Alp Arslan gibi Türkçe adlarını ve Orta Asya geleneklerini tümüyle terk etmemiştir. "Padişah" unvanına geçildiği ve Orta Asya unvanlarının tamamen bırakıldığı yargısı yanlıştır.',
   'Adaylar Selçukluların boyunu (Kınık) Osmanlıların boyu (Kayı) ile karıştırabilir. Selçuklular Oğuzların Üçok kolunun Kınık boyudur; Osmanlılar ise Bozok kolunun Kayı boyudur.',
   'Adaylar Selçukluların boyunu (Kınık) Osmanlıların boyu (Kayı) ile karıştırabilir. Selçuklular Oğuzların Üçok kolunun Kınık boyudur; Osmanlılar ise Bozok kolunun Kayı boyudur.'),
  ('84662f9e-77c7-4700-be56-48ffb339ce25',
   'Osmanlı Devleti''nde yönetici zümre; Seyfiye (Kılıç Ehli / Askeri ve İdari), İlmiye (Din, Hukuk ve Eğitim) ve Kalemiye (Bürokrasi ve Maliye) olmak üzere üç sınıfa ayrılmıştır.

Buna göre aşağıdaki eşleştirmelerden hangisi ''İlmiye'' sınıfına mensuptur?',
   'Osmanlı Devleti''nde yönetici zümre; Seyfiye (Kılıç Ehli / Askeri ve İdari), İlmiye (Din, Hukuk ve Eğitim) ve Kalemiye (Bürokrasi ve Maliye) olmak üzere üç sınıfa ayrılmıştır.

Buna göre aşağıdaki eşleştirmelerden hangisi ''İlmiye'' sınıfına mensuptur?',
   '{"options": ["Şeyhülislam - Kazasker - Kadı - Müderris", "Sadrazam - Beylerbeyi - Sancakbeyi", "Defterdar - Nişancı - Reisülküttap", "Yeniçeri Ağası - Subaşı - Kaptanıderya", "Tımarlı Sipahi - Silahtar - Sipahi"], "correctIndex": 0}'::jsonb,
   '{"options": ["Şeyhülislam - Kazasker - Kadı - Müderris", "Sadrazam - Beylerbeyi - Sancakbeyi", "Defterdar - Nişancı - Reisülküttap", "Yeniçeri Ağası - Subaşı - Kaptanıderya", "Tımarlı Sipahi - Silahtar - Sipahi"], "correctIndex": 0}'::jsonb,
   'İlmiye sınıfı üyeleri medrese çıkışlı ve Müslüman Türk kökenli olmak zorundadır. Şeyhülislam, Kazasker, Kadı, Müderris, Kassam, İmam ve Müftüler ilmiye sınıfındadır.',
   'İlmiye sınıfı üyeleri medrese çıkışlı Müslümanlardır. Şeyhülislam, Kazasker, Kadı, Müderris, Kassam, İmam ve Müftüler ilmiye sınıfındadır.',
   'Kazasker isminde ''asker'' geçmesine rağmen kesinlikle Seyfiye DEĞİLDİR; adalet ve eğitim işlerine baktığı için en yetkili İLMİYE sınıfı üyesidir.',
   'Kazasker isminde ''asker'' geçmesine rağmen kesinlikle Seyfiye DEĞİLDİR; adalet ve eğitim işlerine baktığı için en yetkili İLMİYE sınıfı üyesidir.'),
  ('92d52e7d-54a6-45de-9204-3f33bf086595',
   '21 Temmuz 1905 tarihinde Ermeni Taşnak komitacılarının II. Abdülhamit''e yönelik Cuma Namazı çıkışında Yıldız Camii önünde gerçekleştirdikleri bombalı suikast girişimi tarihe ne adla geçmiştir?',
   '21 Temmuz 1905 tarihinde Ermeni Taşnak komitacılarının II. Abdülhamit''e yönelik Cuma Namazı çıkışında Yıldız Camii önünde gerçekleştirdikleri bombalı suikast girişimi tarihe ne adla geçmiştir?',
   '{"options": ["Çırağan Olayı", "Kuleli Vakası", "Bab-ı Ali Baskını", "Selamlık Hadisesi", "Yıldız Suikastı"], "correctIndex": 4}'::jsonb,
   '{"options": ["Çırağan Olayı", "Kuleli Vakası", "Bab-ı Ali Baskını", "Edirne Vakası", "Yıldız Suikastı"], "correctIndex": 4}'::jsonb,
   'Yıldız Suikastı''nda saatli bomba yüklü araba patlatılmış, Şeyhülislam ile birkaç dakika ayaküstü sohbet eden II. Abdülhamit ölümden kıl payı kurtulmuştur. Tevfik Fikret bu suikast için ''Bir Lahza-i Teahhur'' (Bir Anlık Gecikme) şiirini yazmıştır.',
   'Yıldız Suikastı''nda saatli bomba yüklü araba patlatılmış, Şeyhülislam ile birkaç dakika ayaküstü sohbet eden II. Abdülhamit ölümden kıl payı kurtulmuştur. Tevfik Fikret bu suikast için ''Bir Lahza-i Teahhur'' (Bir Anlık Gecikme) şiirini yazmıştır.',
   'Yıldız Suikastı II. Abdülhamit''e yöneliktir ve Tevfik Fikret''in ''Şanlı Avcı'' dediği olaydır.',
   'Tevfik Fikret''in "Bir Lahza-i Teahhur" şiirinde suikastçıyı "şanlı avcı" diye andığı olay budur; başka saray baskınlarıyla karıştırılmamalıdır.'),
  ('95f8ec3f-1ecf-4dbc-bbe1-53fd477297c0',
   'Türkiye''de II. Dünya Savaşı sonrasında çok partili siyasi hayata geçiş hızlanmıştır. 1945 yılında Nuri Demirağ tarafından Milli Kalkınma Partisi kurulmuş; ardından CHP içindeki muhalif milletvekilleri tarafından ''Dörtlü Takrir'' verilmiştir.

Aşağıdaki siyasetçilerden hangisi CHP''den ayrılarak 7 Ocak 1946''da Demokrat Parti''yi (DP) kuran ''Dörtlü Takrir'' imzacılarından biri değildir?',
   'Türkiye''de II. Dünya Savaşı sonrasında çok partili siyasi hayata geçiş hızlanmıştır. 1945 yılında Nuri Demirağ tarafından Milli Kalkınma Partisi kurulmuştur. Aynı yıl CHP içindeki muhalif milletvekilleri tarafından ''Dörtlü Takrir'' verilmiştir.

Aşağıdaki siyasetçilerden hangisi CHP''den ayrılarak 7 Ocak 1946''da Demokrat Parti''yi (DP) kuran ''Dörtlü Takrir'' imzacılarından biri değildir?',
   '{"options": ["Celal Bayar", "Adnan Menderes", "Fuat Köprülü", "Fevzi Çakmak", "Refik Koraltan"], "correctIndex": 3}'::jsonb,
   '{"options": ["Celal Bayar", "Adnan Menderes", "Fuat Köprülü", "Fevzi Çakmak", "Refik Koraltan"], "correctIndex": 3}'::jsonb,
   'Demokrat Parti''nin kurucuları olan Dörtlü Takrir heyeti ''C-A-F-E-R'' (Celal Bayar, Adnan Menderes, Fuat Köprülü, Refik Koraltan) olarak kodlanır. Mareşal Fevzi Çakmak ise 1948''de kurulan Millet Partisi''nin onursal başkanı olmuştur.',
   'Demokrat Parti''nin kurucuları olan Dörtlü Takrir imzacıları Celal Bayar, Adnan Menderes, Fuat Köprülü ve Refik Koraltan''dır. Mareşal Fevzi Çakmak ise 1948''de kurulan Millet Partisi''nin onursal başkanı olmuştur.',
   'Fevzi Çakmak DP listesinden bağımsız vekil seçilmiş olsa da Dörtlü Takrir''i veren ve DP''yi kuran dört isim arasında yer almaz; Millet Partisi kurucusudur.',
   'Fevzi Çakmak DP listesinden bağımsız vekil seçilmiş olsa da Dörtlü Takrir''i veren ve DP''yi kuran dört isim arasında yer almaz; Millet Partisi kurucusudur.'),
  ('977dd65d-23d3-4b5f-84c5-a1cc918dfc1d',
   '1937 yılında imzalanan Sadabad Paktı ile ilgili;
I. Pakt İtalya''nın Habeşistan''ı işgali ve Orta Doğu''ya yönelik tehditleri üzerine imzalanmıştır.
II. Pakt Tahran''da Türkiye, İran, Irak ve Afganistan arasında akdedilmiştir.
III. Suriye, Hatay üzerindeki hak iddiaları ve Irak ile sınır ihtilafları sebebiyle pakta katılmamıştır.

Yukarıda verilen bilgilerden hangileri doğrudur?',
   '1937 yılında imzalanan Sadabad Paktı ile ilgili;
I. Pakt İtalya''nın Habeşistan''ı işgali ve Orta Doğu''ya yönelik tehditleri üzerine imzalanmıştır.
II. Pakt Tahran''da Türkiye, İran, Irak ve Afganistan arasında akdedilmiştir.
III. Pakta katılan devletler birbirlerinin sınırlarına saygı göstermeyi taahhüt etmiştir.

Yukarıda verilen bilgilerden hangileri doğrudur?',
   '{"options": ["Yalnız I", "I ve II", "II ve III", "I ve III", "I, II ve III"], "correctIndex": 4}'::jsonb,
   '{"options": ["Yalnız I", "I ve II", "II ve III", "I ve III", "I, II ve III"], "correctIndex": 4}'::jsonb,
   'Sadabad Paktı ile Türkiye doğu sınırlarını güvence altına almıştır. Suriye Hatay sorunu yüzünden pakta girmemiştir. Üç öncül de tarihsel olarak kesin doğrudur.',
   'Sadabad Paktı ile Türkiye doğu sınırlarını güvence altına almıştır. Pakt Tahran''da Türkiye, İran, Irak ve Afganistan arasında imzalanmış; taraflar ortak sınırlarına saygı göstermeyi taahhüt etmiştir. Üç öncül de doğrudur.',
   'Balkan Antantı''na Bulgaristan, Sadabad Paktı''na ise Suriye katılmamıştır. Bu iki ''katılmayan ülke'' ÖSYM''nin en sevdiği çeldiricidir.',
   'Balkan Antantı (1934) batı, Sadabad Paktı (1937) doğu sınırlarıyla ilgilidir; üye devletlerin karıştırılması adayı yanıltır.'),
  ('9c48b8b1-a109-4f06-afbb-e79018f90ebf',
   '1853-1856 Kırım Savaşı''nda Rusya''nın Sinop''ta Osmanlı donanmasını yakması üzerine İngiltere, Fransa ve Piyemonte (İtalya) Osmanlı''nın yanında savaşa girmiştir.

Kırım Savaşı sırasında modern hemşireliğin temellerini atan, Üsküdar Selimiye Kışlası''nda yaralı askerleri gece elinde lambasıyla tedavi ettiği için ''Lambalı Kadın'' (The Lady with the Lamp) unvanını alan ünlü hekim kimdir?',
   '1853-1856 Kırım Savaşı''nda Rusya''nın Sinop''ta Osmanlı donanmasını yakması üzerine İngiltere, Fransa ve Piyemonte (İtalya) Osmanlı''nın yanında savaşa girmiştir.

Kırım Savaşı sırasında modern hemşireliğin temellerini atan, Üsküdar Selimiye Kışlası''nda yaralı askerlere gece elinde lambasıyla baktığı için ''Lambalı Kadın'' (The Lady with the Lamp) unvanını alan ünlü hemşire kimdir?',
   '{"options": ["Clara Barton", "Florence Nightingale", "Safiye Ali", "Marie Curie", "Halide Edip Adıvar"], "correctIndex": 1}'::jsonb,
   '{"options": ["Clara Barton", "Florence Nightingale", "Safiye Ali", "Marie Curie", "Halide Edip Adıvar"], "correctIndex": 1}'::jsonb,
   'Florence Nightingale, Kırım Savaşı''nda Selimiye Kışlası''nda İngiliz ve Osmanlı yaralı askerlerine gönüllü hemşirelik yapmış, hijyen şartlarını düzelterek binlerce askerin hayatını kurtarmıştır.',
   'Florence Nightingale, Kırım Savaşı''nda Selimiye Kışlası''nda İngiliz ve Osmanlı yaralı askerlerine gönüllü hemşirelik yapmış, hijyen şartlarını düzelterek binlerce askerin hayatını kurtarmıştır.',
   'ÖSYM Kırım Savaşı''nda ''Lambalı Kadın'' lakaplı Florence Nightingale''i defalarca sınav sorusu yapmıştır.',
   'ÖSYM Kırım Savaşı''nda ''Lambalı Kadın'' lakaplı Florence Nightingale''i defalarca sınav sorusu yapmıştır.'),
  ('a36b7fcb-9f4f-43a8-b374-d57a44b218c8',
   'Topkapı Sarayı idari ve fonksiyonel açıdan Birun, Enderun ve Harem olmak üzere üç ana kısımdan oluşmaktadır.

Hristiyan tebaadan devşirilen yetenekli çocukların saray terbiyesiyle eğitilerek sadrazam, vezir, beylerbeyi, hattat ve şair gibi üst düzey yönetici ve sanatkârların yetiştirildiği; II. Mahmut döneminde önemini kaybetmesiyle yerine "Mekteb-i Maarif-i Adliye"nin açıldığı saray bölümü aşağıdakilerden hangisidir?',
   'Topkapı Sarayı idari ve fonksiyonel açıdan Birun, Enderun ve Harem olmak üzere üç ana kısımdan oluşmaktadır.

Hristiyan tebaadan devşirilen yetenekli çocukların saray terbiyesiyle eğitilerek sadrazam, vezir, beylerbeyi, hattat ve şair gibi üst düzey yönetici ve sanatkârların yetiştirildiği; II. Mahmut döneminde önemini kaybetmesiyle yerine "Mekteb-i Maarif-i Adliye"nin açıldığı saray bölümü aşağıdakilerden hangisidir?',
   '{"options": ["Birun", "Harem-i Hümayun", "Darüssaade", "Enderun", "Babüssaade"], "correctIndex": 3}'::jsonb,
   '{"options": ["Birun", "Harem-i Hümayun", "Darüssaade", "Enderun", "Babüssaade"], "correctIndex": 3}'::jsonb,
   'Enderun (İç Saray), ilk kez I. Murat döneminde Edirne Sarayı''nda temelleri atılan, Fatih döneminde Topkapı Sarayı''nda kurumsallaşan elit devlet adamı yetiştirme mektebidir. Buraya Müslüman Türk ailelerin ve Yahudilerin çocukları alınmaz, devşirmeler alınırdı.',
   'Enderun (İç Saray), ilk kez II. Murat döneminde Edirne Sarayı''nda temelleri atılan, Fatih döneminde Topkapı Sarayı''nda kurumsallaşan elit devlet adamı yetiştirme mektebidir. Buraya Müslüman Türk ailelerin ve Yahudilerin çocukları alınmaz, devşirmeler alınırdı.',
   'Adaylar Birun (dış saray - elçilerin kabul edildiği, divanın toplandığı yer) ile Enderun''u karıştırabilir. Enderun doğrudan bir "yönetici okulu"dur.',
   'Adaylar Birun (dış saray - elçilerin kabul edildiği, divanın toplandığı yer) ile Enderun''u karıştırabilir. Enderun doğrudan bir "yönetici okulu"dur.'),
  ('a47e95fb-7af1-4da7-bcde-66535c6070cd',
   'II. Abdülhamit döneminde Ermeni çetelerinin Doğu Anadolu''daki köylere ve Türk yerleşimlerine yönelik terör eylemlerini engellemek ve sınır güvenliğini sağlamak amacıyla Doğu''daki aşiretlerden kurulan süvari alaylarına ne ad verilmiştir?',
   'II. Abdülhamit döneminde Ermeni çetelerinin Doğu Anadolu''daki köylere ve Türk yerleşimlerine yönelik terör eylemlerini engellemek ve sınır güvenliğini sağlamak amacıyla Doğu''daki aşiretlerden kurulan süvari alaylarına ne ad verilmiştir?',
   '{"options": ["Hamidiye Alayları", "Asakir-i Mansure", "Kuvayımilliye", "Sekban-ı Cedit", "Başıbozuklar"], "correctIndex": 0}'::jsonb,
   '{"options": ["Hamidiye Alayları", "Asakir-i Mansure", "Kuvayımilliye", "Sekban-ı Cedit", "Başıbozuklar"], "correctIndex": 0}'::jsonb,
   'Hamidiye Süvari Alayları, II. Abdülhamit tarafından doğudaki Kürt ve Türkmen aşiretlerinden teşkil edilmiş, Rus ve Ermeni çetelerine karşı sınır güvenliğinde çok etkili olmuştur.',
   'Hamidiye Süvari Alayları, II. Abdülhamit tarafından doğudaki Kürt ve Türkmen aşiretlerinden teşkil edilmiş, Rus ve Ermeni çetelerine karşı sınır güvenliğinde çok etkili olmuştur.',
   'Hamidiye Alayları II. Abdülhamit''in adını taşır ve düzenli süvari birlikleridir.',
   'Hamidiye Alayları II. Abdülhamit''in adını taşır ve aşiretlerden kurulan süvari alaylarıdır; düzenli ordu birlikleriyle karıştırılmamalıdır.'),
  ('a64e811c-5b11-4a04-8867-af5c62ef5df6',
   'II. Dünya Savaşı sırasında Türkiye fiilen savaşa girmemesine rağmen bir milyona yakın genç erkeğin silah altına alınması üretimde büyük düşüşe yol açmış, karaborsacılık ve fahiş fiyat artışları baş göstermiştir.

Türkiye''de hükümetin bu olağanüstü dönemde fiyatları denetlemek, fabrikalara el koyabilmek ve çalışma zorunluluğu getirebilmek amacıyla 1940 yılında çıkardığı kapsamlı olağanüstü yetki kanunu aşağıdakilerden hangisidir?',
   'II. Dünya Savaşı sırasında Türkiye fiilen savaşa girmemesine rağmen bir milyona yakın genç erkeğin silah altına alınması üretimde büyük düşüşe yol açmış, karaborsacılık ve fahiş fiyat artışları baş göstermiştir.

Türkiye''de hükümetin bu olağanüstü dönemde fiyatları denetlemek, fabrikalara el koyabilmek ve çalışma zorunluluğu getirebilmek amacıyla 1940 yılında çıkardığı kapsamlı olağanüstü yetki kanunu aşağıdakilerden hangisidir?',
   '{"options": ["Milli Korunma Kanunu", "Takrir-i Sükun Kanunu", "Teşvik-i Sanayi Kanunu", "Hıyanet-i Vataniye Kanunu", "Varlık Vergisi Kanunu"], "correctIndex": 0}'::jsonb,
   '{"options": ["Milli Korunma Kanunu", "Takrir-i Sükun Kanunu", "Teşvik-i Sanayi Kanunu", "Hıyanet-i Vataniye Kanunu", "Varlık Vergisi Kanunu"], "correctIndex": 0}'::jsonb,
   '1940 yılında çıkarılan Milli Korunma Kanunu ile hükümete ekonomiyi doğrudan denetleme, ürünlere narh koyma, zorunlu çalışma mükellefiyeti getirme ve gerektiğinde işletmelere el koyma gibi olağanüstü geniş yetkiler tanınmıştır. Petrol Ofisi ve Et ve Balık Kurumu bu kanuna dayanılarak kurulmuştur.',
   '1940 yılında çıkarılan Milli Korunma Kanunu ile hükümete ekonomiyi doğrudan denetleme, ürünlere narh koyma, zorunlu çalışma mükellefiyeti getirme ve gerektiğinde işletmelere el koyma gibi olağanüstü geniş yetkiler tanınmıştır.',
   'Varlık Vergisi (1942) savaş zenginlerinden ve tüccarlardan bir defaya mahsus alınan servet vergisidir; devletin ekonomiye genel müdahalesini düzenleyen temel çatı kanun ise ''Milli Korunma Kanunu''dur.',
   'Varlık Vergisi (1942) savaş zenginlerinden ve tüccarlardan bir defaya mahsus alınan servet vergisidir; devletin ekonomiye genel müdahalesini düzenleyen temel çatı kanun ise ''Milli Korunma Kanunu''dur.'),
  ('a82d45e3-6cda-436e-b89a-97c260fc1845',
   '1964 yılında Türkiye''nin Kıbrıs''taki Rum katliamlarını önlemek amacıyla adaya müdahale kararı alması üzerine, ABD Başkanı Lyndon Johnson''ın Başbakan İsmet İnönü''ye gönderdiği ve ''Türkiye ABD silahlarını Kıbrıs''ta kullanamaz, Sovyetler saldırırsa NATO Türkiye''yi korumaz'' tehdidini içeren tarihi mektuba ne ad verilir?',
   '1964 yılında Türkiye''nin Kıbrıs''taki Rum katliamlarını önlemek amacıyla adaya müdahale kararı alması üzerine, ABD Başkanı Lyndon Johnson''ın Başbakan İsmet İnönü''ye gönderdiği ve ''Türkiye ABD silahlarını Kıbrıs''ta kullanamaz, Sovyetler saldırırsa NATO Türkiye''yi korumaz'' tehdidini içeren tarihi mektuba ne ad verilir?',
   '{"options": ["Truman Mektubu", "Johnson Mektubu", "Eisenhower Muhtırası", "Kissinger Raporu", "Acheson Planı"], "correctIndex": 1}'::jsonb,
   '{"options": ["Truman Mektubu", "Johnson Mektubu", "Eisenhower Muhtırası", "Kissinger Raporu", "Acheson Planı"], "correctIndex": 1}'::jsonb,
   'Haziran 1964 Johnson Mektubu, Türk-Amerikan ilişkilerinde kırılma noktası olmuş; İnönü mektuba ''Yeni bir dünya kurulur ve Türkiye de orada yerini alır'' tarihi cevabını vermiştir.',
   'Haziran 1964 Johnson Mektubu, Türk-Amerikan ilişkilerinde kırılma noktası olmuş; İnönü''nün aynı yıl söylediği ''Yeni bir dünya kurulur ve Türkiye de orada yerini alır'' sözü bu dönemle anılır.',
   'Johnson Mektubu Kıbrıs krizi sebebiyle İnönü''ye gönderilen diplomatik şantaj mektubudur.',
   'Johnson Mektubu Kıbrıs krizi sebebiyle İnönü''ye gönderilen diplomatik şantaj mektubudur.'),
  ('abce86fa-c800-40fa-8703-2844567a78c9',
   'Osmanlı Devleti''nde ilk medrese hangi padişah döneminde ve nerede açılmıştır?',
   'Osmanlı Devleti''nde ilk medrese hangi padişah döneminde ve nerede açılmıştır?',
   '{"options": ["Osman Bey - Söğüt", "I. Murat - Edirne", "Orhan Bey - İznik", "Yıldırım Bayezid - Bursa", "Çelebi Mehmet - Amasya"], "correctIndex": 2}'::jsonb,
   '{"options": ["Osman Bey - Söğüt", "I. Murat - Edirne", "Orhan Bey - İznik", "Yıldırım Bayezid - Bursa", "Çelebi Mehmet - Amasya"], "correctIndex": 2}'::jsonb,
   'İlk Osmanlı medresesi 1331 yılında Orhan Bey tarafından İznik''te açılan ''İznik Orhaniyesi''dir (Süleyman Paşa Medresesi). İlk başmüderrisi ise Davud-ı Kayseri''dir.',
   'İlk Osmanlı medresesi 1331 yılında Orhan Bey tarafından İznik''te açılan ''İznik Orhaniyesi''dir. İlk başmüderrisi ise Davud-ı Kayseri''dir.',
   'İlk müderris Davud-ı Kayseri, ilk medrese ise Orhan Bey döneminde İznik''tedir.',
   'İlk müderris Davud-ı Kayseri, ilk medrese ise Orhan Bey döneminde İznik''tedir.'),
  ('ac122c50-8da7-4cf2-8fc9-af6133005104',
   '744 yılında Kutluk Bilge Kül Kağan tarafından kurulan ve Türklerin geleneksel kutsal başkenti Ötüken''i terk ederek başkentini Karabalgasun (Ordu-Balık) kentine taşıyan, ardından Bögü Kağan döneminde 762 yılında kabul ettikleri din sebebiyle Türk tarihinde ilk kez yerleşik yaşama geçen devlet aşağıdakilerden hangisidir?',
   '744 yılında Kutluk Bilge Kül Kağan tarafından kurulan ve Türklerin geleneksel kutsal başkenti Ötüken''i terk ederek başkentini Karabalgasun (Ordu-Balık) kentine taşıyan, ardından Bögü Kağan döneminde 762 yılında kabul ettikleri din sebebiyle Türk tarihinde ilk kez yerleşik yaşama geçen devlet aşağıdakilerden hangisidir?',
   '{"options": ["Göktürkler", "Uygurlar", "Hazarlar", "Türgişler", "Akhunlar"], "correctIndex": 1}'::jsonb,
   '{"options": ["Göktürkler", "Uygurlar", "Hazarlar", "Türgişler", "Akhunlar"], "correctIndex": 1}'::jsonb,
   'Uygurlar, Bögü Kağan zamanında Tibet Seferi dönüşünde Soğdlu tüccarların etkisiyle Maniheizm (Mani) dinini kabul etmişlerdir. Başkentlerini Karabalgasun''a taşımış ve yerleşik hayata geçen ilk Türk devleti olmuşlardır.',
   'Uygurlar, Bögü Kağan zamanında 762 Çin seferi sırasında Soğdlu tüccarların etkisiyle Maniheizm (Mani) dinini kabul etmişlerdir. Başkentlerini Karabalgasun''a taşımış ve yerleşik hayata geçen ilk Türk devleti olmuşlardır.',
   'ÖSYM burada dinin adını (Budizm - Maniheizm) veya hükümdarı (Kutluk Bilge Kül Kağan - Bögü Kağan) yer değiştirerek çeldirici üretir. Devleti kuran Kutluk Bilge Kül Kağan, Maniheizm''i getiren ise Bögü Kağan''dır.',
   'ÖSYM burada dinin adını (Budizm - Maniheizm) veya hükümdarı (Kutluk Bilge Kül Kağan - Bögü Kağan) yer değiştirerek çeldirici üretir. Devleti kuran Kutluk Bilge Kül Kağan, Maniheizm''i getiren ise Bögü Kağan''dır.'),
  ('ade441e6-478f-48ec-962d-52ed5620c74f',
   'Osmanlı Devleti''nde III. Selim döneminde yapılan kapsamlı yenilik hareketlerine "Nizam-ı Cedit" adı verilmiştir.

Aşağıdakilerden hangisi III. Selim dönemi ıslahatları arasında yer almaz?',
   'Osmanlı Devleti''nde III. Selim döneminde yapılan kapsamlı yenilik hareketlerine "Nizam-ı Cedit" adı verilmiştir.

Aşağıdakilerden hangisi III. Selim dönemi ıslahatları arasında yer almaz?',
   '{"options": ["Nizam-ı Cedit adıyla Batı tarzı modern bir ordu kurulması ve masrafları için İrad-ı Cedit hazinesinin ihdası", "Avrupa''da ilk kez daimi (kalıcı) elçiliklerin açılması ve ilk daimi elçinin Londra''ya (Yusuf Agah Efendi) atanması", "Matbaa-i Amire adıyla tarihteki ilk devlet matbaasının kurulması", "İlk denk bütçenin hazırlanarak saray masraflarının kısılması", "Akka Kalesi savunmasında Cezzar Ahmet Paşa komutasında Napolyon Bonapart''ın mağlup edilmesi"], "correctIndex": 3}'::jsonb,
   '{"options": ["Nizam-ı Cedit adıyla Batı tarzı modern bir ordu kurulması ve masrafları için İrad-ı Cedit hazinesinin ihdası", "Avrupa''da ilk kez daimi (kalıcı) elçiliklerin açılması ve ilk daimi elçinin Londra''ya (Yusuf Agah Efendi) atanması", "Matbaa-i Amire adıyla tarihteki ilk devlet matbaasının kurulması", "İlk denk bütçenin hazırlanarak saray masraflarının kısılması", "Yerli malı kullanımının teşvik edilmesi"], "correctIndex": 3}'::jsonb,
   'İlk modern denk bütçeyi hazırlayan devlet adamı 17. yüzyılda IV. Mehmet dönemi sadrazamı Tarhuncu Ahmet Paşadır; III. Selim değildir.',
   'İlk modern denk bütçeyi hazırlayan devlet adamı 17. yüzyılda IV. Mehmet dönemi sadrazamı Tarhuncu Ahmet Paşadır; III. Selim değildir.',
   'Akka zaferi Nizam-ı Cedit ordusunun ilk ve tek askeri başarısıdır. İlk daimi elçi ise Londra elçisi Yusuf Agah Efendi''dir.',
   '17. yüzyıldaki Tarhuncu Ahmet Paşa''nın denk bütçe girişimi III. Selim''e atfedilmemelidir. İlk daimi elçilik ise III. Selim döneminde Londra''da açılmıştır.'),
  ('b33b89df-0ef6-4426-9d32-99f7c8ec6651',
   '17. yüzyıla kadar Nişancı''ya bağlı bir kâtip iken; Osmanlı Devleti''nin diplomaside savunmaya geçmesi ve yabancı devletlerle yazışmaların önem kazanması üzerine Nişancı''dan ayrılarak hariciye (dış işleri) işlerinden sorumlu bağımsız bir Divan üyesi haline gelen görevli kimdir?',
   '17. yüzyıla kadar Nişancı''ya bağlı bir kâtip iken; Osmanlı Devleti''nin diplomaside savunmaya geçmesi ve yabancı devletlerle yazışmaların önem kazanması üzerine Nişancı''dan ayrılarak hariciye (dış işleri) işlerinden sorumlu bağımsız bir Divan üyesi haline gelen görevli kimdir?',
   '{"options": ["Defter emini", "Sadaret Kethüdası", "Amedi", "Reisülküttab", "Beylikçi"], "correctIndex": 3}'::jsonb,
   '{"options": ["Defter emini", "Sadaret Kethüdası", "Amedi", "Reisülküttab", "Beylikçi"], "correctIndex": 3}'::jsonb,
   'Reisülküttab, 17. yüzyılda bürokrasiden ayrılarak hariciye nazırlığının (Dışişleri Bakanlığı) temeli haline gelmiştir. Divan gündemini hazırlar ve yabancı devletlerle diplomatik temasları yürütürdü. Karlofça başarısı sonrası Mehmet Rami Efendi reisülküttablıktan sadrazamlığa geçen ilk kişidir.',
   'Reisülküttab, 17. yüzyılda bürokrasiden ayrılarak hariciye nazırlığının (Dışişleri Bakanlığı) temeli haline gelmiştir. Divan gündemini hazırlar ve yabancı devletlerle diplomatik temasları yürütürdü.',
   'Adaylar dış işlerinden Sadrazamın veya Nişancının sorumlu kaldığını düşünebilir. 17. yüzyıldan itibaren hariciyenin patronu Reisülküttab''dır.',
   'Adaylar dış işlerinden Sadrazamın veya Nişancının sorumlu kaldığını düşünebilir. 17. yüzyıldan itibaren hariciyenin patronu Reisülküttab''dır.'),
  ('bc01ca1b-d275-484c-922d-f93108dfa5ee',
   'Soğuk Savaş döneminde ne Batı Bloku''na ne de Doğu Bloku''na dahil olmak istemeyen, çoğunluğu Asya ve Afrika''daki bağımsızlığını yeni kazanmış sömürge sonrası ülkelerden oluşan ''Üçüncü Dünya'' devletleri Bağlantısızlar Hareketi''ni (Non-Aligned Movement) başlatmıştır.

1955 yılında Endonezya''da toplanan ve Bağlantısızlar Hareketi''nin doğuşunu simgeleyen tarihi konferans aşağıdakilerden hangisidir?',
   'Soğuk Savaş döneminde ne Batı Bloku''na ne de Doğu Bloku''na dahil olmak istemeyen, çoğunluğu Asya ve Afrika''daki bağımsızlığını yeni kazanmış sömürge sonrası ülkelerden oluşan ''Üçüncü Dünya'' devletleri Bağlantısızlar Hareketi''ni (Non-Aligned Movement) başlatmıştır.

1955 yılında Endonezya''da toplanan ve Bağlantısızlar Hareketi''nin doğuşunu simgeleyen tarihi konferans aşağıdakilerden hangisidir?',
   '{"options": ["Kahire Konferansı", "Bandung Konferansı", "Cenevre Konferansı", "Belgrad Konferansı", "Helsinki Konferansı"], "correctIndex": 1}'::jsonb,
   '{"options": ["Kahire Konferansı", "Bandung Konferansı", "Cenevre Konferansı", "Belgrad Konferansı", "Helsinki Konferansı"], "correctIndex": 1}'::jsonb,
   '1955 Bandung Konferansı ile sömürgeciliğe karşı barış içinde bir arada yaşama ilkeleri (Pancasila) belirlenmiştir. Hareketin liderliğini Yugoslavya (Tito), Mısır (Nasır) ve Hindistan (Nehru) üstlenmiştir.',
   '1955 Bandung Konferansı ile sömürgeciliğe karşı barış içinde bir arada yaşama ilkeleri belirlenmiştir. Hareketin liderliğini Yugoslavya (Tito), Mısır (Nasır) ve Hindistan (Nehru) üstlenmiştir.',
   'Bağlantısızlar''ın resmi ilk zirvesi 1961 Belgrad Zirvesi''dir; ancak hareketin fikirsel temelinin atıldığı ve doğduğu ilk toplantı 1955 ''Bandung Konferansı''dır.',
   'Bağlantısızlar''ın resmi ilk zirvesi 1961 Belgrad Zirvesi''dir; ancak hareketin fikirsel temelinin atıldığı ve doğduğu ilk toplantı 1955 ''Bandung Konferansı''dır.'),
  ('bef690ed-9531-48dd-ba63-d97e10c896aa',
   'Hindistan''da kurulan ve Yeni Çağ''da kurulup Yakın Çağ''da (1858) İngilizler tarafından yıkılan tek Türk-İslam devleti olan Babür İmparatorluğu''nda; Şah Cihan''ın genç yaşta vefat eden eşi Mümtaz Mahal (Ercüment Nurbanu Begüm) anısına Agra kentinde inşa ettirdiği, beyaz mermerden anıt mezar şaheseri aşağıdakilerden hangisidir?',
   'Hindistan''da kurulan ve Yeni Çağ''da kurulup Yakın Çağ''da (1858) İngilizler tarafından yıkılan tek Türk-İslam devleti olan Babür İmparatorluğu''nda; Şah Cihan''ın genç yaşta vefat eden eşi Mümtaz Mahal (Ercüment Nurbanu Begüm) anısına Agra kentinde inşa ettirdiği, beyaz mermerden anıt mezar şaheseri aşağıdakilerden hangisidir?',
   '{"options": ["Elhamra Sarayı", "İshak Paşa Sarayı", "Kuvvetü''l-İslam Camii", "Ribat-ı Mahi", "Taç Mahal"], "correctIndex": 4}'::jsonb,
   '{"options": ["Elhamra Sarayı", "İshak Paşa Sarayı", "Kuvvetü''l-İslam Camii", "Ribat-ı Mahi", "Taç Mahal"], "correctIndex": 4}'::jsonb,
   'Hindistan''ın Agra kentindeki Taç Mahal, Babür Hükümdarı Şah Cihan tarafından eşi için yaptırılmış bir anıt mezardır. Mimarı Osmanlı mimarı Mimar İsa Efendi, hattatı ise Hattat Serdar Efendi''dir.',
   'Agra''daki Tac Mahal, Babür hükümdarı Şah Cihan''ın eşi Mümtaz Mahal için yaptırdığı anıt mezardır; baş mimarı olarak Üstad Ahmed Lahuri anılır.',
   'Taç Mahal''in bir Türk-İslam devleti olan Babürler tarafından yaptırıldığı ve Osmanlı ustalarının (İsa Efendi) çalıştığı detayı adaylar tarafından Hindistan''a ait yerel bir tapınak zannedilerek gözden kaçırılabilir.',
   'Tac Mahal''i yaptıranın bir Türk-İslam devleti olan Babürlüler olduğu gözden kaçırılır; Elhamra Sarayı Endülüs''e aittir.'),
  ('bfaa2775-6a81-4327-b126-62c2605266b3',
   '1911-1912 Trablusgarp Savaşı ile ilgili;
I. Savaş İtalya''nın sömürge arayışı ve hammadde ihtiyacı sebebiyle çıkmıştır.
II. Mustafa Kemal (Kolağası) ''Tüccar Şerif'', Enver Bey ise ''Kuyumcu Hamdi'' takma adlarıyla gizlice bölgeye gitmişlerdir.
III. Mustafa Kemal Derne ve Tobruk''ta yerli halkı örgütleyerek İtalyanlara karşı ilk askeri zaferini kazanmıştır.

Yukarıda verilen yargılardan hangileri doğrudur?',
   '1911-1912 Trablusgarp Savaşı ile ilgili;
I. Savaş İtalya''nın sömürge arayışı ve hammadde ihtiyacı sebebiyle çıkmıştır.
II. Mustafa Kemal ''Gazeteci Şerif'' takma adıyla, Enver Bey de gizlice bölgeye gitmiştir.
III. Mustafa Kemal Derne ve Tobruk''ta yerli halkı örgütleyerek İtalyanlara karşı ilk askeri zaferini kazanmıştır.

Yukarıda verilen yargılardan hangileri doğrudur?',
   '{"options": ["Yalnız I", "I ve II", "II ve III", "I ve III", "I, II ve III"], "correctIndex": 4}'::jsonb,
   '{"options": ["Yalnız I", "I ve II", "II ve III", "I ve III", "I, II ve III"], "correctIndex": 4}'::jsonb,
   'Öncüllerin üçü de Trablusgarp Savaşı''nın en can alıcı sınav kazanımlarıdır. Mustafa Kemal ve Enver Bey gizlice Trablusgarp''a geçmiş, halkı teşkilatlandırarak gerilla savaşı vermişlerdir.',
   'Öncüllerin üçü de Trablusgarp Savaşı''nın en can alıcı sınav kazanımlarıdır. Mustafa Kemal ve Enver Bey gizlice Trablusgarp''a geçmiş, halkı teşkilatlandırarak gerilla savaşı vermişlerdir.',
   'Mustafa Kemal''in tarih sahnesine çıktığı ve sömürgeciliğe karşı ilk zaferini kazandığı yer Derne ve Tobruk''tur.',
   'Mustafa Kemal''in tarih sahnesine çıktığı ve sömürgeciliğe karşı ilk zaferini kazandığı yer Derne ve Tobruk''tur.'),
  ('c6f12e3e-99fc-481a-883a-34dbff1fb2be',
   'Karadeniz’in kuzeyinden Hazar Denizi ve Orta Asya bozkırlarına kadar uzanan geniş sahada varlık gösteren İskitler (Sakalar), atlı göçebe bozkır kültürünün öncü topluluklarından biridir.

Aşağıdakilerden hangisi İskitlerin Türk ve dünya uygarlığına sağladığı katkılardan veya özelliklerinden biri değildir?',
   'Karadeniz’in kuzeyinden Hazar Denizi ve Orta Asya bozkırlarına kadar uzanan geniş sahada varlık gösteren İskitler (Sakalar), atlı göçebe bozkır kültürünün öncü topluluklarından biridir.

Aşağıdakilerden hangisi İskitlerin Türk ve dünya uygarlığına sağladığı katkılardan veya özelliklerinden biri değildir?',
   '{"options": ["Savaş aracı olarak atı evcilleştirip süvarilikte üzengiyi ilk kez kullanmaları", "Orta Asya''da siyasi birliği sağlayarak ilk düzenli ordu teşkilatını (onlu sistem) kurmaları", "Ölen savaşçıların mezarları başına öldürdüğü düşman sayısı kadar balbal dikme geleneğini başlatmaları", "Maden işletmeciliğinde ulaştıkları ileri seviye nedeniyle \"Bozkırın Kuyumcuları\" olarak anılmaları", "Sanat eserlerinde koç, geyik ve kurt gibi figürlerle \"hayvan üslubunu\" yaygınlaştırmaları"], "correctIndex": 1}'::jsonb,
   '{"options": ["Atlı göçebe yaşam tarzı ve süvari savaşçılığıyla öne çıkmaları", "Orta Asya''da siyasi birliği sağlayarak ilk düzenli ordu teşkilatını (onlu sistem) kurmaları", "Zengin buluntular içeren kurgan tipi mezarlar bırakmaları", "Maden işletmeciliğinde ulaştıkları ileri seviye nedeniyle \"Bozkırın Kuyumcuları\" olarak anılmaları", "Sanat eserlerinde koç, geyik ve kurt gibi figürlerle \"hayvan üslubunu\" yaygınlaştırmaları"], "correctIndex": 1}'::jsonb,
   'İskitler siyasi olarak bir imparatorluk veya merkezi devlet yapısına ulaşamamış, federatif bir boy birliği şeklinde yaşamışlardır. Orta Asya''da Türk boylarını ilk kez tek bayrak altında toplayan ve dünya askeri tarihine geçen onlu teşkilatı (ilk düzenli ordu) kuran devlet Asya Hun Devleti, kurucusu ise Mete Han''dır.',
   'İskitler siyasi olarak bir imparatorluk veya merkezi devlet yapısına ulaşamamış, federatif bir boy birliği şeklinde yaşamışlardır. Orta Asya''da Türk boylarını ilk kez tek bayrak altında toplayan ve dünya askeri tarihine geçen onlu teşkilatı (ilk düzenli ordu) kuran devlet Asya Hun Devleti, kurucusu ise Mete Han''dır.',
   'Adaylar üzengi ve balbal gibi ilkleri İskitlerle eşleştirmeyi unutarak bunların Göktürk veya Hunlara ait olduğunu düşünebilir. Diğer yandan İskitler bir "devlet" değil, "ilk Türk boy birliği"dir. Bu ayrım KPSS''de en çok puan kaybettiren nüanstır.',
   'İskitlerin madencilik ve süvarilikteki başarısı bilinince onlu sistem de onlara yakıştırılabilir. İlk düzenli ordu ve onlu sistem Asya Hunları''nda Mete Han''a aittir.'),
  ('c77ef23e-174b-4198-9e0b-7cebcc42fe77',
   '14. yüzyılın sonunda Semerkant merkezli kurulan Timur İmparatorluğu''nun hükümdarı Timur;
I. 1395''te Karadeniz''in kuzeyindeki Altın Orda Devleti''ni parçalayarak Rus Çarlığı''nın güçlenmesine ve güneye inmesine zemin hazırlaması,
II. 1402 Ankara Savaşı''nda Yıldırım Bayezid''i mağlup ederek Osmanlı Devleti''ni 11 yıllık Fetret Devri''ne sokması,
III. Sarayında Ali Şir Nevai, Uluğ Bey ve Ali Kuşçu gibi isimleri barındırarak Semerkant merkezli parlak bir bilim-kültür rönesansı başlatması

tarihsel gelişmelerinden hangileriyle Türk dünyasını ve siyasi tarihini doğrudan etkilemiştir?',
   '14. yüzyılın sonunda Semerkant merkezli kurulan Timur İmparatorluğu''nun hükümdarı Timur;
I. 1395''te Karadeniz''in kuzeyindeki Altın Orda Devleti''ni parçalayarak Rus Çarlığı''nın güçlenmesine ve güneye inmesine zemin hazırlaması,
II. 1402 Ankara Savaşı''nda Yıldırım Bayezid''i mağlup ederek Osmanlı Devleti''ni 11 yıllık Fetret Devri''ne sokması,
III. Semerkant''ı imar ederek torunu Uluğ Bey döneminde de sürecek parlak bir bilim ve kültür merkezine dönüştürmesi

tarihsel gelişmelerinden hangileriyle Türk dünyasını ve siyasi tarihini doğrudan etkilemiştir?',
   '{"options": ["Yalnız I", "I ve II", "I ve III", "II ve III", "I, II ve III"], "correctIndex": 4}'::jsonb,
   '{"options": ["Yalnız I", "I ve II", "I ve III", "II ve III", "I, II ve III"], "correctIndex": 4}'::jsonb,
   'Timur askeri harekatlarıyla Türk dünyasına iki büyük darbe vurmuştur: Altın Orda''yı parçalayarak Rusların önünü açmış ve Osmanlı''yı Fetret''e sokmuştur. Bununla birlikte Semerkant''ı imar etmiş, torunu Uluğ Bey ve Ali Şir Nevai ile bilime büyük katkı yapmıştır.',
   'Üç öncül de doğrudur: Timur Altın Orda''yı zayıflatarak Rusların önünü açmış, Ankara Savaşı ile Osmanlı''yı Fetret Devri''ne sokmuş, Semerkant''ı imar ederek Uluğ Bey döneminde parlayacak bilim ortamının temelini atmıştır.',
   'ÖSYM Timur''un "Türk dünyasına vurduğu iki zarar"ı sınavda çokça irdeler. Adaylar Altın Orda ve Osmanlı ile olan mücadelelerin sonuçlarını öncüllü sorularda ayırt etmelidir.',
   'ÖSYM Timur''un "Türk dünyasına vurduğu iki zarar"ı sınavda çokça irdeler. Adaylar Altın Orda ve Osmanlı ile olan mücadelelerin sonuçlarını öncüllü sorularda ayırt etmelidir.'),
  ('d0701117-329e-435a-af5a-881513bc659c',
   '1853-1856 Kırım Savaşı''nın Türk ve Osmanlı tarihi açısından taşıdığı ilkler ve önemli gelişmelerle ilgili aşağıdaki eşleştirmelerden hangisi yanlıştır?',
   '1853-1856 Kırım Savaşı''nın Türk ve Osmanlı tarihi açısından taşıdığı ilkler ve önemli gelişmelerle ilgili aşağıdaki eşleştirmelerden hangisi yanlıştır?',
   '{"options": ["İlk Dış Borç  →  1854 yılında İngiltere''den alınmıştır.", "İlk Telgraf Hattı  →  İstanbul, Edirne ve Şumnu arasına çekilmiştir.", "Modern Hemşirelik  →  Florance Nightingale (Lambalı Kadın) Selimiye Kışlası''nda görev yapmıştır.", "Mülteci Meselesi  →  Avusturya ve Rusya''dan kaçan Macar ve Leh mülteciler Osmanlı''ya sığınmıştır.", "Savaşın Başlaması  →  Osmanlı donanmasının Navarin''de yakılmasıyla patlak vermiştir."], "correctIndex": 4}'::jsonb,
   '{"options": ["İlk Dış Borç  →  1854 yılında İngiltere''den alınmıştır.", "İlk Telgraf Hattı  →  İstanbul, Edirne ve Şumnu arasına çekilmiştir.", "Modern Hemşirelik  →  Florence Nightingale (Lambalı Kadın) Selimiye Kışlası''nda görev yapmıştır.", "Mülteci Meselesi  →  Avusturya ve Rusya''dan kaçan Macar ve Leh mülteciler Osmanlı''ya sığınmıştır.", "Savaşın Başlaması  →  Osmanlı donanmasının Navarin''de yakılmasıyla patlak vermiştir."], "correctIndex": 4}'::jsonb,
   'Kırım Savaşı''nda Osmanlı donanması Navarin''de değil, 1853 yılında Ruslar tarafından Sinop Baskını ile yakılmıştır (Navarin 1827''de Yunan isyanı sırasındadır).',
   'Kırım Savaşı''nda Osmanlı donanması Navarin''de değil, 1853 yılında Ruslar tarafından Sinop Baskını ile yakılmıştır (Navarin 1827''de Yunan isyanı sırasındadır).',
   'ÖSYM donanmanın yakıldığı yerleri (Sinop - Kırım Savaşı; Navarin - Yunan İsyanı) olaylarla eşleştirerek sorar.',
   'ÖSYM donanmanın yakıldığı yerleri (Sinop - Kırım Savaşı; Navarin - Yunan İsyanı) olaylarla eşleştirerek sorar.'),
  ('d106de36-2059-405a-94be-25fc8b6e8666',
   '1877-1878 Osmanlı-Rus Savaşı''nda (93 Harbi) Balkanlar''da Şıpka Geçidi''ni Rus kuvvetlerine ve Bulgar çetelerine karşı dondurucu kış şartlarında aylarca kahramanca savunan ve ''Şıpka Kahramanı'' unvanını alan Osmanlı generali kimdir?',
   '1877-1878 Osmanlı-Rus Savaşı''nda (93 Harbi) Balkanlar''da Şıpka Geçidi''ni Rus kuvvetlerinden ve Bulgar gönüllülerinden almak için çetin muharebeler veren ve ''Şıpka Kahramanı'' unvanını alan Osmanlı generali kimdir?',
   '{"options": ["Gazi Osman Paşa", "Ahmet Muhtar Paşa", "Süleyman Hüsnü Paşa", "Hasan Tahsin Paşa", "Ethem Paşa"], "correctIndex": 2}'::jsonb,
   '{"options": ["Gazi Osman Paşa", "Ahmet Muhtar Paşa", "Süleyman Hüsnü Paşa", "Hasan Tahsin Paşa", "Ethem Paşa"], "correctIndex": 2}'::jsonb,
   'Süleyman Hüsnü Paşa Şıpka Geçidi savunması ile tarihe geçmiştir. Plevne Kahramanı Gazi Osman Paşa; Kafkas Kahramanı ise Ahmet Muhtar Paşa''dır.',
   'Süleyman Hüsnü Paşa Şıpka Geçidi muharebeleriyle tarihe geçmiştir. Plevne Kahramanı Gazi Osman Paşa; Kafkas Kahramanı ise Ahmet Muhtar Paşa''dır.',
   'Plevne = Gazi Osman Paşa; Şıpka Geçidi = Süleyman Hüsnü Paşa''dır.',
   'Plevne = Gazi Osman Paşa; Şıpka Geçidi = Süleyman Hüsnü Paşa''dır.'),
  ('d9c45076-cc73-4616-a5bb-47781c45e236',
   'Anadolu Selçuklu Devleti ticareti canlandırmak ve Anadolu''yu uluslararası bir ticaret üssü haline getirmek amacıyla kapsamlı iktisadi politikalar uygulamıştır.

Aşağıdakilerden hangisi Anadolu Selçuklu Devleti''nin ticareti geliştirmeye yönelik uygulamalarından biri değildir?',
   'Anadolu Selçuklu Devleti ticareti canlandırmak ve Anadolu''yu uluslararası bir ticaret üssü haline getirmek amacıyla kapsamlı iktisadi politikalar uygulamıştır.

Aşağıdakilerden hangisi Anadolu Selçuklu Devleti''nin ticareti geliştirmeye yönelik uygulamalarından biri değildir?',
   '{"options": ["Kervanları haydutlarca soyulan veya batan tüccarların zararlarını devlet hazinesinden karşılayarak dünyada ilk kez devlet sigortacılığını başlatmaları", "Sinop, Antalya, Alanya (Alaiye) limanlarını fethedip Kırım''ın Sudak Limanı''na deniz aşırı sefer düzenlemeleri", "Venedik ve Kıbrıs Krallığı ile ticaret antlaşmaları yapıp düşük gümrük tarifesi uygulamaları", "Kayseri''de dünyanın ilk uluslararası fuarlarından biri olan ''Yabanlu Pazarı''nı kurmaları", "Düyun-u Umumiye İdaresi''ni kurarak yabancı tüccarların borçlarını tahsil etmelerine imkân tanımaları"], "correctIndex": 4}'::jsonb,
   '{"options": ["Kervanları haydutlarca soyulan veya batan tüccarların zararlarını devlet hazinesinden karşılayarak dünyada ilk kez devlet sigortacılığını başlatmaları", "Sinop, Antalya, Alanya (Alaiye) limanlarını fethedip Kırım''ın Sudak Limanı''na deniz aşırı sefer düzenlemeleri", "Venedik ve Kıbrıs Krallığı ile ticaret antlaşmaları yapıp düşük gümrük tarifesi uygulamaları", "Kayseri''de dünyanın ilk uluslararası fuarlarından biri olan ''Yabanlu Pazarı''nı kurmaları", "Düyun-u Umumiye İdaresi''ni kurarak yabancı tüccarların borçlarını tahsil etmelerine imkân tanımaları"], "correctIndex": 4}'::jsonb,
   'Düyun-u Umumiye (Genel Borçlar İdaresi), 1881 yılında Osmanlı Devleti''nin Muharrem Kararnamesi ile iflas etmesi üzerine Avrupalı alacaklı devletler tarafından kurulmuş 19. yüzyıl kurumudur; Selçuklularla ilgisi yoktur.',
   'Düyun-u Umumiye (Genel Borçlar İdaresi), Osmanlı Devleti''nin borçlarını ödeyememesi üzerine 1881 Muharrem Kararnamesi ile kurulan 19. yüzyıl kurumudur; Selçuklularla ilgisi yoktur.',
   '"Devlet sigortacılığı" ve "Yabanlu Pazarı" adaya fazla modern gelebilir; ikisi de Anadolu Selçuklularının ticareti geliştiren uygulamalarıdır. Düyun-u Umumiye ise Osmanlı''nın son döneminde kurulmuştur.',
   '"Devlet sigortacılığı" ve "Yabanlu Pazarı" adaya fazla modern gelebilir; ikisi de Anadolu Selçuklularının ticareti geliştiren uygulamalarıdır. Düyun-u Umumiye ise Osmanlı''nın son döneminde kurulmuştur.'),
  ('e2257cf5-a51f-4bf9-938b-0c49f1da540b',
   'I. Göktürk Devleti''nde Mukan Kağan''dan sonra tahta geçen; Hintli bir rahibin etkisi altında kalarak Budizm''i (Buda dinini) benimseyen, başkentte Budist bir tapınak inşa ettirmek isteyen ancak bu girişimi hem devlet erkanı hem de Kurultay tarafından "Türklerin savaşçılık karakterini ve töresini zayıflatacağı" gerekçesiyle reddedilerek halkıyla arası açılan Göktürk hükümdarı aşağıdakilerden hangisidir?',
   'I. Göktürk Devleti''nde Mukan Kağan''dan sonra tahta geçen, yabancı rahiplerin etkisiyle Budizm''i benimseyen, Budist tapınak yaptıran ve bu dinin yayılmasını destekleyen Göktürk hükümdarı aşağıdakilerden hangisidir?',
   '{"options": ["Bumin Kağan", "Tapo (Taspar) Kağan", "İşbara Kağan", "Bögü Kağan", "Kapgan Kağan"], "correctIndex": 1}'::jsonb,
   '{"options": ["Bumin Kağan", "Tapo (Taspar) Kağan", "İşbara Kağan", "Bögü Kağan", "Kapgan Kağan"], "correctIndex": 1}'::jsonb,
   'I. Göktürk hükümdarı Tapo Kağan, Budizm dinini kabul etmiş ve halkına da yaymak istemiştir. Ancak Kurultay ve vezirler, Budizm''in barışçıl ve pasifist öğretilerinin Türklerin dinamik göçebe savaşçılık ruhunu öldüreceğini belirterek tapınak yapımına karşı çıkmışlardır.',
   'Tapo (Taspar) Kağan Budizm''i benimsemiş ve desteklemiştir. Bu dönemde artan dış kültür etkisi, devletin zayıflama süreciyle birlikte anılır.',
   'Sınavda adayların en çok düştüğü çeldirici Bögü Kağan''dır (D şıkkı). Bögü Kağan Uygur hükümdarıdır ve benimsediği din Maniheizm''dir. Budizm''i benimseyip kurultay engeliyle karşılaşan Göktürk hükümdarı ise Tapo Kağan''dır.',
   'Sınavda adayların en çok düştüğü çeldirici Bögü Kağan''dır (D şıkkı). Bögü Kağan Uygur hükümdarıdır ve benimsediği din Maniheizm''dir. Budizm''i benimseyen Göktürk hükümdarı Tapo Kağan''dır.'),
  ('e59fcadd-2b48-41fa-800f-5c6178e01421',
   '1911-1912 Trablusgarp Savaşı öncesinde İtalya, Rusya ile imzaladığı gizli Racconigi Antlaşması ile Rusya''nın boğazlar üzerindeki emellerini serbest bırakırken Rusya da İtalya''nın Trablusgarp''ı işgaline onay vermiştir. Osmanlı Devleti donanması Haliç''te çürütüldüğü ve Mısır İngiliz işgalinde olduğu için bölgeye resmi ordu sevk edememiş; bunun üzerine genç subaylar gizlice Trablusgarp''a gitmiştir.

Mustafa Kemal''in ''Gazeteci Şerif Bey'' takma adıyla Derne ve Tobruk''ta, Enver Paşa''nın ise ''Kuyumcu Hamdi'' takma adıyla Bingazi''de yerli Berberi aşiretleri örgütleyerek İtalyanlara karşı gerilla direnişi başlattığı bu savaşın dünya askeri tarihindeki en önemli ilki aşağıdakilerden hangisidir?',
   '1911-1912 Trablusgarp Savaşı öncesinde İtalya, Rusya ile imzaladığı gizli Racconigi Antlaşması ile Rusya''nın boğazlar üzerindeki emellerini serbest bırakırken Rusya da İtalya''nın Trablusgarp''ı işgaline onay vermiştir. Osmanlı Devleti donanması Haliç''te çürütüldüğü ve Mısır İngiliz işgalinde olduğu için bölgeye resmi ordu sevk edememiş; bunun üzerine genç subaylar gizlice Trablusgarp''a gitmiştir.

Mustafa Kemal''in ''Gazeteci Şerif Bey'' takma adıyla Derne ve Tobruk''ta, Enver Bey''in ise Bingazi''de yerli Berberi aşiretleri örgütleyerek İtalyanlara karşı gerilla direnişi başlattığı bu savaşın dünya askeri tarihindeki en önemli ilki aşağıdakilerden hangisidir?',
   '{"options": ["Tarihte ilk kez kimyasal gaz silahlarının kullanılması", "İlk kez denizaltıların bir zırhlıyı batırması", "Dünya harp tarihinde ilk kez savaş uçağının (İtalya tarafından) keşif ve bombardıman amacıyla kullanılması", "İlk kez telsiz ve radar teknolojisinin cephede denenmesi", "Tarihte ilk kez kadın savaşçıların muharip birlik kurması"], "correctIndex": 2}'::jsonb,
   '{"options": ["Tarihte ilk kez kimyasal gaz silahlarının kullanılması", "İlk kez denizaltıların bir zırhlıyı batırması", "Dünya harp tarihinde ilk kez savaş uçağının (İtalya tarafından) keşif ve bombardıman amacıyla kullanılması", "İlk kez telsiz ve radar teknolojisinin cephede denenmesi", "Tarihte ilk kez kadın savaşçıların muharip birlik kurması"], "correctIndex": 2}'::jsonb,
   '1911 Trablusgarp Savaşı''nda İtalyan ordusu dünya tarihinde ilk kez askeri amaçla tayyare (savaş uçağı) kullanmıştır. Türk direnişçileri tüfek ateşiyle bir İtalyan uçağını düşürerek dünya tarihinde uçak düşüren ilk güç olmuştur.',
   '1911 Trablusgarp Savaşı''nda İtalyan ordusu dünya tarihinde ilk kez askeri amaçla tayyare (savaş uçağı) kullanmıştır. Türk direnişçileri tüfek ateşiyle bir İtalyan uçağını düşürerek dünya tarihinde uçak düşüren ilk güç olmuştur.',
   'ÖSYM Trablusgarp Savaşı''nın ilklerini çok sever: Mustafa Kemal''in ilk askeri başarısı ve sömürgeciliğe karşı ilk savaşıdır; İtalyanların tarihte ilk savaş uçağını kullandığı savaştır. Mustafa Kemal''in takma adı "Gazeteci Şerif Bey", Enver Paşa''nınki ise "Kuyumcu Hamdi"dir.',
   'ÖSYM Trablusgarp Savaşı''nın ilklerini çok sever: Mustafa Kemal''in ilk askeri başarısı ve sömürgeciliğe karşı ilk savaşıdır; İtalyanların tarihte ilk savaş uçağını kullandığı savaştır. Mustafa Kemal bölgeye "Gazeteci Şerif Bey" takma adıyla gitmiştir.'),
  ('e764c302-491d-4058-9aba-c2931a6eab59',
   '1187 yılında Haçlı ordusuna karşı kazandığı Hıttin Savaşı ile 88 yıllık Haçlı işgaline son vererek Kudüs''ü geri alan, bu zaferiyle III. Haçlı Seferi''nin başlamasına yol açan ve "Kudüs Fatihi" olarak anılan Eyyubi hükümdarı aşağıdakilerden hangisidir?',
   '1187 yılında Haçlı ordusuna karşı kazandığı Hıttin Savaşı ile 88 yıllık Haçlı işgaline son vererek Kudüs''ü geri alan, bu zaferiyle III. Haçlı Seferi''nin başlamasına yol açan ve "Kudüs Fatihi" olarak anılan Eyyubi hükümdarı aşağıdakilerden hangisidir?',
   '{"options": ["Sultan Baybars", "Selahaddin Eyyubi", "Seyfeddin Kutuz", "Nureddin Zengi", "Melikşah"], "correctIndex": 1}'::jsonb,
   '{"options": ["Sultan Baybars", "Selahaddin Eyyubi", "Seyfeddin Kutuz", "Nureddin Zengi", "Melikşah"], "correctIndex": 1}'::jsonb,
   '1187 Hıttin Savaşı ile Kudüs''ü Haçlılardan geri alan hükümdar Selahaddin Eyyubi''dir. Selahaddin Eyyubi Haçlılara karşı gösterdiği adalet ve merhametle hem Doğu''da hem Batı''da büyük saygı görmüş; Avrupalı şövalyeler arma (heraldik) sistemini Eyyubilerden örnek almıştır.',
   '1187 Hıttin Savaşı ile Kudüs''ü Haçlılardan geri alan hükümdar Selahaddin Eyyubi''dir. Selahaddin Eyyubi Haçlılara karşı gösterdiği adalet ve merhametle hem Doğu''da hem Batı''da büyük saygı görmüştür.',
   'Adaylar Moğolları yenen Sultan Baybars (A şıkkı) ile Kudüs fatihi Selahaddin Eyyubi''yi karıştırabilir. Hıttin Savaşı = Kudüs = Selahaddin Eyyubi ayrılmaz bir üçlüdür.',
   'Adaylar Moğolları yenen Sultan Baybars (A şıkkı) ile Kudüs fatihi Selahaddin Eyyubi''yi karıştırabilir. Hıttin Savaşı = Kudüs = Selahaddin Eyyubi ayrılmaz bir üçlüdür.'),
  ('ebd8b587-875d-440b-ac68-e3e1367e096e',
   'Bağdat Seferi''ndeki kahramanlıkları sebebiyle "Bağdat Fatihi" olarak anılan; ilk kez Şeyhülislam idam ettiren; Koçi Bey ve Kâtip Çelebi''ye devletin bozulma nedenlerini araştıran risaleler hazırlatan ve İstanbul yangınlarını önlemek amacıyla gece sokağa çıkma, tütün ve kahvehane yasakları getiren 17. yüzyıl padişahı kimdir?',
   'Bağdat Seferi''ndeki kahramanlıkları sebebiyle "Bağdat Fatihi" olarak anılan; ilk kez Şeyhülislam idam ettiren; Koçi Bey''den devletin bozulma nedenlerini inceleyen risale alan ve İstanbul yangınlarını önlemek amacıyla gece sokağa çıkma, tütün ve kahvehane yasakları getiren 17. yüzyıl padişahı kimdir?',
   '{"options": ["IV. Murat", "I. Ahmet", "II. Osman", "IV. Mehmet", "Köprülü Mehmet Paşa"], "correctIndex": 0}'::jsonb,
   '{"options": ["IV. Murat", "I. Ahmet", "II. Osman", "IV. Mehmet", "Köprülü Mehmet Paşa"], "correctIndex": 0}'::jsonb,
   'IV. Murat, sert otoritesiyle tanınan Bağdat Fatihi''dir. Koçi Bey Risalesi bu dönemin en ünlü raporudur. Kahvehaneleri kapatıp içki-tütün yasağı koymuştur.',
   'IV. Murat, sert otoritesiyle tanınan Bağdat Fatihi''dir. Koçi Bey Risalesi bu dönemin en ünlü raporudur. Kahvehaneleri kapatıp içki-tütün yasağı koymuştur.',
   'İlk içki yasağını getiren I. Ahmet''tir; fakat kahvehaneleri kapatıp sokak yasağı ve tütün yasağını şiddetle uygulayan IV. Murat''tır.',
   'İlk içki yasağını getiren I. Ahmet''tir; fakat kahvehaneleri kapatıp sokak yasağı ve tütün yasağını şiddetle uygulayan IV. Murat''tır.'),
  ('ec255485-c50f-4b31-b71d-a0fba970e303',
   'Fetret Devri''ne son vererek devletin parçalanmasını önlediği için tarihçiler tarafından "Osmanlı Devleti''nin İkinci Kurucusu" olarak nitelendirilen; Venedik ile tarihteki ilk deniz savaşını (Çalı Bey Savaşı) yapan ve Osmanlı tarihindeki ilk dini-sosyal içerikli halk ayaklanması olan Şeyh Bedrettin İsyanı''nı bastıran padişah kimdir?',
   'Fetret Devri''ne son vererek devletin parçalanmasını önlediği için tarihçiler tarafından "Osmanlı Devleti''nin İkinci Kurucusu" olarak nitelendirilen; Venedik ile tarihteki ilk deniz savaşını (Çalı Bey Savaşı) yapan ve Osmanlı tarihindeki ilk dini-sosyal içerikli halk ayaklanması olan Şeyh Bedrettin İsyanı''nı bastıran padişah kimdir?',
   '{"options": ["II. Murat", "Yıldırım Bayezid", "Çelebi Mehmet (I. Mehmet)", "Fatih Sultan Mehmet", "Orhan Bey"], "correctIndex": 2}'::jsonb,
   '{"options": ["II. Murat", "Yıldırım Bayezid", "Çelebi Mehmet (I. Mehmet)", "Fatih Sultan Mehmet", "Orhan Bey"], "correctIndex": 2}'::jsonb,
   'Çelebi Mehmet (I. Mehmet), kardeşleri İsa, Musa ve Süleyman Çelebi''yi mağlup ederek Fetret Devri''ni bitirmiş ve ikinci kurucu sayılmıştır. Döneminde Venedik ile Çalı Bey deniz savaşı yapılmış, Şeyh Bedrettin İsyanı bastırılmıştır.',
   'Çelebi Mehmet (I. Mehmet), kardeşler arasındaki taht mücadelesini kazanarak Fetret Devri''ni bitirmiş ve ikinci kurucu sayılmıştır. Döneminde Venedik ile Çalı Bey deniz savaşı yapılmış, Şeyh Bedrettin İsyanı bastırılmıştır.',
   'Şeyh Bedrettin İsyanı (Osmanlı''nın ilk dini isyanı) ile Baba İshak İsyanı (Türk tarihinin ve Selçuklu''nun ilk dini isyanı) ayrımına dikkat edilmelidir.',
   'Şeyh Bedrettin İsyanı (Osmanlı''nın ilk dini isyanı) ile Baba İshak İsyanı (Türk tarihinin ve Selçuklu''nun ilk dini isyanı) ayrımına dikkat edilmelidir.'),
  ('f14f6cb3-3b7c-4d14-81e9-6bca560679ca',
   'II. Abdülhamit döneminde Alman mühendislerin ve sermayesinin iş birliğiyle inşa edilen, Berlin''den Bağdat''a ve Şam üzerinden Medine''ye kadar uzanan, Müslümanların hac yolculuğunu kolaylaştıran demir yolu projesi aşağıdakilerden hangisidir?',
   'II. Abdülhamit döneminde büyük ölçüde Müslümanlardan toplanan bağışlarla finanse edilen, yapımında Alman mühendislerin de görev aldığı, Şam''dan Medine''ye uzanan ve hac yolculuğunu kolaylaştıran demir yolu projesi aşağıdakilerden hangisidir?',
   '{"options": ["Rumeli Demiryolu", "Anadolu-Bağdat Hattı", "İzmir-Aydın Hattı", "Hicaz Demiryolu (Bağdat Demiryolu)", "Şam-Beyrut Hattı"], "correctIndex": 3}'::jsonb,
   '{"options": ["Rumeli Demiryolu", "Anadolu-Bağdat Hattı", "İzmir-Aydın Hattı", "Hicaz Demiryolu", "Şam-Beyrut Hattı"], "correctIndex": 3}'::jsonb,
   'Hicaz Demiryolu, İslam dünyasından toplanan bağışlarla finanse edilen, II. Abdülhamit''in İslamcılık (Panislamizm) politikasının en büyük prestij ve ulaşım projesidir.',
   'Hicaz Demiryolu, İslam dünyasından toplanan bağışlarla finanse edilen, II. Abdülhamit''in İslamcılık (Panislamizm) politikasının en büyük prestij ve ulaşım projesidir.',
   'Anadolu''daki ilk demir yolu İzmir-Aydın hattıdır (İngilizler); II. Abdülhamit''in milli ve dini projesi ise Hicaz Demiryolu''dur.',
   'Alman sermayesiyle yapılan Anadolu-Bağdat hattı ile bağışlarla yapılan Hicaz Demiryolu karıştırılır. Hac yolunu kolaylaştıran Şam-Medine hattı Hicaz Demiryolu''dur.'),
  ('f4551455-ce55-44c0-9925-c5aa54d2a569',
   'Uygurlara ait yazılı anıtlar arasında yer alan ve Uygurların Maniheizm dinini kabul edişini, kurdukları şehirleri ve kağanlarının kahramanlıklarını anlatan iki dilli (Türkçe ve Soğdca) kitabe aşağıdakilerden hangisidir?',
   'Uygurlara ait yazılı anıtlar arasında yer alan ve Uygurların Maniheizm dinini kabul edişini, kurdukları şehirleri ve kağanlarının kahramanlıklarını anlatan üç dilli (Türkçe, Soğdca ve Çince) kitabe aşağıdakilerden hangisidir?',
   '{"options": ["Moyen-Çur (Şine Usu) Yazıtı", "Bugut Yazıtı", "Karabalgasun Yazıtı", "Taryat (Terhin) Yazıtı", "Yenisey Kitabeleri"], "correctIndex": 2}'::jsonb,
   '{"options": ["Moyen-Çur (Şine Usu) Yazıtı", "Bugut Yazıtı", "Karabalgasun Yazıtı", "Taryat (Terhin) Yazıtı", "Yenisey Kitabeleri"], "correctIndex": 2}'::jsonb,
   'Karabalgasun Yazıtı (821), Uygurların başkenti Ordubalık yakınlarında bulunmuştur ve Maniheizm''in kabulünü anlatan Türkçe, Soğdca ve Çince yazılmış tarihi belgedir.',
   'Karabalgasun Yazıtı (821), Uygurların başkenti Ordubalık yakınlarında bulunmuştur ve Maniheizm''in kabulünü anlatan Türkçe, Soğdca ve Çince yazılmış tarihi belgedir.',
   'Bugut Yazıtı I. Göktürk dönemine aittir. Yenisey Kırgızlara aittir. Maniheizm''i anlatan Uygur yazıtı Karabalgasun''dur.',
   'Bugut Yazıtı I. Göktürk dönemine aittir. Yenisey Kırgızlara aittir. Maniheizm''i anlatan Uygur yazıtı Karabalgasun''dur.'),
  ('f65ea7d4-87c9-4cc3-b0cb-71e3b645c20d',
   'Sasaniler ile anlaşarak Ak Hun Devleti''ni ortadan kaldıran, ardından İpek Yolu hakimiyeti için Bizans İmparatorluğu''na Maniakh başkanlığında elçilik heyeti gönderen ve Türk tarihinde Bizans ile diplomatik ilişki kuran ilk devlet adamı kimdir?',
   'Sasaniler ile anlaşarak Ak Hun Devleti''ni ortadan kaldıran, ardından İpek Yolu hakimiyeti için Bizans İmparatorluğu''na Maniakh başkanlığında elçilik heyeti gönderen ve Türk tarihinde Bizans ile diplomatik ilişki kuran ilk devlet adamı kimdir?',
   '{"options": ["İstemi Yabgu", "Bumin Kağan", "Mete Han", "Attila", "Bayan Kağan"], "correctIndex": 0}'::jsonb,
   '{"options": ["İstemi Yabgu", "Bumin Kağan", "Mete Han", "Attila", "Bayan Kağan"], "correctIndex": 0}'::jsonb,
   'Göktürk Devleti''nin batı kanadı yöneticisi İstemi Yabgu, Bizans''a Soğdlu tüccar Maniakh''ı elçi olarak göndermiş; Bizans İmparatoru II. Justinianos da buna karşılık Zemarchos başkanlığında bir heyeti Orta Asya''ya göndermiştir. Bu temas Türk-Bizans ilk resmi diplomatik ilişkisidir.',
   'Göktürk Devleti''nin batı kanadı yöneticisi İstemi Yabgu, Bizans''a Soğdlu tüccar Maniakh''ı elçi olarak göndermiş; Bizans İmparatoru II. Justinos da buna karşılık Zemarchos başkanlığında bir heyeti Orta Asya''ya göndermiştir. Bu temas Türk-Bizans ilk resmi diplomatik ilişkisidir.',
   'Attila Bizans ile savaşmıştır fakat ilk diplomatik elçi teatisi ve İpek Yolu ittifakı Göktürk hükümdarı İstemi Yabgu zamanındadır.',
   'Attila Bizans ile savaşmıştır fakat ilk diplomatik elçi teatisi ve İpek Yolu ittifakı Göktürk hükümdarı İstemi Yabgu zamanındadır.'),
  ('f71f16cb-02ab-4857-a24f-83d2ca6c3738',
   'Gazneli Mahmut Hindistan üzerine tam 17 büyük sefer düzenlemiş ve bu seferler sonucunda İslamiyet bugünkü Pakistan, Bangladeş ve Hindistan coğrafyasına yayılmıştır. Gazneli Mahmut bu seferlerin ilk dördüne bizzat katılan ve bilim dünyasına eşsiz katkılar sunan ünlü bilgin için:

"Sarayımın en değerli hazinesidir!" ifadesini kullanmıştır.

Gazneli Mahmut''un bu övgüyle bahsettiği ve Asarü''l-Bakiye adlı eserin sahibi olan Türk-İslam bilgini aşağıdakilerden hangisidir?',
   'Gazneli Mahmut Hindistan üzerine tam 17 büyük sefer düzenlemiş ve bu seferler sonucunda İslamiyet bugünkü Pakistan, Bangladeş ve Hindistan coğrafyasına yayılmıştır. Gazneli Mahmut bu seferler sırasında Hindistan''ı inceleme fırsatı bulan ve bilim dünyasına eşsiz katkılar sunan ünlü bilgin için:

"Sarayımın en değerli hazinesidir!" ifadesini kullanmıştır.

Gazneli Mahmut''un bu övgüyle bahsettiği ve Asarü''l-Bakiye adlı eserin sahibi olan Türk-İslam bilgini aşağıdakilerden hangisidir?',
   '{"options": ["İbn Sina", "Farabi", "Biruni", "Harezmi", "Ali Kuşçu"], "correctIndex": 2}'::jsonb,
   '{"options": ["İbn Sina", "Farabi", "Biruni", "Harezmi", "Ali Kuşçu"], "correctIndex": 2}'::jsonb,
   'Gazneli Mahmut''un "Sarayımın en değerli hazinesi" dediği dahi bilgin Ebu Reyhan el-Biruni''dir. Biruni yerçekimini Newton''dan önce keşfetmiş, dünyanın çapını gerçeğe çok yakın hesaplamış ve jeodezi ilminin kurucusu kabul edilmiştir.',
   'Gazneli Mahmut''un "Sarayımın en değerli hazinesi" dediği dahi bilgin Ebu Reyhan el-Biruni''dir. Biruni dünyanın çapını gerçeğe çok yakın hesaplamış ve jeodezi ilminin kurucusu kabul edilmiştir.',
   'Adaylar tıp ve felsefedeki şöhreti nedeniyle hemen İbn Sina (A şıkkı) veya Farabi''ye (B şıkkı) yönelebilir. Gazneli Mahmut sarayında himaye edilen ve Hindistan seferlerine katılan bilgin kesin olarak Biruni''dir.',
   'Adaylar tıp ve felsefedeki şöhreti nedeniyle hemen İbn Sina (A şıkkı) veya Farabi''ye (B şıkkı) yönelebilir. Gazneli Mahmut sarayında himaye edilen ve Hindistan seferlerine katılan bilgin kesin olarak Biruni''dir.'),
  ('f83b5586-0379-4a9b-a9ef-cae2f8d4ba17',
   'Kendilerini Büyük Selçuklu Devleti''nin mirasçısı olarak gören Harzemşahlar; 1219 yılında Moğol kervanını casusluk iddiasıyla katlederek tarihte "Otrar Faciası"na yol açmış ve Cengiz Han ordularının İslam dünyasını istila etmesini tetiklemiştir.

Harzemşahlar Devleti''nin 1230 yılında Anadolu Selçuklu Sultanı I. Alaeddin Keykubad ile yaptığı Yassı Çimen Savaşı''nı kaybetmesinin Anadolu Türk tarihi açısından en ağır jeopolitik sonucu aşağıdakilerden hangisidir?',
   'Kendilerini Büyük Selçuklu Devleti''nin mirasçısı olarak gören Harzemşahlar; 1219 yılında Moğol kervanını casusluk iddiasıyla katlederek tarihte "Otrar Faciası"na yol açmış ve Cengiz Han ordularının İslam dünyasını istila etmesini tetiklemiştir.

Harzemşahlar Devleti''nin 1230 yılında Anadolu Selçuklu Sultanı I. Alaeddin Keykubad ile yaptığı Yassı Çimen Savaşı''nı kaybetmesinin Anadolu Türk tarihi açısından en ağır jeopolitik sonucu aşağıdakilerden hangisidir?',
   '{"options": ["Bizans İmparatorluğu''nun Anadolu''yu tamamen geri alması", "Karamanoğulları Beyliği''nin bağımsızlığını ilan etmesi", "Anadolu Selçuklularında taht kavgalarının sona ermesi", "Anadolu Selçuklu Devleti''nin Moğollarla arasındaki tampon bölgenin ortadan kalkması ve Moğol istilasına açık hale gelmesi", "Haçlı Seferleri''nin sona ermesi"], "correctIndex": 3}'::jsonb,
   '{"options": ["Bizans İmparatorluğu''nun Anadolu''yu tamamen geri alması", "Karamanoğulları Beyliği''nin bağımsızlığını ilan etmesi", "Anadolu Selçuklularında taht kavgalarının sona ermesi", "Anadolu Selçuklu Devleti''nin Moğollarla arasındaki tampon bölgenin ortadan kalkması ve Moğol istilasına açık hale gelmesi", "Haçlı Seferleri''nin sona ermesi"], "correctIndex": 3}'::jsonb,
   'Yassı Çimen Savaşı (1230) ile Anadolu Selçuklu Devleti Harzemşahları yenmiş ve Harzemşahlar kısa süre sonra İlhanlılar tarafından yıkılmıştır. Bu durum Anadolu ile Moğollar arasındaki koruyucu tampon bölgeyi yok etmiş ve 1243 Kösedağ Moğol İstilası''na doğrudan zemin hazırlamıştır.',
   'Yassı Çimen Savaşı (1230) ile Anadolu Selçuklu Devleti Harzemşahları yenmiş ve Harzemşahlar kısa süre sonra Moğollar tarafından yıkılmıştır. Bu durum Anadolu ile Moğollar arasındaki koruyucu tampon bölgeyi yok etmiş ve 1243 Kösedağ Moğol İstilası''na doğrudan zemin hazırlamıştır.',
   'Adaylar zafer kazanıldığı için sonucun tamamen olumlu olduğunu zannedebilir; oysa Yassı Çimen zaferi stratejik olarak Selçukluları Moğol tehlikesiyle baş başa bırakan büyük bir jeopolitik hata olmuştur.',
   'Adaylar zafer kazanıldığı için sonucun tamamen olumlu olduğunu zannedebilir; oysa Yassı Çimen zaferi stratejik olarak Selçukluları Moğol tehlikesiyle baş başa bırakan büyük bir jeopolitik hata olmuştur.');

do $$
declare
  eksik int;
begin
  select count(*) into eksik
    from task207_fix t
   where not exists (
     select 1 from public.questions q
      where q.id = t.id
        and ((replace(coalesce(q.prompt_text, ''), chr(13), '') = t.eski_prompt_text and q.interaction_data = t.eski_interaction_data and replace(coalesce(q.explanation, ''), chr(13), '') = t.eski_explanation and replace(coalesce(q.distractor_trap, ''), chr(13), '') = t.eski_distractor_trap)
          or (replace(coalesce(q.prompt_text, ''), chr(13), '') = t.yeni_prompt_text and q.interaction_data = t.yeni_interaction_data and replace(coalesce(q.explanation, ''), chr(13), '') = t.yeni_explanation and replace(coalesce(q.distractor_trap, ''), chr(13), '') = t.yeni_distractor_trap)));
  if eksik > 0 then
    raise exception 'TASK-207: % soru beklenen haliyle bulunamadı; değişiklik yapılmadı.', eksik;
  end if;
end $$;

update public.questions q
   set prompt_text = t.yeni_prompt_text,
       interaction_data = t.yeni_interaction_data,
       explanation = t.yeni_explanation,
       distractor_trap = t.yeni_distractor_trap
  from task207_fix t
 where q.id = t.id
   and replace(coalesce(q.prompt_text, ''), chr(13), '') = t.eski_prompt_text and q.interaction_data = t.eski_interaction_data and replace(coalesce(q.explanation, ''), chr(13), '') = t.eski_explanation and replace(coalesce(q.distractor_trap, ''), chr(13), '') = t.eski_distractor_trap;

commit;

-- Beklenen sonuç: 75 düzeltilmiş soru.
select count(*) as duzeltilmis
  from public.questions q
  join task207_fix t on t.id = q.id
 where replace(coalesce(q.prompt_text, ''), chr(13), '') = t.yeni_prompt_text and q.interaction_data = t.yeni_interaction_data and replace(coalesce(q.explanation, ''), chr(13), '') = t.yeni_explanation and replace(coalesce(q.distractor_trap, ''), chr(13), '') = t.yeni_distractor_trap;
