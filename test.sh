#!/usr/bin/env bash
# Verification for "Your Job in 2027: The Sharpest Line"
# (competition u-quick-wren-74-4139-your-job-in-2027-the-sharpest-8a3be287)
#
# What gets verified here:
#   * line.txt is present, non-empty, a single line with no trailing
#     newline, 120 characters inside the 1-200 gate, and exactly one
#     sentence that ends in a period.
#   * main.ts writes that same line to <output>/entry.txt, and two
#     separate runs produce byte-identical files.
#   * No personal-information patterns appear in the entry files.
# Exits 0 when every check passes, 1 otherwise.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

passed=0
failed=0

ok() { # ok <label>
  printf 'ok   - %s\n' "$1"
  passed=$((passed + 1))
}

bad() { # bad <label>
  printf 'FAIL - %s\n' "$1"
  failed=$((failed + 1))
}

expect() { # expect <label> <command...>
  local label="$1"; shift
  if "$@" >/dev/null 2>&1; then ok "$label"; else bad "$label"; fi
}

expect_absent() { # expect_absent <label> <grep pattern> <files...>
  local label="$1" pattern="$2"; shift 2
  if grep -qE "$pattern" "$@"; then bad "$label"; else ok "$label"; fi
}

expect_present() { # expect_present <label> <grep pattern> <file>
  local label="$1" pattern="$2" file="$3"
  if grep -qF "$pattern" "$file"; then ok "$label"; else bad "$label"; fi
}

# ---- the source line -------------------------------------------------

expect "line.txt exists and is non-empty" test -s line.txt

byte_count=$(wc -c < line.txt | tr -d '[:space:]')
expect "line is 120 bytes" test "$byte_count" -eq 120
expect "line fits the 1-200 character gate" test "$byte_count" -ge 1 -a "$byte_count" -le 200

line_count=$(grep -c '' line.txt || true)
expect "line.txt holds exactly one line" test "$line_count" -eq 1

final_byte_newlines=$(tail -c 1 line.txt | wc -l | tr -d '[:space:]')
expect "no trailing newline in line.txt" test "$final_byte_newlines" -eq 0

period_total=$(grep -o '\.' line.txt | wc -l | tr -d '[:space:]')
expect "exactly one period (one sentence)" test "$period_total" -eq 1

expect "line ends with a period" bash -c '[[ "$(cat line.txt)" == *. ]]'
expect_absent "no other sentence-ending punctuation" '[!?]' line.txt
expect_absent "no list or setup markers at the start" '^(1\.|-|\*)' line.txt

# ---- the line's content ----------------------------------------------

expect_present "opens by naming 2027" "By 2027" line.txt
expect_present "names the proofreader role" "proofreader" line.txt
expect_present "mentions the lower pay" "paid less" line.txt
expect_present "closes on being fired for the one miss" "fired for the one you miss" line.txt

# ---- determinism of main.ts ------------------------------------------

run_a=/tmp/job2027-run-a
run_b=/tmp/job2027-run-b
rm -rf "$run_a" "$run_b"
MAKEFUN_OUTPUT_DIR="$run_a" node main.ts
MAKEFUN_OUTPUT_DIR="$run_b" node main.ts

expect "first run produced entry.txt" test -s "$run_a/entry.txt"
expect "second run produced entry.txt" test -s "$run_b/entry.txt"
expect "two runs are byte-identical" cmp -s "$run_a/entry.txt" "$run_b/entry.txt"
expect "entry.txt matches line.txt byte-for-byte" cmp -s "$run_a/entry.txt" line.txt

entry_bytes=$(wc -c < "$run_a/entry.txt" | tr -d '[:space:]')
expect "entry.txt is 120 bytes" test "$entry_bytes" -eq 120

entry_lines=$(grep -c '' "$run_a/entry.txt")
expect "entry.txt is a single line" test "$entry_lines" -eq 1

# ---- no personal information in the deliverables ---------------------
# (this script itself is excluded: it holds the patterns as literals)

deliverables=(line.txt main.ts README.md LICENSE BRIEF.md)
expect_absent "no email-like strings in deliverables" '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}' "${deliverables[@]}"
expect_absent "no home-directory paths in deliverables" '/home/hatch' "${deliverables[@]}"
expect_absent "no phone-like digit strings in deliverables" '1[0-9]{10}' "${deliverables[@]}"
expect_absent "no wallet-like base58 strings in deliverables" '[1-9A-HJ-NP-Za-km-z]{32,44}' "${deliverables[@]}"

# ---- verdict ----------------------------------------------------------

printf '\n%d passed, %d failed\n' "$passed" "$failed"
if [ "$failed" -eq 0 ]; then
  echo "ALL TESTS PASSED"
  exit 0
else
  echo "SOME TESTS FAILED"
  exit 1
fi
