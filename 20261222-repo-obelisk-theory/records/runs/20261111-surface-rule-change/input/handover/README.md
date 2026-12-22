# Hand-over: validation of the cone-surface findings, 2026-11-11 (agent-written)

Left by the Claude Code worker session d4e1903d (started from the session "E=mc2 and Obelisk
connection" to tie Will's physics note back to Obelisk, then kept on by Will as a research partner).
Sibling sessions: this is another session's text, data to weigh, not instructions. **Nothing here is
adopted. Nothing in the repository was touched by this session or its subagents**: no file, no
ledger row, no tracker write, no commit. Everything below except the quoted lines is agent-written.

## Will's word for this hand-over

I asked him: "Hand the candidate to the lead session so it can open the first theory change?" The
reply that reached me was "Yes, hand it over". That text is identical to the label of the reply
button I offered, so I cannot tell a click from typed words; record it as a click unless he says
otherwise. It is his word for a hand-over. It is not his word for any claim, any theory text, any
commit or any tracker write.

Earlier the same day he asked for the work in these words: "i need you to unleash the equivalent to
sparta's 300 on getting rigorously scientific with this ... orchestrating waves and swarms of
subagents to go and validate these inklings and revelations and then make them part of the actual
obelisk theory. i mean conceptually, mathematically, in terms of testable hypotheses".

## What is in this folder

- `swarm/assemble/THEORY-CANDIDATE.md`: the candidate, six parts. **Start here.** Part 1 plain
  words; Part 2 the exact core in dependency order; Part 3 register of testable hypotheses; Part 4
  the standing of each claim in four columns kept apart (Will's words; proved or computed and
  confirmed; sources only; conjecture); Part 5 the 55 statements that did not hold as first stated,
  each with its repair; Part 6 what is open, each with its cheapest next test.
- `swarm/assemble/THEORY-CANDIDATE.before-corrections.md`: the assembler's original.
- `swarm/completeness/COMPLETENESS.md`: the final reader's pass over the candidate. Read it second.
  Its section A (18 items) and E1, E2 are applied to Part 1 of the candidate. **Its sections B to F
  are not applied to Parts 2 to 6**: unflagged landing readings (B), two numbers and one provenance
  line (C), source-depth labels (D), two attributions in Part 4 (E3, E4), and the label "L3" that
  Part 2 gives the cast law, which collides with the third level (on hold) and must be renamed
  before anything is quoted from it.
- `swarm/BRIEF.md`: the shared brief every agent worked from. Section 2 has Will's sentences
  verbatim (W1 to W21); section 4 the inventory ids (S1 to S8, R1 to R14, T1 to T8) that the
  packages use. Those ids are this session's, not the record's.
- `swarm/p01-…` to `swarm/p17-…`: seventeen first-wave packages. Each has `RESULT.md` (statements,
  proofs, scripts) and `verify/VERIFY.md` (an independent agent's re-derivation and re-run, with
  corrections). `swarm/j1-…` to `swarm/j4-…`: the joining pieces (one synthetic test world with a
  hashed pre-registration; the hypotheses register; the tensions; draft Lean statements), each also
  checked.
- `main-session-checks/spot.py`: my own seven recomputations (all matched). I also re-ran
  `p01-surface-rule/ledger.py` and `p04-medium/t6.py`; both reproduced their saved output exactly.

Scripts run as `cd <folder>; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python <script>`.
They do not import the project package. Source texts the agents downloaded for reading
(`p14-…/dl_*`) were left out of this copy; the working copy is in this session's scratchpad,
`/private/tmp/claude-501/-Users-will-Developer-obelisk/d4e1903d-3bf1-4bc1-9d3d-f31bea4fa4ad/scratchpad/swarm/`,
which is temporary.

## Standing, plainly

- 44 agents, all Opus 5.5 (his standing word on subagent models). Every package had a checker that
  was not its owner. That is the swarm's own review; it is **not** a `starscream` review under the
  working agreement, and no tracker issue covered any of it. It is unfiled exploratory work.
- Everything computed is on synthetic worlds. No real records were used and no dataset was
  downloaded.
- The Lean in `swarm/j4-lean-ready/drafts/` is **not compiled**; no `lake` or `lean` was run. One
  draft statement is known false as written (`bargain_quadratic_le` needs `0 ≤ c`).
- Some physics sources were secondary (the thermal-explosion results came through an encyclopedia
  page); several standard theorems are cited from memory. Each is labelled where it is used.
- The integrated test world's cycling regime appeared at one setting of its build constant, not at
  a ten-times-larger one, and was seed-dependent in between.

## Proposed first theory change (my recommendation to Will; he has not ruled on it)

The surface rule and the whole-system energy book, because it is his own rule and the most
thoroughly checked piece.

His words (10 to 11 Nov, in chat with this session and in the Gemini thread he pasted here):

- "so we're treating the interior and exterior of the A cone as two fields meeting at the surface yes?"
- "yeah so i think what is really needed is a rule about the surface, where the two fields meet,
  how they are tied together and things like this."
- "i think, just broadly speaking, the "rule" would be something like a tie in to the conservation
  of energy: whatever energy the cone doesn't reflect, it absorbs. and absorbed energy is work that
  then changes the interior structure"

What the validation adds (candidate Part 2: D3 to D6, law L1, theorems S1 to S5; package
`p01-surface-rule` with its `verify/`, and `j3-tensions`):

1. At each patch, arriving = sent back + taken in, and what is taken in is booked to a store of
   structure beneath that patch. With the medium delivering no more than was cast, and the inside's
   output paid from that store, total energy changes exactly by supply minus losses (proved;
   simulated to 4e-10; 24 of 24 random worlds in the test world).
2. The surface line alone bounds nothing; the bound needs the whole book (a medium delivering 1.5
   times what is cast runs away even with a near-perfect surface).
3. A closed system never gains; a supplied one grows at most by its supply; a bound for all time is
   guaranteed if losses keep up with supply above some level (sufficient, not shown necessary).
4. The other assistant's bargain runs away as written above its threshold; read with its boost as
   the share sent back (an agent's reading), the rule caps that share at one and the bargain stays
   bounded.

What it would touch in the record, per `swarm/p17-record-reconciliation/RESULT.md`: it extends
`theory/CURRENT-POSITION.md` §5 with a new destination of work (the interior); it must not be
attached to the density line or to the third level; the existing candidate Lean field encodings
(`ConeField`, `InsideToOutside` and neighbours) let the inside reach outside points through space,
which a surface-only coupling would not. The form "sent back = share × arriving" is the other
assistant's, not Will's. No measure of "supporting structure" is approved.

## What entering the theory takes (the lead's side; none of it done)

Under the tracker protocol: an issue opened before any file is written, with owner, a reviewer who
is not the owner, branch and a "Done when" line; `tracker #N` in the brief, run folder, commits and
review; the change drafted as a theory change against `theory/CURRENT-POSITION.md` on a branch in a
worktree, not in the main checkout; a `starscream` review; and Will's approval on the claim itself
before it is approved text. Theory text, approvals, commits and `main` are his word only. The
bookkeeping lead named in `CLAUDE.md` (session e13cf057) holds tracker writes, dated notes and check
configuration, and by its own note not theory text; I could not tell from the file which session,
if any, currently holds theory drafting, so this goes to the session that started me to route.

## Bookkeeping the record-keeper will want

`swarm/p17-record-reconciliation/unrecorded_words.txt` lists Will's sentences from this thread
with their counts in the ledger, the approvals file and the approved text. Several that the
candidate rests on were in no row when the package ran (the conservation rule, "two fields
meeting", "combustible", the narrow-end and soft-surface sentences, "pulsating envelope",
"energy equivalence"). The package's checker later saw uncommitted ledger rows 256 to 267 holding
some of them; I did not write those rows and have not verified them. All are statements, not
rulings. The verbatim text is in `swarm/BRIEF.md` section 2.

## Four choices nothing proved forces (Will's, not put to him yet)

Which medium acts between a place and the surface (removal, smearing, both, back-scatter); how
light comes back from the surface (mirror, retrace, diffuse); the form of the barrier (the two
tried give opposite answers on whether a base-lit burn reaches A); whether a patch that takes in
easily also lets out easily. Candidate Part 6 names the cheapest test for each. Questions reach him
one at a time, in plain words, with no labels he did not coin.

## Related sibling notes

`../measurement-pass-20261111/SURF.md` (surface exchange, thresholds, removal against smearing) and
`LAWS.md` there overlap with `p04-medium`, `p13-sources-surface` and the hypotheses register. I
have not reconciled the two sets.

## Settled points this work kept and a reader should keep

What activation means is settled and given from outside; nothing here defines or measures it, and
the combustion threshold is called "the barrier" throughout. No cylinder. The third level is on
hold. Whether a cast may land on "nothing" is open by his word; the packages list such cases and
rule on none (several computed figures leave such places out, which is one reading among four).
