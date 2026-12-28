# C-040 The surface ledger

```text
id: C-040
status: proved
approval: W-106
aliases: []
claim-map: []
lean: [Obelisk/SurfaceBook.lean]
assumptions: [the encoding's book of flows; the medium delivers no more than was cast, in both directions; amounts, flows and dissipations non-negative]
```

Agent-written 2026-11-11 (Claude Code session `e13cf057`, tracker #160). The formal development of the open conjecture "The surface" in `../CURRENT-POSITION.md` (W-095, [TC-039](../changes/TC-039-the-surface-open-conjecture.md)). `proved` here means: the statements below are Lean theorems under the stated assumptions. It does not mean the conjecture about the world is established, and nothing here is adopted.

## Statement

Places outside the cone hold amounts u_x ≥ 0. The surface is cut into patches; beneath each patch s the inside holds a store σ_s ≥ 0. At every moment:

- each place casts e_x toward the surface, and the medium carries a share of it to patches;
- at each patch what arrives is split with nothing made or lost there: **arriving = sent back + taken in**;
- what is taken in is added to the store beneath that patch; the inside's own output is paid from the store;
- places may be supplied from outside the system (P ≥ 0), and places and stores may dissipate (D ≥ 0).

Then:

1. **The book balances.** The rate of change of everything held (all places plus all stores) equals supply minus losses, exactly. This needs only the surface line at every patch. (`book_balance`)
2. **Losses are never negative** when the medium delivers no more than was cast, inward and outward. (`losses_nonneg`, `rate_le_supply`)
3. **A closed system never gains.** With no supply, the total never rises, and each place and each store stays below the starting total. (`closed_never_gains`, `closed_each_le_start`)
4. **A supplied system grows at most by its supply.** total(t) ≤ total(0) + P̄·t. (`supplied_le_start_add`)
5. **A bound for all time** holds if, above some level, losses keep up with supply; in particular if losses are at least a fixed fraction δ of the total, then total(t) ≤ max(total(0), P̄/δ). (`bound_for_all_time`, `bound_for_all_time_of_fraction`)
6. **The surface line alone bounds nothing.** There is an exact run with one place and one patch, 99 parts in 100 sent back, no supply, every amount and flow non-negative, in which the total grows without bound, because the medium delivers 3/2 of what is cast. (`surface_line_alone_bounds_nothing`)

In plain words: his sentence fixes what happens at the surface. Whether the whole system stays bounded is decided elsewhere, by the medium and the losses. A panel that asks "does conservation at the surface make the system stable?" gets the answer no, with the counterexample.

## Why it matters for tests

The ledger itself is bookkeeping and cannot be refuted by data. What can be tested is the conjecture's second half, that what is taken in changes the inside so that the surface answers differently afterwards. The sharpest design on file: in a record where every arrival is either sent back or kept (edits reverted or kept, proposed changes rejected or merged), does the chance that a new arrival is sent back depend on the accepted work already at that spot, after controlling for recent activity, tools and ownership? His sentence says the inside changes; it does not say which way the surface's answer then moves. Under a hardening reading (C-045) the chance rises; under a softening one it falls. The rival is that recent activity alone explains it. Source of the design, unreviewed: the measurement notes copied at `records/runs/20261111-order-and-watch/snapshots/measurement-first-pass-20261111T2131Z/`. Nothing has been run on real records. *Added 2026-11-13 (agent-written; session `e13cf057`, tracker #198):* the design has since been piloted once, in a version written by the measurement session, on one online encyclopedia's edit histories (40 articles drawn at random on one day; its notes are held at `research/handoffs/measurement-pass-20261112/` and not adopted). No comparison was made. Among arrivals by editors established at the article (registered, at least three earlier arrivals there) that displace 1 to 30 words, 3 of 833 were sent back by an ordinary editor, so on that record the test as written cannot be decided at a responsible size. That instance was stopped in that session on Will's click "Yes, record and stop", which left widening the test or trying another record to his word. The design as stated here is not closed. The pilot suggests one more thing to hold fixed: in that record the share of arrivals sent back by an ordinary editor varied about tenfold with who brought them (for arrivals displacing 1 to 30 words, from 0.5% for editors established at the article to 5.8% for unregistered ones; 0.5% to 12% across all sizes), before anything about the place was asked. That is the session's observation from 40 articles, an order of magnitude and not a finding about the theory.

## Proof status and limits

- Lean: `theory/proofs/lean/Obelisk/SurfaceBook.lean`, outside the core build, 96 declarations, no gaps, only the three standard axioms; axiom report `check/SurfaceBookAxioms.lean`; independent review in `records/runs/20261111-surface-rule-change/review.md`.
- The accounting is conservative by construction: the balance is the definitions summed, and "a closed system never gains" follows from hypotheses that together say no part of the book creates energy.
- Choices the encoding makes that his sentence does not: one store per patch; no exchange between stores inside the cone; nothing passes through or is lost at the surface; the inside's output leaves only through the surface; shares are not constrained to be non-negative.
- A cast that does not arrive anywhere is booked by this ledger as a loss. That is the encoding's default, not a choice Will has made: his word is that no rule is yet imposed on a cast that lands on nothing.
- Not proved: that amounts stay non-negative along a run (a hypothesis where used); that runs exist for given rates; that any condition for a lasting bound is necessary.
- Open and his: how much is sent back, and how that share depends on the store. No energy unit and no measure of the interior's structure is selected.
- *Added 2026-11-13 (agent-written; alpha-trion for the head session `b7231f99`, tracker #211, workstream P5):* the module `SurfaceBook` is in the build root since 2026-11-13, as one the trunk (C-080) uses (tracker #211, workstream P4; `theory/proofs/lean/Obelisk.lean`), so "outside the core build" above is overtaken for it; being in the root adopts nothing. Nothing proved here changes.

## Known law

Items 1 to 4 are an instance, narrower, of the dissipation inequality for systems with storage, supply and dissipation (Willems 1972, read in the original). Item 6 sits beside Willems's theorem that joined parts stay dissipative if the joint between them is neutral: the medium in the counterexample is a joint that is not neutral, which is consistent with that theorem and not a consequence of it. The surface line itself is the reflected and transmitted shares of radiation at a boundary (Planck, read in translation). Sources, and how much of each was read: `records/runs/20261111-defense-prior-art/PRIOR-ART.md`.
