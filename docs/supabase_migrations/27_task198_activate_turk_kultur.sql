-- =============================================================================
-- 27_task198_activate_turk_kultur.sql — TASK-198: Türk Kültür ve Medeniyetleri yayını
-- =============================================================================
-- E-KPSS `Tarih / Türk Kültür ve Medeniyetleri` konusunun 40 standart ve 20 sade
-- sorusunu aktif eder (okuma kaydı: docs/soru_havuzu/ekpss/OKUMA_TASK198.md).
-- Diğer 300 sade soru pasif kalır (TASK-204).
--
-- ÖN KOŞUL: TASK-196 kodunu içeren web sürümü yayında olmalı (PLAN.md §4).
--
-- 60 sorunun tamamı beklenen ders, konu, kapsam ve varyantla bulunamazsa hiçbir
-- satır değişmez. Yalnız is_active değişir. Idempotenttir.
-- Editör "RLS" uyarısı gösterirse "Run without RLS" seçin. Geçici tablo commit
-- sonrasında da durur; editör sona RLS satırı eklese bile hata vermez.
--
-- Geri alma: aynı kimliklerle
--   update public.questions set is_active = false where id in (...);
-- =============================================================================

begin;

drop table if exists pg_temp.task198_ids;
create temp table task198_ids (id uuid primary key, varyant text not null) on commit preserve rows;

insert into task198_ids (id, varyant)
select id, 'standard' from unnest(array[
  '3ca2b3cb-7141-56ed-83dc-3137a360a833',
  '3bd40c51-e9fa-5315-8158-3dfac30cbfb6',
  '170d8951-efe9-56fb-a8ef-f48800e1fd6d',
  '8297b599-6c27-574b-9cf7-c9ddeed55281',
  'ecb35a9f-a00b-543d-a82e-f889f8bfd7c1',
  '7654efe8-adf2-5529-9102-8f295ba3fd76',
  '72d50b4e-b3eb-5f95-95ff-bf42190b76d2',
  'a36d581f-54fa-5626-97e8-0ec5e9dc6f5b',
  'ed414160-f550-5a16-8834-c87a15f74f8b',
  '4600ee77-060d-5d9a-bb25-e143a4c6dc77',
  '55dc5b68-a2f7-5a2c-83e4-a81630af9536',
  '8726aa51-8076-5e5c-86ec-c3a0b3cddc97',
  '60730b95-1177-52ea-9fc6-5ecac4d5a1e4',
  '6280748c-3592-549d-be5f-3014f68868c6',
  '5a339bc5-09ba-5a44-87cf-9015f870601f',
  '9e304cf5-8dcc-5513-a64e-885466a1b782',
  '1f14d922-691d-5219-9055-66aeb53fcc33',
  '1fce0c2f-3458-5c79-a499-b5099ce0594f',
  'f7343541-29d0-5044-aac8-9118719dbd78',
  '99691b5a-7549-51b4-a693-f9d1c71c4276',
  '82903c9a-456e-5755-94e2-f94952f2b40d',
  'b7af4e44-75c6-5b46-b3a1-a5db70bc45c4',
  '19ca44c1-e9c3-5448-a220-544a7cd70c7c',
  '0e563e70-4fdf-544c-a1ad-2579d2c12f9d',
  '5d7bd4c0-2964-578a-b2db-1babf215329c',
  'a55cdcb9-bb6d-5820-aea2-18bc3099f294',
  '98fb4959-dab0-5c7e-8201-f0ac7ed8963d',
  '766115de-f12b-592a-948d-5d982fc8c32c',
  '7304d105-6b22-577b-ae4e-84d77cf2e85e',
  'de1c576a-4042-570c-8382-be7dbe66637b',
  '9085b86b-be99-5618-ac46-69fa4c5ad22c',
  'b9495aa1-8f50-53e5-9bad-5e3000f1252d',
  'a9227e30-330a-53a8-8231-94d4fcc19088',
  '5c7bddc9-b922-5f68-b7ea-c24ff8409961',
  '8b193295-0506-5ab3-b201-47f82d7caebb',
  '3c6f9b7c-f1f3-5ebf-90f7-4c764a36b881',
  'e782e47d-2929-5f26-9c60-64e943e62a2d',
  '314e0118-771d-564e-ae12-97370f05978f',
  'cd6b9893-b885-5fc2-ae6e-d9bebbb4c61b',
  'df3549d5-b308-5c36-b5ff-85c82e70bc33'
]::uuid[]) as id;

insert into task198_ids (id, varyant)
select id, 'simplified' from unnest(array[
  '23e1867e-785b-5ea8-ab13-464e8446ffa4',
  '7a56050e-c7b8-5df5-84f0-0df0e7f777bb',
  '2411f446-5437-592e-8244-5af7598d273d',
  '77500dac-edad-56a3-978e-388ebf17f592',
  '2ad8aa25-48e2-5a71-a849-889cb974a386',
  '84a9db16-5b09-55e7-8100-0f16a0c4de51',
  'a723c25c-6b27-5089-9ff2-0e7c49b1cb3c',
  '64054878-9aba-5ec7-ac02-31490217575a',
  'a0ba73ec-1166-531c-95a7-512c2555e900',
  'c607f627-8b4e-5e3f-aa0e-bfe56fa10b36',
  '6997d42c-0c1a-56df-9b85-b2cb80dc5a9f',
  '8d660467-70d8-5571-a5c9-f5f08fef4dbc',
  '3a2a5cec-fe3f-5069-9545-a15410ed4e4e',
  '36071fe6-d6e2-5541-a131-80a1fe04a4af',
  '1734a461-c19a-5977-a553-221152b1fefc',
  '74867bf8-6141-5979-9314-69a7769e6f9f',
  'a2633d2d-4fd9-5694-8a16-9da2776b6c38',
  '33756fe6-be27-50e7-8d2c-6902e2557a0f',
  'd9f8849f-72b1-50fc-8e5e-333b4f28db55',
  'ff5e5bd8-ef83-5de4-9273-e588c4793ff6'
]::uuid[]) as id;

do $$
declare
  uygun int;
begin
  select count(*) into uygun
    from public.questions q
    join task198_ids t on t.id = q.id
   where q.lesson = 'Tarih'
     and q.topic = 'Türk Kültür ve Medeniyetleri'
     and q.question_type = 'multiple_choice'
     and q.exam_scopes = array['ekpss_common']::text[]
     and q.source_variant = t.varyant
     and q.disability_variant is null;
  if uygun <> 60 then
    raise exception 'TASK-198: 60 soru bekleniyordu, % uygun satır bulundu; değişiklik yapılmadı.', uygun;
  end if;
end $$;

update public.questions q
   set is_active = true
  from task198_ids t
 where q.id = t.id
   and q.is_active is distinct from true;

commit;

-- Beklenen sonuç: standard 40 aktif, simplified 20 aktif.
select source_variant, count(*) filter (where is_active) as aktif, count(*) as toplam
  from public.questions
 where lesson = 'Tarih' and topic = 'Türk Kültür ve Medeniyetleri'
   and exam_scopes = array['ekpss_common']::text[]
 group by source_variant
 order by source_variant desc;
