-- =============================================================================
-- Sınavist (iç ad: Kadro) — Sabit Deneme Sınavları (Deneme 2.0)
-- Dosya: docs/supabase_migrations/18_task190_mock_exams.sql
-- Görev: TASK-190 (Ortak Sözleşme)
-- Üretici: tools/mock_exam/build_mock_exam.mjs · Kaynak: docs/denemeler/gygk_01
-- BU DOSYAYI ELLE DÜZENLEMEYİN: soruyu kaynak .md dosyasında düzeltip aracı yeniden çalıştırın.
--
-- Ne Yapar?
--   1. public.mock_exams: yayımlanmış sabit denemeler (başlık, süre, bölümler, PRO bayrağı).
--   2. public.mock_exam_items: denemedeki soruların ÖSYM sırası (position 1..N).
--   3. "Sınavist KPSS GY-GK Denemesi 1" (120 soru / 130 dk) sorularını
--      public.questions tablosuna question_type = 'mock_exam' ile yazar.
--      Bu tip konu testlerinin, branş denemelerinin ve oyunların sorgularına girmez
--      (hepsi question_type = 'multiple_choice' filtreler); Yanlış Defteri ve deneme
--      geçmişi soru id'leriyle çalıştığı için bu sorularla da çalışır.
--   Eski "dinamik" denemelerin ayrı bir verisi yoktu (konu havuzundan anlık seçiliyordu),
--   bu yüzden silinecek veri yoktur. quiz_sessions ve question_attempt_logs geçmişine
--   dokunulmaz.
--
-- Nasıl Çalıştırılır?
--   Supabase Dashboard -> SQL Editor -> New Query; tüm dosyayı yapıştırıp postgres
--   rolüyle RUN. Dosya idempotenttir (tekrar çalıştırılabilir; sorular güncellenir).
--   Ön koşul: 12_math_figures.sql (figure_svg sütunu) çalıştırılmış olmalı.
--
-- Geri Alma (Rollback) Notu:
--   update public.mock_exams set is_active = false where id = 'sinavist_gygk_01';  -- yumuşak geri alma
--   -- Tamamen kaldırmak için (Yanlış Defteri'ndeki bu deneme kayıtları soru metnini kaybeder):
--   -- delete from public.mock_exam_items where exam_id = 'sinavist_gygk_01';
--   -- delete from public.mock_exams where id = 'sinavist_gygk_01';
--   -- update public.questions set is_active = false where question_type = 'mock_exam';
--   -- drop table if exists public.mock_exam_items; drop table if exists public.mock_exams;
--   İstemciler tablo yoksa veya deneme pasifse "Deneme hazırlanıyor" durumu gösterir.
-- =============================================================================

begin;

-- -----------------------------------------------------------------------------
-- 1. DENEME KATALOĞU
-- -----------------------------------------------------------------------------
create table if not exists public.mock_exams (
  id text primary key
    constraint chk_mock_exams_id check (id ~ '^[a-z0-9_]{3,60}$'),
  family text not null default 'b_grubu',
  title text not null,
  subtitle text,
  duration_minutes integer not null
    constraint chk_mock_exams_duration check (duration_minutes between 1 and 600),
  total_questions integer not null
    constraint chk_mock_exams_total check (total_questions between 1 and 300),
  sections jsonb not null,
  education_levels text[] not null default array['lisans', 'onlisans', 'ortaogretim']::text[],
  is_pro boolean not null default false,
  is_active boolean not null default true,
  sort_order integer not null default 0,
  version integer not null default 1,
  published_at date,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.mock_exam_items (
  exam_id text not null references public.mock_exams(id) on delete cascade,
  position integer not null
    constraint chk_mock_exam_items_position check (position between 1 and 300),
  question_id uuid not null references public.questions(id) on delete restrict,
  section_id text not null,
  primary key (exam_id, position),
  constraint uq_mock_exam_items_question unique (exam_id, question_id)
);

create index if not exists idx_mock_exam_items_question on public.mock_exam_items (question_id);
create index if not exists idx_mock_exams_family_active on public.mock_exams (family, is_active, sort_order);

alter table public.mock_exams enable row level security;
alter table public.mock_exam_items enable row level security;

drop policy if exists "Herkes aktif denemeleri okuyabilir" on public.mock_exams;
create policy "Herkes aktif denemeleri okuyabilir" on public.mock_exams
  for select using (is_active = true);

drop policy if exists "Herkes aktif deneme sırasını okuyabilir" on public.mock_exam_items;
create policy "Herkes aktif deneme sırasını okuyabilir" on public.mock_exam_items
  for select using (
    exists (select 1 from public.mock_exams e where e.id = exam_id and e.is_active = true)
  );

revoke insert, update, delete on public.mock_exams, public.mock_exam_items from anon, authenticated;
grant select on public.mock_exams, public.mock_exam_items to anon, authenticated;

-- -----------------------------------------------------------------------------
-- 2. DENEME KAYDI
-- -----------------------------------------------------------------------------
insert into public.mock_exams (
  id, family, title, subtitle, duration_minutes, total_questions, sections,
  education_levels, is_pro, is_active, sort_order, version, published_at, updated_at
) values (
  'sinavist_gygk_01', 'b_grubu', 'Sınavist KPSS GY-GK Denemesi 1', 'ÖSYM düzeninde 120 soru · 130 dakika · Türkçe 30, Matematik 30, Tarih 27, Coğrafya 18, Vatandaşlık 9, Güncel 6',
  130, 120, '[{"id":"turkce","lesson":"Türkçe","title":"Türkçe","questionCount":30},{"id":"matematik","lesson":"Matematik & Geometri","title":"Matematik","questionCount":30},{"id":"tarih","lesson":"Tarih","title":"Tarih","questionCount":27},{"id":"cografya","lesson":"Coğrafya","title":"Coğrafya","questionCount":18},{"id":"vatandaslik","lesson":"Vatandaşlık","title":"Vatandaşlık","questionCount":9},{"id":"guncel","lesson":"Güncel Bilgiler","title":"Güncel","questionCount":6}]'::jsonb,
  array['lisans', 'onlisans', 'ortaogretim']::text[], false, true, 1, 1,
  '2026-12-04'::date, now()
)
on conflict (id) do update set
  family = excluded.family, title = excluded.title, subtitle = excluded.subtitle,
  duration_minutes = excluded.duration_minutes, total_questions = excluded.total_questions,
  sections = excluded.sections, education_levels = excluded.education_levels,
  is_pro = excluded.is_pro, is_active = true, sort_order = excluded.sort_order,
  version = excluded.version, published_at = excluded.published_at, updated_at = now();

-- -----------------------------------------------------------------------------
-- 3. DENEME SORULARI (question_type = 'mock_exam')
-- -----------------------------------------------------------------------------
insert into public.questions (
  id, lesson, topic, question_type, difficulty, prompt_text, interaction_data,
  explanation, distractor_trap, order_index, exam_scopes, figure_svg, is_active
) values
  -- gygk01-tr-01 · #1 · Sözcükte Anlam
  ('7e333f23-24e5-5175-b893-e801aa8c71af'::uuid, 'Türkçe', 'Sözcükte Anlam', 'mock_exam', 1,
   '"açmak" sözcüğü aşağıdaki cümlelerin hangisinde "anlaşılmayan bir konuyu ayrıntılarıyla anlatmak, açıklamak" anlamında kullanılmıştır?',
   '{"options":["Sabah erkenden dükkânını açtı ve vitrini düzenledi.","Pencereyi açınca odaya serin bir rüzgâr doldu.","Duvara sürülen bu renk odayı biraz açmış.","Toplantıda sözü ilk o açtı, herkes onu dinledi.","Öğretmen, konunun anlaşılmayan yerlerini örneklerle açtı."],"correctIndex":4}'::jsonb,
   'E seçeneğinde öğretmen konunun anlaşılmayan yerlerini örneklerle açıklamıştır; "açmak" burada "açıklamak, ayrıntılarıyla anlatmak" anlamındadır. A''da "işletmeye başlamak", B''de "kapalı bir şeyi açık duruma getirmek", C''de "daha aydınlık göstermek", D''de "bir konudan söz etmeye başlamak" anlamlarıyla kullanılmıştır.',
   'D şıkkı (sözü açmak), konuşmayla ilgili olduğu için "açıklamak" anlamına yakın görünür. Ancak "söz açmak" bir konudan bahsetmeye başlamak demektir; bir şeyin anlaşılır hâle getirilmesi anlamını taşımaz. Anlam sorularında sözcüğün cümledeki işlevine, yani "ne yapıldığına" bakın.',
   1, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tr-02 · #2 · Sözcükte Anlam
  ('4a3a84dd-e192-5395-9252-2736e539184b'::uuid, 'Türkçe', 'Sözcükte Anlam', 'mock_exam', 2,
   'Aşağıdaki cümlelerin hangisinde tırnak içindeki deyim "bir şeyi çok istemek, onu elde etmek için büyük istek duymak" anlamında kullanılmıştır?',
   '{"options":["Yeni projede görev alacağını duyunca \"ağzı kulaklarına vardı.\"","Takımın kaptanlığını üstlenmek için yıllardır \"can atıyordu.\"","Sınav sonucunu öğrenince heyecandan \"eli ayağı tutmadı.\"","Arkadaşının hazırladığı sunumu bir türlü \"gözü tutmadı.\"","Kimseye haber vermeden işi \"ağırdan aldı.\""],"correctIndex":1}'::jsonb,
   '"Can atmak", bir şeyi çok istemek, ona kavuşmak için büyük istek duymak anlamındadır; B''de kaptanlığı çok istemek kastedilmiştir. "Ağzı kulaklarına varmak" çok sevinmek, "eli ayağı tutmamak" heyecan ya da korkudan ne yapacağını bilememek, "gözü tutmamak" beğenmemek, "ağırdan almak" bir işi yavaş ve isteksiz yürütmek anlamındadır.',
   'A şıkkı (ağzı kulaklarına varmak), olumlu bir duygu taşıdığı ve "projede görev almak" gibi istenen bir duruma bağlandığı için seçilir. Ancak bu deyim istenen şeye kavuşulduktan sonraki sevinci anlatır; isteği değil. Soru, henüz elde edilmemiş bir şeye duyulan güçlü isteği sormaktadır.',
   2, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tr-03 · #3 · Cümlede Anlam
  ('47429d46-56af-59ec-a128-2368bf633fce'::uuid, 'Türkçe', 'Cümlede Anlam', 'mock_exam', 1,
   'Aşağıdaki cümlelerin hangisinde amaç-sonuç ilişkisi vardır?',
   '{"options":["Yağmur yağdığı için maç bir hafta ertelendi.","Erken çıkarsan trafiğe takılmazsın.","Çok çalıştığından sınavda başarılı oldu.","Hava kararınca hepimiz eve döndük.","Bursu kazanmak için her gün düzenli çalışıyor."],"correctIndex":4}'::jsonb,
   'Amaç-sonuç cümlelerinde eylem, henüz gerçekleşmemiş bir hedefe ulaşmak için yapılır. E''de "her gün düzenli çalışmak" eyleminin amacı "bursu kazanmak"tır. A ve C''de neden-sonuç, B''de koşul-sonuç, D''de zaman ilişkisi vardır.',
   'A şıkkı da "için" bağlacını içerdiği için amaç-sonuç sanılır. Ancak A''da yağmurun yağması gerçekleşmiş bir olaydır ve ertelemenin NEDENİdir. "İçin" hem neden hem amaç bildirebilir; ayırt etmek için "hangi amaçla?" sorusunu sorun: Bu soruya cevap veren cümle amaç-sonuç cümlesidir.',
   3, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tr-04 · #4 · Cümlede Anlam
  ('6facfff3-b87a-5a90-8c56-c7845fda71ae'::uuid, 'Türkçe', 'Cümlede Anlam', 'mock_exam', 2,
   'Aşağıdaki cümlelerin hangisinde nesnel bir yargı vardır?',
   '{"options":["Roman, ilk baskısından bu yana on dört dile çevrildi.","Yazarın okunmayı en çok hak eden romanı budur.","Kitabın kapağı içeriğine hiç yakışmamış.","Bu şiirlerde okuru derinden sarsan bir içtenlik var.","Romanın son bölümü gereksiz yere uzatılmış."],"correctIndex":0}'::jsonb,
   'Nesnel yargılar kişiden kişiye değişmeyen, doğruluğu kanıtlanabilen yargılardır. A''daki romanın on dört dile çevrildiği bilgisi kayıtlarla doğrulanabilir. Diğer cümlelerde "en çok hak eden", "hiç yakışmamış", "derinden sarsan" ve "gereksiz yere" ifadeleri kişisel değerlendirme içerir.',
   'D şıkkı, "... var" yapısıyla bir tespit bildiriyor gibi göründüğü için nesnel sanılır. Ancak şiirlerdeki içtenliğin okuru "derinden sarsması" kişiden kişiye değişen bir değerlendirmedir ve kanıtlanamaz. Cümlenin biçimine değil, yargının kanıtlanıp kanıtlanamayacağına bakın.',
   4, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tr-05 · #5 · Cümlede Anlam
  ('8a846e78-1b8a-5f82-91ea-d37cf8270100'::uuid, 'Türkçe', 'Cümlede Anlam', 'mock_exam', 2,
   '"Bir yazar okurunu küçümsediği anda, yazdıklarının değeri de düşmeye başlar."

Aşağıdakilerden hangisi bu cümleyle anlamca en yakındır?',
   '{"options":["Okurun beğenisini önemsemeyen yazarların kitapları çok satmaz.","Bir yazarın değeri, okurlarının sayısıyla ölçülür.","Okurunu hafife alan bir yazar, eserinin değerini de yitirir.","Okurlar, kendilerini küçümseyen yazarları hemen fark eder.","Değerli eserler her okur tarafından kolayca anlaşılamaz."],"correctIndex":2}'::jsonb,
   'Verilen cümlede okuru küçümsemenin, yazılanların değerini düşürdüğü söylenmektedir. C''de aynı neden-sonuç ilişkisi "hafife almak" ve "değerini yitirmek" sözleriyle korunmuştur. Diğer seçeneklerde satış, okur sayısı, okurun fark etmesi ve anlaşılırlık gibi cümlede bulunmayan yargılar vardır.',
   'A şıkkı, "değer" kavramını satış başarısına çeviren adayı yakalar. Verilen cümle eserin niteliğindeki düşüşten söz eder, ticari başarıdan değil. D şıkkı ise okurun tepkisine odaklanır; cümlede okurun bunu fark edip etmediğine dair bir yargı yoktur.',
   5, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tr-06 · #6 · Ses Bilgisi ve Ses Olayları
  ('ec730a1d-822f-57ef-bede-3866d6f5e813'::uuid, 'Türkçe', 'Ses Bilgisi ve Ses Olayları', 'mock_exam', 2,
   'Aşağıdaki cümlelerin hangisinde ünsüz benzeşmesi (sertleşme) örneği yoktur?',
   '{"options":["Kitapçıdan aldığım romanı iki günde bitirdim.","Sokakta oynayan çocuklar birden sustu.","Ağaçtan düşen elmaları sepete topladı.","Yurtta kalan öğrenciler bayramda evlerine döndü.","Evden çıkarken kapıyı kilitlemeyi unuttu."],"correctIndex":4}'::jsonb,
   'Ünsüz benzeşmesinde sert ünsüzle (f, s, t, k, ç, ş, h, p) biten bir sözcüğe c, d, g ile başlayan bir ek gelince bu ünsüzler sertleşir. A''da "kitap-çı", B''de "sokak-ta", C''de "ağaç-tan", D''de "yurt-ta" sözcüklerinde benzeşme vardır. E''deki "ev-den" sözcüğünde "v" yumuşak ünsüz olduğu için ek "-den" biçimini korur; cümlede başka benzeşme örneği de yoktur.',
   'A şıkkındaki "kitapçı" sözcüğünde ekin zaten "-çı" biçiminde olduğunu düşünüp burada bir değişim olmadığını sanan aday A''yı işaretler. Oysa ekin aslı "-cı"dır; "kitap" sözcüğü sert "p" ünsüzüyle bittiği için ek "-çı"ya dönüşmüştür. Bu, sertleşmenin en sık sorulan örneğidir.',
   6, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tr-07 · #7 · Yazım Kuralları
  ('d075cc0e-dee1-5bdb-98c7-9ef77c8500bd'::uuid, 'Türkçe', 'Yazım Kuralları', 'mock_exam', 2,
   'Aşağıdaki cümlelerin hangisinde yazım yanlışı yoktur?',
   '{"options":["Herşey yolunda görünse de içimde bir huzursuzluk vardı.","Toplantı Salı günü saat 14.00''te başlayacak.","Bu konuyu birde öğretmenimize danışalım.","Kardeşimde bu filmi çok beğendiğini söyledi.","Yarın akşam herkes bize gelecek, sen de unutma."],"correctIndex":4}'::jsonb,
   'A''da "her şey" ayrı yazılmalıdır. B''de belirli bir tarih bildirmeyen gün adı küçük harfle başlar: "salı günü". C''de "de" bağlacı ayrı yazılmalıdır: "bir de". D''de de bağlaç ayrı yazılmalıdır: "Kardeşim de". E''de "herkes" bitişik, "sen de" ayrı yazılmıştır ve cümlede yanlış yoktur.',
   'B şıkkı, gün adlarının her zaman büyük harfle yazıldığını sanan adayın doğru diye işaretlediği seçenektir. Ay ve gün adları yalnızca belirli bir tarih bildirdiklerinde büyük harfle başlar (ör. 29 Ekim 2026 Perşembe). "Salı günü" belirli bir tarih bildirmediği için küçük harfle yazılmalıdır.',
   7, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tr-08 · #8 · Noktalama İşaretleri
  ('bc6bb54a-b519-5ee0-8cb3-b4964f00de96'::uuid, 'Türkçe', 'Noktalama İşaretleri', 'mock_exam', 2,
   'Aşağıdaki cümlelerin hangisinde virgül (,) yanlış kullanılmıştır?',
   '{"options":["Kitabı aldı, okudu, sonra kütüphaneye geri verdi.","Ahmet, Bey dün akşam bize uğradı.","Evet, bu konuda sana katılıyorum.","Çocuk, annesini görünce koşmaya başladı.","Gelirken ekmek, peynir ve zeytin almayı unutma."],"correctIndex":1}'::jsonb,
   'B''de "Ahmet Bey" bir bütündür; kişi adı ile unvan arasına virgül konmaz. A''da sıralı cümleleri, C''de cevap olarak kullanılan "evet" sözcüğünü, E''de eş görevli sözcükleri ayırmak için virgül doğru kullanılmıştır. D''de virgül, özneyi belirtmek ve "Çocuk annesini" söyleyişinin yanlış anlaşılmasını önlemek için konmuştur.',
   'D şıkkı, özneden sonra virgül konmayacağını düşünen adayı yakalar. Özneden sonra virgül, cümlenin yanlış okunmasını önlemek için kullanılabilir: "Çocuk annesini görünce..." biçiminde "çocuk" sözcüğü "annesini" sözcüğüne bağlanıp tamlama gibi okunabilir. Yanlış kullanım, ad ile unvanı birbirinden ayıran B''dedir.',
   8, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tr-09 · #9 · Sözcükte Yapı ve Ekler
  ('47257188-dee9-5d54-b72f-2bd39c8037fe'::uuid, 'Türkçe', 'Sözcükte Yapı ve Ekler', 'mock_exam', 3,
   'Aşağıdaki cümlelerin hangisinde isimden fiil yapım eki almış bir sözcük vardır?',
   '{"options":["Kapıyı yavaşça kapattı ve odadan çıktı.","Mektubu okuyunca gözleri doldu.","Yorgun olduğu için erkenden uyudu.","Sorulara verdiği cevaplar herkesi şaşırttı.","Babam son yıllarda iyice yaşlandı."],"correctIndex":4}'::jsonb,
   'E''deki "yaşlandı" sözcüğü "yaş" ismine "-lan-" isimden fiil yapım eki getirilerek türetilmiştir. A''daki "kapattı" sözcüğünde "-t-" fiilden fiil yapım ekidir; "yavaşça" isimden isim yapar. B''deki "oku-" ve "dol-" kök hâlinde fiillerdir. C''deki "yorgun" fiilden isim yapım eki almıştır. D''deki "şaşırttı" sözcüğünde "-t-" fiilden fiil, "sorular"daki "-u" fiilden isim yapım ekidir.',
   'D şıkkındaki "şaşırttı" ve A şıkkındaki "kapattı", fiilin yapısı değiştiği için isimden fiil yapım eki almış sanılır. Bu sözcüklerdeki "-t-" eki zaten fiil olan bir köke eklenmiştir (şaşır-, kapa-); yani fiilden fiil yapım ekidir. İsimden fiil yapım eki için ekin bir İSİM köküne gelmesi gerekir: yaş → yaşlan-.',
   9, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tr-10 · #10 · Sözcük Türleri (İsim, Sıfat, Zamir, Zarf, Edat, Fiil)
  ('0b6a90e9-bf95-5fb1-b0a3-4c9f94fcdf51'::uuid, 'Türkçe', 'Sözcük Türleri (İsim, Sıfat, Zamir, Zarf, Edat, Fiil)', 'mock_exam', 2,
   'Aşağıdaki cümlelerin hangisinde "bu" sözcüğü zamir olarak kullanılmıştır?',
   '{"options":["Benim aradığım kitap bu değildi.","Bu kitabı geçen yaz bir solukta okumuştum.","Bu sabah her zamankinden erken uyandım.","Bu yolu daha önce hiç kullanmamıştım.","Bu adam, mahallenin en eski esnafıdır."],"correctIndex":0}'::jsonb,
   'Zamir, bir ismin yerini tutan sözcüktür. A''da "bu" sözcüğü kendinden sonra bir isim almadan "kitap" isminin yerini tutmaktadır; bu yüzden zamirdir (işaret zamiri). B, C, D ve E''de ise "bu" sözcüğü kendinden sonra gelen isimleri (kitabı, sabah, yolu, adam) işaret yoluyla belirttiği için işaret sıfatıdır.',
   'B şıkkı, cümlenin başında yer alan "bu" sözcüğünün tek başına bir nesneyi gösterdiğini düşünen adayı yakalar. B''de "bu" sözcüğünden hemen sonra "kitabı" ismi gelir ve "bu" onu niteler; bu durumda sözcük sıfattır. İşaret sözcüğünün ardından onu tamamlayan bir isim yoksa zamir, varsa sıfattır.',
   10, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tr-11 · #11 · Cümlenin Ögeleri ve Cümle Türleri
  ('0aa50af7-6bc2-5b7b-9163-96ed46ef9686'::uuid, 'Türkçe', 'Cümlenin Ögeleri ve Cümle Türleri', 'mock_exam', 3,
   '"Dün akşam eski arkadaşlarıyla şehrin en kalabalık caddesinde uzun bir yürüyüş yaptı."

Bu cümlenin ögeleri sırasıyla aşağıdakilerin hangisinde doğru verilmiştir?',
   '{"options":["Zarf tümleci – dolaylı tümleç – zarf tümleci – nesne – yüklem","Zarf tümleci – zarf tümleci – dolaylı tümleç – nesne – yüklem","Özne – zarf tümleci – dolaylı tümleç – nesne – yüklem","Zarf tümleci – zarf tümleci – dolaylı tümleç – zarf tümleci – yüklem","Zarf tümleci – dolaylı tümleç – dolaylı tümleç – nesne – yüklem"],"correctIndex":1}'::jsonb,
   'Yüklem "yaptı"dır; özne gizlidir (o). "Ne zaman?" sorusunun cevabı "dün akşam" zarf tümlecidir. "Kiminle?" sorusunun cevabı "eski arkadaşlarıyla" da birliktelik bildirdiği için zarf tümlecidir. "Nerede?" sorusunun cevabı "şehrin en kalabalık caddesinde" dolaylı tümleçtir. "Ne yaptı?" sorusunun cevabı "uzun bir yürüyüş" ise belirtisiz nesnedir; "yürüyüş" ile "yapmak" arasına "uzun bir" sözleri girdiği için bu söz birleşik fiil değil, nesnedir.',
   'A ve E şıkları, "-la/-le" ekli "arkadaşlarıyla" sözünü dolaylı tümleç sanan adayı yakalar. Dolaylı tümleç "-e, -de, -den" hâl eklerini alır; "ile" (birliktelik, araç) bildiren sözler zarf tümlecidir. D şıkkı ise "uzun bir yürüyüş" sözünü yüklemle birlikte düşünüp zarf tümleci sanan adayın tercihidir.',
   11, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tr-12 · #12 · Anlatım Bozuklukları
  ('6a5ade9e-4878-5056-9bb7-34dd0f58a18d'::uuid, 'Türkçe', 'Anlatım Bozuklukları', 'mock_exam', 2,
   'Aşağıdaki cümlelerin hangisinde gereksiz sözcük kullanımından kaynaklanan bir anlatım bozukluğu vardır?',
   '{"options":["Bu konuda sizinle aynı görüşteyim.","Toplantıya yaklaşık otuz kadar kişi katıldı.","Yazar, son romanında göç olgusunu işlemiş.","Proje tam zamanında tamamlandı.","Herkes sırasını sabırla bekliyordu."],"correctIndex":1}'::jsonb,
   'B''deki "yaklaşık" ve "kadar" sözcükleri aynı anlamı (kesin olmayan bir miktarı) bildirir; ikisinin birlikte kullanılması gereksizdir. Cümle "Toplantıya yaklaşık otuz kişi katıldı." ya da "Toplantıya otuz kadar kişi katıldı." biçiminde düzeltilmelidir. Diğer cümlelerde anlatım bozukluğu yoktur.',
   'D şıkkı (tam zamanında), "tam" sözcüğünün gereksiz olduğunu düşünen adayı yakalar. "Tam zamanında" ifadesi işin ne erken ne geç, belirlenen zamanda bittiğini vurgular; "tam" sözcüğü çıkarılırsa bu vurgu kaybolur. Gereksiz sözcük, çıkarıldığında anlam kaybı olmayan sözcüktür.',
   12, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tr-13 · #13 · Paragrafta Anlam ve Yapı
  ('3f1d1f96-e4d2-5e39-bc1f-fe534c3d4767'::uuid, 'Türkçe', 'Paragrafta Anlam ve Yapı', 'mock_exam', 1,
   'Hızlı okuma tekniklerinin bir rapor ya da haber metninde işe yaradığı söylenebilir; bu metinlerde amaç, bilgiyi en kısa sürede almaktır. Oysa bir öykü ya da şiir, okurdan bilgiden fazlasını ister. Sözcüğün sesi, cümlenin ritmi, iki satır arasındaki sessizlik ancak acele etmeyen bir okura görünür. Edebî metni hızla tüketen okur, olay örgüsünü öğrenmiş olabilir ama metnin asıl söylediğini kaçırır.

Bu parçada asıl anlatılmak istenen aşağıdakilerden hangisidir?',
   '{"options":["Edebî metinlerden gerçek anlamda yararlanmak için onları acele etmeden okumak gerekir.","Hızlı okuma teknikleri hiçbir metin türünde işe yaramaz.","Edebî metinler bilgi veren metinlerden daha değerlidir.","Okuma alışkanlığı küçük yaşlarda kazanılmalıdır.","Okurların çoğu şiiri anlamakta zorlanır."],"correctIndex":0}'::jsonb,
   'Parçada hızlı okumanın bilgi metinlerinde işe yaradığı kabul edilir, ancak edebî metinlerin ses, ritim ve sessizlik gibi ögelerinin yalnızca yavaş okuyan okura görüneceği vurgulanır. Son cümle de hızlı okuyanın metnin asıl söylediğini kaçıracağını belirterek bu düşünceyi pekiştirir. Ana düşünce A''dadır.',
   'B şıkkı, parçadaki hızlı okuma eleştirisini aşırı genelleyen adayı yakalar. Parça, hızlı okumanın rapor ve haber metinlerinde işe yaradığını açıkça kabul eder; yalnızca edebî metinler için uygun olmadığını söyler. "Hiçbir", "her zaman" gibi kesin ifadeler içeren seçenekler, parça bu kesinliği taşımıyorsa yanlıştır.',
   13, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tr-14 · #14 · Paragrafta Anlam ve Yapı
  ('7bac858d-e5c8-5664-81e8-0a34b39fc712'::uuid, 'Türkçe', 'Paragrafta Anlam ve Yapı', 'mock_exam', 2,
   'Bir şehrin hafızası yalnızca anıtlarında ve müzelerinde saklanmaz. Mahalle aralarındaki eski çeşmeler, yıllardır aynı köşede duran bir kitapçı, adını bir esnaftan alan bir sokak da bu hafızanın parçasıdır. Bu küçük yerler yıkıldığında resmî kayıtlarda hiçbir şey eksilmez; ----.

Bu parçada boş bırakılan yere aşağıdakilerden hangisi getirilmelidir?',
   '{"options":["bu nedenle büyük anıtların korunmasına öncelik verilmelidir","çünkü müzeler bir şehrin tarihini en doğru biçimde anlatan yerlerdir","ama o şehirde yaşayanlar kendi geçmişlerinden bir parçayı yitirir","yine de yeni yapılar şehre farklı bir canlılık kazandırır","bu yüzden eski sokak adlarının hiçbiri değiştirilmemelidir"],"correctIndex":2}'::jsonb,
   'Boşluktan önceki yargı "resmî kayıtlarda hiçbir şey eksilmez" biçimindedir ve noktalı virgülden sonra bu yargıyla karşıtlık kuran bir tamamlama beklenir. Parçanın ana düşüncesi küçük mekânların da şehir hafızasının parçası olduğudur. C seçeneği hem "ama" ile karşıtlığı kurar hem de kaybın asıl sahibini, şehirde yaşayanları gösterir.',
   'E şıkkı, parçadaki "adını bir esnaftan alan sokak" örneğine dayandığı için konuya uygun görünür. Ancak bu seçenek yalnızca sokak adlarına daralan bir öneri getirir ve boşluktan önceki "hiçbir şey eksilmez" yargısıyla karşıtlık kurmaz. Boşluk sorularında hem anlam akışına hem de bağlantı sözcüğünün (ama, çünkü, bu yüzden) gerektirdiği ilişkiye bakın.',
   14, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tr-15 · #15 · Paragrafta Anlam ve Yapı
  ('e0553e56-8f0f-5d7f-b877-0d02258b33ac'::uuid, 'Türkçe', 'Paragrafta Anlam ve Yapı', 'mock_exam', 2,
   '(I) Arıların tozlaşmadaki rolü, tarımsal üretimin sürdürülebilirliği açısından hayati önem taşır. (II) Dünyada yetiştirilen gıda bitkilerinin önemli bir kısmı, verimli ürün verebilmek için tozlaşmaya ihtiyaç duyar. (III) Son yıllarda arı kolonilerinde görülen ani kayıplar bu nedenle bilim insanlarını kaygılandırmaktadır. (IV) Kayıpların ardında tarım ilaçları, iklimdeki dengesizlikler ve parazitler gibi birden çok etkenin bulunduğu düşünülmektedir. (V) Arıların ürettiği bal ise içerdiği şekerler sayesinde uygun koşullarda çok uzun süre bozulmadan saklanabilir.

Bu parçadaki numaralanmış cümlelerden hangisi düşüncenin akışını bozmaktadır?',
   '{"options":["I","II","III","IV","V"],"correctIndex":4}'::jsonb,
   'Parça, arıların tozlaşmadaki önemini ve koloni kayıplarının bu yüzden yarattığı kaygıyı anlatmaktadır: I ve II önemi, III kaygıyı, IV kayıpların nedenlerini açıklar. V. cümle ise balın saklanma süresinden söz ederek konuyu tozlaşma ve koloni kayıplarından uzaklaştırır; akışı bozan cümledir.',
   'A şıkkı (I), giriş cümlesinin genel bir yargı olduğunu görüp onu "konudan bağımsız" sanan adayı yakalar. I. cümle parçanın konusunu (arıların tozlaşmadaki önemi) ortaya koyar. V. cümle arılarla ilgili olduğu için ilk bakışta uyumlu görünür; ancak tozlaşma ve kayıplar konusuyla ilgisi yoktur. Akışı bozan cümle çoğu zaman konunun "komşusu" olan bir başka konuya geçer.',
   15, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tr-16 · #16 · Paragrafta Anlam ve Yapı
  ('eee62dd9-f29e-5e5e-807b-14411f8f100d'::uuid, 'Türkçe', 'Paragrafta Anlam ve Yapı', 'mock_exam', 3,
   '(I) Uzun yıllar boyunca çocukların serbest oyunla geçirdiği zaman, verimli kullanılmayan bir zaman olarak görüldü. (II) Bu anlayışla büyüyen pek çok çocuğun günü, okul sonrası kurslar ve planlı etkinliklerle dolduruldu. (III) Ebeveynler de çocuklarına ne kadar çok etkinlik sunarlarsa onların geleceğine o kadar katkı sağladıklarını düşündü. (IV) Son yıllarda yapılan araştırmalar ise kuralları çocukların kendilerinin koyduğu serbest oyunun problem çözme becerisini belirgin biçimde geliştirdiğini gösteriyor. (V) Oyunda anlaşmazlıkları kendi aralarında çözen çocuklar, uzlaşmayı ve hayal kırıklığıyla baş etmeyi de böylece öğreniyor. (VI) Uzmanlar bu nedenle çocukların gününde, yetişkinlerin yönlendirmediği oyun zamanına da yer açılmasını öneriyor.

Bu parça iki paragrafa ayrılmak istense ikinci paragraf hangi cümleyle başlar?',
   '{"options":["II","III","IV","V","VI"],"correctIndex":2}'::jsonb,
   'I, II ve III. cümleler serbest oyunu "boşa geçen zaman" sayan eski anlayışı ve bu anlayışın sonuçlarını anlatır. IV. cümle "ise" bağlacıyla bu anlayışa karşı çıkan araştırma bulgularına geçer; V ve VI bu yeni görüşü açıklar ve öneriye bağlar. Bu nedenle ikinci paragraf IV. cümleyle başlar.',
   'B şıkkı (III), anlatımın çocuklardan ebeveynlere geçmesini konu değişikliği sanan adayı yakalar. III. cümle hâlâ aynı eski anlayışı, bu kez ebeveynlerin bakış açısından anlatır; düşünce değişmemiştir. Paragraf ayırma sorularında özne değişikliğine değil, savunulan düşüncenin değiştiği yere bakın.',
   16, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tr-17 · #17 · Paragrafta Anlam ve Yapı
  ('2c53a71f-4a41-5dd8-bcc5-9caeb4ea7b86'::uuid, 'Türkçe', 'Paragrafta Anlam ve Yapı', 'mock_exam', 1,
   'Kıyıya çekilmiş balıkçı tekneleri, sabahın soluk ışığında birbirine yaslanmış gibi duruyordu. Boyaları yer yer dökülmüş gövdelerde tuzun bıraktığı beyaz izler seçiliyordu. Martıların çığlıkları, iskelenin tahtalarına vuran dalgaların hışırtısına karışıyordu. Havada ağlarla birlikte kuruyan yosunların keskin kokusu vardı.

Bu parçada ağır basan anlatım biçimi aşağıdakilerden hangisidir?',
   '{"options":["Öyküleme","Tartışma","Betimleme","Açıklama","Karşılaştırma"],"correctIndex":2}'::jsonb,
   'Parçada teknelerin görünüşü (görme), martı ve dalga sesleri (işitme) ve yosun kokusu (koklama) gibi duyulara seslenen ayrıntılarla bir kıyı manzarasının sözcüklerle resmi çizilmiştir. Olay örgüsü yoktur; amaç bir yeri okurun gözünde canlandırmaktır. Bu nedenle ağır basan anlatım biçimi betimlemedir.',
   'A şıkkı (öyküleme), cümlelerin geçmiş zamanla ("duruyordu", "karışıyordu") kurulmasından dolayı seçilir. Öykülemede zaman içinde ilerleyen bir olay ve olayı yaşayan kişiler bulunur; bu parçada ise yalnızca bir anın görüntüsü, sesi ve kokusu verilmiştir. Zaman ekine değil, metinde olay olup olmadığına bakın.',
   17, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tr-18 · #18 · Paragrafta Anlam ve Yapı
  ('a8dbd663-09ae-52f7-955a-724979ad2a37'::uuid, 'Türkçe', 'Paragrafta Anlam ve Yapı', 'mock_exam', 2,
   'İyi bir çevirmen yalnızca iki dili iyi bilen kişi değildir. Bir şiiri çevirirken sözcüklerin karşılığını bulmak işin en kolay kısmıdır; asıl güçlük, şiirin ritmini ve çağrışımlarını başka bir dilde yeniden kurmaktır. Bu yüzden bazı çevirmenler bir dizenin anlamından biraz ödün vererek sesini korumayı seçer. Okur çoğu zaman bu tercihlerin farkına bile varmaz; ama çeviri bir şiiri sevip sevmemesini belirleyen de çoğunlukla bu görünmez kararlardır.

Bu parçadan aşağıdakilerin hangisine ulaşılamaz?',
   '{"options":["Şiir çevirisi, sözcüklerin karşılığını bulmaktan fazlasını gerektirir.","Çevirmenler zaman zaman anlamdan ödün vermeyi tercih edebilir.","Çevirmenin tercihleri, okurun çeviri şiiri beğenmesinde etkilidir.","Şiir çevirisinde en doğru yöntem, dizeleri sözcük sözcük aktarmaktır.","İki dili iyi bilmek, iyi bir çevirmen olmak için tek başına yeterli değildir."],"correctIndex":3}'::jsonb,
   'Parçada sözcüklerin karşılığını bulmanın işin en kolay kısmı olduğu, asıl güçlüğün ritim ve çağrışımları yeniden kurmak olduğu söylenir; bazı çevirmenlerin sesi korumak için anlamdan ödün verdiği belirtilir. Bu yargılar sözcük sözcük çevirinin en doğru yöntem olduğu düşüncesiyle çelişir. Diğer seçeneklerin tamamı parçada doğrudan ya da dolaylı olarak yer alır.',
   'C şıkkı, parçadaki "Okur çoğu zaman bu tercihlerin farkına bile varmaz" cümlesine takılan adayı yakalar: Aday, okurun fark etmediği bir şeyin beğenisini etkileyemeyeceğini düşünür. Ancak parçanın son cümlesi bu tercihlerin, fark edilmese de okurun şiiri sevip sevmemesini belirlediğini açıkça söyler.',
   18, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tr-19 · #19 · Paragrafta Anlam ve Yapı
  ('bd4a07c7-d7a5-59b8-9b58-3bfee5f28d47'::uuid, 'Türkçe', 'Paragrafta Anlam ve Yapı', 'mock_exam', 3,
   'I. Bu yüzden kentler, özellikle geceleri çevrelerindeki kırsal alanlardan birkaç derece daha sıcak kalır.
II. Büyük kentlerdeki beton ve asfalt yüzeyler, gün boyunca güneş ışığını emerek ısıyı depolar.
III. Bilim insanları bu olaya "kentsel ısı adası" adını vermektedir.
IV. Akşam olduğunda bu yüzeyler, depoladıkları ısıyı yavaş yavaş havaya bırakır.
V. Kent içindeki parklar ve ağaçlık alanlar ise bu etkiyi azaltmanın en etkili yollarından biri olarak görülmektedir.

Numaralanmış cümlelerle anlamlı bir paragraf oluşturulduğunda baştan üçüncü cümle hangisi olur?',
   '{"options":["I","II","III","IV","V"],"correctIndex":0}'::jsonb,
   'Paragraf, olayın nedenini anlatan II. cümleyle başlar (yüzeyler ısıyı depolar). IV. cümle bu yüzeylerin akşam ısıyı bıraktığını söyler. I. cümle "Bu yüzden" ve "özellikle geceleri" ifadeleriyle IV''ün sonucunu bildirir. III. cümle bu olayı adlandırır, V. cümle "ise" bağlacıyla çözüme geçer. Sıralama II-IV-I-III-V''dir ve üçüncü cümle I''dir.',
   'C şıkkı (III), olayın adını hemen ikinci ya da üçüncü sıraya koyan adayı yakalar. Ancak III. cümledeki "bu olay" ifadesi, adlandırılan olayın (kentlerin daha sıcak kalması) önceden anlatılmış olmasını gerektirir. I. cümledeki "özellikle geceleri" ifadesi de I''in, akşam ısının bırakıldığını söyleyen IV''ten sonra gelmesi gerektiğini gösterir.',
   19, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tr-20 · #20 · Paragrafta Anlam ve Yapı
  ('cfcf37c4-d966-5912-9639-7b7315a9de3f'::uuid, 'Türkçe', 'Paragrafta Anlam ve Yapı', 'mock_exam', 1,
   'Uyku sırasında beyin, gün içinde edinilen bilgileri ayıklar ve önemli olanları kalıcı belleğe aktarır. Yetersiz uyuyan öğrencilerin yeni öğrendiklerini daha çabuk unutmasının bir nedeni de budur. Sınavdan önceki gece sabaha kadar çalışmak bu yüzden beklenenin tersine sonuç verebilir.

Bu parçanın konusu aşağıdakilerden hangisidir?',
   '{"options":["Sınav kaygısının nedenleri","Beynin gelişim evreleri","Uykunun öğrenme üzerindeki etkisi","Etkili not tutma yöntemleri","Öğrencilerin günlük çalışma süreleri"],"correctIndex":2}'::jsonb,
   'Parçanın her cümlesi uykunun öğrenilen bilgilerin kalıcılığına etkisini anlatır: Uykuda bilgiler kalıcı belleğe aktarılır, yetersiz uyku unutmayı hızlandırır, bu yüzden sabaha kadar çalışmak zararlı olabilir. Parçanın konusu uykunun öğrenme üzerindeki etkisidir.',
   'A şıkkı (sınav kaygısı), parçanın son cümlesinde "sınav" sözcüğünün geçmesinden dolayı seçilir. Ancak sınav, parçada yalnızca uykunun öğrenmeye etkisini somutlaştıran bir örnektir; kaygıdan hiç söz edilmez. Konu sorularında tüm cümleleri kapsayan seçeneği seçin, tek bir cümlede geçen sözcüğe yönelmeyin.',
   20, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tr-21 · #21 · Paragrafta Anlam ve Yapı
  ('d52625e1-9cb7-583d-9db1-6c7bdef49ccc'::uuid, 'Türkçe', 'Paragrafta Anlam ve Yapı', 'mock_exam', 2,
   'Yazarın son romanı, bir Ege kasabasında geçen üç kuşağın hikâyesini anlatıyor. Roman, büyükannenin günlüğünden alınmış bölümlerle torunun bugünkü anlatımını iç içe geçiriyor. Yazar, kasabanın sokaklarını ve mutfak kokularını öyle ayrıntılı işliyor ki okur kendini o evin avlusunda buluyor. Dil sade, cümleler kısa; ama bu sadelik, anlatılanların ağırlığını hiç hafifletmiyor.

Bu parçada romanla ilgili aşağıdakilerin hangisine değinilmemiştir?',
   '{"options":["Olayların geçtiği yere","Anlatımın nasıl kurulduğuna","Betimlemelerin etkisine","Okurlardan gördüğü ilgiye","Dil ve üslup özelliklerine"],"correctIndex":3}'::jsonb,
   'Parçada romanın bir Ege kasabasında geçtiği (A), günlük bölümleriyle bugünkü anlatımın iç içe geçtiği (B), ayrıntılı betimlemelerin okuru avluya taşıdığı (C) ve dilin sade, cümlelerin kısa olduğu (E) belirtilmiştir. Romanın okurlardan ne kadar ilgi gördüğüne, satış ya da baskı sayısına ise değinilmemiştir.',
   'C şıkkı, parçada "betimleme" sözcüğü geçmediği için değinilmemiş sanılır. Oysa "sokakları ve mutfak kokularını ayrıntılı işlemesi" ve okurun "kendini avluda bulması" betimlemelerin etkisini anlatır. B şıkkında da "anlatım tekniği" sözü geçmese de iç içe geçen anlatım açıkça tarif edilmiştir.',
   21, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tr-22 · #22 · Paragrafta Anlam ve Yapı
  ('2948a70d-09e7-5917-8e7a-5679ff06f2d3'::uuid, 'Türkçe', 'Paragrafta Anlam ve Yapı', 'mock_exam', 2,
   'Gittiğimiz her yerde önce fotoğraf çekiyor, sonra o anı yaşamaya çalışıyoruz. Bir konserde sahneye değil telefon ekranına bakan kalabalıklar, gün batımını izlemek yerine onu kaydetmekle uğraşan gezginler artık hiç şaşırtıcı değil. Paylaşmak için yaşadığımız anlar çoğaldıkça yaşadığımız için paylaştığımız anlar azalıyor. Belki de bazı manzaraları yalnızca kendimize saklamayı yeniden öğrenmeliyiz.

Bu parçada yazarın, anları kaydetme alışkanlığına karşı tutumu aşağıdakilerden hangisidir?',
   '{"options":["Bu alışkanlığı bir ihtiyaç olarak görüp desteklemektedir.","Bu alışkanlığı teknolojinin doğal bir sonucu sayıp önemsememektedir.","Bu alışkanlığın anı yaşamayı engellediğini düşünerek eleştirmektedir.","Bu alışkanlığı alay konusu yaparak küçümsemektedir.","Bu alışkanlığın değişemeyeceğine inandığı için umutsuzdur."],"correctIndex":2}'::jsonb,
   'Yazar, önce fotoğraf çekip sonra anı yaşamaya çalıştığımızı, paylaşmak için yaşanan anların arttığını söyleyerek bu alışkanlığın anı yaşamanın önüne geçtiğini vurgular. Son cümlede de bir değişiklik önerir. Bu, eleştirel bir tutumdur.',
   'E şıkkı, "artık hiç şaşırtıcı değil" ifadesini kabulleniş olarak okuyan adayı yakalar. Ancak yazar son cümlede "yeniden öğrenmeliyiz" diyerek değişimin mümkün olduğuna inandığını gösterir; bu umutsuzluk değildir. D şıkkı ise eleştiriyi alaycılıkla karıştırır; parçada iğneleyici ya da küçümseyici bir dil yoktur.',
   22, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tr-23 · #23 · Paragrafta Anlam ve Yapı
  ('eb4f9773-2024-582d-b531-a9c63685ffa3'::uuid, 'Türkçe', 'Paragrafta Anlam ve Yapı', 'mock_exam', 3,
   'Bir alanda ustalaşmak, sanıldığı gibi yalnızca yetenekle olmaz. Ünlü bir müzisyenin şu sözü bunu çok iyi anlatır: "Bir gün çalışmazsam ben fark ederim, iki gün çalışmazsam eleştirmenler, üç gün çalışmazsam dinleyiciler fark eder." Yeteneğine güvenip çalışmayı bırakan biri, başlangıçta önde olsa da zamanla her gün düzenli çalışan ama daha az yetenekli birinin gerisine düşer.

Bu parçada düşünceyi geliştirme yollarından hangilerine başvurulmuştur?',
   '{"options":["Tanımlama – örnekleme","Benzetme – sayısal verilerden yararlanma","Örnekleme – benzetme","Tanık gösterme – karşılaştırma","Tanımlama – sayısal verilerden yararlanma"],"correctIndex":3}'::jsonb,
   'Yazar, düşüncesini desteklemek için bir müzisyenin sözüne başvurmuştur; bir başkasının görüşünü kanıt olarak kullanmak tanık göstermedir. Son cümlede yeteneğine güvenip çalışmayan kişi ile az yetenekli ama düzenli çalışan kişi karşılaştırılmıştır. Parçada tanımlama, benzetme veya sayısal veri yoktur.',
   'A şıkkı ile C şıkkı, müzisyenin sözünü bir örnek olay sanan adayı yakalar. Örneklemede düşünceyi somutlaştıran bir olay ya da durum anlatılır; burada ise bir kişinin sözü aktarılarak görüşüne başvurulmuştur, bu tanık göstermedir. B şıkkı ile E şıkkındaki "sayısal veri" ise sözdeki "bir gün, iki gün, üç gün" ifadelerine takılan adayın tercihidir; bu ifadeler istatistik değildir.',
   23, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tr-24 · #24 · Paragrafta Anlam ve Yapı
  ('b47ac551-0d13-5bcc-8241-3f0fb4bfc7dd'::uuid, 'Türkçe', 'Paragrafta Anlam ve Yapı', 'mock_exam', 2,
   'Kentlerde boş arsalarda ya da apartman çatılarında kurulan topluluk bahçeleri son yıllarda pek çok ülkede yaygınlaşıyor. Bu bahçelerin ürettiği sebze miktarı, bir kentin ihtiyacı düşünüldüğünde oldukça sınırlıdır; dolayısıyla onları gıda sorununa çözüm olarak sunmak gerçekçi değildir. Asıl değerleri başka yerde yatar: Aynı apartmanda yıllarca selamlaşmadan yaşayan komşular bir domates fidesinin başında konuşmaya başlar. Çocuklar, marketteki sebzenin topraktan geldiğini ilk kez burada görür. Yani bu bahçelerde yetişen en önemli ürün, belki de sebzeden çok, kentte giderek azalan ilişkilerdir.

Bu parçada asıl anlatılmak istenen aşağıdakilerden hangisidir?',
   '{"options":["Topluluk bahçeleri, kentlerin gıda ihtiyacını karşılamada etkili bir çözümdür.","Çocuklara doğa bilinci küçük yaşta kazandırılmalıdır.","Apartman çatıları, kentte tarım için en uygun alanlardır.","Topluluk bahçelerinin asıl katkısı, kentte zayıflayan insan ilişkilerini güçlendirmesidir.","Kentlerdeki boş arsalar yeşil alana dönüştürülmelidir."],"correctIndex":3}'::jsonb,
   'Yazar, topluluk bahçelerinin gıda sorununa çözüm olamayacağını kabul eder ve "Asıl değerleri başka yerde yatar" diyerek asıl düşünceye geçer: Bu bahçeler komşuları konuşturur, kentte azalan ilişkileri yeniden kurar. Son cümle de "en önemli ürün" olarak ilişkileri gösterir. Ana düşünce D''dedir.',
   'B şıkkı, parçadaki çocuklarla ilgili cümleyi öne çıkaran adayı yakalar. Bu cümle ana düşünceyi destekleyen bir yardımcı düşüncedir; parça çocukların eğitimini değil, bahçelerin kent yaşamındaki ilişkilere katkısını anlatır. A şıkkı ise parçada açıkça reddedilen bir yargıdır.',
   24, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tr-25 · #25 · Paragrafta Anlam ve Yapı
  ('e94fca70-3e8d-523c-aec4-1a47337c68fc'::uuid, 'Türkçe', 'Paragrafta Anlam ve Yapı', 'mock_exam', 2,
   'Kentlerde boş arsalarda ya da apartman çatılarında kurulan topluluk bahçeleri son yıllarda pek çok ülkede yaygınlaşıyor. Bu bahçelerin ürettiği sebze miktarı, bir kentin ihtiyacı düşünüldüğünde oldukça sınırlıdır; dolayısıyla onları gıda sorununa çözüm olarak sunmak gerçekçi değildir. Asıl değerleri başka yerde yatar: Aynı apartmanda yıllarca selamlaşmadan yaşayan komşular bir domates fidesinin başında konuşmaya başlar. Çocuklar, marketteki sebzenin topraktan geldiğini ilk kez burada görür. Yani bu bahçelerde yetişen en önemli ürün, belki de sebzeden çok, kentte giderek azalan ilişkilerdir.

Bu parçaya göre topluluk bahçeleriyle ilgili aşağıdakilerden hangisi söylenemez?',
   '{"options":["Komşuluk ilişkilerinin canlanmasına katkı sağlar.","Ürettiği sebzeyle kentin gıda ihtiyacının önemli bir bölümünü karşılar.","Çocukların besinlerin kaynağını tanımasına yardımcı olur.","Farklı ülkelerde giderek yaygınlaşmaktadır.","Apartman çatısı gibi alışılmadık alanlarda da kurulabilir."],"correctIndex":1}'::jsonb,
   'Parçada bahçelerin ürettiği sebzenin kentin ihtiyacına göre "oldukça sınırlı" olduğu ve bu bahçeleri gıda sorununa çözüm olarak sunmanın gerçekçi olmadığı açıkça belirtilir; bu yüzden B söylenemez. Komşuların konuşmaya başlaması (A), çocukların sebzenin kaynağını görmesi (C), pek çok ülkede yaygınlaşma (D) ve çatılarda kurulma (E) parçada yer alır.',
   'E şıkkı, "alışılmadık" sözcüğü parçada geçmediği için söylenemez sanılır. Parça bahçelerin "apartman çatılarında" kurulduğunu söyler; çatının alışılmadık bir tarım alanı olduğu bu bilgiden çıkarılabilir. Söylenemez sorularında, parçayla açıkça ÇELİŞEN seçeneği arayın; parçadaki sözcüğü birebir içermeyen her seçenek yanlış değildir.',
   25, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tr-26 · #26 · Paragrafta Anlam ve Yapı
  ('4b6c8dbc-6abb-5304-aac6-1222840da428'::uuid, 'Türkçe', 'Paragrafta Anlam ve Yapı', 'mock_exam', 1,
   'Aşağıdakilerden hangisi bir paragrafın giriş cümlesi olabilir?',
   '{"options":["Bu nedenle her dilde başka dillere çevrilmesi zor sözcükler bulunur.","Bunun yanı sıra deyimler de bir toplumun yaşayışından izler taşır.","Ancak bu durum, dilin zamanla değişmesine engel olmaz.","Dil, bir toplumun dünyayı algılama biçimini de yansıtır.","Üstelik bu sözcüklerin çoğu gündelik yaşamla ilgilidir."],"correctIndex":3}'::jsonb,
   'Giriş cümlesi, kendinden önce bir cümle bulunmasını gerektirmeyen, konuyu genel bir yargıyla ortaya koyan cümledir. D seçeneği bağımsız ve genel bir yargıdır. A''daki "Bu nedenle", B''deki "Bunun yanı sıra", C''deki "Ancak bu durum" ve E''deki "Üstelik bu sözcükler" ifadeleri, önceden söylenmiş bir düşünceye bağlandıkları için giriş cümlesi olamaz.',
   'B şıkkı, deyimlerle ilgili genel bir yargı içerdiği için giriş cümlesi gibi görünür. Ancak "Bunun yanı sıra" bağlantı ifadesi, daha önce söylenmiş bir düşünceye ek yapıldığını gösterir. Giriş cümlesi sorularında önce bağlaç ve gönderim sözcükleriyle (bu, bunun, ancak, üstelik) başlayan seçenekleri eleyin.',
   26, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tr-27 · #27 · Sözel Mantık ve Muhakeme
  ('024fb7f3-8107-5c78-a4b8-065f95007b38'::uuid, 'Türkçe', 'Sözel Mantık ve Muhakeme', 'mock_exam', 2,
   'Ali, Berk, Cem, Deniz ve Emre''nin katıldığı bir koşuda ilk beş sırayı bu beş kişi almıştır ve hiçbir sırada eşitlik olmamıştır. Sıralamayla ilgili şunlar bilinmektedir:

- Cem üçüncü olmuştur.
- Deniz, Emre''nin hemen arkasından gelmiştir.
- Ali, Berk''ten önce gelmiştir.
- Berk sonuncu olmamıştır.

Buna göre koşuda ikinci olan kimdir?',
   '{"options":["Berk","Ali","Deniz","Emre","Cem"],"correctIndex":0}'::jsonb,
   'Cem üçüncü olduğu için Emre ve Deniz ardışık olarak ya 1-2. ya da 4-5. sıradadır. Emre-Deniz 1-2. sırada olursa Ali ve Berk 4-5. sıraya kalır; Ali Berk''ten önce geleceği için Berk beşinci, yani sonuncu olur ki bu mümkün değildir. Bu yüzden Emre dördüncü, Deniz beşinci; Ali birinci, Berk ikincidir.',
   'B şıkkı (Ali), "Ali, Berk''ten önce" bilgisinden Ali''nin hemen önde, ikinci sırada olacağını düşünen adayı yakalar. Ancak Emre-Deniz ikilisi 4-5. sıraya yerleşince 1. ve 2. sırada yalnızca Ali ve Berk kalır; Ali Berk''ten önce geldiği için birinci olur, Berk ikincidir.',
   27, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tr-28 · #28 · Sözel Mantık ve Muhakeme
  ('b30a8664-9cb5-57ac-8dd3-308b2ae96112'::uuid, 'Türkçe', 'Sözel Mantık ve Muhakeme', 'mock_exam', 2,
   'Bir yayınevi pazartesiden cumaya kadar her gün yalnızca bir kitap tanıtacaktır. Tanıtılacak kitaplar roman, şiir, deneme, öykü ve tiyatro türündedir ve her kitap yalnızca bir kez tanıtılacaktır. Tanıtım takvimiyle ilgili şunlar bilinmektedir:

- Şiir kitabı, roman kitabından daha önceki bir günde tanıtılacaktır.
- Deneme kitabı çarşamba günü tanıtılacaktır.
- Öykü ve tiyatro kitapları ardışık iki günde tanıtılacaktır.
- Roman kitabı cuma günü tanıtılmayacaktır.

Buna göre salı günü hangi tür kitap tanıtılacaktır?',
   '{"options":["Şiir","Roman","Deneme","Öykü","Tiyatro"],"correctIndex":1}'::jsonb,
   'Deneme çarşamba günü tanıtıldığı için öykü ve tiyatro ya pazartesi-salı ya da perşembe-cuma günlerindedir. Pazartesi-salı olursa şiir ve roman perşembe-cumaya kalır; şiir romandan önce olacağı için roman cuma günü tanıtılır ki bu yasaktır. Öyleyse öykü ve tiyatro perşembe-cumadadır; şiir pazartesi, roman salı günü tanıtılır.',
   'A şıkkı (şiir), "Şiir romandan önce" koşulunu görüp şiiri doğrudan salıya yerleştiren adayı yakalar. Koşullar birlikte uygulandığında öykü-tiyatro ikilisi perşembe-cumaya gider ve pazartesi-salı şiir ve romana kalır; şiir önce geldiği için pazartesi, roman salıdır.',
   28, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tr-29 · #29 · Sözel Mantık ve Muhakeme
  ('0c865c8c-59ab-5698-aa05-b54a8823ec53'::uuid, 'Türkçe', 'Sözel Mantık ve Muhakeme', 'mock_exam', 3,
   'Bir yayınevi pazartesiden cumaya kadar her gün yalnızca bir kitap tanıtacaktır. Tanıtılacak kitaplar roman, şiir, deneme, öykü ve tiyatro türündedir ve her kitap yalnızca bir kez tanıtılacaktır. Tanıtım takvimiyle ilgili şunlar bilinmektedir:

- Şiir kitabı, roman kitabından daha önceki bir günde tanıtılacaktır.
- Deneme kitabı çarşamba günü tanıtılacaktır.
- Öykü ve tiyatro kitapları ardışık iki günde tanıtılacaktır.
- Roman kitabı cuma günü tanıtılmayacaktır.

Öykü kitabının tiyatro kitabından önce tanıtılacağı bilinirse aşağıdakilerden hangisi kesinlikle doğru olur?',
   '{"options":["Şiir kitabı salı günü tanıtılır.","Öykü kitabı cuma günü tanıtılır.","Roman kitabı pazartesi günü tanıtılır.","Tiyatro kitabı cuma günü tanıtılır.","Deneme kitabı perşembe günü tanıtılır."],"correctIndex":3}'::jsonb,
   'Koşullardan tek düzen çıkar: pazartesi şiir, salı roman, çarşamba deneme; perşembe ve cuma öykü ile tiyatro. Öykü tiyatrodan önce tanıtılacaksa öykü perşembe, tiyatro cuma günü tanıtılır. Kesinlikle doğru olan D''dir; A, B, C ve E bu düzenle çelişir.',
   'B şıkkı, öykü-tiyatro ikilisinin perşembe-cumada olduğunu bulup sıralarını ters yerleştiren adayı yakalar. Yeni bilgi "öykü tiyatrodan önce" olduğu için ikilinin ilki olan perşembe öyküye, cuma tiyatroya kalır. Ek bilgi verilen sorularda önce temel düzeni kurun, sonra yeni bilgiyi uygulayın.',
   29, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tr-30 · #30 · Sözel Mantık ve Muhakeme
  ('e9159120-2a83-51b9-b131-ebc059cb8c0c'::uuid, 'Türkçe', 'Sözel Mantık ve Muhakeme', 'mock_exam', 3,
   'Bir yayınevi pazartesiden cumaya kadar her gün yalnızca bir kitap tanıtacaktır. Tanıtılacak kitaplar roman, şiir, deneme, öykü ve tiyatro türündedir ve her kitap yalnızca bir kez tanıtılacaktır. Tanıtım takvimiyle ilgili şunlar bilinmektedir:

- Şiir kitabı, roman kitabından daha önceki bir günde tanıtılacaktır.
- Deneme kitabı çarşamba günü tanıtılacaktır.
- Öykü ve tiyatro kitapları ardışık iki günde tanıtılacaktır.
- Roman kitabı cuma günü tanıtılmayacaktır.

Romanın cuma günü tanıtılmayacağı koşulu kaldırılırsa aşağıdakilerden hangisi kesinlikle yanlış olur?',
   '{"options":["Roman kitabı pazartesi günü tanıtılır.","Şiir kitabı perşembe günü tanıtılır.","Roman kitabı cuma günü tanıtılır.","Öykü kitabı pazartesi günü tanıtılır.","Tiyatro kitabı salı günü tanıtılır."],"correctIndex":0}'::jsonb,
   'Koşul kaldırılınca iki düzen mümkün olur: (1) Öykü-tiyatro pazartesi-salı, deneme çarşamba, şiir perşembe, roman cuma; (2) şiir pazartesi, roman salı, deneme çarşamba, öykü-tiyatro perşembe-cuma. Birinci düzende B, C, D ve E gerçekleşebilir. Roman ise hiçbir düzende pazartesi tanıtılamaz, çünkü şiir romandan önce tanıtılmak zorundadır ve pazartesiden önce gün yoktur.',
   'C şıkkı, kaldırılan koşulu hâlâ geçerliymiş gibi uygulayan adayı yakalar: "Roman cuma tanıtılmaz" bilgisi artık yoktur ve birinci düzende roman cuma günü tanıtılır. Koşul değişikliği sorularında kaldırılan bilgiyi tamamen unutun ve tüm olası düzenleri yeniden kurun.',
   30, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-mat-01 · #31 · Temel Kavramlar ve Sayı Basamakları · cevap hesaplandı
  ('915b5af6-8974-5522-a4ec-d650a8c57397'::uuid, 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'mock_exam', 1,
   '$a$, $b$ ve $c$ ardışık pozitif tek sayılardır ve $a < b < c$''dir.

$a + b + c = 57$ olduğuna göre $a \cdot c$ çarpımı kaçtır?',
   '{"options":["323","345","357","361","399"],"correctIndex":2}'::jsonb,
   'Ardışık tek sayılar ikişer artar: $a = b - 2$ ve $c = b + 2$. Toplam $3b = 57$ olduğundan $b = 19$, $a = 17$ ve $c = 21$ bulunur. İstenen çarpım $17 \cdot 21 = 357$''dir.',
   'D şıkkı (361), ortanca sayının karesini ($19^2$) hesaplayıp $a \cdot c$ ile karıştıran adayı yakalar. $a \cdot c = (b-2)(b+2) = b^2 - 4$ olduğundan sonuç $361 - 4 = 357$''dir. A şıkkı (323) ise ardışık sayıları birer artırarak alan adayın $17 \cdot 19$ işlemidir.',
   31, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-mat-02 · #32 · Temel Kavramlar ve Sayı Basamakları · cevap hesaplandı
  ('0ad375cc-6143-5e86-bf3c-d8cfe7d81dfe'::uuid, 'Matematik & Geometri', 'Temel Kavramlar ve Sayı Basamakları', 'mock_exam', 2,
   'İki basamaklı $AB$ sayısı, rakamlarının yerleri değiştirilerek elde edilen $BA$ sayısından 27 fazladır.

$A + B = 11$ olduğuna göre $AB$ sayısı kaçtır?',
   '{"options":["47","74","83","85","92"],"correctIndex":1}'::jsonb,
   '$AB - BA = (10A + B) - (10B + A) = 9(A - B) = 27$ olduğundan $A - B = 3$''tür. $A + B = 11$ ile birlikte çözülürse $A = 7$ ve $B = 4$ bulunur. Buna göre $AB = 74$''tür.',
   'A şıkkı (47), rakamları doğru bulup sayıyı ters yazan, yani $BA$''yı işaretleyen adayı yakalar. Soru, büyük olan $AB$ sayısını istemektedir; $AB$, $BA$''dan 27 fazla olduğu için onlar basamağındaki rakam daha büyük olmalıdır.',
   32, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-mat-03 · #33 · Bölme-Bölünebilme ve EBOB-EKOK · cevap hesaplandı
  ('f8c16990-9360-586d-a75d-8afb94907185'::uuid, 'Matematik & Geometri', 'Bölme-Bölünebilme ve EBOB-EKOK', 'mock_exam', 2,
   'Dört basamaklı $3a5b$ sayısı hem 4 hem de 9 ile tam bölünebilmektedir.

Buna göre $a$''nın alabileceği değerlerin toplamı kaçtır?',
   '{"options":["4","8","12","13","17"],"correctIndex":2}'::jsonb,
   '4 ile bölünebilme için son iki basamak olan $5b$ sayısı 4''e bölünmelidir: $52$ ve $56$ olduğundan $b = 2$ veya $b = 6$''dır. 9 ile bölünebilme için rakamlar toplamı $8 + a + b$ dokuzun katı olmalıdır. $b = 2$ iken $a + 10 = 18$ ve $a = 8$; $b = 6$ iken $a + 14 = 18$ ve $a = 4$ bulunur. $a$''nın alabileceği değerlerin toplamı $8 + 4 = 12$''dir.',
   'A şıkkı (4) ve B şıkkı (8), $b$''nin yalnızca bir değerini bulup diğerini gözden kaçıran adayı yakalar. 4 ile bölünebilmede son iki basamağın 4''e bölünmesi gerekir ve $5b$ için iki uygun değer ($52$, $56$) vardır; her biri ayrı bir $a$ değeri verir.',
   33, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-mat-04 · #34 · Bölme-Bölünebilme ve EBOB-EKOK · cevap hesaplandı
  ('a2c053dd-5573-5332-bd61-6f08ab2fa40d'::uuid, 'Matematik & Geometri', 'Bölme-Bölünebilme ve EBOB-EKOK', 'mock_exam', 2,
   'Bir bahçıvan elindeki fidanları 6''şarlı, 8''erli veya 10''arlı gruplara ayırdığında her seferinde 3 fidan artmaktadır.

Fidan sayısı 200''den az olduğuna göre bahçıvanın en fazla kaç fidanı vardır?',
   '{"options":["63","117","120","123","183"],"correctIndex":3}'::jsonb,
   'Fidan sayısı $x$ ise $x - 3$ sayısı 6, 8 ve 10''un ortak katıdır. $\mathrm{EKOK}(6, 8, 10) = 120$ olduğundan $x - 3 = 120k$ ve $x = 120k + 3$''tür. 200''den küçük en büyük değer $k = 1$ için $123$''tür.',
   'E şıkkı (183), 8''li gruplamayı gözden kaçırıp yalnızca $\mathrm{EKOK}(6, 10) = 30$ ile çalışan adayı yakalar: $30 \cdot 6 + 3 = 183$, ancak 183 sayısı 8''e bölündüğünde kalan 7''dir. C şıkkı (120) ise artan 3 fidanı eklemeyi unutan adayın cevabıdır.',
   34, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-mat-05 · #35 · Rasyonel ve Ondalık Sayılar · cevap hesaplandı
  ('65708b25-8db9-5021-86f5-4f8e2b2f11dc'::uuid, 'Matematik & Geometri', 'Rasyonel ve Ondalık Sayılar', 'mock_exam', 1,
   '$$\frac{0{,}36}{0{,}12} + \frac{0{,}5}{0{,}05}$$
işleminin sonucu kaçtır?',
   '{"options":["4","13","21","31","40"],"correctIndex":1}'::jsonb,
   'Ondalık sayıların bölümünde pay ve payda aynı sayıyla çarpılarak virgülden kurtulunur: $\frac{0{,}36}{0{,}12} = \frac{36}{12} = 3$ ve $\frac{0{,}5}{0{,}05} = \frac{50}{5} = 10$''dur. Toplam $3 + 10 = 13$ bulunur.',
   'A şıkkı (4), ikinci kesirde basamak sayısını eşitlemeden $\frac{5}{5} = 1$ alan adayı yakalar. $0{,}5$ ile $0{,}05$''in virgülden sonraki basamak sayıları farklıdır; ikisi de 100 ile çarpılınca $\frac{50}{5} = 10$ olur.',
   35, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-mat-06 · #36 · Basit Eşitsizlikler ve Mutlak Değer · cevap hesaplandı
  ('20e46490-5d0e-51bd-9eca-7c84c6b1e64e'::uuid, 'Matematik & Geometri', 'Basit Eşitsizlikler ve Mutlak Değer', 'mock_exam', 1,
   '$|x - 3| \le 5$ eşitsizliğini sağlayan kaç farklı $x$ tam sayısı vardır?',
   '{"options":["5","8","9","10","11"],"correctIndex":4}'::jsonb,
   '$|x - 3| \le 5$ eşitsizliği $-5 \le x - 3 \le 5$ demektir; her tarafa 3 eklenince $-2 \le x \le 8$ bulunur. Bu aralıktaki tam sayılar $-2, -1, 0, \ldots, 8$ olup sayısı $8 - (-2) + 1 = 11$''dir.',
   'C şıkkı (9), eşitsizliği "küçük eşit" yerine "küçük" gibi okuyup uç değerleri ($-2$ ve $8$) saymayan adayı yakalar. D şıkkı (10) ise aralıktaki tam sayıları $8 - (-2)$ ile bulup $+1$''i unutan adayın cevabıdır.',
   36, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-mat-07 · #37 · Üslü ve Köklü İfadeler · cevap hesaplandı
  ('afafb6ab-5250-5008-8b32-3ad6004f1587'::uuid, 'Matematik & Geometri', 'Üslü ve Köklü İfadeler', 'mock_exam', 2,
   '$4^{x} = 32$ olduğuna göre $8^{x - 1}$ ifadesinin değeri kaçtır?',
   '{"options":["$4\\sqrt{2}$","$8$","$16\\sqrt{2}$","$32$","$64$"],"correctIndex":2}'::jsonb,
   'Her iki tarafı 2''nin kuvveti olarak yazalım: $2^{2x} = 2^{5}$ olduğundan $x = \frac{5}{2}$''dir. Buna göre $8^{x-1} = 8^{\frac{3}{2}} = 2^{\frac{9}{2}} = 2^{4} \cdot 2^{\frac{1}{2}} = 16\sqrt{2}$ bulunur.',
   'E şıkkı (64), $4^{x} = 32$ denkleminde $x$''in tam sayı olması gerektiğini sanıp en yakın değer olarak $x = 3$ alan adayı yakalar: $8^{2} = 64$. Oysa $32$, $4$''ün tam kuvveti değildir; tabanlar 2''ye çevrilince $x = \frac{5}{2}$ bulunur.',
   37, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-mat-08 · #38 · Üslü ve Köklü İfadeler · cevap hesaplandı
  ('d4baf9e8-4ce2-5e5a-b852-b5e9f143149f'::uuid, 'Matematik & Geometri', 'Üslü ve Köklü İfadeler', 'mock_exam', 2,
   '$$\sqrt{48} + \sqrt{27} - \sqrt{12}$$
işleminin sonucu kaçtır?',
   '{"options":["$2\\sqrt{3}$","$3\\sqrt{3}$","$4\\sqrt{3}$","$\\sqrt{63}$","$5\\sqrt{3}$"],"correctIndex":4}'::jsonb,
   'Kök içindeki sayılar tam kare çarpanlarına ayrılır: $\sqrt{48} = 4\sqrt{3}$, $\sqrt{27} = 3\sqrt{3}$ ve $\sqrt{12} = 2\sqrt{3}$''tür. Benzer terimler toplanınca $4\sqrt{3} + 3\sqrt{3} - 2\sqrt{3} = 5\sqrt{3}$ bulunur.',
   'D şıkkı ($\sqrt{63}$), köklü sayıları toplarken kök içlerini doğrudan toplayıp çıkaran adayı yakalar: $\sqrt{48 + 27 - 12}$. Köklü ifadelerde yalnızca kök içleri aynı olan terimlerin katsayıları toplanabilir; $\sqrt{a} + \sqrt{b} \ne \sqrt{a + b}$''dir.',
   38, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-mat-09 · #39 · Çarpanlara Ayırma ve Oran-Orantı · cevap hesaplandı
  ('3b779c68-60ee-5b87-afc2-c07cb011bdcf'::uuid, 'Matematik & Geometri', 'Çarpanlara Ayırma ve Oran-Orantı', 'mock_exam', 2,
   '$a$ ve $b$ gerçek sayılar olmak üzere $a - b = 3$ ve $a \cdot b = 10$''dur.

Buna göre $a^{2} + b^{2}$ ifadesinin değeri kaçtır?',
   '{"options":["19","29","39","49","109"],"correctIndex":1}'::jsonb,
   '$(a - b)^{2} = a^{2} - 2ab + b^{2}$ özdeşliğinden $a^{2} + b^{2} = (a - b)^{2} + 2ab = 9 + 20 = 29$ bulunur. (Kontrol: $a = 5$, $b = 2$ için $25 + 4 = 29$.)',
   'A şıkkı (19), özdeşlikteki $2ab$ teriminin katsayısını unutup $9 + 10$ işlemini yapan adayı yakalar. D şıkkı (49) ise $(a + b)^{2}$ değerini bulup soruyu orada bırakan adayın cevabıdır; soru $a^{2} + b^{2}$''yi istemektedir.',
   39, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-mat-10 · #40 · Çarpanlara Ayırma ve Oran-Orantı · cevap hesaplandı
  ('85d7bf3e-557e-56f9-a660-aeb829dd6ca8'::uuid, 'Matematik & Geometri', 'Çarpanlara Ayırma ve Oran-Orantı', 'mock_exam', 2,
   '$x$, $y$ ve $z$ pozitif sayıları sırasıyla 2, 3 ve 5 sayılarıyla doğru orantılıdır.

$2x + y - z = 12$ olduğuna göre $x + y + z$ toplamı kaçtır?',
   '{"options":["60","72","90","108","120"],"correctIndex":0}'::jsonb,
   'Doğru orantı sabiti $k$ olmak üzere $x = 2k$, $y = 3k$, $z = 5k$''dir. $2x + y - z = 4k + 3k - 5k = 2k = 12$ olduğundan $k = 6$''dır. Buna göre $x + y + z = 10k = 60$ bulunur.',
   'E şıkkı (120), verilen 12 değerini doğrudan orantı sabiti $k$ sanıp $10 \cdot 12$ işlemini yapan adayı yakalar. 12, $2x + y - z$ ifadesinin değeridir ve bu ifade $2k$''ya eşittir; önce $k = 6$ bulunmalıdır.',
   40, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-mat-11 · #41 · Denklem Çözme ve Sayı-Kesir Problemleri · cevap hesaplandı
  ('0a95ea3d-a08e-52a8-b33f-3cbb91d251b9'::uuid, 'Matematik & Geometri', 'Denklem Çözme ve Sayı-Kesir Problemleri', 'mock_exam', 1,
   '$$\frac{x - 1}{3} + \frac{x + 1}{2} = 6$$
olduğuna göre $x$ kaçtır?',
   '{"options":["1","5","6","7","9"],"correctIndex":3}'::jsonb,
   'Paydalar 6''da eşitlenir ve her iki taraf 6 ile çarpılır: $2(x - 1) + 3(x + 1) = 36$. Buradan $2x - 2 + 3x + 3 = 36$, yani $5x + 1 = 36$ ve $x = 7$ bulunur.',
   'A şıkkı (1), paydaları eşitlerken sol tarafı 6 ile çarpıp sağ taraftaki 6''yı çarpmayı unutan adayı yakalar: $5x + 1 = 6$. Denklemin iki tarafı aynı sayıyla çarpılmalıdır; sağ taraf $6 \cdot 6 = 36$ olur.',
   41, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-mat-12 · #42 · Denklem Çözme ve Sayı-Kesir Problemleri · cevap hesaplandı
  ('4196e549-7455-552b-962c-c836d194b049'::uuid, 'Matematik & Geometri', 'Denklem Çözme ve Sayı-Kesir Problemleri', 'mock_exam', 2,
   'Bir öğrenci okuduğu kitabın birinci gün $\frac{1}{4}$''ünü, ikinci gün ise kalan sayfaların $\frac{1}{3}$''ünü okuyor. İki günün sonunda okunmamış 120 sayfa kalıyor.

Buna göre kitap kaç sayfadır?',
   '{"options":["144","160","180","200","240"],"correctIndex":4}'::jsonb,
   'Birinci gün sonunda kitabın $\frac{3}{4}$''ü kalır. İkinci gün bu kalanın $\frac{1}{3}$''ü okunduğu için kalanın $\frac{2}{3}$''ü okunmamış olarak kalır: $\frac{3}{4} \cdot \frac{2}{3} = \frac{1}{2}$. Kitabın yarısı 120 sayfa olduğundan tamamı 240 sayfadır.',
   'C şıkkı (180), birinci günü hesaba katmayıp yalnızca "kalanın $\frac{1}{3}$''ü okundu" bilgisiyle $120 \cdot \frac{3}{2}$ işlemini yapan adayı yakalar. B şıkkı (160) ise yalnızca birinci günü hesaba katan adayın cevabıdır. Kesir problemlerinde "kalanın" sözcüğü, kesrin bir önceki kalan üzerinden alınacağını gösterir.',
   42, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-mat-13 · #43 · Yaş, İşçi, Hareket, Yüzde ve Karışım Problemleri · cevap hesaplandı
  ('ffa0d40b-e185-5b12-883c-e796cc8e4753'::uuid, 'Matematik & Geometri', 'Yaş, İşçi, Hareket, Yüzde ve Karışım Problemleri', 'mock_exam', 2,
   'Bir annenin bugünkü yaşı, iki çocuğunun yaşları toplamının 3 katıdır. 6 yıl sonra annenin yaşı, çocuklarının o zamanki yaşları toplamının 2 katı olacaktır.

Buna göre annenin bugünkü yaşı kaçtır?',
   '{"options":["36","48","54","60","72"],"correctIndex":2}'::jsonb,
   'Çocukların yaşları toplamı $S$ olsun; annenin yaşı $3S$''dir. 6 yıl sonra anne $3S + 6$ yaşında olur; iki çocuğun her biri 6 yaş büyüyeceği için toplamları $S + 12$ olur. $3S + 6 = 2(S + 12)$ denkleminden $S = 18$ ve annenin yaşı $3 \cdot 18 = 54$ bulunur.',
   'A şıkkı (36), çocukların yaş toplamını 12 artırdığı gibi annenin yaşını da 12 artıran adayı yakalar: $3S + 12 = 2(S + 12)$. Annenin yaşı 6, iki çocuğun yaş toplamı ise $2 \cdot 6 = 12$ artar.',
   43, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-mat-14 · #44 · Yaş, İşçi, Hareket, Yüzde ve Karışım Problemleri · cevap hesaplandı
  ('6f5aa193-6b82-573b-9184-0265f619d380'::uuid, 'Matematik & Geometri', 'Yaş, İşçi, Hareket, Yüzde ve Karışım Problemleri', 'mock_exam', 3,
   'Boş bir havuzu A musluğu tek başına 12 saatte, B musluğu tek başına 18 saatte doldurmaktadır. Havuzun tabanındaki C musluğu ise dolu havuzu tek başına 36 saatte boşaltmaktadır.

Boş havuzu doldurmak için A ve B muslukları birlikte 4 saat açık tutuluyor. Daha sonra A musluğu kapatılıp C musluğu açılıyor.

Buna göre havuzun kalan kısmı kaç saatte dolar?',
   '{"options":["8","10","12","14","16"],"correctIndex":4}'::jsonb,
   'A ve B bir saatte havuzun $\frac{1}{12} + \frac{1}{18} = \frac{5}{36}$''sını doldurur; 4 saatte $\frac{20}{36} = \frac{5}{9}$''u dolar ve $\frac{4}{9}$''u kalır. Sonra B ve C birlikte bir saatte $\frac{1}{18} - \frac{1}{36} = \frac{1}{36}$''sını doldurur. Kalan kısım $\frac{4}{9} \div \frac{1}{36} = 16$ saatte dolar.',
   'A şıkkı (8), C musluğunun boşalttığını hesaba katmayıp kalan $\frac{4}{9}$''u yalnızca B musluğuyla dolduran adayı yakalar: $\frac{4}{9} \cdot 18 = 8$. Boşaltan musluğun hızı, dolduran musluğun hızından çıkarılmalıdır.',
   44, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-mat-15 · #45 · Yaş, İşçi, Hareket, Yüzde ve Karışım Problemleri · cevap hesaplandı
  ('6fa7c785-374b-53fa-aae2-8907ace118aa'::uuid, 'Matematik & Geometri', 'Yaş, İşçi, Hareket, Yüzde ve Karışım Problemleri', 'mock_exam', 2,
   'Bir mağaza, bir ürünün fiyatına önce %20 zam yapıyor; daha sonra ürünün yeni fiyatı üzerinden %20 indirim uyguluyor. Ürünün son satış fiyatı 576 TL''dir.

Buna göre ürünün zamdan önceki fiyatı kaç TL''dir?',
   '{"options":["600","625","640","680","720"],"correctIndex":0}'::jsonb,
   'İlk fiyat $x$ olsun. %20 zamdan sonra fiyat $1{,}2x$, ardından %20 indirimle $1{,}2x \cdot 0{,}8 = 0{,}96x$ olur. $0{,}96x = 576$ denkleminden $x = 600$ TL bulunur.',
   'E şıkkı (720), yalnızca indirimi geri alıp zammı hesaba katmayan adayı yakalar: $576 \div 0{,}8 = 720$. Aynı oranda yapılan zam ve indirim birbirini götürmez; ikinci yüzde artık daha büyük olan zamlı fiyat üzerinden alınır.',
   45, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-mat-16 · #46 · Yaş, İşçi, Hareket, Yüzde ve Karışım Problemleri · cevap hesaplandı
  ('115a0670-8e47-5db4-b7e8-eaf1abee0ac1'::uuid, 'Matematik & Geometri', 'Yaş, İşçi, Hareket, Yüzde ve Karışım Problemleri', 'mock_exam', 3,
   'Tuz oranı %20 olan 60 gram tuzlu su ile tuz oranı %50 olan 30 gram tuzlu su karıştırılıyor. Elde edilen karışımı ısıtarak 18 gram su buharlaştırılıyor.

Buna göre son karışımın tuz oranı yüzde kaçtır?',
   '{"options":["30","32,5","35","37,5","40"],"correctIndex":3}'::jsonb,
   'Birinci karışımdaki tuz $60 \cdot 0{,}2 = 12$ gram, ikincisindeki tuz $30 \cdot 0{,}5 = 15$ gramdır; toplam tuz 27 gramdır. Karışım 90 gramdır, 18 gram su buharlaşınca 72 gram kalır; tuz miktarı değişmez. Tuz oranı $\frac{27}{72} = 0{,}375$, yani %37,5''tir.',
   'A şıkkı (30), buharlaştırma adımını unutan adayı yakalar: $\frac{27}{90} = 0{,}3$. Buharlaşan yalnızca sudur; tuz miktarı aynı kalır ama toplam kütle azaldığı için oran artar.',
   46, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-mat-17 · #47 · Yaş, İşçi, Hareket, Yüzde ve Karışım Problemleri · cevap hesaplandı
  ('81e8058e-d90d-5655-a46a-3e3eb33cbc60'::uuid, 'Matematik & Geometri', 'Yaş, İşçi, Hareket, Yüzde ve Karışım Problemleri', 'mock_exam', 3,
   'Aralarında 360 km bulunan A ve B şehirlerinden iki araç aynı anda birbirine doğru hareket ediyor. A''dan çıkan aracın saatteki hızı 80 km, B''den çıkan aracın saatteki hızı 40 km''dir.

Araçlar karşılaştıktan sonra hızlarını değiştirmeden yollarına devam ediyor. A''dan çıkan araç B''ye vardığı anda, B''den çıkan aracın A''ya olan uzaklığı kaç km''dir?',
   '{"options":["180","200","210","240","270"],"correctIndex":0}'::jsonb,
   'Araçlar $\frac{360}{80 + 40} = 3$ saat sonra karşılaşır. Bu anda A''dan çıkan araç 240 km, B''den çıkan araç 120 km yol almıştır. A''dan çıkan aracın B''ye kalan 120 km''yi alması $\frac{120}{80} = 1{,}5$ saat sürer. Bu sürede B''den çıkan araç $40 \cdot 1{,}5 = 60$ km daha gider; A''ya olan uzaklığı $240 - 60 = 180$ km olur.',
   'D şıkkı (240), B''den çıkan aracın karşılaşma anındaki A''ya uzaklığını bulup soruyu orada bitiren adayı yakalar. Soru, A''dan çıkan araç B''ye VARDIĞI andaki uzaklığı sormaktadır; aradaki 1,5 saatte ikinci araç 60 km daha yol alır.',
   47, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-mat-18 · #48 · Kümeler, Bağıntı-Fonksiyon ve Modüler Aritmetik · cevap hesaplandı
  ('a5556d4c-056e-518b-804b-1642a97966cd'::uuid, 'Matematik & Geometri', 'Kümeler, Bağıntı-Fonksiyon ve Modüler Aritmetik', 'mock_exam', 2,
   '40 kişilik bir sınıfta İngilizce bilen 24, Almanca bilen 18 öğrenci vardır. Bu iki dilden hiçbirini bilmeyen 6 öğrenci bulunmaktadır.

Buna göre bu iki dilden yalnızca birini bilen kaç öğrenci vardır?',
   '{"options":["8","10","16","18","26"],"correctIndex":4}'::jsonb,
   'En az bir dil bilen öğrenci sayısı $40 - 6 = 34$''tür. İki dili de bilenler $24 + 18 - 34 = 8$ kişidir. Yalnızca İngilizce bilen $24 - 8 = 16$, yalnızca Almanca bilen $18 - 8 = 10$ kişidir; yalnızca bir dil bilenler $16 + 10 = 26$ kişidir.',
   'A şıkkı (8), iki dili de bilenlerin sayısını bulup soruyu orada bırakan adayı yakalar. C şıkkı (16) ise "yalnızca bir dil" ifadesini "yalnızca İngilizce" diye okuyan adayın cevabıdır. "Yalnızca birini bilen" iki bölgenin toplamıdır.',
   48, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-mat-19 · #49 · Kümeler, Bağıntı-Fonksiyon ve Modüler Aritmetik · cevap hesaplandı
  ('3b53468a-4842-5167-8d55-f95a15d7a218'::uuid, 'Matematik & Geometri', 'Kümeler, Bağıntı-Fonksiyon ve Modüler Aritmetik', 'mock_exam', 2,
   '$f(x) = 3x - 2$ ve $g(x) = x^{2} + 1$ fonksiyonları veriliyor.

Buna göre $(f \circ g)(2) - (g \circ f)(1)$ işleminin sonucu kaçtır?',
   '{"options":["7","9","11","13","15"],"correctIndex":2}'::jsonb,
   '$(f \circ g)(2) = f(g(2))$ olduğundan önce $g(2) = 5$, sonra $f(5) = 13$ bulunur. $(g \circ f)(1) = g(f(1))$ olduğundan önce $f(1) = 1$, sonra $g(1) = 2$ bulunur. Sonuç $13 - 2 = 11$''dir.',
   'D şıkkı (13), bileşke fonksiyonda sırayı ters uygulayan adayı yakalar: $(f \circ g)(2)$ yerine $g(f(2)) = 17$, $(g \circ f)(1)$ yerine $f(g(1)) = 4$ hesaplanırsa $17 - 4 = 13$ bulunur. $(f \circ g)(x) = f(g(x))$''te önce sağdaki fonksiyon, yani $g$ uygulanır.',
   49, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-mat-20 · #50 · Kümeler, Bağıntı-Fonksiyon ve Modüler Aritmetik
  ('5afbfc74-8bed-58fd-a612-ba47b9ba975d'::uuid, 'Matematik & Geometri', 'Kümeler, Bağıntı-Fonksiyon ve Modüler Aritmetik', 'mock_exam', 1,
   'Bugün günlerden salı olduğuna göre bugünden 100 gün sonra günlerden hangisi olur?',
   '{"options":["Çarşamba","Perşembe","Cuma","Cumartesi","Pazar"],"correctIndex":1}'::jsonb,
   'Günler 7 günde bir tekrar eder. $100 = 7 \cdot 14 + 2$ olduğundan $100 \equiv 2 \ (\mathrm{mod}\ 7)$''dir. 98 gün sonra yine salı olur; 2 gün daha ilerlenince perşembe bulunur.',
   'A şıkkı (Çarşamba), bugünü de saymaya katıp 99 gün ilerleyen adayı yakalar. "Bugünden 100 gün sonra" ifadesinde bugün sayılmaz; kalan 2 olduğu için salıdan iki gün sonrası olan perşembe bulunur.',
   50, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-mat-21 · #51 · Permütasyon, Kombinasyon ve Olasılık · cevap hesaplandı
  ('b73a4926-2c0f-5f3c-a4ee-ea7179c0bc08'::uuid, 'Matematik & Geometri', 'Permütasyon, Kombinasyon ve Olasılık', 'mock_exam', 3,
   'Aralarında Ayşe ile Bora''nın da bulunduğu 5 kişilik bir gruptan başkan, başkan yardımcısı ve sekreterden oluşan 3 kişilik bir yönetim seçilecektir.

Ayşe ile Bora aynı anda yönetimde yer almayacağına göre bu yönetim kaç farklı biçimde oluşturulabilir?',
   '{"options":["24","30","36","42","51"],"correctIndex":3}'::jsonb,
   'Görevler farklı olduğu için sıralama önemlidir: tüm seçimler $P(5, 3) = 5 \cdot 4 \cdot 3 = 60$''tır. Ayşe ile Bora''nın birlikte bulunduğu durumlarda bu ikisi 3 görevden ikisine $3 \cdot 2 = 6$ farklı biçimde yerleşir, kalan görev diğer 3 kişiden biriyle doldurulur: $6 \cdot 3 = 18$. İstenen sayı $60 - 18 = 42$''dir.',
   'E şıkkı (51), Ayşe ile Bora''nın birlikte olduğu durumları sayarken görevlerini kendi aralarında değiştirebileceklerini unutan adayı yakalar: $3 \cdot 3 = 9$ ve $60 - 9 = 51$. Ayşe başkan-Bora sekreter ile Bora başkan-Ayşe sekreter farklı yönetimlerdir.',
   51, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-mat-22 · #52 · Permütasyon, Kombinasyon ve Olasılık · cevap hesaplandı
  ('aa713260-9eb0-5f23-9b22-a6b7feb391c9'::uuid, 'Matematik & Geometri', 'Permütasyon, Kombinasyon ve Olasılık', 'mock_exam', 2,
   'Bir torbada 4 kırmızı ve 6 mavi bilye vardır. Torbadan rastgele 2 bilye birlikte çekiliyor.

Buna göre çekilen iki bilyenin aynı renkte olma olasılığı kaçtır?',
   '{"options":["$\\frac{7}{15}$","$\\frac{1}{2}$","$\\frac{8}{15}$","$\\frac{3}{5}$","$\\frac{2}{3}$"],"correctIndex":0}'::jsonb,
   '10 bilyeden 2 bilye $\binom{10}{2} = 45$ farklı biçimde seçilir. İkisinin de kırmızı olduğu $\binom{4}{2} = 6$, ikisinin de mavi olduğu $\binom{6}{2} = 15$ durum vardır. İstenen olasılık $\frac{6 + 15}{45} = \frac{21}{45} = \frac{7}{15}$''tir.',
   'C şıkkı ($\frac{8}{15}$), iki bilyenin FARKLI renkte olma olasılığını ($\frac{4 \cdot 6}{45} = \frac{24}{45}$) hesaplayan adayı yakalar. İki olasılığın toplamı 1''dir; soru "aynı renkte" olmayı sormaktadır.',
   52, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-mat-23 · #53 · Sayısal Mantık ve Tablo-Grafik Yorumlama · şekilli
  ('e8d46b41-18e4-5935-bc03-aade0c49d892'::uuid, 'Matematik & Geometri', 'Sayısal Mantık ve Tablo-Grafik Yorumlama', 'mock_exam', 1,
   'Grafikte bir kırtasiyenin bir haftanın ilk beş gününde sattığı defter sayıları gösterilmiştir.

Buna göre hangi iki günde satılan defterlerin toplamı, perşembe günü satılan defter sayısına eşittir?',
   '{"options":["Salı ve çarşamba","Pazartesi ve salı","Pazartesi ve cuma","Çarşamba ve cuma","Salı ve cuma"],"correctIndex":0}'::jsonb,
   'Perşembe günü 60 defter satılmıştır. İki günlük toplamlar: salı ve çarşamba $25 + 35 = 60$, pazartesi ve salı $40 + 25 = 65$, pazartesi ve cuma $40 + 40 = 80$, çarşamba ve cuma $35 + 40 = 75$, salı ve cuma $25 + 40 = 65$''tir. Perşembeye eşit olan yalnızca salı ve çarşamba toplamıdır.',
   'B şıkkı (pazartesi ve salı) ile E şıkkı (salı ve cuma), toplamları 65 olduğu için grafikte sütunları göz kararı karşılaştıran adayı yakalar; 60''a çok yakındır ama eşit değildir. Grafik sorularında değerleri okuyup işlemi mutlaka yapın.',
   53, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 322 260" width="322" height="260" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" font-family="DM Sans, Arial, sans-serif" font-size="14"><text x="161" y="18.9" fill="currentColor" stroke="none" text-anchor="middle" font-weight="600">Günlük defter satışı</text><text x="40" y="223.9" fill="currentColor" stroke="none" text-anchor="end" font-size="11">0</text><text x="40" y="199.6" fill="currentColor" stroke="none" text-anchor="end" font-size="11">10</text><text x="40" y="175.3" fill="currentColor" stroke="none" text-anchor="end" font-size="11">20</text><text x="40" y="151" fill="currentColor" stroke="none" text-anchor="end" font-size="11">30</text><text x="40" y="126.7" fill="currentColor" stroke="none" text-anchor="end" font-size="11">40</text><text x="40" y="102.4" fill="currentColor" stroke="none" text-anchor="end" font-size="11">50</text><text x="40" y="78.1" fill="currentColor" stroke="none" text-anchor="end" font-size="11">60</text><text x="40" y="53.9" fill="currentColor" stroke="none" text-anchor="end" font-size="11">70</text><g stroke-width="0.6" stroke-opacity="0.3"><line x1="46" y1="220" x2="306" y2="220"/><line x1="46" y1="195.7" x2="306" y2="195.7"/><line x1="46" y1="171.4" x2="306" y2="171.4"/><line x1="46" y1="147.1" x2="306" y2="147.1"/><line x1="46" y1="122.9" x2="306" y2="122.9"/><line x1="46" y1="98.6" x2="306" y2="98.6"/><line x1="46" y1="74.3" x2="306" y2="74.3"/><line x1="46" y1="50" x2="306" y2="50"/></g><line x1="46" y1="46" x2="46" y2="220"/><line x1="46" y1="220" x2="306" y2="220"/><text x="40" y="37.9" fill="currentColor" stroke="none" text-anchor="start" font-size="11">Adet</text><rect x="56.4" y="122.9" width="31.2" height="97.1" fill="currentColor" fill-opacity="0.22"/><text x="72" y="117.7" fill="currentColor" stroke="none" text-anchor="middle" font-size="11">40</text><text x="72" y="238.2" fill="currentColor" stroke="none" text-anchor="middle" font-size="12">Pzt</text><rect x="108.4" y="159.3" width="31.2" height="60.7" fill="currentColor" fill-opacity="0.22"/><text x="124" y="154.1" fill="currentColor" stroke="none" text-anchor="middle" font-size="11">25</text><text x="124" y="238.2" fill="currentColor" stroke="none" text-anchor="middle" font-size="12">Salı</text><rect x="160.4" y="135" width="31.2" height="85" fill="currentColor" fill-opacity="0.22"/><text x="176" y="129.9" fill="currentColor" stroke="none" text-anchor="middle" font-size="11">35</text><text x="176" y="238.2" fill="currentColor" stroke="none" text-anchor="middle" font-size="12">Çarş</text><rect x="212.4" y="74.3" width="31.2" height="145.7" fill="currentColor" fill-opacity="0.22"/><text x="228" y="69.1" fill="currentColor" stroke="none" text-anchor="middle" font-size="11">60</text><text x="228" y="238.2" fill="currentColor" stroke="none" text-anchor="middle" font-size="12">Perş</text><rect x="264.4" y="122.9" width="31.2" height="97.1" fill="currentColor" fill-opacity="0.22"/><text x="280" y="117.7" fill="currentColor" stroke="none" text-anchor="middle" font-size="11">40</text><text x="280" y="238.2" fill="currentColor" stroke="none" text-anchor="middle" font-size="12">Cuma</text></svg>', true),
  -- gygk01-mat-24 · #54 · Sayısal Mantık ve Tablo-Grafik Yorumlama · şekilli · cevap hesaplandı
  ('7bbc3bc4-d419-552a-9f7e-2b917f40905f'::uuid, 'Matematik & Geometri', 'Sayısal Mantık ve Tablo-Grafik Yorumlama', 'mock_exam', 2,
   'Grafikte bir kırtasiyenin bir haftanın ilk beş gününde sattığı defter sayıları gösterilmiştir.

Cuma günü satılan defter sayısı %25 daha fazla olsaydı, bu beş günde satılan defter sayısının günlük ortalaması kaç olurdu?',
   '{"options":["38","40","42","44","50"],"correctIndex":2}'::jsonb,
   'Cuma satışı %25 artarsa $40 \cdot 1{,}25 = 50$ olur. Beş günlük toplam $40 + 25 + 35 + 60 + 50 = 210$''dur. Günlük ortalama $\frac{210}{5} = 42$''dir.',
   'B şıkkı (40), artışı uygulamadan mevcut ortalamayı ($\frac{200}{5} = 40$) bulan adayı yakalar. E şıkkı (50) ise yalnızca cuma gününün yeni değerini hesaplayıp soruyu orada bırakan adayın cevabıdır; soru beş günün ortalamasını istemektedir.',
   54, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 322 260" width="322" height="260" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" font-family="DM Sans, Arial, sans-serif" font-size="14"><text x="161" y="18.9" fill="currentColor" stroke="none" text-anchor="middle" font-weight="600">Günlük defter satışı</text><text x="40" y="223.9" fill="currentColor" stroke="none" text-anchor="end" font-size="11">0</text><text x="40" y="199.6" fill="currentColor" stroke="none" text-anchor="end" font-size="11">10</text><text x="40" y="175.3" fill="currentColor" stroke="none" text-anchor="end" font-size="11">20</text><text x="40" y="151" fill="currentColor" stroke="none" text-anchor="end" font-size="11">30</text><text x="40" y="126.7" fill="currentColor" stroke="none" text-anchor="end" font-size="11">40</text><text x="40" y="102.4" fill="currentColor" stroke="none" text-anchor="end" font-size="11">50</text><text x="40" y="78.1" fill="currentColor" stroke="none" text-anchor="end" font-size="11">60</text><text x="40" y="53.9" fill="currentColor" stroke="none" text-anchor="end" font-size="11">70</text><g stroke-width="0.6" stroke-opacity="0.3"><line x1="46" y1="220" x2="306" y2="220"/><line x1="46" y1="195.7" x2="306" y2="195.7"/><line x1="46" y1="171.4" x2="306" y2="171.4"/><line x1="46" y1="147.1" x2="306" y2="147.1"/><line x1="46" y1="122.9" x2="306" y2="122.9"/><line x1="46" y1="98.6" x2="306" y2="98.6"/><line x1="46" y1="74.3" x2="306" y2="74.3"/><line x1="46" y1="50" x2="306" y2="50"/></g><line x1="46" y1="46" x2="46" y2="220"/><line x1="46" y1="220" x2="306" y2="220"/><text x="40" y="37.9" fill="currentColor" stroke="none" text-anchor="start" font-size="11">Adet</text><rect x="56.4" y="122.9" width="31.2" height="97.1" fill="currentColor" fill-opacity="0.22"/><text x="72" y="117.7" fill="currentColor" stroke="none" text-anchor="middle" font-size="11">40</text><text x="72" y="238.2" fill="currentColor" stroke="none" text-anchor="middle" font-size="12">Pzt</text><rect x="108.4" y="159.3" width="31.2" height="60.7" fill="currentColor" fill-opacity="0.22"/><text x="124" y="154.1" fill="currentColor" stroke="none" text-anchor="middle" font-size="11">25</text><text x="124" y="238.2" fill="currentColor" stroke="none" text-anchor="middle" font-size="12">Salı</text><rect x="160.4" y="135" width="31.2" height="85" fill="currentColor" fill-opacity="0.22"/><text x="176" y="129.9" fill="currentColor" stroke="none" text-anchor="middle" font-size="11">35</text><text x="176" y="238.2" fill="currentColor" stroke="none" text-anchor="middle" font-size="12">Çarş</text><rect x="212.4" y="74.3" width="31.2" height="145.7" fill="currentColor" fill-opacity="0.22"/><text x="228" y="69.1" fill="currentColor" stroke="none" text-anchor="middle" font-size="11">60</text><text x="228" y="238.2" fill="currentColor" stroke="none" text-anchor="middle" font-size="12">Perş</text><rect x="264.4" y="122.9" width="31.2" height="97.1" fill="currentColor" fill-opacity="0.22"/><text x="280" y="117.7" fill="currentColor" stroke="none" text-anchor="middle" font-size="11">40</text><text x="280" y="238.2" fill="currentColor" stroke="none" text-anchor="middle" font-size="12">Cuma</text></svg>', true),
  -- gygk01-mat-25 · #55 · Sayısal Mantık ve Tablo-Grafik Yorumlama · şekilli · cevap hesaplandı
  ('c003563c-bb72-5a07-bf4f-ca760ca5f3db'::uuid, 'Matematik & Geometri', 'Sayısal Mantık ve Tablo-Grafik Yorumlama', 'mock_exam', 2,
   'Tabloda her satırdaki $a$ ve $b$ sayılarından $c$ sayısı aynı kurala göre elde edilmiştir.

Buna göre tablodaki $?$ yerine aşağıdakilerden hangisi gelmelidir?',
   '{"options":["45","48","52","56","70"],"correctIndex":3}'::jsonb,
   'Her satırda $c = b^{2} - a^{2}$ kuralı geçerlidir: $25 - 4 = 21$, $49 - 9 = 40$, $36 - 16 = 20$. Buna göre son satırda $c = 81 - 25 = 56$ bulunur. Aynı kural $c = (b - a)(b + a)$ olarak da yazılabilir: $4 \cdot 14 = 56$.',
   'A şıkkı (45), yalnızca son satıra bakıp $a \cdot b = 5 \cdot 9$ işlemini yapan adayı yakalar. Kural, tablodaki TÜM satırları sağlamalıdır; $a \cdot b$ ilk satırda 10 verir, 21 vermez.',
   55, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 104.2 152" width="104.2" height="152" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" font-family="DM Sans, Arial, sans-serif" font-size="14"><rect x="1" y="1" width="102.2" height="30" fill="currentColor" fill-opacity="0.1" stroke="none"/><rect x="1" y="1" width="102.2" height="150" stroke-width="1.4"/><line x1="1" y1="31" x2="103.2" y2="31" stroke-width="1"/><line x1="1" y1="61" x2="103.2" y2="61" stroke-width="1"/><line x1="1" y1="91" x2="103.2" y2="91" stroke-width="1"/><line x1="1" y1="121" x2="103.2" y2="121" stroke-width="1"/><text x="16.8" y="20.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13" font-weight="600">a</text><text x="16.8" y="50.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13">2</text><text x="16.8" y="80.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13">3</text><text x="16.8" y="110.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13">4</text><text x="16.8" y="140.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13">5</text><line x1="32.5" y1="1" x2="32.5" y2="151" stroke-width="1"/><text x="48.3" y="20.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13" font-weight="600">b</text><text x="48.3" y="50.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13">5</text><text x="48.3" y="80.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13">7</text><text x="48.3" y="110.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13">6</text><text x="48.3" y="140.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13">9</text><line x1="64.1" y1="1" x2="64.1" y2="151" stroke-width="1"/><text x="83.6" y="20.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13" font-weight="600">c</text><text x="83.6" y="50.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13">21</text><text x="83.6" y="80.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13">40</text><text x="83.6" y="110.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13">20</text><text x="83.6" y="140.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13">?</text></svg>', true),
  -- gygk01-mat-26 · #56 · Sayısal Mantık ve Tablo-Grafik Yorumlama · cevap hesaplandı
  ('82542351-782f-5669-9e4d-28a5da01e877'::uuid, 'Matematik & Geometri', 'Sayısal Mantık ve Tablo-Grafik Yorumlama', 'mock_exam', 3,
   'Üç basamaklı $ABC$ sayısının rakamları için $A > B > C$ ve $A + B + C = 12$''dir.

Bu koşulları sağlayan en büyük sayı ile en küçük sayının farkı kaçtır?',
   '{"options":["378","381","384","387","396"],"correctIndex":3}'::jsonb,
   'En büyük sayı için $A$ mümkün olduğunca büyük seçilir: $A = 9$ ise $B + C = 3$ ve $B > C$ koşuluyla en büyük $B$ değeri $3$''tür ($C = 0$); sayı 930''dur. En küçük sayı için $A$ mümkün olduğunca küçük seçilir: $A = 4$ iken en büyük toplam $4 + 3 + 2 = 9$ olduğundan olmaz; $A = 5$ ise $B + C = 7$ ve $B < 5$ koşuluyla $B = 4$, $C = 3$''tür; sayı 543''tür. Fark $930 - 543 = 387$''dir.',
   'A şıkkı (378), $C$ rakamının 0 olabileceğini düşünmeyip en büyük sayıyı 921 alan adayı yakalar: $921 - 543 = 378$. Yalnızca $A$ sıfır olamaz; $C = 0$ seçilerek daha büyük olan 930 sayısı elde edilir.',
   56, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-mat-27 · #57 · Doğruda ve Üçgende Açılar, Üçgenler · şekilli · cevap hesaplandı
  ('8b571c9e-6504-5c1c-ad31-6d9068651810'::uuid, 'Matematik & Geometri', 'Doğruda ve Üçgende Açılar, Üçgenler', 'mock_exam', 1,
   'Şekildeki $ABC$ üçgeninde $B$, $C$ ve $D$ noktaları doğrusaldır. $m(\widehat{ABC}) = 70^\circ$, $m(\widehat{ACD}) = 120^\circ$ ve $m(\widehat{BAC}) = x$''tir.

Buna göre $x$ kaç derecedir?',
   '{"options":["50","55","60","65","70"],"correctIndex":0}'::jsonb,
   'Bir üçgende bir köşedeki dış açı, kendisine komşu olmayan iki iç açının toplamına eşittir. $C$ köşesindeki dış açı $120^\circ$ olduğundan $m(\widehat{A}) + m(\widehat{B}) = 120^\circ$, yani $x + 70^\circ = 120^\circ$ ve $x = 50^\circ$''dir.',
   'C şıkkı (60), $C$ köşesinin iç açısını ($180^\circ - 120^\circ = 60^\circ$) bulup $x$ sanan adayı yakalar. Soru $A$ köşesindeki açıyı sormaktadır; iç açıların toplamından $x = 180^\circ - 70^\circ - 60^\circ = 50^\circ$ de bulunur.',
   57, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 340 258.3" width="340" height="258.3" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" font-family="DM Sans, Arial, sans-serif" font-size="14"><polygon points="102.2,30 30,228.3 216.7,228.3"/><line x1="216.7" y1="228.3" x2="310" y2="228.3"/><path d="M30 228.3 L56 228.3 A26 26 0 0 0 38.9 203.9 Z" stroke="none"/><path d="M56 228.3 A26 26 0 0 0 38.9 203.9" stroke-width="1.4"/><text x="63.8" y="208.8" fill="currentColor" stroke="none" text-anchor="middle" font-size="12">70°</text><path d="M216.7 228.3 L238.7 228.3 A22 22 0 0 0 205.7 209.2 Z" stroke="none"/><path d="M238.7 228.3 A22 22 0 0 0 205.7 209.2" stroke-width="1.4"/><text x="236.5" y="198.1" fill="currentColor" stroke="none" text-anchor="middle" font-size="12">120°</text><path d="M102.2 30 L93.3 54.4 A26 26 0 0 0 115.2 52.5 Z" stroke="none"/><path d="M93.3 54.4 A26 26 0 0 0 115.2 52.5" stroke-width="1.4"/><text x="105.4" y="70.5" fill="currentColor" stroke="none" text-anchor="middle" font-size="12">x</text><text x="96.8" y="22" fill="currentColor" stroke="none" text-anchor="middle" font-weight="600">A</text><text x="16.9" y="238" fill="currentColor" stroke="none" text-anchor="middle" font-weight="600">B</text><text x="226.8" y="242.9" fill="currentColor" stroke="none" text-anchor="middle" font-weight="600">C</text><text x="323.2" y="237.7" fill="currentColor" stroke="none" text-anchor="middle" font-weight="600">D</text></svg>', true),
  -- gygk01-mat-28 · #58 · Doğruda ve Üçgende Açılar, Üçgenler · şekilli · cevap hesaplandı
  ('2e30a701-71f8-5a2c-915d-4d3e125c8d2b'::uuid, 'Matematik & Geometri', 'Doğruda ve Üçgende Açılar, Üçgenler', 'mock_exam', 2,
   'Şekildeki $ABC$ dik üçgeninde $[AB] \perp [BC]$, $[BD] \perp [AC]$, $|AB| = 6$ cm ve $|BC| = 8$ cm''dir.

Buna göre $|BD|$ kaç cm''dir?',
   '{"options":["4","4,8","5","6","7,5"],"correctIndex":1}'::jsonb,
   'Pisagor bağıntısıyla hipotenüs $|AC| = \sqrt{6^{2} + 8^{2}} = 10$ cm''dir. Üçgenin alanı iki farklı yoldan yazılabilir: $\frac{6 \cdot 8}{2} = \frac{10 \cdot |BD|}{2}$. Buradan $|BD| = \frac{48}{10} = 4{,}8$ cm bulunur.',
   'C şıkkı (5), dik üçgende hipotenüse ait kenarortayın hipotenüsün yarısına eşit olmasını yüksekliğe uygulayan adayı yakalar. $[BD]$ kenarortay değil yüksekliktir; $D$ noktası $[AC]$''nin orta noktası değildir ve yükseklik kenarortaydan kısadır.',
   58, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 326.7 260" width="326.7" height="260" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" font-family="DM Sans, Arial, sans-serif" font-size="14"><polygon points="30,30 30,230 296.7,230"/><line x1="30" y1="230" x2="126" y2="102"/><line x1="30" y1="30" x2="30" y2="230"/><text x="16.1" y="134.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13">6</text><line x1="30" y1="230" x2="296.7" y2="230"/><text x="163.3" y="246.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13">8</text><polyline points="41,230 41,219 30,219" stroke-width="1.4"/><polyline points="134.8,108.6 128.2,117.4 119.4,110.8" stroke-width="1.4"/><text x="21.5" y="23.8" fill="currentColor" stroke="none" text-anchor="middle" font-weight="600">A</text><text x="19.6" y="244.3" fill="currentColor" stroke="none" text-anchor="middle" font-weight="600">B</text><text x="309.4" y="240.8" fill="currentColor" stroke="none" text-anchor="middle" font-weight="600">C</text><text x="127.6" y="93" fill="currentColor" stroke="none" text-anchor="middle" font-weight="600">D</text></svg>', true),
  -- gygk01-mat-29 · #59 · Çokgenler, Dörtgenler ve Çember-Daire · şekilli · cevap hesaplandı
  ('e38fb41c-ee37-5924-b795-5f5cc857232f'::uuid, 'Matematik & Geometri', 'Çokgenler, Dörtgenler ve Çember-Daire', 'mock_exam', 3,
   'Şekildeki $ABCD$ karesinin bir kenarı 12 cm''dir. $E$ noktası $[DC]$ kenarının orta noktasıdır ve $[AE]$ ile $[BD]$ köşegeni $F$ noktasında kesişmektedir.

Buna göre taralı $DFE$ üçgeninin alanı kaç santimetrekaredir?',
   '{"options":["8","12","16","18","24"],"correctIndex":1}'::jsonb,
   '$[DE] \parallel [AB]$ olduğundan $DFE$ ve $BFA$ üçgenleri benzerdir; benzerlik oranı $\frac{|DE|}{|AB|} = \frac{6}{12} = \frac{1}{2}$''dir. Buna göre $|EF| : |FA| = 1 : 2$ ve $|EF| = \frac{1}{3}|EA|$ olur. $ADE$ üçgeninin alanı $\frac{12 \cdot 6}{2} = 36$ cm²''dir. $DFE$ ve $DFA$ üçgenleri aynı $D$ köşesinden çizilen yüksekliği paylaştığı için alanları tabanlarıyla orantılıdır: $A(DFE) = \frac{1}{3} \cdot 36 = 12$ cm².',
   'D şıkkı (18), benzerlik oranı $\frac{1}{2}$ olduğu için $F$ noktasının $[AE]$''yi ortaladığını sanıp $ADE$ alanının yarısını alan adayı yakalar. Benzerlik oranı $\frac{1}{2}$ ise $|EF| : |FA| = 1 : 2$ olur; $F$ noktası $[AE]$''yi $1 : 2$ oranında böler, yani $|EF|$ tüm uzunluğun $\frac{1}{3}$''üdür.',
   59, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 260 260" width="260" height="260" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" font-family="DM Sans, Arial, sans-serif" font-size="14"><polygon points="30,30 96.7,96.7 130,30" fill="currentColor" fill-opacity="0.12"/><polygon points="30,230 230,230 230,30 30,30"/><line x1="30" y1="230" x2="130" y2="30"/><line x1="230" y1="230" x2="30" y2="30"/><line x1="30" y1="30" x2="130" y2="30"/><line x1="80" y1="24" x2="80" y2="36"/><line x1="130" y1="30" x2="230" y2="30"/><line x1="180" y1="24" x2="180" y2="36"/><text x="21.4" y="246" fill="currentColor" stroke="none" text-anchor="middle" font-weight="600">A</text><text x="239.2" y="245.5" fill="currentColor" stroke="none" text-anchor="middle" font-weight="600">B</text><text x="241.3" y="26.6" fill="currentColor" stroke="none" text-anchor="middle" font-weight="600">C</text><text x="19.2" y="26" fill="currentColor" stroke="none" text-anchor="middle" font-weight="600">D</text><text x="131" y="20.9" fill="currentColor" stroke="none" text-anchor="middle" font-weight="600">E</text><text x="83.7" y="96.4" fill="currentColor" stroke="none" text-anchor="middle" font-weight="600">F</text></svg>', true),
  -- gygk01-mat-30 · #60 · Analitik Geometri ve Katı Cisimler · cevap hesaplandı
  ('9a8a0e5a-a563-5d0c-b0a2-7c5a855f1d8c'::uuid, 'Matematik & Geometri', 'Analitik Geometri ve Katı Cisimler', 'mock_exam', 2,
   'Ayrıt uzunlukları 3 cm, 4 cm ve $x$ cm olan dikdörtgenler prizmasının cisim köşegeninin uzunluğu 13 cm''dir.

Buna göre bu prizmanın tüm yüzey alanı kaç santimetrekaredir?',
   '{"options":["96","144","168","180","192"],"correctIndex":4}'::jsonb,
   'Dikdörtgenler prizmasında cisim köşegeni $\sqrt{a^{2} + b^{2} + c^{2}}$''dir: $9 + 16 + x^{2} = 169$ olduğundan $x = 12$ cm''dir. Tüm yüzey alanı $2(ab + ac + bc) = 2(12 + 36 + 48) = 192$ cm²''dir.',
   'A şıkkı (96), prizmanın birbirine eş üç yüz çiftinden yalnızca birer tanesini toplayan, yani 2 ile çarpmayı unutan adayı yakalar. Dikdörtgenler prizmasının 6 yüzü vardır ve karşılıklı yüzler eştir; yüzey alanı $2(ab + ac + bc)$ ile bulunur.',
   60, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tar-01 · #61 · İslamiyet Öncesi Türk Tarihi
  ('3048b836-4a6c-5332-90fb-66c7652dd741'::uuid, 'Tarih', 'İslamiyet Öncesi Türk Tarihi', 'mock_exam', 1,
   'Balamir önderliğindeki Hunların 375 yılında İtil (Volga) Nehri''ni geçerek Ostrogotları yenmesiyle başlayan; Avrupa''nın etnik ve siyasi yapısını köklü biçimde değiştiren, Batı Roma İmparatorluğu''nun yıkılışını hızlandıran olay aşağıdakilerden hangisidir?',
   '{"options":["Talas Savaşı","Haçlı Seferleri","Malazgirt Savaşı","Kavimler Göçü","Moğol İstilası"],"correctIndex":3}'::jsonb,
   '375''te Hunların batıya ilerleyişi, Germen kavimlerini yerinden ederek zincirleme bir göç hareketi başlatmıştır. Kavimler Göçü olarak adlandırılan bu süreçte Avrupa''nın etnik yapısı değişmiş, Batı Roma İmparatorluğu zayıflayarak 476''da yıkılmış ve feodal yapının temelleri atılmıştır.',
   'E şıkkı (Moğol İstilası) da Asya''dan Avrupa''ya uzanan büyük bir hareket olduğu için seçilir; ancak Moğol İstilası 13. yüzyıldadır ve Batı Roma''nın yıkılışıyla ilgisi yoktur. Soru kökündeki 375 tarihi, Balamir ve Ostrogotlar ipuçları yalnızca Kavimler Göçü''nü gösterir.',
   61, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tar-02 · #62 · İslamiyet Öncesi Türk Tarihi
  ('10230fb9-ad26-5622-a044-6edf352a71c5'::uuid, 'Tarih', 'İslamiyet Öncesi Türk Tarihi', 'mock_exam', 2,
   'Kül Tigin, Bilge Kağan ve Tonyukuk adına dikilen; Türk milletine seslenerek devletin kuruluşunu ve yaşadığı sıkıntıları anlatan, hükümdarın halkına karşı sorumluluklarını dile getiren ve "Türk" adının geçtiği Türkçe yazılı belgeler aşağıdakilerden hangisidir?',
   '{"options":["Kutadgu Bilig","Divanü Lügati''t-Türk","Yenisey Yazıtları","Orhun Yazıtları","Atabetü''l-Hakayık"],"correctIndex":3}'::jsonb,
   'Orhun Yazıtları, II. Göktürk (Kutluk) Devleti döneminde 8. yüzyılın ilk yarısında Kül Tigin, Bilge Kağan ve Tonyukuk adına dikilmiştir. Göktürk alfabesiyle yazılan bu anıtlarda devletin kuruluşu, Çin egemenliğinin acı tecrübesi ve kağanın halkını doyurma, giydirme sorumluluğu anlatılır; "Türk" adı devlet ve millet adı olarak geçer.',
   'C şıkkı (Yenisey Yazıtları) da Göktürk alfabesiyle yazılmıştır ve Orhun Yazıtları''ndan daha eski kabul edildiği için seçilir. Ancak Yenisey Yazıtları çoğunlukla Kırgızlara ait kısa mezar taşlarıdır; Kül Tigin, Bilge Kağan ve Tonyukuk adına dikilen anıt yazıtlar Orhun Yazıtları''dır. A ve E şıkları ise İslamiyet sonrası Karahanlı dönemi eserleridir.',
   62, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tar-03 · #63 · İslamiyet Öncesi Türk Tarihi
  ('98f85ebb-3e75-547b-aaac-b7bf330951ef'::uuid, 'Tarih', 'İslamiyet Öncesi Türk Tarihi', 'mock_exam', 2,
   'Uygurlar, Mani dinini benimsedikten sonra yerleşik hayata geçen ilk Türk topluluğu olarak kabul edilir.

Aşağıdakilerden hangisi Uygurların yerleşik hayata geçtiğinin kanıtı olarak gösterilemez?',
   '{"options":["Tapınak ve saray gibi kalıcı mimari eserler yapmaları","Matbaayı kullanmaları","Tarım ve ticaretle uğraşmaları","Kâğıt üretip kullanmaları","Kendilerine ait bir alfabe kullanmaları"],"correctIndex":4}'::jsonb,
   'Kalıcı yapılar inşa etmek, tarımla uğraşmak, matbaa atölyeleri kurmak ve kâğıt üretmek ancak bir yerde sürekli yaşayan toplulukların yapabileceği işlerdir. Alfabe kullanımı ise yerleşikliğin kanıtı değildir: Göktürkler göçebe bir yaşam sürmelerine rağmen kendi alfabelerini kullanmıştır.',
   'B şıkkı (matbaa), yalnızca yazı kültürüyle ilgili bir gelişme gibi göründüğü için "yerleşiklikle ilgisi yok" denilerek işaretlenir. Oysa matbaa; sabit atölye, kâğıt üretimi ve basılı eserlerin saklanması gerektirir, yani yerleşik hayatın ürünüdür. Göçebe Göktürklerin de kullandığı alfabe ise yerleşiklik için kanıt olamaz.',
   63, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tar-04 · #64 · İlk Türk-İslam Devletleri
  ('49a8bda9-c793-5572-b8e7-f745b425d0f9'::uuid, 'Tarih', 'İlk Türk-İslam Devletleri', 'mock_exam', 2,
   'Karahanlılar döneminde Kaşgarlı Mahmut tarafından yazılan Divanü Lügati''t-Türk''ün yazılış amacı aşağıdakilerden hangisidir?',
   '{"options":["Hükümdarlara devlet yönetimi hakkında öğüt vermek","İslam dininin temel inançlarını Türklere anlatmak","Türk devletlerinin tarihini kronolojik olarak aktarmak","Araplara Türkçeyi öğretmek ve Türkçenin Arapça kadar zengin bir dil olduğunu göstermek","Fars şiir geleneğini Türk edebiyatına aktarmak"],"correctIndex":3}'::jsonb,
   'Divanü Lügati''t-Türk, Kaşgarlı Mahmut''un 11. yüzyılda Araplara Türkçeyi öğretmek amacıyla yazdığı Türkçe-Arapça bir sözlüktür. Eserde Türk boyları, yaşadıkları yerler, gelenekleri, atasözleri ve şiirlerinden örnekler verilir; Türkçenin Arapçadan geri kalmadığı gösterilmeye çalışılır. Eser Abbasi halifesine sunulmuştur.',
   'A şıkkı, aynı dönemin diğer büyük eseri olan Yusuf Has Hacip''in Kutadgu Bilig''iyle karıştıran adayı yakalar. Hükümdara devlet yönetimi hakkında öğüt veren eser Kutadgu Bilig''dir (siyasetname). Divanü Lügati''t-Türk ise bir sözlüktür ve dil öğretimini amaçlar.',
   64, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tar-05 · #65 · İlk Türk-İslam Devletleri
  ('2801b4d8-3502-58dd-bf77-e59af3079eeb'::uuid, 'Tarih', 'İlk Türk-İslam Devletleri', 'mock_exam', 1,
   'Büyük Selçuklu Sultanı Alparslan ile Bizans İmparatoru Romen Diyojen arasında 1071 yılında yapılan Malazgirt Meydan Muharebesi''nin en önemli sonucu aşağıdakilerden hangisidir?',
   '{"options":["Anadolu''nun kapılarının Türklere açılması","İstanbul''un fethedilmesi","Haçlı Seferleri''nin sona ermesi","Abbasi Halifeliği''nin ortadan kalkması","Büyük Selçuklu Devleti''nin kurulması"],"correctIndex":0}'::jsonb,
   'Malazgirt Zaferi''yle Bizans''ın Anadolu''daki savunma gücü kırılmış, Anadolu''nun kapıları Türklere açılmış ve Anadolu''nun Türkleşmesi hızlanmıştır. Bu zaferin ardından Anadolu''da ilk Türk beylikleri kurulmuştur.',
   'E şıkkı, Büyük Selçuklu Devleti''nin kuruluşunu sağlayan savaşla karıştıran adayı yakalar. Büyük Selçuklu Devleti 1040 Dandanakan Savaşı''nda Gaznelilere karşı kazanılan zaferle kurulmuştur; Malazgirt (1071) ise Anadolu''nun yurt edinilmesinin başlangıcıdır.',
   65, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tar-06 · #66 · İlk Türk-İslam Devletleri
  ('3ee0d26a-3753-53e0-98ce-015842aa142d'::uuid, 'Tarih', 'İlk Türk-İslam Devletleri', 'mock_exam', 3,
   'Türkiye Selçuklu Devleti''nde 13. yüzyılın başlarından itibaren şu uygulamalar görülmüştür:

I. Ticaret yolları üzerinde belirli aralıklarla kervansaraylar yapılmıştır.
II. Tüccarların yolda uğradıkları zararları devletin karşıladığı bir sigorta uygulaması başlatılmıştır.
III. Antalya, Sinop ve Alanya alınarak Akdeniz ile Karadeniz''de limanlar elde edilmiştir.
IV. Venedik ve Ceneviz gibi devletlerle ticaret antlaşmaları imzalanmıştır.

Bu uygulamalar birlikte değerlendirildiğinde aşağıdakilerden hangisinin göstergesidir?',
   '{"options":["Toprakların ikta sistemiyle askerî beylere dağıtıldığının","Transit ticaretin bir devlet politikası olarak desteklendiğinin","Akdeniz''de mutlak bir deniz üstünlüğü kurulduğunun","Haçlı Seferleri''ne karşı savunma hattı oluşturulduğunun","Bizans ile kalıcı bir barış sağlandığının"],"correctIndex":1}'::jsonb,
   'Kervansaraylar tüccarların güvenli konaklamasını, devlet sigortası ticari riskin devletçe üstlenilmesini, liman kentlerinin alınması deniz ticaretine açılmayı, Venedik ve Cenevizlilerle yapılan antlaşmalar ise dış ticaretin düzenlenmesini sağlamıştır. Dört uygulamanın ortak paydası, Anadolu''dan geçen transit ticaretin devletçe planlı biçimde desteklenmesidir.',
   'C şıkkı, III. öncüldeki liman kentlerinin alınmasını tek başına değerlendirip "deniz üstünlüğü" sonucuna giden adayı yakalar. Limanların alınması ticarete açılmayı gösterir; Türkiye Selçukluları Akdeniz''de mutlak bir deniz egemenliği kurmamıştır. Öncüllü sorularda yalnızca tüm öncüllerin birlikte desteklediği yargıyı seçin.',
   66, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tar-07 · #67 · Osmanlı Kültür ve Uygarlığı
  ('d98f25d0-ba1c-5a74-b3b4-62681e28202f'::uuid, 'Tarih', 'Osmanlı Kültür ve Uygarlığı', 'mock_exam', 1,
   'Orhan Bey döneminde gerçekleşen ve Osmanlıların Rumeli''de toprak kazanmaya başlamasını sağlayan ilk gelişme aşağıdakilerden hangisidir?',
   '{"options":["Çimpe Kalesi''nin alınması","Sırpsındığı Savaşı","I. Kosova Savaşı","Niğbolu Savaşı","Varna Savaşı"],"correctIndex":0}'::jsonb,
   '1353 yılında Bizans''taki taht mücadelesinde yardım karşılığı Çimpe Kalesi Osmanlılara verilmiştir. Bu kale Osmanlıların Rumeli''deki ilk toprağı olmuş ve Balkanlara yerleşmenin üssü hâline gelmiştir.',
   'B şıkkı (Sırpsındığı, 1364), Osmanlıların Rumeli''de Haçlılarla yaptığı ilk savaş olduğu için "ilk" ifadesi nedeniyle seçilir. Ancak bu savaş I. Murat dönemindedir ve Osmanlı zaten Rumeli''ye geçmiş durumdadır. Rumeli''deki ilk toprak kazanımı Orhan Bey dönemindeki Çimpe Kalesi''dir.',
   67, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tar-08 · #68 · Osmanlı Kültür ve Uygarlığı
  ('d7941232-a523-5d7e-8208-4dbd9aed163e'::uuid, 'Tarih', 'Osmanlı Kültür ve Uygarlığı', 'mock_exam', 2,
   'Aşağıdakilerden hangisi İstanbul''un fethinin (1453) Osmanlı Devleti açısından değil, dünya ve Avrupa tarihi açısından ortaya çıkan sonuçlarındandır?',
   '{"options":["Osmanlı''da merkezî otoritenin güçlenmesi","Karadeniz ticaret yollarının Osmanlı denetimine geçmesi","Orta Çağ''ın sona erip Yeni Çağ''ın başlaması","Anadolu ile Rumeli toprakları arasında bütünlüğün sağlanması","Osmanlı''nın imparatorluk niteliği kazanması"],"correctIndex":2}'::jsonb,
   'İstanbul''un fethi, birçok tarihçiye göre Orta Çağ''ı kapatıp Yeni Çağ''ı başlatan olaydır; bu sonuç dünya tarihi ölçeğindedir. Bizans''ın sona ermesi, topun surları aşmasıyla feodalitenin zayıflaması ve İstanbul''dan İtalya''ya göç eden bilginlerin Rönesans''a katkısı da bu kapsamdadır. Diğer seçenekler Osmanlı Devleti''ni doğrudan ilgilendiren sonuçlardır.',
   'B şıkkı (Karadeniz ticaret yolları), Avrupalı tüccarları da etkilediği için evrensel sonuç sanılır. Ancak bu sonuç Osmanlı''nın ekonomik denetim alanını genişleten, devletin kendisiyle ilgili bir sonuçtur. Avrupa''nın yeni ticaret yolları aramasıyla bağlantılı da olsa, sorudaki "çağ değişimi" niteliğinde değildir.',
   68, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tar-09 · #69 · Osmanlı Kültür ve Uygarlığı
  ('2442c369-1d87-5b4a-91de-ca145a90aa63'::uuid, 'Tarih', 'Osmanlı Kültür ve Uygarlığı', 'mock_exam', 2,
   'Klasik dönem Divan-ı Hümayun''unda; padişah adına yazılan fermanlara padişahın imzası olan tuğrayı çeken, devletin iç ve dış yazışmalarını yürüten ve tımar kayıtlarını tutan üye aşağıdakilerden hangisidir?',
   '{"options":["Nişancı","Defterdar","Kazasker","Reisülküttap","Şeyhülislam"],"correctIndex":0}'::jsonb,
   'Nişancı, fermanlara tuğra çeker, devletin yazışmalarını yürütür ve tımar kayıtlarının (tahrir defterlerinin) tutulmasından sorumludur. Defterdar mali işlerden, kazasker hukuk ve eğitim işlerinden sorumludur. Şeyhülislam klasik dönemde Divan-ı Hümayun''un asıl üyesi değildir.',
   'D şıkkı (Reisülküttap), yazışma işleriyle bilindiği için seçilir. Ancak reisülküttap klasik dönemde nişancıya bağlı katiplerin başıdır; zamanla dış işlerinden sorumlu bir görevli olmuştur. Tuğra çekmek ve tımar kayıtlarını tutmak nişancının görevidir.',
   69, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tar-10 · #70 · Osmanlı Kültür ve Uygarlığı
  ('ac8e03e5-87f1-5f67-bc33-09d4d40f74d5'::uuid, 'Tarih', 'Osmanlı Kültür ve Uygarlığı', 'mock_exam', 2,
   'Osmanlı Devleti''nde dirlik sisteminin bir türü olan tımar sisteminde, belirli bir bölgenin vergi geliri hizmet karşılığında sipahiye bırakılırdı.

Aşağıdakilerden hangisi tımar sisteminin sağladıklarından biri değildir?',
   '{"options":["Hazineye düzenli ve doğrudan nakit gelir girmesi","Devlet hazinesinden para harcanmadan büyük bir atlı ordu beslenmesi","Taşrada güvenlik ve asayişin sağlanması","Toprağın boş bırakılmayarak üretimin sürekliliğinin sağlanması","Fethedilen bölgelerde merkezî otoritenin güçlenmesi"],"correctIndex":0}'::jsonb,
   'Tımar sisteminde dirlik sahibi sipahi, vergiyi doğrudan kendisi toplar ve bu gelirle cebelü (atlı asker) yetiştirir. Bu nedenle vergi hazineye nakit olarak girmez; sistem hazineye yük olmadan ordu beslemeyi, taşrada güvenliği, üretimin sürekliliğini ve merkezî otoritenin taşrada temsil edilmesini sağlar. Hazineye peşin nakit gelir sağlayan uygulama ise iltizamdır.',
   'B şıkkı, tımarlı sipahilerin "devlet askeri" olmasından dolayı devlet hazinesine yük olduğu sanılarak işaretlenir. Oysa tımarlı sipahiler vergi geliriyle beslenir; devlet hazinesinden maaş almazlar. Hazineye doğrudan nakit girişi tımarın değil, iltizam sisteminin özelliğidir.',
   70, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tar-11 · #71 · Osmanlı Kültür ve Uygarlığı
  ('16b9e61a-2a91-5464-9c24-c15cf6e384cc'::uuid, 'Tarih', 'Osmanlı Kültür ve Uygarlığı', 'mock_exam', 3,
   'Osmanlı Devleti''nde Kapıkulu askerleriyle ilgili şu bilgiler veriliyor:

I. Doğrudan padişaha bağlı, sürekli (daimi) askerlerdir.
II. Devşirme sistemiyle yetiştirilirler.
III. Taşrada tımar karşılığında askerlik yaparlar.
IV. Maaşlarını üç ayda bir ulufe olarak alırlar.

Bu bilgilerden hangileri doğrudur?',
   '{"options":["I ve II","I, II ve IV","I, III ve IV","II, III ve IV","I, II, III ve IV"],"correctIndex":1}'::jsonb,
   'Kapıkulu askerleri padişaha bağlı, sürekli ve maaşlı askerlerdir (I doğru). Acemi Oğlanlar Ocağı ve Enderun aracılığıyla devşirme sistemiyle yetiştirilirler (II doğru). Maaşlarını üç ayda bir ulufe adıyla devlet hazinesinden alırlar (IV doğru). Taşrada tımar karşılığında askerlik yapanlar ise tımarlı sipahilerdir (III yanlış).',
   'A şıkkı, IV. öncüldeki "üç ayda bir" ayrıntısından emin olamayan ve yalnızca kesin bildiklerini seçen adayı yakalar. Ulufe, Kapıkulu askerlerinin üç ayda bir aldığı maaştır ve bu bilgi doğrudur. E şıkkı ise "Osmanlı askeri" genellemesiyle tımarlı sipahileri de Kapıkulu sanan adayın tercihidir.',
   71, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tar-12 · #72 · Osmanlı Kültür ve Uygarlığı
  ('a7f02237-a3ed-51b8-b1e1-21ccc0c7c686'::uuid, 'Tarih', 'Osmanlı Kültür ve Uygarlığı', 'mock_exam', 2,
   'Osmanlı Devleti''nde üreticiyi ve tüketiciyi korumak amacıyla mal fiyatlarının üst sınırının devlet tarafından belirlenmesi uygulamasına ne ad verilir?',
   '{"options":["İltizam","Müsadere","Gedik","Ahilik","Narh"],"correctIndex":4}'::jsonb,
   'Narh, Osmanlı''da kadı ve esnaf temsilcilerinin görüşüyle malların satış fiyatının en üst sınırının belirlenmesidir. Amaç tüketiciyi aşırı fiyattan, üreticiyi de haksız rekabetten korumaktır. Narha uymayanlar muhtesip tarafından denetlenir ve cezalandırılırdı.',
   'C şıkkı (gedik), esnaf düzeniyle ilgili bir kavram olduğu için seçilir. Gedik, bir meslekte dükkân açma ve zanaat icra etme hakkıdır; esnaf sayısını sınırlayarak rekabeti düzenler ama fiyat belirlemez. D şıkkı (ahilik) ise esnaf örgütlenmesinin adıdır, fiyat uygulamasının değil.',
   72, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tar-13 · #73 · Osmanlı Kültür ve Uygarlığı
  ('29cc11bb-e678-5e1d-92b4-35f7f6243518'::uuid, 'Tarih', 'Osmanlı Kültür ve Uygarlığı', 'mock_exam', 2,
   'Mimar Sinan''ın "ustalık eserim" olarak nitelendirdiği, Edirne''de bulunan ve 2011 yılında UNESCO Dünya Mirası Listesi''ne alınan cami aşağıdakilerden hangisidir?',
   '{"options":["Selimiye Camii","Süleymaniye Camii","Şehzade Camii","Sultanahmet Camii","Üç Şerefeli Camii"],"correctIndex":0}'::jsonb,
   'Mimar Sinan, İstanbul''daki Şehzade Camii''ni çıraklık, Süleymaniye Camii''ni kalfalık, Edirne''deki Selimiye Camii''ni ise ustalık eseri olarak nitelendirmiştir. Selimiye Camii ve Külliyesi 2011''de UNESCO Dünya Mirası Listesi''ne alınmıştır.',
   'E şıkkı (Üç Şerefeli Camii) da Edirne''dedir ve Osmanlı mimarisinin önemli bir eseridir; "Edirne" ipucuna takılan aday bu şıkka gider. Ancak Üç Şerefeli Camii II. Murat döneminde, Mimar Sinan''dan önce yapılmıştır. B şıkkı (Süleymaniye) ise Sinan''ın kalfalık eseridir.',
   73, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tar-14 · #74 · Osmanlı Dağılma Dönemi
  ('90cd0afb-4119-58a5-bcf0-848db538f8ad'::uuid, 'Tarih', 'Osmanlı Dağılma Dönemi', 'mock_exam', 2,
   'Aşağıdakilerden hangisi Lale Devri''nde (1718-1730) gerçekleştirilen yeniliklerden biri değildir?',
   '{"options":["İbrahim Müteferrika''nın Türk matbaasını kurması","İstanbul''da yangınlara karşı Tulumbacı Ocağı''nın kurulması","Avrupa''ya geçici elçiler gönderilmesi","Çiçek aşısının uygulanmaya başlanması","Nizam-ı Cedit ordusunun kurulması"],"correctIndex":4}'::jsonb,
   'Lale Devri''nde matbaa kurulmuş, Tulumbacı Ocağı oluşturulmuş, Avrupa''ya geçici elçiler gönderilmiş ve çiçek aşısı uygulanmaya başlanmıştır. Nizam-ı Cedit ordusu ise III. Selim döneminde (1789-1807) kurulmuştur.',
   'C şıkkı, III. Selim döneminde Avrupa başkentlerinde açılan DAİMİ elçiliklerle karıştırılarak işaretlenir. Lale Devri''nde gönderilen elçiler geçicidir; bu yüzden C şıkkı Lale Devri''ne aittir. "Geçici" ve "daimi" elçilik ayrımı bu dönemin en sık sorulan tuzağıdır.',
   74, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tar-15 · #75 · Osmanlı Dağılma Dönemi
  ('e9bdce54-a739-5854-b58c-a41d1bc285a4'::uuid, 'Tarih', 'Osmanlı Dağılma Dönemi', 'mock_exam', 1,
   'Osmanlı Devleti''nde kanun üstünlüğü ilkesinin ilk kez kabul edildiği, can, mal ve namus güvenliğinin herkes için güvence altına alındığı belge aşağıdakilerden hangisidir?',
   '{"options":["Tanzimat Fermanı","Sened-i İttifak","Islahat Fermanı","Kanun-i Esasi","Mecelle"],"correctIndex":0}'::jsonb,
   '1839''da ilan edilen Tanzimat Fermanı''yla padişah, kendi yetkilerinin üstünde bir hukuk düzenini tanımış; kanun üstünlüğü ilkesi ilk kez kabul edilmiştir. Fermanda herkesin can, mal ve namus güvenliğinin sağlanacağı, yargılamanın açık yapılacağı ve vergilerin gelire göre alınacağı belirtilmiştir.',
   'B şıkkı (Sened-i İttifak, 1808), padişahın yetkilerinin ilk kez sınırlandırıldığı belge olarak bilindiği için kanun üstünlüğüyle karıştırılır. Sened-i İttifak padişahın yetkilerini âyanlar lehine sınırlamıştır; "kanun üstünlüğü" ilkesi ise ilk kez Tanzimat Fermanı''yla kabul edilmiştir.',
   75, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tar-16 · #76 · Osmanlı Dağılma Dönemi
  ('99aa231d-3393-58ed-a816-363179857432'::uuid, 'Tarih', 'Osmanlı Dağılma Dönemi', 'mock_exam', 3,
   '1876 yılında ilan edilen Kanun-i Esasi ile ilgili şu yargılar veriliyor:

I. Halk ilk kez seçim yoluyla yönetime katılmıştır.
II. Padişahın yetkileri tamamen kaldırılmıştır.
III. Meclis-i Ayan üyeleri padişah tarafından atanmıştır.
IV. Türk tarihinin ilk anayasasıdır.

Bu yargılardan hangileri doğrudur?',
   '{"options":["I ve II","II ve III","I, II ve IV","I, III ve IV","II, III ve IV"],"correctIndex":3}'::jsonb,
   'Kanun-i Esasi Türk tarihinin ilk anayasasıdır (IV). Bu anayasayla Meclis-i Umumi kurulmuş; Meclis-i Mebusan üyeleri seçimle belirlendiği için halk ilk kez yönetime katılmıştır (I). Meclis-i Ayan üyelerini ise padişah atamıştır (III). Padişah, meclisi açma-kapatma ve sürgün etme gibi geniş yetkilerini korumuştur; yetkileri kaldırılmamıştır (II yanlış).',
   'C şıkkı, "anayasal monarşi" kavramından yola çıkarak padişahın tüm yetkilerinin kaldırıldığını düşünen adayı yakalar. Kanun-i Esasi''de egemenlik hâlâ padişaha aittir ve padişah meclisi kapatabilir; nitekim II. Abdülhamit 1878''de meclisi kapatmıştır. II. öncüldeki "tamamen" ifadesi yargıyı yanlış yapar.',
   76, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tar-17 · #77 · Osmanlı Dağılma Dönemi
  ('45577e79-2707-5b0d-b612-c3130541f833'::uuid, 'Tarih', 'Osmanlı Dağılma Dönemi', 'mock_exam', 2,
   'Trablusgarp Savaşı''nı sona erdiren ve Osmanlı Devleti''nin Kuzey Afrika''daki son toprağını kaybetmesine yol açan antlaşma aşağıdakilerden hangisidir?',
   '{"options":["Bükreş Antlaşması","Londra Antlaşması","İstanbul Antlaşması","Atina Antlaşması","Uşi Antlaşması"],"correctIndex":4}'::jsonb,
   'İtalya''nın 1911''de Trablusgarp''a saldırmasıyla başlayan savaş, Balkan Savaşları''nın başlaması üzerine 1912''de imzalanan Uşi (Ouchy) Antlaşması''yla sona ermiştir. Bu antlaşmayla Trablusgarp İtalya''ya bırakılmış ve Osmanlı''nın Kuzey Afrika''daki varlığı sona ermiştir. On İki Ada da geçici olarak İtalya''ya bırakılmıştır.',
   'B şıkkı (Londra Antlaşması, 1913), aynı dönemde imzalanan ve I. Balkan Savaşı''nı bitiren antlaşma olduğu için karıştırılır. Londra Antlaşması''yla Midye-Enez hattının batısı kaybedilmiştir; Kuzey Afrika ile ilgili değildir. Bükreş, İstanbul ve Atina antlaşmaları da II. Balkan Savaşı sonrasına aittir.',
   77, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tar-18 · #78 · Kurtuluş Savaşı Hazırlık ve Cepheler
  ('e441507f-b0c7-51c7-9ca9-e999df167c5d'::uuid, 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'mock_exam', 1,
   '"Milletin bağımsızlığını yine milletin azim ve kararı kurtaracaktır." ifadesinin yer aldığı ve Kurtuluş Savaşı''nın amacını, gerekçesini ve yöntemini ilk kez ortaya koyan belge aşağıdakilerden hangisidir?',
   '{"options":["Havza Genelgesi","Erzurum Kongresi kararları","Amasya Genelgesi","Sivas Kongresi kararları","Misak-ı Milli"],"correctIndex":2}'::jsonb,
   '22 Haziran 1919''da yayımlanan Amasya Genelgesi''nde vatanın bütünlüğünün ve milletin bağımsızlığının tehlikede olduğu (gerekçe), milletin bağımsızlığını yine milletin azim ve kararının kurtaracağı (yöntem) belirtilmiş; Sivas''ta bir kongre toplanması kararlaştırılmıştır. Bu nedenle Kurtuluş Savaşı''nın gerekçe, amaç ve yönteminin ilk kez belirlendiği belgedir.',
   'A şıkkı (Havza Genelgesi), Amasya Genelgesi''nden hemen önce yayımlandığı için karıştırılır. Havza Genelgesi halkı işgalleri protesto mitingleri düzenlemeye çağırmış, millî bilinci uyandırmayı amaçlamıştır; sorudaki ünlü ifade ise Amasya Genelgesi''ne aittir.',
   78, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tar-19 · #79 · Kurtuluş Savaşı Hazırlık ve Cepheler
  ('61ff5f7a-9a07-5361-81c6-d983eea88458'::uuid, 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'mock_exam', 2,
   'Kurtuluş Savaşı sürecinde yurt genelindeki bütün millî cemiyetlerin "Anadolu ve Rumeli Müdafaa-i Hukuk Cemiyeti" adı altında birleştirildiği kongre aşağıdakilerden hangisidir?',
   '{"options":["Erzurum Kongresi","Balıkesir Kongresi","Alaşehir Kongresi","Sivas Kongresi","Pozantı Kongresi"],"correctIndex":3}'::jsonb,
   '4-11 Eylül 1919''da toplanan Sivas Kongresi''nde yurdun her yerindeki millî cemiyetler Anadolu ve Rumeli Müdafaa-i Hukuk Cemiyeti adı altında birleştirilmiş, manda ve himaye kesin olarak reddedilmiş ve Heyet-i Temsiliye''nin yurdun tamamını temsil etmesi sağlanmıştır.',
   'A şıkkı (Erzurum Kongresi), cemiyetlerin birleştirilmesi kararı orada da alındığı için seçilir. Ancak Erzurum Kongresi''nde yalnızca doğu illerindeki cemiyetler "Şarki Anadolu Müdafaa-i Hukuk Cemiyeti" adı altında birleştirilmiştir. Yurt genelindeki tüm cemiyetlerin birleştirilmesi Sivas Kongresi''nde gerçekleşmiştir.',
   79, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tar-20 · #80 · Kurtuluş Savaşı Hazırlık ve Cepheler
  ('a2981d7b-3f05-5333-ae85-333ed612f4fc'::uuid, 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'mock_exam', 3,
   'Misak-ı Milli ile ilgili şu bilgiler veriliyor:

I. Son Osmanlı Mebusan Meclisi''nde kabul edilmiştir.
II. Siyasi, adli ve mali gelişmemizi engelleyen sınırlamaların (kapitülasyonların) kabul edilmeyeceği belirtilmiştir.
III. Batı Trakya''nın hukuki durumunun halkın serbest oyuyla belirleneceği ifade edilmiştir.
IV. Hatay''ın Türkiye''ye katıldığı ilan edilmiştir.

Bu bilgilerden hangileri doğrudur?',
   '{"options":["I ve II","I, II ve III","I ve IV","II, III ve IV","I, II, III ve IV"],"correctIndex":1}'::jsonb,
   'Misak-ı Milli 28 Ocak 1920''de Son Osmanlı Mebusan Meclisi''nde kabul edilmiştir (I). Kararlarında kapitülasyonların kabul edilmeyeceği (II), Kars, Ardahan, Batum ile Batı Trakya''nın durumunun halkoylamasıyla belirleneceği (III) yer alır. Hatay ise 1939''da Türkiye''ye katılmıştır; Misak-ı Milli''de böyle bir ilan yoktur (IV yanlış).',
   'E şıkkı, Hatay''ın Misak-ı Milli sınırları içinde kabul edilmesini "katılımın ilanı" ile karıştıran adayı yakalar. Hatay Misak-ı Milli sınırları içinde düşünülse de Türkiye''ye katılımı Atatürk''ün ölümünden sonra, 1939''da gerçekleşmiştir. A şıkkı ise III. öncüldeki Batı Trakya halkoylaması maddesini bilmeyen adayın tercihidir.',
   80, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tar-21 · #81 · Kurtuluş Savaşı Hazırlık ve Cepheler
  ('f8a53ee2-a22c-5054-b18f-8af80d6d91c8'::uuid, 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'mock_exam', 2,
   'TBMM tarafından Mustafa Kemal Paşa''ya Mareşal rütbesi ve Gazi unvanı verilmesine neden olan savaş aşağıdakilerden hangisidir?',
   '{"options":["I. İnönü Muharebesi","II. İnönü Muharebesi","Sakarya Meydan Muharebesi","Büyük Taarruz","Kütahya-Eskişehir Muharebeleri"],"correctIndex":2}'::jsonb,
   '23 Ağustos-13 Eylül 1921 tarihleri arasında yapılan Sakarya Meydan Muharebesi''nin kazanılmasıyla TBMM, Mustafa Kemal Paşa''ya Mareşal rütbesi ve Gazi unvanı vermiştir. Bu zaferle Türk ordusu savunmadan taarruza geçme gücü kazanmış; ardından Kars ve Ankara antlaşmaları imzalanmıştır.',
   'E şıkkı (Kütahya-Eskişehir), bu yenilginin ardından Mustafa Kemal Paşa''ya Başkomutanlık yetkisinin verilmesiyle karıştırılır. Başkomutanlık 5 Ağustos 1921''de verilmiştir; Mareşallik ve Gazilik ise Sakarya zaferinin sonucudur. D şıkkı (Büyük Taarruz) ise kesin zafer olduğu için seçilir ama unvan ondan önce verilmiştir.',
   81, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tar-22 · #82 · Kurtuluş Savaşı Hazırlık ve Cepheler
  ('128576c7-33b0-5a01-9c5e-2022017c5d9b'::uuid, 'Tarih', 'Kurtuluş Savaşı Hazırlık ve Cepheler', 'mock_exam', 3,
   'Lozan Barış Antlaşması''nda (1923) çözüme kavuşturulamayan ve Türkiye ile İngiltere arasında ikili görüşmelere bırakılan sorun aşağıdakilerden hangisidir?',
   '{"options":["Kapitülasyonlar","Musul","Batı Trakya","Azınlıklar","Boğazlar"],"correctIndex":1}'::jsonb,
   'Lozan''da Musul konusunda anlaşma sağlanamamış, sorunun dokuz ay içinde Türkiye ile İngiltere arasında ikili görüşmelerle çözülmesi kararlaştırılmıştır. Uzlaşma olmayınca konu Milletler Cemiyeti''ne götürülmüş ve 1926 Ankara Antlaşması''yla Musul Irak''a bırakılmıştır. Kapitülasyonlar kaldırılmış, Batı Trakya Yunanistan''a bırakılmış, azınlıklar konusu Türk vatandaşı olan gayrimüslimler şeklinde çözülmüştür.',
   'E şıkkı (Boğazlar), Lozan''da Türkiye aleyhine çözülen ve sonradan 1936 Montrö Sözleşmesi''yle yeniden düzenlenen bir konu olduğu için "çözülemedi" sanılır. Boğazlar Lozan''da uluslararası bir komisyon kurularak karara bağlanmıştır; ikili görüşmeye bırakılan sorun Musul''dur.',
   82, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tar-23 · #83 · Atatürk İlke ve İnkılapları
  ('76c22a6f-b47b-5821-8e8f-706a33ebdd78'::uuid, 'Tarih', 'Atatürk İlke ve İnkılapları', 'mock_exam', 1,
   '17 Şubat 1926''da kabul edilen; tek eşle evliliği zorunlu kılan, kadına boşanma ve mirasta erkekle eşit haklar tanıyan Türk Medeni Kanunu hangi ülkenin medeni kanunundan uyarlanmıştır?',
   '{"options":["Almanya","İsviçre","İtalya","Fransa","Belçika"],"correctIndex":1}'::jsonb,
   'Türk Medeni Kanunu, İsviçre Medeni Kanunu esas alınarak hazırlanmış ve 17 Şubat 1926''da kabul edilmiştir. Bu kanunla resmî nikâh zorunlu hâle gelmiş, tek eşlilik esas alınmış, kadınlara boşanma, miras ve tanıklıkta erkeklerle eşit haklar tanınmıştır.',
   'C şıkkı (İtalya), aynı yıl kabul edilen Türk Ceza Kanunu''nun İtalya''dan alınmasıyla, A şıkkı (Almanya) ise Ticaret Kanunu''nun Almanya''dan alınmasıyla karıştırılır. Kanun-ülke eşleştirmesinde ezber kuralı: Medeni Kanun İsviçre, Ceza Kanunu İtalya, Ticaret Kanunu Almanya.',
   83, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tar-24 · #84 · Atatürk İlke ve İnkılapları
  ('622b8bf3-0944-5101-8740-6962b8d86ccc'::uuid, 'Tarih', 'Atatürk İlke ve İnkılapları', 'mock_exam', 2,
   '1 Kasım 1928''de Latin harflerine dayalı yeni Türk alfabesinin kabul edilmesinin ardından, okuma yazma bilmeyen yetişkinlere yeni harfleri öğretmek amacıyla 1 Ocak 1929''da açılan kurumlar aşağıdakilerden hangisidir?',
   '{"options":["Halkevleri","Köy Enstitüleri","Millet Mektepleri","Darülfünun","Türk Tarih Kurumu"],"correctIndex":2}'::jsonb,
   'Yeni harflerin kısa sürede halka öğretilmesi amacıyla 1 Ocak 1929''da Millet Mektepleri açılmıştır. Atatürk bu seferberliğin başöğretmeni kabul edilmiş, bu okullarda milyonlarca yetişkin okuma yazma öğrenmiştir.',
   'A şıkkı (Halkevleri), halk eğitimine yönelik başka bir kurum olduğu için seçilir. Halkevleri 1932''de açılmış ve kültürel, sanatsal etkinliklerle halkı eğitmeyi amaçlamıştır. Harf İnkılabı''nın hemen ardından okuma yazma seferberliği için açılan kurum Millet Mektepleri''dir.',
   84, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tar-25 · #85 · Atatürk İlke ve İnkılapları
  ('400e5c75-3ce3-5ca2-9c5e-70490578b3a5'::uuid, 'Tarih', 'Atatürk İlke ve İnkılapları', 'mock_exam', 3,
   'Aşağıda Atatürk dönemine ait bazı gelişmeler verilmiştir:

I. Aşar vergisinin kaldırılması (1925)
II. Birinci Beş Yıllık Sanayi Planı''nın uygulamaya konulması (1933)
III. Saltanatın kaldırılması (1922)

Bu gelişmeler sırasıyla aşağıdaki Atatürk ilkelerinden hangileriyle doğrudan ilişkilidir?',
   '{"options":["Devletçilik – Halkçılık – Laiklik","Halkçılık – İnkılapçılık – Cumhuriyetçilik","Halkçılık – Devletçilik – Cumhuriyetçilik","Milliyetçilik – Devletçilik – Laiklik","Cumhuriyetçilik – Halkçılık – İnkılapçılık"],"correctIndex":2}'::jsonb,
   'Aşar vergisinin kaldırılması, nüfusun büyük çoğunluğunu oluşturan köylünün yükünü hafifletmeyi amaçladığı için halkçılıkla ilişkilidir. 1929 Dünya Ekonomik Bunalımı''nın ardından devletin ekonomide doğrudan yatırımcı olduğu Birinci Beş Yıllık Sanayi Planı devletçiliğin uygulamasıdır. Saltanatın kaldırılması ise egemenliğin kayıtsız şartsız millete geçmesi yolunda cumhuriyetçilikle ilgilidir.',
   'A şıkkı, aşar vergisini ekonomik bir düzenleme olduğu için devletçilikle eşleştiren adayı yakalar. Aşarın kaldırılmasının amacı devletin ekonomiye girmesi değil, köylünün ağır vergi yükünden kurtarılmasıdır; bu yüzden halkçılıkla ilgilidir. Bir inkılabı ilkeyle eşleştirirken "kimin yararına ve hangi amaçla" sorusunu sorun.',
   85, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tar-26 · #86 · Çağdaş Türk ve Dünya Tarihi
  ('982c2c40-1039-54fe-af6b-746476454c12'::uuid, 'Tarih', 'Çağdaş Türk ve Dünya Tarihi', 'mock_exam', 2,
   'Türkiye 18 Şubat 1952''de Kuzey Atlantik Antlaşması Örgütü''ne (NATO) üye olmuştur.

Aşağıdakilerden hangisi Türkiye''nin NATO''ya kabul edilmesinde doğrudan etkili olmuştur?',
   '{"options":["Balkan Antantı''na katılması","Sadabat Paktı''nı imzalaması","Truman Doktrini''ni reddetmesi","Kore Savaşı''na asker göndermesi","Kıbrıs Barış Harekâtı''nı düzenlemesi"],"correctIndex":3}'::jsonb,
   'Türkiye, Birleşmiş Milletler kararı doğrultusunda 1950''de Kore Savaşı''na asker göndermiş ve Batı bloku içindeki kararlılığını göstermiştir. Bu durum, daha önce reddedilen NATO üyelik başvurusunun kabul edilmesinde doğrudan etkili olmuş ve Türkiye 1952''de NATO''ya katılmıştır.',
   'C şıkkı, Truman Doktrini''nin Soğuk Savaş''ın başlangıcıyla ilişkisini bilen ama Türkiye''nin tutumunu karıştıran adayı yakalar. Türkiye Truman Doktrini''ni reddetmemiş, aksine 1947''de bu yardımdan yararlanmıştır. A ve B şıkları ise Atatürk dönemi (1934, 1937) bölgesel paktlardır; E şıkkı 1974''tedir.',
   86, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-tar-27 · #87 · Çağdaş Türk ve Dünya Tarihi
  ('1121f168-95f2-5d9b-9b88-f93cd3976c01'::uuid, 'Tarih', 'Çağdaş Türk ve Dünya Tarihi', 'mock_exam', 1,
   'II. Dünya Savaşı''nın ardından ABD ve SSCB önderliğindeki iki blok arasında doğrudan sıcak çatışmaya dönüşmeden süren; Berlin Duvarı''nın yıkılması (1989) ve SSCB''nin dağılmasıyla (1991) sona eren gerginlik dönemine ne ad verilir?',
   '{"options":["Yumuşama (Detant) Dönemi","Sıcak Barış Dönemi","Sömürgecilik Dönemi","Bloklaşma Öncesi Dönem","Soğuk Savaş Dönemi"],"correctIndex":4}'::jsonb,
   '1947''den 1991''e kadar süren ve iki süper gücün silahlanma, ideoloji ve nüfuz alanı rekabetiyle geçen bu döneme Soğuk Savaş denir. Berlin Duvarı''nın 1989''da yıkılması ve SSCB''nin 1991''de dağılmasıyla sona ermiştir.',
   'A şıkkı (Yumuşama/Detant), Soğuk Savaş''ın içinde yaşanan bir alt dönemdir; 1960''lı yılların sonundan 1970''lerin sonuna kadar bloklar arasındaki gerginliğin azaldığı yılları ifade eder. Soru dönemin tamamını ve sona erişini sorduğu için doğru cevap Soğuk Savaş''tır.',
   87, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-cog-01 · #88 · Türkiye'nin Coğrafi Konumu
  ('7d183fde-80c8-561c-8ec3-fcd7c9211c9c'::uuid, 'Coğrafya', 'Türkiye''nin Coğrafi Konumu', 'mock_exam', 1,
   'Türkiye, 26° ve 45° doğu meridyenleri ile 36° ve 42° kuzey paralelleri arasında yer alır.

Aşağıdakilerden hangisi Türkiye''nin yalnızca meridyen (boylam) değerlerinin doğrudan bir sonucudur?',
   '{"options":["Kuzey Yarım Küre''de yer alması","En doğusu ile en batısı arasında 76 dakikalık yerel saat farkı bulunması","Kuzeye gidildikçe ortalama sıcaklığın azalması","En kuzeyi ile en güneyi arasındaki uzaklığın yaklaşık 666 km olması","Öğle vakti Güneş ışınlarının güneyde kuzeye göre daha büyük açıyla gelmesi"],"correctIndex":1}'::jsonb,
   'Ardışık iki meridyen arasında 4 dakikalık yerel saat farkı vardır. Türkiye 45 - 26 = 19 meridyen aralığı genişliğinde olduğundan doğu ile batı ucu arasında 19 · 4 = 76 dakika yerel saat farkı oluşur. Diğer seçeneklerin tamamı paralel (enlem) değerlerinin sonucudur.',
   'D şıkkı (666 km), "uzaklık" ifadesi nedeniyle boylamla ilişkilendirilir. Oysa bu değer iki paralel arası yaklaşık 111 km''nin 42 - 36 = 6 paralel aralığıyla çarpılmasından bulunur; yani enlemin sonucudur. Boylam farkı yerel saat farkını, enlem farkı ise kuzey-güney uzaklığını ve sıcaklık farkını açıklar.',
   88, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-cog-02 · #89 · Türkiye'nin Coğrafi Konumu
  ('ca723877-2168-514e-b073-11f9542d6211'::uuid, 'Coğrafya', 'Türkiye''nin Coğrafi Konumu', 'mock_exam', 2,
   'Aşağıdakilerden hangisi Türkiye''nin matematik konumuyla değil, özel (göreceli) konumuyla açıklanır?',
   '{"options":["Güneş''in hiçbir zaman tam tepe noktasına (zenit) gelmemesi","Kuzey ve güneyi arasında yıl içinde gün uzunluğu farkı oluşması","Kısa mesafelerde iklim ve bitki örtüsünün belirgin biçimde değişmesi","Doğudaki illerde Güneş''in batıdakilere göre daha erken doğması","Dört mevsimin belirgin biçimde yaşanması"],"correctIndex":2}'::jsonb,
   'Özel konum; yükselti, yer şekilleri, denizlere uzaklık ve dağların uzanışı gibi bir yere özgü özelliklerden kaynaklanır. Türkiye''de dağların kıyıya paralel uzanması ve yükseltinin kısa mesafede değişmesi, kısa mesafelerde iklim ve bitki örtüsü farklılığına yol açar. Zenit, gün uzunluğu, Güneş''in doğuş saati ve dört mevsimin yaşanması ise enlem ve boylam değerleriyle, yani matematik konumla ilgilidir.',
   'E şıkkı (dört mevsim), iklimle ilgili olduğu için özel konum sanılır. Oysa dört mevsimin belirgin yaşanması Türkiye''nin orta kuşakta (ılıman kuşak) bulunmasının, yani enlem değerlerinin sonucudur. İklimdeki "yerel" farklar özel konumla, "genel" kuşak özellikleri matematik konumla açıklanır.',
   89, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-cog-03 · #90 · Türkiye'nin Yer Şekilleri ve İklimi
  ('c1540606-95f6-5255-a5fb-fd8f2a9bd830'::uuid, 'Coğrafya', 'Türkiye''nin Yer Şekilleri ve İklimi', 'mock_exam', 2,
   'Aşağıda Türkiye''deki bazı yer şekilleri ile bunları oluşturan dış kuvvet eşleştirilmiştir.

Bu eşleştirmelerden hangisi yanlıştır?',
   '{"options":["Kapadokya peri bacaları – Akarsu ve sel suları","Pamukkale travertenleri – Karstik süreçler","Kızılırmak Deltası – Rüzgâr","Damlataş Mağarası – Karstik süreçler","Kaçkar Dağları''ndaki sirk gölleri – Buzullar"],"correctIndex":2}'::jsonb,
   'Deltalar, akarsuların taşıdığı malzemeyi denize döküldükleri yerde biriktirmesiyle oluşur; Kızılırmak Deltası (Bafra Ovası) akarsu biriktirmesinin ürünüdür, rüzgârla ilgisi yoktur. Peri bacaları volkanik tüflerin akarsu ve sel suları tarafından aşındırılmasıyla, travertenler ve Damlataş gibi mağaralar karstik süreçlerle, Kaçkarlar''daki sirk gölleri ise eski buzulların aşındırmasıyla oluşmuştur.',
   'A şıkkı (peri bacaları), şekillerin "rüzgâr heykeli" gibi görünmesi nedeniyle yanlış eşleştirme sanılır ve aday bu şıkkı işaretler. Peri bacalarının oluşumunda asıl rol akarsu ve sel sularınındır; rüzgârın payı çok sınırlıdır. Asıl yanlış eşleştirme, tamamen akarsu birikimiyle oluşan deltadır.',
   90, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-cog-04 · #91 · Türkiye'nin Yer Şekilleri ve İklimi
  ('398cd816-3c53-5cf1-ad7c-5681c61dd4b1'::uuid, 'Coğrafya', 'Türkiye''nin Yer Şekilleri ve İklimi', 'mock_exam', 1,
   'Yazları sıcak ve kurak, kışları ılık ve yağışlı geçen; doğal bitki örtüsü maki olan iklim tipi aşağıdaki illerin hangisinde görülür?',
   '{"options":["Rize","Mersin","Erzurum","Konya","Edirne"],"correctIndex":1}'::jsonb,
   'Tanımlanan iklim Akdeniz iklimidir: yazlar sıcak ve kurak, kışlar ılık ve yağışlıdır; bitki örtüsü makidir. Seçeneklerde Akdeniz kıyısında yer alan il Mersin''dir. Rize''de her mevsim yağışlı Karadeniz iklimi, Erzurum''da sert karasal iklim, Konya''da step (bozkır) iklimi, Edirne''de ise karasal ile Akdeniz iklimi arasında geçiş özelliği görülür.',
   'E şıkkı (Edirne), Marmara Bölgesi''nde bulunduğu ve kıyıya yakın sanıldığı için seçilir. Edirne iç kesimde kalır; kışları soğuk ve kar yağışlı geçer, bitki örtüsü maki değildir. Tanımdaki "kışları ılık" ve "maki" ifadeleri yalnızca Akdeniz kıyısını gösterir.',
   91, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-cog-05 · #92 · Türkiye'nin Yer Şekilleri ve İklimi · şekilli
  ('c4bc9144-d99f-5eea-ae22-035497809870'::uuid, 'Coğrafya', 'Türkiye''nin Yer Şekilleri ve İklimi', 'mock_exam', 3,
   'Tabloda Türkiye''deki üç meteoroloji istasyonuna ait uzun yıllık iklim değerleri verilmiştir.

Buna göre I, II ve III numaralı istasyonlar sırasıyla aşağıdaki illerin hangisinde bulunuyor olabilir?',
   '{"options":["Rize – Erzurum – Antalya","Antalya – Konya – Rize","Antalya – Erzurum – Rize","Mersin – Rize – Erzurum","İzmir – Erzurum – Konya"],"correctIndex":2}'::jsonb,
   'I. istasyonda kışlar ılık, yazlar sıcak ve yağış en çok kış mevsimindedir: Akdeniz iklimi (Antalya). II. istasyonda ocak ortalaması −9 °C''dir; bu kadar soğuk kış yüksek Doğu Anadolu platolarında görülür ve yağış ilkbahar ile yaz başında artar (Erzurum). III. istasyonda yıllık yağış 2300 mm''ye ulaşır ve en çok sonbaharda düşer; bu, Doğu Karadeniz kıyısının (Rize) özelliğidir. Doğru sıralama Antalya – Erzurum – Rize''dir.',
   'B şıkkı, II. istasyonu Konya ile eşleştiren adayı yakalar: Konya da karasal iklimdedir ve yağışı azdır. Ancak Konya''da ocak ortalaması 0 °C dolayındadır, yıllık yağış da 350 mm''nin altındadır; −9 °C''lik ocak ortalaması ancak yükseltisi çok fazla olan Erzurum gibi Doğu Anadolu istasyonlarında görülür.',
   92, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 687.5 122" width="687.5" height="122" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" font-family="DM Sans, Arial, sans-serif" font-size="14"><rect x="1" y="1" width="685.5" height="30" fill="currentColor" fill-opacity="0.1" stroke="none"/><rect x="1" y="1" width="685.5" height="120" stroke-width="1.4"/><line x1="1" y1="31" x2="686.5" y2="31" stroke-width="1"/><line x1="1" y1="61" x2="686.5" y2="61" stroke-width="1"/><line x1="1" y1="91" x2="686.5" y2="91" stroke-width="1"/><text x="43.2" y="20.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13" font-weight="600">İstasyon</text><text x="43.2" y="50.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13">I</text><text x="43.2" y="80.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13">II</text><text x="43.2" y="110.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13">III</text><line x1="85.3" y1="1" x2="85.3" y2="121" stroke-width="1"/><text x="165.2" y="20.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13" font-weight="600">Ocak ort. sıcaklık</text><text x="165.2" y="50.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13">10 °C</text><text x="165.2" y="80.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13">−9 °C</text><text x="165.2" y="110.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13">7 °C</text><line x1="245" y1="1" x2="245" y2="121" stroke-width="1"/><text x="332.4" y="20.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13" font-weight="600">Temmuz ort. sıcaklık</text><text x="332.4" y="50.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13">28 °C</text><text x="332.4" y="80.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13">19 °C</text><text x="332.4" y="110.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13">23 °C</text><line x1="419.8" y1="1" x2="419.8" y2="121" stroke-width="1"/><text x="477.1" y="20.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13" font-weight="600">Yıllık yağış</text><text x="477.1" y="50.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13">1050 mm</text><text x="477.1" y="80.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13">450 mm</text><text x="477.1" y="110.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13">2300 mm</text><line x1="534.3" y1="1" x2="534.3" y2="121" stroke-width="1"/><text x="610.4" y="20.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13" font-weight="600">En yağışlı mevsim</text><text x="610.4" y="50.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13">Kış</text><text x="610.4" y="80.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13">İlkbahar</text><text x="610.4" y="110.6" fill="currentColor" stroke="none" text-anchor="middle" font-size="13">Sonbahar</text></svg>', true),
  -- gygk01-cog-06 · #93 · Türkiye'nin Yer Şekilleri ve İklimi
  ('5944fff7-2a1e-5262-890e-f7963e161964'::uuid, 'Coğrafya', 'Türkiye''nin Yer Şekilleri ve İklimi', 'mock_exam', 2,
   'Volkanik set gölleri, bir vadinin ya da çanağın önünün volkanik püskürmelerle çıkan lavlarla kapanması sonucu oluşur.

Aşağıdaki göllerden hangisi bu yolla oluşmuştur?',
   '{"options":["Tuz Gölü","Abant Gölü","Eğirdir Gölü","Bafa Gölü","Van Gölü"],"correctIndex":4}'::jsonb,
   'Van Gölü, Nemrut Dağı''ndan çıkan lavların Muş Ovası yönündeki çıkışı kapatmasıyla oluşmuş volkanik set gölüdür; aynı zamanda Türkiye''nin en büyük gölüdür. Tuz Gölü ve Eğirdir Gölü tektonik, Abant Gölü heyelan set, Bafa Gölü ise Büyük Menderes''in alüvyonlarıyla önü kapanmış alüvyal set gölüdür.',
   'D şıkkı (Bafa Gölü), "set gölü" ifadesinden dolayı seçilir; Bafa da bir set gölüdür ancak seti lav değil, Büyük Menderes''in taşıdığı alüvyonlar oluşturur. Set gölü sorularında "seti oluşturan malzemeye" bakın: lav → volkanik set, alüvyon → alüvyal set, heyelan → heyelan set.',
   93, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-cog-07 · #94 · Türkiye'de Nüfus ve Yerleşme
  ('12c9a624-8e28-5675-a439-e36c85fb59a9'::uuid, 'Coğrafya', 'Türkiye''de Nüfus ve Yerleşme', 'mock_exam', 1,
   'Türkiye''de 2007 yılından bu yana nüfus sayımları, herkesin evde kalmasını gerektiren sayım günü uygulaması yerine hangi yöntemle yapılmaktadır?',
   '{"options":["Beş yılda bir yapılan genel nüfus sayımı","Seçmen kütüklerine dayalı tahmin","Hane halkı örneklem anketi","On yılda bir yapılan genel nüfus sayımı","Adrese Dayalı Nüfus Kayıt Sistemi (ADNKS)"],"correctIndex":4}'::jsonb,
   'Türkiye''de son klasik (sokağa çıkma yasaklı) genel nüfus sayımı 2000 yılında yapılmıştır. 2007''den itibaren nüfus, Adrese Dayalı Nüfus Kayıt Sistemi ile kayıtlardan her yıl belirlenmekte ve TÜİK tarafından yıllık olarak açıklanmaktadır.',
   'A şıkkı, Türkiye''de 1935-1990 yılları arasında genel nüfus sayımlarının beş yılda bir yapılmasını hatırlayan adayı yakalar. Bu uygulama sona ermiştir; günümüzde nüfus, ADNKS ile her yıl belirlenir.',
   94, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-cog-08 · #95 · Türkiye'de Nüfus ve Yerleşme
  ('09678e70-0af8-519b-af0d-4b8ca661c172'::uuid, 'Coğrafya', 'Türkiye''de Nüfus ve Yerleşme', 'mock_exam', 2,
   'Göçü açıklarken kişiyi bulunduğu yerden ayrılmaya zorlayan "itici" etkenler ile gidilecek yeri cazip kılan "çekici" etkenler birbirinden ayrılır.

Aşağıdakilerden hangisi Türkiye''de kırdan kente göçün itici etkenlerindendir?',
   '{"options":["Kentlerde iş olanaklarının fazla olması","Eğitim ve sağlık hizmetlerinin kentlerde daha nitelikli olması","Sanayi tesislerinin kentlerde yoğunlaşması","Tarımda makineleşmeyle kırsal kesimde iş gücü ihtiyacının azalması","Kentlerde sosyal ve kültürel olanakların çeşitli olması"],"correctIndex":3}'::jsonb,
   'İtici etkenler göç verilen yerdeki olumsuzluklardır. Tarımda makineleşme kırsal kesimde iş gücüne olan ihtiyacı azaltmış ve köyde iş bulamayan nüfusu göçe itmiştir. Diğer seçeneklerin tamamı kentin sunduğu olanaklardır, yani çekici etkenlerdir.',
   'C şıkkı (sanayinin kentlerde yoğunlaşması), kırsaldaki iş azlığıyla aynı sonuca götürdüğü için itici etken sanılır. Ancak bu etken kentte bulunan bir olanaktır, yani çekicidir. Etkenin nerede bulunduğuna bakın: kırdaki olumsuzluk iticidir, kentteki olanak çekicidir.',
   95, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-cog-09 · #96 · Türkiye'de Nüfus ve Yerleşme
  ('489b7645-787d-5743-89f9-f63812478248'::uuid, 'Coğrafya', 'Türkiye''de Nüfus ve Yerleşme', 'mock_exam', 3,
   'Türkiye''deki bazı kır yerleşmesi tipleriyle ilgili şu bilgiler veriliyor:

I. Köye bağlı olup tarım alanları köye uzak olan ailelerin özellikle ekim ve hasat dönemlerinde kullandığı, zamanla köy hâline gelebilen küçük yerleşmedir.
II. Doğu ve Güneydoğu Anadolu''da hayvancılıkla uğraşan birkaç ailenin oluşturduğu, sürekli ya da geçici olarak kullanılan küçük yerleşmedir.
III. Yaz aylarında hayvanları otlatmak ve serinlemek amacıyla yükseltisi fazla olan yerlerde kurulan geçici yerleşmedir.

Bu bilgiler sırasıyla aşağıdaki yerleşme tiplerinin hangisine aittir?',
   '{"options":["Mezra – Kom – Yayla","Kom – Mezra – Yayla","Mezra – Yayla – Kom","Çiftlik – Kom – Ağıl","Yayla – Mezra – Kom"],"correctIndex":0}'::jsonb,
   'I. tanım mezradır: köye bağlıdır, tarım faaliyetleri için kurulur ve nüfusu artınca köy olabilir. II. tanım komdur: Doğu ve Güneydoğu Anadolu''da hayvancılıkla geçinen birkaç ailenin oluşturduğu yerleşmedir. III. tanım yayladır: yazın hayvan otlatmak ve serinlemek amacıyla yüksek yerlerde kurulan geçici yerleşmedir.',
   'B şıkkı, mezra ile komun yerini karıştıran adayı yakalar; ikisi de "köyden küçük" yerleşmelerdir. Ayırt edici ölçüt ekonomik faaliyettir: mezra tarım (ekim-biçim), kom hayvancılık amaçlıdır. C şıkkı ise "geçici kullanılan" ifadesi nedeniyle II. tanımı yayla sanan adayın tercihidir; ancak tanımda bölge adı (Doğu ve Güneydoğu Anadolu) komu işaret eder.',
   96, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-cog-10 · #97 · Türkiye'de Tarım ve Hayvancılık
  ('2d26bfc1-5e51-5a69-8ed7-ce632c80649a'::uuid, 'Coğrafya', 'Türkiye''de Tarım ve Hayvancılık', 'mock_exam', 1,
   'Yetişme döneminin her mevsiminde bol yağış isteyen; nemli, ılıman iklimi ve asitli toprakları seven bu tarım ürünü Türkiye''de yalnızca Doğu Karadeniz kıyılarında yetiştirilir.

Sözü edilen tarım ürünü aşağıdakilerden hangisidir?',
   '{"options":["Fındık","Çay","Pamuk","Zeytin","Turunçgiller"],"correctIndex":1}'::jsonb,
   'Çay, her mevsim yağış alan nemli iklimi ve asitli toprakları ister; donlara karşı hassastır. Türkiye''de bu koşullar yalnızca Doğu Karadeniz kıyılarında (Rize, Artvin, Trabzon) bir arada bulunduğu için üretim burada yoğunlaşmıştır.',
   'A şıkkı (fındık), Karadeniz''in simge ürünü olduğu için işaretlenir. Ancak fındık yalnızca Doğu Karadeniz''de değil, Batı Karadeniz''de (Düzce, Sakarya) de yaygın olarak yetiştirilir ve asitli toprak koşulu aramaz. "Yalnızca Doğu Karadeniz" ve "asitli toprak" ipuçları çayı gösterir.',
   97, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-cog-11 · #98 · Türkiye'de Tarım ve Hayvancılık
  ('e2483195-2d1e-5339-9427-857dd1a6fd97'::uuid, 'Coğrafya', 'Türkiye''de Tarım ve Hayvancılık', 'mock_exam', 2,
   'Aşağıdakilerden hangisi Türkiye''de tarımda birim alandan elde edilen verimi artırmaya yönelik bir uygulama değildir?',
   '{"options":["Sertifikalı tohum kullanımının yaygınlaştırılması","Sulanan tarım alanlarının artırılması","Nadasa bırakılan alanların azaltılması","Tarım arazilerinin miras yoluyla küçük parçalara bölünmesi","Toprak analizine göre gübreleme yapılması"],"correctIndex":3}'::jsonb,
   'Arazilerin miras yoluyla küçük parçalara bölünmesi makineli tarımı zorlaştırır, üretim maliyetini artırır ve verimi düşürür; bu yüzden verimi artıran bir uygulama değildir. Sertifikalı tohum, sulama, analize dayalı gübreleme ve nadas alanlarının azaltılması ise verimi ve üretimi artırır.',
   'C şıkkı (nadasın azaltılması), nadasın toprağı dinlendirdiği bilindiği için verimi düşüren bir uygulama sanılır. Oysa nadas, toprağın bir yıl boş bırakılması demektir; ekim nöbeti, sulama ve gübrelemeyle nadas alanlarının azaltılması üretimi artırır. Yanlış olan, toprağı parçalayarak verimi düşüren miras bölünmesidir.',
   98, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-cog-12 · #99 · Türkiye'de Tarım ve Hayvancılık
  ('50d08d68-96fb-52eb-9b71-531521ba3caa'::uuid, 'Coğrafya', 'Türkiye''de Tarım ve Hayvancılık', 'mock_exam', 2,
   'Doğu Anadolu Bölgesi''nin yüksek platolarında büyükbaş hayvancılığın (özellikle besi ve süt sığırcılığının) yaygın olması aşağıdakilerden hangisiyle açıklanır?',
   '{"options":["Yaz yağışlarıyla gelişen gür çayır ve otlakların bulunması","Kışların ılık ve kısa geçmesi","Nüfus yoğunluğunun fazla olması","Tarım alanlarının geniş ve verimli olması","Ormanların geniş alanlar kaplaması"],"correctIndex":0}'::jsonb,
   'Doğu Anadolu''nun yüksek kesimlerinde yağışlar ilkbahar ve yaz başında artar; bu durum gür çayırların gelişmesini sağlar. Büyükbaş hayvanlar bol ve sulu ota ihtiyaç duyduğu için bu çayırlar besi hayvancılığına uygundur. İç Anadolu''da ise yaz kuraklığıyla sararan bozkırlar küçükbaş (koyun) hayvancılığına uygundur.',
   'D şıkkı, hayvancılığın tarımla birlikte düşünülmesinden dolayı seçilir. Doğu Anadolu''da kışların uzun ve sert geçmesi, yükseltinin fazla olması tarımı sınırlar; hayvancılığın öne çıkmasının nedeni geniş tarım alanları değil, yaz yağışlarıyla beslenen çayırlardır. B şıkkı ise bölgenin sert kışlarıyla tamamen çelişir.',
   99, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-cog-13 · #100 · Madenler ve Enerji Kaynakları
  ('c06fda29-7e62-531f-a042-418e7abaa9d0'::uuid, 'Coğrafya', 'Madenler ve Enerji Kaynakları', 'mock_exam', 2,
   'Dünya rezervlerinin yaklaşık üçte ikisinden fazlası Türkiye''de bulunan; Eskişehir (Kırka), Balıkesir (Bigadiç) ve Kütahya (Emet) çevresinde çıkarılan, cam, seramik, deterjan ve uzay sanayisinde kullanılan maden aşağıdakilerden hangisidir?',
   '{"options":["Krom","Linyit","Demir","Bor","Bakır"],"correctIndex":3}'::jsonb,
   'Bor, dünya rezervlerinin yaklaşık %70''inin Türkiye''de bulunduğu stratejik bir madendir. Başlıca yatakları Eskişehir-Kırka, Balıkesir-Bigadiç, Kütahya-Emet ve Bursa-Kestelek çevresindedir. Cam elyafı, seramik, temizlik ürünleri, tarım ve uzay-havacılık sanayisinde kullanılır.',
   'A şıkkı (krom), Türkiye''nin dünyada önde gelen üreticisi olduğu bir maden olduğu için seçilir; ancak krom başta Elazığ (Guleman) ve Muğla (Fethiye) çevresinde çıkarılır. Soruda verilen Kırka, Bigadiç ve Emet yalnızca bor yataklarıyla bilinir.',
   100, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-cog-14 · #101 · Madenler ve Enerji Kaynakları
  ('061f4308-409e-5ac6-ad0e-6b6ea068d33b'::uuid, 'Coğrafya', 'Madenler ve Enerji Kaynakları', 'mock_exam', 1,
   'Yer altında yüksek sıcaklıktaki su ve buhardan yararlanılarak elektrik üretilen bu yenilenebilir enerji kaynağının Türkiye''deki en önemli santralleri Denizli (Sarayköy) ve Aydın (Germencik) çevresindedir.

Sözü edilen enerji kaynağı aşağıdakilerden hangisidir?',
   '{"options":["Hidroelektrik","Rüzgâr","Güneş","Termik","Jeotermal"],"correctIndex":4}'::jsonb,
   'Jeotermal enerji, yer altındaki sıcak su ve buharın enerjisinden elde edilir. Türkiye''nin jeotermal potansiyeli fay hatlarının yoğun olduğu Ege''de, özellikle Büyük Menderes ve Gediz grabenlerinde toplanmıştır; ilk jeotermal santral Denizli-Kızıldere''de kurulmuştur.',
   'D şıkkı (termik), "sıcaklık" çağrışımı nedeniyle işaretlenir. Termik santraller kömür, doğal gaz gibi yakıtları yakarak elektrik üretir ve yenilenebilir değildir. Yer altındaki doğal sıcaklıktan yararlanan yenilenebilir kaynak jeotermaldir.',
   101, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-cog-15 · #102 · Madenler ve Enerji Kaynakları
  ('0fd96604-258d-514e-9c88-a3d717484aed'::uuid, 'Coğrafya', 'Madenler ve Enerji Kaynakları', 'mock_exam', 3,
   'Aşağıda Türkiye''deki bazı enerji santralleri ile bunların kurulu olduğu yer veya kullandığı kaynak eşleştirilmiştir.

Bu eşleştirmelerden hangisi yanlıştır?',
   '{"options":["Atatürk Barajı ve HES – Fırat Nehri","Afşin-Elbistan Termik Santrali – Linyit","Akkuyu Nükleer Güç Santrali – Mersin","Kızıldere Jeotermal Santrali – Denizli","Keban Barajı ve HES – Dicle Nehri"],"correctIndex":4}'::jsonb,
   'Keban Barajı, Elazığ''da Fırat Nehri üzerine kurulmuştur; Dicle üzerinde değildir. Atatürk Barajı da Fırat üzerindedir. Afşin-Elbistan (Kahramanmaraş) santralleri yöredeki linyit yataklarını kullanır, Akkuyu Nükleer Güç Santrali Mersin''in Gülnar ilçesinde, Kızıldere Jeotermal Santrali ise Denizli''dedir.',
   'A şıkkı (Atatürk Barajı), Güneydoğu Anadolu Projesi''nde (GAP) hem Fırat hem Dicle üzerinde barajlar bulunduğu için karıştırılır; Atatürk Barajı Fırat üzerindedir ve eşleştirme doğrudur. Dicle üzerindeki büyük barajlar Ilısu ve Batman''dır; Keban ise Fırat''ın ilk büyük barajıdır.',
   102, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-cog-16 · #103 · Sanayi, Ticaret ve Ulaşım
  ('4b9c5201-d495-5aaf-9496-f0459d166c26'::uuid, 'Coğrafya', 'Sanayi, Ticaret ve Ulaşım', 'mock_exam', 2,
   'Bazı sanayi kollarında ham madde kısa sürede bozulduğu veya ağırlığı nedeniyle taşınması pahalı olduğu için fabrikaların ham maddenin üretildiği alanlara yakın kurulması gerekir.

Aşağıdaki sanayi kollarından hangisi bu duruma en uygun örnektir?',
   '{"options":["Otomotiv sanayisi","Çay işleme sanayisi","Elektronik sanayisi","Hazır giyim sanayisi","İlaç sanayisi"],"correctIndex":1}'::jsonb,
   'Yaş çay yaprağı toplandıktan kısa süre sonra işlenmezse bozulur ve kalitesini kaybeder. Bu nedenle çay fabrikaları çayın yetiştirildiği Doğu Karadeniz kıyılarında kurulmuştur. Otomotiv, elektronik, hazır giyim ve ilaç sanayisinde ise iş gücü, sermaye, pazar ve ulaşım olanakları daha belirleyicidir.',
   'D şıkkı (hazır giyim), ham maddesi pamuk olduğu için tarım alanlarına yakın kurulması gereken bir sanayi sanılır. Ancak hazır giyimin ham maddesi işlenmiş kumaş ve iplik olup bozulmaz ve kolay taşınır; bu sanayi daha çok iş gücü ve pazarın bulunduğu büyük kentlerde yoğunlaşır.',
   103, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-cog-17 · #104 · Sanayi, Ticaret ve Ulaşım
  ('b1dbe0f2-7f94-5fa6-89fb-b7fa6622a7ec'::uuid, 'Coğrafya', 'Sanayi, Ticaret ve Ulaşım', 'mock_exam', 2,
   'Türkiye''de demir yolu yapım maliyetinin yüksek olması ve demir yolu ağının uzun yıllar yeterince gelişememesi en çok aşağıdakilerden hangisiyle açıklanır?',
   '{"options":["Nüfusun kıyı bölgelerinde toplanması","Akarsuların düzensiz rejimli olması","Yer şekillerinin engebeli olması","İklimin büyük bölümde kurak olması","Kara sınırlarının uzun olması"],"correctIndex":2}'::jsonb,
   'Türkiye''nin ortalama yükseltisi fazla ve yer şekilleri engebelidir. Demir yolu çok az eğim kabul ettiği için engebeli arazide çok sayıda tünel, viyadük ve köprü gerekir; bu da yapım maliyetini artırır. Bu nedenle ulaşımda daha esnek olan kara yolu öne çıkmıştır.',
   'B şıkkı (akarsuların düzensiz rejimi), Türkiye''de ulaşımla ilgili sık sorulan bir neden olduğu için seçilir. Ancak bu etken akarsuların ulaşıma elverişsiz olmasını (iç su yolu taşımacılığının gelişmemesini) açıklar; demir yolunun maliyetini artıran etken engebeli yer şekilleridir.',
   104, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-cog-18 · #105 · Sanayi, Ticaret ve Ulaşım
  ('54568c2b-0cf9-5a76-9793-db97b64e4374'::uuid, 'Coğrafya', 'Sanayi, Ticaret ve Ulaşım', 'mock_exam', 2,
   'Mersin Limanı, Türkiye''nin dış ticaretinde en çok yük elleçlenen limanlarından biridir.

Aşağıdakilerden hangisi Mersin Limanı''nın dış ticaretteki önemini artıran etkenlerden biri değildir?',
   '{"options":["Boğazlar aracılığıyla Karadeniz ülkelerine doğrudan açılması","Çukurova''nın tarım ve sanayi ürünlerinin bu limandan taşınması","Orta Doğu ülkelerine yakın konumda bulunması","Gülek Boğazı aracılığıyla İç Anadolu''ya bağlanması","Demir yolu bağlantısıyla geniş bir art bölgeye (hinterlant) sahip olması"],"correctIndex":0}'::jsonb,
   'Mersin Limanı Akdeniz kıyısındadır; Karadeniz''e açılmak için Boğazlar''ı kullanan bir liman değildir. Çukurova''nın zengin tarım ve sanayi üretimi, Orta Doğu''ya yakınlık, Toroslar''daki Gülek Boğazı ile İç Anadolu''ya bağlanma ve demir yolu bağlantısıyla oluşan geniş art bölge ise limanın önemini artıran etkenlerdir.',
   'D şıkkı (Gülek Boğazı), "boğaz" sözcüğü nedeniyle deniz yoluyla ilgili sanılır ve A şıkkıyla karıştırılır. Gülek Boğazı Toros Dağları''ndaki bir geçittir; Çukurova''yı ve Mersin Limanı''nı kara ve demir yoluyla İç Anadolu''ya bağlar. Bu yüzden limanın art bölgesini genişleten bir etkendir.',
   105, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-vat-01 · #106 · Temel Hukuk Kavramları
  ('285efbbc-98ce-572e-9c4e-4ac2384fb449'::uuid, 'Vatandaşlık', 'Temel Hukuk Kavramları', 'mock_exam', 1,
   'Hâkim, önündeki uyuşmazlığa uygulanacak kuralı ararken asıl kaynaklara başvurur; bu kaynakların yorumunda ise bağlayıcı olmayan yardımcı kaynaklardan yararlanır.

Buna göre aşağıdakilerden hangisi hukukun yardımcı (tali) kaynaklarındandır?',
   '{"options":["Kanun","Örf ve adet hukuku","Bilimsel görüşler (doktrin)","Cumhurbaşkanlığı kararnamesi","Yönetmelik"],"correctIndex":2}'::jsonb,
   'Hukukun asıl kaynakları yazılı kaynaklar (Anayasa, kanun, Cumhurbaşkanlığı kararnamesi, yönetmelik vb.) ile yazısız kaynak olan örf ve adet hukukudur. Yardımcı kaynaklar ise hâkimi bağlamayan, yalnızca yol gösteren yargı kararları (içtihat) ve bilimsel görüşlerdir (doktrin). Seçeneklerde yardımcı kaynak olarak yalnızca doktrin vardır.',
   'B şıkkı (örf ve adet hukuku), "yazılı olmayan" niteliği nedeniyle yardımcı kaynak sanılır. Oysa örf ve adet hukuku yazısız da olsa ASIL kaynaktır; Türk Medeni Kanunu''nun 1. maddesi, kanunda hüküm yoksa hâkimin örf ve adet hukukuna göre karar vereceğini söyler. "Yazısız" ile "yardımcı" kavramlarını eşitlemeyin.',
   106, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-vat-02 · #107 · Temel Hukuk Kavramları
  ('be353f31-047a-54d9-99a0-17a3be1bd5e0'::uuid, 'Vatandaşlık', 'Temel Hukuk Kavramları', 'mock_exam', 3,
   'Türk Medeni Kanunu''na göre tam fiil ehliyetine sahip olmak için ayırt etme gücüne sahip olmak, ergin olmak ve kısıtlı olmamak gerekir.

Buna göre aşağıdakilerden hangisi tam fiil ehliyetine sahiptir?',
   '{"options":["Kendi isteği ve velisinin rızasıyla mahkeme kararıyla ergin kılınmış, ayırt etme gücüne sahip 16 yaşındaki Defne","Ayırt etme gücüne sahip, evli olmayan 17 yaşındaki Kerem","Savurganlığı nedeniyle kısıtlanmış 40 yaşındaki Selim","Akıl hastalığı nedeniyle ayırt etme gücünü sürekli olarak yitirmiş 30 yaşındaki Hakan","Ayırt etme gücüne sahip 12 yaşındaki Elif"],"correctIndex":0}'::jsonb,
   'Erginlik 18 yaşın doldurulmasıyla başlar; ayrıca evlenme ile ya da 15 yaşını doldurmuş küçüğün kendi isteği ve velisinin rızasıyla mahkeme kararıyla da kazanılır (TMK m. 11-12). Defne mahkeme kararıyla ergin kılınmış, ayırt etme gücüne sahip ve kısıtlı değildir; bu yüzden tam ehliyetlidir. Kerem ve Elif ergin olmadıkları için sınırlı ehliyetsiz, Selim kısıtlı olduğu için sınırlı ehliyetsiz, Hakan ise ayırt etme gücü olmadığı için tam ehliyetsizdir.',
   'B şıkkı (Kerem), 18 yaşına çok yakın olduğu ve ayırt etme gücüne sahip olduğu için tam ehliyetli sanılır; ancak ergin değildir ve erginliği kazandıran evlenme ya da mahkeme kararı gibi bir durum da yoktur. C şıkkı (Selim) ise yaşı ve ayırt etme gücü nedeniyle seçilir; kısıtlılık tam ehliyeti ortadan kaldırır.',
   107, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-vat-03 · #108 · 1982 Anayasası ve Temel İlkeler
  ('1b654f2f-fa9f-5c5d-851f-6983496b68b0'::uuid, 'Vatandaşlık', '1982 Anayasası ve Temel İlkeler', 'mock_exam', 1,
   '1982 Anayasası''nın 4. maddesine göre Anayasa''nın ilk üç maddesindeki hükümler değiştirilemez ve değiştirilmesi teklif edilemez.

Aşağıdakilerden hangisi bu değiştirilemez hükümler arasında yer almaz?',
   '{"options":["Cumhurbaşkanının görev süresinin beş yıl olması","Türkiye Devleti''nin bir Cumhuriyet olması","Türkiye Cumhuriyeti''nin demokratik, laik ve sosyal bir hukuk devleti olması","Başkentin Ankara olması","Devletin dilinin Türkçe olması"],"correctIndex":0}'::jsonb,
   'Anayasa''nın 1. maddesi devletin şeklini (Cumhuriyet), 2. maddesi Cumhuriyetin niteliklerini (demokratik, laik, sosyal hukuk devleti), 3. maddesi ise devletin bütünlüğünü, resmî dilini, bayrağını, millî marşını ve başkentini düzenler. 4. madde bu üç maddeyi değiştirilemez kılar. Cumhurbaşkanının görev süresi 101. maddede düzenlenir ve Anayasa değişikliğiyle değiştirilebilir; nitekim 2007 ve 2017 değişiklikleriyle değiştirilmiştir.',
   'D şıkkı (başkentin Ankara olması), başkentin sıradan bir idari düzenleme gibi görünmesi nedeniyle değiştirilebilir sanılır. Oysa başkent, bayrak ve millî marş 3. maddededir ve değiştirilemez hükümler arasındadır. Cumhurbaşkanlığı sisteminin temel bir unsuru olan görev süresi ise ilk üç maddede değildir.',
   108, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-vat-04 · #109 · Temel Hak ve Ödevler
  ('ae657ce7-e2ae-5643-8392-e29a306ea8f7'::uuid, 'Vatandaşlık', 'Temel Hak ve Ödevler', 'mock_exam', 2,
   '1982 Anayasası''nın 15. maddesine göre savaş, seferberlik veya olağanüstü hâllerde temel hak ve hürriyetlerin kullanılması kısmen veya tamamen durdurulabilir ya da bunlar için Anayasa''daki güvencelere aykırı tedbirler alınabilir. Ancak bu maddede bu durumlarda bile dokunulamayacak bir "çekirdek alan" sayılmıştır.

Aşağıdakilerden hangisi bu çekirdek alanda yer alır?',
   '{"options":["Toplantı ve gösteri yürüyüşü düzenleme hakkı","Kimsenin din, vicdan, düşünce ve kanaatlerini açıklamaya zorlanamaması","Yerleşme ve seyahat hürriyeti","Haberleşme hürriyeti","Sendika kurma hakkı"],"correctIndex":1}'::jsonb,
   '15. maddeye göre savaş hukukuna uygun fiiller sonucu meydana gelen ölümler dışında yaşama hakkına, maddi ve manevi varlığın bütünlüğüne dokunulamaz; kimse din, vicdan, düşünce ve kanaatlerini açıklamaya zorlanamaz ve bunlardan dolayı suçlanamaz; suç ve cezalar geçmişe yürütülemez; suçluluğu mahkeme kararıyla saptanıncaya kadar kimse suçlu sayılamaz. Diğer seçeneklerdeki haklar olağanüstü dönemlerde durdurulabilir veya sınırlanabilir.',
   'D şıkkı (haberleşme hürriyeti), özel hayatın gizliliğiyle ilişkili "dokunulmaz" bir hak gibi algılanır; ancak olağanüstü hâlde sınırlanabilir. A şıkkı (toplantı ve gösteri yürüyüşü) ise demokratik bir hak olduğu için seçilir; oysa olağanüstü dönemlerde ilk durdurulabilecek haklardandır. Çekirdek alan sınırlı sayıdadır: yaşam, vücut bütünlüğü, inancı açıklamaya zorlanmama, geriye yürümezlik ve masumiyet karinesi.',
   109, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-vat-05 · #110 · Yasama, Yürütme ve Yargı
  ('6002d8f9-54a3-5818-a206-7ef6c3e8af30'::uuid, 'Vatandaşlık', 'Yasama, Yürütme ve Yargı', 'mock_exam', 2,
   '2017 Anayasa değişikliğiyle Cumhurbaşkanlığı Hükûmet Sistemi''ne geçilmiş ve yasama ile yürütme organlarının görev ve yetkileri yeniden düzenlenmiştir.

Buna göre aşağıdakilerden hangisi Türkiye Büyük Millet Meclisinin görev ve yetkilerinden biri değildir?',
   '{"options":["Para basılmasına karar vermek","Genel ve özel af ilanına karar vermek","Milletlerarası antlaşmaların onaylanmasını uygun bulmak","Bütçe kanun teklifini görüşmek ve kabul etmek","Bakanları atamak ve görevlerine son vermek"],"correctIndex":4}'::jsonb,
   'Anayasa''nın 87. maddesine göre TBMM''nin görev ve yetkileri arasında kanun koymak, değiştirmek ve kaldırmak; bütçe ve kesin hesap kanun tekliflerini görüşmek ve kabul etmek; para basılmasına ve savaş ilanına karar vermek; milletlerarası antlaşmaların onaylanmasını uygun bulmak; genel ve özel af ilanına karar vermek vardır. Bakanları atama ve görevden alma yetkisi ise 104. maddeye göre Cumhurbaşkanına aittir.',
   'B şıkkı (af ilanı), Cumhurbaşkanının da bir tür "af" yetkisi olduğu için yürütmeye ait sanılır. Oysa Cumhurbaşkanı yalnızca sürekli hastalık, sakatlık ve kocama sebebiyle belirli kişilerin cezalarını hafifletebilir veya kaldırabilir; genel ve özel af ilanı TBMM''nin yetkisidir. D şıkkı ise bütçeyi Cumhurbaşkanı hazırladığı için seçilir; teklifi hazırlayan Cumhurbaşkanı, kabul eden TBMM''dir.',
   110, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-vat-06 · #111 · Yasama, Yürütme ve Yargı
  ('34478f07-e0fb-596d-9597-252e3836b559'::uuid, 'Vatandaşlık', 'Yasama, Yürütme ve Yargı', 'mock_exam', 3,
   '1982 Anayasası''na göre Cumhurbaşkanlığı kararnameleriyle ilgili aşağıdaki ifadeler veriliyor:

I. Temel haklar, kişi hakları ve ödevleri ile siyasi haklar ve ödevler Cumhurbaşkanlığı kararnamesiyle düzenlenemez.
II. Kanunda açıkça düzenlenen konularda Cumhurbaşkanlığı kararnamesi çıkarılamaz.
III. Cumhurbaşkanlığı kararnamesi ile kanunlarda farklı hükümler bulunması hâlinde Cumhurbaşkanlığı kararnamesi uygulanır.
IV. TBMM''nin aynı konuda kanun çıkarması hâlinde Cumhurbaşkanlığı kararnamesi hükümsüz hâle gelir.

Bu ifadelerden hangileri doğrudur?',
   '{"options":["Yalnız I","I ve III","II ve IV","I, II ve III","I, II ve IV"],"correctIndex":4}'::jsonb,
   'Anayasa''nın 104. maddesine göre Anayasa''nın ikinci kısmının birinci ve ikinci bölümündeki temel haklar, kişi hakları ve ödevleri ile dördüncü bölümündeki siyasi haklar ve ödevler kararnameyle düzenlenemez (I doğru). Kanunda açıkça düzenlenen konularda kararname çıkarılamaz (II doğru). Kararname ile kanun arasında farklılık olursa KANUN hükümleri uygulanır (III yanlış). TBMM aynı konuda kanun çıkarırsa kararname hükümsüz hâle gelir (IV doğru). Doğru cevap I, II ve IV''tür.',
   'D şıkkı, III. öncülü doğru sanan adayı yakalar: "sonra çıkan düzenleme öncekini kaldırır" ilkesi akla gelir ve kararname yeni olduğu için öncelikli sanılır. Anayasa bu çatışmada açıkça kanunun üstünlüğünü kabul eder. C şıkkı ise I. öncüldeki "temel haklar" ifadesini sosyal ve ekonomik hakları da kapsıyor sanıp yanlış bulan adayın seçimidir; I. öncül sosyal ve ekonomik haklardan söz etmez ve doğrudur.',
   111, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-vat-07 · #112 · Yasama, Yürütme ve Yargı
  ('9ca0b354-abf2-5d50-a110-211a5d5f158d'::uuid, 'Vatandaşlık', 'Yasama, Yürütme ve Yargı', 'mock_exam', 2,
   '1982 Anayasası''nın 2017 değişikliğinden sonraki hâline göre Anayasa Mahkemesi kaç üyeden oluşur ve bu üyelerden kaçını TBMM seçer?',
   '{"options":["17 üye – 3 üye","15 üye – 3 üye","15 üye – 4 üye","13 üye – 2 üye","11 üye – 3 üye"],"correctIndex":1}'::jsonb,
   'Anayasa''nın 146. maddesine göre Anayasa Mahkemesi 15 üyeden oluşur. TBMM, 2''sini Sayıştay Genel Kurulunun, 1''ini baro başkanlarının gösterdiği adaylar arasından olmak üzere 3 üyeyi seçer; kalan 12 üyeyi Cumhurbaşkanı seçer. Askerî yargının kaldırılmasıyla askerî yüksek mahkemelerden gelen 2 üyelik de kaldırılmış ve üye sayısı 17''den 15''e inmiştir.',
   'A şıkkı (17 üye), 2010-2017 arasındaki eski düzenlemeyi ezberlemiş adayı yakalar; o dönemde askerî yüksek mahkemelerden de üye seçiliyordu. D şıkkı (13 üye) ise Hâkimler ve Savcılar Kurulunun üye sayısıyla karıştırılır. Güncel düzenlemede Anayasa Mahkemesi 15, HSK 13 üyelidir.',
   112, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-vat-08 · #113 · İdare Hukuku
  ('e07852ba-bb19-5a40-aa27-8ee18ff7d68f'::uuid, 'Vatandaşlık', 'İdare Hukuku', 'mock_exam', 2,
   'Türk idare teşkilatında yerinden yönetim kuruluşları, yer yönünden (mahalli idareler) ve hizmet yönünden yerinden yönetim kuruluşları olarak ikiye ayrılır.

Aşağıdakilerin hangisinde verilen kuruluşların tamamı yer yönünden yerinden yönetim kuruluşudur?',
   '{"options":["Belediye – Üniversite","İl özel idaresi – Kaymakamlık","Köy – Türkiye Radyo-Televizyon Kurumu","Büyükşehir belediyesi – İl özel idaresi – Köy","Valilik – Belediye"],"correctIndex":3}'::jsonb,
   'Anayasa''nın 127. maddesine göre mahalli idareler il, belediye veya köy halkının ortak yerel ihtiyaçlarını karşılamak üzere kurulan kamu tüzel kişileridir: il özel idaresi, belediye (büyükşehir belediyesi dahil) ve köy. Üniversiteler ve TRT hizmet yönünden yerinden yönetim kuruluşlarıdır; valilik ve kaymakamlık ise merkezî idarenin taşra teşkilatıdır.',
   'B şıkkı, kaymakamlığın ilçede "yerel" hizmet vermesi nedeniyle mahalli idare sanılmasından kaynaklanır; oysa kaymakamlık merkezî idarenin taşradaki uzantısıdır. A şıkkındaki üniversite de belirli bir şehirde bulunduğu için yerel sanılır; ancak üniversite, belirli bir hizmeti yürüttüğü için hizmet yönünden yerinden yönetim kuruluşudur.',
   113, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-vat-09 · #114 · İdare Hukuku
  ('e1007769-089c-5b58-8597-09231dd41da7'::uuid, 'Vatandaşlık', 'İdare Hukuku', 'mock_exam', 2,
   'Merkezî idarenin, yerinden yönetim kuruluşları üzerinde ancak kanunda öngörülen hâllerde ve kanunda gösterilen usullerle kullandığı, bu kuruluşların tüzel kişiliğini ortadan kaldırmayan ve bütünlük ilkesini sağlamaya yönelik denetim yetkisi aşağıdakilerden hangisidir?',
   '{"options":["Hiyerarşik denetim","Yargısal denetim","İdari vesayet","Kamuoyu denetimi","Yasama denetimi"],"correctIndex":2}'::jsonb,
   'İdari vesayet, merkezî idarenin yerinden yönetim kuruluşları üzerindeki istisnai denetim yetkisidir: kanunla verilir, kanunda gösterilen usulle kullanılır ve kuruluşun özerkliğini (tüzel kişiliğini) ortadan kaldırmaz. Anayasa''nın 127. maddesi merkezî idarenin mahalli idareler üzerindeki vesayet yetkisini açıkça düzenler.',
   'A şıkkı (hiyerarşik denetim), "üstün astını denetlemesi" olarak bilindiği için seçilir. Ancak hiyerarşi aynı tüzel kişilik içindeki (ör. bakanlık ile valilik arasındaki) genel ve kendiliğinden var olan denetimdir; farklı tüzel kişiliğe sahip yerinden yönetim kuruluşları üzerinde hiyerarşi değil, kanunla sınırlı vesayet işler.',
   114, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-gun-01 · #115 · Türkiye ve Dünya Gündemi · olay tarihi 2026-11-09 · kaynak: unfccc.int/cop31 · COP31 Antalya Expo Center, 9-20 Kasım 2026
  ('e3ba7cf7-e7c2-5f86-9226-0a23e190fbcb'::uuid, 'Güncel Bilgiler', 'Türkiye ve Dünya Gündemi', 'mock_exam', 1,
   'Birleşmiş Milletler İklim Değişikliği Çerçeve Sözleşmesi Taraflar Konferansı''nın 31.si (COP31), Kasım 2026''da Türkiye''nin ev sahipliğinde düzenlenmiştir. Konferans başkanlığını Türkiye üstlenirken müzakere başkanlığı Avustralya''ya bırakılmıştır.

Buna göre COP31 hangi ilimizde düzenlenmiştir?',
   '{"options":["Antalya","İstanbul","İzmir","Muğla","Ankara"],"correctIndex":0}'::jsonb,
   'COP31, 9-20 Kasım 2026 tarihlerinde Antalya Expo Center''da yapılmıştır. COP30''da (Belém, Brezilya, 2025) varılan uzlaşmayla ev sahipliği ve konferans başkanlığı Türkiye''ye, müzakerelerin yürütülmesi ise Avustralya''ya verilmiştir. Türkiye adına konferans başkanı Çevre, Şehircilik ve İklim Değişikliği Bakanı Murat Kurum''dur.',
   'B şıkkı (İstanbul), büyük uluslararası etkinliklerin çoğunun İstanbul''da yapılmasına alışmış adayı yakalar. E şıkkı (Ankara) ise 2026''da Ankara''da yapılan NATO Zirvesi ile karıştırılır. Aynı yıl Türkiye''nin ev sahipliğinde iki büyük zirve olduğunu, iklim zirvesinin Antalya''da, NATO zirvesinin Ankara''da yapıldığını ayrı ayrı not edin.',
   115, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-gun-02 · #116 · Önemli Günler ve Zirveler · olay tarihi 2026-07-08 · kaynak: nato.int · The Ankara Summit Declaration, 8 Temmuz 2026
  ('de5e4220-bec7-5e1c-b88c-3ee80eeadf27'::uuid, 'Güncel Bilgiler', 'Önemli Günler ve Zirveler', 'mock_exam', 1,
   'Kuzey Atlantik Antlaşması Örgütü (NATO) devlet ve hükümet başkanları zirvesi 7-8 Temmuz 2026 tarihlerinde Türkiye''de toplanmış; ittifakın ortak savunma taahhüdü ve Ukrayna''ya destek bu zirvede kabul edilen bildirgeyle yeniden teyit edilmiştir.

Bu zirvede kabul edilen bildirge aşağıdakilerden hangisiyle adlandırılmıştır?',
   '{"options":["Lahey Zirvesi Bildirgesi","Vilnius Zirvesi Bildirgesi","İstanbul Zirvesi Bildirgesi","Ankara Zirvesi Bildirgesi","Washington Zirvesi Bildirgesi"],"correctIndex":3}'::jsonb,
   '2026 NATO Zirvesi 7-8 Temmuz 2026''da Ankara''da yapılmış ve "Ankara Zirvesi Bildirgesi" kabul edilmiştir. Bildirgede Washington Antlaşması''nın 5. maddesindeki ortak savunma taahhüdü yeniden teyit edilmiş, 2026 yılı için Ukrayna''ya askeri destek sözü verilmiştir.',
   'A şıkkı (Lahey), bir önceki yılın (2025) zirvesidir; son zirveyi soran sorularda aday en taze hatırladığı yılı işaretleyebilir. C şıkkı (İstanbul) ise Türkiye''nin 2004''te İstanbul''da ev sahipliği yaptığı NATO zirvesini hatırlayan adayı yakalar. Soru 2026 zirvesini sormaktadır ve bu zirve başkent Ankara''da yapılmıştır.',
   116, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-gun-03 · #117 · UNESCO Miras Listesi · olay tarihi 2025-07-12 · kaynak: whc.unesco.org/en/list/1731 · 47 COM 8B.30 kararı (Paris, Temmuz 2025)
  ('d0c76aff-d4b0-5652-bfc7-880642d499fe'::uuid, 'Güncel Bilgiler', 'UNESCO Miras Listesi', 'mock_exam', 2,
   'UNESCO Dünya Mirası Komitesinin Temmuz 2025''te Paris''te yapılan 47. oturumunda, Lidya uygarlığının başkenti ile bu uygarlığa ait geniş tümülüs (höyük mezar) alanını kapsayan bir varlık Dünya Mirası Listesi''ne alınmış ve Türkiye''nin listedeki varlık sayısı 22''ye yükselmiştir.

Bu varlık aşağıdakilerden hangisidir?',
   '{"options":["Gordion","Arslantepe Höyüğü","Sardes ve Bin Tepe Lidya Tümülüsleri","Göbeklitepe","Aphrodisias"],"correctIndex":2}'::jsonb,
   'Manisa sınırlarındaki "Sardes ve Bin Tepe Lidya Tümülüsleri" Temmuz 2025''te Dünya Mirası Listesi''ne alınmış ve Türkiye''nin 22. Dünya Mirası olmuştur. Sardes, Lidya Krallığı''nın başkentidir; Bin Tepe ise yüzden fazla tümülüsün bulunduğu, dünyanın en büyük nekropol alanlarından biridir.',
   'A şıkkı (Gordion) da bir tümülüs alanıdır ve "höyük mezar" ifadesi adayı oraya çeker; ancak Gordion Frigya''nın başkentidir ve 2023''te listeye alınmıştır. B şıkkı (Arslantepe) ise 2021''de listeye girmiştir. Soru kökündeki "Lidya" anahtar sözcüğü yalnızca Sardes''i işaret eder.',
   117, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-gun-04 · #118 · Spor ve Olimpiyatlar · olay tarihi 2025-09-14 · kaynak: fiba.basketball · EuroBasket 2025 finali, Riga, Almanya 88-83 Türkiye
  ('adcdcba8-7079-5fe5-89a7-5ce0b176c6f8'::uuid, 'Güncel Bilgiler', 'Spor ve Olimpiyatlar', 'mock_exam', 2,
   '2025 Avrupa Basketbol Şampiyonası''nda (EuroBasket 2025) A Milli Erkek Basketbol Takımımız finale yükselmiş ve Riga''da oynanan final maçını 88-83 kaybederek gümüş madalya kazanmıştır.

Finalde Türkiye''yi yenerek Avrupa şampiyonu olan ülke aşağıdakilerden hangisidir?',
   '{"options":["Sırbistan","Yunanistan","Litvanya","Fransa","Almanya"],"correctIndex":4}'::jsonb,
   'EuroBasket 2025 finali 14 Eylül 2025''te Letonya''nın başkenti Riga''da oynanmış, Almanya Türkiye''yi 88-83 yenerek şampiyon olmuştur. Bu, Türkiye''nin EuroBasket''teki ikinci gümüş madalyasıdır; ilki 2001''de kazanılmıştı. Üçüncülüğü Yunanistan elde etmiştir.',
   'B şıkkı (Yunanistan), turnuvada madalya alan takımlardan biri olduğu için adayın aklında kalır; ancak Yunanistan bronz madalya maçında Finlandiya''yı yenerek üçüncü olmuştur, finalde oynamamıştır. A şıkkı (Sırbistan) ise turnuva öncesi favori gösterildiği için işaretlenir.',
   118, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-gun-05 · #119 · Kültür, Sanat ve Edebiyat · olay tarihi 2025-10-09 · kaynak: nobelprize.org/prizes/literature/2025 · László Krasznahorkai
  ('e067bb58-b952-5ff1-9e75-a746c24a998f'::uuid, 'Güncel Bilgiler', 'Kültür, Sanat ve Edebiyat', 'mock_exam', 2,
   '2025 Nobel Edebiyat Ödülü, İsveç Akademisi tarafından "kıyamet dehşetinin ortasında sanatın gücünü yeniden teyit eden etkileyici ve vizyoner eserleri" gerekçesiyle "Satantango" ve "Direnişin Melankolisi" romanlarının yazarına verilmiştir.

Bu ödülü alan yazar hangi ülkenin vatandaşıdır?',
   '{"options":["Güney Kore","Macaristan","Norveç","Polonya","Fransa"],"correctIndex":1}'::jsonb,
   '2025 Nobel Edebiyat Ödülü, 9 Ekim 2025''te Macar yazar László Krasznahorkai''ye verildiği açıklanmıştır. Yazar, uzun ve az noktalı cümlelerle kurduğu kıyamet atmosferli romanlarıyla tanınır; "Satantango" ve "Direnişin Melankolisi" en bilinen eserleridir.',
   'A şıkkı (Güney Kore), bir önceki yılın (2024) kazananı Han Kang ile karışır; C şıkkı (Norveç) ise 2023 kazananı Jon Fosse''nin ülkesidir. Nobel sorularında yılı dikkatle okuyun: son üç yılın kazananları sırasıyla Norveç (2023), Güney Kore (2024) ve Macaristan''dır (2025).',
   119, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true),
  -- gygk01-gun-06 · #120 · Bilim ve Teknoloji Gelişmeleri · olay tarihi 2025-10-08 · kaynak: nobelprize.org/prizes/chemistry/2025 · Kitagawa, Robson, Yaghi
  ('592303bb-aa48-53fc-8af9-691af028b00d'::uuid, 'Güncel Bilgiler', 'Bilim ve Teknoloji Gelişmeleri', 'mock_exam', 3,
   '2025 Nobel Kimya Ödülü Susumu Kitagawa, Richard Robson ve Omar Yaghi''ye ortaklaşa verilmiştir. Ödüle konu olan çalışmalarda, metal iyonlarının uzun karbon temelli moleküllerle birbirine bağlanmasıyla içinde büyük boşluklar bulunan gözenekli kristaller elde edilmiştir. Bu malzemelerin çöl havasından su toplamak ve karbondioksit tutmak gibi alanlarda kullanılabileceği belirtilmiştir.

Buna göre 2025 Nobel Kimya Ödülü hangi çalışma için verilmiştir?',
   '{"options":["Kuantum noktalarının keşfi ve sentezi","Lityum iyon pillerin geliştirilmesi","Bilgisayarlı protein tasarımı","Metal-organik kafes yapılarının (MOF) geliştirilmesi","Grafenin iki boyutlu yapısının keşfi"],"correctIndex":3}'::jsonb,
   'Ödül, 8 Ekim 2025''te "metal-organik kafes yapılarının (metal-organic frameworks, MOF) geliştirilmesi" gerekçesiyle açıklanmıştır. Bu yapılarda metal iyonları köşe taşı, karbon temelli uzun moleküller bağlantı görevi görür; oluşan gözenekli kristaller gaz depolama, karbon yakalama ve havadaki nemden su elde etme gibi uygulamalarda kullanılır.',
   'A şıkkı (kuantum noktaları) 2023, C şıkkı (protein tasarımı) 2024 Nobel Kimya Ödülü''nün konusudur; son yılların ödüllerini birbirine karıştıran aday bunlardan birine gider. E şıkkı (grafen) ise "iki boyutlu, gözenekli malzeme" çağrışımıyla seçilir ama 2010 Nobel Fizik Ödülü''nün konusudur.',
   120, array['b_grubu_gygk', 'lisans_gygk', 'onlisans_gygk', 'ortaogretim_gygk']::text[], null, true)
on conflict (id) do update set
  lesson = excluded.lesson, topic = excluded.topic, question_type = excluded.question_type,
  difficulty = excluded.difficulty, prompt_text = excluded.prompt_text,
  interaction_data = excluded.interaction_data, explanation = excluded.explanation,
  distractor_trap = excluded.distractor_trap, order_index = excluded.order_index,
  exam_scopes = excluded.exam_scopes, figure_svg = excluded.figure_svg, is_active = true;

-- -----------------------------------------------------------------------------
-- 4. SORU SIRASI (önce temizlenir, sonra yazılır → yeniden çalıştırmada sıra güncellenir)
-- -----------------------------------------------------------------------------
delete from public.mock_exam_items where exam_id = 'sinavist_gygk_01';
insert into public.mock_exam_items (exam_id, position, question_id, section_id) values
  ('sinavist_gygk_01', 1, '7e333f23-24e5-5175-b893-e801aa8c71af'::uuid, 'turkce'),
  ('sinavist_gygk_01', 2, '4a3a84dd-e192-5395-9252-2736e539184b'::uuid, 'turkce'),
  ('sinavist_gygk_01', 3, '47429d46-56af-59ec-a128-2368bf633fce'::uuid, 'turkce'),
  ('sinavist_gygk_01', 4, '6facfff3-b87a-5a90-8c56-c7845fda71ae'::uuid, 'turkce'),
  ('sinavist_gygk_01', 5, '8a846e78-1b8a-5f82-91ea-d37cf8270100'::uuid, 'turkce'),
  ('sinavist_gygk_01', 6, 'ec730a1d-822f-57ef-bede-3866d6f5e813'::uuid, 'turkce'),
  ('sinavist_gygk_01', 7, 'd075cc0e-dee1-5bdb-98c7-9ef77c8500bd'::uuid, 'turkce'),
  ('sinavist_gygk_01', 8, 'bc6bb54a-b519-5ee0-8cb3-b4964f00de96'::uuid, 'turkce'),
  ('sinavist_gygk_01', 9, '47257188-dee9-5d54-b72f-2bd39c8037fe'::uuid, 'turkce'),
  ('sinavist_gygk_01', 10, '0b6a90e9-bf95-5fb1-b0a3-4c9f94fcdf51'::uuid, 'turkce'),
  ('sinavist_gygk_01', 11, '0aa50af7-6bc2-5b7b-9163-96ed46ef9686'::uuid, 'turkce'),
  ('sinavist_gygk_01', 12, '6a5ade9e-4878-5056-9bb7-34dd0f58a18d'::uuid, 'turkce'),
  ('sinavist_gygk_01', 13, '3f1d1f96-e4d2-5e39-bc1f-fe534c3d4767'::uuid, 'turkce'),
  ('sinavist_gygk_01', 14, '7bac858d-e5c8-5664-81e8-0a34b39fc712'::uuid, 'turkce'),
  ('sinavist_gygk_01', 15, 'e0553e56-8f0f-5d7f-b877-0d02258b33ac'::uuid, 'turkce'),
  ('sinavist_gygk_01', 16, 'eee62dd9-f29e-5e5e-807b-14411f8f100d'::uuid, 'turkce'),
  ('sinavist_gygk_01', 17, '2c53a71f-4a41-5dd8-bcc5-9caeb4ea7b86'::uuid, 'turkce'),
  ('sinavist_gygk_01', 18, 'a8dbd663-09ae-52f7-955a-724979ad2a37'::uuid, 'turkce'),
  ('sinavist_gygk_01', 19, 'bd4a07c7-d7a5-59b8-9b58-3bfee5f28d47'::uuid, 'turkce'),
  ('sinavist_gygk_01', 20, 'cfcf37c4-d966-5912-9639-7b7315a9de3f'::uuid, 'turkce'),
  ('sinavist_gygk_01', 21, 'd52625e1-9cb7-583d-9db1-6c7bdef49ccc'::uuid, 'turkce'),
  ('sinavist_gygk_01', 22, '2948a70d-09e7-5917-8e7a-5679ff06f2d3'::uuid, 'turkce'),
  ('sinavist_gygk_01', 23, 'eb4f9773-2024-582d-b531-a9c63685ffa3'::uuid, 'turkce'),
  ('sinavist_gygk_01', 24, 'b47ac551-0d13-5bcc-8241-3f0fb4bfc7dd'::uuid, 'turkce'),
  ('sinavist_gygk_01', 25, 'e94fca70-3e8d-523c-aec4-1a47337c68fc'::uuid, 'turkce'),
  ('sinavist_gygk_01', 26, '4b6c8dbc-6abb-5304-aac6-1222840da428'::uuid, 'turkce'),
  ('sinavist_gygk_01', 27, '024fb7f3-8107-5c78-a4b8-065f95007b38'::uuid, 'turkce'),
  ('sinavist_gygk_01', 28, 'b30a8664-9cb5-57ac-8dd3-308b2ae96112'::uuid, 'turkce'),
  ('sinavist_gygk_01', 29, '0c865c8c-59ab-5698-aa05-b54a8823ec53'::uuid, 'turkce'),
  ('sinavist_gygk_01', 30, 'e9159120-2a83-51b9-b131-ebc059cb8c0c'::uuid, 'turkce'),
  ('sinavist_gygk_01', 31, '915b5af6-8974-5522-a4ec-d650a8c57397'::uuid, 'matematik'),
  ('sinavist_gygk_01', 32, '0ad375cc-6143-5e86-bf3c-d8cfe7d81dfe'::uuid, 'matematik'),
  ('sinavist_gygk_01', 33, 'f8c16990-9360-586d-a75d-8afb94907185'::uuid, 'matematik'),
  ('sinavist_gygk_01', 34, 'a2c053dd-5573-5332-bd61-6f08ab2fa40d'::uuid, 'matematik'),
  ('sinavist_gygk_01', 35, '65708b25-8db9-5021-86f5-4f8e2b2f11dc'::uuid, 'matematik'),
  ('sinavist_gygk_01', 36, '20e46490-5d0e-51bd-9eca-7c84c6b1e64e'::uuid, 'matematik'),
  ('sinavist_gygk_01', 37, 'afafb6ab-5250-5008-8b32-3ad6004f1587'::uuid, 'matematik'),
  ('sinavist_gygk_01', 38, 'd4baf9e8-4ce2-5e5a-b852-b5e9f143149f'::uuid, 'matematik'),
  ('sinavist_gygk_01', 39, '3b779c68-60ee-5b87-afc2-c07cb011bdcf'::uuid, 'matematik'),
  ('sinavist_gygk_01', 40, '85d7bf3e-557e-56f9-a660-aeb829dd6ca8'::uuid, 'matematik'),
  ('sinavist_gygk_01', 41, '0a95ea3d-a08e-52a8-b33f-3cbb91d251b9'::uuid, 'matematik'),
  ('sinavist_gygk_01', 42, '4196e549-7455-552b-962c-c836d194b049'::uuid, 'matematik'),
  ('sinavist_gygk_01', 43, 'ffa0d40b-e185-5b12-883c-e796cc8e4753'::uuid, 'matematik'),
  ('sinavist_gygk_01', 44, '6f5aa193-6b82-573b-9184-0265f619d380'::uuid, 'matematik'),
  ('sinavist_gygk_01', 45, '6fa7c785-374b-53fa-aae2-8907ace118aa'::uuid, 'matematik'),
  ('sinavist_gygk_01', 46, '115a0670-8e47-5db4-b7e8-eaf1abee0ac1'::uuid, 'matematik'),
  ('sinavist_gygk_01', 47, '81e8058e-d90d-5655-a46a-3e3eb33cbc60'::uuid, 'matematik'),
  ('sinavist_gygk_01', 48, 'a5556d4c-056e-518b-804b-1642a97966cd'::uuid, 'matematik'),
  ('sinavist_gygk_01', 49, '3b53468a-4842-5167-8d55-f95a15d7a218'::uuid, 'matematik'),
  ('sinavist_gygk_01', 50, '5afbfc74-8bed-58fd-a612-ba47b9ba975d'::uuid, 'matematik'),
  ('sinavist_gygk_01', 51, 'b73a4926-2c0f-5f3c-a4ee-ea7179c0bc08'::uuid, 'matematik'),
  ('sinavist_gygk_01', 52, 'aa713260-9eb0-5f23-9b22-a6b7feb391c9'::uuid, 'matematik'),
  ('sinavist_gygk_01', 53, 'e8d46b41-18e4-5935-bc03-aade0c49d892'::uuid, 'matematik'),
  ('sinavist_gygk_01', 54, '7bbc3bc4-d419-552a-9f7e-2b917f40905f'::uuid, 'matematik'),
  ('sinavist_gygk_01', 55, 'c003563c-bb72-5a07-bf4f-ca760ca5f3db'::uuid, 'matematik'),
  ('sinavist_gygk_01', 56, '82542351-782f-5669-9e4d-28a5da01e877'::uuid, 'matematik'),
  ('sinavist_gygk_01', 57, '8b571c9e-6504-5c1c-ad31-6d9068651810'::uuid, 'matematik'),
  ('sinavist_gygk_01', 58, '2e30a701-71f8-5a2c-915d-4d3e125c8d2b'::uuid, 'matematik'),
  ('sinavist_gygk_01', 59, 'e38fb41c-ee37-5924-b795-5f5cc857232f'::uuid, 'matematik'),
  ('sinavist_gygk_01', 60, '9a8a0e5a-a563-5d0c-b0a2-7c5a855f1d8c'::uuid, 'matematik'),
  ('sinavist_gygk_01', 61, '3048b836-4a6c-5332-90fb-66c7652dd741'::uuid, 'tarih'),
  ('sinavist_gygk_01', 62, '10230fb9-ad26-5622-a044-6edf352a71c5'::uuid, 'tarih'),
  ('sinavist_gygk_01', 63, '98f85ebb-3e75-547b-aaac-b7bf330951ef'::uuid, 'tarih'),
  ('sinavist_gygk_01', 64, '49a8bda9-c793-5572-b8e7-f745b425d0f9'::uuid, 'tarih'),
  ('sinavist_gygk_01', 65, '2801b4d8-3502-58dd-bf77-e59af3079eeb'::uuid, 'tarih'),
  ('sinavist_gygk_01', 66, '3ee0d26a-3753-53e0-98ce-015842aa142d'::uuid, 'tarih'),
  ('sinavist_gygk_01', 67, 'd98f25d0-ba1c-5a74-b3b4-62681e28202f'::uuid, 'tarih'),
  ('sinavist_gygk_01', 68, 'd7941232-a523-5d7e-8208-4dbd9aed163e'::uuid, 'tarih'),
  ('sinavist_gygk_01', 69, '2442c369-1d87-5b4a-91de-ca145a90aa63'::uuid, 'tarih'),
  ('sinavist_gygk_01', 70, 'ac8e03e5-87f1-5f67-bc33-09d4d40f74d5'::uuid, 'tarih'),
  ('sinavist_gygk_01', 71, '16b9e61a-2a91-5464-9c24-c15cf6e384cc'::uuid, 'tarih'),
  ('sinavist_gygk_01', 72, 'a7f02237-a3ed-51b8-b1e1-21ccc0c7c686'::uuid, 'tarih'),
  ('sinavist_gygk_01', 73, '29cc11bb-e678-5e1d-92b4-35f7f6243518'::uuid, 'tarih'),
  ('sinavist_gygk_01', 74, '90cd0afb-4119-58a5-bcf0-848db538f8ad'::uuid, 'tarih'),
  ('sinavist_gygk_01', 75, 'e9bdce54-a739-5854-b58c-a41d1bc285a4'::uuid, 'tarih'),
  ('sinavist_gygk_01', 76, '99aa231d-3393-58ed-a816-363179857432'::uuid, 'tarih'),
  ('sinavist_gygk_01', 77, '45577e79-2707-5b0d-b612-c3130541f833'::uuid, 'tarih'),
  ('sinavist_gygk_01', 78, 'e441507f-b0c7-51c7-9ca9-e999df167c5d'::uuid, 'tarih'),
  ('sinavist_gygk_01', 79, '61ff5f7a-9a07-5361-81c6-d983eea88458'::uuid, 'tarih'),
  ('sinavist_gygk_01', 80, 'a2981d7b-3f05-5333-ae85-333ed612f4fc'::uuid, 'tarih'),
  ('sinavist_gygk_01', 81, 'f8a53ee2-a22c-5054-b18f-8af80d6d91c8'::uuid, 'tarih'),
  ('sinavist_gygk_01', 82, '128576c7-33b0-5a01-9c5e-2022017c5d9b'::uuid, 'tarih'),
  ('sinavist_gygk_01', 83, '76c22a6f-b47b-5821-8e8f-706a33ebdd78'::uuid, 'tarih'),
  ('sinavist_gygk_01', 84, '622b8bf3-0944-5101-8740-6962b8d86ccc'::uuid, 'tarih'),
  ('sinavist_gygk_01', 85, '400e5c75-3ce3-5ca2-9c5e-70490578b3a5'::uuid, 'tarih'),
  ('sinavist_gygk_01', 86, '982c2c40-1039-54fe-af6b-746476454c12'::uuid, 'tarih'),
  ('sinavist_gygk_01', 87, '1121f168-95f2-5d9b-9b88-f93cd3976c01'::uuid, 'tarih'),
  ('sinavist_gygk_01', 88, '7d183fde-80c8-561c-8ec3-fcd7c9211c9c'::uuid, 'cografya'),
  ('sinavist_gygk_01', 89, 'ca723877-2168-514e-b073-11f9542d6211'::uuid, 'cografya'),
  ('sinavist_gygk_01', 90, 'c1540606-95f6-5255-a5fb-fd8f2a9bd830'::uuid, 'cografya'),
  ('sinavist_gygk_01', 91, '398cd816-3c53-5cf1-ad7c-5681c61dd4b1'::uuid, 'cografya'),
  ('sinavist_gygk_01', 92, 'c4bc9144-d99f-5eea-ae22-035497809870'::uuid, 'cografya'),
  ('sinavist_gygk_01', 93, '5944fff7-2a1e-5262-890e-f7963e161964'::uuid, 'cografya'),
  ('sinavist_gygk_01', 94, '12c9a624-8e28-5675-a439-e36c85fb59a9'::uuid, 'cografya'),
  ('sinavist_gygk_01', 95, '09678e70-0af8-519b-af0d-4b8ca661c172'::uuid, 'cografya'),
  ('sinavist_gygk_01', 96, '489b7645-787d-5743-89f9-f63812478248'::uuid, 'cografya'),
  ('sinavist_gygk_01', 97, '2d26bfc1-5e51-5a69-8ed7-ce632c80649a'::uuid, 'cografya'),
  ('sinavist_gygk_01', 98, 'e2483195-2d1e-5339-9427-857dd1a6fd97'::uuid, 'cografya'),
  ('sinavist_gygk_01', 99, '50d08d68-96fb-52eb-9b71-531521ba3caa'::uuid, 'cografya'),
  ('sinavist_gygk_01', 100, 'c06fda29-7e62-531f-a042-418e7abaa9d0'::uuid, 'cografya'),
  ('sinavist_gygk_01', 101, '061f4308-409e-5ac6-ad0e-6b6ea068d33b'::uuid, 'cografya'),
  ('sinavist_gygk_01', 102, '0fd96604-258d-514e-9c88-a3d717484aed'::uuid, 'cografya'),
  ('sinavist_gygk_01', 103, '4b9c5201-d495-5aaf-9496-f0459d166c26'::uuid, 'cografya'),
  ('sinavist_gygk_01', 104, 'b1dbe0f2-7f94-5fa6-89fb-b7fa6622a7ec'::uuid, 'cografya'),
  ('sinavist_gygk_01', 105, '54568c2b-0cf9-5a76-9793-db97b64e4374'::uuid, 'cografya'),
  ('sinavist_gygk_01', 106, '285efbbc-98ce-572e-9c4e-4ac2384fb449'::uuid, 'vatandaslik'),
  ('sinavist_gygk_01', 107, 'be353f31-047a-54d9-99a0-17a3be1bd5e0'::uuid, 'vatandaslik'),
  ('sinavist_gygk_01', 108, '1b654f2f-fa9f-5c5d-851f-6983496b68b0'::uuid, 'vatandaslik'),
  ('sinavist_gygk_01', 109, 'ae657ce7-e2ae-5643-8392-e29a306ea8f7'::uuid, 'vatandaslik'),
  ('sinavist_gygk_01', 110, '6002d8f9-54a3-5818-a206-7ef6c3e8af30'::uuid, 'vatandaslik'),
  ('sinavist_gygk_01', 111, '34478f07-e0fb-596d-9597-252e3836b559'::uuid, 'vatandaslik'),
  ('sinavist_gygk_01', 112, '9ca0b354-abf2-5d50-a110-211a5d5f158d'::uuid, 'vatandaslik'),
  ('sinavist_gygk_01', 113, 'e07852ba-bb19-5a40-aa27-8ee18ff7d68f'::uuid, 'vatandaslik'),
  ('sinavist_gygk_01', 114, 'e1007769-089c-5b58-8597-09231dd41da7'::uuid, 'vatandaslik'),
  ('sinavist_gygk_01', 115, 'e3ba7cf7-e7c2-5f86-9226-0a23e190fbcb'::uuid, 'guncel'),
  ('sinavist_gygk_01', 116, 'de5e4220-bec7-5e1c-b88c-3ee80eeadf27'::uuid, 'guncel'),
  ('sinavist_gygk_01', 117, 'd0c76aff-d4b0-5652-bfc7-880642d499fe'::uuid, 'guncel'),
  ('sinavist_gygk_01', 118, 'adcdcba8-7079-5fe5-89a7-5ce0b176c6f8'::uuid, 'guncel'),
  ('sinavist_gygk_01', 119, 'e067bb58-b952-5ff1-9e75-a746c24a998f'::uuid, 'guncel'),
  ('sinavist_gygk_01', 120, '592303bb-aa48-53fc-8af9-691af028b00d'::uuid, 'guncel');

-- -----------------------------------------------------------------------------
-- 5. DOĞRULAMA (hata varsa transaction geri alınır)
-- -----------------------------------------------------------------------------
do $$
declare
  v_items integer;
  v_active integer;
begin
  select count(*) into v_items from public.mock_exam_items where exam_id = 'sinavist_gygk_01';
  select count(*) into v_active
    from public.mock_exam_items i
    join public.questions q on q.id = i.question_id
   where i.exam_id = 'sinavist_gygk_01' and q.is_active = true and q.question_type = 'mock_exam';
  if v_items <> 120 or v_active <> 120 then
    raise exception 'Deneme % eksik: % sıra, % aktif soru (beklenen 120)', 'sinavist_gygk_01', v_items, v_active;
  end if;
end $$;

commit;

-- -----------------------------------------------------------------------------
-- KONTROL (isteğe bağlı, salt okuma)
-- select id, title, total_questions, is_active from public.mock_exams;
-- select section_id, count(*) from public.mock_exam_items where exam_id = 'sinavist_gygk_01' group by 1 order by min(position);
-- select count(*) from public.questions where question_type = 'mock_exam';
-- -----------------------------------------------------------------------------
