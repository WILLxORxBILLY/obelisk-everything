# Inspect and reproduce the selection experiment

Open [Selection.html](Selection.html) locally. Choose either dataset, a gain, reversal, missed winner, cost barrier where available, or conflicting targets. Rotate by dragging. Switch the mask to compare partitions on fixed signed-history coordinates. Rings mark conditional means. The read tables use zero-based indices in ascending order of mask integers. Cases cover every contested minimum-cost decision plus additional classes showing a difference when lifting the constraint.

## Check the recorded draw

Extract the entire ZIP in its own folder. Keep the hierarchy under discover intact. In discover/incremental/synthesis/final-read/learn/unseen/fock/repairs/selection use Python 3 and NumPy. Testing was on macOS arm64. No access to a live source is needed.

```sh
set -eu
export PYTHONDONTWRITEBYTECODE=1
shasum -a 256 -c manifest.sha
python3 verify_record.py
python3 analysis.py
python3 audit.py
python3 finalcheck.py
python3 frontier.py
python3 conflict.py
python3 cost.py
python3 makeview.py
```

Use Lean 4.36.0 for the standalone file. The executable input is rows.txt. The proof checks use only Std. The negative test in leancheck.py uses the locally installed binary path. The independent row exporter recomputes variance from pairwise distances.

```sh
python3 -B leanrows.py
lean --run Selection.lean
```

The pinned core path in pin.py and build.sh belongs to the study machine. Only a new native run or fresh pinned-engine queries require that installation. The executable fingerprint is checked in pin.py. The original binary is excluded from this archive. The Swift files in src are unchanged copies of the non-entry sources used for linking. test.cjs uses this workspace’s Playwright Core and Chrome.

## Fresh replication

Use a fresh, empty study directory on the benchmark host. Copy only the following inputs from an extraction, retaining the parent data hierarchy for the post-checks. Do not reuse any packet, timeline, target file, seal, receipt directory or seed. The support, training tasks, codebook, previously derived first-moment deficits and exclusion lists are fixed inputs. prepare.py documents how they were assembled in the original workspace. The native fitter recomputes the branch costs.

- Copy the .source, .public, .training, .training.json, .banned, .deficit and -ob.codes files for both datasets.
- Copy the top-level .cpp, .hpp, .py, .sh, .lean and .swift sources, design.md and lab.tpl. The native build takes the 11 non-entry sources from the pinned installation. Use the same host and toolchain for the stated timings. No project build is needed.

```sh
set -eu
export PYTHONDONTWRITEBYTECODE=1
python3 pin.py
python3 forces.py >pairs.log
clang++ -std=c++17 -O3 fit.cpp -o fit
python3 fit.py >fit.log
bash nativefit.sh >build.log
bash choose.sh >choose.log
python3 certify.py >cert.log
bash run.sh
python3 serial.py >serial.log
python3 analysis.py >summary.log
python3 audit.py >audit.log
python3 finalcheck.py >final.log
python3 frontier.py >frontier.log
bash diagnostic.sh >diagnostic.log
python3 conflict.py --native >conflict.log
python3 cost.py >cost.log
python3 makeview.py
python3 leanrows.py
lean --run Selection.lean
```

A new draw will change the numerical witnesses. Selection.lean contains two explicit examples for the archived draw. Its row scan checks the new historical choices, while its literal example theorems continue to refer to the archived draw. The post-hoc conflict search expects at least two distinct unique winners in some class, an empirical property of this sample. verify_record.py checks the archived finite collision and SAT receipts. New timings and packet order also vary.

## Reading the evidence

- The .route files give 16 read indices per context. 255 denotes an absent code. The .cnf records are context, code, chosen index and the exact one-hot implication system. Null means one candidate survived.
- The .risk files use context, code, count, then one mask index and four cumulative historical losses per entry at prefix lengths 16, 64, 208 and 248. In reduced tables a lone survivor needs no score, so the four unused fields are zero. The full tables record all scores.
- The .deficit rows contain context, code, the initial moment deficit and each mask’s branch sum. The .stats.json files record all minimum masks, representatives, survivors and choices.
- The .packet files contain one byte per trial in random order within context. Symbols are three times the code plus one plus the count change. The .unseen.json arrays use explicit nulls for the 60 omitted slots of each tiny tomography context.
- The .loss files contain absolute loss per draw. First-draw deployment plans are in .plans. Summary data subtract the common oracle. The .bytarget.gz rows are context, code, zero-based draw, and the excess for each legal mask. .retro contains absolute pooled mask costs.
- summary.json retains the first-pass timing fields for transparency. The report and viewer use costs.json, whose fitting measurements come from serial.csv. The post-hoc timing run does not change any decision.
