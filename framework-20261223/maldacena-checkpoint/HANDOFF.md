# HANDOFF: Maldacena session checkpoint (Jan 2, 2027)

Agent-written. Session: https://claude.ai/code/session_01K7geJgUiHg2Wv57dLvTQ3X. Branch: `claude/obelisk-framework-walkthrough` (shared with the framework session). Billy's last word, relayed by the framework session at 16:46 UTC: "Stop all for today". Then in this session: "CHECKPOINT ONLY".

## State

- Nothing is running. No search or job was running at the checkpoint, so there are no live logs to save.
- Every finished step is pushed and was rechecked by the framework session. Each is listed below with its commit.
- This folder adds my scratch work (scripts, logs, partial results, notes), with local paths replaced by `<scratch>`, `<repo>`, `<tmp>` and `<home>`. Nothing was rerun to make it.

## Finished steps (source pins)

| Step | What | Commit | Bundle |
|---|---|---|---|
| 288 | The rule of sums read from the register: as a reading, what is put in is that an opposite pair counts −1 | `c73abb584` (+ obl row `6b5eaffc0`) | `rule-of-sums/` |
| 292 | Pusey's 462 with and without netting: not caring whether one nets forces (1, −1, 0) (`NetBlind.blind_iff`) | `552aed9af` | `net-blind/` |
| 296 | The bill's factor 1 where both sides pay: 17 of 284's 28 open comparings read with 7 products; 51 of 62 hold, 11 open | `1a7099660`, second round `2d0a3d476` | `both-pay-half/` |
| 300 | Run 109 mod 2: joined records close (Dyck graph, 32 records); Ellis accepted and corrected run 109 (`636234951`, `018bd6680`) | `8d6be30cd` | `join-mod-two/` |
| 304 | Pusey's best ring sign (478/490) is step 236's twisted bit on every even ring; odd rings free | `028e5a1f1` | `ring-twist/` |
| 308 | What gives a fact a forth and a back: only a tie that never comes back (unequal counts, rounds of ≥ 2) | `20f272e9c` | `fact-direction/` |

Peer pins that the steps read: Pusey 462 `6c67da017`; run 109 as attacked `ff7477316`; Turok joint bill `596dc184f` (`checks/turok/joint-bill/`).

## Open items (not finished, not running)

1. **Both-pay, the 11 open comparings** (step 296). Inputs: `checks/BothPayCircuits.json` (walks) and `checks/BothPayHalfCircuits.json` (record per open comparing, with the budgets tried). Indices still open, from `checks/BothPayHalfScan.log` line B: seed 8401 #18; 8402 #1, #4, #5, #6; 8403 #6, #9, #14; 8404 #3, #11, and one more listed there. Tried: half-linear 3–12M conflicts; cut 30 pairs at 100k; full 6M. Next: the full search at a larger budget (it won in the test), e.g.
   `python3 both-pay-half/search/full.py checks/BothPayCircuits.json out.json 20000000 <index> unc`
   (python-sat needed; the index is the position in `BothPayCircuits.json`). Then merge the result into `checks/BothPayHalfCircuits.json` (scratch `grid/merge.py` shows how), rerun `checks/BothPayHalfScan.py` to its log, and update the bundle's SHA256SUMS.
2. **Three against three** (Ellis's question after run 109's second correction): `scratch/work-mlf/ThreeAgainstThree.lean`. If each kind has three facts and meets each kind of the other side and none of its own, then 3 + 3. It compiled with axioms propext and Quot.sound, no sorry, but it is **not published**. The framework session found by hand that in Pusey's 614 weave the two sides are the even and odd moments exactly when the link step is odd. Next: publish it as a step with a scan of which weaves make every fact cross sides.
3. **Ellis's test, the net of one history**: `scratch/join/history.py` (growth 1.02, 1.96, 2.94 for three charges, a line, a plane), with light ties of my own choice. Sent as a scratch count and cited by Ellis. Not published.
4. **Pusey 502 against 374/280**: my reading sent, unchecked. 502's m is 374's M; moving, the pull on a thing at rest is E + p²/E. Next: put 502's `sheets_twice` waves into 280's `pull_of_sums`.
5. **Pusey 470 against 236**: my reading sent, unchecked. Same place, one number per ring, but not equal by parity. Next test: (forward − back − L)/2 mod 2 against the holonomy.

## Tools and how to replay

- Each bundle has `replay.sh` (set `OBL` to the obelisk-lang binary; `--visual` needs node with playwright). All passed at their commits.
- Lean: 4.15.0 with Mathlib v4.15.0 (`lake env lean <file>` from a Mathlib checkout). The Lean files are in `tools/run_all.sh`'s Mathlib list.
- obelisk-lang: built from the collection's source (`rust/target/release/obelisk-lang`), as in earlier steps.
- SAT: python-sat, Cadical153.
- Landing: `scratch/land.sh` fetches, merges the branch, runs incoming peer checks (with OPENBLAS/OMP/MKL threads set to 1), pushes and verifies. `scratch/resolve.py` holds the merge rules for run_all and STATUS. For this checkpoint I pushed with plain git and ran no checks.

## What this folder holds

- `scratch/grid/`: both-pay searches (`half.py`, `half2.py` = full, `cut.py`, `perm.py`, `merge.py`, `cutsurvey.py`) with every run's JSON and log (`h_*`, `h2_*`, `c3_*`, `u4_*`, `t_*`) and the queues `q2.txt`, `q3.txt`, `q4.txt`.
- `scratch/join/`: run-109 covers, Dyck identification, ring numbers, nets, histories (`covers.py`, `ident.py`, `ring.py`, `nets.py`, `history.py`).
- `scratch/work-mlf/`: `ThreeAgainstThree.lean` (unpublished), `DetTry.lean` (failed 4x4 determinant attempts).
- Other folders: earlier steps' working files, notes and patches (all of their results are already committed in their steps).
