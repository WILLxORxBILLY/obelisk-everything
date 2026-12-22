# Downstream: other carriers that still state the tent or the drawing rules

Agent-written 2026-11-10 by the Claude Code session `62d1a55c` for TC-032 and TC-033. Nothing here was edited. Locators are at `ce12dcf` plus the working tree of 2026-11-10. Scope as W-087 sets it: what goes is the tent and the drawing rules that had been landed on; L3, V, the State Law, the residual space and volume, H1 and section 5 stay. So a carrier is listed here only where it states a drawing (tent, shadow, hull, sector, Minkowski or sweep, fin, reach, fan or conic, a dominance-respecting rule) as theory, a candidate or a default, or calls the cylinder a candidate. Sentences that define the state space, the gap or L3 without naming a drawing are not downstream work.

"Later step" says whether a later change record should update the item (**update**), leave it as history (**history**), or decide first (**ask**: a choice the head or Will must make). No item is to be deleted; each update is a move to a dated history or a dated note, by the same rules as TC-032.

## 1. Theory carriers

| carrier | locator | what it states | later step |
|---|---|---|---|
| `theory/THEORY.md` | §"State space and exterior residual", lines 114–127 | a drawing rule maps the configuration to its state space; "The general theory does not select one drawing rule." (125); the containment list with the W-029 note (121) | **keep** the definition of the state space and the exterior residual (W-087); line 116's "A configuration does not itself select a drawing rule" names no drawing and can stay |
| `theory/THEORY.md` | §"Conditional links with the exterior", lines 305–325 | dominance-respecting rules; the hull rule and the shadow rule as the two named candidates (311–314); "Every remaining candidate (shadow, sector, Minkowski, fin)" and the TC-025 note on "The four", the reach as witness, "No candidate is selected (W-031)" (316); the hull-or-shadow zero-set equivalence (318–325) | **update**: the counterpart of CURRENT-POSITION line 100 and 277; move to a dated history as TC-032 did |
| `theory/THEORY.md` | line 361 (application declares "4. **State space:** the drawing rule and how it satisfies ...") | an application declares its drawing rule | **ask**: names no particular drawing; keep or archive depends on whether "the drawing rule" as a declared application choice is part of the archived basis |
| `theory/THEORY.md` | line 389 (H1 section) | "Under the hull or shadow candidate, the formal never-zero condition for the exterior gap has an equivalent interior condition." | **update** (counterpart of the moved line-100 sentences); H1 itself at 385–387 stays |
| `theory/THEORY.md` | line 396 | open work: "selection and evaluation of exterior drawing rules" | **ask**: archiving the rules may or may not retire this open item |
| `theory/formalization/RULES.md` | line 35 (S52, "what is left out") | "any normalization formula, compatibility formula or drawing rule for the state space (§12);" register rows CL-108 and claim-map `cylinder-candidate` | **keep** (approved S52 wording; names no drawing) |
| `theory/formalization/RULES.md` | §E3, lines 137–150 | "Condition for every row: the drawing rule is dominance-respecting, e.g. the hull or shadow rule ..." (139); T27–T32, "Hull or shadow: ..." (145–147); T32 "under the cylinder drawing the gap is 2π/3 while IRV = 0" (148) | **update**: move E3 to a dated history (rows CL-166, CL-168 to CL-172, claim-map `exterior-links`); T32's "cylinder drawing" also collides with W-088's cylinder and needs a note either way |
| `theory/formalization/SIGNATURE.md` | Σ-F34, line 135 | `convexHull`, `shadowCl`, `reach` as candidate drawing rules; `DomResp`; TC-020 and TC-025 notes; "None is selected (W-031)" | **update** (archive the row as a symbol of the archived basis; the Lean names stay as history) |
| `theory/formalization/SIGNATURE.md` | Σ-F10, line 79 | `stateSpace`; "R. The drawing rule is OPEN (§12)" | **keep** (no drawing named) |
| `theory/formalization/ONTOLOGY.json` | `DrawingRuleCandidate` entry, `status_note` at line 524; lines 1553, 1563 (T24 "no drawing rule"; T27–T32 "only under a dominance-respecting drawing rule") | the four drawings in play; the T27–T32 condition | **update** line 524 and 1563; 1553 says "no drawing rule" and can stay |
| `theory/formalization/LEAN.md` | line 226 | "T27–T32 are conditional on a dominance-respecting drawing rule; hull, shadow and reach are candidates" | **update** |
| `theory/formalization/GAPS.md` | line 196 | "The drawing rule stays open (§12). Lean states results for any rule meeting these conditions" | **keep** |
| `theory/CLAIMS.jsonl` | CL-035 (approved, CP line 100) | the outside links | **update**: retire with a `tc_applied` naming TC-032 (the carrier line is gone) |
| `theory/CLAIMS.jsonl` | CL-166, CL-168, CL-170, CL-171, CL-172 (approved, RULES 139–147); claim-map rows `exterior-links` (approved; refused in a rebuild) | the E3 condition and its hull-or-shadow results | **update** with RULES §E3 |
| `theory/CLAIMS.jsonl` | CL-197 (CP 269), CL-198 (CP 283), CL-203 (CP 271), CL-108 / `cylinder-candidate` (RULES 35) | sentences that say no drawing is selected, or (271) the viewer's shadow | **keep**; CL-203 follows the head's choice on line 271 |
| `theory/CLAIMS.jsonl` | CL-088, CL-200 to CL-202 (retired) | older drawing-rule wording | **history** |
| `theory/proofs/claim-map.json` and `theory/proofs/CLAIM-MAP.md` | rows `exterior-links` (CLAIM-MAP 77–83), `cell-rules` (366–382), `week-facts` (389–403), `never-raises-instances` (410–418), `heredity`, `cell-admissibility`, `wedges`, `attraction`, `reach-in-sweep`; the `ruling` fields citing "W-031 ... keeps the drawing rule unselected with the tent as working default" (added_files WeekFacts, CellAdmissibility, Wedges, Attraction); CLAIM-MAP 280 "The cylinder and cylinderNorm are a bounded candidate" | proof records stated "for the three candidate drawings, the tent (shadowOf), the sector (Sec) and the Minkowski sweep (sweep)" | **update** by a dated note only: the proofs stand as mathematics; "candidate" and "working default" no longer describe their standing (W-086), and line 280's "candidate" for the cylinder needs W-088 beside it. The `ruling` fields are records of their time: **history** |
| `theory/claims-bindings.json` | line 100, `"CP L73"` (claim-map row `h1`); `claim_map` notes for `cell-rules`, `week-facts`, `never-raises-instances`, `heredity`, `cell-admissibility`, `wedges`, `attraction`, `reach-in-sweep` | the h1 binding by line number; notes naming the tent, sector and sweep | **update** `CP L73` → `CP L75` in the same step as TC-033 (see §3; without it a rebuild binds h1 to the wrong sentence); notes as for claim-map.json |
| `theory/current-source/SOURCE-MAP.json` | — | no drawing named as theory (the one match, `rulings[33]`, is "Language sweep") | none |
| `theory/current.md` | — | no tent or drawing stated as theory (line 29 speaks of "an exploratory language or drawing construction" not being a settled explanation) | none; it could cite W-085 to W-088 |
| `theory/decisions.md` | line 13 | "Drawing-rule tractability must not determine the scientific agenda." (2026-11-04) | **update** by a superseding row for W-085 to W-087 and one for W-088 (the file's own rule: add entries, do not rewrite) |
| `theory/CONNECTED-RESEARCH.md` line 367, `theory/REFERENCES.md` 705–729 | prior-art notes that mention the tent | context, not theory | **history** |
| `theory/APPROVALS.jsonl` | W-021, W-028, W-031, W-040, W-051, W-052 | the rulings behind the moved sentences | **history**: rows stay; W-085's scope field says their sentences left the text |

## 2. Research state, status pages and Lean

| carrier | locator | what it states | later step |
|---|---|---|---|
| `research/operating-state.json` | — | no tent, drawing rule or W-031 found | **update** only to add the 2026-11-10 directions (AGENTS.md: integrate each consequential owner direction in the current authoritative files) |
| `STATUS.md` | lines 13–15 | the stopped tent-volume attempt; "The drawing is now treated as a parameter in new work: results are stated with no drawing or for all three built drawings" | **update** (status page; the second bullet predates W-086) |
| `AGENTS.md` | "State on 2026-11-10" | "The sentence "The theory itself does not say how cells move" is a head's wording; his word there was "The second" (W-050)." | **keep**; true after TC-032 (the sentence stays at 275) |
| `design/THEORY-TEXT-COMPARISON.md` | D12 (L69, L273), D13 (L69), D15 (L71), D16 (L71, L73), E1 (L79-89), E3 (L91-98), E4 (L100; "hull and shadow are candidates"), J12–J14 (already two lines off since TC-029) | CP line pointers | **update** pointers in the bookkeeping pass (§3); E4 to history |
| Lean, build root `theory/proofs/lean/Obelisk.lean` | modules that define drawings or drawn gaps: `Interior.lean` (`drawn` 991, `gapOf` 994, `DomResp` 1027, `shadowFun`/`shadowCl` 1164–1167, `Reach`/`reachCl` 1204–1218, the hull and zero-set theorems), `CellRules.lean` (`unionRule` 69, `Sec` 340, `sectorCl` 431, `sectorSpace` 469, `shadowSpaceAt`/`sectorSpaceAt` 580–589), `WeekFacts.lean` (`sweep` 70), `NeverRaisesInstances.lean`, `Heredity.lean`, `CellAdmissibility.lean`, `Wedges.lean` (`unionGap` 420), `Attraction.lean`, `ReachInSweep.lean`, `ConeDynamics.lean` (uses `shadowOf`, `tentGap_adds` 283) | definitions and proofs about drawings | **history in place**: nothing is deleted (W-086's "a historical artifact"); a later step may add a header note to each module that its drawing is archived theory as of 2026-11-10. Removing them from the build root is not proposed: they are proved mathematics |
| Lean, `Geometry.lean` 181–182; `Residual.lean` 20–41, 66–75; `Consequences.lean` 21–23 | `cylinder` ("Will's fixed cylinder ... (G11 candidate)"); `StateSpace` ("The drawing rule is not selected (§12)"), `residual`, `residualVolume` (T9); `cylinderNorm` ("candidate normalization (G11): not theory"); E7c "Will's candidate cylinder minus the cone" | the cylinder as a candidate; the state space and residual volume | `StateSpace`, `residual`, `residualVolume`: **keep** (W-087). Cylinder docstrings: **update** by note for W-088 (the solid matches the session's reading; "candidate" no longer describes it). `cylinderNorm` stays a candidate normalisation: W-088 does not adopt it |
| Lean, untracked modules outside the build root | `Expressionspace.lean`, `StaleFactspace.lean`, `CylinderModel.lean` (new in the working tree since this draft began; not read) and others | the session's work encoding the cylinder | not part of this change |
| `package/` (software) | `src/obelisk/drawing.py`, `regions.py`, `polar.py`, `flow.py`, `worlds/*` (tent, sector, sweep; the viewer's hard-max shadow) | software, not theory | **ask**: the package may keep its drawings as tools; nothing in TC-032 requires a code change |

## 3. Line pointers and the register checks

TC-033 inserts two lines after line 67 and TC-032 drops old lines 100 and 101, so old lines 68 to 99 move down by two and nothing else moves (TC-032, "Line numbers"). Lines 275, 277 and 279 keep their numbers.

**Register rows whose CURRENT-POSITION line pointers move by two** (`carriers` and `approval.carrier`; the statement check does not compare these fields, so nothing fails on them, but they go stale):

| row | status | now | after |
|---|---|---|---|
| CL-026 | retired | 69 | 71 |
| CL-195 | approved | 69 | 71 |
| CL-027 | approved | 71 | 73 |
| CL-028 | approved | 73 | 75 |
| `h1` (claim-map) | approved | approval carrier 73, via `claims-bindings.json` "CP L73" | 75 |
| CL-029 | approved | 77 | 79 |
| CL-030 | approved | 79–81 | 81–83 |
| CL-031 | approved | 83 | 85 |
| CL-032, CL-196 | retired | 85–87 | 87–89 |
| CL-199 | approved | 85–87 | 87–89 |
| CL-033 | approved | 89 | 91 |
| CL-034 | approved | 91–98 | 93–100 |

CL-035 (approved, line 100) loses its line altogether (TC-032). No other row points into lines 68 to 101.

**Checks run** (read only, on two scratch copies of the working tree made with `rsync` excluding `.git`, `theory/proofs/lean/.lake`, `package/.venv` and `node_modules`: `base` as it is, `mod` with this folder's drafts applied as they would be: the proposed carrier, the history block appended, the four APPROVALS rows appended, the two TC files and two index rows added; the checkout itself was never written):

- `claims_register.py check --statements`: base FAIL, 58 differences (0 statement, 0 status, 1 approval, 19 gone, 10 added, 28 refused); mod FAIL, 58 differences (**1 statement**, 0 status, **2 approval**, 19 gone, 10 added, 26 refused). The two new differences are both `h1`: with "CP L73" unchanged, a rebuild binds the claim-map row `h1` to the sentence now at line 73 ("The early account treats the reference surface ...") under S40. Re-pointing `claims-bindings.json` to "CP L75" with the change removes them (not run; reasoned from the binding). The refused set loses lines 100, 277 and 279, gains 69 (the new cylinder line, refused for its W-088 tag, as lines 25, 27 and 140 are), and 69, 77 and 91 reappear as 71, 79 and 93. CL-035 was already "gone" in the base (its line is refused for its tags), so it does not add a difference.
- `claims_register.py check --citations`: PASS in both (W-085 to W-088 and TC-032, TC-033 resolve once added).
- `claims_register.py check`: "stale" in both (it was already stale).
- `.github/scripts/test_claims_register.py` (unittest): 8 failures, 17 skips in both; the same 8 tests fail, with different pinned values. The pins that would move with this change: the refused-line fingerprints for `theory/CURRENT-POSITION.md:69`, `:77`, `:91`, `:100` (test lines 463–478), the refused count "26 carrier lines" (test line 621; base already reports 27, mod 25), and the differences sha256. These pins were already stale before this change.
- `check_all.py`: the same components pass and fail in both (register, register-tests, proofs-structure, docs fail in both; `docs/scope` cannot run without `.git`).
- `tools/verify_repository.py`: exit 1 in both with the same 8639 errors (base 2618 canonical files and 10812 links, mod 2620 and 10813: the two TC files and the TC-032 link in the history block, which resolves). The absolute count is an artefact of the copy: without `.git` the verifier cannot ask git for its scope and scans everything (`tools/verify_repository.py` lines 210–262); TESTING.md reports 0 errors on the checkout as of 2026-11-08. The change adds no error.
- `tools/research.py check`: exit 1 in both, same repository errors, `tests_returncode` 0 in both.

**Pins and pointers a later bookkeeping step must move** (none moved here): the `h1` binding "CP L73" → "CP L75"; the register rows in the table above; the test fingerprints and counts named above; the research contract's pinned document count in `.github/scripts/research_contract.current-edition.json` (two new Markdown files under `theory/changes/`; the count cannot be measured without `.git`); `design/THEORY-TEXT-COMPARISON.md` rows D12, D13, D15, D16, E1, E3 and E4.
