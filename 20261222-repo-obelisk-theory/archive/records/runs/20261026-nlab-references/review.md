# Review: nLab references 86-101 into REFERENCES.md (tracker #35)

```text
reviewer: starscream
date: 2026-10-26
reviewed: commit 1ea4291 on branch claude/obelisk-head-handover-a8d468 (parent c999af6)
  theory/REFERENCES.md, theory/CONNECTED-RESEARCH.md,
  .github/scripts/research_contract.current-edition.json,
  records/runs/20261026-nlab-references/ (RESULTS.md, pages-checked.jsonl, check_quotes.py,
  simulate_bibliography_check.py, simulation-output.txt)
owner: skyfire    lead: Obelisk head session    tracker: #35
inputs read: records/runs/20261022-nlab-prior-art/ (proposed-references.md, RESULTS.md, review.md,
  errata-applied.md), records/runs/20261023-carry-forward-plan/PLAN.md §7,
  .github/scripts/check_research.mjs, theory/APPROVALS.jsonl, CLAUDE.md
status: review only. Nothing here adopts, selects or approves anything.
```

**Verdict: pass with changes (8 findings).** The sourcing and the bibliography mechanics hold up. The theory diff only adds lines. Entries 1-85 are unchanged. All 16 entries follow the proposal with F1, F2 and F3 carried, and none of them claims reconciliation or adoption. I re-fetched 8 of the 16 pinned pages, and their dates and quotes match. I reran the owner's simulation on the committed tree and it reproduces: every bibliography and citation check passes. The changes needed are about records and governance, not sources. Three matter most. Will's ok for a REFERENCES.md change is not recorded anywhere (finding 1). The contract was re-baselined under the old authority line, and the earlier edition's values were dropped (finding 2). The "nine pre-existing errors" figure is a lower bound, because the simulation cannot see a tenth error from the same commit (finding 4).

## Findings, ranked

**1. (Required before merge.) Will's ok for changing REFERENCES.md is not recorded.**
- **The rule.** PLAN.md §7 says "`theory/REFERENCES.md` changes only with Will's ok, as #14 also notes".
- **What exists.** APPROVALS.jsonl has no entry about references or the nLab. Neither RESULTS.md nor the commit message mentions that the ok is still outstanding. The only Will words I found for this period are the autonomy instruction recorded in the lead's memory ("keep working for 5 hours straight. Just do what you think id think is best"). That is a general working instruction, not an ok for this file. The same record says "Nothing merges until Will says so".
- **Why this is not a hold.** The work sits on a branch, so the merge gate still protects it.
- **Fix.** Add a line to RESULTS.md and the issue saying that Will's ok for the bibliography and companion change is pending. When the merge goes to Will, name this change in plain words: sixteen nLab pages added to the reading list, and one paragraph in the companion citing them. Record his answer as a W- entry. If the tracker already records his ok (I could not read the tracker), cite it in RESULTS.md instead.

**2. The research contract was re-baselined without its own provenance, and the 85-entry edition's values were overwritten.**
- **What changed.** In `research_contract.current-edition.json`, `currentEdition` now binds the 101-entry edition. It still sits under the unchanged top-level `authority` string ("C04 continuation administrative rendering-contract successor …"), which belongs to the earlier edition.
- **The pattern it breaks.** Every other successor block in the file carries its own authority and predecessor hashes (`theoryClarification`, `proofStatusCorrection`, `formattingCorrection`). This one has neither.
- **What is lost.** The 85-entry values are now gone from the file: `referencesSha256` 87e28b85…, URL hash f39b8adb…, count 85, cited 83. Git history keeps them, and `formattingCorrection.target_sha256` happens to keep one of them.
- **Why it matters (adversarial case).** The checker binds only the current hashes. A future edit plus a re-hash passes just as this one does. The provenance record is the only thing that shows who allowed a new edition.
- **Fix.** Add a successor block. The checker ignores extra keys. The block should name tracker #35, list the 85-entry predecessor values, and give the authority, meaning Will's ok once given (finding 1).

**3. RESULTS.md and simulation-output.txt describe a state that was never committed.**
- **What RESULTS.md says.** The contract changed in "three `currentEdition` fields and nowhere else". `citedCount` "still reads 83". Setting it to 99 is left "for the head to approve". The "files written" header also says "three currentEdition values".
- **What was committed.** Commit 1ea4291 sets `citedCount` to 99. The commit message notes "(the head set the last)", but the run record does not.
- **The simulation output.** Run 2 ("working tree", 10 errors including "Companion citation coverage changed") is a state that does not exist in git.
- **The base commit.** RESULTS gives the base as a3c8a32, but the parent is c999af6. That is harmless, since neither 272451e nor c999af6 touches theory/ or .github/.
- **Fix.** Add a dated note to RESULTS.md. Say that the head set `citedCount` to 99 in 1ea4291, and that the committed tree gives run 3's result. I reproduced that result: `--rev 1ea4291` gives 9 errors, none of them bibliography or citation errors.

**4. "Nine pre-existing errors from 21b654b" is a lower bound. The node checker would report at least ten.**
- **What holds.** The attribution to 21b654b is right. The simulation passes at `21b654b^`, and the same nine errors appear at `21b654b`, `a3c8a32`, `1ea4291^` and `1ea4291`.
- **What the simulation cannot see.** It skips "Original theory mathematics changed". By my regex extraction of `$…$` and `$$…$$` tokens from THEORY.md, `21b654b^` has 134 math tokens. That equals the contract's `theoryMath.count` of 134, so the extraction lines up with the checker there. `21b654b` and `1ea4291` have 163. Two displayed equations changed ("every expression" became "every cell"), and 29 inline tokens were added. The real checker would therefore also fail on theory math, from the same commit.
- **Fix.** Say "at least ten (nine simulated, plus theory math), all from 21b654b; checkLinks not run" wherever the nine are cited. That includes the commit message wording if it is reused at merge.

**5. The reading files now carry labels they do not define, and private tracker numbers.**
- **Labels used but defined nowhere in the reading files.** The new entries and the companion paragraph use D2, D10, D15, D16, A6, (N), (D), (C), (M⁺), (L), ν, φ, "the envelope evidence", "the aggregation evidence", "the tracker #10 example", Sec(p), q and "heredity". THEORY.md defines D4, D5, D8, D13 and D14, but none of the labels above. They live only in the #14 run folder.
- **Tracker numbers.** "tracker #14" and "tracker #35" appear about 34 times. No reading file had a tracker number before this commit. The numbers resolve only in a private claude.ai artifact. The privacy regex in `check_research.mjs` does not catch them, but they are the kind of process marker the contract keeps out of the reading edition. Existing TC- and W- labels at least resolve inside the repository.
- **Fix.** Replace "the nLab scan (tracker #14)" with a link to `records/runs/20261022-nlab-prior-art/RESULTS.md`. The link checker accepts tracked files. Either define the D- and axiom labels in a sentence or point to where they are defined.

**6. The bibliography now states derived mathematics that is in no theory file.**
- **The statements.** Entry 88 states as fact: "Shadow and Minkowski are hereditary, and each cell's region contains the join p ⋆ K. The sector's region does not contain p ⋆ K". Entries 86 and 87 state the hull and union-rule correspondences.
- **Their status.** These are #14 derivations. The #14 review checked them by hand. They are not in THEORY.md or CLAIMS.jsonl, and they are not Lean-verified.
- **What the entry says.** "The application to the drawing rules is this project's" gives the right attribution, but it does not say how far the result is established.
- **"Used for".** The repeated "Used for D16", "Used for D5/D10" and so on reads, in REFERENCES.md, as if the theory uses the source. In fact the scan mapped the source to an open question.
- **Fix.** Write "this project's derivation in the nLab scan, checked by hand in its review, not formalized". Change "Used for X" to "The scan maps it to X".

**7. The companion paragraph is misplaced, and it drops the date limit on which drawing rules were compared.**
- **Where it sits.** The paragraph sits inside §7's last subsection, "Uncertainty can have a separate geometry", between the information-geometry text and §8. Only 93-95 and 97-100 have anything to do with probability. Entries 86-90 belong with geometry, and 91-92 and 101 belong with parts and wholes.
- **Where it could go.** I agree with the owner that §11, "Scope retained without inventing more accepted lineages", fits the retained-and-not-adopted framing. The move is cheap: the companion is pinned only by its headings and required concepts, and the paragraph adds no heading.
- **Adoption check.** I read the paragraph for adoption and found none. Its last two sentences close that off ("They reconcile nothing and adopt nothing … each correspondence is this project's mapping, not the page's claim").
- **The scope gap.** The entries carry the 2026-10-22 limit (shadow, sector, Minkowski and fin, not the tent; review A7). The paragraph does not. It says only "vocabulary for comparing drawing rules". Since W-031 the tent is the working default, so a reader could assume the nLab comparison covers it.
- **Fix.** Move the paragraph, and add "(the drawing rules as of 2026-10-22, not the tent)".

**8. Two small record gaps.**
- **No brief.md.** The run folder has no `brief.md`. CLAUDE.md, tracker protocol item 3, asks for `tracker #N` there.
- **Header tension.** REFERENCES.md "Reading limits" still says "No new literature search … is claimed". Directly below, the new dated line records one, the nLab scan. The dated line limits the claim, which is acceptable, but a reader sees the two side by side. One option: "Entries 86–101 rest on one further search, the nLab scan of 2026-10-22; no claim goes beyond it."

## What I reproduced

- **Diff (check 1).** `git diff 1ea4291^ 1ea4291 -- theory/` has no removed lines: 132 insertions, 0 deletions. REFERENCES.md gains one dated header line before "## Entries" and entries 86-101 after entry 85. CONNECTED-RESEARCH.md gains one paragraph before "## 8". No theory statement, existing entry or heading changed.
- **Hashes, recomputed independently on the committed blob.**
  - File sha256: ccd473e3f967….
  - URL-pair hash, 1-101: 27a9d5adf8ae….
  - First 85: f39b8adbe4ae…, the old edition value.
  - First 83: a0f44c136bfc…, the frozen predecessor.
  - 101 entries; 99 cited in the companion (101 minus 36 and 49).
- **Entries against the proposal (check 2).**
  - I read all 16 against proposed-references.md, review F1-F4 and A1-A8, and errata-applied.md.
  - F1 is in 88 verbatim, F2 in 93, and F3's sentence in 86. A1 is in 89, A2 in 86 and 87, A3 in 96, A4 in 97 and 98, A5 in 94, and A7 in 86-89.
  - Every addition beyond the proposal traces to #14 RESULTS: "not shown to be necessary", "forgets structure", "equally standard", "weights beyond cardinals", and "the page does not say which … presence should range over".
  - Each entry opens "retained for context, not reconciled into the theory and not adopted". No entry or the header claims reconciliation, selection or adoption.
- **Pins and quotes (check 3), 8 of 16 re-fetched with curl.** The eight are 86, 88, 93, 94, 96, 97, 98 and 101.
  - **Revisions.** Every revision URL returns 200, and its "Revision on" date and time equal pages-checked.jsonl. In every case the live "Last revised" equals the pinned timestamp. The Cite views for 86, 97 and 101 name revisions 21, 163 and 7.
  - **Quoted fragments.** All quoted fragments and section locators are in the source. These include "isotone, extensive, and idempotent", "$Cl(\empty) = \empty$ and $Cl(A \cup B) = Cl(A) \cup Cl(B)$", the star-domain sentence and "with $y \in X$", "all of these values are equal", "$[X,R]_{\mathbf{H}}$", "finitely-[[support|supported]] probability measures", "**forgets nothing**" with "equivalence of categories", "regards points with vanishing label as absent", "several coincident points merging to a single point", "Ran Prestack", and the mereology reference names including Kuratowski. Almost all are also in the rendered revision.
  - **Paraphrase in 93.** Entry 93 says "a value for a composite only if all subsystems have equal values". That follows from the page's "if and only if all of its subsystems have a value …, and then all of these values are equal".
- **KaTeX.** The 10 inline expressions in entries 86-101 and the 3 math tokens in the new RESULTS.md table rendered with KaTeX 0.16.47, `strict: 'error'`, with no failures. All `$` signs are paired on their lines.
- **Simulation (check 4).**
  - `simulate_bibliography_check.py --rev` on 1ea4291 gives FAIL with 9 errors: seven theory sections and two required concepts. There is no bibliography or citation error, the count is 101 against 101, and cited is 99 against 99.
  - 1ea4291^ and a3c8a32 give the same 9 errors. 21b654b gives the same 9. 21b654b^ gives PASS.
- **Fidelity to `check_research.mjs` (check 5).** I read the node script.
  - **What matches.** The simulation's `checkBibliographySuccessor` matches the node version line for line: the same regex, URL-pair hashing, frozen-prefix filter and citation set. The section regex is equivalent (`\Z` against `$(?![\s\S])`). The privacy patterns and flags match. Hashing str against bytes is equivalent for UTF-8.
  - **What it skips.** It skips:
    - "Original theory mathematics changed" (markdown-it plus KaTeX token list), which would fire (finding 4);
    - all of `checkLinks`: rendering errors, duplicate anchors, missing targets and headings. That check runs over every in-program tracked `.md` file, records/runs included, because `program_scope.json` has an empty "included" list;
    - `relocatedTargets` (research_link_targets.py);
    - the "Missing reading document" check;
    - the final per-reading-file render.
- **Adversarial inputs, run on a scratch copy of the committed files.**
  - Changing entry 84's URL is caught ("Current bibliography source changed" and "Current bibliography URLs changed"). The frozen-prefix check does not fire, since it covers only 1-83.
  - Rewriting an entry to say "adopted" is caught, but only by the file hash.
  - Dropping the companion link to 101 is caught.
  - Rewriting the companion paragraph to say the sources "settle the drawing rule as the shadow", with every link kept, **passes**. Nothing automated guards companion wording. This is a property of the checker, not of this commit, but it means review is the only guard against adoption creeping into the companion.

## What I did not check

- **The tracker.** I have no ArtifactData access, so I could not see whether issue #35 records an ok from Will (finding 1).
- **The node checker itself.** I did not run it. `.github/scripts/node_modules` is absent, markdown-it 15.0.2 and KaTeX 0.19.0 are not installed anywhere I found, and I installed nothing. My KaTeX check used 0.16.47, the same version the owner used. `checkLinks`, the new paragraph's 16 anchors (I confirmed the ids exist; I did not run the resolver), and rendering of records/runs Markdown are therefore unverified.
- **The theory-math count (finding 4).** It comes from a regex, not markdown-it. It matches the contract count at 21b654b^, but it is an approximation.
- **The other eight pages.** I did not re-fetch 87, 89, 90, 91, 92, 95, 99 or 100. For those I rely on pages-checked.jsonl and on the #14 review's 33-of-33 pin check.
- **The #14 mathematics.** I did not re-derive the F1 geometry or the aggregation mappings. Heredity of Minkowski and the fin rule are taken as #14 and its review left them.
- **Unlisted pages.** I did not judge whether the six bearing but unproposed pages, or pages #14 never visited, should be listed.
- **Other checks.** I did not run `check_all.py` or `check_docs.py`. `check_all.py` writes a run directory under `.arkenos/`, which I left alone.
- **Uncommitted changes.** The worktree's uncommitted changes (package/, viewer, Lean, other run folders) are not part of this review.

Scratch scripts: `spot.py`, `math.cjs`, `mathtok.py` and `sim.py` (an unmodified copy of the owner's script) are in `/private/tmp/claude-503/-Users-agent-Documents-obelisk-obelisk-repo--claude-worktrees-obelisk-head-handover-a8d468/a0119b2f-1660-49cc-864b-7333a2e7cf45/scratchpad/work/`. The fetched nLab pages are in the sibling `nlab/` folder.

REVIEW: pass with changes (8 findings)

## Recheck, 2026-10-26 (tracker #35)

```text
rechecked: commit d77409b (owner errata for findings 2, 3, 5, 6, 7, 8); scope limited to the #35 files in
  git diff e5b2683 d77409b: theory/REFERENCES.md, theory/CONNECTED-RESEARCH.md,
  .github/scripts/research_contract.current-edition.json, records/runs/20261026-nlab-references/
  (RESULTS.md, brief.md, errata-applied.md, simulation-output.txt). Those files are unchanged from d77409b to HEAD 785490f.
not rechecked: the other files in that range (#33, #34, #36 work).
```

**Recheck verdict: pass with changes (2 open findings, 1 and 4, both held by the head).** Findings 2, 3, 6, 7 and 8 are resolved. Finding 5 is resolved in substance, with one deliberate leftover in each reading file. I found no new misquotation. I found two small new record notes, listed after the table.

| Finding | Status | What I checked |
|---|---|---|
| 1. Will's ok | **Open (head)** | Now stated as pending in RESULTS.md (header and "What this does not do") and in the contract's successor authority ("Will's ok pending (PLAN §7)"). It is honestly recorded but not yet given. |
| 2. Contract provenance | **Resolved** | A new top-level `bibliographySuccessor` block carries its own authority, the record path, the predecessor values (87e28b85…, 85, f39b8adb…, 83), the successor values (b9ee461c…, 101, 27a9d5ad…, 99) and a scope line. `check_research.mjs` ignores the extra key. `currentEdition.referencesSha256` = `successor.referencesSha256` = b9ee461ce26e…, and that equals my `shasum -a 256` of `git show d77409b:theory/REFERENCES.md`. |
| 3. Record matches commit | **Resolved** | RESULTS.md now records that the head set `citedCount` to 99 in 1ea4291 and that the parent was c999af6. The "still reads 83" text is marked superseded. The contract table shows 83 → 99. See new note (a) for a remaining base-commit detail in errata-applied.md. |
| 4. Theory-math count | **Open (head, tracker #37)** | RESULTS.md now says "at least ten" errors from 21b654b. That is the right wording; the underlying carrier and contract issue is untouched, as scoped. |
| 5. Labels and tracker numbers | **Resolved, one leftover each** | In entries 86-101, none of these remain: D2, D10, D15, D16, A6, Sec(p), ν, φ, (N), (L), (M⁺), "envelope evidence", "aggregation evidence", "heredity" or "tracker #10". The remaining labels are TC-020 with D4, D5, D8, D13 and D14. I checked that each plain-words gloss matches THEORY.md: D8 is "two cells may occupy one point", D13 "a cell with zero activation is present", D14 "a size or capacity of their own", D5 "supplied or computed" and D4 "what an agent is". "tracker #14" stays once in REFERENCES.md (the dated header line) and once in the companion paragraph. errata-applied.md records this as a deliberate choice. I would still swap both for a link to `records/runs/20261022-nlab-prior-art/RESULTS.md`, but it is advisory. |
| 6. Derived maths and "used for" | **Resolved** | Entry 88 now states only the page's definition, the convex-set sentence and the "with $y \in X$" slip. The heredity and containment statements are gone. Entries 86 and 87 label their mappings "a derivation in the nLab scan, checked by hand in its review, not formalized". Every "Used for" is now "Bears on". Entry 86's new "the remaining candidates satisfy it" sits inside that labelled mapping and matches #14 RESULTS §1.6 and §1.7 (all four candidates are union rules). |
| 7. Companion placement and scope | **Resolved** | The paragraph moved to §11, after the bullet list and before the closing bold paragraph. `git diff c999af6 d77409b -- theory/CONNECTED-RESEARCH.md` shows a single added line, so §7 is back to its earlier bytes. The scope is restored: "as they stood on 2026-10-22; the tent rule, the working default since W-031, was not scanned." There is still no adoption wording: "reconcile nothing and adopt nothing … the scan's mapping, not the page's claim". |
| 8. brief.md and header tension | **Resolved** | brief.md exists and cites tracker #35. The Reading limits sentence now names the nLab listing as the only addition. That is an edit to one pre-existing header sentence; in the theory diff from 1ea4291^, it is the only removed line in REFERENCES.md. Entries 1-85 are unchanged. |

**Reproduced.**
- **Simulation.** `simulate_bibliography_check.py --rev d77409b` gives FAIL with 9 errors: seven theory sections and two required concepts. There is no bibliography or citation error; bibliography 101 against 101, cited 99 against 99. The script is unchanged since 1ea4291.
- **URL hash.** It is unchanged (27a9d5ad…), so no URL line moved.
- **Math.** All 15 inline math expressions in entries 86-101 render with KaTeX 0.16.47, `strict: 'error'`, with no failures.

**Spot-check of reworded entries against pinned pages (no new misquotation found).**
- **87** (re-fetched rev 30: revision date and live date both 2024-06-02 06:03:57). "closed subsets are the downwards-closed subsets" is in § Definition, as the page's parenthetical. "Every Alexandroff space is obtained by equipping its specialization order with the Alexandroff topology" is verbatim, under § Properties › Alexandroff topological spaces.
- **89** (re-fetched rev 16: 2023-04-30 09:18:59 on both). The entry's "intuitively, the union of the segments connecting them when placed in general position" paraphrases the page's "Intuitively, $X \star Y$ is the union of all line segments connecting $X$ to $Y$ when these are placed in general position", which is under § Definition. "$X \star 1 = C X$" is verbatim under § Examples.
- **94** (source from my first pass; the pin is unchanged). The newly added "$p:X\to[0,1]$" is verbatim in § Definition › Finite distributions. "finitely-supported probability measures" is still present.
- **88** (source from my first pass). The new plain-words definition ("a set containing the straight segment from that point to each of its points") fairly renders the page's definition under the $y \in U$ reading. The entry keeps the slip note.

**New notes (low; not counted as findings).**
- **(a) Base commit in the errata record.** errata-applied.md says the changes are "uncommitted on top of 07963b8", and simulation-output.txt labels run B "HEAD 07963b8". They were committed as d77409b, whose parent is 2212968. Neither 74df656 nor 2212968 touches REFERENCES.md, the companion, THEORY.md or `.github/scripts/`, so the outputs still hold. A one-line note naming d77409b would close the same gap finding 3 closed.
- **(b) W-031 is not on main yet.** REFERENCES.md entry 86 and the companion paragraph now cite W-031, which is only on this branch (a3c8a32). If #35 is landed alone, for example by cherry-pick, that label points at nothing on main. Land it with or after a3c8a32.

**Not rechecked.**
- The node checker (still not runnable here) and checkLinks.
- Pages other than 87, 88, 89 and 94 for the reworded text. Entries 93, 95, 96 and 97-101 were reworded, but I did not re-fetch them; their quoted fragments match my first-pass fetch only where they are unchanged.
- Whether Will has since given his ok.

REVIEW (recheck): pass with changes (2 findings: 1 Will's ok pending, 4 theory math on tracker #37; both with the head)
