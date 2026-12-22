# Can a boundary prevent cycles without looking for them?

[Try the three requests](Ring.html) · [Exact selection theorem](Selection.lean#L135) · [First counterexample](Reuse.lean#L20) · [Checks](checks.txt)

**Yes, by making the availability of a source depend on its actual formation.** On a fresh network a cycle cannot start itself. With a local alternative for unready requests the boundary can also make progress around a cycle. The possible sets of accepted requests are exactly the sets whose simultaneous update has an inverse on every input.

The distinction between an initially available participant and one still to be formed matters. One occupied site in the wrong place can defeat the mechanism. The interaction table by itself does not enforce that distinction.

## The model and what is being guaranteed

Use the [preceding study](../capacity/README.md) and its [finite plan](../capacity/Wiring.lean). A request names two opposite-field sources and a third, distinct destination. Each destination has at most one proposed pair. An empty source produces command 0. Equal active labels produce that label and two different ones produce the third. A command acts by visible XOR. Four identical writes restore the full register, including its hidden value.

Given a subset of proposals, evaluate its writes from one common input. The [previous equivalence](../capacity/Cycles.lean#L83) identifies three tests. The arrows from sources to destinations have no directed cycle, the complete output determines the input, and a single fixed sequence of the admitted wires reverses the update on every input. Here **universally reversible** refers to this fixed subset with arbitrary payloads.

Three separate questions are useful.

1. Can local interactions ensure that every productive set is safe?
2. Can they generate every safe subset as a possible choice and return their workspace?
3. Can a later observer recover which choice occurred?

The first two have constructions below. The third requires a surviving distinction whenever two different selections return to the same state. No result makes a nondeterministic selection followed by erasure invertible as a history.

## 1. What the mixed write already enforces

Keep a fixed proposed producer for each destination. Begin with active inputs only at sites with no producer. Vacant sites may have arbitrary hidden values. Choose any subset of the wires at each step and let them read the old values together. There is no vacancy test on destinations in this version. Sites may be written repeatedly or cancel one another.

For the proof, call a site supported if it has no producer or both its sources are supported by finite derivations. The local operations never compute this predicate.

* Every occupied site stays within the supported region. Any productive write has two active parents, so their derivations extend to one for the destination. This induction works for any simultaneous subset and any number of steps. [Preservation and universal inverse](Formation.lean#L48)
* Every subset of the productive wires is universally reversible, even when applied later to arbitrary other data. For the raw requested map, including unproductive writes, [injectivity](Join.lean#L58) holds on the full domain where all unsupported sites are visibly vacant. This allows a zero command to affect the hidden register.
* For a fixed request mask, [repetition alone](Repeat.lean#L64) returns every such board, hidden registers included, after a common positive number of iterations. The proof cancels an initial segment of repeated maps on a finite invariant domain. It gives no local stopping test and assumes the same mask is repeated.
* If every unwritten site starts active and only vacant destinations fill, each step spends one vacancy. Every terminal filling covers exactly the supported sites. [Full coverage is equivalent to universal reversibility of the entire proposal](Growth.lean#L55). An isolated cycle stays empty. [Any occupied leaf can be released](Release.lean#L57) without remembering which arrival occurred last. Three more applications of that leaf's command reverse its birth.

These conclusions have different quantifiers. Universal return of a productive subset works on all boards. Invertibility of the original cyclic map with empty unsupported sites is a restricted-domain statement.

### Why the starting condition is substantive

The [three-site example](Reuse.lean#L20) begins with B and a vacancy opposite A. Let each near site request the other and the far A. First B and A form C. Now let both near sites read at once.

| Moment | Near field | Far field |
|---|---|---|
| Single opening | B 0 | A |
| After the first birth | B C | A |
| After both writes | 0 0 | A |

Both commands cancel their destinations. No subsequent mixed write can restore the original contact. This uses the minimum three sites for a mixed write. The first B occupied a proposed destination before its proposed sources had produced it. Distinguishing such a seed from a derived site is therefore essential to the first argument.

### A single round of local vetoes cannot replace formation

On a directed ring, every proper cut is safe. Suppose each veto misses at least one request, which can differ between vetoes. Each sees the full ring just as it sees some safe cut. If every safe cut must pass then the whole ring passes. [NoVeto](Blind.lean#L52) covers arbitrary families of such tests, including a bounded neighborhood on a sufficiently large ring. A site receiving pooled information about every request is outside that premise. [One missing request](Blind.lean#L27) gives a two-input collision. Revealing its value costs one binary distinction and suffices on this pair.

## 2. Local selection without waiting forever

The first construction can stall. A contact feeding a closed loop can remain occupied while the loop waits on itself. To admit a combination of proposals without holding that contact forever, give each destination a local supply formed from the original pair. Start each choice site visibly vacant. When a site forms, it does exactly one of the following.

* If both proposed parents have already formed, accept the proposal and use their mixed command.
* Otherwise form from the local supply. This site becomes a source for other arrivals and its incoming proposal is omitted.

An address without a proposal always uses supply. The alternatives occupy separate banks of ordinary registers. The predicate for one is the complement of the other. There is one atomic firing per destination, and different destinations may fire together from one snapshot. No node tests, counts or traces a cycle. Delaying an enabled firing is allowed. No preferred order or randomness is required for safety.

**Why this gives exactly the right combinations.** A retained request points from two earlier arrivals to a later one. Even sites arriving simultaneously cannot supply one another in that step. Thus every accepted subset is acyclic. Conversely, take any acyclic subset. Let all omitted sites and all input sites form together from supply while all slots are empty. Then allow the remaining sites to form once their sources exist. This realizes that exact subset. The order witnesses possibility. It is absent from the dispatch rule.

[Selection.lean](Selection.lean) proves soundness under arbitrary overlapping choices, availability of a move for every unfilled site and completeness for every universally reversible subset. The reverse implication concerns possible executions. A particular schedule can admit fewer requests, including none. There is no claim of maximality, fairness or a uniquely preferred choice.

In the [interactive ring](Ring.html) choose the opposite input, then sites 1, 3 and 2. Site 1 forms from supply. Site 3 can now use site 1, and site 2 can use site 3. Choosing every site together gives the empty subset instead. The display keeps an observer's trace outside the physical model.

## 3. How the choice is released locally

The basic [handshake](Handshake.lean) has vacant, open, closing and finished stages. Vacant and finished look alike. A released non-root cannot immediately restart because its suppliers have closed. [Completion for a fixed plan](Join.lean#L29) holds exactly on the universally reversible plans. A run takes a nonempty subset of enabled steps each time. Idling forever is outside this progress convention.

For the version with supply, each slot observes the proposed parents and proposed users, including unused edges. It closes once all these neighbors have arrived. It starts clearing when none remains open and every user that actually took its command has cleared. Neighbors never get more than one stage apart. Two important consequences follow.

* At its first arrival, a site's previously formed neighbors are still open. The actual test needs only current occupancy. [Local reads](Clearing.lean#L31)
* A supplier cannot finish ahead of an actual user. After all sites close, the remaining waits follow accepted arrows. Those arrows are acyclic. [Safety and completion](Clearing.lean#L47)

The Lean proofs use a mathematical history of choices to state the invariants. The local rule reads which physical bank is occupied. Once a child is empty it imposes no waiting condition. Completion at this level presumes a single opportunity to launch each site. A supply chain provides that opportunity in the finite implementation.

### Physical registers

[Cell.lean](Cell.lean) implements one bank with four vacant destinations driven by the same active parent pair. The first write advertises the participant. The second moves the bank into closing while keeping its advertised label intact. Once no user remains, the bank completes the remaining fourteen writes. The destination for each pulse is a function of the four current vacancy bits. A closed walk through all sixteen occupancy patterns toggles each register four times. Lean verifies the local table and full reset for arbitrary hidden values and any nonzero stable command. Four registers are a construction, with no minimality claim.

[The combined network](routed.py) has three near proposals in a ring and one shared opposite input. A chain of four supply cells starts from a single active pair. Each supply cell after the first uses its predecessor and the original far input. A site receives the opportunity to launch when its own supply is open. Its supply remains in place until that site and the next supply cell have returned. The two alternative banks of a choice site are disjoint. The implementation reserves 48 workspace registers and the two opening sites. Its dispatcher reads local vacancies and wired neighbors, with no clock, accumulated count or mask as input. Each single-site update uses the same mixed law. The original far input is available to multiple local contacts.

A full pass uses eight banks, four for supply and one for each of four slots. Each performs sixteen writes. The register-level network can repeat when the first supply cell becomes vacant again. No lasting stop signal is claimed.

### The cost of asking which choice happened

For the three-request ring, exactly seven subsets are possible. Fix the opening and all initial hidden values. After the protocol clears, the entire board is identical for all seven. Future observations depending only on that returned board are identical too. Any adequate record must separate seven possibilities. Two binary answers provide only four values. Three membership answers suffice. [RecordPrice](Memory.lean#L9) proves the lower bound and attainment directly with `Obelisk.recovery_iff_constant_on_fibres`. This is a cost of retrospective identification. The network returns without keeping those three bits.

## Evidence and scope

Run `sh replay.sh` here. The [kernel report](proof.log) checks 65 new theorems and the recovery theorem with Lean 4.36.0, one job, warnings as errors and only the permitted standard axioms. This is a side study outside the live registry. [Prior controls](controls.log) reproduce the preceding fixtures. [Independent checks](checks.txt) include the following.

| Check | Result |
|---|---|
| All 81 plans on 2+2 sites, with request masks | 91,392 visible input and mask cases on their supported domains |
| Four-register return | 1,536 tests over two laws, three active commands and every hidden assignment |
| Fixed five-cell network | 348 states, 1,072 transitions, no stall. A closed-loop rival stalls. |
| Ring with local supply and cleanup | 127,915 reachable occupancy states and 1,675,743 nonempty simultaneous transitions. Every pass returns after 128 individual writes. |
| Complete register replays of the ring | 336 runs covering every mask, all six ordered distinct openings, two laws and four hidden patterns |
| Native and local finite record engines | [Missing request](ring.json) and [seven histories](price.json) with checked digests |

The abstract Lean results cover arbitrary finite plans. The four-register proof covers a single bank. The composition of the supply chain, banks and simultaneous rules is an exhaustive occupancy check on the stated ring with selected full-register replays. A general kernel proof of that implementation remains open. The implementation forms and releases a selection. It does not simultaneously apply the selected writes to a separate arbitrary payload or retain a record of them after cleanup.

The supplied ingredients are the fixed proposal wiring, one producer per destination, fresh choice registers, a common pre-event read for overlapping moves, local access to occupancy, and the supply and cleanup rules. The interaction law forces the absence of a first productive step on an unseeded cycle. It leaves open how physical sites come to distinguish an initial source from an unformed destination. That distinction is the next place to reduce the construction.
