import fs from "node:fs";
import path from "node:path";
import { createRequire } from "node:module";

const require = createRequire(import.meta.url);
// sharp bu depoda bağımlılık değil; yan klasördeki kadro-web kurulumundan
// ödünç alınır. Yol, çalışma dizininden bağımsız olsun diye betiğin
// konumuna göre çözülür (CLAUDE.md: göreli yol için import.meta.dirname).
const repoRoot = path.resolve(import.meta.dirname, "..");
const sharp = require(
  path.resolve(
    process.env.KADRO_SHARP_PATH ?? path.join(repoRoot, "../kadro-web/node_modules/sharp"),
  ),
);

const args = process.argv.slice(2);
const defaultHandoffDir = path.join(repoRoot, "docs/handoff_assets/mascot_1024");
const defaultAssetDir = path.join(repoRoot, "assets/images/mascot");
const inputDir = path.resolve(
  args[0] ?? (fs.existsSync(defaultHandoffDir) ? defaultHandoffDir : defaultAssetDir),
);
const outputDir = path.resolve(args[1] ?? defaultAssetDir);

if (!fs.existsSync(inputDir)) {
  console.error(`Girdi klasörü bulunamadı: ${inputDir}`);
  process.exit(1);
}
fs.mkdirSync(outputDir, { recursive: true });

// mascot_1024 içinde kullanılmayan eski practice varyantı (`tugrul_practice.jpg`)
// ile güncel akademik sürüm (`tugrul_practice_academic.jpg`) bir arada bulunur.
const SOURCE_TO_OUTPUT = {
  "tugrul_analyst.jpg": "tugrul_analyst.png",
  "tugrul_citizenship.jpg": "tugrul_citizenship.png",
  "tugrul_coach.jpg": "tugrul_coach.png",
  "tugrul_current.jpg": "tugrul_current.png",
  "tugrul_detective.jpg": "tugrul_detective.png",
  "tugrul_exam.jpg": "tugrul_exam.png",
  "tugrul_geography.jpg": "tugrul_geography.png",
  "tugrul_history.jpg": "tugrul_history.png",
  "tugrul_practice_academic.jpg": "tugrul_practice.png",
  "tugrul_pro.jpg": "tugrul_pro.png",
  "tugrul_streak.jpg": "tugrul_streak.png",
  "tugrul_victory.jpg": "tugrul_victory.png",
};

const entries = fs
  .readdirSync(inputDir)
  .sort()
  .flatMap((file) => {
    const lower = file.toLowerCase();
    if (lower in SOURCE_TO_OUTPUT) {
      return [[file, SOURCE_TO_OUTPUT[lower]]];
    }
    if (lower.endsWith(".png")) {
      return [[file, file]];
    }
    return [];
  });

let totalBefore = 0;
let totalAfter = 0;

for (const [srcFile, outFile] of entries) {
  const inPath = path.join(inputDir, srcFile);
  const outPath = path.join(outputDir, outFile);
  const inputBuf = fs.readFileSync(inPath);
  const beforeBytes = inputBuf.length;
  totalBefore += beforeBytes;

  const buffer = await sharp(inputBuf)
    .resize(512, 512, {
      kernel: "lanczos3",
      fit: "contain",
      background: { r: 0, g: 0, b: 0, alpha: 0 },
    })
    // Küçültmede kaybolan kenar netliğini geri kazandırmak için hafif keskinleştirme.
    .sharpen({ sigma: 0.5, m1: 0.7, m2: 1.4 })
    .png({ compressionLevel: 9, palette: false })
    .toBuffer();

  fs.writeFileSync(outPath, buffer);
  const afterBytes = buffer.length;
  totalAfter += afterBytes;

  console.log(
    `${srcFile} -> ${outFile}: ${(beforeBytes / 1024).toFixed(1)} KB -> ${(afterBytes / 1024).toFixed(1)} KB`,
  );
}

console.log(
  `Toplam (${entries.length} dosya): ${(totalBefore / 1024).toFixed(1)} KB -> ${(totalAfter / 1024).toFixed(1)} KB`,
);
