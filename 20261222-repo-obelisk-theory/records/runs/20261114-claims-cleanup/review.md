# Review: tracker #224 part B (TC-046), history out of RULES.md and THEORY.md, 32 rows declared retired

Reviewer: starscream (independent; not the owner). Reviewed commit `81d6ddc1` on branch
`worktree-agent-a3fb0c1f3c28aa460` (owner alpha-trion), change read as `git diff e65d2d19 81d6ddc1`. All
experiments were run in a scratch clone at `81d6ddc1` (`.../scratchpad/r224b/clone`). Nothing was edited in the
owner's worktree. As the brief instructed, the failing `make pins` and `claims_register.py check` are not treated as
findings.

**Verdict: hold.** Two must-fix findings: the retirement of CL-188 loses approved content that no ruling ended, and
W-106 says "Approved" about a row no approval supports. Both fixes are bounded. The mechanical part is sound and
reproduced: nothing was lost from the pages, nothing was minted, the approved text is unchanged and the drift check
reports zero.

## Findings

### Must-fix

**M1. CL-188 (THEORY §10, the application list) is retired without a ruling that ends what it states.**
- What was approved: Will's own per-claim ruling W-010 ("1. approve", topic "claims ruling, burst 3 item 1: CL-188").
  The row's `tc_note` from TC-020 had already reconciled it with the cell rulings: "Item 2's ... reads, for cells,
  'what counts as a cell and how cell identity is tracked' ... The other items stand. Will's W-010 words stand."
- What ended: W-105 ("there is no more "content"") ends only the content words of item 2.
- What has no counterpart in the approved text (`grep` of CURRENT-POSITION.md):
  - item 1 (the system, its fixed A, evidence about operativity);
  - item 3 (map observations to height, direction and departure "without changing their defined meanings");
  - item 5 (ordering of moments, endpoint evidence, cuts at changes of L1);
  - item 8 (uncertainty, missing observations, sampling scope, additional assumptions);
  - the duty in item 4 that the application *declare* its drawing rule.
- The new §10 quotes approved sentences correctly; I checked every quote by script. But it quotes "Its drawing rule
  stays open" under the heading "What an application must supply". That reads as a different statement from the old
  one, which said the application declares the rule.
- The list is in live use: `package/src/obelisk/worlds/sorting.py:16` declares its world against "the eight
  declarations".
- TC-046's own reason concedes "No approved line restates the list".
- This is exactly the case the standard excludes: a ruling ends one clause, and the rest of the row is an approved
  statement that still holds.

*A fix must:* keep CL-188 approved, with its words and its W-010 key. Its list goes back on THEORY §10 with a dated
reading: item 2 reads cells and cell identity, per TC-020 and W-105, with no content. The alternative is to put the
question to Will in plain words. The register guard agrees this is a conflict: the builder refuses W-010 (and W-002,
W-004, W-009) on rows retired here (TC-046, "Register"), and part A must not patch that refusal away for CL-188.

**M2. W-106 is recorded as an approval that the direction behind it does not support.**
- The verbatim is exact. My script found `verbatim == quotes[0]` of ledger row 575
  (`dec-20261114-b7231f99-msg-9637`). The paste is not quoted as his: `input` quotes only his typed lines before and
  after it. The row says "Session's wording ..., not Will's", "Nothing was put to him" and "Reversible by his undo".
  All of that holds.
- But `binding` ends "Approved, not ratified.", and `kind` is `theory`. In APPROVALS.jsonl that reads as Will having
  approved the licence to retire approved rows. His typed words are a general direction ("we need the whole repo to be
  on the same page and not regressive and entropic. you know exactly what the fuck i mean too").
- The ledger row lists him as the source for four trackers (#228, #229, #224, #222). That attribution is the head's
  reading.
- `topic` describes the specific moves and then says "His word is his typed direction ...". A reader can take that as
  his word for those moves.
- The row does not name the four per-claim rulings of his that the retirements set aside: W-002 (CL-186), W-004
  (CL-180), W-009 (CL-156) and W-010 (CL-188). So an "undo" cannot be scoped from the row.

*A fix must:* drop "Approved, not ratified", or replace it with "a direction, read by the head; nothing here was
approved by Will". Say in `topic` that his word is the general direction and that the list of moves is the head's
reading of it. Name W-002, W-004, W-009 and W-010 as per-claim rulings of his that the retirements override, each
with the later ruling the head relies on (W-091 for CL-186 and CL-180; see S1 for CL-156 and M1 for CL-188).

### Should-fix

**S1. CL-156 is retired under the wrong ruling.** W-090's binding says "Nothing beyond those three answers [W-024,
W-025, W-026] is withdrawn by this ruling." CL-156 is Will's revised wording (W-009) of section E's encoding words:
appeared, ceased, persists, moved in, moved out, outermost, and "finitely many expressions per state". The reason
given, "it pictures expressions that move", does not fit "appeared, ceased, persists" or "finitely many". Those words
lose their object because the routes theorems they serve (T23, T24, T27) are gone, which is W-091 (with W-085 to W-087
for E3). *A fix must* name the ruling that actually ends the row, and say that W-009's revision is set aside on that
ground.

**S2. `interior-core` is declared two incompatible ways.** `retirements` lists it as retired under W-091, while its
`claim_map` binding is `"status": "unapproved"`. The owner's patched rebuild writes it unapproved (RESULTS.md: 31 CL
rows retired "plus `interior-core`, which becomes unapproved"). In this register, "unapproved" means never adopted.
This row was adopted under INTERIOR and ended by W-091. The honest register status is retired, like T18 to T25, whose
statement it carries. Its Lean status, `proved` in claim-map.json, is a separate field and stays. CLAIM-MAP.md and
claim-map.json describe it consistently as a proved claim that stands as mathematics after TC-036. Only the register
status is in question. *A fix must* pick one status (retired, in my judgement) and state it the same way in
`retirements`, in `claim_map`, in TC-046 and in W-106's scope.

**S3. CL-137 (T10): W-092 ends two of its three clauses, not the first.**
- `vol cone = π/3` is current mathematics: THEORY.md:142 still says "The reference cone has volume $\pi/3$", and
  `volume_cone` is a Lean theorem.
- After the retirement, no approved register statement carries it. `reference-geometry` is approved under S52, but
  its statement is A1's words. `volume_cone` appears only among its declarations and in its summary.
- The approved text does not state π/3, so no line of the approved text is lost. What is lost is an S52-approved
  statement that no ruling ended.

*A fix must* either keep CL-137 approved, with T10 marked in place as the base did ("The volumes and the Lean theorem
stand as mathematics"), or say in the reason that S52's approval of the cone-volume clause is not ended and where
that fact now lives.

**S4. TC-046 attributes to W-105 something its row does not say.** TC-046 ("Authority") calls W-105 "his word to
carry the propagation through the companion documents and the claims list without putting wording to him". W-106's
`input` and TC-046's header also lean on "W-105 (no wording put to him)". W-105's `binding` and `scope` concern
TC-044's changes to CURRENT-POSITION.md only. Its verbatim ("what is causing you from not making all of our
breakthroughs become the baseline ... than sit here and nitpick wording?") is a complaint, not a licence for the
claims list. *A fix must* label this as the head's reading, citing where that reading is recorded, or drop it.

**S5. RULES.md's new top drops Will's caution on "fixed".** The new top says "one fixed spot, the same point at every
moment" (W-018, W-090, W-093). The approved text carries, at CURRENT-POSITION.md:27, his "i want to err on the side
of caution calling cells "fixed". in the physics sense yes we are doing coordinate transformation which i want to
make clear." (W-101). The TC-045 top that this replaces quoted it, and THEORY §3 still does. Now RULES.md states
"fixed" without the qualification he attached. *A fix must* put W-101 back beside "fixed".

**S6. The reading sentence attributes too much to W-093.** It reads: "`Expression` and "expression" name what sits at
a cell and `place e` is the point of the cell at which e sits (W-093)".
- W-093 says expression is what sits at a cell. It says nothing about `place e`.
- In Lean, `Expression` has `expresses : Expression → Content` and `place : Expression → Place`, with no cell
  (Geometry.lean:86-87). `Cells.place : Label → M → Place` admits a cell whose place changes.
- LEAN.md's reading note records that as gap (1).
- So the sentence is a reading of the type names, not something W-093 or the Lean encodes. The first half agrees with
  W-093 and LEAN.md. The second half is the head's reading.

*A fix must* mark the `place e` clause as the reading, and point to LEAN.md's gaps (1) and (2) (no `Expression`-to-cell
link; `Expression` still maps to `Content`).

**S7. The list of pointers to what moved is incomplete.** The owner listed README.md:49, GAPS.md:417, LEAN.md:322,
three package docstrings, CLAIM-MAP.md, Interior.lean's header and claim-map.json. Also live and pointing at moved
rows:
- `theory/formalization/TRACE.md:82-97`: the whole W1 to W17 table mapped to D11–D16 and T18–T32, shown "Lean ✓",
  plus "§2 sentence replacement ... **Pending Will's yes**", whose row CL-209 the rebuild retires.
- `theory/formalization/LEAN.md:155`: the T10 row, with the cylinder and the room as live content.
- `theory/formalization/ONTOLOGY.json:1269` and `:1590` (T27–T32, "RULES §E3").
- `theory/formalization/SYNTAX.md:65` (T-Iota, "ι is never a reading", G33 limits). It survives while CL-174 is
  retired.
- `package/src/obelisk/polar.py:7`: "section 8 for the pairing B". The owner listed only line 52.
- `package/src/obelisk/worlds/sorting.py:16`: the eight declarations; see M1.
- `.github/scripts/claims_register.py:10` (docstring "section E interior").

`check_docs.py` passes in the clone both before (1,258 documents) and after (1,262). It does not check heading
fragments. The only fragment link into the moved passages (`RULES.md#e-the-interior-...`) is in old run records,
which is acceptable. *A fix must* add these to RESULTS.md's list for their owners. No edit is needed in this part.

**S8. `full-cone-versus-bounded-solid` stays approved under W-001, on a stale note.**
- Its rebuilt status comes from W-001's per-claim "approve" through `apply_rulings`. The binding is `unapproved` both
  before and after, so dropping the anchor changes nothing. The keep stands.
- But the note it keeps still says "the approved wording is the cone's self-duality (RULES section E,
  CURRENT-POSITION line 65)". That clause left the approved text with W-091, and section E is now history.
- Interior.lean's header lists its declarations (`dual_roundCone_one`, `selfDual_iff`, `dual_trunc`) as resting on the
  angle test, "not theory".
- TC-046 keeps the row by W-103 item 5. Item 5 covers only its first sentence (the full cone is self-dual, c = 1), not
  the three sentences on the truncation.

*A fix must* correct the note: it should rest on W-103 item 5 for the first sentence and record the rest as kept
under W-001 with no counterpart. It must also say in TC-046 that W-001 is a per-claim ruling of his that W-091 reached
and W-103 restored for one point.

### Notes

**N1. CL-177's reason is incomplete.** It says the second sentence "rests on the pairing", so W-091 ends it. W-103
item 5 sets W-091 aside for exactly that self-duality point, and §8 now quotes item 5. Nothing approved is lost (the
first sentence is CL-213), but the reason should say this.

**N2. CL-209 leaves without a declaration.** It is the pending question "Nothing is recorded until Will says yes",
which TRACE.md still shows as pending. The rebuild retires it with no declaration. Its object, the §2 sentence, left
CURRENT-POSITION.md with TC-036, so the question has nothing to apply to. Taking a question off his list is still
his to do: say so in TC-046, and check the tracker for an open issue on it.

**N3. The builder refuses four rulings, and part A must keep that visible.** The builder refuses W-002, W-004, W-009
and W-010 because they rule on rows retired here. That is the guard detecting per-claim rulings being overridden.
Part A should handle these explicitly, for example with a declared "set aside by Wxxx" field. A silent skip would hide
the override.

**N4. Two kept claim-map rows touch ended pictures.**
- `cylinder-candidate` stays approved under S52. Its statement is CL-108's "not an axiom" line, so nothing is minted,
  but the register still files the Lean cylinder declarations as a proof of an approved row.
- `h1`'s summary still speaks of "the hull and shadow equivalences".

Neither states an ended picture as current. Worth a line in TC-046.

**N5. One §8 sentence understates the approved text.** §8 says "What the inside holds is not stated either". The
approved text does say what the inside is: "an interior field of notional factspace". The sentence is defensible only
if "holds" means contents or laws. A small rewording would make it a clean restatement.

## The nine checks

1. **Nothing lost: holds.**
   - My own script normalised whitespace and compared both pages line by line at e65d2d19 and at 81d6ddc1.
   - RULES.md: 64 lines removed, all 64 found verbatim in the four history files.
   - THEORY.md: 63 lines removed. 59 are verbatim in the history files. The other four (old lines 71, 174, 190, 393)
     were split: the kept head is still on the page and the removed tail ("*History:* ..." and the W-010 note) is
     verbatim in `THEORY-history-notes-20261114.md`. I checked each reassembly.
   - CL-104's removed fragment ", i.e. tilt from A in [45°, 90°)" is in `RULES-notes-20261114.md:47`.
   - Each of the 32 retired statements is verbatim in its `moved_to` file (script check).
   - `tools/cleanup.py`, run in the clone, leaves `git status` clean: no diff. It reads base `5ad45be9`; the two pages
     and CURRENT-POSITION.md are identical between `5ad45be9` and `e65d2d19`.
2. **The 32 retirements: hold for 28; do not hold for CL-188 (M1); wrong ruling for CL-156 (S1); partial for CL-137
   (S3); inconsistent status for interior-core (S2).**
   - CL-145 to CL-155, CL-157 to CL-165, CL-174, CL-175, CL-179, CL-180, CL-186 and CL-205 each state the pairing, the
     dual interior, ι or something built on them. W-091's binding names all of these, including the circle-segment
     formula and the self-duality clause.
   - CL-145's second half has its counterpart in CL-212. CL-177's first sentence and CL-178's counterpart are in
     CL-213. CL-179's items have their own rows (CL-096, CL-136, CL-104, the State Law rows) and CL-213 ("A remains
     the apex and is not computed").
   - The E4 limits CL-174 and CL-175 name a quantity the approved text no longer has. No approved fact is lost.
   - CL-205's proof status survives in the claim-map rows `circle-segment` and `lipschitz` (Lean status "proved").
3. **The 20 kept rows: hold, with notes.**
   - CL-104 is not a reworded approved row. Its register statement ends at "(by type)", and the removed fragment
     belonged to the amendment span, which the builder lists separately (`patched-check---statements.txt`: "statement
     of CL-104: ; **for cells ...**"). The record has to show the amendment changed, and TC-046 does ("was / now").
   - CL-108 and CL-140 do not state an ended picture.
   - `cylinder-candidate` and `h1` stay approved through their first bound row (CL-108 under S52; the CP line under
     S50), so no key changes.
   - `full-cone-versus-bounded-solid` stays approved through W-001's per-claim ruling, whatever its bindings say. See
     S8 and N4.
4. **Nothing minted: holds.** I read the builder's `build` and `apply_rulings` (`claims_register.py` around lines
   2164–2258 and 2470–2540) to judge each bindings change:
   - removing the two `unapproved_editorial` entries (TH L284, TH L356-365): needed, because the text left the page.
     No status effect, since CL-186 and CL-188 got their approval from W-002 and W-010, not from bindings.
   - `interior-core`: turns an approved row unapproved, not approved. See S2.
   - `full-cone-versus-bounded-solid`: dropping the anchor has no status effect (W-001 governs).
   - `exterior-links` becomes a "reason": the builder skips it, so the retired row stays retired.
   - `h1` drops T31 and `cylinder-candidate` drops T10: no key change, because the primary bound row is unchanged.
   - removing the CL-176 → CL-205 succession: CL-176 stays retired, and nothing is resurrected.

   No change can make a row approved, change a kept row's key or drop an id. The owner's patched rebuild agrees: 0
   statement, status or approval differences; approved 206 → 174, retired 57 → 89, unapproved 129 → 129.
5. **The new active text: mostly holds.** I checked every quoted sentence in RULES.md's top and not-axioms sentence,
   THEORY §8 and §10 against CURRENT-POSITION.md by script, and all are present. That includes W-103 item 5's span
   "sets aside his ruling ... no meaning is given here to the pairing.". The A6 and A13 plain words restate approved
   lines (317, 31). A9's plain words were already in the base (TC-045). Exceptions: S5 (the W-101 qualification is
   dropped), S6 (the `place e` reading is attributed to W-093), M1 (§10 drops the approved list) and N5.
6. **W-106: partly holds.** The verbatim is exact (script) and the paste is not quoted. The `binding`/`topic` wording
   and the missing list of overridden rulings are M2.
7. **TC-046: complete, but not wholly true.** Every retired row is listed with its full statement, ruling, reason and
   destination. So are every bindings change, the 20 kept rows and the "What stays open" block, whose 7 paragraphs
   are all verbatim in TC-044. The untrue or incomplete parts: the authority attributed to W-105 (S4), and no mention
   that four of the retirements override per-claim rulings of Will's (M2, N3).
8. **Drift check: zero lines.** I ran it exactly as given, against my clone. Result: "0 failure(s)"; three rules
   skipped because the files they need are not present yet (current.md section, ROOTS.json, ERAS.json). A cold read
   of both pages found no picture of moving cells, content, the cylinder or the angle test. Words the check does not
   catch: the dropped W-101 qualification (S5), and §10's "drawing rule stays open" under "what an application must
   supply" (M1). THEORY.md:142 keeps the cone volume, which is fine.
9. **Other pointers to what moved: the owner's list is incomplete (S7).** `check_docs.py` passes before and after,
   and no live link is broken by this change.

## What I did not check

- The Lean build and axiom reports. The diff touches no `.lean` file, and I found no added `sorry`, `admit` or `axiom`.
- `make check`, `check_all.py` and `check_proofs.py`. The machine is loaded, and the register lanes are known to fail
  until part A lands.
- `node .github/scripts/check_research.mjs`: it needs `markdown-it`, which is absent in the clone, and I installed
  nothing. The research contract pins THEORY section hashes (`research_contract.json`), and §8 and §10 changed. Run
  it in a checkout with its dependencies.
- The owner's patched builder in `RESULTS.md` and `tools/scratch_build.py`. I relied on its reported counts, and
  judged the bindings effects from the committed builder's code.
- The tracker: whether the CL-209 question and the CL-188 list have open issues for Will.
- INVENTORY.md row by row, beyond the 32 retired and the named kept rows.
