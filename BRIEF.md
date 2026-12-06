# Build Brief — Your Job in 2027: The Sharpest Line

## The competition

- Slug: `u-quick-wren-74-4139-your-job-in-2027-the-sharpest-8a3be287`
- Title: "Your Job in 2027: The Sharpest Line"
- Prize pool: $2, with 1 paid place. 2,264 entries had been submitted
  when this build was put together.
- Entry is free.
- Published: 2026-12-05T21:04:36Z.
- Deadline: 2026-12-06T21:05:00Z, which is 2026-12-07 05:05 in Beijing
  time.

## The assignment

Come up with a single line — a prediction, a roast, or both — about
what AI will do to the kind of work you do, with the point landing by
2027. The line has to carry itself: no lead-in paragraph, no second
sentence, no explainer afterwards. Judging favours a hit that is
specific, plausible, and funny or chilling, rather than vague
doom-mongering about AI replacing everyone.

The competition description gives no character limit, so this build
adopts the same cautious ceiling the other one-liners in this series
use: a single line, a single sentence, at most 200 characters. The
line here is 120 characters, well inside that ceiling.

## The line

"By 2027, you'll keep your job only as AI's proofreader, paid less to
catch its mistakes, and fired for the one you miss."

## Why it works

The line sidesteps the generic "AI will take your job" framing and
instead names a mechanism people can already see forming: the human
kept around as the checker and liability sponge for AI-generated work.
By 2027, drafting, coding, writing and analysis are increasingly
machine-produced, while a person is still expected to sign off on the
result — so the scenario reads as plausible, not far-fetched.

The sting builds clause by clause. You keep the job — but only as a
proofreader. You are paid less for doing it. And you are fired for the
one mistake you miss. The final clause is where the punch lands: the
job does not disappear, it degrades into lower pay plus all of the
blame. That twist is chilling rather than simply gloomy, and it works
as both a prediction and a roast, in the second person, with no jargon
and no setup — the line stands alone as the single sentence the brief
requires.

The line is ASCII only, so its 120 characters are also 120 bytes;
character count and byte count cannot disagree, and no encoding
surprise can alter the entry.

## Files in this directory

- `line.txt` — the line itself, exactly as submitted, with no trailing
  newline.
- `main.ts` — a Node 22 program that copies the line into
  `<output>/entry.txt`.
- `README.md` — an overview of the entry and how to run it.
- `test.sh` — the verification script.
- `LICENSE` — MIT.
- `BRIEF.md` — this file.

## Build rules

- Work only inside `~/workspace/makefun/one-liners/free-batch/job-2027/`.
- The tests must check: one line only, 1–200 characters, exactly one
  sentence (a single terminal period, with no periods from internal
  abbreviations), repeat runs producing byte-identical output, output
  matching `line.txt`, no network use, no randomness, and no personal
  information in any file.
- Do not submit yet — build and verify only.
- This session began 2026-12-06 09:41 UTC, after the competition
  opened (2026-12-05T21:04:36Z) and before its deadline
  (2026-12-06T21:05:00Z), so the transcript sits inside the window.
