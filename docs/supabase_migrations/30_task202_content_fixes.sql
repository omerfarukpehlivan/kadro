-- =============================================================================
-- 30_task202_content_fixes.sql — TASK-202: İçerik kontrolünde bulunan hatalar
-- =============================================================================
-- 7 sorunun metin, şık veya açıklama hatası düzeltilir; doğru cevap değişmez.
-- Bulgular: docs/soru_havuzu/ekpss/OKUMA_TASK202.md
-- Bir soru ne eski ne yeni haliyle bulunamazsa hiçbir satır değişmez. Idempotenttir.
-- Metin karşılaştırması satır sonu türünden (CRLF / LF) bağımsızdır.
-- Ardından 26_task141_ekpss_sharing_rules.sql yeniden çalıştırılır (tombolo sorusu
-- E-KPSS'ye paylaşılır). Editör "RLS" uyarısı gösterirse "Run without RLS" seçin.
-- =============================================================================

begin;

drop table if exists pg_temp.task202_fix;
create temp table task202_fix (
  id uuid primary key,
  eski_prompt_text text, yeni_prompt_text text,
  eski_interaction_data jsonb, yeni_interaction_data jsonb,
  eski_explanation text, yeni_explanation text,
  eski_distractor_trap text, yeni_distractor_trap text
) on commit preserve rows;

insert into task202_fix (id, eski_prompt_text, yeni_prompt_text, eski_interaction_data, yeni_interaction_data, eski_explanation, yeni_explanation, eski_distractor_trap, yeni_distractor_trap) values
  ('0c5d3fed-7398-425d-aa77-cba0f876d813',
   'Atatürk döneminde tarımda çiftçilere örnek olmak, modern ziraat yöntemlerini, tohum ıslahını ve hayvancılığı geliştirmek amacıyla bizzat Mustafa Kemal''in kendi parasıyla satın alıp kurduğu ve vasiyetiyle devlete bağışladığı tesis hangisidir?',
   'Atatürk döneminde tarımda çiftçilere örnek olmak, modern ziraat yöntemlerini, tohum ıslahını ve hayvancılığı geliştirmek amacıyla bizzat Mustafa Kemal''in kendi parasıyla satın alıp kurduğu ve daha sonra Hazine''ye bağışladığı tesis hangisidir?',
   '{"options": ["Dalaman Tarım İşletmesi", "Yalova Çiftliği", "Ceylanpınar Harası", "Atatürk Orman Çiftliği", "Silifke Çiftliği"], "correctIndex": 3}'::jsonb,
   '{"options": ["Dalaman Tarım İşletmesi", "Yalova Çiftliği", "Ceylanpınar Harası", "Atatürk Orman Çiftliği", "Silifke Çiftliği"], "correctIndex": 3}'::jsonb,
   'Mustafa Kemal Paşa 1925 yılında Ankara''da bataklık ve verimsiz bir araziyi ıslah ederek ''Gazi Orman Çiftliği''ni (AOÇ) kurmuş, 1937''de ise tüm çiftliklerini millete bağışlamıştır.',
   'Mustafa Kemal Paşa 1925 yılında Ankara''da bataklık ve verimsiz bir araziyi ıslah ederek ''Gazi Orman Çiftliği''ni (AOÇ) kurmuş, 1937''de ise tüm çiftliklerini millete bağışlamıştır.',
   'Atatürk Orman Çiftliği bizzat Atatürk''ün şahsi gayretiyle modern tarım laboratuvarı olarak kurulmuştur.',
   'Atatürk Orman Çiftliği bizzat Atatürk''ün şahsi gayretiyle modern tarım laboratuvarı olarak kurulmuştur.'),
  ('0f91ce5f-f607-45c3-8572-e11f38fd2cd0',
   'Aşağıdakilerden hangisi Milli Güvenlik Kurulu''nun (MGK) anayasal üyeleri arasında YER ALMAZ?',
   'Aşağıdakilerden hangisi Milli Güvenlik Kurulu''nun (MGK) anayasal üyeleri arasında YER ALMAZ?',
   '{"options": ["Adalet Bakanı", "Milli Savunma Bakanı", "İçişleri Bakanı", "Dışişleri Bakanı", "TBMM Başkanı"], "correctIndex": 4}'::jsonb,
   '{"options": ["Adalet Bakanı", "Milli Savunma Bakanı", "İçişleri Bakanı", "Dışişleri Bakanı", "TBMM Başkanı"], "correctIndex": 4}'::jsonb,
   'TBMM Başkanı yasama organının başıdır; yürütmenin danışma organı olan MGK''nın üyesi DEĞİLDİR! MGK üyeleri: Cumhurbaşkanı, CB Yardımcıları, Adalet, İçişleri, Dışişleri ve Milli Savunma Bakanları ile Genelkurmay Başkanı, Kara, Deniz ve Hava Kuvvetleri Komutanlarıdır (Jandarma 2016''da çıkarıldı!).',
   'TBMM Başkanı yasama organının başıdır; yürütmenin danışma organı olan MGK''nın üyesi DEĞİLDİR! MGK üyeleri: Cumhurbaşkanı, CB Yardımcıları, Adalet, İçişleri, Dışişleri ve Milli Savunma Bakanları ile Genelkurmay Başkanı, Kara, Deniz ve Hava Kuvvetleri Komutanlarıdır (Jandarma Genel Komutanı 2017 Anayasa değişikliğiyle çıkarıldı).',
   'TBMM Başkanı ve Jandarma Genel Komutanı MGK ÜYESİ DEĞİLDİR!',
   'TBMM Başkanı ve Jandarma Genel Komutanı MGK ÜYESİ DEĞİLDİR!'),
  ('1c522b9a-5b34-4dbc-a800-47f69252cd51',
   'Milli Mücadele aleyhine Şeyhülislam Dürrizade Abdullah Efendi''nin yayınladığı ölüm fetvasına karşı, 153 din adamının imzasıyla ''Milli Mücadele meşrudur ve vatan savunması farzdır'' fetvasını kaleme alan ve Ankara Müftüsü olan büyük vatanperver din bilgini kimdir?',
   'Milli Mücadele aleyhine Şeyhülislam Dürrizade Abdullah Efendi''nin yayınladığı ölüm fetvasına karşı, 153 din adamının imzasıyla ''Milli Mücadele meşrudur ve vatan savunması farzdır'' fetvasını kaleme alan ve Ankara Müftüsü olan büyük vatanperver din bilgini kimdir?',
   '{"options": ["Rıfat Börekçi", "Mehmet Rifat Efendi", "Mustafa Fehmi Gerçeker", "Ahmet Hamdi Akseki", "Şemsettin Günaltay"], "correctIndex": 0}'::jsonb,
   '{"options": ["Rıfat Börekçi", "Mustafa Sabri Efendi", "Mustafa Fehmi Gerçeker", "Ahmet Hamdi Akseki", "Şemsettin Günaltay"], "correctIndex": 0}'::jsonb,
   'Ankara Müftüsü Mehmet Rıfat Börekçi, Ankara Fetvası''nı yayınlayarak milli hareketi dini açıdan aklamış ve Cumhuriyetin ilk Diyanet İşleri Başkanı olmuştur.',
   'Ankara Müftüsü Mehmet Rıfat Börekçi, Ankara Fetvası''nı yayınlayarak milli hareketi dini açıdan aklamış ve Cumhuriyetin ilk Diyanet İşleri Başkanı olmuştur.',
   'Dürrizade hain fetvayı veren Osmanlı şeyhülislamıdır; Rıfat Börekçi ise Milli Mücadele''yi destekleyen ilk Diyanet İşleri Başkanı''dır.',
   'Dürrizade hain fetvayı veren Osmanlı şeyhülislamıdır; Rıfat Börekçi ise Milli Mücadele''yi destekleyen ilk Diyanet İşleri Başkanı''dır.'),
  ('2de89060-24c2-4145-8433-1e765147fc62',
   '1924 Anayasası, Türkiye Cumhuriyeti''nin en uzun süre yürürlükte kalan kurucu anayasasıdır. Dönemin şartları gereği meclis hükümeti sistemi ile parlamenter sistem arasında karma bir yapı benimsemiştir.

1924 Anayasası''nda laikleşme yolunda atılan ilk anayasal adım aşağıdakilerden hangisidir?',
   '1924 Anayasası, Türkiye Cumhuriyeti''nin en uzun süre yürürlükte kalan kurucu anayasasıdır. Dönemin şartları gereği meclis hükümeti sistemi ile parlamenter sistem arasında karma bir yapı benimsemiştir.

1924 Anayasası''nda laikleşme yolunda atılan ilk anayasal adım aşağıdakilerden hangisidir?',
   '{"options": ["''Devletin dini İslam''dır'' ibaresinin anayasa metninden çıkarılması (1928)", "Atatürk ilkelerinin anayasaya dahil edilmesi (1937)", "Kadınlara milletvekili seçme ve seçilme hakkının verilmesi (1934)", "Milletvekili yemin metnindeki dini ifadelerin kaldırılması (1928)", "Çok partili hayata geçişin anayasada güvenceye alınması (1946)"], "correctIndex": 0}'::jsonb,
   '{"options": ["''Devletin dini İslam''dır'' ibaresinin anayasa metninden çıkarılması (1928)", "Atatürk ilkelerinin anayasaya dahil edilmesi (1937)", "Kadınlara milletvekili seçme ve seçilme hakkının verilmesi (1934)", "Seçmen yaşının 18''den 22''ye yükseltilmesi (1934)", "Çok partili hayata geçişin anayasada güvenceye alınması (1946)"], "correctIndex": 0}'::jsonb,
   '10 Nisan 1928''de 1924 Anayasası''nda yapılan değişiklikle ''Devletin dini İslam''dır'' maddesi anayasadan çıkarılmış ve milletvekili yeminindeki ''vallahi'' kelimesi ''namusum ve şerefim üzerine ant içerim'' şeklinde değiştirilmiştir. Bu adım anayasanın laikleşmesinde temel dönüm noktasıdır. 1937''de ise Atatürk ilkeleri anayasaya eklenmiştir.',
   '10 Nisan 1928''de 1924 Anayasası''nda yapılan değişiklikle ''Devletin dini İslam''dır'' maddesi anayasadan çıkarılmış ve milletvekili yeminindeki ''vallahi'' kelimesi ''namusum ve şerefim üzerine ant içerim'' şeklinde değiştirilmiştir. Bu adım anayasanın laikleşmesinde temel dönüm noktasıdır. 1937''de ise Atatürk ilkeleri anayasaya eklenmiştir.',
   'ÖSYM bu soruda sıklıkla 1937''yi (Laiklik dahil 6 ilkenin anayasaya girişi) sorar. Ancak ''Devletin dini İslam''dır'' maddesinin çıkarılması 1928 yılındadır.',
   'ÖSYM bu soruda sıklıkla 1937''yi (Laiklik dahil 6 ilkenin anayasaya girişi) sorar. Ancak ''Devletin dini İslam''dır'' maddesinin çıkarılması 1928 yılındadır.'),
  ('3178033d-bc76-441f-b143-a3c0d5ad685e',
   'Türkiye''de dağların zirvelerinde veya kıyılarında dalga aşındırmasıyla oluşan yeryüzü şekilleri bulunmaktadır.

Buna göre kıyı kordonunun bir adayı karaya bağlamasıyla oluşan ''saplı ada'' (tombolo) oluşumunun Türkiye''deki en tipik iki örneği aşağıdakilerden hangisinde birlikte verilmiştir?',
   'Dalgaların taşıdığı malzemenin birikmesiyle oluşan kıyı kordonu bir adayı karaya bağlarsa ''saplı ada'' (tombolo) oluşur.

Bu oluşumun Türkiye''deki tipik iki örneği aşağıdakilerden hangisinde birlikte verilmiştir?',
   '{"options": ["Gelibolu Yarımadası — Datça Yarımadası", "Bozburun — Çeşme Yarımadası", "Biga Yarımadası — Bodrum Yarımadası", "Dilek Yarımadası — Karaburun", "Kapıdağ Yarımadası — Sinop İnceburun"], "correctIndex": 4}'::jsonb,
   '{"options": ["Gelibolu Yarımadası — Datça Yarımadası", "Bozburun — Çeşme Yarımadası", "Biga Yarımadası — Bodrum Yarımadası", "Dilek Yarımadası — Karaburun", "Kapıdağ Yarımadası — Sinop Boztepe Yarımadası"], "correctIndex": 4}'::jsonb,
   'Dalgaların kıyı boyunca taşıdığı kumulların kıyıya yakın bir adayı anakaraya bağlamasıyla oluşan şekle ''tombolo'' (saplı ada) denir. Türkiye''deki en belirgin tombolo örnekleri Marmara Denizi''ndeki Kapıdağ Yarımadası ve Sinop Boztepe/İnceburun Yarımadası''dır.',
   'Dalgaların kıyı boyunca taşıdığı kumulların kıyıya yakın bir adayı anakaraya bağlamasıyla oluşan şekle ''tombolo'' (saplı ada) denir. Türkiye''deki en belirgin tombolo örnekleri Marmara Denizi''ndeki Kapıdağ Yarımadası ve Sinop Boztepe Yarımadası''dır.',
   'Kapıdağ ve Sinop yarımadaları aslında eskiden birer ada iken dalga biriktirmesi (tombolo) ile karaya bağlanmıştır.',
   'Kapıdağ ve Sinop yarımadaları aslında eskiden birer ada iken dalga biriktirmesi (tombolo) ile karaya bağlanmıştır.'),
  ('6c191cfe-268f-4f05-a325-85443e060224',
   'I. Balkan Savaşı''nda yer almadığı halde, Bulgaristan''ın fazla toprak almasını kabullenemeyerek II. Balkan Savaşı''na katılan ve savaşı başlatan devlet ile bu kargaşadan yararlanarak Edirne ve Kırklareli''yi (Doğu Trakya) savaşarak geri alan ve "Edirne Fatihi" unvanını kazanan Osmanlı komutanı aşağıdakilerin hangisinde doğru verilmiştir?',
   'I. Balkan Savaşı''nda yer almadığı halde, Bulgaristan''ın fazla toprak almasını kabullenemeyerek II. Balkan Savaşı''na katılan devlet ile bu kargaşadan yararlanarak Edirne ve Kırklareli''yi (Doğu Trakya) savaşarak geri alan ve "Edirne Fatihi" unvanını kazanan Osmanlı komutanı aşağıdakilerin hangisinde doğru verilmiştir?',
   '{"options": ["Karadağ – Rauf Orbay", "Sırbistan – Kazım Karabekir", "Yunanistan – Cemal Paşa", "Romanya – Mustafa Kemal", "Romanya – Enver Paşa"], "correctIndex": 4}'::jsonb,
   '{"options": ["Karadağ – Rauf Orbay", "Sırbistan – Kazım Karabekir", "Yunanistan – Cemal Paşa", "Romanya – Mustafa Kemal", "Romanya – Enver Paşa"], "correctIndex": 4}'::jsonb,
   'I. Balkan Savaşı''nda olmayıp II. Balkan Savaşı''na katılan devlet Romanya''dır. Balkan devletleri kendi arasında savaşırken Enver Paşa komutasındaki Türk ordusu Midye-Enez hattını aşarak Edirne''yi geri almış ve Enver Paşa "Edirne Fatihi" olarak anılmıştır.',
   'I. Balkan Savaşı''nda olmayıp II. Balkan Savaşı''na katılan devlet Romanya''dır. Balkan devletleri kendi arasında savaşırken Enver Paşa komutasındaki Türk ordusu Midye-Enez hattını aşarak Edirne''yi geri almış ve Enver Paşa "Edirne Fatihi" olarak anılmıştır.',
   'ÖSYM "I. Balkan''da olmayıp II. Balkan''a katılan devlet kimdir?" (Romanya) ve "Edirne Fatihi kimdir?" (Enver Paşa) sorularını sıklıkla sorar. Mustafa Kemal ile Enver Paşa unvanları karıştırılmamalıdır.',
   'ÖSYM "I. Balkan''da olmayıp II. Balkan''a katılan devlet kimdir?" (Romanya) ve "Edirne Fatihi kimdir?" (Enver Paşa) sorularını sıklıkla sorar. Mustafa Kemal ile Enver Paşa unvanları karıştırılmamalıdır.'),
  ('8e758cc0-df0e-4c67-b7d6-ba68324330ba',
   'Aşağıdaki sözcüklerden hangisinde kaynaştırma ünsüzü kullanılmıştır?',
   'Aşağıdaki sözcüklerden hangisinde kaynaştırma ünsüzü kullanılmıştır?',
   '{"options": ["evde", "okula", "kitabı", "masayı", "dağda"], "correctIndex": 3}'::jsonb,
   '{"options": ["evde", "okula", "kitabı", "masayı", "dağda"], "correctIndex": 3}'::jsonb,
   '"Masa" sözcüğüne belirtme eki gelirken ünlüyle ünlü yan yana gelmesin diye araya "y" girmiştir; bu kaynaştırma ünsüzüdür.',
   '"Masa" sözcüğüne belirtme eki gelirken ünlüyle ünlü yan yana gelmesin diye araya "y" girmiştir; bu kaynaştırma ünsüzüdür.',
   '"Okula" ünlüyle biter ve ek alır, ancak kaynaştırma ünsüzü gerektirmez (-a eki "okul"a doğrudan eklenir). Aday sözcüğün ünlüyle bitip bitmediğine bakmalıdır.',
   '"Okula" sözcüğü de ek almıştır; ancak "okul" ünsüzle bittiği için araya kaynaştırma ünsüzü girmez. Aday kökün ünlüyle bitip bitmediğine bakmalıdır.');

do $$
declare
  eksik int;
begin
  select count(*) into eksik
    from task202_fix t
   where not exists (
     select 1 from public.questions q
      where q.id = t.id
        and ((replace(coalesce(q.prompt_text, ''), chr(13), '') = t.eski_prompt_text and q.interaction_data = t.eski_interaction_data and replace(coalesce(q.explanation, ''), chr(13), '') = t.eski_explanation and replace(coalesce(q.distractor_trap, ''), chr(13), '') = t.eski_distractor_trap)
          or (replace(coalesce(q.prompt_text, ''), chr(13), '') = t.yeni_prompt_text and q.interaction_data = t.yeni_interaction_data and replace(coalesce(q.explanation, ''), chr(13), '') = t.yeni_explanation and replace(coalesce(q.distractor_trap, ''), chr(13), '') = t.yeni_distractor_trap)));
  if eksik > 0 then
    raise exception 'TASK-202: % soru beklenen haliyle bulunamadı; değişiklik yapılmadı.', eksik;
  end if;
end $$;

update public.questions q
   set prompt_text = t.yeni_prompt_text,
       interaction_data = t.yeni_interaction_data,
       explanation = t.yeni_explanation,
       distractor_trap = t.yeni_distractor_trap
  from task202_fix t
 where q.id = t.id
   and replace(coalesce(q.prompt_text, ''), chr(13), '') = t.eski_prompt_text and q.interaction_data = t.eski_interaction_data and replace(coalesce(q.explanation, ''), chr(13), '') = t.eski_explanation and replace(coalesce(q.distractor_trap, ''), chr(13), '') = t.eski_distractor_trap;

commit;

-- Beklenen sonuç: 7 düzeltilmiş soru.
select count(*) as duzeltilmis
  from public.questions q
  join task202_fix t on t.id = q.id
 where replace(coalesce(q.prompt_text, ''), chr(13), '') = t.yeni_prompt_text and q.interaction_data = t.yeni_interaction_data and replace(coalesce(q.explanation, ''), chr(13), '') = t.yeni_explanation and replace(coalesce(q.distractor_trap, ''), chr(13), '') = t.yeni_distractor_trap;
