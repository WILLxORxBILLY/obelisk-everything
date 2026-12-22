# Start here: the three-axis ontology and cone model, handed to the next agent

Agent-written 2026-11-08 by the Raphael Rooms session; rewritten from about 22:35 CST after Billy's "i don't trust you. go back and verify before i do any sort of handoff" (22:11 CST) and the verification reports in `verification/` (four on the first package, then V5 and V6 on the rewrite). You are the agent Billy hands this to. Everything you need is on this Mac under `/Users/wrm/Developer/billy/`, plus Billy's prior work, the `obelisk-theory` repository, as a zip at `/Users/wrm/Downloads/obelisk-theory-main.zip`. Whether his other repository, `Obelisk_real`, holds anything this model needs is open (`OPEN-ITEMS.md` D-4).

Paths below are absolute, relative to `/Users/wrm/Developer/billy/`, names of files in this package folder, or `zip:` paths inside the zip.

## Rules before anything else

1. Read `/Users/wrm/Developer/AGENTS.md`, then `/Users/wrm/Developer/billy/AGENTS.md`. They are Billy's standing rules in his words; nothing in this package overrides them. The ones that bite here: never commit, push, send or publish on his behalf (he says when); `/Users/wrm/Developer/billy/blob/` is read-only; his words are verification, do not fact-check him; order mode, advise only when he asks a question; findings first, plain English, one question at a time; record every ruling verbatim with its date and time, and label agent-written text as such.
2. Delegated work: Opus 5.5 at medium effort.
3. Fitting goes through the ml-pipeline process. His choice: "Run ml-pipeline process" (2026-11-07 18:56, a button he picked when asked how the fitting step should proceed) and, in his own words, on inputs, "You can just normalize tension" (2026-11-08 20:57). The package works to a wider rule than those words: every fit and every scoring goes through the ml-pipeline gates with his words at each gate, and every input is put on a declared, normalised scale before the first fit. That wider rule is an agent's reading, kept until he says otherwise. The generalization test of 21:54 to 21:55 CST was scored with no gate approval in his words. Whether that breached his rule, and whether the result stands, is his question (`OPEN-ITEMS.md` D-3).
4. Billy drives the sessions he opens. Do not message other sessions about this work; take questions to him.
5. Run `python3 -E -s -B /Users/wrm/Developer/billy/handoffs/obelisk-handoff-20261108/check_package.py` before anything else. It recomputes the checksums of every file in the four model folders and in this package (except Python bytecode, Finder metadata and the checksum list itself) and of the obelisk-theory zip, checks that every path written in the package's text (absolute, relative to `/Users/wrm/Developer/billy/`, or `zip:`) resolves to exactly one existing file, and runs the model's 121 Python tests. It does not check that a sentence about a file is true; the verification reports did that. If it reports a changed file, find out what moved and when before you build on it.

## What you do first

One order, the same in `PROMPT.md` and `FIRST-ACTIONS.md`:
1. Orient: read this file and everything in the reading order below, in full; run the check.
2. Bring Billy the open decisions in `OPEN-ITEMS.md`, D-1 first, one at a time, and record each answer. D-1 is the big direction: rethink the law of motion before any further social test, or test it as it stands. It is open; his words at 21:59 CST ("what do you suggest?", then "okay so what now") did not choose.
3. Do no modelling or data work until he answers. Meanwhile only the housekeeping in `FIRST-ACTIONS.md` §3: fixing the stale version labels in `notes/cone-model/README.md`, `notes/cone-model/FORMAL-MODEL.md` and `notes/cone-model/py/test_space.py` once Billy lifts the freeze, and writing tests for the two claims whose cited test checks something else: the horizontal half of Reach and content as the pairing, two of the five lines tagged PROVED-PARTIAL in `STATE-OF-THE-MODEL.md`. The nine lines tagged PROVED-UNTESTED, ten claims, have no test at all; they are listed in that file.

## Read in this order

1. `STATE-OF-THE-MODEL.md`: the model as it stands, every claim tagged.
2. `OPEN-ITEMS.md`: what is undecided, whose decision it is, and the order to ask.
3. `FIRST-ACTIONS.md`: the order of work and its limits.
4. `RULINGS-ALL.md` (with `rulings.csv` as data): Billy's words on this work, verbatim, dated. Where this package and his words disagree, his words win.
5. `TIMELINE.md`: what happened when, in which session.
6. `CROSSWALK-TO-OBELISK.md`: how this model relates to the zip, with what the zip itself says.
7. `VERIFICATION.md`: what is determined and how it was checked.
8. `FREEZE-20261108.md` and `INVENTORY.md`: the true times of the freeze and every later write; every file and its status.
9. The model: `notes/cone-model/THE-SPACE.md` (version 8, the space), `notes/cone-model/PROOF-HORIZONTAL-PLANE.md` (the compass and why A is at the centre), `notes/cone-model/PROOF-DYNAMICS.md` (the law of motion; §12 what the BLM data said, §13 tension, §14 the generalization test).
10. The generalization run: `notes/cone-model/generalization/PREREGISTRATION.md` (with Amendment 1) and `notes/cone-model/generalization/ml_pipeline/PIPELINE.md`.

The evidence behind the rewrite is in `verification/` (V1 Billy's words against the transcripts; V2 numbers and claims; V3 the Obelisk claims against the zip; V4 an adversarial read and an audit of the checker; V5 a fresh re-check of the rewritten package; V6 a check of the fixes V5 led to). Read them when a claim in the package matters to what you do.

## The shape of the model, in one paragraph

A space of facts with three directions: vertically, how much else rests on a fact (material at the bottom, constitutive at the top, A the axiom at the apex); horizontally, the compass of the system's exchange loop (Obelisk's poles global, output, local, input, a quarter turn apart), with A at the centre by theorem. A's reach is drawn as a light cone, round as the model is written (whether round was his ruling is open, D-5). Facts sit inside, on hyperbolic levels; the standards facts are judged against sit outside; standing is a signed distance. A law of motion runs on that space: an excitable network of cells on the compass, with a part that settles, a part that cycles, and a slow tension. On Black Lives Matter data it was scored three times: weekly from 2017 to 2025; as an event study over 2012 to 2025, whose holdout run's go-ahead is itself an open question (D-23); and with the tension term on reused episodes, which is exploratory. An earlier run on 2026-11-07 scored the octant operator, not this law; its gating is also open (D-24). A pre-registered test on four other US movements ran at 21:54 and 21:55 CST and failed on all four hypotheses in both runs; run 2 changed patterns after run 1's data were seen and is exploratory; the test was scored with no gate line in Billy's words. The geometry is untouched by that result; the content of the law failed to generalise. The 2022 to 2025 BLM weeks are not an untouched holdout: the event study already used its holdout over those years once.

## What is determined

`VERIFICATION.md`, regenerated by the coordinating session after this rewrite, lists what has been checked and how: the checksums, the paths, the tests, the numbers recomputed from the run files, and the claims about the zip checked against the zip.

## What is open

`OPEN-ITEMS.md`. Nothing in the package or in your work may depend on an open item as if it were settled.

## Where things are

| What | Path |
|---|---|
| The model | `notes/cone-model/THE-SPACE.md`, `notes/cone-model/PROOF-HORIZONTAL-PLANE.md`, `notes/cone-model/PROOF-DYNAMICS.md` |
| Its tests | `notes/cone-model/py/` (`cd /Users/wrm/Developer/billy/notes/cone-model/py && python3 -E -s -B -m unittest discover -s . -p 'test_*.py'`) |
| Its pages | `notes/cone-model/space3d.html` (version 8), `notes/cone-model/blm-dynamics.html`, `notes/cone-model/asymptote.html`, `notes/cone-model/space.html` (version 7), `notes/cone-model/model/index.html`; serve with `python3 -m http.server 8932 --directory /Users/wrm/Developer/billy/notes/cone-model` or the cone-model entry in `/Users/wrm/Developer/billy/.claude/launch.json` |
| The scored runs | `notes/cone-model/ml_pipeline/` (2026-11-07 octant run), `notes/cone-model/dynamics-test/ml_pipeline/` (weekly), `notes/cone-model/event-study/ml_pipeline/` (holdout used once), `notes/cone-model/tension-test/ml_pipeline/` (exploratory), `notes/cone-model/generalization/ml_pipeline/` (ran 21:54 to 21:55 with no gate in his words; not to be rerun) |
| The BLM chronology | `notes/cone-model/dynamics-test/chronology/` (586 sourced rows) |
| The research passes | `notes/cone-model/survey-20261108/` and `notes/ontology-handoff-20261107/research-reports/` |
| The reconciliation so far | `notes/reconciliation-20261107/` and `notes/ontology-handoff-20261107/obelisk-theory-reconciliation/` |
| The prior work | `/Users/wrm/Downloads/obelisk-theory-main.zip` (202,258,991 bytes; extract read-only into a new empty folder); `/Users/wrm/Developer/obelisk-research-preview/` (public summary). `Obelisk_real`: not on this Mac; whether it is needed is D-4 |
| The day-by-day record | `notes/ontology-handoff-20261107/` |
| The playground sessions' work | `notes/ontology-cube/` (Billy's; read, do not edit) |
| Keys | `~/.keys/emergentmind` (header `x-api-key`), `~/.keys/perplexity` (Bearer); never print either |

## Machine facts

System `python3` is 3.9 with the standard library only. `/Users/wrm/Developer/boyd-jeff/.venv/bin/python` is 3.13 with pandas, numpy and matplotlib and is what the pipelines used. No Lean toolchain, Julia, PyTorch or `gh`. Install nothing without Billy's word. Nothing in `/Users/wrm/Developer/billy/` has ever been committed.

## Not resolved here, and why

- Which claims in `STATE-OF-THE-MODEL.md`, `RULINGS-ALL.md`, `rulings.csv` and `TIMELINE.md` are corrected is those files' business; other agents rewrote them at the same time as this file. This file names them and does not restate their content.
- `VERIFICATION.md` and the final checksums are written by the coordinating session after this rewrite; until then the checker reports the rewritten files as changed.
