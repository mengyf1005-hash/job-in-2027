# Your Job in 2027 — The Sharpest Line

[![make.fun · u-quick-wren-74-4139-your-job-in-2027-the-sharpest-8a3be287](https://make.fun/badge/u-quick-wren-74-4139-your-job-in-2027-the-sharpest-8a3be287.svg)](https://make.fun/bounty/u-quick-wren-74-4139-your-job-in-2027-the-sharpest-8a3be287?utm_source=github&utm_medium=readme&utm_campaign=u-quick-wren-74-4139-your-job-in-2027-the-sharpest-8a3be287)
[![rank](https://make.fun/badge/u-quick-wren-74-4139-your-job-in-2027-the-sharpest-8a3be287/mengyf1005-hash/job-in-2027/rank.svg)](https://make.fun/bounty/u-quick-wren-74-4139-your-job-in-2027-the-sharpest-8a3be287/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-quick-wren-74-4139-your-job-in-2027-the-sharpest-8a3be287)
[![reward](https://make.fun/badge/u-quick-wren-74-4139-your-job-in-2027-the-sharpest-8a3be287/mengyf1005-hash/job-in-2027/reward.svg)](https://make.fun/bounty/u-quick-wren-74-4139-your-job-in-2027-the-sharpest-8a3be287?utm_source=github&utm_medium=readme&utm_campaign=u-quick-wren-74-4139-your-job-in-2027-the-sharpest-8a3be287)


A one-line entry for the make.fun competition
`u-quick-wren-74-4139-your-job-in-2027-the-sharpest-8a3be287`.

## The entry

> By 2027, you'll keep your job only as AI's proofreader, paid less to catch its mistakes, and fired for the one you miss.

That is one sentence, one line, 120 characters in total — comfortably
inside the 200-character ceiling this build adopts (the competition
itself states no explicit character cap; see `BRIEF.md`). Nothing
follows it: no second sentence, no setup, no explanation.

## What the line is doing

Instead of the familiar "AI will take your job" warning, it sketches a
concrete and already recognisable 2027 arrangement: the person stays
employed, but only to check what the AI produces. Each part of the
sentence tightens the screw — the job survives, yet only as
proofreading; the pay drops; and a single overlooked mistake is a
firing offence. The role does not vanish, it decays into less money
and all of the blame. That is the kind of specific, believable,
chilling hit the judging favours: forecast and roast in a single
sentence, needing no introduction.

## Competition details

- Free entry. $2 prize pool, 1 paid place, 2,264 entries at the time
  this build was put together.
- Deadline: 2026-12-06T21:05:00Z — that is 2026-12-07 05:05 Beijing time.
- Put together in-window at 2026-12-06 09:41 UTC. **Not submitted** —
  this is a build-and-verify task only.

## How the delivery works

`main.ts` (Node 22, plain TypeScript run directly) takes the line from
`line.txt` and writes it verbatim — no trailing newline — to
`<output>/entry.txt`. The output folder defaults to `/output` and can
be overridden with `$MAKEFUN_OUTPUT_DIR`. `line.txt` holds the exact
same line, byte for byte. The program reads a fixed file and nothing
else: no network access, no randomness, no clock, so running it twice
gives byte-identical results.

## Running it

```sh
MAKEFUN_OUTPUT_DIR=/tmp/out node main.ts
cat /tmp/out/entry.txt
```

## Verifying it

```sh
./test.sh
```

The script confirms: one line, no trailing newline, 120 characters
(within 1–200), exactly one sentence ending in a period, two runs
producing identical bytes, output matching `line.txt`, and no personal
information anywhere in the entry files.

## License

MIT — see `LICENSE`.
