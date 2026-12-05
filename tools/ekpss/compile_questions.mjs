#!/usr/bin/env node
/**
 * E-KPSS Soru Derleyicisi — TASK-141
 * `docs/soru_havuzu/ekpss/NN_ders_konu_varyant.md` dosyalarını doğrular ve Supabase'e
 * yüklenecek idempotent SQL üretir.
 *
 * Kullanım:
 *   node tools/ekpss/compile_questions.mjs           → doğrular, sql/ altına yazar
 *   node tools/ekpss/compile_questions.mjs --check   → yalnızca doğrulama
 *
 * Biçim ve kurallar: docs/soru_havuzu/ekpss/FORMAT.md
 */
import { mkdirSync, readFileSync, readdirSync, writeFileSync } from "node:fs";
import { basename, dirname, join, relative, resolve } from "node:path";
import { fileURLToPath, pathToFileURL } from "node:url";

import { loadCanonicalCurriculum, parseFrontmatter } from "../konu_anlatimi_to_sql.mjs";
import { uuidV5 } from "../math/compile_questions.mjs";
import { evalExpr, nearlyEqual } from "../math/expr.mjs";
import { optionValue } from "../math/option_value.mjs";

const ROOT = resolve(dirname(fileURLToPath(import.meta.url)), "..", "..");
const DEFAULT_DIR = join(ROOT, "docs", "soru_havuzu", "ekpss");

/** E-KPSS soru kimliklerinin UUID ad alanı (değiştirilmemeli!). */
const NAMESPACE = "c1d7a9e4-5b32-4f08-9a6d-2e84b0f7c315";
const LETTERS = ["A", "B", "C", "D", "E"];

/** Dosyadaki `varyant` → veritabanındaki `source_variant` ve kimlik kısaltması. */
export const VARIANTS = {
  standart: { sourceVariant: "standard", short: "st" },
  sade: { sourceVariant: "simplified", short: "sd" },
};

/** B Grubu müfredatında olmayan, yalnızca E-KPSS'ye özgü konu adları. */
const EKPSS_ONLY_TOPICS = { Tarih: ["Türk Kültür ve Medeniyetleri"] };

/** Sade dil sınırları (PLAN.md §3) ve standart kitapçıkta uzun paragraf sınırı (§2). */
export const LIMITS = {
  sadeStemChars: 160,
  sadeStemSentences: 2,
  sadeSentenceWords: 12,
  sadeOptionWords: 4,
  standardStemChars: 350,
};

const sentences = (text) => text.split(/(?<=[.?!])\s+/).map((s) => s.trim()).filter(Boolean);
const words = (text) => text.split(/\s+/).filter((w) => /[\p{L}\p{N}]/u.test(w));
const lower = (text) => text.toLocaleLowerCase("tr-TR");

/** Zorluk 3 yalnız lisans adayına gider; 1–2 tüm düzeylere (PLAN.md §2). */
export const scopesFor = (difficulty) => (difficulty === 3 ? ["ekpss_lisans"] : ["ekpss_common"]);

function parseSections(block) {
  const fields = {};
  const sections = {};
  let current = null;
  for (const line of block.replace(/\r/g, "").split("\n").slice(1)) {
    const header = /^\*\*(Soru|Şıklar|Açıklama|Çeldirici Tuzağı):\*\*\s*$/.exec(line.trim());
    if (header) {
      current = header[1];
      sections[current] = "";
      continue;
    }
    if (current === null) {
      const field = /^-\s*(zorluk|dogru|dogrulama)\s*:\s*(.*)$/.exec(line.trim());
      if (field) fields[field[1]] = field[2].trim();
      else if (line.trim()) sections.__unknown = line.trim();
      continue;
    }
    sections[current] += line + "\n";
  }
  for (const key of Object.keys(sections)) sections[key] = sections[key].trim();
  return { fields, sections };
}

/** E-KPSS'de LaTeX yoktur; düz yazılan `3/4` kesri de sayı sayılır. */
export function numericValue(option) {
  const fraction = /^(-?\d+)\/(\d+)$/.exec(option.trim());
  if (fraction) return Number(fraction[2]) === 0 ? null : Number(fraction[1]) / Number(fraction[2]);
  return optionValue(option);
}

/**
 * Matematikte yanlış cevap anahtarını yayından önce yakalar: `dogrulama` ifadesi
 * sorudaki verilerden hesaplanır ve yalnızca doğru şıkkın değerine eşit olmalıdır.
 */
function verifyAnswer(q, E) {
  const values = q.options.map(numericValue);
  const allNumeric = values.length === 5 && values.every((v) => v !== null);
  if (!q.check) return E('"- dogrulama:" alanı eksik (sayısal cevapta ifade, sözel cevapta "yok")');
  if (q.check === "yok") {
    if (allNumeric) E('şıkların hepsi sayı; "dogrulama: yok" yazılamaz');
    return;
  }
  if (!allNumeric) return E("doğrulanan soruda beş şık da sayı olmalı");
  if (values.some((v, i) => values.findIndex((w) => nearlyEqual(v, w, 1e-9)) !== i)) E("iki şık sayısal olarak eşit");
  let expected;
  try {
    expected = evalExpr(q.check);
  } catch (error) {
    return E(`dogrulama ifadesi hesaplanamadı → ${error.message}`);
  }
  if (!nearlyEqual(values[q.correctIndex], expected, 1e-9)) E(`CEVAP ANAHTARI HATALI: dogrulama ${expected}, doğru şık "${q.options[q.correctIndex]}"`);
}

function validateQuestion(q, variant, lesson) {
  const errors = [];
  const E = (m) => errors.push(`${q.key}: ${m}`);

  if (![1, 2, 3].includes(q.difficulty)) E("zorluk 1, 2 veya 3 olmalı");
  if (q.correctIndex < 0) E("dogru A–E olmalı");
  if (!q.prompt) E("soru metni boş");
  if (q.options.length !== 5) E(`tam 5 şık olmalı (bulunan: ${q.options.length})`);
  if (new Set(q.options.map(lower)).size !== q.options.length) E("şıklar birbirinden farklı olmalı");
  if (q.explanation.length < 60) E("açıklama en az 60 karakter olmalı");
  if (q.trap.length < 40) E("çeldirici tuzağı en az 40 karakter olmalı");

  if (lesson === "Matematik & Geometri") verifyAnswer(q, E);

  const all = [q.prompt, ...q.options, q.explanation, q.trap].join("\n");
  if (/\$|\*\*|->|<\/?[a-z]|\p{Extended_Pictographic}/u.test(all)) E("LaTeX, Markdown, HTML, ok veya emoji kullanılamaz");
  if (/\b[A-E]\s+(şıkkı|seçeneği)/u.test(`${q.explanation} ${q.trap}`)) E("şıklara harfle değil metniyle atıf yapılmalı");
  if (/(şekil|grafik|harita|tablo|görsel)(de|da|deki|daki|ye|ya)?\b/iu.test(q.prompt)) E("görme kitapçığı kuralı: görsele atıf yapılamaz");

  const answer = q.options[q.correctIndex];
  const wrong = q.options.filter((_, i) => i !== q.correctIndex);
  const quoted = [...q.trap.matchAll(/"([^"]+)"/g)].map((m) => lower(m[1]));
  if (!wrong.some((o) => quoted.includes(lower(o)))) E('tuzak, yanlış bir şıkkın metnini çift tırnakla anmalı');
  if (answer && quoted.length && quoted[0] === lower(answer)) E("tuzak doğru cevabı tuzak gibi anlatıyor");

  if (variant === "standart" && q.prompt.length > LIMITS.standardStemChars) {
    E(`standart kök en çok ${LIMITS.standardStemChars} karakter olmalı (${q.prompt.length})`);
  }
  if (variant === "sade") {
    if (q.difficulty === 3) E("sade soruda zorluk yalnız 1 veya 2");
    if (q.prompt.length > LIMITS.sadeStemChars) E(`sade kök en çok ${LIMITS.sadeStemChars} karakter olmalı (${q.prompt.length})`);
    if (sentences(q.prompt).length > LIMITS.sadeStemSentences) E("sade kök en çok 2 cümle olmalı");
    for (const s of [q.prompt, q.explanation, q.trap].flatMap(sentences)) {
      if (words(s).length > LIMITS.sadeSentenceWords) E(`sade cümle en çok ${LIMITS.sadeSentenceWords} sözcük olmalı → "${s}"`);
    }
    for (const o of q.options) {
      if (words(o).length > LIMITS.sadeOptionWords) E(`sade şık en çok ${LIMITS.sadeOptionWords} sözcük olmalı → "${o}"`);
    }
    if (/(değil|olamaz|söylenemez|ulaşılamaz|hariç|yoktur)/iu.test(q.prompt)) E("sade soruda olumsuz kök olamaz");
    if (/(^|\s)(I|II|III)\.\s/u.test(q.prompt)) E("sade soruda öncül kullanılamaz");
  }
  return errors;
}

/** Bir Markdown dosyasını ayrıştırıp doğrular. */
export function parseQuestionFile(content, { fileName, curriculum }) {
  const errors = [];
  const { meta, body } = parseFrontmatter(content);
  const { ders: lesson, konu: topic, kod: code, varyant: variant } = meta;

  if (!VARIANTS[variant]) errors.push(`${fileName}: "varyant" standart veya sade olmalı`);
  if (!/^[a-z]{2,6}$/.test(code ?? "")) errors.push(`${fileName}: "kod" 2–6 küçük harf olmalı`);
  const topics = [...(curriculum?.get(lesson) ?? []), ...(EKPSS_ONLY_TOPICS[lesson] ?? [])];
  if (curriculum && !topics.includes(topic)) errors.push(`${fileName}: kanonik olmayan ders/konu "${lesson} / ${topic}"`);

  const prefix = `ekpss-${code}-${VARIANTS[variant]?.short}-`;
  const questions = body
    .split(/^### +/m)
    .slice(1)
    .map((block, index) => {
      const key = block.split("\n")[0].trim();
      const { fields, sections } = parseSections(block);
      const optionLines = (sections["Şıklar"] ?? "").split("\n").map((l) => l.trim()).filter(Boolean);
      const options = optionLines.map((line, i) => (line.startsWith(`${LETTERS[i]}) `) ? line.slice(3).trim() : ""));
      const q = {
        key,
        sequence: index + 1,
        difficulty: Number(fields.zorluk),
        check: fields.dogrulama,
        correctIndex: LETTERS.indexOf(fields.dogru),
        prompt: sections["Soru"] ?? "",
        options: options.filter(Boolean),
        explanation: sections["Açıklama"] ?? "",
        trap: sections["Çeldirici Tuzağı"] ?? "",
      };
      // Sıra numarası `order_index` olur; kimlik sırayla gitmezse testler karışır.
      if (key !== `${prefix}${String(index + 1).padStart(3, "0")}`) errors.push(`${fileName} › ${key}: kimlik ${prefix}NNN biçiminde ve sıralı olmalı`);
      if (sections.__unknown) errors.push(`${fileName} › ${key}: tanınmayan satır → "${sections.__unknown}"`);
      if (optionLines.length !== q.options.length) errors.push(`${fileName} › ${key}: şık satırları "A) …"–"E) …" olmalı`);
      errors.push(...validateQuestion(q, variant, lesson).map((m) => `${fileName} › ${m}`));
      return q;
    });

  if (!questions.length) errors.push(`${fileName}: hiç soru yok`);
  // Mevcut havuzdaki "hep A" yığılmasını yeni partilere taşımamak için harf dengesi zorunlu.
  if (questions.length >= 10) {
    for (const [i, letter] of LETTERS.entries()) {
      const share = questions.filter((q) => q.correctIndex === i).length / questions.length;
      if (share < 0.15 || share > 0.25) errors.push(`${fileName}: doğru şık ${letter} oranı %${Math.round(share * 100)} (beklenen %15–25)`);
    }
  }
  return { meta: { lesson, topic, code, variant }, questions, errors };
}

/** Veritabanı satırı (SQL ve testler aynı nesneyi kullanır). */
export function toRow(meta, q) {
  return {
    id: uuidV5(q.key, NAMESPACE),
    lesson: meta.lesson,
    topic: meta.topic,
    question_type: "multiple_choice",
    difficulty: q.difficulty,
    prompt_text: q.prompt,
    interaction_data: { options: q.options, correctIndex: q.correctIndex },
    explanation: q.explanation,
    distractor_trap: q.trap,
    exam_scopes: scopesFor(q.difficulty),
    source_variant: VARIANTS[meta.variant].sourceVariant,
    order_index: q.sequence,
  };
}

const sqlText = (value) => `'${String(value).replace(/'/g, "''")}'`;

export function buildSql(parsed, sourcePath) {
  const values = parsed.questions.map((q) => {
    const r = toRow(parsed.meta, q);
    return (
      `-- ${q.key}\n(${sqlText(r.id)}, ${sqlText(r.lesson)}, ${sqlText(r.topic)}, ${sqlText(r.question_type)}, ${r.difficulty},\n` +
      ` ${sqlText(r.prompt_text)},\n ${sqlText(JSON.stringify(r.interaction_data))}::jsonb,\n ${sqlText(r.explanation)},\n ${sqlText(r.distractor_trap)},\n` +
      ` array[${r.exam_scopes.map(sqlText).join(", ")}]::text[], ${sqlText(r.source_variant)}, ${r.order_index}, false)`
    );
  });
  const ids = parsed.questions.map((q) => `  ${sqlText(toRow(parsed.meta, q).id)}`).join(",\n");
  return `-- =============================================================================
-- E-KPSS · ${parsed.meta.lesson} · ${parsed.meta.topic} · ${parsed.meta.variant} · ${parsed.questions.length} soru
-- Kaynak: ${sourcePath} (elle düzenlemeyin; derleyici üretir)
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
${values.join(",\n")}
on conflict (id) do update set
  lesson = excluded.lesson, topic = excluded.topic, question_type = excluded.question_type,
  difficulty = excluded.difficulty, prompt_text = excluded.prompt_text,
  interaction_data = excluded.interaction_data, explanation = excluded.explanation,
  distractor_trap = excluded.distractor_trap, exam_scopes = excluded.exam_scopes,
  source_variant = excluded.source_variant, order_index = excluded.order_index;

commit;

-- Yayına alma (yalnızca PLAN.md §4 kod işleri tamamlandıktan sonra):
-- update public.questions set is_active = true where id in (
${ids.split("\n").map((l) => `-- ${l}`).join("\n")}
-- );
`;
}

export function compileAll({ dir = DEFAULT_DIR, check = false } = {}) {
  const curriculum = loadCanonicalCurriculum();
  const files = readdirSync(dir).filter((n) => /^\d{2}_.+\.md$/.test(n)).sort().map((n) => join(dir, n));
  const errors = [];
  const prompts = new Map();
  const keys = new Map();
  const all = files.map((path) => {
    const parsed = parseQuestionFile(readFileSync(path, "utf8"), { fileName: basename(path), curriculum });
    errors.push(...parsed.errors);
    for (const q of parsed.questions) {
      // Aynı kimlik iki dosyada olursa UUID çakışır ve biri diğerinin üzerine yazılır.
      if (keys.has(q.key)) errors.push(`${q.key}: kimlik ${keys.get(q.key)} dosyasında da var`);
      keys.set(q.key, basename(path));
      const norm = lower(q.prompt.replace(/\s+/g, " "));
      if (prompts.has(norm)) errors.push(`${q.key}: aynı soru metni ${prompts.get(norm)} ile tekrar ediyor`);
      prompts.set(norm, q.key);
    }
    return { path, parsed };
  });
  if (!check && errors.length === 0) {
    mkdirSync(join(dir, "sql"), { recursive: true });
    for (const { path, parsed } of all) {
      writeFileSync(join(dir, "sql", basename(path).replace(/\.md$/, ".sql")), buildSql(parsed, relative(ROOT, path)));
    }
  }
  return { errors, all };
}

if (process.argv[1] && import.meta.url === pathToFileURL(resolve(process.argv[1])).href) {
  const check = process.argv.includes("--check");
  const { errors, all } = compileAll({ check });
  for (const e of errors) console.log(`HATA  ${e}`);
  for (const { path, parsed } of all) {
    const count = (fn) => parsed.questions.filter(fn).length;
    console.log(
      `${basename(path)}: ${parsed.questions.length} soru · zorluk 1/2/3 ${[1, 2, 3].map((d) => count((q) => q.difficulty === d)).join("/")} · ` +
        `doğru şık A–E ${LETTERS.map((_, i) => count((q) => q.correctIndex === i)).join("/")}`,
    );
  }
  if (errors.length) {
    console.log(`\n✗ ${errors.length} hata — SQL üretilmedi.`);
    process.exit(1);
  }
  console.log(check ? "\n✓ Doğrulama başarılı." : "\n✓ SQL yazıldı → docs/soru_havuzu/ekpss/sql/");
}
