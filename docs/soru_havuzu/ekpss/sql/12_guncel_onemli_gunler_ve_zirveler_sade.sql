-- =============================================================================
-- E-KPSS · Güncel Bilgiler · Önemli Günler ve Zirveler · sade · 10 soru
-- Kaynak: docs/soru_havuzu/ekpss/12_guncel_onemli_gunler_ve_zirveler_sade.md (elle düzenlemeyin; derleyici üretir)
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

commit;

-- Yayına alma (yalnızca PLAN.md §4 kod işleri tamamlandıktan sonra):
-- update public.questions set is_active = true where id in (
--   'c552c479-fcdf-5e37-8b6e-5c826033b6fc',
--   '369043fa-62dd-5218-b82f-b4a1e16a7f52',
--   '315ae170-9358-5569-9bc8-067d161ac54e',
--   '532c544b-e126-5675-9b24-58bdffcf9cc9',
--   'bcc0b348-8daf-538c-8c3e-5dc7925a08e1',
--   '3bb1d478-9715-59dd-8f6a-7de7070ca0bf',
--   '21693192-c474-588a-a78f-be880316c317',
--   'eec86569-7fac-5ef2-8233-125a0e72ecb9',
--   '7cb5ae87-b3cf-5fe7-96e9-7de2b022a713',
--   '66e7c5a8-aa9c-5de2-bba3-bc5c74b55d40'
-- );
