# Replay the post-disconnection study

Open [AfterExit.html](AfterExit.html) in a browser. It is self-contained. Use the buttons above the plot to see the two histories, choose different readers or replay the four stages. The interactive histories show the primary target. The graph and table include all 64 announcements. [Report](REPORT.md)

The archive keeps the study in discover/incremental/synthesis/final-read/learn/unseen. Run commands there in a fresh extraction. The earlier study is included only where needed to reconstruct the test. All paths below are relative to the unseen folder.

## Verify existing evidence

Use Python 3.9 or newer. NumPy is required for the independent primary check in audit.py. The other Python checks use the standard library.

```sh
set -eu
export PYTHONDONTWRITEBYTECODE=1
shasum -a 256 -c manifest.sha
python3 finalcheck.py
python3 analysis.py
python3 geometry.py
python3 witness.py
python3 makeview.py
python3 audit.py
```

The first check compares file digests with the archive manifest. finalcheck.py checks the original commitments, stored native replay equality, matched policies, all per-target totals and hindsight scores. audit.py additionally regenerates the targets from the recorded seed, checks the event order, and recomputes every primary posterior cost and deployed loss with integer matrices. geometry.py checks the variance rule with exact rational arithmetic. witness.py recomputes pairwise losses and the shared-policy obstruction. The compiled fullcheck.cpp separately scores the policies under all 64 tasks with every history reconstructed, using the shared tree solver. Its original output is [full.log](full.log).

## Recompute from the sealed packets

The next commands use Apple clang++ with C++17 on arm64 macOS. The decoder receives only public calibration, the saved routes, the sealed symbols and the newly generated target words. The last two programs are evaluators. Their results do not affect the controller.

```sh
set -eu
export PYTHONDONTWRITEBYTECODE=1
bash decode.sh >decode.log
clang++ -std=c++17 -O3 hindsight.cpp -o hindsight
(./hindsight networks && ./hindsight counts) >hindsight.log
clang++ -std=c++17 -O3 fullcheck.cpp -o fullcheck
(./fullcheck networks && ./fullcheck counts) >full.log
python3 analysis.py >summary.log
python3 audit.py >audit.log
python3 geometry.py >geometry.log
python3 witness.py >witness.log
python3 finalcheck.py >final.log
python3 makeview.py
```

CPU and RSS will vary across launches. The original standalone interactive file is also included. Chrome with a local Playwright Core installation is used only for test.cjs. Its require path points to the original workspace.

## Start an independent acquisition with fresh late targets

Use a separate directory for new work. The original capture stays unchanged. The native experiment additionally requires the pinned Swift checkout and launcher from [pin.py](pin.py), the Swift compiler from [build.sh](build.sh), and the existing Lean 4.36 read-only cache specified in [gate.sh](gate.sh). The kernel and shared checkouts are never built here. The local native library uses the eleven unchanged non-entry Swift files plus the experiment wrapper. The executable, cache and compilers are external. The 23 historical replays in fixtures.py also require the matching older binary and v7 reference files.

In a fresh extraction start in the unseen folder. The following creates a sibling with no previously revealed test data. Use a new directory name for each run. The gate must finish before acquisition.

```sh
set -eu
export PYTHONDONTWRITEBYTECODE=1
mkdir ../fresh-unseen
cp *.py *.sh *.swift *.cpp *.hpp Probe.lean design.md viewer.tpl *-ob.codes *.source *.menu ../fresh-unseen/
cd ../fresh-unseen
python3 task.py
python3 pin.py
bash build.sh
bash choose.sh >choose.log
python3 gate-time.py >gate-time.json
python3 bench.py choose >bench.log
python3 certify.py >certify.log
python3 cutoff.py >cutoff.log
```

Then run the sealed-packet commands above there. cutoff.py explicitly refuses to overwrite a previous seed, timeline or test panel. A fresh experiment should produce new figures. The known B target, prior-study encoder, public menu, training vectors and generator law stay unchanged. No labels of a newly generated task are supplied to the read selector. The timeline is local evidence of process order. No claim of adversarial sandboxing or third-party time certification is made.

## Files and conventions

- The .public files give the number of contexts and, for each context, support size, mask count, nominal weights, sorted masks, frozen encoder ID and the integer code for each admissible history. History 0 is unchanged. Remaining histories are distinct donor–recipient index pairs in lexicographic order. Context IDs and stored mask IDs are zero-based. Transducer labels shown to the reader are one-based.
- The .known files contain B. The .banned files list disallowed A–D repeats. The .train and .unseen files give the task count followed by one flattened byte vector per task. Their JSON equivalents are grouped by context. Only the generator uses the exclusion lists.
- Each .route row has 16 mask IDs with 255 for an unattained code. The .costs rows contain objective ID, context, code, proposed mask and every score. In .allowed, the score vector is replaced by the minimum score and uniqueness flag. The unique flag includes single-entry menus. The .wire files are compiled Obelisk routers. The receipts folder contains compressed request, result and digest-checked replay triples.
- Each .packet is a randomly ordered block within each context. A byte contains 3 × code + 1 + count change. The decoder sees neither the permutation nor the individual transfer. The separate first-stage transport has two four-bit codes per byte with padding for an odd total.
- First-target .plans rows contain context, packet symbol and seven policy bytes. The first three are root, no-branch and yes-branch mask IDs in one-based order, with 0 for stop. The four prediction bytes correspond to 00, 01, 10, 11. Per-target .loss totals and .context rows are absolute weighted mistakes before subtracting the reference.
- The .bounds columns give full knowledge of changed weights, a target-aware adaptive read and a target-aware common read. The .grid file has the first target’s losses per class and action. The .retro files sum each action’s losses across the panel. None of these files is consumed by an acquisition controller.
- Names obelisk and pairs use the pair minimum. obB and bpairs minimize B loss then pairs. first minimizes B alone. prior uses 16 calibration tasks. bprior adds B priority. fixed selects a common training mask per context. variance minimizes expected squared residual. none erases the last reply. The no-read timing omits the sunk cost of acquiring the four bits.
- The CPU files give round, dataset, method, build and application process CPU in ns, peak RSS in bytes, largest active payload in bytes and a checksum. The application loop normalizes repeated traversals. One warm-up is excluded from each phase. The gate is timed separately. The report uses the sum of two phase medians for CPU and the larger phase median for RSS.
