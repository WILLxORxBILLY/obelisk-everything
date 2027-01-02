# Handoff: the visual atlas session

Agent-written checkpoint, 2 January 2027, about 16:55 UTC, saved at the owner's request. Nothing was run again for it. Times here are collection metadata. They are no time in the theory.

In the commands below, `REPO` is the folder of this repository, `ATLAS` is `REPO/deep-pass-20261222/visual-atlas`, and `SCRATCH` is a folder of your own outside the repository. The saved scripts and logs in `handoff/` use the same names in place of the real paths.

## 1. Where the work stands

| What | Commit | State |
|---|---|---|
| Branch | `claude/obelisk-visual-atlas-20270101` | pushed |
| Version 37, the twin boxes as solid objects | `9c90d9be` | **finished**. Full check: 895 checks, 0 failed (`CHECKS.log`, `handoff/logs/check37.log`) |
| Latest deep pass taken in | `81cef306` merges `b84899c2` | brings collected Drive files only. No claim changed |
| Version 38, part 1: the full check runs its parts side by side | `3e9332c8` | **finished**. Full check on a frozen copy of this commit: 895 checks, 0 failed, 4 min 35 s, before about nine minutes (`handoff/logs/check38a.log`). Its log is not yet in `CHECKS.log` |
| Version 38, part 2: the film | `d47a421b` | **unfinished and unchecked**. No full film has been rendered |

**Use version 37 if you want a state that is checked from end to end.** Until the film is finished, this is broken at the head of the branch:
- `index.html` asks for `data/film.js`, which does not exist yet. The page works without it, but the browser logs one missing file. So the check "home: no error" would fail.
- `MANIFEST` and the word list for the data (`tools/data_notes.json`) do not know the new files yet. So the manifest check would fail.
- `CHANGELOG.md`, `README.md` and `ROADMAP.md` still end at version 37.

No process of this session is running. No further wake-up is scheduled.

## 2. The unfinished job: a film of one minute

**What it shows.** Each of the four pairs of twin boxes stands on a turntable: first the front, where both boxes say the same, then the back, where they differ. Then the verdict, in the words of `AUDIT.md`. Only the table turns. Nothing in a box moves, because there is no clock in this theory.

**What is written**
- `tools/render_cycles.py`, new mode `turn`: one mesh for the object, a studio that turns round it, a camera that is fitted for each frame, frames that are there already are left out.
- `tools/film.py`: the list of shots with words from `data/twins.js`, `data/claims.js` and `AUDIT.md`, the plan frame by frame (1,410 frames at 24 per second, 58.75 s, 600 of them drawn), and the step that puts the words on and writes `film/verdict.mp4`, `film/verdict.webm`, `film/verdict.webp` and `data/film.js`.
- `assets/home.js` and `index.html`: the place on the home page, buttons for the five parts, and all words with their sources.

**What was measured** (Blender 5.3.1 on four cores, 1280 by 720, pair O2)

| Setting | Time for a frame | Remark |
|---|---|---|
| 24 samples, all parts as separate objects | 28 to 30 s | a box left the frame in the middle of the turn. Since repaired |
| 8 samples, blue noise, one mesh | about 10.5 s | flicker between frames on the empty wall: 0.31 grey levels, on the floor 0.22. Too small to see |

So 600 frames need about 1 h 45 min. The four test frames and the first try are in `handoff/film-test/`.

**To do, in this order**
1. Repair one line first. `frames()` in `tools/film.py` still passes `SHARE OF` and 24 samples. `tools/render_cycles.py` now wants a range `A:B:STEP` and, if you like, a number of threads. Pass `'8'` for the samples and `'%d:%d:%d' % (share, WALK, of)` in place of `str(share), str(of)`.
2. Look at the middle of the turn. In frame 60 the boxes are small in the picture (see `handoff/film-test/twin-o2-0060.png`), because the distance is smoothed over 15 frames on each side.
3. Render, at low priority. The command can be stopped and started again:
   ```
   nice -n 19 SCRATCH/venv-bpy/bin/python tools/film.py frames SCRATCH/film
   ```
4. Join, with the other environment (`cadquery`, `fonttools`, `pillow`, `imageio-ffmpeg`):
   ```
   SCRATCH/venv/bin/python tools/film.py join SCRATCH/film
   ```
5. Write the checks. Planned: the words of the film made again from the sources and compared; the two sentences of the verdict found in `AUDIT.md`; the checksums of the files; the geometry checksums equal to `models/index.json`; length and size read from the MP4 file itself; the red of the frames on decoded pictures has the hue of a countermodel; the film plays in the page, offline; each button goes to its part. One planted fault for it in `tools/selftest.py`.
6. Words for `data/film.js` in `tools/data_notes.json`, a row in `tools/encodings.json` ("the table turns: no fact"), `imageio-ffmpeg` in `tools/requirements.txt`, README, ROADMAP, CHANGELOG 38.
7. Then the usual way of section 4.

## 3. Inputs and source pins

- **Deep pass**: branch `claude/modest-ramanujan-xt1cwm`, taken in up to `b84899c2`. The last commit that changed the deep pass itself is `7ce8128ed`, version 123. All data of the atlas are built from it: see `data/meta.js`, which also holds the checksum of every source file.
- **Branches of the other lanes**, read only: the 120 heads that the scan saw are in `handoff/lanes-refs.tsv`. The pins of each round are in `backfill-20261231/PINNED-COMMITS.tsv`.
- **Lean** 4.15.0 with Mathlib v4.15.0, commit `9837ca9d65d9de6fad1ef4381750ca688774e608`. 20 files, 73 theorems, standard axioms only.
- **Blender** as a Python module: `bpy` 5.3.1 for Python 3.13, wheel `bpy-5.3.1-cp313-cp313-manylinux_2_28_x86_64.whl`, sha256 `840909a6f9295f38a9316372300cf2c98aa27831e1a75bf9e94d41c786c01177`.
- **Python packages**: `handoff/pip-freeze-cadquery.txt` and `handoff/pip-freeze-blender.txt`. Node 22.24.0 with the Playwright and Chromium of the container.

## 4. Exact commands of the usual way

```
# 1. take in the latest deep pass
git fetch origin claude/modest-ramanujan-xt1cwm && git merge --no-edit FETCH_HEAD

# 2. a bare copy of all branches, for the pages Lanes and Quotes. Only when the deep pass has a new commit under deep-pass-20261222/
git -C SCRATCH/lanes.git fetch -q origin '+refs/heads/claude/modest-ramanujan-xt1cwm:refs/heads/claude/modest-ramanujan-xt1cwm'
python3 tools/scan_lanes.py SCRATCH/lanes.git && python3 tools/build_lanes.py

# 3. build. Order of the steps: see tools/build.py and README.md. Then all sheets and pictures again, then the manifest
node tools/render.mjs plates & node tools/render.mjs stills & wait
python3 tools/manifest.py

# 4. quick check, 14 s. Then the full check, 4 min 35 s, best on a frozen copy (handoff/tools/freeze.sh)
ATLAS_LANES_GIT=SCRATCH/lanes.git python3 tools/check.py --no-pages --quick
ATLAS_LANES_GIT=SCRATCH/lanes.git python3 tools/check.py

# 5. only when the log ends with PASS: put the log into the commit and push (handoff/tools/land.sh)
git push -u origin claude/obelisk-visual-atlas-20270101
```

By hand, only when their sources change: `tools/models.py NAME` (CAD files), then `tools/usdz.py`; `tools/render_cycles.py stills NAME light|dark 56 1680` (path-traced pictures, one to two minutes each); `tools/insulator.py` (six minutes); `tools/lean_check.py` (five minutes, with `ATLAS_MATHLIB` and `LEAN` set).

Rules that the work keeps: write only in this folder and on this branch, open no pull request, merge nothing into main, never change a collected file, put no private detail into a file, and raise no evidence role.

## 5. Waiting for the owner

1. **Two points for the deep pass.** They have not been sent to that session.
   - `AUDIT.md` says that it rechecked the countermodels for O3. But what it names there, the discriminator and the silent-side control, is not one of the two countermodels that carry the answer now.
   - The label of the claim `MD-memory` in `dag.json` is too broad. A rule that asks for the fifteen meanings in turn reads no past, and it also keeps the shares nearly equal.
2. **The save request of the deep-pass session** (received 2 January) has not been answered there. This file holds what it asked for.
3. A licence and a citation file are the owner's choice.
4. **No human expert has reviewed any of this.** All referee reports are by AI agents (`REVIEW.md`, `reviews/`).

## 6. Next steps after the film

- Proposition 14 in Lean. A formula for the least value of GM₂ at a point with the Chern number 1.
- A new hostile reading of all pages. The last one was before version 33.
- The ring as a tower, one floor for each hit. Your own set of limits in the tetrahedron.
- Small things that are known: in the cube with four contacts the number 1 can hide behind "A and B: +1"; the home card of the corrections has no count line; in the mode "Both" of the page Lanes the names are tiny below 1900 pixels; `assets/claims.js` has dead `HERO` code; the sheet of the papers has white space between its second and third row.
- The USDZ files of the four twin pairs were not run through Pixar's validators. The eleven others were, with no errors. None was opened on a real Mac or iPhone.

## 7. What is in `handoff/`

| Place | What |
|---|---|
| `handoff/tools/` | the small helpers of this session: freeze, land, test one page, test one planted fault, take screenshots, look at a USDZ file. `build37-already-applied.py` must not be run again |
| `handoff/logs/` | the logs of the last checks and renders, and the time measurements |
| `handoff/film-test/` | the test frames of the film |
| `handoff/lanes-refs.tsv`, `handoff/pip-freeze-*.txt` | source pins and package versions |
| `handoff/scratch-20270102.tar.xz` | drafts, search scripts, number searches with their arrays, scripts of the AI referees, and older logs, as they were. Its list with checksums is `handoff/scratch-20270102.tsv`. Scripts that edit atlas files in it have all been applied: do not run them again |

## 8. What is not saved, and why

- **Papers and text of other authors** that were downloaded to check references. They are under copyright, and this repository is public. `tools/references*.json` has the identifiers.
- **What a command can make again**: the bare copy of all branches, the Python environments, Lean and Mathlib, the scan of the lanes as JSON, screenshots, probe output, and copies of older atlas versions, which are in the history of this branch.
- **The first three test frames with 24 samples** as single files. One picture of the three is kept.
- **The full task text of the session** is not here, because it names a place in the collection that must not be copied. The owner has it.
