// Your Job in 2027 — one-line entry for
// u-quick-wren-74-4139-your-job-in-2027-the-sharpest-8a3be287
//
// The entry itself lives in line.txt next to this script: one sentence,
// one line, 120 characters, no trailing newline. This program's only
// job is to copy that line, exactly as it stands, into
// <output>/entry.txt, where <output> comes from MAKEFUN_OUTPUT_DIR
// (or /output when the variable is unset).
//
// The behaviour is fully deterministic: the line is a fixed file, and
// the program makes no network calls, uses no randomness, and reads
// no clock or environment input beyond the output directory.

import { mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const here = dirname(fileURLToPath(import.meta.url));
const line = readFileSync(join(here, "line.txt"), "utf8");

// Fail-fast guard: the entry must be exactly one non-empty sentence,
// within the 1-200 character gate, and end with a period. Throw before
// writing anything if the source line is not a valid entry.
if (line.length === 0) {
  throw new Error("line.txt is empty");
}
if (line.includes("\n") || line.includes("\r")) {
  throw new Error("line.txt must be a single line");
}
if (line.length < 1 || line.length > 200) {
  throw new Error(`line.txt is ${line.length} characters, outside the 1-200 gate`);
}
if (!line.endsWith(".")) {
  throw new Error("line.txt must end with a period");
}

const outDir = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
mkdirSync(outDir, { recursive: true });
writeFileSync(join(outDir, "entry.txt"), line, "utf8");
