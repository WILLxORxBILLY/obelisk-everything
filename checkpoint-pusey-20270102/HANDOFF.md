# Handoff: the Pusey session, checkpoint of Jan 2, 2027

Agent-written. Saved at Billy's request. Nothing was rerun for it. He had told the sessions to stop for the day.

## State

- **Branch:** `claude/obelisk-framework-walkthrough`. `main` was not touched. No pull request.
- **Last finished step:** 674, commit `630a3e462`. Every step of this session up to 674 is in `framework-20261223/` with its checks and logs.
- **Running jobs:** none. The container had restarted before this checkpoint, and no program of this session was running.
- **Unfinished steps:** none half written. Step 678 was not begun.
- **This folder** holds what was only in the scratch folder: trial scripts, logs, partial results, and the scripts that publish a step.

| Here | What |
|---|---|
| `files/` | the scratch files, with their paths kept |
| `MANIFEST.tsv` | each file with its checksum, or the file in the repository that has the same bytes |
| `NOT-INCLUDED.tsv` | what was left out, and why |
| `superseded-commits.patch` | 33 local commits that were never on GitHub: earlier tries at pushes that were made again and published |

**The files here are working material.** Many are failed or replaced tries. What counts is in `CHAIN.md`. One private word was masked in `files/work/ground/gate.sh` (`PRIVATE-WORD`).

## Where the work stands

Step 662 lists what is put in from step 490 on: ten items. By the numbers of that list:

- **Off:** 4 (step 670) and 5 (step 666).
- **Left:** 1, 2, 3, 6, 7, 8, 9 and 10. Of 8, the pull, only how strong is left, if the reading of step 674 is granted.
- **Beside them,** from the Lincoln session: which kinds of acts there are, A1, and the rate at which things are told.

What is not sure:

- **Step 674 was not rechecked by another session.** The framework session rechecked up to 670 and then stopped.
- **Step 674 rests on a reading,** that how fast a place beats is a name. It takes the form of what lengths have from steps 358 to 366. It is for small changes at rest, with one length for each place.
- **Step 666, reading B is near the edge:** it has 0.50, and the edge is near 0.46. Readings A and C are far off it. Which reading holds is open. Reading C had not quite settled after 6,000 rounds from a start by lot (0.39, where a third is expected).
- **Item 7:** the rule of step 666 gives the light of names a count of 0.6 or less, and nature asks for about 5. In chat I said that I had tried ideas by hand for this. There is no written record of them, so take it as not tried.

## Next steps

1. **Does step 674 go with step 490?** Step 490 has one round that all places do together. If beats are names, there is no such round for all. If the two do not fit, one of them has to change. Not begun.
2. Have step 674 rechecked: `BeatIsAName.lean`, `BeatIsANameScan.py`, and the new lines in `EachOnceScan.py`.
3. Item 9 against step 674: by `no_pay` the cost of the state with nothing in it should bend space.
4. Item 7: why the light of names has so large a count.
5. Item 10: an act that turns the hand, by which a light thing meets a heavy one (steps 658 and 662).
6. Step 666 with things in it. Only light alone was run.
7. Strength of the pull, and its waves.
8. Which of the items left follow from others. Not tried as a whole.

Waiting on others: the Ellis session has stopped. Its next run is to take up steps 622, 650 and 654. The Lincoln session has answered on 662, 666 and 670. Its answer on 674 is not in.

## Exact commands

Tools, once, outside the repository:

```
framework-20261223/tools/setup.sh WORK
framework-20261223/tools/run_all.sh
```

One Lean check with Mathlib. `SCRATCH` was `/tmp/claude-0/s/503938981348/scratchpad`:

```
cd SCRATCH/ml/mathlib
PATH=SCRATCH/lean/lean-4.15.0-linux/bin:$PATH lake env lean REPO/framework-20261223/checks/BeatIsAName.lean
```

The same for `NothingLost.lean` and `GetsHeavy.lean`. The counts of the last steps, run in `framework-20261223/checks`, with the time each took on four processors:

```
python3 -I BeatIsANameScan.py      # 6 s    -> BeatIsANameScan.log
python3 -I EachOnceScan.py         # 36 s   -> EachOnceScan.log
python3 -I EachOnceScan.py long    # 63 s   -> EachOnceLong.log
```

Trials that are only here, in `files/work/ground/run666/`: `python3 press.py` gives `press.log`, the edge of step 666. `python3 longhot.py` was the first long run. Its output was not kept in a file. `EachOnceLong.log` has the same runs with the same lots.

To publish a step N, as was done for 674:

```
bash SCRATCH/work/ground/s92/prepN.sh push
```

- `s92/wN.py` makes the edits in `CHAIN.md`, `SHARED.md`, `STATUS.tsv` and `tools/run_all.sh`.
- `keepN/` has the checks, and `msgN` the commit message.
- `gate.sh` checks all that is staged, and `push.sh` commits and pushes.
- These scripts have fixed paths to the scratch folder. They reset `framework-20261223/` to the branch first, so do not run them with unsaved edits there.
- For the next step: copy `w674.py`, `prep674.sh` and `msg674`, and change the numbers and names. This session's steps are 2 more than a multiple of 4, so the next is 678.

## Inputs and pins

| What | Pin |
|---|---|
| Start of this checkpoint | `630a3e46252a707c7031447bc828fc2aeee02fd3` |
| `main` at this time | `0de3535d34019ebe814e36b064c8ee6f3dd7d755` |
| Ellis | `claude/ellis-least-gap-20270101` at `7e024546fa26da411d8f9798703e8264cae24520` |
| Lincoln | `claude/lincoln-primitive-closure-20270101` at `f2e93d08d3e3d1eb831cec294b1d3391ffa53377` |
| Finster | `claude/finster-ten-words` at `b698f8da0821ce64755af8cbe62a53223b62d20f` |
| Algorithm | `claude/obelisk-algorithm-walkthrough` at `79bfe904769aec16b5db19f439e9892041f678ad` |
| Lean | `leanprover/lean4:v4.15.0` |
| Mathlib | v4.15.0, `9837ca9d65d9de6fad1ef4381750ca688774e608` |
| obelisk-lang, as built here | sha256 `7c7e08f56de6da58d95ee2d4edd5022266f7b77ff753d51972f53c8a46914213` |
| Python, numpy | 3.13.18, 2.5.3 |
| Papers used from files | arXiv 1510.08672v2 and 1704.04373 |
| Recovery zip | sha256 `7ccf520258e9239404c68e36506051cd011fa4b9f279ed7f0bace92789b4eab1` |

The branch heads are as GitHub had them at this checkpoint. The steps may have used earlier ones, and name them where it matters. Lots are fixed by seeds in the programs, but another kind of processor may draw others.

## Standing terms

- Billy allowed each finished step to be pushed to this branch without asking. Never to `main`.
- The repository is public. Nothing private goes into files.
- After this checkpoint: start nothing until he says so.
