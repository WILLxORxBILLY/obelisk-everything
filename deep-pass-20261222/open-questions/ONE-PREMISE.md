# One premise: an expression continues as itself (Dec 24, first round)

Agent-written, 2026-12-24. Check: `../tools/one_premise_check.py`, log beside it (7 of 7 pass). Plain Python, brute force over every rule.

## The premise, in two parts

- **Identity:** a repeated question remains itself. Once a reading is shown, it is shown again at the next step at least once.
- **Continuation:** change never stops. Both readings keep coming back.

These are two of the three conditions under which the record already derives the crossing: "Require a repeated question to remain itself, reversibility in y at each x, and some change to a partner. Then necessarily" F(x,y) = x ⊕ s(x ⊕ y) (Q244). The .obl dictionary states the second as "Zero Idle State" (Q246).

## The model

The overnight Beal model: the record keeps the last few readings, and a fixed rule gives the next reading from the record. The two conditions are asked only of the paths that recur. Reachability, reversibility and minimum memory are not assumed.

## What comes out

1. A record of one reading cannot carry an expression: no rule meets both conditions.
2. With a record of two readings, exactly one rule of the 16 meets both: the next reading is "not the first". That is (a, b) → (b, not a), the quarter turn.
3. Its states form one cycle through all four pairs, 00 → 01 → 11 → 10 → 00. So reachability and reversibility come out; they are not put in. These are the two premises the overnight session left open (`q5-008`, `q6-017`).
4. Each condition alone is not enough: continuation alone leaves 4 rules, identity alone 8.
5. Minimum memory is not needed as a chosen principle here. The register defines state as "The state is the equivalence class of traces with identical observable futures:" (Q245). The shown word 0011… has exactly four future classes, so the state is the pair by that definition.
6. Weights: on the single cycle the only law that stays the same from step to step gives each pair 1/4. Then one reading leaves the next reading evenly split (1 bit, the condition under which the quarter turn appears, Q234), and two readings force it (0 bits).

## What is still not closed

- **The size of the record.** With three readings, 12 rules meet both conditions (periods 4, 5 and 6). So "two readings" does work: it is the smallest record that can carry an expression at all, since one cannot.
- **Occurrence.** Continuation is part of the premise. So this does not derive, from the bare primitives, that a step happens. It shows that if being an expression means identity plus continuation, then the turn, the order, reachability, reversibility, the state and the local weights all follow in this model. The countermodels against bare occurrence (`q6-001` to `q6-005`) stand.
- **Other routes not yet tied in.** The required handoff with 29 classes, the general weight theorems and the full algebra are different models. This round does not show that they follow from the premise.

## Round 2: the 29 classes (Dec 24)

Check: `../tools/twentynine_check.py`, log beside it. Own code, rebuilt from the study's own tables (`3-studies/otherness/gamma-necessity-01a2913b/Report.md`).

**The study's premises are the same two.**
- **Continuation:** "A finite state survives precisely when it admits an infinite path." (Q248). Every send changes the state.
- **Identity:** "**The same record must be able to make the same named send and determine its own next record.**" (Q247).

Under these, the study finds: "On the original degree rule, asking the current record to enact one continuing interaction forces a unique coarsest partition of 97 viable preparations into 29 classes." (Q249).

**Checked here, for both wirings:**
- 97 states, 119 continuing sends, 79/14/4 states with one, two or three sends.
- The pair counts 9,409 → 2,815 → 981 → 777 → 765 → 761 → 761.
- 29 classes. Each passes the whole-fibre test (one send legal at every member, all successors in one class).
- 24 classes have a single choice; 5 are tied (Q250).

**New here: the recurring part is the quarter turn of round 1.** In both wirings the states that recur form exactly eight separate four-step cycles (32 states). On every cycle two senders, H and I, alternate. The bits that only one of them flips read 0011, runs of exactly two: the word that identity plus continuation forced in round 1. The bits that both flip read 0101. A pair of one-sender bits, one per sender, goes round all four values: the quarter turn.

**So what ties in:** the 29 classes and the quarter turn come from the same premise. In the overnight model the premise forces the quarter turn directly. In this graph model it forces the 29-class record, and every endless run settles into quarter-turn cycles.

**What stays supplied in this model:**
- the graph and its degree guard;
- which of the five ties is taken;
- that a send happens at all. Continuation is still part of the premise.

The study itself says: "There is no unconditional claim that nature minimizes memory." Here the 29 classes are the coarsest record that can do the job, not a chosen minimum: every working record refines them.

## Round 3: the weights (Dec 24)

Check: `../tools/weights_check.py`, log beside it (6 of 6 pass, exact fractions, windows of up to five pairs).

**The theorem.** The finite-law study (`3-studies/memory-and-records/continuation-readout/finite-law/README.md`): "Suppose the distribution of the emitted word is F on length k for every n and every 0 ≤ k ≤ n. If the family of conditional continuation laws has finite linear span over the reals, then" every word w has weight 2^(−|w|) (Q251). And "No stationary start, irreducibility, bounded likelihood ratios, independent trials, initial equality of AB and BA or assumed order forgetting enter the proof." (Q252).

**Its premises, read as the one premise.**
- **Identity, as self-comparison.** The window compares the expression with itself pair by pair. It drops the pairs where nothing differs (AA, BB) and keeps the pairs where order shows (AB, BA). Asking that this gives back the same law is asking that the expression, read through its own comparison, is itself.
- **Continuation, as full support.** Every return stays possible. This is stronger than "change never stops".
- **A finite record.** Finite predictive dimension; with the register's "state = future-equivalence" (Q245), the state is finite.

**Checked here.**
- The fair law reproduces itself under its own pair comparison.
- Biased laws (p = 1/3, 3/5), sticky and switching correlated laws, and a biased start followed by fair returns all fail.

So among these laws, only the fair one is the same when compared with itself.

**Each part is needed.**
- A finite record alone is not enough: "Every independent source with 0 < p < 1 has rank one and the same support for every future and grouped test. The target law differs." (Q253).
- In the study's recursive family the whole equivalence is kernel-checked: "finite predictive dimension  ↔  p = 1/2  ↔  raw law = fair  ↔  exhaustive erasure." (Q254).

**How it meets rounds 1 and 2.** The quarter turn of round 1 gives fair weights for one and two readings (1/2 and 1/4). It is deterministic, though, so it has no full support, and the theorem does not reach its longer words. The fair law is what the premise forces once every return stays possible.

**What stays supplied or open.**
- The general proof is written; only the recursive family is Lean-checked.
- Full support and a finite record are conditions beyond identity plus change.
- The Born-rule routes (calibration, the tie requirement) rest on their own premises and are not tied here.

### Correction to round 3: where the pairs come from (Billy's question)

Billy asked how these pairs happen in a Markov system whose only updates are at the fusion boundary ports. The source answers.

- **A return is one port excursion.** "A is a direct unchanged return and B is a change to a triangle followed by a compulsory change back to a path." (Q255). Each return ends at the same graph.
- **The port's own memory of one return is one bit.** "For fixed starting profile x, the final profile y and the single Boolean m indicating whether any turn fired determine the complete memory transformation." (Q257). A return ends where it began, so what the port keeps of it is only m: did a turn fire (B) or not (A).
- **The pairing is not made by the ports.** "The phase, the grouping and the convention for reporting order are supplied." (Q256).

To pair, a reader needs two things beyond the port's one bit: a slot holding the first return of a pair, and a phase bit saying first or second. The combined state is still Markov, but those two parts belong to the reader, not to the port dynamics. Reading consecutive pairs from a different boundary, or overlapping them, is a different comparator with a different law.

So round 3 holds in a narrower form. Identity read as self-comparison means: the return law is unchanged when read by this supplied pair comparator. The port dynamics does not perform that comparison by itself. My reading: what the comparator does is report only changes (AB or BA) and stay silent on repeats (AA, BB), the same split as identity and continuation. But the alignment of the pairs is an added phase, not a consequence of port-only updating.
