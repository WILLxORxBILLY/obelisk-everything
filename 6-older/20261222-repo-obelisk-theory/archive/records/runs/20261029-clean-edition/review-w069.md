# Review: TC-029 made organization-only on W-069 (tracker #106)

Reviewer: starscream. Reviewed commit: `3654815` (tip of `claude/obelisk-head-handover-a8d468`), compared with `1f442b3` (HEAD~1) and with the pre-TC-029 carrier `1b25041:theory/CURRENT-POSITION.md`. Read-only; nothing committed.

## Verdict: pass with changes (4 findings + 1 nit)

**Answer to the question that matters.** After this step, no claim of the old carrier is gone. My own pass found 69 old sentences that are not word for word in the new current text. I judged each one: 4 are restored word for word after a marker; the other 65 are superseded framing or dated notes, or are restated in the same terms elsewhere. **No claim was lost.** The text also has three new sentences, for W-038, W-050 and W-052. Will authorised them in W-067 ("one-line statements added for the rulings in no carrier"), and the W-038 one is a condition on readings (W-069-note says so correctly). One wording change is more than a relabel: the marker on the two outside-link sentences (finding 2). It matches RULES.md E3, though, so the theory of record already says it.

The one sentence held for Will rests on a false premise (finding 1). The text is fine as it stands, but the question and its record must be corrected before this goes to Will.

## Reruns (all match the record)

- `python3 -I records/runs/20261029-clean-edition/check_no_new_content.py . <1b25041 carrier>`: PASS, and the output is byte-identical to `outputs/50-no-new-content-w069.txt`.
- `claims_register.py check --statements`: 56 differences (0 statement, 0 status, 1 approval, 18 gone, 10 added, 27 refused). The differences sha256 is `8b8ba0e4…`, which equals the pin in `check_all.py`. The register `3d7386ab…` is unchanged.
- `--citations`: PASS.
- Check-script suite (`PYTHONPATH=package/src ~/.venvs/obelisk/bin/python -B -m pytest .github/scripts -q -p no:cacheprovider`): 21 failed / 114 passed. The failing names are identical to `outputs/01-failing-before.txt`.
- `apply_clean_edition.py` on `git archive 1b25041 theory` (scratch copy): both theory files come out byte-identical to the commit. The carrier sha256 is `c479ac52…`, as RESULTS says.
- The builder was not run.

## Findings, by severity

### 1. (Medium; must change before Will sees it.) The question held for Will rests on a false statement. The dropped sentence's second half was covered.

MATH-CHANGES-HELD.md, "For the record", says: "line 31 is about states and does not mention agents." The TC-029 change record, item 2, says the same: "nothing else says the definition is silent on whether agents persist; line 31 … does not mention agents". That is wrong. Line 31 says, in the old carrier and in the new one alike: "Agents, L1 and L2 are not part of a configuration. **Whether agents persist across moments is empirical.** [S47; S54]"

So the first edition's history entry was right after all. Line 31 kept the persistence question open, and the W-050 sentence at line 275 kept "how cells move" open. Dropping line 35's last sentence lost no claim. Line 31 is, if anything, the stronger statement: it calls persistence an empirical matter.

As written, MATH-CHANGES-HELD tells Will that without the sentence "nothing in the text would say that this is not part of the definition". He would be ruling on a premise that is not true.

**Fix.** Keep the restored sentence. It is word for word and harmless. Reclassify it as wording only (covered by line 31 and line 275) and withdraw question 1. Alternatively, reword the question so it quotes line 31's sentence and asks only whether the duplicate should stay. Then correct these to match:

- MATH-CHANGES-HELD.md: the opening "One sentence was of the second kind", §1, and "For the record".
- WILL-TABLE.md: section (e) and row 5.
- TC-029: item 2.
- RESULTS.md: §2, where the text says "the only statement that…".
- The history entry for line 35, which says "it limits what the definition says, so under W-069 it stays".

### 2. (Low to medium.) The marker on line 100 says more than the old current text, though no more than RULES.md.

The old carrier did not mark the two outside-link sentences ("…corresponding necessary event conditions." and "Strict opposite changes … mixed window.") as inapplicable to cells. It said only that they "fail as claims under the hull and shadow rules".

The new marker, "Fixed-ray encoding, inapplicable to cells (TC-020):", makes them inapplicable to cells under every drawing. That includes the four still in play (W-040), for which the old current text was silent. The manifest takes the marker's words from line 97, which is the other bullet.

The broader reading is supported by the theory of record. RULES.md E3 says "'dominance-respecting' is in the fixed-height sense (`DomResp`, `RayDom`)", and marks T27 and T28 "**Inapplicable to cells (TC-020)**". So no claim is new to the theory. It is still a change to this carrier's claim, though, and W-069's binding says "no claim added or withdrawn".

**Fix.** Cite RULES.md E3 (T27, T28) as the marker's source in `manifest.json` (`why`), in TC-029 item 1 and in MATH-CHANGES-HELD's "What changed" section, and tell Will in one plain sentence. If that is not wanted, use the narrower lead-in "Fixed-ray encoding (TC-020):" for these two sentences.

### 3. (Low.) The "marked" check proves where the marker's words came from, not that the marker adds no claim.

Adversarial test, on a scratch copy with the manifest edited to match: I replaced the line-100 lead-in with "The Lean theorems stand for cells (TC-020):". That reverses its meaning, yet every word occurs in old line 97. `check_no_new_content.py` still **PASSES**.

The actual four markers are acceptable by my hand reading (subject to finding 2). The script's PASS is not evidence for the claim "the marker adds no claim".

**Fix.** Say this in RESULTS next to the planted-fault row. Optionally, pin the exact marker strings in the check.

### 4. (Low.) The records are stale about the snapshot re-pin.

The commit applies `pins_candidate_w069.py`: `check_all.py` and `test_claims_register.py` are changed, and the suite gives 21/114 in the worktree. But:

- RESULTS.md says "Candidate for the head, not applied" and reports the worktree suite as 26/109.
- TC-029 item 4 says "The snapshot re-pin is a candidate".

**Fix.** Add a head addendum: applied in `3654815`, worktree suite 21/114, the same 21.

### Nit

- Line 77 says "except where a **bullet** is marked inapplicable to cells", but the two line-100 markers sit in a paragraph, not a bullet.
- "fixed content rays" is now defined only in the history file ("Content fixes the ray …", old line 61). A pointer to the history entry would help a reader.

Neither changes a claim.

## Independent pass: the 65 non-restored sentences

The 4 restored sentences are treated above, under the marker checks. For the other 65 I give the old line, what went, and why the claim survives or was already superseded in the old text.

- **5, 7.** Framing about notes, and two links. Organizational.
- **23.** "Expression is the fundamental unit…", three sentences plus [C03]. The old text already marked them superseded ("The preceding paragraph is superseded", W-018).
- **25.** The expression sentences (already marked superseded) and the note framing. The cell sentence is kept at new line 25.
- **27.** "expressions may sit…" becomes "cells may sit…". The old text said "for cells the same holds". Same claim.
- **31.** The parenthesis "expressions before TC-020" is history only.
- **35.**
  - The old definition: superseded by W-054.
  - "Its reference configuration is an attractor": kept, with "the cells it moves" as in the old W-054 note, and the note said "keeps its form".
  - "not one cell and not a cluster": kept.
  - The D4 "Unsure" and "Not revised, not retired" sentences: superseded by W-054.
  - The answered-note sentences: restated at 35.
- **37.**
  - "The theory names no smallest unit of content.": already marked reversed (W-018).
  - The D4 notes: superseded.
  - "The first sentence stands as S48's words": the first sentence is kept.
  - The containment sentence: kept with "(W-054)".
- **49.** "expression's" becomes "cell's", and "the same two readings hold" is implicit. Same claim.
- **59 and 61.**
  - "Content fixes the ray…" and "its expressions differ only in departure": already marked superseded (W-017/W-025). They are the premise of the older encoding.
  - "falls strictly with departure" is the same as the kept "greater departure is lower".
  - "Content is compatible…" becomes "A cell is compatible…", as the old note said.
- **69.** The reopened-containment note is restated: "is not settled", with the same quote, the history of approvals and the Lean remark.
- **77.** Only the date framing was removed.
- **95, 98.** Note markers only; the italics were dropped.
- **96.**
  - The reason "a cell has one position per moment": the claim survives at line 25 ("one point per moment at which it is present").
- **97.**
  - The note is restated with the same content.
- **100.**
  - "The hull and shadow rules remain candidates.": already contradicted in the old text by W-028 (hull dropped).
  - "the field is recorded in TC-020": a pointer.
  - The cell note: kept, minus its date.
- **102.** "content identity" becomes "cell identity". The old parenthesis said the same for cells.
- **108 and 110.**
  - The S24 bold: already marked superseded.
  - "S28 item 3's measurement clause stands": the clause itself is kept at new line 116.
- **120.**
  - The D5 "Unsure" and "Until ruled…": superseded by W-055.
  - "never computes it, from cells, agents or anything else": the kept "never computes it" has no exception.
  - The two following sentences moved to line 273.
- **122.**
  - The parentheticals about the agent's referent: superseded by W-054.
  - "L2 is still never computed from agents": kept in the first sentence of 122.
- **271.**
  - The open list: the answered items move to a sentence saying they are answered.
  - "the sector rule is a third candidate…, not a selection": covered by "The candidates are … Nothing is chosen among the four".
  - "a test on real motion is to decide" and "a test … could choose only among three": decision procedure, not mathematics. W-031's own binding says "no theory carrier changes", and W-051 ("Favored only") supersedes it.
  - The TC-026 and TC-027 framing sentences: organizational.
- **275.** "(Containment of every cell is reopened, W-029.)" becomes "Containment of every cell is not settled (W-029)." Same claim.

**Restored results, word for word.**

- The four restored sentences equal old lines 96, 97 and 100 word for word, after their markers. I checked with the script and by eye.
- Old line 97's second half ("with height and azimuth free this is not a complete route list; …") is restated with a comma and colon, and its content is unchanged.

**Plain-words check of MATH-CHANGES-HELD (CLAUDE.md rule 4).**

- The bold question and "The picture" use plain words. They use the cone, cells, "target pattern" (from the reading Will chose) and "pushed away". Neither has a repository label.
- Labels (TC-026, W-054, W-050, "line 35") appear only in "For the record" asides, which is the established pattern.
- The question's content is wrong (finding 1), not its wording.

## Not checked

- I did not read the tracker. The brief names tracker #106.
- Lean was not built: no Lean file changed. `package/tests` and `check_all.py` were not run.
- The research checker (`outputs/56`) was not rerun.
- I did not re-review the first edition's 30 rewrites beyond the claim-identity question. My earlier `review.md` covers them.
- I did not judge whether RULES.md E3's "inapplicable to cells" is itself correct for the drawings still in play.
