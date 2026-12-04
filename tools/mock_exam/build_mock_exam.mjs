#!/usr/bin/env node
/**
 * Sınavist Deneme Sınavı Derleyicisi — TASK-190
 *
 * `docs/denemeler/<deneme>/` klasöründeki deneme tanımını (`deneme.json`) ve ders
 * dosyalarını (`NN_ders.md`) doğrular, Supabase'e yüklenecek idempotent migration
 * SQL'ini üretir. Soru biçimi matematik derleyicisiyle aynıdır
 * (`docs/soru_havuzu/matematik/FORMAT.md`); ek olarak her soruda `- konu:` alanı,
 * Güncel Bilgiler sorularında `- tarih:` ve `- kaynak:` alanları bulunur.
 *
 * Kullanım:
 *   node tools/mock_exam/build_mock_exam.mjs --check                 → yalnızca doğrula
 *   node tools/mock_exam/build_mock_exam.mjs                         → migration SQL yaz
 *   node tools/mock_exam/build_mock_exam.mjs --preview               → ayrıca _onizleme.html
 *   node tools/mock_exam/build_mock_exam.mjs --exam docs/denemeler/gygk_01
 *
 * Biçim ve kurallar: docs/denemeler/README.md
 */
import { existsSync, readFileSync, writeFileSync } from "node:fs";
import { dirname, join, relative, resolve } from "node:path";
import { fileURLToPath, pathToFileURL } from "node:url";

import { loadCanonicalCurriculum, parseFrontmatter } from "../konu_anlatimi_to_sql.mjs";
import { buildPreview, enableKatexCheck, uuidV5, validateQuestion } from "../math/compile_questions.mjs";

const ROOT = resolve(dirname(fileURLToPath(import.meta.url)), "..", "..");
const DEFAULT_EXAM_DIR = join(ROOT, "docs", "denemeler", "gygk_01");
const LETTERS = ["A", "B", "C", "D", "E"];
const MATH_LESSON = "Matematik & Geometri";

/** Deneme soruları konu testlerine karışmasın diye ayrı soru tipiyle saklanır. */
export const MOCK_EXAM_QUESTION_TYPE = "mock_exam";

const SECTION_RE = /^\*\*(Soru|Şekil|Şıklar|Açıklama|Çeldirici Tuzağı):\*\*\s*$/;
const FIELD_RE =
  /^-\s*(konu|zorluk|dogru|doğru|dogrulama|doğrulama|degerler|değerler|tarih|kaynak)\s*:\s*(.*)$/;

const fold = (k) => k.normalize("NFD").replace(/[̀-ͯ]/g, "").replace("ı", "i");

// ---------------------------------------------------------------------------
/** Bir ders dosyasındaki soru bloklarını ayrıştırır ve tek tek doğrular. */
export function parseSectionFile(content, { fileName, section, examCode, curriculum }) {
  const errors = [];
  const warnings = [];
  const { meta, body, hasFrontmatter } = parseFrontmatter(content);
  if (!hasFrontmatter) errors.push(`${fileName}: ön bilgi (--- ders ---) eksik`);
  if (meta.ders !== section.lesson)
    errors.push(`${fileName}: "ders" deneme.json ile aynı olmalı ("${section.lesson}", yazılan "${meta.ders ?? ""}")`);
  const topics = curriculum.get(section.lesson) ?? [];

  const questions = [];
  const blocks = body.split(/^### +/m).slice(1);
  blocks.forEach((block, idx) => {
    const lines = block.replace(/\r/g, "").split("\n");
    const key = lines[0].trim();
    const where = `${fileName} › ${key}`;
    const q = { key, fields: {}, sections: {}, errors: [], warnings: [] };
    const expectedKey = `${examCode}-${section.code}-${String(idx + 1).padStart(2, "0")}`;
    if (key !== expectedKey) q.errors.push(`${where}: kimlik sırayla "${expectedKey}" olmalı`);

    let current = null;
    let inFence = false;
    for (const line of lines.slice(1)) {
      if (!inFence) {
        const sm = SECTION_RE.exec(line.trim());
        if (sm) {
          current = sm[1];
          if (q.sections[current] !== undefined) q.errors.push(`${where}: "${current}" bölümü iki kez yazılmış`);
          q.sections[current] = "";
          continue;
        }
        const fm = current === null ? FIELD_RE.exec(line.trim()) : null;
        if (fm) {
          q.fields[fold(fm[1])] = fm[2].trim();
          continue;
        }
      }
      if (/^```/.test(line.trim())) inFence = !inFence;
      if (current) q.sections[current] += line + "\n";
      else if (line.trim() && !/^---+$/.test(line.trim()))
        q.errors.push(`${where}: tanınmayan satır → "${line.trim().slice(0, 50)}"`);
    }
    for (const k of Object.keys(q.sections)) q.sections[k] = q.sections[k].trim();

    // Sözel derslerde sayısal doğrulama zorunlu değildir; yıl/sayı şıklı sorular da "yok" ile geçer.
    const isMath = section.lesson === MATH_LESSON;
    if (!isMath && q.fields.dogrulama === undefined) q.fields.dogrulama = "yok";
    validateQuestion(q, where);
    if (!isMath) q.errors = q.errors.filter((e) => !/şıkların hepsi sayı/.test(e));

    // Deneme kuralları (konu testlerinden daha sıkı)
    q.topic = q.fields.konu;
    if (!q.topic) q.errors.push(`${where}: "- konu:" alanı eksik`);
    else if (!topics.includes(q.topic))
      q.errors.push(`${where}: "${q.topic}" ${section.lesson} dersinin kanonik konusu değil`);
    for (const w of q.warnings.splice(0)) {
      if (/harfiyle anmıyor|doğru şıkkı/.test(w)) q.errors.push(w.replace(/^/, "")); // denemede uyarı değil hata
      else q.warnings.push(w);
    }
    if (q.correctIndex >= 0 && q.trap) {
      const mentioned = new Set(
        [...q.trap.matchAll(/(?:^|[^A-Za-zÇĞİÖŞÜçğıöşü])([A-E])(?=\)|\s+şıkk|\s+seçene|['’])/g)].map((m) => m[1])
      );
      mentioned.delete(LETTERS[q.correctIndex]);
      if (!mentioned.size) q.errors.push(`${where}: çeldirici tuzağı en az bir YANLIŞ şıkkı harfiyle anmalı`);
    }
    if (section.lesson === "Güncel Bilgiler") {
      if (!/^\d{4}-\d{2}-\d{2}$/.test(q.fields.tarih ?? ""))
        q.errors.push(`${where}: Güncel Bilgiler sorusunda "- tarih: YYYY-AA-GG" (olayın tarihi) zorunlu`);
      if (!q.fields.kaynak || q.fields.kaynak.length < 8)
        q.errors.push(`${where}: Güncel Bilgiler sorusunda "- kaynak:" (doğrulama kaynağı) zorunlu`);
      if (!/\b20\d{2}\b/.test(q.prompt)) q.errors.push(`${where}: Güncel Bilgiler soru kökü olayın yılını içermeli`);
    }
    questions.push(q);
  });

  if (questions.length !== section.questionCount)
    errors.push(`${fileName}: ${section.title} bölümünde ${section.questionCount} soru olmalı (bulunan: ${questions.length})`);
  for (const q of questions) {
    errors.push(...q.errors);
    warnings.push(...q.warnings);
  }
  return { questions, errors, warnings };
}

// ---------------------------------------------------------------------------
/** Deneme klasörünü okur; bölüm ve deneme düzeyindeki tüm kuralları uygular. */
export async function loadExam(examDir = DEFAULT_EXAM_DIR) {
  const katexChecked = await enableKatexCheck();
  const curriculum = loadCanonicalCurriculum();
  const exam = JSON.parse(readFileSync(join(examDir, "deneme.json"), "utf8"));
  const errors = [];
  const warnings = [];
  const sections = [];

  if (!/^[a-z0-9_]{3,60}$/.test(exam.id ?? "")) errors.push(`deneme.json: "id" küçük harf/rakam/_ olmalı`);
  if (!/^[a-z0-9]{2,10}$/.test(exam.code ?? "")) errors.push(`deneme.json: "code" (soru kimliği öneki) eksik`);
  const expectedOrder = (exam.expectedLessonOrder ?? []).join(" › ");
  const actualOrder = (exam.sections ?? []).map((s) => s.lesson).join(" › ");
  if (expectedOrder && expectedOrder !== actualOrder)
    errors.push(`deneme.json: ders sırası ÖSYM düzeninde olmalı (${expectedOrder}); yazılan: ${actualOrder}`);

  for (const section of exam.sections ?? []) {
    const path = join(examDir, section.file);
    if (!existsSync(path)) {
      errors.push(`${section.file}: dosya yok`);
      continue;
    }
    const parsed = parseSectionFile(readFileSync(path, "utf8"), {
      fileName: section.file,
      section,
      examCode: exam.code,
      curriculum,
    });
    errors.push(...parsed.errors);
    warnings.push(...parsed.warnings);
    sections.push({ section, questions: parsed.questions });
  }

  const all = sections.flatMap((s) => s.questions);
  const total = (exam.sections ?? []).reduce((n, s) => n + s.questionCount, 0);
  if (total !== exam.totalQuestions) errors.push(`deneme.json: bölüm toplamı ${total} ≠ totalQuestions ${exam.totalQuestions}`);
  if (all.length !== exam.totalQuestions)
    errors.push(`deneme toplam ${exam.totalQuestions} soru olmalı (bulunan: ${all.length})`);

  // Metin tekrarı
  const seen = new Map();
  for (const q of all) {
    const norm = (q.prompt ?? "").replace(/\s+/g, " ").toLowerCase();
    if (seen.has(norm) && !(exam.sharedStemKeys ?? []).flat().includes(q.key))
      errors.push(`${q.key}: aynı soru metni ${seen.get(norm)} ile tekrar ediyor`);
    seen.set(norm, q.key);
  }

  // Cevap anahtarı dengesi ve ardışık tekrar
  const answers = { A: 0, B: 0, C: 0, D: 0, E: 0 };
  for (const q of all) if (q.correctIndex >= 0) answers[LETTERS[q.correctIndex]]++;
  const ideal = all.length / 5;
  for (const [l, n] of Object.entries(answers))
    if (Math.abs(n - ideal) > Math.max(2, ideal * 0.15))
      errors.push(`cevap anahtarı dengesiz: ${l} şıkkı ${n} kez doğru (ideal ≈ ${ideal})`);
  for (const { section, questions } of sections) {
    for (let i = 2; i < questions.length; i++) {
      const [a, b, c] = [questions[i - 2], questions[i - 1], questions[i]].map((q) => q.correctIndex);
      if (a >= 0 && a === b && b === c)
        errors.push(`${section.title}: ${questions[i - 2].key}–${questions[i].key} üst üste üç kez ${LETTERS[a]} şıkkı`);
    }
  }

  // Zorluk karışımı (gerçek sınav gibi: kolay ≥ %15, zor %15–%35)
  const diff = { 1: 0, 2: 0, 3: 0 };
  for (const q of all) if (diff[q.difficulty] !== undefined) diff[q.difficulty]++;
  if (all.length) {
    if (diff[1] / all.length < 0.15) errors.push(`zorluk: kolay soru oranı %15'in altında (${diff[1]})`);
    if (diff[3] / all.length < 0.15 || diff[3] / all.length > 0.35)
      errors.push(`zorluk: zor soru oranı %15–%35 aralığında olmalı (${diff[3]})`);
  }

  return { exam, sections, errors, warnings, stats: { total: all.length, answers, diff }, katexChecked };
}

// ---------------------------------------------------------------------------
const sqlStr = (v) => (v === null || v === undefined ? "null" : `'${String(v).replace(/'/g, "''")}'`);
const sqlArr = (arr) => `array[${arr.map(sqlStr).join(", ")}]::text[]`;

/** Migration SQL'ini (tablolar + RLS + sorular + deneme sırası) üretir. */
export function buildMigrationSql({ exam, sections }, { sourceRel, migrationName }) {
  const flat = [];
  for (const { section, questions } of sections) for (const q of questions) flat.push({ section, q });

  const questionRows = flat.map(({ section, q }, i) => {
    const id = uuidV5(q.key);
    const interaction = JSON.stringify({ options: q.options, correctIndex: q.correctIndex });
    const note = [q.key, `#${i + 1}`, q.topic, q.figureSvg ? "şekilli" : null, q.verified ? "cevap hesaplandı" : null,
      q.fields.tarih ? `olay tarihi ${q.fields.tarih}` : null, q.fields.kaynak ? `kaynak: ${q.fields.kaynak}` : null]
      .filter(Boolean)
      .join(" · ");
    return (
      `  -- ${note.replace(/\n/g, " ")}\n` +
      `  (${sqlStr(id)}::uuid, ${sqlStr(section.lesson)}, ${sqlStr(q.topic)}, '${MOCK_EXAM_QUESTION_TYPE}', ${q.difficulty},\n` +
      `   ${sqlStr(q.prompt)},\n` +
      `   ${sqlStr(interaction)}::jsonb,\n` +
      `   ${sqlStr(q.explanation)},\n` +
      `   ${sqlStr(q.trap)},\n` +
      `   ${i + 1}, ${sqlArr(exam.examScopes)}, ${sqlStr(q.figureSvg)}, true)`
    );
  });

  const itemRows = flat.map(
    ({ section, q }, i) => `  (${sqlStr(exam.id)}, ${i + 1}, ${sqlStr(uuidV5(q.key))}::uuid, ${sqlStr(section.id)})`
  );
  const sectionsJson = JSON.stringify(
    exam.sections.map((s) => ({ id: s.id, lesson: s.lesson, title: s.title, questionCount: s.questionCount }))
  );

  return `-- =============================================================================
-- Sınavist (iç ad: Kadro) — Sabit Deneme Sınavları (Deneme 2.0)
-- Dosya: docs/supabase_migrations/${migrationName}
-- Görev: TASK-190 (Ortak Sözleşme)
-- Üretici: tools/mock_exam/build_mock_exam.mjs · Kaynak: ${sourceRel}
-- BU DOSYAYI ELLE DÜZENLEMEYİN: soruyu kaynak .md dosyasında düzeltip aracı yeniden çalıştırın.
--
-- Ne Yapar?
--   1. public.mock_exams: yayımlanmış sabit denemeler (başlık, süre, bölümler, PRO bayrağı).
--   2. public.mock_exam_items: denemedeki soruların ÖSYM sırası (position 1..N).
--   3. "${exam.title}" (${exam.totalQuestions} soru / ${exam.durationMinutes} dk) sorularını
--      public.questions tablosuna question_type = '${MOCK_EXAM_QUESTION_TYPE}' ile yazar.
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
--   update public.mock_exams set is_active = false where id = '${exam.id}';  -- yumuşak geri alma
--   -- Tamamen kaldırmak için (Yanlış Defteri'ndeki bu deneme kayıtları soru metnini kaybeder):
--   -- delete from public.mock_exam_items where exam_id = '${exam.id}';
--   -- delete from public.mock_exams where id = '${exam.id}';
--   -- update public.questions set is_active = false where question_type = '${MOCK_EXAM_QUESTION_TYPE}';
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
  ${sqlStr(exam.id)}, ${sqlStr(exam.family)}, ${sqlStr(exam.title)}, ${sqlStr(exam.subtitle)},
  ${exam.durationMinutes}, ${exam.totalQuestions}, ${sqlStr(sectionsJson)}::jsonb,
  ${sqlArr(exam.educationLevels)}, ${exam.isPro ? "true" : "false"}, true, ${exam.sortOrder ?? 0}, ${exam.version ?? 1},
  ${sqlStr(exam.publishedAt)}::date, now()
)
on conflict (id) do update set
  family = excluded.family, title = excluded.title, subtitle = excluded.subtitle,
  duration_minutes = excluded.duration_minutes, total_questions = excluded.total_questions,
  sections = excluded.sections, education_levels = excluded.education_levels,
  is_pro = excluded.is_pro, is_active = true, sort_order = excluded.sort_order,
  version = excluded.version, published_at = excluded.published_at, updated_at = now();

-- -----------------------------------------------------------------------------
-- 3. DENEME SORULARI (question_type = '${MOCK_EXAM_QUESTION_TYPE}')
-- -----------------------------------------------------------------------------
insert into public.questions (
  id, lesson, topic, question_type, difficulty, prompt_text, interaction_data,
  explanation, distractor_trap, order_index, exam_scopes, figure_svg, is_active
) values
${questionRows.join(",\n")}
on conflict (id) do update set
  lesson = excluded.lesson, topic = excluded.topic, question_type = excluded.question_type,
  difficulty = excluded.difficulty, prompt_text = excluded.prompt_text,
  interaction_data = excluded.interaction_data, explanation = excluded.explanation,
  distractor_trap = excluded.distractor_trap, order_index = excluded.order_index,
  exam_scopes = excluded.exam_scopes, figure_svg = excluded.figure_svg, is_active = true;

-- -----------------------------------------------------------------------------
-- 4. SORU SIRASI (önce temizlenir, sonra yazılır → yeniden çalıştırmada sıra güncellenir)
-- -----------------------------------------------------------------------------
delete from public.mock_exam_items where exam_id = ${sqlStr(exam.id)};
insert into public.mock_exam_items (exam_id, position, question_id, section_id) values
${itemRows.join(",\n")};

-- -----------------------------------------------------------------------------
-- 5. DOĞRULAMA (hata varsa transaction geri alınır)
-- -----------------------------------------------------------------------------
do $$
declare
  v_items integer;
  v_active integer;
begin
  select count(*) into v_items from public.mock_exam_items where exam_id = ${sqlStr(exam.id)};
  select count(*) into v_active
    from public.mock_exam_items i
    join public.questions q on q.id = i.question_id
   where i.exam_id = ${sqlStr(exam.id)} and q.is_active = true and q.question_type = '${MOCK_EXAM_QUESTION_TYPE}';
  if v_items <> ${exam.totalQuestions} or v_active <> ${exam.totalQuestions} then
    raise exception 'Deneme % eksik: % sıra, % aktif soru (beklenen ${exam.totalQuestions})', ${sqlStr(exam.id)}, v_items, v_active;
  end if;
end $$;

commit;

-- -----------------------------------------------------------------------------
-- KONTROL (isteğe bağlı, salt okuma)
-- select id, title, total_questions, is_active from public.mock_exams;
-- select section_id, count(*) from public.mock_exam_items where exam_id = '${exam.id}' group by 1 order by min(position);
-- select count(*) from public.questions where question_type = '${MOCK_EXAM_QUESTION_TYPE}';
-- -----------------------------------------------------------------------------
`;
}

// ---------------------------------------------------------------------------
const isMain = process.argv[1] && import.meta.url === pathToFileURL(resolve(process.argv[1])).href;
if (isMain) {
  const args = process.argv.slice(2);
  const opt = (name) => {
    const i = args.indexOf(name);
    return i >= 0 ? args[i + 1] : null;
  };
  const examDir = opt("--exam") ? resolve(opt("--exam")) : DEFAULT_EXAM_DIR;
  const res = await loadExam(examDir);
  for (const w of res.warnings) console.log(`UYARI  ${w}`);
  for (const e of res.errors) console.log(`HATA   ${e}`);
  const { stats } = res;
  const pct = (n) => (stats.total ? Math.round((n / stats.total) * 100) : 0);
  console.log(
    `\n${res.exam.title}: ${stats.total} soru · ` +
      res.sections.map((s) => `${s.section.title} ${s.questions.length}`).join(" · ") +
      `\nzorluk 1/2/3: ${stats.diff[1]}/${stats.diff[2]}/${stats.diff[3]} (%${pct(stats.diff[1])}/%${pct(stats.diff[2])}/%${pct(stats.diff[3])})` +
      ` · doğru şık A-E: ${Object.values(stats.answers).join("/")}` +
      `\nKaTeX render denetimi: ${res.katexChecked ? "açık" : "kapalı (../kadro-web/node_modules/katex bulunamadı)"}`
  );
  if (args.includes("--preview")) {
    const previewInput = res.sections.map(({ section, questions }) => ({
      parsed: { meta: { topic: section.title }, questions },
    }));
    writeFileSync(join(examDir, "_onizleme.html"), buildPreview(previewInput));
    console.log(`Önizleme → ${relative(ROOT, join(examDir, "_onizleme.html"))}`);
  }
  if (res.errors.length) {
    console.log(`\n✗ ${res.errors.length} hata — SQL üretilmedi.`);
    process.exit(1);
  }
  if (!args.includes("--check")) {
    const migrationName = res.exam.migrationFile;
    const outPath = join(ROOT, "docs", "supabase_migrations", migrationName);
    writeFileSync(outPath, buildMigrationSql(res, { sourceRel: relative(ROOT, examDir), migrationName }));
    console.log(`\n✓ Migration yazıldı → ${relative(ROOT, outPath)}`);
  } else {
    console.log("\n✓ Doğrulama başarılı.");
  }
}
