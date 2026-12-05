-- =============================================================================
-- E-KPSS · Türkçe · Sözcükte Anlam · sade · 20 soru
-- Kaynak: docs/soru_havuzu/ekpss/14_turkce_sozcukte_anlam_sade.md (elle düzenlemeyin; derleyici üretir)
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
 '{"options":["Sözleri çok ağırdı.","Ağır bir suçlama yaptı.","Ağır bir görev üstlendi.","Bu koli çok ağır.","Ağır sözler söyledi."],"correctIndex":3}'::jsonb,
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

commit;

-- Yayına alma (yalnızca PLAN.md §4 kod işleri tamamlandıktan sonra):
-- update public.questions set is_active = true where id in (
--   'ae660841-eea6-542c-9420-dd0d12463d6b',
--   'fbdc8a60-9835-55d5-8449-fef63929a097',
--   '4ea608d1-8f98-578b-b2bd-89a538a9b44b',
--   'a6b6555a-48e5-50e7-9ae6-0af52b1f9118',
--   '82cb939c-d2dd-51aa-90d7-d2f9ae816a01',
--   '64ca672b-2b55-557a-95e9-8e7e94c2fa36',
--   '0cf9f77a-6c38-5491-93db-a62e36231263',
--   '857e2f92-96a6-53dc-8433-3b895eb823bc',
--   'b2d8cb3a-4f71-572a-ac8a-f15a6247d52d',
--   '7e1b573e-37a8-5439-b3c5-69eb8198b6e0',
--   '36169923-e647-5bb6-8e4f-1d77f139ebd0',
--   'a662804a-cb50-53f8-b9d4-667782153407',
--   'f1988c99-9bbf-5592-beeb-02dee736b46a',
--   '13944cca-c940-5d66-883b-6edc0d8f805e',
--   'ff5fa40d-e18d-58c4-8216-f21213513429',
--   'c405d473-9f7e-5ba0-9082-2cdb6925df7a',
--   'b839898e-3967-5bcd-a837-a87ae03c2524',
--   '52b7e3fe-8493-5cf3-9c19-afa8d03d96c5',
--   '21d43e6d-da27-568b-9676-0186bd0fdbaf',
--   '1ca89ecd-5dcc-5eeb-a1a6-f4935be4a38c'
-- );
