# Handoff: Ellis session, checkpoint of Jan 2, 2027, 16:55 UTC

Agent-written. A checkpoint only: nothing was run again, nothing was merged, and no new research was done for it.

- **Repository:** `willxorxbilly/obelisk-everything`
- **Branch:** `claude/ellis-least-gap-20270101` (only this session writes to it; no pull request, by order)
- **Last research commit:** `7e024546fa26da411d8f9798703e8264cae24520` (run 109). This checkpoint is the commit after it.
- **Main checkout** of the session: detached at `c4b96ab7`, clean.

## 1. State

| | |
|---|---|
| Finished and published | All runs up to 109, in `framework-20261223/closure/` and `framework-20261223/related/ELLIS-*.md`. Runs 104 to 109 of this day: `closure/room`, `three`, `once`, `where`, `far`, `join` |
| Rechecked and merged by the framework session | All of them, run 109 at `7e024546f` too (as told by that session) |
| Short list of all runs | `framework-20261223/related/ELLIS-short.md` |
| Shared ledger | `framework-20261223/SHARED.md` |
| Running processes | **None.** The container had been restarted before this checkpoint. An old process number in `work/joint/w77/long.pid` (5229) is dead |
| Remaining jobs | **None queued.** Billy had said "Stop for today" |
| Not committed before this checkpoint | The scratch folder. It is now in `framework-20261223/ellis-checkpoint-20270102/` |

## 2. What is in the checkpoint folder

`framework-20261223/ellis-checkpoint-20270102/`

- `work/`: the scratch folder as it was, with all scripts, proofs, programs, logs and notes. `work/joint/wNN/` is the working folder of run NN. `work/joint/<name>/` is the report folder of a run. `work/list/SHORT.md` is the working copy of the short list. `work/oblbuild/` is the source and the stub from which `obelisk-lang` was built, without `target/`.
- `bulk/generated-c-and-chain-copies.tar.xz`: C files that Lean made, and copies of the chain and the audit as they were read.
- `bulk/screenshots.tar`: all pictures taken of pages and plates.
- `bulk/w77-tables.tar.xz.part-00` to `-02`: tables of run 77 (`n6`, `l8`, `l8b`). Put together: `cat bulk/w77-tables.tar.xz.part-* | tar -xJ -C work/joint/w77`
- `MANIFEST.sha256`: checksums of all files here. `LEFT-OUT.sha256` and `PAPERS-LEFT-OUT.sha256`: what is not here (section 7).

**Unpublished partial work in it** (not checked by anybody else, and not in a report):
- `work/joint/w110/through.mjs`: count of the sides of records at single places. Output, not kept in a file: 1, 2, 3, 4 directions: 6 of 15, 216 of 2,556, 3,240 of 209,628, 6,144 of 523,776 pairs of sides are other. Parts 8 and 9 of `closure/join/join.mjs` have taken it over, except for 4 directions.
- `work/joint/w109/cube.mjs`: the least pattern taken twice is the cube. Output: true, true.

## 3. Next steps

1. **Run 109, words only** (`closure/join/README.md`, end of section 5b): name Tegmark (Class. Quantum Grav. 14, L69–L75, 1997) and Ehrenfest (1917) beside step 622; the Pusey session's step 650 (steps that can be repeated give the net of places) and 654 (if none is singled out, all directions are open or none); step 666 on charges that come free. Put up to date there: what picks the net with six links.
2. **Next question, offered and not ordered:** who picks the hand (left or right) of the net of run 109. Lead: step 658, where the world picks and no law does.
3. Open from run 109: why must a charge be able to be alone, and why can weak light hold two?
4. Open from run 108: that facts and records still agree after somebody has gone. Are clocks slow where much is written?
5. Next free numbers: run 110, native file G38, plate 42.

## 4. Exact commands

`S` was `/tmp/claude-0/s/918595366302/scratchpad`. The scripts hold this path. In another place put `work/` there, or change `S` in them.

```bash
# replay of a published run (each folder in closure/ has its own replay.sh)
cd framework-20261223/closure/join
OBL="$S/oblbuild/rust/target/release/obelisk-lang" \
LEAN_BIN="$S/lean/lean-4.15.0-linux/bin" \
MATHPROJ="$S/lean/mathlib" bash replay.sh          # 8 "ok" lines; far: 10

# proofs alone, page, plate and native file of run 109
bash "$S/joint/w109/lean1.sh"                       # Join.lean -> Join.log
bash "$S/joint/w109/build.sh"                       # join.log, G37.obl with each judgment turned round, page, plate, 22 checks

# publish: edits by file name, sums, replay, commit, push, compare the trees
bash "$S/joint/w109/put.sh"                         # put2.sh to put13.sh differ only in the commit message file
perl -0pi "$S/joint/w109/prep.pl" <file>            # the edits; f.pl to t.pl are the later ones, in the order f g h i j k m n o p q r s t

# page tests need the global playwright
NODE_PATH="$(npm root -g)" node check_page.mjs [folder for pictures]

# the native checker
cd "$S/oblbuild/rust" && cargo build --release      # target/release/obelisk-lang
```

Pattern for a new run: copy `lean1.sh`, `build.sh`, `put.sh` and `replay_from.sh` from `work/joint/w109` into a new `w110`, and replace the names by `sed`, as the headers of these files show. Commit messages begin with `[skip ci]`.

## 5. Tools and pins

| | |
|---|---|
| Lean | 4.15.0, `leanprover/lean4:v4.15.0` |
| Mathlib | v4.15.0, `9837ca9d65d9de6fad1ef4381750ca688774e608`; batteries `e8dc5fc1`, aesop `2689851f`, Qq `f0c584bc`, proofwidgets `2b000e02`, importGraph `9a0b533c`, LeanSearchClient `003ff459`, plausible `2c57364e`, Cli `0c8ea32a` |
| `obelisk-lang` | built from `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust` with the stub in `work/oblbuild/obelisk-core`. Program file sha256 `180e44ed87f608c88f7053a2cc3ff8db0c6db2ce6c9ae177c6b289604511308c` |
| Node | v22.24.0, with the global playwright |
| Python | none, by order |

## 6. Inputs from other sessions

**These pins are as the framework session passed them on. I have not fetched these commits, and have read only its summaries of most of them.**

| Session | Step: commit |
|---|---|
| Pusey | 510, 506 corrected: `26c27eda6`; 518: `d3ba01b1d`; 526: `68bfa7337`; 530: `fa6f10640`; 538: `cf4c211dc`; 542: `70eeb53c5`; 546: `1f22e4424`; 550: `9a678a954`; 554: `f3aec957a`; 558: `b366f46a2`; 562: `48d50226a`; 566: `042c966ff`; 570: `62477f8bb`; 574: `3ad3bdb02`; 582: `f2b192be6`; 598: `0a78d0aa5`; 602: `42143ae74`; 606: `1a10debc0`; 610: `1a29af81d`; 614: `4235a980a`; 618: `052db64c7`; 622: `da5034d9d`; 626: `15f615f9c`; 630: `2dd9f8cb1`; 634: `b22a3b107`; 638: `65a97e115`; 642: `32663f86a`; 646: `bbace3361`; 650: `d9aa71054`; 654: `ef3f71683`; 658: `d75727c72`; 522, 534, 578, 586, 590, 662, 666, 670: no commit told |
| Lincoln | round 60: `8dbb308e4`, `new/what-lasts/` |
| Maldacena | step 300: `8d6be30cd`; step 308: `20f272e9c` |
| Finster | by message only (octahedron, two sixes, no strangers, kept or written over, two nets with two jobs, flat net of triangles) |
| Framework | its rechecks in `closure/recount/` on its own branch: `octa_check.py`, `doublesix_check.py`, `laves_check.py`, `isotropy_check.py`, `walls_check.py` |
| Joint handoff | `new/joint-acquisition-frontier/NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md` at `20f037ea12ac5a8a34aeb5f2e763295319472c98` |

Rules that held: work and push on this branch only; no pull request; no merge into main; do not change collected files; do not run scripts from the collection; no Python; do not fetch `claude/charming-lamport-jwhw0a`; messages only to the framework session.

## 7. Not preserved here

1. **Compiled files** (43 programs `*.bin`, 21 `*.olean` and the like, and the Lean archive): 652 MB. They can be made again from the sources in `work/`. Names and checksums: `LEFT-OUT.sha256`.
2. **Papers** (56 PDF files and their text, 38 MB). Other people's copyright, and this repository is public. Names and checksums: `PAPERS-LEFT-OUT.sha256`. Most names are arXiv numbers.
3. **Lean, Mathlib and the build folder of `obelisk-lang`** (about 6 GB). Pinned in section 5.
4. **The record of the conversation.** It holds private data, and this repository is public.
5. Two empty folders (`joint/place107`, `joint/ckpt`).
