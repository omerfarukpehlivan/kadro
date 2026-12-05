import { test } from "node:test";
import assert from "node:assert/strict";

import { balance, fixedReason, moveCorrect } from "./balance_options.mjs";

const OPTIONS = ["bir", "iki", "üç", "dört", "beş"];

test("doğru şık taşınır, çeldirici sırası korunur", () => {
  const next = moveCorrect(OPTIONS, 0, 3);
  assert.deepEqual(next.options, ["iki", "üç", "dört", "bir", "beş"]);
  assert.equal(next.options[next.correctIndex], "bir");
  OPTIONS.forEach((o, i) => assert.equal(next.options[next.perm[i]], o));
});

test("sırası anlamlı sorular sabit kalır", () => {
  const cases = [
    [{ options: OPTIONS, texts: ["E şıkkı tuzaktır."] }, "harf atfı"],
    [{ options: OPTIONS, texts: ["A veya B şıklarındaki şehirler"] }, "harf atfı"],
    [{ options: OPTIONS, texts: ["Kadeş (A) ile karışır."] }, "harf atfı"],
    [{ options: ["Yalnız I", "I ve II", "II ve III", "I ve III", "I, II ve III"] }, "öncül"],
    [{ options: ["18", "20", "21", "25", "30"] }, "sayı dizisi"],
    [{ options: [...OPTIONS.slice(0, 4), "Hiçbiri"] }, "hepsi/hiçbiri"],
    [{ options: OPTIONS, texts: ["D-8 İstanbul'dadır; sıcaklık 10°C."] }, null],
  ];
  for (const [input, expected] of cases) assert.equal(fixedReason(input), expected);
});

test("grup içinde harfler dengelenir ve sonuç tekrarlanabilir", () => {
  const items = Array.from({ length: 50 }, (_, i) => ({
    key: `soru-${i}`,
    group: "Tarih::Konu",
    options: OPTIONS,
    correctIndex: 0,
    fixed: i < 4,
  }));
  const moved = balance(items);
  const dist = [0, 0, 0, 0, 0];
  for (const item of items) dist[moved.get(item.key)?.correctIndex ?? item.correctIndex]++;
  assert.deepEqual(dist, [10, 10, 10, 10, 10]);
  assert.deepEqual([...balance(items)], [...moved]);
});
