-- =============================================================================
-- 26_task141_ekpss_sharing_rules.sql — TASK-141: B Grubu → E-KPSS kurala dayalı paylaşım
-- =============================================================================
-- B Grubu çoktan seçmeli sorularını KURALA göre E-KPSS ile eşitler. Yeni B sorusu
-- ekledikten veya soru düzelttikten sonra bu dosyayı yeniden çalıştırın.
-- 24_task141_ekpss_shared_pool.sql listesinin yerini alır (24'ü artık çalıştırmayın).
--
-- 1) Genel / Görme / İşitme-2 kitapçığı
--    Türkçe (Sözel Mantık hariç), Matematik (geometri hariç), Tarih (yalnız iki
--    İnkılap konusu), Coğrafya, Vatandaşlık (Uluslararası Kuruluşlar hariç), Güncel;
--    şekilsiz, görsele atıfsız, kök en çok 350 karakter.
--    Güncel için önce 28_task199_guncel_option_order.sql çalıştırılmış olmalı.
--    exam_scopes: zorluk 1–2 → ekpss_common, zorluk 3 → ekpss_lisans.
--
-- 2) İşitme-1 ve Zihinsel de görsün (source_variant = NULL; diğerleri 'standard')
--    Yukarıdakilerden zorluk 1–2 olup:
--      Türkçe, Matematik: her şık en çok 12 sözcük
--      Tarih, Vatandaşlık, Coğrafya, Güncel: kök en çok 200 karakter, her şık en çok
--      6 sözcük, olumsuz ve öncüllü kök yok
--    Bu ölçütler uzunluğu ölçer; sözcüklerin günlük dilde olup olmadığını ölçmez.
--
-- Hatalı bulunan soru: aşağıdaki "dislanan" listesine ekleyin.
-- Yalnız B Grubu satırlarının E-KPSS etiketleri değişir; B Grubu görünürlüğü ve
-- E-KPSS için ayrıca yazılan sorular etkilenmez. Idempotenttir.
--
-- Geri alma (İşitme-1 / Zihinsel paylaşımını kapatır):
--   update public.questions set source_variant = 'standard'
--    where source_variant is null and exam_scopes && array['ekpss_common','ekpss_lisans'];
-- =============================================================================

with dislanan (id) as (
  -- Hatalı soruların kimlikleri buraya eklenir (şu an yok; tombolo sorusu
  -- 30_task202_content_fixes.sql ile düzeltildi):
  --   union all select '...'::uuid
  select null::uuid where false
),
aday as (
  select
    q.id, q.lesson, q.topic, q.difficulty, q.prompt_text, q.interaction_data,
    q.figure_svg, q.image_url,
    lower(translate(q.prompt_text, 'İIŞÇĞÖÜ', 'iışçğöü')) as kucuk
  from public.questions q
  where q.question_type = 'multiple_choice'
    and q.exam_scopes && array['b_grubu_gk', 'b_grubu_gygk']
    and q.disability_variant is null
    and (q.source_variant is null or q.source_variant = 'standard')
),
standart as (
  select a.*,
    (
      not exists (select 1 from dislanan d where d.id = a.id)
      and a.lesson in ('Türkçe', 'Matematik & Geometri', 'Tarih', 'Coğrafya', 'Vatandaşlık',
                       'Güncel Bilgiler')
      and (a.lesson <> 'Tarih'
           or a.topic in ('Atatürk İlke ve İnkılapları', 'Kurtuluş Savaşı Hazırlık ve Cepheler'))
      and a.topic not in (
        'Uluslararası Kuruluşlar', 'Sözel Mantık ve Muhakeme',
        'Doğruda ve Üçgende Açılar, Üçgenler', 'Çokgenler, Dörtgenler ve Çember-Daire',
        'Analitik Geometri ve Katı Cisimler')
      and a.figure_svg is null
      and a.image_url is null
      and a.kucuk !~ 'harita|şekilde|şekildeki|grafi[kğ]|taralı|diyagram|numaralandırıl|işaretlen|tabloda|tablodaki|yandaki|aşağıdaki (tablo|şema|görsel)|altı çizili|altları çizili|\\underline|<u>'
      and char_length(a.prompt_text) <= 350
    ) as paylas
  from aday a
),
hedef as (
  select s.id, s.paylas,
    case when s.difficulty = 3 then 'ekpss_lisans' else 'ekpss_common' end as kapsam,
    (
      s.paylas
      and s.difficulty <= 2
      and case
        when s.lesson in ('Türkçe', 'Matematik & Geometri') then
          not exists (
            select 1 from jsonb_array_elements_text(s.interaction_data -> 'options') o
             where cardinality(regexp_split_to_array(regexp_replace(o, '^\s+|\s+$', '', 'g'), '\s+')) > 12)
        else
          char_length(s.prompt_text) <= 200
          and not exists (
            select 1 from jsonb_array_elements_text(s.interaction_data -> 'options') o
             where cardinality(regexp_split_to_array(regexp_replace(o, '^\s+|\s+$', '', 'g'), '\s+')) > 6)
          and s.prompt_text !~ '(^|\s)(I{1,3}|IV|V)\s*[.)]\s|\(I\)|DEĞİL'
          and s.kucuk !~ 'değildir|yoktur\?|söylenemez|ulaşılamaz|değinilmemiş|yer almaz|olamaz|beklenemez|gösterilemez|çıkarılamaz|[a-zçğıöşü](mamış|memiş)t[ıi]r\y'
      end
    ) as sade
  from standart s
),
yeni as (
  select q.id,
    case when h.paylas
      then array_remove(array_remove(q.exam_scopes, 'ekpss_common'), 'ekpss_lisans') || h.kapsam
      else array_remove(array_remove(q.exam_scopes, 'ekpss_common'), 'ekpss_lisans')
    end as exam_scopes,
    case when h.paylas and not h.sade then 'standard' end as source_variant
  from hedef h
  join public.questions q on q.id = h.id
)
update public.questions q
   set exam_scopes = y.exam_scopes,
       source_variant = y.source_variant
  from yeni y
 where q.id = y.id
   and (q.exam_scopes is distinct from y.exam_scopes
        or q.source_variant is distinct from y.source_variant);

-- Sonuç özeti
select lesson as ders,
       count(*) as ekpss_paylasilan,
       count(*) filter (where source_variant is null) as isitme1_zihinsel_de_gorur
  from public.questions
 where question_type = 'multiple_choice'
   and exam_scopes && array['b_grubu_gk', 'b_grubu_gygk']
   and exam_scopes && array['ekpss_common', 'ekpss_lisans']
 group by lesson
 order by lesson;
