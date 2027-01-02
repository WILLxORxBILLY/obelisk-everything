# Brief: what other fields know about the three open choices at the surface

> **Tracker #161** (filed afterwards by the bookkeeping session `e13cf057`, 2026-11-11; note agent-written). Where this file says the tracker is pending or that no issue exists, read #161.

Agent-written 2026-11-11 by the worker Claude Code session on branch `claude/activation-l2-answer-0de6a4`. This session is not lead and adopts nothing.

**Tracker: no issue yet.** The work was started on Will's typed word in this session, before an issue could be opened; this session may not write the tracker. The lead (session `e13cf057`) is asked in the report to file it. Agents: write "tracker: pending" where a number would go and do not stop on it.

## Whose word started it

The three questions were relayed by the session `e13cf057` "on Will's typed request" to be held until he directed. Will then typed in this session, 2026-11-11 (not yet in the ledger; this session may not write it):

> this session we are in right now is a research session. why wouldn't we just start exploring it all now?

## What the questions rest on (read these first)

On branch `claude/session-e13cf057-20261111` at commit `49b1d6c8`; read with `git show "claude/session-e13cf057-20261111:<path>"` from this worktree. All agent-written candidates, "proved" meaning Lean theorems under stated assumptions; nothing adopted.

- His sentence, in the approved text as an open conjecture (`theory/CURRENT-POSITION.md`, "The surface — open conjecture", W-095): "i think, just broadly speaking, the "rule" would be something like a tie in to the conservation of energy: whatever energy the cone doesn't reflect, it absorbs. and absorbed energy is work that then changes the interior structure"
- `theory/conjectures/C-040-the-surface-ledger.md` (at each patch, arriving = sent back + taken in; a store beneath each patch)
- `theory/conjectures/C-041-the-cast.md` (each place casts one arm straight down and one straight across; which places reach which patch; a cast with distance from the axis above 1 misses the cone)
- `theory/conjectures/C-042-the-medium.md` (removal against smearing between a place and the surface)
- `theory/conjectures/C-043-waves-on-the-lattice.md` (one law from wave to diffusion)
- `theory/conjectures/C-044-the-loop.md` (a pattern switches on when gain times return passes one; a driven loop is never silent)
- `theory/conjectures/C-045-the-interiors-store.md` (hardening with loss forgets; history needs softening)
- `theory/conjectures/C-046-expression-on-fixed-places.md`, `C-047-what-the-outside-can-learn-of-the-inside.md` (context)

## The questions

Each is an open choice nothing proved forces. Each is Will's to settle. Research informs it and does not pick for him.

1. **The medium.** When a place sends toward the cone's surface, is some of it lost on the way (removal), does all of it arrive but spread (smearing), or both? Proved fingerprint: against distance, the log of the total arriving falls only under removal; the log of the share landing at the two cast points (the part that kept its heading) falls only under smearing. **Wanted:** what kinds of system show which; where both can be observed in one system, and with what instrument.
2. **The surface's memory.** As the inside beneath a patch fills with work taken in, does that patch send back more (hardening) or less (softening), and does what was taken in last or leak away? Proved: under hardening with any loss the inside forgets its history and settles to a level set only by what currently arrives; dependence on history needs a patch that softens somewhere as it fills. **Wanted:** evidence either way; records where it could be tested (design on file, unreviewed: does the chance an arrival is sent back rise with accepted work already at that spot, controlling for recent activity; `records/runs/20261111-order-and-watch/snapshots/measurement-first-pass-20261111T2131Z/` on that branch).
3. **What it takes to light a patch.** If two places land on the same patch, do their arrivals add, and does the surface answer in proportion to what arrives or only past a threshold? Proved: places in different directions never share a patch; with a threshold a pattern switches on abruptly when gain times return passes one; with the inside driving, the response is present at every level. **Wanted:** systems where adding and thresholds have each been established or ruled out, and how they were told apart.
4. **Smaller, his own open item.** What happens to a cast that misses the cone. His words (ledger `dec-20261110-cast-landing-on-nothing-not-ruled`): "i don't yet want to impose any rule on whether the cast from expressionspace onto the cone can't land on "nothing" or whatever. do u know what i'm talking about?" **Wanted:** how other fields treat what is sent and lands on nothing, and what each treatment would do to the results already proved. No rule is to be proposed.
5. **Prior art.** Which of the eight records' results are instances of laws already known elsewhere under another name, so that their literature can be read instead of rebuilt. Includes the surviving lines of an earlier agent survey Will pasted on 2026-11-11 (storage-and-supply accounting; aggregation thresholds; gradient flows; the cone as the cone of 2×2 positive semidefinite matrices). That survey was read before his rulings of 10 and 11 November; its lines on the drawn gap, on moving cells, on the angle test from A and on measuring L2 are out of scope here.

## Limits (binding on every agent)

- Nothing is to be read as activation or given as its measure. L2's measurement is not part of this work.
- No meaning for the items he holds: the third reading L3, its product with activation, the room around the cone, the density line, the "approached but never reached" hypothesis.
- No law of change is put to him as a choice between candidates (ledger `dec-20261111-law-of-dynamics-is-not-a-pick`). Report what each alternative does and what would tell them apart. Recommend nothing.
- His words verbatim with their ledger or approvals row; everything else labelled agent-written.
- **Sources read, not recalled.** Cite only what was opened in this run, with a locator (section, equation, figure, page). Say what the source says, then how it maps onto the question, then where the mapping breaks. A resemblance is a resemblance: no system is said to be Obelisk, and no result about another system is evidence about the theory.
- On the web: generic queries only. Nothing about this project, its owner, its vocabulary or its files goes into any query, URL or request. Follow the conduct rules in `.claude/agents/skyfire.md` (robots files, honest user agent, a refusal is final). No downloads of corpora, no sign-ins, no spending, no installs. No experiments on data: datasets are named, not fetched.
- No commits. No edits outside this run folder. No edits to theory text, approvals, the claims list, `CLAUDE.md`, `.claude/agents/`, the ledger, `STATUS.md` or the tracker. Other sessions' temporary folders are not opened.
- Subagents on Opus 5.5 or Sonnet 5.5 only.

## Deliverables (all in `records/runs/20261111-surface-questions/`)

| File | Owner | What |
|---|---|---|
| `brief.md` | this session | this file |
| `sweep-medium.md` | `skyfire` | question 1 |
| `sweep-memory.md` | `skyfire` | question 2 |
| `sweep-patch.md` | `skyfire` | questions 3 and 4 |
| `sweep-prior-art.md` | `skyfire` | question 5 |
| `FINDINGS.md` | this session | what the sweeps establish per question, what they do not, what would tell the alternatives apart |
| `review.md` | `starscream` | independent review of `FINDINGS.md` |

Read at commit `49b1d6c8` (conjecture records) and `200810e` (this worktree).

## Inputs Will added during the run (2026-11-11)

He pointed this session at two files in his Downloads folder with the words "oh and there is this research too btw. not saying do a huge pivot or anything just want to bring it to your attention". Both were read in full. Neither is copied into the repository (that is the lead's call); both are output of an outside search tool with his own typed turns in between, unverified, and held as leads only.

- `Picture a lattice of fixed places around a single.md`: the thread the ledger names as an upload (row `dec-20261111-cylinder-talk-typed-messages-backfill`, the 06:52:09 message). His own turns in it are his words to that tool, not rulings, and are not in the ledger as quotations.
- `One-Way Flow on a Fixed Cone Lattice  Symmetry-Breaking Mechanisms.md`: that tool's report.

What they add to this run: (a) a caution, from his own correction of that tool, against importing a transported substance, objects, or thermodynamic constraints he has not stated; (b) the possibility that what a place sends differs from what it gets back, so the round trip need not be symmetric (added to the prior-art check as items 13 and 14); (c) the loop criterion for whether a net current can persist. Their lines on a sink at the top of the cone and on flow toward it are not used: they would give a meaning to items he holds.

He later pasted two blocks of outside-tool text into the session with the words "few more things worth putting in front of you:" (memory as inertial mass; the stored record as the memory; a concealment gap; groupings by shared cast). They are read against the record in `interactions.md` section 6, and two checks from them were added to the memory sweep (lag against pinning; whether history sits with the sender or the receiver).
