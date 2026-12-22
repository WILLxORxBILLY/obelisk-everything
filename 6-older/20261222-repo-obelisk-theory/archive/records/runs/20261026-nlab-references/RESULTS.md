# tracker #35: nLab prior-art references added to theory/REFERENCES.md (results)

```text
owner: skyfire    reviewer: starscream    lead: Obelisk head session    date: 2026-10-26
worktree: .claude/worktrees/obelisk-head-handover-a8d468, branch claude/obelisk-head-handover-a8d468.
  First pass committed by the head as 1ea4291 (parent c999af6; the first draft of this record said
  a3c8a32, which was the checkout at the start; neither c999af6 nor its parents since a3c8a32 touch
  theory/ or .github/). Review: review.md (starscream, pass with changes, 8 findings, commit e5b2683).
  Owner errata for findings 2, 3, 5, 6, 7 and 8: uncommitted on top of 07963b8; see errata-applied.md.
inputs: records/runs/20261022-nlab-prior-art/ (proposed-references.md, RESULTS.md, review.md,
  errata-applied.md, pages.jsonl), tracker #14
files written: theory/REFERENCES.md (entries 86-101; one dated Reading limits line; one amended
  Reading limits sentence), theory/CONNECTED-RESEARCH.md (one paragraph in §11),
  .github/scripts/research_contract.current-edition.json (currentEdition values; bibliographySuccessor
  block), this folder (brief.md, RESULTS.md, errata-applied.md, pages-checked.jsonl, check_quotes.py,
  simulate_bibliography_check.py, simulation-output.txt)
Will's ok: PENDING. PLAN §7 says theory/REFERENCES.md changes only with Will's ok; none is recorded
  in theory/APPROVALS.jsonl (review finding 1, the head's to resolve).
status: a listing step. No theory statement changes. Nothing is adopted, selected or reconciled by
  being listed.
```

## What was done

Sixteen entries, numbered 86 to 101, were appended to `theory/REFERENCES.md` after entry 85. These are all the entries proposed by the #14 scan in `proposed-references.md`. They use the file's existing format: an anchor, a `###` title line, the URL in angle brackets, and one **Passage and scope** paragraph. The title lines and URLs are as #14 proposed them, which are the pinned nLab revision URLs. Entries 1 to 85 are byte-for-byte unchanged, and the first 85 URL pairs still hash to the earlier current-edition value `f39b8adb…`.

The header changed in two places, both in Reading limits:
- **An amended sentence.** "No new literature search, universal proof, empirical validation, or simulation replay is claimed" now continues "; the only addition since is the nLab scan's prior-art listing of 2026-10-26 (entries 86–101)." This was asked for in follow-up 2 (review finding 8).
- **A dated line before "## Entries".** "2026-10-26: entries 86–101 were listed from the nLab scan (tracker #14) as prior art, each pinned to an nLab revision. No new literature claim is made beyond that scan, and listing them adopts nothing." This was asked for in follow-up 1.

The licence paragraph and the paragraph on what inclusion means are unchanged.

**How each entry reads now, after review findings 5 and 6.**
- **Opening clause.** "prior art from the nLab scan listed on 2026-10-26 (see Reading limits); retained for context, not reconciled into the theory and not adopted."
- **Marking.** The #14 marking follows: "Substantive source" or "Bibliographic route".
- **What the page says.** The page's content comes next, with locators.
- **What it bears on.** A "Bears on …" sentence says which open question the page bears on, in plain words. The labels THEORY.md itself uses (TC-020 with D4, D5, D8, D13 or D14) are kept.
- **Mappings.** Any mapping is labelled as the scan's, not the page's. Where a mapping is a derivation (86, 87), the entry says it was checked by hand in the scan's review and is not formalized.
- **Closing.** Each entry ends "A community wiki revision, not a peer-reviewed source".

No entry carries a tracker number, a label that no reading file defines, or "used for". `errata-applied.md` lists the changes finding by finding.

## Per-entry status, and what was left out

- **The status vocabulary.** The #14 results do not use the words "reconciled", "retained for context" or "rejected". They mark each proposed entry "substantive source" or "bibliographic route", and they mark each consulted page as bearing or not bearing. #14's status line reads: "prior art and vocabulary. Nothing here selects a drawing rule or answers D2, D4, D5, D8, D13 or D14."
- **All 16 are "retained for context".** None was reconciled into the theory. No theory statement or claim rests on them, and #14 integrated nothing. CONNECTED-RESEARCH.md §11 now cites them once each, but only as retained prior art that reconciles and adopts nothing. "Reconciled" would therefore overstate. This is my mapping of #14's status onto the brief's three words, stated here so it is not mistaken for #14's own wording. The #14 marking is carried as well.
- **Rejected: none listed.** REFERENCES.md lists no rejected sources and has no rejected status. The pages #14 consulted and judged "does not bear" were never proposed, and they are left out. They are: cone, conical space, closure operator, descent, local-global principle, colimit, commutative monoid, fuzzy set, symmetric algebra (the "symmetric product" redirect), support (the disambiguation page) and zero section. They stay recorded only in `records/runs/20261022-nlab-prior-art/pages.jsonl` and RESULTS.md.
- **Also left out, because #14 did not propose them.** Six pages that #14 judged as bearing were not proposed as references: convex cone (bears weakly), convex space, configuration space (the disambiguation page), subobject (bears weakly), Dirac measure and tau-additive measure. Listing any of them would be a new proposal, which is not this brief. They are noted so that the lead can decide.

## Check table

Note (2026-10-26, after review findings 5 and 6): the "What was corrected" column records the first pass's corrections against the #14 proposal. All 16 entries were then reworded, and `errata-applied.md` lists those changes. The source checks in this table still stand. After the rewording I re-ran the quote check on every quoted fragment in entries 86-101 against the Source text. There were 14 fragments, and 13 matched after stripping nLab link and bold markup. The 14th was "present with label 0" in entry 97, which is the scan's phrase, not the page's, so its quotation marks were removed.

Each entry was checked on 2026-10-26 against its source page. The steps were:

- **Revision URL.** I fetched the pinned revision URL (HTTP status and its "Revision on" line).
- **Live page.** I fetched the live page's "Last revised" line.
- **Cite view.** I fetched the Cite view (`/nlab/show/<page>/cite`), which names the revision to cite.
- **Source text.** I fetched the Source view (`/nlab/source/<page>`), which gives the page markdown.

The section headings used as locators and the quoted fragments in each entry were searched for in the Source text (`check_quotes.py`, after HTML-unescaping and whitespace normalization). All 16 revision URLs resolve. For each one, the revision date equals the live page's last-revised date, and the Cite view names the pinned revision. So on 2026-10-26 the pinned revision was still the current one. The pinned revision URL is the stable permalink the site provides, so it is the URL kept in each entry. Raw dates and times are in `pages-checked.jsonl`.

| # | Title (as listed) | URL | Checked | What was corrected |
|---|---|---|---|---|
| 86 | nLab, Moore closure, revision 21 (2025-06-24) | https://ncatlab.org/nlab/revision/Moore+closure/21 | yes; rev and live 2025-06-24 06:25:34; Cite names rev 21 | "preserving binary unions" (not the page's words) replaced by the page's condition $Cl(\empty) = \empty$ and $Cl(A \cup B) = Cl(A) \cup Cl(B)$. The review F3 wording added ("D16 dropped the hull because it counts the bridge…"). The $Cl(\empty) = K$ mismatch (review A2, RESULTS §1.6) and the A7 scope clause added. |
| 87 | nLab, specialization topology (Alexandroff space), revision 30 (2024-06-02) | https://ncatlab.org/nlab/revision/specialization+topology/30 | yes; 2024-06-02 06:03:57; rev 30 | Locator made exact: "Alexandroff topological spaces" is a subsection of § Properties. Review A2 caveat added ("Alexandroff-type closures relative to K, not Alexandroff closures in the page's sense"). A7 scope clause added. |
| 88 | nLab, star domain, revision 7 (2025-08-13) | https://ncatlab.org/nlab/revision/star+domain/7 | yes; 2025-08-13 12:56:37; rev 7 | F1 correction (already applied in #14) carried. Quote and "$y \in X$" confirmed in § Definition. Added "it is not shown to be necessary" (RESULTS §1.2) and the A7 scope clause. |
| 89 | nLab, join of topological spaces, revision 16 (2023-04-30) | https://ncatlab.org/nlab/revision/join+of+topological+spaces/16 | yes; 2023-04-30 09:18:59; rev 16 | Formula set as the page has it, "$X \star 1 = C X$" (was "CX"). Review A1 general-position caveat made explicit. A7 scope clause added. |
| 90 | nLab, convex set (redirect target of convex hull), revision 10 (2025-07-01) | https://ncatlab.org/nlab/revision/convex+set/10 | yes; 2025-07-01 09:09:27; rev 10 | None (quote confirmed in § Related notions). |
| 91 | nLab, sheaf, revision 81 (2025-01-10) | https://ncatlab.org/nlab/revision/sheaf/81 | yes; 2025-01-10 05:25:06; rev 81 | The Johnstone citation follows the Remark but is for the componentwise definition ("In this form the definition appears for instance in (Johnstone, def. C2.1.2)"), not for the Remark on separated presheaves. Entry reworded to say so. |
| 92 | nLab, separated presheaf, revision 23 (2025-10-08) | https://ncatlab.org/nlab/revision/separated+presheaf/23 | yes; 2025-10-08 21:39:44; rev 23 | "uniqueness half" changed to the page's "uniqueness part". |
| 93 | nLab, intensive or extensive quantity, revision 15 (2020-03-04) | https://ncatlab.org/nlab/revision/intensive+or+extensive+quantity/15 | yes; 2020-03-04 20:15:27; rev 15 | F2 correction (already applied in #14) carried. Quotes confirmed. Review A5's "$[X,R]_{\mathbf{H}}$" form confirmed present on the page; it bears on #14 RESULTS §3.1, not on this entry. |
| 94 | nLab, distribution monad, revision 5 (2020-05-17) | https://ncatlab.org/nlab/revision/distribution+monad/5 | yes; 2020-05-17 00:32:33; rev 5 | Review A5 carried fully. The page's own term "finitely-supported probability measures" (§ Definition, Finite distributions; source "finitely-[[support\|supported]] probability measures") is now cited, and the zero-weight point is labelled as this project's inference from it. Locators narrowed to the subsections Finite distributions and Monad structure. |
| 95 | nLab, algebra over a monad, revision 22 (2025-06-25) | https://ncatlab.org/nlab/revision/algebra+over+a+monad/22 | yes; 2025-06-25 00:12:02; rev 22 | Locator narrowed to § Definition, Algebras. Page's "multiplication square" added beside "algebra square". Added "The monad laws do not single out linear averaging" (#14 RESULTS §3.2, F2). |
| 96 | nLab, stuff, structure, property, revision 58 (2024-02-01) | https://ncatlab.org/nlab/revision/stuff%2C+structure%2C+property/58 | yes; 2024-02-01 01:08:27; rev 58 | Review A3 confirmed on the pinned revision: § Definitions has "$F$ **forgets nothing** if it is an [[equivalence of categories]]". #14's errata had flagged that wording as not re-read. The term is now cited in the entry, and the computed/supplied framing is labelled this project's. |
| 97 | nLab, configuration space of points, revision 163 (2026-08-31) | https://ncatlab.org/nlab/revision/configuration+space+of+points/163 | yes; 2026-08-31 05:19:11; rev 163 | Locators made exact: the two named parts are subsections of § Definition. The quoted phrase is now quoted exactly ("regards points with vanishing label as absent"). Review A4 caveat added: the vanishing-label construction is on pairwise-distinct points. |
| 98 | nLab, Ran space, revision 17 (2020-07-27) | https://ncatlab.org/nlab/revision/Ran+space/17 | yes; 2020-07-27 15:25:18; rev 17 | § Constructions holds only "Algebraic case: Ran Prestack" (a derived-prestack colimit over nonempty finite sets and surjective maps). The locator now says so. Review A4 added: "a home for that reading, not a vindication", empty configuration excluded, multiset reading equally standard. |
| 99 | nLab, multiset, revision 41 (2025-07-04) | https://ncatlab.org/nlab/revision/multiset/41 | yes; 2025-07-04 19:13:03; rev 41 (first fetch timed out, retry succeeded) | Heading corrected to "§ Operations on multisets". Paraphrase "no analogue for sets" replaced by the page's "has no analogue for ordinary sets". "Weights beyond cardinals" labelled this project's step (#14 §5.3). |
| 100 | nLab, support of a function, revision 2 (2022-10-17) | https://ncatlab.org/nlab/revision/support+of+a+function/2 | yes; 2022-10-17 16:52:47; rev 2 | Locators made exact ("In set theory" and "In topology" are subsections of § Definition). Added "The page does not say which of the two presence should range over" (#14 §6.1). |
| 101 | nLab, mereology, revision 7 (2020-09-29) | https://ncatlab.org/nlab/revision/mereology/7 | yes; 2020-09-29 15:13:26; rev 7 | The reference list was incomplete. The page also lists Kuratowski 1922, Lawvere 1986 and 1991, and Lesniewski 1929, now included as "among them …". Confirmed that the page has no Definition section. |

**F1-F4 and A1-A8 (from #14's review).**
- **F1.** It was carried into entry 88 in the first pass. Review finding 6 then removed the derived drawing-rule facts from entry 88. The entry now states only what the page says, and says that how it bears is the scan's analysis.
- **F2.** It is carried in entry 93, in plain words: how cells are weighted, plus a rescaling of the degree or an additivity assumption, or else unweighted rules such as max and min.
- **F3.** It is carried in entry 86, in plain words: the hull is dropped as a candidate because it counts the space between two cells on opposite sides.
- **F4.** It concerns #14 RESULTS.md wording only.
- **A1, A2, A4 and A7.** These are carried in 89, 86/87, 97/98 and 86-89. A7, the 2026-10-22 limit with the tent not scanned, is also in the companion paragraph.
- **A3 and A5.** These are confirmed against the pinned pages (96 and 94).
- **A6.** It concerns pages.jsonl only.

**Brief's "WebFetch the nLab page".** I ran WebFetch on one page, star domain revision 7. It returned the correct "Revision on August 13, 2025 at 12:56:37" line, but it gave a paraphrase of the Definition, not the text. The #14 run found the same. The checks above therefore used curl on the Revision, Show, Cite and Source views, as #14 did. WebFetch was not run on the other 15 pages.

## Bibliography side: companion, contract, simulation (current as of the review errata)

The node checker `check_research.mjs` was **not run**. `.github/scripts/node_modules` is absent, and installing it is out of scope. Every result below comes from `simulate_bibliography_check.py`, a Python re-implementation, not from the checker.

**Companion citation.** `theory/CONNECTED-RESEARCH.md` has one paragraph, placed in §11, "Scope retained without inventing more accepted lineages". It sits after the bullet list and before the closing bold paragraph.
- **How it got there.** It was first placed at the end of §7, in commit 1ea4291. Review finding 7 had it moved to §11 as one block, so §7 is now byte-for-byte as it was at c999af6.
- **What it says.** It names each of 86-101 once, as a link to `REFERENCES.md#source-N`. It mentions "tracker #14" once. It says that the sources are retained for context and reconcile and adopt nothing, and that each correspondence is the scan's mapping, not the page's claim.
- **The scope limit (finding 7).** It restores the scan's limit: the candidate drawing rules as they stood on 2026-10-22, with the tent rule, the working default since W-031, not scanned.
- **What it does not touch.** It adds no heading and changes no other sentence.

**Contract.** `.github/scripts/research_contract.current-edition.json` has two changes.

`currentEdition`, as it now stands:

| Field | 85-entry edition (before #35) | After 1ea4291 (committed) | Now (with errata) |
|---|---|---|---|
| referencesSha256 | 87e28b854fcf242c53af71f67598dcca2abb93b53c551de6079ec9a3f80220c0 | ccd473e3f967d853aecf2d2932197491d37195c80aa86789b9a6503f3ecc1409 | b9ee461ce26ec28fa0e42a7f3a5c6d15ed6d941b4cdde33bd081f3571db63e34 |
| bibliographyCount | 85 | 101 | 101 |
| bibliographyUrlsSha256 | f39b8adbe4aef3245d88819299e4b0d5fe3a38ca2998e71adb7eb66706caeff8 | 27a9d5adf8ae46d25800ad1271c34df41027c1719712d04092cdf6e1f7237612 | 27a9d5adf8ae46d25800ad1271c34df41027c1719712d04092cdf6e1f7237612 (no URL line changed) |
| citedCount | 83 | 99 (set by the head in 1ea4291) | 99 |

- **citedCount.** The first draft of this record said `citedCount` "still reads 83" and was "for the head to approve". That is superseded. The head set it to 99 in 1ea4291 (review finding 3).
- **The successor block (finding 2).** A new top-level `bibliographySuccessor` block follows the shape of the file's existing successor blocks: an authority, a path, and predecessor and target values. It holds:
  - authority "Will's ok pending (PLAN §7); tracker #35. Bibliography listing only, no adoption, no theory statement or equation change.";
  - path `theory/REFERENCES.md`;
  - record `records/runs/20261026-nlab-references/RESULTS.md`;
  - `predecessor`: the 85-entry values in the first column above;
  - `successor`: the values in the last column;
  - a `scope` sentence.
- **Checker effect.** The checker reads `currentEdition`, `proofStatusCorrection` and `theoryClarification` only, so the new block changes nothing it checks.
- **Validity.** These hashes hold only if `theory/REFERENCES.md` is committed byte-for-byte as left.

**Simulation.** It was rerun on the current tree, and `simulation-output.txt` was replaced. The runs were:

```text
run A, working tree (errata on top of HEAD e91d0af):
  FAIL with 9 errors: Theory section changed (sections 1, 3, 4, 5, 8, 10, 11);
  Missing scoped content "attractor-based cluster of content" and
  "mean need not be an admissible expression position".
  Bibliography: 101 entries, contract 101; references hash, ID sequence, URL hash, frozen set: pass.
  Citation: 99 cited, contract 99: pass. Privacy markers: none.
run B, HEAD e91d0af (the committed 1ea4291 state): the same 9 errors; no bibliography, citation
  or privacy error.
run C, 21b654b^ (control, before the TC-020 carrier edits): PASS on all simulated parts.
```

**What this means.**
- **The bibliography and citation part passes** in simulation, both for the committed state and with the errata.
- **The whole checker would still fail.** It would report **at least ten** errors: the nine simulated above, plus "Original theory mathematics changed", which the simulation cannot see (review finding 4, now on tracker #37). All ten come from 21b654b ("Carriers: apply TC-020 cell rulings to the theory text"), not from tracker #35. `checkLinks` was not run either.
- **Math.** The 15 inline math expressions in entries 86-101 rendered with an already-installed KaTeX 0.16.47 (strict), with 0 failures; nothing was installed. The lockfile pins 0.19.0, which was not tested. The companion paragraph has no math.

## What this does not do, and what was not covered

- **No theory statement changes.** The edits touch no theory statement, claim, approval, CURRENT-POSITION or Lean file. CONNECTED-RESEARCH.md gains one citing paragraph and nothing else. Listing a source establishes no agreement with it and adopts nothing. The file header's own sentence, "Inclusion does not establish agreement with the full work", applies, and was not edited.
- **The header.** The Reading limits sentence "No new literature search … is claimed" now names the nLab listing of 2026-10-26 as the only addition since, and a dated line beneath the section records the listing. The licence paragraph and the paragraph on what inclusion means are unchanged.
- **Not re-read in full.** I did not re-read the pages in full or re-derive #14's mappings, such as the F1 geometry. The check is limited to URL, revision, date, Cite view, locator headings and the quoted fragments in the entries.
- **No other sources.** Nothing outside the 16 pinned nLab pages was opened. The references the pages cite (Johnstone, Lawvere, Baez and others, Lurie, the mereology list) were not followed.
- **Will's ok.** It is pending. Per PLAN §7, `theory/REFERENCES.md` changes only with Will's ok. Nothing here records it, and the contract's successor authority says "pending" (review finding 1, the head's).
- **Not checked.** I did not check whether the six bearing-but-unproposed pages, or the pages #14 did not cover, should be listed.
- **Other changes in the worktree.** It also has uncommitted changes from other work (package/, viewer, other run folders). Those are not part of tracker #35.
