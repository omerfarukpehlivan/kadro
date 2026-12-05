/**
 * TASK-205: Tarih, Coğrafya ve Vatandaşlık sorularında doğru şık harfi dağılımını dengeler.
 *
 * Girdi: `public.questions` satırlarının JSON dökümü (salt okuma).
 * Çıktı: canlı için migration ve aynı sırayı taşıyan `sample_questions.json`.
 *
 * Çalıştırma: node tools/options/balance_options.mjs <questions.json>
 */
import { createHash } from "node:crypto";
import { readFileSync, writeFileSync } from "node:fs";
import { resolve } from "node:path";
import { pathToFileURL } from "node:url";

export const LESSONS = ["Tarih", "Coğrafya", "Vatandaşlık"];
const LETTERS = 5;

const LETTER_REFERENCE =
  /\b[A-E](?:\s*(?:,|ve|veya|ile|\/)\s*[A-E])*\s*(?:şık|seçene)|\([A-E]\)|(?:şık|seçenek)\s+[A-E]\b/;
const ROMAN_PREMISE =
  /^(yalnız\s+)?(I|II|III|IV|V)(\s*(,|ve|-|–)\s*(I|II|III|IV|V))*$/i;

const sha = (text) => createHash("sha256").update(text, "utf8").digest("hex");

/** Şık sırası anlam taşıyorsa nedenini döndürür; aksi halde `null`. */
export function fixedReason({ options, texts = [] }) {
  if (texts.some((text) => LETTER_REFERENCE.test(text ?? ""))) return "harf atfı";
  if (options.every((o) => ROMAN_PREMISE.test(o.trim()))) return "öncül";
  const numbers = options.map((o) => o.match(/^\s*(\d+)/)?.[1]);
  if (numbers.every(Boolean) && numbers.every((n, i) => i === 0 || +numbers[i - 1] < +n)) {
    return "sayı dizisi";
  }
  if (options.some((o) => /^(hepsi|hiçbiri)/i.test(o.trim()))) return "hepsi/hiçbiri";
  return null;
}

/** Doğru şıkkı `target` konumuna taşır; `perm[eskiİndeks] = yeniİndeks`. */
export function moveCorrect(options, correctIndex, target) {
  const order = options.map((_, i) => i).filter((i) => i !== correctIndex);
  order.splice(target, 0, correctIndex);
  return {
    options: order.map((i) => options[i]),
    correctIndex: target,
    perm: options.map((_, i) => order.indexOf(i)),
  };
}

/**
 * Grup içinde doğru harfleri dengeler. Sabit öğeler yerinde kalır ve sayıma
 * girer; diğerleri anahtar özetine göre sıralanıp en az kullanılan harfe konur.
 * `items`: { key, group, options, correctIndex, fixed, base? }
 */
export function balance(items) {
  const counts = new Map();
  const countsFor = (group) => {
    if (!counts.has(group)) counts.set(group, Array(LETTERS).fill(0));
    return counts.get(group);
  };
  for (const item of items) if (item.fixed) countsFor(item.group)[item.correctIndex]++;
  const result = new Map();
  const movable = items
    .filter((item) => !item.fixed)
    .sort((a, b) => sha(a.key).localeCompare(sha(b.key)));
  for (const item of movable) {
    const c = countsFor(item.group);
    const target = c.indexOf(Math.min(...c));
    c[target]++;
    result.set(item.key, moveCorrect(item.options, item.correctIndex, target));
  }
  return result;
}

/** Postgres `jsonb::text` biçiminde dizi özeti. */
export const optionsMd5 = (options) =>
  createHash("md5")
    .update(`[${options.map((o) => JSON.stringify(o)).join(", ")}]`, "utf8")
    .digest("hex");

export function liveChanges(rows) {
  const items = rows
    .filter(
      (r) =>
        LESSONS.includes(r.lesson) &&
        r.question_type === "multiple_choice" &&
        r.exam_scopes.some((s) => s.startsWith("b_grubu")),
    )
    .map((r) => ({
      key: r.id,
      group: `${r.lesson}::${r.topic}`,
      lesson: r.lesson,
      prompt: r.prompt_text,
      options: r.interaction_data.options,
      correctIndex: r.interaction_data.correctIndex,
      fixed: fixedReason({
        options: r.interaction_data.options,
        texts: [r.explanation, r.distractor_trap],
      }),
    }));
  const moved = balance(items);
  return { items, moved };
}

export function buildMigration({ items, moved }) {
  const changed = items
    .filter((i) => moved.has(i.key) && moved.get(i.key).correctIndex !== i.correctIndex)
    .sort((a, b) => a.key.localeCompare(b.key));
  const values = changed
    .map((i) => {
      const next = moved.get(i.key);
      return `  ('${i.key}','${optionsMd5(i.options)}','${optionsMd5(next.options)}',${i.correctIndex},'{${next.perm.join(",")}}')`;
    })
    .join(",\n");
  return `-- =============================================================================
-- 29_task205_option_balance.sql — TASK-205: Tarih / Coğrafya / Vatandaşlık şık sırası
-- =============================================================================
-- ${changed.length} sorunun şık sırası ve correctIndex değeri birlikte değişir; soru ve
-- şık metinleri değişmez. Harf atfı yapan, öncüllü, sayı dizili ve "Hiçbiri"
-- şıklı sorular yerinde kalır. Yarım kalan testlerdeki işaretli şıklar taşınır.
--
-- Üretici: tools/options/balance_options.mjs (elle düzenlemeyin).
-- Bir soru ne eski ne yeni haliyle bulunamazsa hiçbir satır değişmez. Idempotenttir.
-- Editör "RLS" uyarısı gösterirse "Run without RLS" seçin.
-- =============================================================================

begin;

drop table if exists pg_temp.task205_order;
create temp table task205_order (
  id uuid primary key, eski_md5 text not null, yeni_md5 text not null,
  eski_dogru int not null, perm int[] not null
) on commit preserve rows;

insert into task205_order (id, eski_md5, yeni_md5, eski_dogru, perm) values
${values};

do $$
declare
  eksik int;
begin
  select count(*) into eksik
    from task205_order t
   where not exists (
     select 1 from public.questions q
      where q.id = t.id
        and ((md5((q.interaction_data -> 'options')::text) = t.eski_md5
              and (q.interaction_data ->> 'correctIndex')::int = t.eski_dogru)
          or (md5((q.interaction_data -> 'options')::text) = t.yeni_md5
              and (q.interaction_data ->> 'correctIndex')::int = t.perm[t.eski_dogru + 1])));
  if eksik > 0 then
    raise exception 'TASK-205: % soru beklenen haliyle bulunamadı; değişiklik yapılmadı.', eksik;
  end if;
end $$;

drop table if exists pg_temp.task205_hedef;
create temp table task205_hedef on commit preserve rows as
  select t.id, t.eski_dogru, t.perm
    from task205_order t
    join public.questions q
      on q.id = t.id and md5((q.interaction_data -> 'options')::text) = t.eski_md5;

-- Yarım kalan testler: işaretli şık indeksleri yeni sıraya taşınır.
update public.user_active_attempts a
   set answers = (
         select coalesce(jsonb_object_agg(
                  c.key,
                  case
                    when h.id is not null and c.value::text ~ '^[0-4]$'
                      then to_jsonb(h.perm[(c.value::text)::int + 1])
                    else c.value
                  end), '{}'::jsonb)
           from jsonb_each(a.answers) c
           left join task205_hedef h
             on c.key ~ '^[0-9]{1,3}$'
            and h.id::text = a.question_ids[(c.key)::int + 1]),
       updated_at = now()
 where a.answers <> '{}'::jsonb
   and exists (select 1 from task205_hedef h where h.id::text = any (a.question_ids));

update public.questions q
   set interaction_data = q.interaction_data || jsonb_build_object(
         'options', (
           select jsonb_agg(o.value order by h.perm[o.n])
             from jsonb_array_elements(q.interaction_data -> 'options')
                  with ordinality as o(value, n)),
         'correctIndex', h.perm[h.eski_dogru + 1])
  from task205_hedef h
 where q.id = h.id;

commit;

-- Beklenen sonuç: üç derste her harf %15–25.
select lesson as ders, chr(65 + (interaction_data ->> 'correctIndex')::int) as dogru_sik,
       count(*) as soru,
       round(100.0 * count(*) / sum(count(*)) over (partition by lesson), 1) as yuzde
  from public.questions
 where lesson in ('Tarih', 'Coğrafya', 'Vatandaşlık') and question_type = 'multiple_choice'
   and is_active and exam_scopes && array['b_grubu_gk', 'b_grubu_gygk']
 group by 1, 2
 order by 1, 2;
`;
}

/** Yedek havuz: canlıyla aynı soru canlıdaki sırayı alır, kalanlar kendi içinde dengelenir. */
export function balanceSample(sample, { items, moved }) {
  const norm = (text) => text.replace(/\s+/g, " ").trim();
  const keyOf = (lesson, prompt, options) => `${lesson}|${norm(prompt)}|${JSON.stringify(options)}`;
  const live = new Map(items.map((i) => [keyOf(i.lesson, i.prompt, i.options), i]));
  const entries = sample
    .map((q, index) => ({ q, index }))
    .filter(({ q }) => LESSONS.includes(q.lesson))
    .map(({ q, index }) => {
      const match = live.get(keyOf(q.lesson, q.prompt_text ?? q.text, q.options));
      const fixed = match
        ? true
        : fixedReason({ options: q.options, texts: [q.explanation, q.distractor_trap ?? q.distractorTrap] });
      const next = match ? moved.get(match.key) : undefined;
      return {
        key: `${index}|${q.prompt_text ?? q.text}`,
        group: `${q.lesson}::${q.topic}`,
        index,
        options: next?.options ?? q.options,
        correctIndex: next?.correctIndex ?? q.correctIndex,
        fixed: Boolean(fixed),
        next,
      };
    });
  const rest = balance(entries);
  const out = sample.map((q) => ({ ...q }));
  for (const entry of entries) {
    const next = entry.next ?? rest.get(entry.key);
    if (next) Object.assign(out[entry.index], { options: next.options, correctIndex: next.correctIndex });
  }
  return out;
}

if (import.meta.url === pathToFileURL(process.argv[1] ?? "").href) {
  const root = resolve(import.meta.dirname, "../..");
  const rows = JSON.parse(readFileSync(process.argv[2], "utf8"));
  const changes = liveChanges(rows);
  writeFileSync(
    resolve(root, "docs/supabase_migrations/29_task205_option_balance.sql"),
    buildMigration(changes),
  );
  const samplePath = resolve(root, "assets/data/questions/sample_questions.json");
  const raw = readFileSync(samplePath, "utf8");
  const next = JSON.stringify(balanceSample(JSON.parse(raw), changes), null, 2);
  writeFileSync(samplePath, raw.endsWith("\n") ? `${next}\n` : next);

  for (const lesson of LESSONS) {
    const list = changes.items.filter((i) => i.lesson === lesson);
    const dist = Array(LETTERS).fill(0);
    for (const i of list) dist[changes.moved.get(i.key)?.correctIndex ?? i.correctIndex]++;
    const fixed = list.filter((i) => i.fixed).length;
    console.log(lesson, list.length, "sabit", fixed, dist.map((n) => `${((100 * n) / list.length).toFixed(1)}%`).join(" "));
  }
}
