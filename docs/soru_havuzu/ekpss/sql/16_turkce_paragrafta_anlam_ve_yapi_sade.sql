-- =============================================================================
-- E-KPSS · Türkçe · Paragrafta Anlam ve Yapı · sade · 10 soru
-- Kaynak: docs/soru_havuzu/ekpss/16_turkce_paragrafta_anlam_ve_yapi_sade.md (elle düzenlemeyin; derleyici üretir)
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

commit;

-- Yayına alma (yalnızca PLAN.md §4 kod işleri tamamlandıktan sonra):
-- update public.questions set is_active = true where id in (
--   '87019ea5-204c-55c9-b939-5350816b54ce',
--   '9856c035-6490-5b8d-ae56-2ebb12d59e2d',
--   'd60e8c4c-cabf-566f-a700-6afa693d855d',
--   'f905e871-4430-546f-9487-9a71068a2b75',
--   'f37075ab-56b0-590c-bbd6-7fc940ac55b2',
--   'a44c5e33-8de1-5575-9f96-2d43514a376b',
--   'ef2f4fcf-2bc3-5a64-9842-f127b2aa7fa6',
--   'fea14216-4ab0-5138-9297-465adf871236',
--   'e7790111-585f-54ef-9103-1083b95d47c9',
--   '2dd4784f-c96f-5e16-b1c5-8e0b7ee09ce6'
-- );
