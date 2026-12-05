#!/usr/bin/env node
/**
 * E-KPSS paylaşım migration üreticisi — TASK-141
 * B Grubu havuzundan E-KPSS "Genel / Görme / İşitme-2" kitapçığına uygun soruları
 * seçer ve sabit kimlik listeli, idempotent SQL yazar (kurallar: PLAN.md §2).
 *
 * Kullanım:
 *   node tools/ekpss/build_share_migration.mjs --pool <questions.json>
 *
 * `questions.json`: `public.questions` satırlarının dizi olarak dışa aktarımı
 * (id, lesson, topic, question_type, difficulty, prompt_text, interaction_data,
 * figure_svg, image_url, is_active, disability_variant, source_variant).
 */
import { readFileSync, writeFileSync } from "node:fs";
import { dirname, join, resolve } from "node:path";
import { fileURLToPath, pathToFileURL } from "node:url";

const ROOT = resolve(dirname(fileURLToPath(import.meta.url)), "..", "..");
const OUTPUT = join(ROOT, "docs", "supabase_migrations", "24_task141_ekpss_shared_pool.sql");

/** İşitme-2 kuralı ("uzun ve karmaşık paragraf yok") için kendi eşiğimiz. */
export const MAX_PROMPT_CHARS = 350;

const INKILAP_TOPICS = ["Atatürk İlke ve İnkılapları", "Kurtuluş Savaşı Hazırlık ve Cepheler"];
const GEOMETRY_TOPICS = [
  "Doğruda ve Üçgende Açılar, Üçgenler",
  "Çokgenler, Dörtgenler ve Çember-Daire",
  "Analitik Geometri ve Katı Cisimler",
];
/** Görme kitapçığında kullanılamayacak, görsele dayanan kök ifadeleri. */
const VISUAL_REFERENCE =
  /harita|şekilde|şekildeki|grafi[kğ]|taralı|diyagram|numaralandırıl|işaretlen|tabloda|tablodaki|yandaki|aşağıdaki (tablo|şema|görsel)|altı çizili|altları çizili|\\underline|<u>/iu;

/** Sorunun paylaşılmama nedeni; paylaşılabiliyorsa `null`. */
export function shareExclusion(row) {
  const { lesson, topic, prompt_text: prompt } = row;
  if (row.question_type !== "multiple_choice" || row.is_active === false) return "aktif çoktan seçmeli değil";
  if (row.disability_variant || (row.source_variant && row.source_variant !== "standard")) return "engel / varyant etiketli";
  // Güncel Bilgiler'de doğru şıkların büyük kısmı A; yığılma düzeltilene kadar paylaşılmaz.
  if (lesson === "Güncel Bilgiler") return "güncel (cevap yığılması)";
  if (!["Türkçe", "Matematik & Geometri", "Tarih", "Coğrafya", "Vatandaşlık"].includes(lesson)) return "kapsam dışı ders";
  if (lesson === "Tarih" && !INKILAP_TOPICS.includes(topic)) return "kapsam dışı konu";
  if (lesson === "Vatandaşlık" && topic === "Uluslararası Kuruluşlar") return "kapsam dışı konu";
  if (lesson === "Matematik & Geometri" && GEOMETRY_TOPICS.includes(topic)) return "geometri (teyitsiz)";
  if (row.figure_svg || row.image_url) return "şekilli";
  if (VISUAL_REFERENCE.test(prompt)) return "görsele atıf";
  if (lesson === "Türkçe" && topic === "Sözel Mantık ve Muhakeme") return "sözel mantık";
  if (prompt.length > MAX_PROMPT_CHARS) return "uzun kök";
  return null;
}

const interaction = (row) => (typeof row.interaction_data === "string" ? JSON.parse(row.interaction_data) : row.interaction_data);

/** Kök, şıklar ve doğru cevap aynıysa iki satır aynı sorudur. */
export function contentKey(row) {
  const { options, correctIndex } = interaction(row);
  const norm = (s) => String(s).toLocaleLowerCase("tr-TR").replace(/[^\p{L}\p{N}]+/gu, "");
  return [norm(row.prompt_text), norm(options[correctIndex]), ...options.map(norm).sort()].join("|");
}

/**
 * Paylaşılacak satırları seçer. Birebir kopyalardan yalnızca en küçük kimlikli
 * olan alınır; seçim girdi sırasından bağımsızdır.
 */
export function selectShared(rows) {
  const excluded = {};
  const seen = new Set();
  const selected = [];
  for (const row of [...rows].sort((a, b) => a.id.localeCompare(b.id))) {
    if (row.question_type !== "multiple_choice") continue;
    let reason = shareExclusion(row);
    if (!reason) {
      const key = contentKey(row);
      if (seen.has(key)) reason = "birebir kopya";
      seen.add(key);
    }
    if (reason) excluded[reason] = (excluded[reason] ?? 0) + 1;
    else selected.push(row);
  }
  return { selected, excluded };
}

export function buildSql(selected) {
  const sorted = [...selected].sort(
    (a, b) => a.lesson.localeCompare(b.lesson, "tr") || a.topic.localeCompare(b.topic, "tr") || a.id.localeCompare(b.id),
  );
  const count = sorted.length;
  const lessons = [...new Set(sorted.map((r) => r.lesson))];
  const summary = lessons
    .map((lesson) => {
      const rows = sorted.filter((r) => r.lesson === lesson);
      const hard = rows.filter((r) => r.difficulty === 3).length;
      return `--   ${lesson}: ${rows.length} (tüm düzeyler ${rows.length - hard}, yalnız lisans ${hard})`;
    })
    .join("\n");
  let group = "";
  const values = sorted
    .map((r, i) => {
      const label = `${r.lesson} · ${r.topic}`;
      const comment = label === group ? "" : `  -- ${label}\n`;
      group = label;
      return `${comment}  ('${r.id}')${i === count - 1 ? "" : ","}`;
    })
    .join("\n");

  return `-- =============================================================================
-- 24_task141_ekpss_shared_pool.sql — TASK-141: B Grubu sorularını E-KPSS'ye paylaşma
-- Üretici: tools/ekpss/build_share_migration.mjs (elle düzenlemeyin)
-- =============================================================================
-- ${count} soruya E-KPSS kapsamı ekler (Genel / Görme / İşitme-2 kitapçığı):
${summary}
--
--   • exam_scopes: zorluk 1–2 → 'ekpss_common', zorluk 3 → 'ekpss_lisans'
--   • source_variant = 'standard': İşitme-1 / Zihinsel seçimine gitmez, B Grubu etkilenmez
--   • disability_variant'a dokunulmaz (dolu olursa soru B Grubu'ndan kaybolur)
--
-- Güncel Bilgiler bilinçli olarak dışarıdadır (doğru şık yığılması).
-- Birebir kopya sorulardan yalnızca biri listededir. Kopya temizliği yapılırsa
-- BU LİSTEDEKİ satırlar korunmalıdır.
-- İçerik SQL'leri (ör. Matematik) yeniden yüklenirse exam_scopes ezilir; bu dosyayı
-- ardından tekrar çalıştırın. Idempotenttir. Supabase SQL Editor'da tek seferde çalıştırın.
-- Editör "RLS" uyarısı gösterirse "Run without RLS" seçin. Geçici tablo commit
-- sonrasında da durur; editör sona RLS satırı eklese bile hata vermez.
--
-- Geri alma (aynı kimlik listesiyle):
--   update public.questions q set
--     exam_scopes = array_remove(array_remove(q.exam_scopes, 'ekpss_common'), 'ekpss_lisans'),
--     source_variant = null
--   from <liste> s where q.id = s.id;
-- =============================================================================

begin;

drop table if exists pg_temp.ekpss_share_ids;
create temp table ekpss_share_ids (id uuid primary key) on commit preserve rows;

insert into ekpss_share_ids (id) values
${values};

-- Liste hazırlandığından beri satırlar değiştiyse hiçbir şey yazmadan dur.
do $$
declare
  v_ok integer;
begin
  select count(*) into v_ok
    from ekpss_share_ids s
    join public.questions q on q.id = s.id
   where q.is_active
     and q.disability_variant is null
     and (q.source_variant is null or q.source_variant = 'standard')
     and q.figure_svg is null
     and q.image_url is null;
  if v_ok <> ${count} then
    raise exception 'E-KPSS paylaşımı: ${count} sorudan yalnız % tanesi uygun; listeyi yeniden üretin.', v_ok;
  end if;
end $$;

update public.questions q
   set exam_scopes = array_append(
         q.exam_scopes,
         case when q.difficulty = 3 then 'ekpss_lisans' else 'ekpss_common' end
       )
  from ekpss_share_ids s
 where q.id = s.id
   and not (q.exam_scopes && array['ekpss_common', 'ekpss_lisans']);

update public.questions q
   set source_variant = 'standard'
  from ekpss_share_ids s
 where q.id = s.id
   and q.source_variant is null;

do $$
declare
  v_done integer;
begin
  select count(*) into v_done
    from ekpss_share_ids s
    join public.questions q on q.id = s.id
   where q.source_variant = 'standard'
     and q.exam_scopes && array['ekpss_common', 'ekpss_lisans'];
  if v_done <> ${count} then
    raise exception 'E-KPSS paylaşımı: ${count} sorudan % tanesi etiketlendi.', v_done;
  end if;
end $$;

commit;
`;
}

if (process.argv[1] && import.meta.url === pathToFileURL(resolve(process.argv[1])).href) {
  const index = process.argv.indexOf("--pool");
  if (index < 0 || !process.argv[index + 1]) {
    console.error("Kullanım: node tools/ekpss/build_share_migration.mjs --pool <questions.json>");
    process.exit(1);
  }
  const { selected, excluded } = selectShared(JSON.parse(readFileSync(resolve(process.argv[index + 1]), "utf8")));
  writeFileSync(OUTPUT, buildSql(selected));
  console.log(`${selected.length} soru paylaşılacak → docs/supabase_migrations/24_task141_ekpss_shared_pool.sql`);
  console.log("Dışarıda kalan:", excluded);
}
