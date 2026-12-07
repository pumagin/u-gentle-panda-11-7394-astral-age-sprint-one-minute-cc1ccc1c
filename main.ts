// Astral Age Sprint: One Minute of Star Magic — entrypoint (program/v1).
// Copies the pre-built keyframes sheet (keyframes.jpg, made from
// video.mp4 by build.sh) to the make.fun output directory and prints
// the path. Standard library only; never deletes anything.
import { copyFileSync, existsSync, mkdirSync } from "node:fs";
import { dirname, isAbsolute, join, resolve } from "node:path";
import { fileURLToPath } from "node:url";

const ROOT = dirname(fileURLToPath(import.meta.url));
const envDir = process.env.MAKEFUN_OUTPUT_DIR || "/output";
const outDir = isAbsolute(envDir) ? envDir : resolve(ROOT, envDir);
const out = join(outDir, "entry.png");

const src = join(ROOT, "keyframes.jpg");
if (!existsSync(src)) {
  throw new Error(`keyframes.jpg not found at ${src}; run build.sh first`);
}

mkdirSync(outDir, { recursive: true });
copyFileSync(src, out);
console.log(out);
