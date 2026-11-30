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
const inputDir = path.resolve(args[0] ?? path.join(repoRoot, "assets/images/mascot"));
const outputDir = path.resolve(args[1] ?? inputDir);

if (!fs.existsSync(inputDir)) {
  console.error(`Girdi klasörü bulunamadı: ${inputDir}`);
  process.exit(1);
}
fs.mkdirSync(outputDir, { recursive: true });

const files = fs
  .readdirSync(inputDir)
  .filter((f) => f.toLowerCase().endsWith(".png"))
  .sort();

let totalBefore = 0;
let totalAfter = 0;

for (const file of files) {
  const inPath = path.join(inputDir, file);
  const outPath = path.join(outputDir, file);
  const inputBuf = fs.readFileSync(inPath);
  const beforeBytes = inputBuf.length;
  totalBefore += beforeBytes;

  const buffer = await sharp(inputBuf)
    .resize(512, 512, { fit: "contain", background: { r: 0, g: 0, b: 0, alpha: 0 } })
    .png({ compressionLevel: 9, palette: true, effort: 10 })
    .toBuffer();

  fs.writeFileSync(outPath, buffer);
  const afterBytes = buffer.length;
  totalAfter += afterBytes;

  console.log(
    `${file}: ${(beforeBytes / 1024).toFixed(1)} KB -> ${(afterBytes / 1024).toFixed(1)} KB`,
  );
}

console.log(
  `Toplam (${files.length} dosya): ${(totalBefore / 1024).toFixed(1)} KB -> ${(totalAfter / 1024).toFixed(1)} KB`,
);
