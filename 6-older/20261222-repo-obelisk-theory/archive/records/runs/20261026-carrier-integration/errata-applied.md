# Errata applied by the owner (alpha-trion), 2026-10-26, after starscream's review of #38

tracker #38. Review: `review.md` (commit `71cd35d`), pass with changes, 5 findings. The head's follow-up asked for all five to be applied and allowed edits to `theory/formalization/LEAN.md` and `theory/changes/README.md` for that purpose. These errata were committed by the head in `82eb724`. The recheck errata and the claim-map change are listed at the end, uncommitted.

- **F1 (required): LEAN.md line 225.**
  - The head's overwrite is replaced by the original words ("hull, shadow and reach are candidates, not selected."), followed by a dated note in the file's own parenthetical style: "(Hull no longer a candidate for the rule L3 is built on: TC-020, W-028, 2026-10-22; it stays as the T29–T31 witness. Applied to this line by TC-021, tracker #38.)"
  - "stays as the witness rule" is gone. "T29–T31 witness" is W-028's recorded scope wording.
  - The removal is credited to TC-020/W-028, with TC-021 as the application.
  - TC-021's header `touches`, its edits table and its verification boundary now record the LEAN.md change. The README index row reads "formalization/LEAN.md line 225 (dated note)".
  - RESULTS.md marks head items 1 and 3 as done in `8520c7a`.
- **F2 (required): the question for Will.** Rewritten in RESULTS.md.
  - Each drawing is described by what it does. "tent" is kept as Will's word. None of "sector", "sweep", "fin", "reach" or "the 2026-10-22 list" is used.
  - The cylinder is dropped as a drawing. It is described with his words as a boundary for measuring the room (GAPS G11) and "a chosen cutoff" (GAPS Q20c).
  - The bell and "penrosing it" are dropped because there is no primary source in git. RESULTS.md says where I looked: `git log --all -S'penrosing'`, `-S'Gaussian bell'`, and grep over `.arkenos/` and `.optimus/`. It also notes C-039's quotation of Will on a "gaussian euclidian imaginary surface", which is a measurement surface and not a drawing, and is not put.
  - Research context is labelled as research.
- **F3 (advisory, applied as the head directed): CL-035.**
  - Its statement's last sentence goes from "The hull and shadow rules remain candidates." to "The shadow rule remains a candidate.". "hull and " is deleted, and the noun and verb are put in the singular for agreement. That is the only non-deletion change, and it is stated in TC-021 and in the row's `tc_applied`.
  - `revised_from`, `carrier_note` and `tc_applied` are added; the TC-020 `tc_note` is kept.
  - CL-168 and CL-170 to CL-172 are listed for the head as unannotated.
  - RESULTS.md and TC-021 now state that the register (shadow and reach) and CURRENT-POSITION line 271 / RULES E3 (shadow, sector, Minkowski, fin) name different candidate sets, and that reconciling them needs Will, since no ruling lists the candidates in his words.
- **F4 (required): the build warning.** TC-021's verification boundary and RESULTS.md now give the simulated outcome, reproduced on the working tree after the errata (`simbuild.py`, `simbuild-output.txt`):
  - 315 rows against 285, with 92 differing;
  - CL-012, CL-035 and CL-166 retired;
  - new approved rows CL-214 (W-018, containing the sentence W-018 reversed), CL-220 (W-028, containing "The hull and shadow rules remain candidates") and CL-231 (INTERIOR, containing the hull, shadow and reach sentence);
  - `exterior-links` reverting;
  - 8 of 19 `tc_note`s lost (CL-005, CL-022, CL-038, CL-097, CL-162, CL-163, CL-180, CL-188).

  The review's 314 and 62 at `8520c7a` differ because of #33's later commit and the CL-035 edit.
- **F5 (advisory): #20 note.** "(proved for the tent, computed for all three; W2's tag)" is added after "reaches the surface in finite time". Against `ef17e3c` the packet still shows additions only.

**Register check after the errata** (`register-check-after-errata.txt`): exit 1 with three errors, `../experiments/register/hypotheses/README.md: missing index`, `../experiments/register/lessons/README.md: missing index`, and `theory/CLAIMS.jsonl is stale`. None of them is introduced by #38.

## Recheck errata (starscream recheck in `review.md`, commit `dcc2ac1`), uncommitted

- **R1 (required): the fin description.** I rewrote it from the definition in `records/runs/20261022-what-occupies/evidence/envelope-rules-characterization.md` §4.6. Around the axis, the width at tilt u is ψ(θ_p) − ψ(u), with ψ increasing and ψ(π/4) = 0. So the shape is widest where it meets the cone (u = π/4) and narrows to zero in the cell's own direction (u = θ_p). Its depth is capped at c(t_p) ≥ t_p.
  - New bullet: "a thin blade standing out from the cone toward the cell: broad around the axis where it meets the cone's surface, narrowing to nothing in the cell's own direction as seen from the top point, and reaching down no farther than a set depth at or below the cell's own level."
  - "blade" is used instead of the reviewer's "fin", because the head ruled out "fin" as an agents' label in questions to Will.
- **R2 (advisory).**
  - (a) The straight-down cone is now "added on its own: it does not fill the space between it and the main cone or other cells".
  - (b) The three context bullets are reworded without "#10", "the earlier straight-line test" or "the inside-and-outside results":
    - a farther-out cell in the same direction does not cover a nearer one under the straight-down cone, so the proved links between the room outside and the accounting inside do not apply;
    - the one worked straight-pull example, described in plain words;
    - no software draws the blade.
  - (c) The opening of this file now says the first errata were committed in `82eb724`.
- **Claim-map change (head's instruction, after #33's review closed).**
  - `theory/proofs/claim-map.json` (`exterior-links` `summary`) and `CLAIM-MAP.md` (§ exterior-links, first paragraph) are identical. "Hull and shadow are dominance-respecting candidates, not selected drawing rules." becomes "Hull and shadow are dominance-respecting rules, not selected drawing rules; the shadow is a candidate, and the hull is no longer a candidate for the rule L3 is built on (W-028) and stays as the witness here."
  - The first try ("…, and neither is selected; …") failed `check_proofs.py`: "exterior-links does not keep the required limit: not selected". The wording keeps "not selected drawing rules" from the original sentence.
  - The register's `exterior-links` `proof_summary` was updated to match, and a sentence was added to its `tc_applied` text.
  - TC-021 records the change in its header, edits table, history note, consequences and boundary. The index row lists it.
- **Checks.**
  - `check_proofs.py`: PASS before and after (`check-proofs-before-claim-map.txt`, `check-proofs-after-claim-map.txt`).
  - Register check: exit 1 with the same three pre-existing errors (`register-check-after-claim-map.txt`).
  - `simbuild.py` output: unchanged.
