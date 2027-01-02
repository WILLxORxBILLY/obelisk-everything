# Recheck of Track 4 (final: FIN/04_SOCIOHYDRO_LEVIN_AGENTS_L2.md, FIN/track4_verify.py)

Independent recheck of what changed after review. I wrote none of it and edited none of it. Checked numbers show the arithmetic is right, not that any model is Will's theory.

## Verdict: residual fixes needed

The revision is sound in its mathematics and its checks. The final runner passes from OUT/checks, its output matches the pasted output line for line apart from timings, every new number I recomputed agrees, and all seven planted errors fail a check. The fixes the reviews asked for are made: activation is never computed from cells, the old activation claim is gone from the lead, "L3" survives only as the approved definition or in quoted history, and the reference-configuration point is named as Will's in the same words four times and decided nowhere. Three sentences in the lead say more than the evidence, and one of them contradicts the piece's own output. A few smaller wording and label problems remain. None needs a new computation.

## 1. Final script

`PY /tmp/obelisk-foundations-onslaught-20261114/session-22fdf85b/track4_verify.py`, run from OUT/checks: **exit 0**, wall time 447 s (Part A 40.9 s, Part B 405.5 s, under load), `SUMMARY Track 4: 93/93 checks passed` (T4a 37/37, T4b 56/56). Output is in `recheck_track4_run.out`. A strict diff against the pasted "Script output", leaving out only the runtime lines, gives 198 identical lines. The parts write no files.

## 2. What changed since review (and how each was checked)

| change | how I checked | result |
|---|---|---|
| G3c restated as a property of the stand-in under a push that cancels the agent; tolerance 1e-10 | read; mutant | confirmed |
| G3d new headline (agent alone, gap = energy: [0, 1)) | read the proof (monotone energy plus backward uniqueness) | confirmed |
| G3h / G3-6 new: triangle, fixed holonomy, five stand-in values at three loop phases | own BFGS: E_min, E_max at Phi = 0.5, 2, 3 match 3(1-cos(Phi*/3)) and 6-3(1-cos((Phi+pi)*/3)) to 1e-8 | confirmed; the values themselves are reached by construction (a push imposes the path) |
| G4-8b new tight case; G4d' / G4-9-NEG new | own minimisation: E_min 0.245705, mean formula 0.471048, least 0.128468 | confirmed |
| G5a / G5-1 extended to N = 12, 13, 17, 19 (61 windings); G5-0 new | own analytic Hessian: 61/61 agree with cos > 0; the same near-zero list | confirmed |
| G5b restated (narrower), G5-3b new, values moved to G5e (open) | read code and output | confirmed as worded in the table and body; the lead is broader (R1) |
| G5d' / G5-7-NEG new (soft size, N = 13, q = 3 unstable) | own analytic Jacobian: top eigenvalue +0.531375 (a double pair); q = 1, 2 only the zero mode | confirmed |
| G5d numbers | own: a^2 = 0.942728, 0.784032; a = 0.970942, 0.885456 | the numbers quoted are a, not a^2 (R4) |
| G5c census | own: winding 0 vs 2 distance 1.985; 2 vs -2 distance 1.8e-15 | confirmed; the lead and the G5 picture contradict it (R1) |
| H1-9 new (finite-box onset measured) | own arithmetic: 4.860284126 scheme, 4.860600806 continuum, 4.761905 long-wave | confirmed |
| H2-2 tolerance 1e-5, extrapolated end | mutant 6 | confirmed (caught) |
| H2-7a/b/c split; H2-12-NEG; H2-9b; H3-7-NEG; H4-10-NEG; H5-4b | read code; numbers in output | confirmed as worded; the numbers in the lead are in or derivable from the output |
| H4-8 gcd exactly 4 | own exact-fraction re-enumeration (nearest-neighbour ring of 6, 2 A, 1 B): 60 states, 108 links, 49 loops, reciprocal all 0, gcd 4 | confirmed |
| H5-12 integrator-free count 1024 / 178 / 28 / 8 and the 8 patterns | own plain Newton plus eigenvalues (`recheck_track4_h512.py`) | confirmed. My first attempt (fsolve that rejected any `ier != 1`) undercounted. That was my method's error and is kept in `recheck_track4_independent.out` |
| Activation lead withdrawn; G3 paragraph quoting W-082, W-055, W-083 binding, CLAUDE.md | quotes compared with APPROVALS.jsonl and CURRENT-POSITION.md | confirmed; J is an input everywhere, and L2 is never computed |
| Stand-in renamed | searched the document and the pasted output for "L3" | only the approved definition, the refuted brief claim, and the review log remain. Confirmed |
| Reference-configuration point named as Will's | searched for "no change of target", "off the target", "global" | "no change of target" is gone. "Off the target" survives only inside "would decide" and in the relabelled G2-6-NEG. The named sentence is identical in plain words, G2c, G5f and H5.5. Confirmed |
| Part B lead: two systems, not three; movers "lag shown; bistability neither shown nor excluded" | read | confirmed |

## 3. Planted errors (copies under OUT/checks, FIN first on sys.path)

| # | planted | caught by |
|---|---|---|
| 1 | winding sign reversed (reviewer T4a 6) | G5-0 |
| 2 | stability criterion cos > -0.2 (reviewer T4a 3) | G5-1 (57/61) |
| 3 | loop bound x 3 (reviewer T4a 1) | G4-8b (ratio 3.0) |
| 4 | own: G3-6 E_max formula without the pi shift | G3-6 |
| 5 | lattice log-rate doubled (reviewer T4b 4) | H4-8 (gcd 8) |
| 6 | own: scheme lam x 1.0002 (about 2e-5 in kappa_s) | H2-2 |
| 7 | H5-11 RK4 run at g = 0.3 while labelled g = 1 (reviewer T4b 6) | H5-12 |

None survived.

## 4. Residual findings, most severe first

**R1 (major; "In plain words", What holds (Part A), last two sentences; and the G5 Picture).** The lead says a tally of values cannot see the change the twist cycle makes. That is false for the first cycle. The script's own G5-4 prints "record0 vs record1 = 1.985 (q=0 is visible to a census, as it must be)", and my census gives 1.985 for winding 0 against winding 2. The tally is blind only between two wound states (q against -q, or any two nonzero windings when N is prime). The original piece's item (v) said so; the final lead dropped it. The same lead sentence is also broader than G5b: the N = 17 run with peak 27 did not slip.
- Passage: `On a ring, winding the shared twist up and back leaves the ring wound a different whole number of times. A tally of the places' own values cannot see the difference; only a reading taken round the ring can.`
- Replacement: `On a ring, in every run whose twist went well past the point where the unwound ring loses its stability, winding the shared twist up and back left the ring wound a different whole number of times; which number is open. A tally of the places' own values sees the change from the unwound ring to a wound one, but it cannot tell two wound states apart, such as winding 2 and winding -2 (or any two nonzero windings when the number of places is prime); only a reading taken round the ring can.`
- Passage (G5 Picture): `After: every place holds a value of exactly the same size as before, and the values present, taken as a heap, are the same up to one overall turn. Going round the ring, though, the values now turn a different whole number of times. Only a reading taken round the loop sees it.`
- Replacement: `After the first cycle the ring is wound, and a heap of its values already differs from the unwound ring's. After a second cycle, with the twist wound the other way and back, every place holds a value of exactly the same size as before that cycle, and the values present, taken as a heap, are the same up to one overall turn. Going round the ring, though, the values now turn a different whole number of times (2 before, -2 after, in the reported run). Only a reading taken round the loop sees that second change.`

**R2 (major; "What failed", the bullet beginning "The first version said any value of the change reading occurs").** This bullet contradicts G3e. With the summed-departure gap and the agent acting alone, the stand-in change is -0.1011 (G3-5).
- Passage: `with the agent acting alone, the stand-in never goes negative.`
- Replacement: `with the agent acting alone and the energy taken as the gap, the stand-in never goes negative; with another declared gap it can, as one checked instance shows.`

**R3 (major; "In plain words", What holds (Part B)).** "No downhill energy at all" goes beyond what is proved. H4.2a proves that no free energy *of this form* exists, one whose derivatives are the chemical potentials. Proof (c) excludes every strictly falling function only where a closed travelling orbit was seen, at (6, -2). At (3, -1) the run came to rest, and a falling function of another form is not excluded there.
- Passage: `Two kinds of amount that chase and avoid each other admit no downhill energy at all`
- Replacement: `Two kinds of amount that chase and avoid each other admit no energy of the usual kind, one whose downhill slope is what drives them`

**R4 (minor; G5d body, a new error introduced in revision; script G5-5 label).** The numbers quoted as a^2 are the sizes a. The formula gives a^2 = 0.942728 and 0.784032 at N = 13, the values G5-7-NEG prints. The script prints `sizes[q][0]` = abs(psi) against `pred = sqrt(...)`. The original piece said "size 0.970942".
- Passage: `the twisted ansatz rests at a^2 = 1 - (2J/mu)(1 - cos delta): 0.970942 at winding ±1 and 0.885456 at winding 2 (J = 1, mu = 4)`
- Replacement: `the twisted ansatz rests at a^2 = 1 - (2J/mu)(1 - cos delta), that is at size a = 0.970942 at winding ±1 and 0.885456 at winding 2 (N = 13, J = 1, mu = 4)`
- Script, check G5-5: change the label `twisted state size a^2 = 1 - (2J/mu)(1 - cos(2 pi q/N))` to `twisted state size a = sqrt(1 - (2J/mu)(1 - cos(2 pi q/N)))`.

**R5 (minor; "What failed", first bullet).** The bullet drops the outside push, which was the point of review F2. Two bullets later the push is stated.
- Passage: `With the links held fixed, a stand-in change reading takes every value, on a triangle as well as on a single link.`
- Replacement: `With the links held fixed and an outside push carrying the places, a stand-in change reading takes every value, on a triangle as well as on a single link.`

**R6 (minor; "What is open").** "The second chasing pair" points at the wrong pair. The pair the lead mentions second, (3, -1), did come to near rest. The open one is (6, 2), which the lead never mentions.
- Passage: `and whether the second chasing pair comes to rest.`
- Replacement: `and whether a third chasing pair, one whose ripples grow without oscillating, comes to rest.`

**R7 (minor; top of the document, W-090 fairness).** The wording is mostly fair: his exact words follow, and the orchestrating session directed that "Will has objected to amounts filling places as a model of his theory" be kept. Two things fall short. The paraphrase "asked about a place and "what fills it"" hides the question he was answering. It also leaves out his first words, "yes, cell is "a fixed place"". Without them it can read as an objection to a model, when what he did was ask where the word came from. The binding records that "fills" "is not his model word and is never to be written as his". The replacement below keeps the directed sentence and lets the reader judge.
- Passage: `asked about a place and "what fills it", he wrote "who ever said fills? where is that coming from?" (W-090).`
- Replacement: `asked "Withdraw your October answers, so a cell is a fixed place and only what fills it changes?" (the asking session's wording, not his), he wrote "yes, cell is "a fixed place". "fills it" .... who ever said fills? where is that coming from?" (W-090), and the ruling records that "fills" is not his model word.`

**R8 (minor; "What failed", the soft-size bullet).** "Keeps its size" is ambiguous, because the sentence is about sizes. The intended meaning is the absolute value of the winding.
- Passage: `With soft sizes it holds only when the winding keeps its size.`
- Replacement: `With soft sizes it holds only when the winding changes at most its sign.`

**R9 (minor; hypotheses section and G3).** The hypothesis label "H-L2" ties the coupling scale to L2 by its name, while the text says it is not about activation.
- Passage: `**H-L2, the coupling-scale hypothesis (Part A, G3).**`; replacement: `**H-scale, the coupling-scale hypothesis (Part A, G3).**`
- Passage: `The hypothesis H-L2 below`; replacement: `The hypothesis H-scale below`.
- The file name `04_SOCIOHYDRO_LEVIN_AGENTS_L2.md` carries the same tie. I have not proposed renaming it.

**R10 (minor; G3 activation paragraph, attribution).** The second quotation is the approved text's (CURRENT-POSITION S44), not W-055's verbatim.
- Passage: `Activation stays given from outside (W-055, "Keep it given from outside"): "the theory receives L2`
- Replacement: `Activation stays given from outside (W-055, "Keep it given from outside"); the approved text says "the theory receives L2`

**R11 (minor; script labels in the pasted output, left over from N1 and M1).**
- Check G1-6: label `same places, target-of-one is off-target for another` → `same places, the zero-energy pattern of one agent is off-pattern for another`.
- Check H5-5: `one cell off the original` → `one site off the original`, and `original first '-' cell` → `original first '-' site`.
- Rerun, then repaste the output.

**R12 (minor; "What failed", the threshold bullet).** "Closures" is a label Will did not coin, used in the lead.
- Passage: `The error bar is wide enough to fit two different closures, so the test does not pick between them.`
- Replacement: `The error bar is wide enough to fit two different approximations of the movers, so the test does not pick between them.`

## 5. Numbers in "In plain words"

Every number is in the pasted output or derivable from it: 24, the 8 fastest, three percent (4.758/4.900 = 0.971), 10 of 1024, 8, and "three times wider" (0.45 to 0.47 against 0.1509). None is missing.

## 6. Not checked

The density-law fold and sweeps were not recomputed; the T4b reviewer did that independently, and they did not change. Nor were the H3 Monte Carlo interval, the H2-9b shuffle counts, the H4 travelling and resting runs at (6, -2), (3, -1) and (6, 2), or the G5-3b simulations themselves. For those I read the code and the output only. The source chat and the density-law paper were not read.

Files: `recheck_track4_run.out`, `recheck_track4_independent.py` (+ `.out`), `recheck_track4_h512.py` (+ `.out`), `recheck_track4_make_mutants.py`, `recheck_track4_mutant_1..7.py` (+ `.out`).
