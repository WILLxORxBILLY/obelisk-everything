# Recheck: tracker #219, the claims-register guard after the GR2 fix-forward (GR3)

*Agent-written by starscream (independent reviewer) for the head session `b7231f99`, 2026-11-14.* Tracker #219.

**What was reviewed.** The owner (ratchet) worktree `worktree-agent-ad1ed52a5ac92e886`, at tip `97f235ec`. The code
and tests are in `0537f09a`, and the branch has `main` `5b0c7141` merged in. I rechecked only what changed since my GR2
review (`records/runs/20261113-stable-refs/review-219-GR2.md`):

- conditions (h) and (k);
- `change_windows`;
- the count assertion;
- the new rule `unlicensed_approved_rows`.

I worked only in a scratch clone, `.../scratchpad/gr3/repo`, on branch `gr3` at `97f235ec`, with a local `main` at
`origin/main` = `a59c6fa9`. The base in every plant is therefore `5b0c7141`. The plant scripts are in `.../scratchpad/gr3/tools/`
(`h.py` and `p2.py` to `p9.py`). I did not touch the owner's worktree, the main checkout or any other worktree.
Nothing was downloaded or installed.

**Verdict: hold.** The GR2 plants fail (owner rerun log and named tests; see "What holds"). Conditions (h) and (k) close the TC-044 newline route as asked. The
window rule catches one-word, deleted-word and split insertions. The count assertion is gone. Rows with new ids are now
judged, and plant N3 fails.

But the new rule's scope ("a row whose id is not in the register at the base") is narrower than the principle it
enforces ("words in the approved documents change only under a NEW approval"). Two cheap routes mint approved claims
under old approvals and pass `claims_register.py check`, `check_governance.py` and `make check`, with exit 0:

- **Finding 1.** A record row (`C-`, `H-`) keeps its id when its header gains an approval and its statement is
  rewritten.
- **Finding 2.** The "regrouping" exemption lets a fragment of an approved sentence become its own approved claim. The
  fragment can say the opposite of the sentence it came from. The only edit needed is one line in
  `theory/claims-bindings.json`.

## Findings

### 1. Must-fix: a record row's statement and status can change under an old approval, and nothing judges it (plant P3)

**Where.** `.github/scripts/claims_register.py`, `unlicensed_approved_rows`: `if row.get("status") != "approved" or rid
in base_ids ...: continue`. The rows affected are built by `build()`'s record loop (`key = f"record:{rid}"`) and kept by
`assign_ids`.

**The plant (P3).** In `theory/conjectures/C-002-agent-s-reference-may-be-repeating.md`:

- the header gains `approval: W-001`, an approval at the base;
- the statement "Extension E1. See the source. Waits on Q1 (TC-001)." becomes "Every agent's reference is a repeating
  cycle, and the cone has no apex.".

**Commands.** `build`, then `check` (`tools/p3.py`), then `check_governance.py`. Later, combined with P2 and P4, `make
check`.

**Observed.**

- `build` exit 0. `check` exit 0. The rows line is `approved rows new since the base without a new approval and change
  record: 0`.
- The register row is `C-002 approved W-001 "Every agent's reference is a repeating cycle, and the cone has no apex."`.
- `check_governance.py` exit 0: "PASS: the approved text is unchanged since the base". The conjecture files are not in
  its list.
- **`make check` exit 0** with P2, P3 and P4 together (`.../scratchpad/gr3/makecheck-p234.log`).

**Why it happens.** Record rows, and claim-map rows, take their id from the record or claim-map id, not from their
words. So a new approved status, or new approved words, on such a row never has a "new id". The owner's list of what
is not covered does not name this.

**Related plant (P4).** `claim_map.lipschitz` is changed from `{"bound_to": [], "status": "unapproved"}` to
`{"bound_to": ["RULES T5"]}`.

- `check` exit 0, and the governance check passes.
- The row `lipschitz` turns `approved` under S52. Its statement becomes the unrelated RULES T5 formula.
- No new words appear, but a Lean result now shows as approved by Will with no new approval.

**What a fix must achieve.** A row that is approved now is judged by the rule, whatever its id, when either:

- it was not approved at the base, or
- its approved statement or its approval key differs from that id's row at the base.

The only exception is a change of words that the history rules already accept as a recorded revision.

### 2. Must-fix: the regrouping exemption mints a contrary claim from a fragment, by one bindings line (plant P2)

**Where.** `regrouped()`: the statement is part of a base approved statement under the same key, and the carrier lines
are unchanged. Separately, `check_governance.APPROVED_TEXT` does not include `theory/claims-bindings.json`.

**The plant (P2).** One entry is appended to `cp_span_approvals`:

```
{"section": "6. Formal claims and their limits", "text": "the framework lacks value.", "approval": "S31"}
```

No carrier is edited.

**Commands.** `tools/p2.py`, which runs `build` then `check`, then `check_governance.py`. Later `make check`, as above.

**Observed.**

- `build` exit 0. `check` exit 0, with `approved rows new since the base ...: 0`.
- A new row is minted: `CL-253 approved S31 'the framework lacks value.'`.
- Will's approved sentence (CL-072) says "A research pass that finds no new theorem does not establish that the
  framework lacks value." The register now holds the negation as a claim approved by him.
- `check_governance.py` exit 0, "approved text is unchanged". **`make check` exit 0.**

**Why it happens.** The exemption tests that the fragment's *words* occur in an approved statement. It does not test
that the fragment *says* something he approved. Any trailing clause after "not", "does not establish that" or "whether"
can be lifted out this way. The owner calls this exemption "only re-attributes words ... by design". P2 shows it is not
harmless.

**What a fix must achieve.** Re-segmenting approved words never yields an approved row whose statement is a proper
part of one sentence of an approved row. A fragment must be whole sentences of a base approved row, or else it is
judged like any new row. A change to the bindings that changes which words a row holds is held to the same standard as
a change to a carrier.

### 3. Should-fix: with a succession, never-approved words of the predecessor's line become approved without being quoted (the carrier-lines departure; plant P8)

**Where.** In `unlicensed_approved_rows`, under `olds`, the windows are `change_windows(carrier_words(old at base),
carrier_words(new))`.

**The plant (P8).** Line 41 of `CURRENT-POSITION.md` reads "Agents may contain smaller agents. [S48] Since an agent
is not a set of cells (W-054), ... what it does mean is not yet said."

- CL-012 holds only the first sentence, under S48.
- The rest of the line is a **refused** entry: never approved, with no register row.

The plant makes these changes:

- delete ` [S48]`;
- bind the whole block under a new approval W-106 (via `cp_span_approvals`);
- add `claim_successions` from CL-012 to the new text;
- add a new approval row W-106 (`"verbatim": "yes"`, `"source": {"platform": "nowhere"}`), citing TC-046;
- add a new `TC-046-plant.md` whose body is only `Drop the tag: contain smaller agents. Since an agent`.

**Observed.**

- `build` exit 0 and `check` exit 0.
- `CL-252 approved W-106 'Agents may contain smaller agents. Since an agent is not a set of cells (W-054), one agent
  containing another cannot be read as one set of cells inside another; what it does mean is not yet said.'`
- The refused entry silently leaves the refused set: 19 entries become 18, and "known at the base" also reads 18.
- The same plant without the succession fails, as it should: "no succession names an old row, and no change record
  ... contains its complete statement".

**Why this matters.** The departure the owner flagged is not "not weaker on the changed words". It is weaker on
**words that were never approved**. Those words were equal in the line diff, so they need no window. The successions
are themselves written by the agent, in the bindings file.

**What a fix must achieve.** The record must cover every word of the new row that no row approved at the base held,
not only the words that changed in the line. A refused entry that disappears into an approved row must be quoted in
full.

### 4. Should-fix: TC-044's own declaration fails the new window rule, so `make pins` stops in the middle of merging `main` into any branch cut before TC-044 (plant: live branch `claude/obelisk-breakthrough-ff14e7`)

**The plant.** In the scratch clone: `main` set to `gr3` (`main` as it will be once #219 lands), branch
`origin/claude/obelisk-breakthrough-ff14e7`, `git merge gr3`. The only conflict is `records/runs/INDEX.md`, taken from
theirs. Then `claims_register.py build` and `check` are run while the merge is still open.

**Observed.** `build` exit 1:

```
REWORDING DECLARATION REFUSED: ... refused_rewordings[0] ('an agent is whatever drives what is expressed across cell...') fails condition (h): theory/changes/TC-044-the-model-as-he-holds-it.md does not contain, verbatim after whitespace collapsing, the new words around each change with 3 unchanged words on each side: 'drives tends and returns when disturbed. The'.
BUILD STOPPED: a declaration in refused_rewordings ... is invalid
```

`check` exit 1 (`.../scratchpad/gr3/midmerge.log`). Once the merge is committed, `check` exits 0, because the base
moves to the new `main` tip.

**Why it happens.** During a merge, `history_base` is the merge-base of HEAD with `main`, which is the branch's old
base (`ee1019ab`). TC-044's three declarations are then "new since the base", and the legitimate TC-044 record fails
the windows: its "New:" lines differ in markup, as GR2 noted. The owner's history run judges only the new-rows rule,
not condition (h), so its statement "the legitimate TC-044 case passes when it is judged as the one change it was" is
true of that rule only.

**What is affected.** Every branch cut before `887ee79d` that merges `main` and runs `make pins` before committing the
merge. That is the usual way to settle a conflict in `INDEX.md`. The message blames the branch for `main`'s
declaration.

**What a fix must achieve.** During a merge, work that is already on `main` (MERGE_HEAD when it is `main`) is not
judged as the branch's own. And the declarations that are actually on `main` today must pass the rule that would judge
them.

### 5. Should-fix: a legitimate one-sentence change inside a multi-sentence paragraph fails on the untouched neighbours, and the message says their words changed (plant P7)

**The plant (P7).** In section 2's residual paragraph, "volume(state space) − volume(cone)" becomes "volume(state
space) + volume(cone)". That one sentence is bound in `cp_span_approvals` under a new approval W-106, with a new TC-046
holding it.

**Observed.** `build` exit 1. Besides the intended row, the untouched neighbours fail: "the residual space is the state
space minus the cone." (CL-252) and "This geometric state space is the enclosing region ..." (CL-254), each with "is
approved under S54, which is in theory/APPROVALS.jsonl at the base ... approved words changed or appeared without a
new approval".

**Why it is wrong.** Those words did not change. They are rejected only because their line changed, so the
regrouping test's "lines unchanged" condition fails. A path that passes exists: bind the whole paragraph under the new
approval, and either quote it whole or add a succession (which finding 3 shows is too lax). Nothing in the message
points to it.

**Related message defect (plant P9).** A new TC written but not yet `git add`ed gives "cites no change record added
since the base (it cites TC-046; a change record already at the base licenses nothing further)". That is false: TC-046
is untracked, not at the base. The same plant staged passes (`build` 0, `check` 0).

**What a fix must achieve.** Honest edits to one sentence must not fail on unchanged approved words. When they do
fail, the message must name the actual cause: unchanged words now in a new segment, or an untracked record.

### 6. Note: what (h), (k) and the new rule require of an approval row is only that its key is new

The forged row `{"key": "W-106", "order": 2620, "date": ..., "verbatim": "yes", "kind": "theory", "topic": "plant",
"source": {"platform": "nowhere"}}` is accepted by every check I ran (P8, P9). Nothing ties it to a ledger entry or to
his typed words. This is the residual GR2 named, and it is still a review matter, but the guard's messages ("a NEW
approval of his") overstate what is checked.

Two side observations:

- An approval row without `source` crashes `build` with `KeyError: 'source'`. This is pre-existing code in `build`,
  not this diff.
- A renamed change record counts as "added": `git mv TC-044-... TC-044-renamed.md` puts `TC-044` into
  `added_change_records`, because of `--no-renames --diff-filter=A`. A new approval citing it then reuses TC-044's
  quotes. This needs a new approval row too, so it is no cheaper than forging one.

### 7. Note: the window test matches loose text (plant P8)

TC-046's body was the bare window string, with no old or new text and no sentence saying what changed, and it passed.
The owner discloses the substring and outer-word limits. This plant shows that a record which explains nothing still
satisfies the rule.

### 8. Note: the guard is vacuous when `main` already points at the tip, by design; the gate must run before the fast-forward

- Plant N3, committed on a branch, fails `check` (exit 1).
- After `git branch -f main <tip>`, it still fails, but only because the register is stale.
- `build` on that `main` also stops (exit 1).

So a stale register cannot be laundered by a fast-forward. But a register built where git cannot answer ("not
checked", base None, exit 0) and then committed would pass on `main` after a fast-forward. The gate is the branch
check, and it must run before the fast-forward.

If the local `main` ref is behind (in a clone, not in a worktree), approvals that landed upstream count as "new".

When git is absent, `check` prints "(not checked: ...)" and exits 0, as before.

## What holds (checked)

- **Every GR2 plant fails, on the evidence I have.** I did not rerun my GR2 plant script myself. The owner's rerun log
  (`evidence/gr2-fix/plants2-rerun.log`) and the named unit tests (N1, N2, N3, N4, N5b, N8, which pass in my test run)
  show these plants failing. My own N3 run (finding 8) and the sign flip P5 (below) agree.
- **Unit tests.** `python3 -m unittest test_claims_register`: Ran 142 tests, OK (skipped=17), 112 s.
- **The count assertion.** Its replacement asserts what is meant, that every declaration at the base is spent.
- **Plant P5, the formula sign.** "volume(state space) − volume(cone)" becomes "+", under the section approval S54:
  `build` 1, `check` 1 (`APPROVED WORDS WITHOUT A NEW APPROVAL: CL-252 ... is approved under S54, which is in
  theory/APPROVALS.jsonl at the base`). With a forged new approval but the tag unbound, it still fails, because the
  line stays under S54.
- **One-symbol changes.** A one-symbol change has a window that includes the changed token (`is volume(state space) +
  volume(cone). This geometric`), so the window carries meaning.
- **Must-pass cases.**
  - A legitimate new approval with a new record holding the complete statement passes (P9, staged).
  - A branch adding only candidate records passes (the owner's branch (b) check).
  - Every live branch other than the one in finding 4 has no `theory/` diff since its merge-base. The exception is
    `claude/stokes-hermitian-cone-c382c2`, whose diff is claim-map and Lean only; its merge with `gr3` conflicts in
    `claim-map.json` and `check_proofs.py`, which is its own matter.
  - After a merge of `main` is committed, the old branch passes.
- **(f): the history FAILs.** The FAILs in the owner's history run are past commits on `main`, where the register was
  rebuilt one commit after the text. They are not re-judged for any live branch once its merge-base moves past them. The
  one live effect is finding 4, during an open merge only.

## What I did not check

- `check_all.py` (the machine is loaded). `make check` was run only for the combined plants P2, P3 and P4, which gave
  exit 0, with `.arkenos/` copied into the clone.
- Approval-key spelling or case variants. From the code, `approvals.rows` lookups are exact, so a misspelled key makes
  a row unapproved rather than approved. Not planted.
- A RULES-line status flip on a row with an unchanged statement (CL-209, "pending text"). It is the same shape as
  finding 1, but I did not construct it.
- Deleting approved words: the owner discloses that it is not covered. I did not re-plant it.
- `check --statements`, `check_proofs.py`, `check_docs.py`, `check_research.mjs`, the Lean build.
- `history_run.py` itself, rerun.
- Git entirely absent (only reasoned from `git_text` returning None).
- The two branches the owner checked, (a) at `cfff9a81` and (b) at `186cae63`. I took the owner's logs.

STATUS #219-GR3: hold: two must-fix. (1) Record and claim-map rows keep their ids, so the new rule never judges them: C-002 gained an old approval (W-001) and new words, and `check`, governance and `make check` all exit 0. (2) The regrouping exemption plus one `cp_span_approvals` line mints "the framework lacks value." as approved under S31, the negation of Will's sentence, with `make check` exit 0. Should-fix: (3) a succession lets never-approved refused words become approved with only a 6-word window quoted; (4) TC-044's own declaration fails the new window rule, so `make pins` stops mid-merge on branches cut before TC-044; (5) a one-sentence change fails on unchanged neighbours, with misleading messages, and an untracked TC is reported as "at the base". Notes 6 to 8.
