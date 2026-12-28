# Replay the four-bit experiment

[Read the findings](REPORT.md) or open [FourBits.html](FourBits.html) in a local browser. No hosting or external JavaScript is needed. In an extracted archive the study lives under discover/incremental/synthesis/final-read/learn. Work from that directory in a fresh extraction. Several commands regenerate files.

## Check the captured evidence

The quick checks need Python 3 and a SHA-256 utility. The longer independent recomputations in the second block also need NumPy.

```sh
export PYTHONDONTWRITEBYTECODE=1
shasum -a 256 -c manifest.sha
shasum -a 256 -c frozen.sha
shasum -a 256 -c commit.sha
python3 validate.py
python3 more.py
python3 witness.py
python3 ties.py
python3 delta.py
python3 stats.py
python3 check_metrics.py
python3 makeview.py
```

```sh
python3 verify.py
(cd secondary && python3 verify.py)
```

The checks concern recorded files. Regenerating native receipts requires the local read-only dependencies below. The snapshots contain the frozen derived inputs, the Swift library sources, the previous implementation needed by the generators and the captured results. Parent reports are included for background. The full historical studies, public source archives, compilers, Chrome, Playwright, NumPy, Lean cache and native executable are external.

## Regenerate in the original environment

Use the pinned installation paths in [pin.py](pin.py), [build.sh](build.sh) and [gate.sh](gate.sh). The study uses Apple Swift and clang++ on arm64 macOS. The launcher checks for SHA-256 257b04c06e7812ac9638a93f75cfdd4458a9a9d1ffbdc0fe9fad70c3c322c00e before replay. The build script copies the eleven non-entry Swift sources and compiles a separate wrapper locally. No checkout or native engine is rebuilt. Lean 4.36 uses the existing read-only v7 cache, one file at a time. No Lake command is needed.

```sh
set -eu
export PYTHONDONTWRITEBYTECODE=1
shasum -a 256 -c frozen.sha
python3 public.py
python3 pin.py
bash build.sh
cp commit.sha original.sha
bash fit.sh
cmp original.sha commit.sha
python3 learncheck.py >capacity.log
python3 driver.py
bash cc.sh
for s in networks counts
do
  ./trial "$s" ob 4 0 announce >"$s".announce
done
python3 gate-time.py >gate-time.json
python3 examples.py >examples.log
if bash gate.sh challenge >refusal.log 2>&1
then
  exit 1
fi
grep 'non-optimal native selection' refusal.log
bash score.sh
bash audit.sh
python3 validate.py
python3 witness.py
python3 check_metrics.py
python3 ties.py
bash follow.sh
python3 cross.py
(cd secondary && python3 verify.py >integer.log)
bash match.sh
python3 more.py
python3 delta.py
python3 makeview.py
```

The viewer test in [test.cjs](test.cjs) uses the workspace's installed Playwright Core and Chrome. It checks both datasets, three announcements, both tie rules, the switch and collision examples, coordinate preservation, and a 390-pixel viewport. The standalone viewer does not need Playwright.

## Data dictionary

- The two .menu files contain only context count, support sizes, menu sizes and sorted masks. The isolated .source files contain nominal weights and masks. The parent .txt files include the revealed target arrays. These are read only after the fitted mappings are prepared. The inputs to the source-side encoder exclude the realized target.
- In each .codes file the first number on each row is a shared layout ID. Remaining values map unchanged, then all ordered donor–recipient pairs in lexicographic order, to codes 0 through 15. The .fits rows give layout ID, support size, histories, floor, first-pass cost in the winning order, attained cost, assignments, orders tried and payload bytes. The .training rows record candidate count, selected code and scores for each native placement. The .graphs files store compiled native encoders.
- The .capacity rows give history count, pairs before reading, minimum after reading, best common-read bound with free code, transcripts used, occupied codes, exact recovery flag, strict advantage flag and distinct reads used. These are identity objectives.
- Primary .costs rows give announcement 1 through 3, zero-based context, code, proposed read ID and all integer losses in ascending mask order. In secondary these are combined costs. Each .allowed row replaces the score list with the selected minimum and uniqueness flag. A one-entry menu is unique trivially. The .bank rows give announcement, context, code, mask ID, reference count and three seven-byte policies ordered by count changes −1, 0 and +1.
- Each .cases row gives announcement, context, scenario, code, zero-based read ID, received count, incurred loss, oracle loss and seven policy bytes. The first three bytes are one-based question IDs for the root, no and yes branches, with zero for stop. The next four are packed predictions for replies 00, 01, 10, 11. Scenario 0 is unchanged. The .router files contain compiled decisions. The -ob-4.log rows give announcement, context, number of histories, oracle, adaptive, fixed and no-read losses, fixed read ID, occupied codes, active bytes, router bytes and distinct reads used.
- The primary results.csv records exhaustive accuracy checks. In cpu.csv the time columns use nanoseconds and RSS uses bytes. Audit-only fields such as oracle and fixed are placeholders in timing mode. Build includes setup once, pre-reveal calibration and planning. Replay normalizes 32 sweeps per tomography context and 1,024 sweeps per network context. It includes capture, a one-use in-memory source, source clearing and selecting the deployed plan. Scoring all candidate predictions is an audit step. Each process covers all three announcements. Round 0 warms up. Mode order is shuffled. Total columns are medians of sums, which may differ slightly from sums of medians. Logs and RSS for the Lean gates are separate.
- Modes ob and direct are exhaustive. obfast and pruned add early termination after the first action attaining a proved lower bound. In the second run the pair cost must also reach zero to terminate early. fixed fits a code around a common mask and subsequently permits full adaptation. prior uses the earlier target checksum. index and spread are additive controls. rank uses the transfer index modulo 16. All have the same private record limit.
- Each compressed receipt stores the request with expected digest and two identical responses. There are 124 primary and 76 secondary receipts. [Historical validation](old.log), [canon queries](routes.log) and [memory fixture](memory.log) concern the preflight. They are separate from this run's [Lean check](lean.log), [integer audit](integer.log) and [native replay](replay.log).
