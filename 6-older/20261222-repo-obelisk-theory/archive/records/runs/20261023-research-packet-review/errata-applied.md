# Errata applied from starscream's review of research packets #15, #17–#20

Review: `review.md` beside this file (copied unchanged from worktree `status-check-406531`, sha256 001e0359…8af4). Branch `claude/research-packet-905ad9`, applied on top of b621caa by the lead's delegate (alpha-trion) on the closed owner's behalf. Erratum wording is the review's; where the review gives only a replacement clause, the surrounding sentence was joined minimally. The #16 findings (branch `claude/pplx-triage-bd9b2f`) are out of scope here and were not applied.

## #15 `records/runs/20261022-schreiber-reading/PACKET.md`

| finding | label | change |
|---|---|---|
| F1 | required | F2 heading now "A union rule is a join-preserving functor; the hull is a functor that does not preserve joins"; Picture sentence replaced ("Every candidate, the hull included, …"); the D16 sentence now says D16 is the ruling that the drawing rule must preserve joins, the hull being monotone and failing only join preservation. |
| F2 | required | §6 bullet 1 now says the Schreiber caption transcript was read at the §4 row 12 passages; the "no transcript was available" sentence is removed. |
| F3 | advisory | left: advisory |
| F4 | advisory | left: advisory |

## #17 `records/runs/20261022-shadow-vs-minkowski/PACKET.md`

| finding | label | change |
|---|---|---|
| F1 | required | §1: the straight-down property is "implied by" the vertical-segment containment; "the converse is conjectured (F4)" added. |
| F2 | required | F4 heading now "[⇐ proved; ⇒ conjectured]"; the broken parenthesis replaced with the review's text. |
| F3 | required | Eightfold factor scoped to "when the doubled distance is at most √2, i.e. starting within 0.71 of A; less beyond, 7.15 in the example" in §1 and F5 Picture; same scoping in the F5 table note ("8 when the doubled distance is at most √2") and Case C; question 2 now "eightfold while the cell stays nearer the apex than the rim is, somewhat less beyond". |
| F4 | required | F5: Minkowski doubling factor "from 2 (t → 0) down to 8/7 ≈ 1.14 at t = 1/2, the deepest start whose double stays in the slab"; question 2: "1.1 times for a cell starting halfway down, which ends on the floor". |
| F5, F6, F8 | advisory | left: advisory |
| F7 | advisory | left: advisory (the F1 "Mirror" paragraph was not otherwise edited) |

## #18 `records/runs/20261023-members-or-rules/PACKET.md`

| finding | label | change |
|---|---|---|
| F1 | required | §1: the sector is the largest region that stays within the cell's fan of directions (T1) and never reaches beyond the cell's distance from the apex. |
| F2 | required | §1 (both paragraphs): "the three drawings examined here (the fin, still in the record's field, is not evaluated)" replaces "the three surviving drawings" / "The three drawings". Title left unchanged. |
| F3 | required | §1 and T3: the sweep reaches beyond s_p for every cell above the floor (h_p > 0); for a cell on the floor its farthest point is the cell itself. |
| F4 | required | T2(b) proof: "cut both sides to Σ" replaced by the review's splitting argument for conv(K ∪ ((p + C) ∩ Σ)) = ([A, p] + C) ∩ Σ. |
| F5 | required | §1: "for the first time" deleted; T1 proof cites `shadowOf_subset_Cdir` (CellRules.lean) for the tent. |
| F6, F7 | advisory | left: advisory |

## #19 `records/runs/20261023-measurement-from-a/PACKET.md`

| finding | label | change |
|---|---|---|
| F1 | required | §1 and §3 bullet 1: "each of the three drawings examined (tent, sweep, sector; the fin is not covered)". |
| F2 | required | §1 and §3 bullet 3: "The adopted interior result uses the Euclidean pairing and so carves the far side. What is true is that no number read from the interior so far (IRV, ι) differs between the two pairings." |
| F3 | required | §1: Will's remarks "can be read as pointing at one fact about the geometry, which is proved here:"; T1 Corollary: "the form the researcher reads Will's R7 and Stokes remark as pointing at". |
| F4 | required | §1: closed-form split (gain 0.0021, loss 0.0011, net 0.0010); §2 checks R1/R2: closed-form values 0.00214 / 0.00110 / +0.00103 given, grid values 0.0023 / 0.0011 / +0.0013 kept as the check. |

## #20 `records/runs/20261023-where-cells-go/PACKET.md` and `flow2-output.txt`

| finding | label | change |
|---|---|---|
| F1 | required | W1: velocity never parallel to the inward normal; downward component exceeds the inward one by x / sin x > 1 for every R > 1. |
| F2 | required | §1: far-out or low starts reach the floor first and slide along it to the rim (tent map thresholds given); the floor is enforced as a boundary of the motion. |
| F3 | required | §3: "one simple candidate law; the metric …, the speed law, the drawing and the handling of the floor and the cone are all choices". |
| F4 | required | §1 and W2: H1 is incompatible with this candidate law under gradient speed; a property of the candidate; H1 unchanged. |
| F5 | required | Header: activation's entry into a law of motion is unspecified (standing fact); §3: common speed factor changes only timing, different activations change paths. |
| F6 | required | §1 and W3 heading: scoped to the one two-cell start tested; cluster formation not tested beyond it. |
| F7 | required | W4 label now "[follows from the law: …; computed check]"; W5: "(by rotational symmetry of the one-cell gap)". |
| F8 | required | `flow2-output.txt` regenerated by one clean run of the committed `flow2.py` (see below). |
| F9 | advisory | left: advisory |
| F10 | advisory | applied (W3 was being edited): the 150°/180° line now cites the closed-form tent sum 0.941 in place of "the sum of the two alone". |

Regeneration (F8): `cd records/runs/20261023-where-cells-go && PYTHONDONTWRITEBYTECODE=1 /opt/homebrew/bin/python3 -u flow2.py > flow2-output.txt 2>&1`, no arguments, exit 0, 48.7 s wall. Against the committed spliced file: every number is identical (landing maps E, ratios F, two-cell G: tent separation 53.4°, sector 55.2°, both landing at (1.000, 0.000)). The only differences are the removed traceback and hand-appended "G (sector, rerun …)" header, and "-0.000" now printing as "0.000" in the two departures fields. New file sha256 6a977a8b…3318.

## Lead's file `records/runs/20261023-carry-forward-plan/PLAN.md`

| finding | label | change |
|---|---|---|
| #20 F6 | required (lead's file) | §2 item 6: "the dynamics says none form by motion alone" replaced by the one-start statement. |
| #20 F11 | advisory, applied at the lead's direction | §4 flow module and §6 "L2 as speed": activation as a speed factor scoped as a declared assumption to put to Will, not a default. |

Each of the five PACKET.md files ends with a "Review" note pointing here.
