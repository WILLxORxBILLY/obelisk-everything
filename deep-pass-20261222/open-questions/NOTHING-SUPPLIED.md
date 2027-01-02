# An attempt to force the dynamics from "no adopted laws" (Dec 28, refuted by audit N2)

Agent-written, 2026-12-28 (UTC). Billy: "force everything with math and logic there are no adopted laws", then "keep going". Check: `../tools/nothing_supplied_check.py` (log beside it). Audit: `../audit-20261228/N2.jsonl` (28 findings, 12 high; all applied here).

## The attempt, and why it fails
- **What version 94 claimed.** It took "no adopted laws" to mean "nothing supplied": no names, constants, orders, seeds, rosters or criteria. It called this reading N, and claimed that under it the dynamics is forced up to one bit: either nothing happens, or every positive pair is acted on every round, each act adding an item.
- **The claim is withdrawn.** Five errors (audit N2):
  - **Circular.** Reading N wrote "leaves only at the judged pair" (P2) and "reads only what the grammar computes" (P1) into its own definition, then called P1 and P2 consequences (N2-02, N2-03). The deep pass had already said: "the restriction is the premise itself, not a consequence of the grammar" (`SYMMETRY-PREMISE.md` l.52).
  - **Logic is not supply.** A first-order condition with no names, constants, orders or seeds gives the same answer under every relabelling and can still pick out some acts:
    - the Permission Theorem itself calls pair-locality an "extra" condition (`A-Theorem.md` l.316);
    - the law "positive, and the two ends share a positive partner" singles out nothing and is not pair-local;
    - the endpoint-degree signature splits the block in 159 of the 160 starts that have more than one symmetry class (check (1); N2-05);
    - the register's own A2 enacts one action at a time (F20; ledger S14), and in 5 of 202 starts that allows a single act and then nothing (N2-06).
  - **The act does not have to add an item.** In-place turns taken one after another depend on order (42 of 42 small starts, check (2)). Taken all at once, each read from the state before the block, they need no order: 58 starts stop and 144 cycle (check (3); N2-07). An act that only records is order-free too.
  - **Unnamed ingredients.** Derived items acting still needs the new-item half of reading I (N2-08). Repeats come only from P1, while D7 makes the law "a function of (record/trace, interaction)" and F20 "presumably 𝒜 as a function of h". The law "perform (u, v) if it is positive and not yet in the trace" supplies nothing (N2-09).
  - **The open items matter.** One or two items per pair turns 4 of the 16 three-meaning starts from exactly 1/3 into a lasting cycle (check (4)). With two-item turns, .obl's constant changes the shares, and zero-profile items take almost all of the count (N2-12, N2-15).
- **Prior record.** The "none or all" split of invariant sets of realized pairs is the collection's own (`3-studies/otherness/Otherness-Actuality/README.md` l.16: "The dichotomy concerns invariant sets of realized pairs only."). Whether to continue is recorded as a decision, not a theorem (`1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` l.1025: "Whether an unresolved question obligates continuation | **Requires a foundational decision**"). Global rounds are the kind of "universal scheduler" the Settlement says not to posit (l.113) (N2-16, N2-19, N2-20).

## What forcing over everything gives, then
- **Execution is Free with nothing supplied, in many directions, not up to one bit.** Supply-free laws, steps and act forms give different dynamics. This is the register's D6 ("Neither is a consequence of static comparison alone") and the Settlement's "a law of enactment and a relevant progress obligation", now with concrete witnesses:
  - the per-pair law;
  - the shared-partner law;
  - single acts per step;
  - all-at-once in-place turns, which cycle;
  - repeat rounds;
  - acting once per pair of meanings.
- **Results that hold, each with its conditions:**
  - **Repeat rounds** (every positive pair of present items each round, with counts per meaning): every connected start up to 6 items with more than 3 meanings reaches equal weight, with one or two items per pair (126 of 126). 125 decay at the spectral rate; one decays faster because its departure has no part on the slowest mode (N2-25). On 3 meanings, one item per pair gives 6 starts at exactly 1/3 and 10 in a lasting two-round cycle; two items per pair give 2 and 14 (check (4), tested).
  - **Once per positive pair of present meanings each round:** every connected start up to 6 items, the 3-meaning ones included, is within 0.001 of equal weight after 3000 rounds (142 of 142, check (5)). A law that reads only profiles cannot tell this apart from acting per item pair without something supplied.
- **The question stays where the record leaves it.** Does anything force a law of enactment and an obligation? The Settlement calls this the "intrinsic-origin question", and the conversation record says continuation "Requires a foundational decision". O22.1 is a narrower question: whether every generated query enacts itself as a trace (N2-18).

## Limits
Starts up to 6 items, up to isomorphism. Check (2) covers the 42 starts whose block has at most 8 acts. A produce block gives the same items in every order by construction, and that is not tested.
