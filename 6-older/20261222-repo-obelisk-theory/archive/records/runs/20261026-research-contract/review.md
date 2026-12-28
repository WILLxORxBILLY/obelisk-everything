# tracker #37: review of the research-contract refresh after 21b654b

```text
reviewer: starscream    owner: ratchet (phrase replacements: the head's choice)    lead: Obelisk head session    date: 2026-10-26
commit reviewed: ee243e4d8e40cf2bac26314380aeb7aabbf59244 ("Research contract (#37): tc020CarrierRefresh block ...")
branch: claude/obelisk-head-handover-a8d468. The tip has since moved to e353389 (9186a5a, b96af4e, e353389); none of
  those commits touch .github/ or theory/, so every result below holds at the tip too.
verdict: pass with changes (5 findings)
```

## Verdict

The refresh is right in every value I could recompute. The checker change is the minimal one and weakens no existing check. The values do not need fixing. The changes are about what the record says and two new ways to silence a check that the patch opens. Most important is that the node CLI test cannot pass in this repository whatever its pins are, and RESULTS undersells that.

## What I reproduced

1. **The checker change is minimal (item 1).** The changed lines of `git diff ee243e4~1 ee243e4 -- .github/scripts/check_research.mjs` are byte-identical to `proposed-check_research.patch`, and the patch reverse-applies. Comparing `checkCoverage` line by line, there are four reads and nothing else:
   - section digest: `refresh.sections[h] || proofStatusCorrection || theoryClarification || frozen`;
   - section lookup: `refresh.headings[h] ?? h`;
   - math: `refresh.theoryMath.successor ?? contract.theoryMath`;
   - required phrases: `refresh.requiredConcepts.replacements[p] ?? p`.

   The checkpoint, companion-heading, bibliography and privacy checks are untouched. The companion headings are still compared with the frozen list and still pass, so 21b654b renamed no companion heading. No check is skipped.

   A wrong section hash in the new block fails. I flipped the last hex digit of §5's digest and the real JS `checkCoverage` returns `Theory section changed: 5. Activation: L2`; the simulation says the same. A wrong math count (162) fails in the simulation with `Original theory mathematics changed`.
2. **Every value reproduces (item 2).**
   - **Owner's simulation.** I reran `run_simulations.sh` at the current tree. The output is byte-identical to `simulation-output.txt` apart from the timestamp/HEAD line.
   - **Section hashes, by hand.** I wrote a separate script (`## ` line to the next `## ` line, JS-style trim, sha256). It reproduces all 7 successor digests at ee243e4 and all 7 predecessor digests at `21b654b^`. Sections 2, 6, 7 and 9 still match their frozen digests.
   - **Math, independently.** A naive extractor, written separately (`$$` blocks and `$…$` in document order, `JSON.stringify` equivalent), gives **134 / 8f3b92a4…167d at `21b654b^` and 163 / 6792afe9…9388 at ee243e4**. Both counts and both sha256 values match exactly. A net count over the 21b654b diff also gives +29.
   - **Real JS.** I copied `check_research.mjs` and the two contracts into a scratch folder, with stub `markdown-it`/`katex`/`github-slugger` modules that throw (nothing was installed). The real `checkCoverage` on the ee243e4 documents returns only `Theory math: stub …`: zero errors from sections, headings, phrases, bibliography, checkpoint and privacy.
3. **Phrases (item 3).** Each replacement occurs exactly once in `CONNECTED-RESEARCH.md` at ee243e4 (lines 114 and 268), under the headings named in `replacementLocations`. Both frozen phrases occur zero times. Each replacement is a verbatim substring of the sentence 21b654b wrote. For the first one, see finding 3.
4. **Headings (item 4).** The two current headings are verbatim from THEORY.md. `git grep` finds no link to `3-content-expression-state-and-observation` or `8-the-interior-accounted-for-by-expressions`; the only THEORY.md anchors linked anywhere are test fixtures. The old heading text survives only in the contracts and in the archived `TC-008-sources/THEORY-9273ff30.txt`.
5. **JSON (item 5).** The diff adds lines and removes none. Every earlier key, `bibliographySuccessor` included, is equal after loading. The frozen `research_contract.json` is unchanged and still hashes to `predecessor.sha256`.
6. **Pins (item 6).** `bibliographySources: 101` is right: it is `currentEdition.bibliographyCount`. `math['theory/THEORY.md']: 163` is right (reproduced above). `frozenBibliographySources: 83` is right: it equals the frozen `bibliographyCount`. **`documents: 201` is wrong for this repository** (finding 1).
7. **Negative control (item 7).** The pre-TC-020 text with the new contract fails, as claimed: 7 sections, the math and both replacement phrases. I reproduced it in the simulation and in real JS. The real-JS run used the pre-TC-020 theory and companion with the current REFERENCES.md, and adds only the expected citation-coverage error. The pre-patch checker with the edited contract still gives the original 10 errors in real JS, which confirms that without the patch the block is inert.

## Findings, ranked

1. **Medium. The node CLI test cannot pass here, and `documents: 201` was never this repository's count.** The CLI's `main` block lists `program_scope.json`'s `external` paths (`../experiments/…`, `../records/obelisk/…`) with `git ls-files`. Those paths lie outside this repository, so git exits 128 (`'../experiments/README.md' is outside repository`), `execFileSync` throws, and the CLI prints `FAIL`.

   Leaving the externals aside, the in-scope Markdown count is 96 at import (02536b9) and 239 at ee243e4, never 201. `records/` is not excluded, so the count also grows with every run folder. The 201 is the canonicle-layout count.

   So the 101/163 edits are correct values in a test that has been red since import and stays red. RESULTS says only that the 201 pin and PASS are "unverified". It should say they are known to fail in this layout, that this predates #37, and the commit message's "node test pins 101/163" should not be read as making that test pass. Do not just re-pin 201 → 239 (it would drift with each run folder). File the scope and layout question as its own issue.
2. **Low-medium. The patch adds two ways to silence a check that are not digest edits.** Both were shown in real JS with the stubbed renderer:
   - (a) An **empty-string replacement** disables a required phrase. With `replacements["1. **Constraints organize.**"] = ""`, a companion with that phrase deleted passes, because `??` does not fall through on `""` and `includes("")` is true. The same companion fails under the committed contract.
   - (b) **Heading aliasing.** Mapping `"9. Work and governing dynamics"` to `"2. The local reference"` with §2's digest passes. A frozen section can therefore be removed by contract edits alone (plus a math re-pin). Before the patch that needed an edit of the frozen file, which trips its own hash.

   The committed block uses neither, and any such edit is a reviewable JSON change, so this does not block. Either harden the checker cheaply or record the risk as accepted:
   - replacements non-empty and occurring exactly once, with the frozen phrase absent;
   - `headings` values distinct and not themselves frozen headings, with the old heading absent.
3. **Low. "Pins text already ruled by TC-020, claims nothing new" overstates phrase 1.** "mean need not be an admissible cell position" follows R1/R3 directly. "A theory-level agent remains attractor-based" does not. TC-020 leaves the agent open (D4, Will: "Unsure"), and it says W-008's referent "is gone" and "what an agent is now is open". The "attractor-based" clause is 21b654b's retention of pre-TC-020 wording, not a TC-020 ruling.

   Pinning it is administrative and adopts nothing. It does make the checker demand that the companion keep asserting it while D4 is open. Reword the `note` and RESULTS: "pins the sentence 21b654b wrote under TC-020; 'attractor-based' is retained earlier wording; what an agent is stays open (D4)". Note too that the replacement pins less than the frozen phrase did ("cluster of content" is gone), which is correct.
4. **Low. The refresh pins a known defect.** The §8 display equation (THEORY.md line 274) binds `c` in "for every cell c" while the formula still uses `place(e)`; 21b654b introduced it. The new math sha256 and the §8 digest freeze it, so the fix will need another refresh. The issue the head said it would file should say so.
5. **Low. Record slips.**
   - `simulate_research_check.py`'s header still says the patch is "NOT applied" and "No replacement phrase is set in the contract by tracker #37"; both are stale.
   - RESULTS' negative-control row says "3 bibliography errors", but `simulation-output.txt` shows four (source changed, IDs, URLs, citation coverage).
   - RESULTS names dcc2ac1 as the final-run HEAD, while the commit sits on 04145e2. This is harmless: no theory or `.github` change lies between them, and my rerun matches.
   - The checker's message "Original theory mathematics changed" now compares against the successor value; wording only.

## Item 8: could someone refresh the contract the same way for an unruled edit?

Yes. The checker reads none of `authority`, `record`, `sourceCommit`, `predecessorSections` or `theoryMath.predecessor`. A block of the same shape can be written for any THEORY.md edit, and the checker will pass.

The guard is only procedural:
- the authority line and `sourceCommit` point to 21b654b and TC-020, whose record carries Will's words;
- the tracker issue, this review, and the rule that only the lead merges to `main` on Will's word.

The contract is a drift detector for document bytes. It is not evidence that a change was authorized, and a passing check adopts nothing (CLAUDE.md, principle 3).

Two cheap mechanical additions would catch an accidental mis-refresh but not a deliberate one:
- the checker verifies that `record` exists and names the TC;
- it verifies that `predecessorSections` and `theoryMath.predecessor` equal what the older blocks select, so the chain stays continuous.

Nothing further is required for this commit.

Separately, 21b654b's carrier text is the lead's application of Will's rulings ("Nothing in this record is ratified", TC-020). The refresh pins that application's bytes; it does not make Will the author of its wording.

## What I did not check

- **The real `check_research.mjs` end to end.** markdown-it, katex 0.19.0 and github-slugger are not installed, and I installed nothing. I ran the real `checkCoverage` with throwing stubs, so the markdown-it math path was not exercised in JS. The math values rest on the owner's extractor plus my independent naive extractor, which agree exactly on both revisions.
- **The rest of the node side.** I did not check KaTeX rendering at 0.19.0, `checkLinks`/anchor slugs over the full document set, `relocatedTargets`, or the CLI receipt (it aborts here, see finding 1).
- **pytest.** I did not rerun `package/tests`; this commit touches no package file.
- **21b654b's carriers.** I did not check whether its edits beyond the two companion sentences and the §8 equation faithfully apply TC-020.
- **Other node_modules on disk.** A filesystem search for an existing markdown-it was still running when I finished and was not used.

REVIEW: pass with changes (5 findings)

## Recheck, 2026-10-26 (tracker #37)

```text
commit rechecked: e83add160fa0f0cad31db8abc05e91c5236685db ("Research contract (#37): review errata 1-5 applied (owner) ...")
scope: git diff b41fc4f e83add1 -- .github records/runs/20261026-research-contract (only what changed)
verdict: pass with changes (2 findings)
```

### Reruns

- **The patch.** The changed lines of `check_research.mjs` between b41fc4f and e83add1 are byte-identical to `hardening-check_research.patch`, and the patch reverse-applies. The contract diff touches only `note` and `scope` in `tc020CarrierRefresh`.
- **The simulation.** `run_simulations.sh` (ten runs) at e83add1 reproduces `simulation-output.txt` exactly, apart from the header line and the relative versus absolute path of the adversarial contract files. Among the ten:
  - the finished tree passes;
  - negative control 1 fails;
  - adversarial (a) and (b) pass under the ee243e4 checker and fail under the hardened one.
- **The owner's real-JS script.** `realjs_stub_check.mjs` reproduces `realjs-stub-output.txt`:
  - the finished tree shows only the stub error;
  - (a) adds `Contract refresh: empty replacement for: 1. **Constraints organize.**`;
  - (b) adds `Contract refresh: heading target used twice: 2. The local reference`.
- **My own harness.** My separate real-JS harness, with the e83add1 checker, contract and theory files and throwing stubs, agrees on the finished tree. I also ran the cases below. "Stub" means the math path is not exercised; where math matters it is said.

| case | hardened checker | reading |
|---|---|---|
| R1: §9 mapped onto the unfrozen, existing heading "Research connections", with that section's digest; §9's text then rewritten | **passes** (the math path is not exercised by the stub; a prose-only edit of §9 needs no math re-pin at all) | a silencing route the hardening leaves open: the real §9 is no longer pinned by anything |
| R2: "1. **Constraints organize.**" replaced by the short unique "Luhmann distinguishes", the phrase deleted | passes | a judgement no mechanical guard can make; review catches it |
| L1: a genuine merge of §3 and §4 under one new heading, both mapped there | **rejected**: `heading target used twice` | fails closed |
| L2: a genuine split of §8 into "8. …" and a new "8b. …" | passes; L2b: 8b can then be edited freely and still passes | the new half is never pinned (the checker has never checked sections outside the frozen list) |
| L3: the companion later quotes "mean need not be an admissible cell position" a second time | **rejected**: `must occur exactly once (found 2)` | fails closed |

### Findings 1 to 5

1. **Resolved.** RESULTS item 3 says the CLI test cannot pass in this layout whatever its pins, gives the exit-128 cause and the 96/239/243 counts, and leaves 201 un-pinned. The commit message cites #41 for the layout issue. I did not read the tracker to confirm that #41 exists.
2. **Partly resolved.** Both demonstrated holes are closed and are now negative controls. They fail in the simulation and in real JS. One route remains (R1), and RESULTS describes the guard I proposed against it wrongly (new finding A below).
3. **Resolved.** The block's `note` and RESULTS now say both phrases pin current text, not a ruling. They say "attractor-based" is wording kept from before TC-020, with D4 open (Will: "Unsure"), and that pinning adopts nothing.
4. **Resolved.** RESULTS has "A known defect this refresh freezes": the §8 digest and the math sha256 cover the `place(e)` equation, and the #40 fix needs another refresh. The count stays 163 if only `e` changes to `c`, which is correct. I did not confirm #40 in the tracker.
5. **Resolved.**
   - The simulator header is current and describes the three semantics.
   - The negative-control row now names 4 bibliography errors.
   - The HEADs cited in RESULTS are corrected.
   - The math-message wording is left as is; that is acceptable.

### New findings

A. **Low-medium. A section can still be unpinned by aliasing it onto an existing heading that is not frozen. RESULTS gives the wrong reason for leaving the guard out.**

Case R1 passes the hardened checker: map "9. Work and governing dynamics" to "Research connections" and give it that section's digest, and the real §9 can be edited freely. The guards miss it because the target exists and is used once. The unpinned guard I suggested, that a mapped frozen heading must be absent from the current text, would catch it.

RESULTS says the cases those guards catch "are not silencing"; for the heading guard that is wrong. Either:
- add the one-line check `if (sections.has(heading)) errors.push(...)` for each mapped heading, with R1 as a fourth negative control; or
- keep the checker and correct the sentence in RESULTS, recording R1 as an accepted residual risk.

The guard would reject a legitimate refresh only if a renamed section's old heading were reused by another section, which is contrived. (The phrase-side guard, "frozen phrase absent", is indeed not about silencing. It may stay omitted.)

B. **Low. The record should state what the hardening rejects, and two lines are stale.**
- **What fails closed.** A genuine merge of two frozen sections cannot be expressed: "used twice" fires (L1). A replacement phrase quoted a second time fails (L3), and 21b654b's own carrier style quotes superseded wording verbatim.
- **What a split leaves.** A split passes, but the new section is unpinned (L2). That predates #37.
- RESULTS should say these three things. A future merge, a section removed by ruling, or a carrier that quotes the pinned phrase will need a checker or schema change alongside its refresh, not just new digests.
- **Stale lines.** RESULTS still says the errata and `hardening-check_research.patch` are "uncommitted"; both are in e83add1.

### Could the hardening reject a legitimate future refresh?

Yes, in three ways:
- a merge (L1);
- the outright removal of a frozen section by ruling (the heading target must exist);
- a carrier that quotes a pinned replacement phrase again (L3).

All three fail closed, so nothing passes that should not. The cost is a checker change when they occur. A plain rename, and a refresh like this one, pass. A split passes but leaves the new part unpinned.

### Not checked in the recheck

- **The node side.** I did not run the real checker end to end, with markdown-it and katex 0.19.0, or the node tests. They are still not installed.
- **pytest.** I did not rerun it (no package change).
- **The tracker.** I did not read it to confirm that #40 and #41 exist.

REVIEW (recheck): pass with changes (2 findings)
