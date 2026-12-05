/** Paylaşım üreticisinin testleri: `node --test tools/ekpss/build_share_migration.test.mjs` */
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { test } from "node:test";

import { buildSql, selectShared, shareExclusion } from "./build_share_migration.mjs";

const row = (over = {}) => ({
  id: "00000000-0000-0000-0000-000000000001",
  lesson: "Vatandaşlık",
  topic: "İdare Hukuku",
  question_type: "multiple_choice",
  difficulty: 2,
  prompt_text: "Bir ilin en büyük yönetim amiri kimdir?",
  interaction_data: { options: ["Vali", "Kaymakam", "Muhtar", "Hakim", "Savcı"], correctIndex: 0 },
  figure_svg: null,
  image_url: null,
  is_active: true,
  disability_variant: null,
  source_variant: null,
  ...over,
});

test("kapsam, görsel ve uzunluk kuralları uygulanır", () => {
  assert.equal(shareExclusion(row()), null);
  assert.match(shareExclusion(row({ lesson: "Güncel Bilgiler" })), /güncel/);
  assert.match(shareExclusion(row({ lesson: "Tarih", topic: "Osmanlı Dağılma Dönemi" })), /kapsam/);
  assert.equal(shareExclusion(row({ lesson: "Tarih", topic: "Atatürk İlke ve İnkılapları" })), null);
  assert.match(shareExclusion(row({ image_url: "x.png" })), /şekilli/);
  assert.match(shareExclusion(row({ prompt_text: "Haritada gösterilen il hangisidir?" })), /görsele/);
  assert.match(shareExclusion(row({ prompt_text: "a".repeat(351) })), /uzun/);
  assert.match(shareExclusion(row({ disability_variant: "gorme" })), /etiketli/);
});

test("birebir kopyalardan girdi sırasına bakmadan en küçük kimlik seçilir", () => {
  const copy = row({ id: "00000000-0000-0000-0000-000000000002" });
  for (const rows of [[row(), copy], [copy, row()]]) {
    const { selected, excluded } = selectShared(rows);
    assert.deepEqual(selected.map((r) => r.id), [row().id]);
    assert.equal(excluded["birebir kopya"], 1);
  }
});

test("SQL yalnız E-KPSS kapsamı ve standard varyant yazar", () => {
  const sql = buildSql([row()]);
  assert.match(sql, /when q\.difficulty = 3 then 'ekpss_lisans' else 'ekpss_common'/);
  assert.match(sql, /set source_variant = 'standard'/);
  assert.doesNotMatch(sql, /set[^;]*disability_variant =/);
  // SQL Editor sona "enable row level security" eklerse geçici tablo hâlâ durmalı.
  assert.doesNotMatch(sql, /on commit drop;/);
  assert.match(sql, /drop table if exists pg_temp\.ekpss_share_ids;/);
});

test("depodaki migration listesi tekrarsızdır ve sayısı denetimlerle uyumludur", () => {
  const sql = readFileSync(new URL("../../docs/supabase_migrations/24_task141_ekpss_shared_pool.sql", import.meta.url), "utf8");
  const ids = [...sql.matchAll(/^ {2}\('([0-9a-f-]{36})'\)[,;]$/gm)].map((m) => m[1]);
  assert.equal(new Set(ids).size, ids.length);
  assert.ok(sql.includes(`if v_ok <> ${ids.length} then`));
  assert.ok(sql.includes(`if v_done <> ${ids.length} then`));
});
