/** E-KPSS derleyicisinin testleri: `node --test tools/ekpss/` */
import assert from "node:assert/strict";
import { mkdtempSync, rmSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { test } from "node:test";

import { buildSql, compileAll, numericValue, parseQuestionFile, scopesFor, toRow } from "./compile_questions.mjs";

const file = (variant, { prompt = "Eski Türklerde meclisin adı nedir?", trap = 'Aday "Töre" diyebilir. Töre ise hukuk kuralıdır.', difficulty = 1 } = {}) => `---
ders: Tarih
konu: Türk Kültür ve Medeniyetleri
kod: tkm
varyant: ${variant}
---

### ekpss-tkm-${variant === "sade" ? "sd" : "st"}-001
- zorluk: ${difficulty}
- dogru: A

**Soru:**
${prompt}

**Şıklar:**
A) Kurultay
B) Töre
C) Lonca
D) Vakıf
E) Tımar

**Açıklama:**
Eski Türklerde devlet işleri mecliste konuşulurdu. Bu meclise kurultay denirdi.

**Çeldirici Tuzağı:**
${trap}
`;

const errorsOf = (variant, options) => parseQuestionFile(file(variant, options), { fileName: "01_x.md" }).errors.join("\n");

test("geçerli sade soru hatasız ayrıştırılır ve satıra dönüşür", () => {
  const parsed = parseQuestionFile(file("sade"), { fileName: "01_x.md" });
  assert.deepEqual(parsed.errors, []);
  const row = toRow(parsed.meta, parsed.questions[0]);
  assert.equal(row.source_variant, "simplified");
  assert.deepEqual(row.exam_scopes, ["ekpss_common"]);
  assert.equal(row.order_index, 1);
  assert.equal(row.interaction_data.correctIndex, 0);
});

test("zorluk 3 yalnız lisans kapsamına gider", () => {
  assert.deepEqual(scopesFor(3), ["ekpss_lisans"]);
  assert.deepEqual(scopesFor(2), ["ekpss_common"]);
});

test("sade dil sınırları standart sorulara uygulanmaz", () => {
  const prompt = "Eski Türklerde bütün devlet işlerinin uzun uzun konuşulup sonunda karara bağlandığı büyük meclise genellikle ne ad verilirdi?";
  assert.match(errorsOf("sade", { prompt }), /en çok 12 sözcük/);
  assert.equal(errorsOf("standart", { prompt }), "");
});

test("olumsuz kök ve görsel atfı reddedilir", () => {
  assert.match(errorsOf("sade", { prompt: "Hangisi meclis değildir?" }), /olumsuz kök/);
  assert.match(errorsOf("standart", { prompt: "Haritada gösterilen yer neresidir?" }), /görsele atıf/);
});

test("tuzak yanlış bir şıkkı metniyle anmak zorunda", () => {
  assert.match(errorsOf("standart", { trap: "Aday dikkatsiz davranırsa yanlış seçeneğe yönelebilir elbette." }), /çift tırnakla/);
  assert.match(errorsOf("standart", { trap: 'B şıkkı güçlü bir tuzaktır çünkü "Töre" hukukla ilgilidir.' }), /harfle değil/);
});

test("SQL pasif yükler ve tekrar yüklemede is_active değerine dokunmaz", () => {
  const sql = buildSql(parseQuestionFile(file("standart"), { fileName: "01_x.md" }), "x.md");
  assert.match(sql, /'standard', 1, false\)/);
  const update = sql.slice(sql.indexOf("on conflict"), sql.indexOf("commit;"));
  assert.doesNotMatch(update, /is_active/);
});

test("matematikte cevap anahtarı hesapla doğrulanır", () => {
  const math = (check, correct = "A") => `---
ders: Matematik & Geometri
konu: Temel Kavramlar ve Sayı Basamakları
kod: tks
varyant: sade
---

### ekpss-tks-sd-001
- zorluk: 1
- dogru: ${correct}
${check ? `- dogrulama: ${check}\n` : ""}
**Soru:**
Sepette 3 elma ve 4 armut kaç meyve eder?

**Şıklar:**
A) 7
B) 12
C) 1
D) 8
E) 6

**Açıklama:**
Elma ve armut sayıları toplanır. Toplam meyve sayısı yedi olur.

**Çeldirici Tuzağı:**
Aday sayıları çarparsa "12" bulur. Oysa burada toplama gerekir.
`;
  const errors = (...args) => parseQuestionFile(math(...args), { fileName: "01_m.md" }).errors.join("\n");
  assert.equal(errors("3 + 4"), "");
  assert.match(errors("3 * 4"), /CEVAP ANAHTARI HATALI/);
  assert.match(errors(""), /dogrulama:" alanı eksik/);
  assert.match(errors("yok"), /yazılamaz/);
});

test("düz yazılan kesir sayı olarak okunur", () => {
  assert.equal(numericValue("3/4"), 0.75);
  assert.equal(numericValue("7,5"), 7.5);
  assert.equal(numericValue("1/0"), null);
  assert.equal(numericValue("Kurultay"), null);
});

test("iki dosyada aynı kimlik reddedilir", () => {
  const dir = mkdtempSync(join(tmpdir(), "ekpss-"));
  try {
    writeFileSync(join(dir, "01_a.md"), file("standart"));
    writeFileSync(join(dir, "02_b.md"), file("standart", { prompt: "Başka bir soru metni hangisidir?" }));
    assert.match(compileAll({ dir, check: true }).errors.join("\n"), /dosyasında da var/);
  } finally {
    rmSync(dir, { recursive: true, force: true });
  }
});

test("depodaki E-KPSS soru dosyaları hatasız derlenir", () => {
  assert.deepEqual(compileAll({ check: true }).errors, []);
});
