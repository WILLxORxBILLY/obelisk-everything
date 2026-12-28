# Line: exchange-and-witnesses, part 3 of 3

Cards B028 to B035. Each status is the study's own. Nobody rebuilt a proof. I opened the main file of every study named in section 2.

## The results in order

1. **The rule.** Define *a differs from b* as *some probe tells them apart*. The tables that satisfy their own definition are exactly the between-class inequalities of a partition. On two names: the zero table or XOR. Without the zero diagonal, AND and constant zero also survive (witness-composition/REPORT.md:13). *Obelisk-relation.* Written proof, Lean modules. [ST-B030-038, ST-B030-039]
2. **The four-profile cell, three ways.** Positive comparison equals distinguishability only in one cell of four profiles [ST-B030-040]. Removing an indispensable original loses exactly one such cell: |W|, |W|/2, |W|/4 [ST-B030-028]. A witness x of d is in every subalgebra holding d exactly when the algebra is {0,d,x,x+d} [ST-B031-016]. *relation, reciprocity, witness.* Written, Lean parts.
3. **Closure and silence.** If distinct rows agree on half the probes, one counting test is equivalent to unique composition of every pair; with a silent object, 36 is the smallest failing size [ST-B029-014, ST-B029-016]. Under the hypothesis Near, the only one-position repair is the silent profile [ST-B034-011]. A derived profile need not be an object [ST-B030-021]. *Composition-Thresholds, universal-participation, profile-identity.*
4. **Shared arguments.** One mark can be located exactly when another question shares one endpoint; n≥3 positions need ceil(2n/3) comparisons [ST-B028-034]. *hidden-overlap.*
5. **Exchanges from the table alone.** For a positive pair with no smaller distinction inside, an exact exchange exists exactly when each witness has a hidden alternative; it is unique and undoes itself. Two exchanges obey FG=GF when k=0 and FGF=GFG when k=1, where k is the parity of the four cross comparisons. No addition is assumed [ST-B035-016, ST-B035-020]. *witness-exchange.* Kernel-checked by its own account.
6. **The turn is forced.** Silence, consistency and activity force F_y(x)=x+B(x,y)y [ST-B030-012]. A change signature plus kept comparisons forces T_c, which moves N/2 inputs where F moves 3N/4 [ST-B034-006]. For even d≥6 a symmetric encounter reports x+y or the whole plane [ST-B030-013]. *order-geometry* (written, no Lean), *reuse-boundary*.
7. **The sign has an exact price.** A square rule q(x+y)=q(x)+q(y)+B(x,y) survives every witness flip only in one cell (witness-scalar/Reduction.md:29-38). Beyond one cell the least order-sensitive record that lifts every flip has four records per profile [ST-B035-028]. With n independent data bits in rank r, one shared quarter-turn (a map whose square swaps each witness with its partner) exists exactly when n≤r−3 [ST-B035-027]. *witness-scalar.* Criteria kernel-checked by its account; minimization written.
8. **Composition and the carry.** Joint disagreement adds ranks, r12=r1+r2−2. Sharing one phase forces k_out=k1⊕k2⊕y1y2 [ST-B035-004]. Which phase record applies stays a choice [ST-B035-024]. An extra additive label is at most one bit [ST-B035-011]. *witness-composition, witness-frontier, witness-encounter.*
9. **Records, counted.** Parity records: the winner set changes Θ(N/log N) times [ST-B028-001, ST-B028-006]. Order-table rank max(0,2m−4j) [ST-B028-018]. Returning classes 2α²+β² [ST-B030-042]. Eleven balances, kept through a stationary evolution, force decay e^(−γt) or instant erasure [ST-B030-046]. *parity-frontier, parity-transition, order-rank, Return-Count, Reverse-Entropy.*
10. **Memory.** Keeping the old report and one new consequence forces E(b) ⊊ E(a); in a finite closed world gains equal losses [ST-B030-006, ST-B030-009]. Saved registers guarantee recovery exactly when they meet every directed cycle of control [ST-B030-051]. Forgetting an implementation costs exactly d−2 bits [ST-B034-010]. A reset of n bits works from exactly floor(N/2^n) starts [ST-B031-002]. *Observer-Arrow, Reversibility, reuse-boundary, transport-cost.*
11. **Price.** A price invariant under every comparison symmetry is constant off zero; with a control menu, 2w−1 pulses is exact [ST-B029-009, ST-B029-006]. Pauli solutions (exchanges are signs only) match unrestricted ones up to seven equations and eleven variables; at eight equations 64 against 128 [ST-B032-002, ST-B034-002, ST-B033-004]. *Composition-Cost, relationship-quotient* (part 2 "pending independent review" [ST-B033-001]).
12. **Order without a clock.** A wiring is consistent for every number of copies exactly when its influence graph has no cycle [ST-B030-015]. One all-contact round runs in groups of at most three [ST-B031-021]. *Prediction-Composition, participation-trace.*
13. **What static data cannot fix.** Continuation: 1+2(2+k)² returning profiles (1, 9, 33) on the same data [ST-B029-023]. Motion: j″=(1−λ)j [ST-B029-052]. Direction: no subset of the sixteen records admits an unreversed permutation [ST-B031-007]. Schedule: two local rules, three outputs [ST-B030-055]. *Continuation, Local-Reversal, Witness-Closure, Reversibility.* Negative results.

## The formulations that lead

1. **Self-definition gives XOR.** "On two names the only fixed points are the zero table and XOR." [ST-B030-039]. Replaces the rule as laid down; joins the survival derivation of 21 December.
2. **One cell is the unit of loss.** "Removing it as both a generator and a probe costs exactly one four-element Obelisk charge cell." [ST-B030-028]. Joins the four profiles to witnesses and to the sign (item 5).
3. **Commute or braid, before addition.** "When it passes that map is unique and undoes itself." [ST-B035-016]; "k = 1     FGF = GFG" (witness-exchange/README.md:34). Replaces the two supplied exchanges.
4. **The turn from three demands.** "A nontrivial action that respects comparisons and leaves nonpartners alone forces the third distinction on the dense growth path." [ST-B030-012]; "Then **G must equal T_c**." [ST-B034-006]. Replaces the turn as a definition.
5. **The sign cannot be one bit beyond one cell.** "**One cell needs two. Two or more cells need four.**" [ST-B035-028]. At that minimum the comparison is the commutator: "gh=hg\,\epsilon^{B(\pi g,\pi h)}" (Reduction.md:53). Replaces the verdict that the sign is not forced by an exact condition.
6. **The carry is the paid step.** "Merely reusing fixed answers by XOR cannot produce the high bit." (REPORT.md:172). "This needs one comparison between two variable expressions" (REPORT.md:178). Puts the thread's M1 in the record.
7. **Order is acyclicity.** "Universal consistency under every finite number of copies is equivalent to acyclicity of this graph." [ST-B030-015]. Joins memory without a global clock (3.2) to a criterion; pairs with [ST-B030-051].
8. **Three at once.** "**Every simultaneous round of the all-contact XOR law can be executed in groups of at most three contacts. Three is sometimes necessary.**" [ST-B031-021]. The first exact answer to which interactions occur together.
9. **Static data leave continuation open.** "a single trial can have arbitrarily many returning profiles" [ST-B029-023]. Gives the register's caution a counter-family and its repair: one join probe selects k=0.
10. **Define, detect, carry.** "The irreducible mathematical data are possible histories, a repertoire of allowed acts, the responses to be preserved and a class of admissible implementations." [ST-B034-003]. Joins the test to the price.

## Routes that failed

- The zero record always wins: the 6×6 counts [ST-B028-005].
- Pauli always matches at eight equations: 25 variables, 64 against 128 [ST-B033-004]. The bound 128 at seven rows [ST-B032-002]. Six-coordinate compression: seven bits needed [ST-B032-005].
- A composite must move fewer inputs: "So the unconditional claim fails." [ST-B029-011].
- Local reversibility gives global reversibility: four registers lose infinitely many distinctions [ST-B030-052].
- A derived profile is a third object: eleven fifth objects, one algebra [ST-B030-023].
- One phase rule on all three pairs: it erases a sign [ST-B035-025].
- One-position repair with Near relaxed to two: four positions needed [ST-B034-015].
- Repetition forces growth: the six-tip cycle [ST-B030-012]; growth needs an added flag [ST-B029-022].
- A forecast that cannot be published forces novelty: the whole response table is predictable [ST-B030-026].
- Equal Gram forms mean equal joins: they can hide dependence [ST-B028-021].

## The open step

- **The form of the act is forced; its occurrence is not.** The turn follows from three demands, but "Neither the occurrence of interactions nor a physical clock is derived." [ST-B030-011]. Knowing c "does not supply an executable word" [ST-B034-009].
- **Which act.** The exchanges are fixed by the table; "No execution or physical preference is assumed." [ST-B035-018]. The return algebra "provides no physical mechanism for firing a permitted interaction" (internal-return/agreement/Result.md:7).
- **Together or in turn.** A fully active additive triangle must leave as one group of three. Limit: the contact list is given and "Autonomous agenda formation remains open." [ST-B031-022]. "The port sentence alone selects no rule for composing state updates." (Reversibility README.md:19)
- **Order.** Acyclicity gives a partial order. Limit: permission to connect copies is a hypothesis [ST-B030-018].
- **Direction.** Not from comparison: the sixteen records [ST-B031-007], the mirror of the nine-cycle [ST-B030-004], period three with "No orientation is selected." [ST-B031-012]. The least table that carries a direction has nine objects and fifteen positive pairs [ST-B031-009]. One incoming edge (Minimum.tex:101), or a chosen preparation [ST-B031-004], supplies it.
- **Who acts.** Which constituent carries the turn depends on what "composite" keeps [ST-B028-015]. A result cannot name its makers [ST-B030-005].
- **Novelty.** A K-state observer facing K+1 distinct report tails meets something new among the first K [ST-B028-026]. Limit: the update law is supplied; "No novelty follows from difference or change alone." [ST-B028-027].
- **Choice.** No study derives selection. In one interface a direct comparison of the participants is necessary; whether they make it "remains open" [ST-B028-033].

## What stays open

- "Exhibit an internally available distinction that both survives relabeling and rules out the reverse encounter under the same permitted operations." [ST-B028-025]
- "whether consistency across different targets follows from a more primitive account of interaction" (forced-third/README.md:75).
- Whether simultaneous replacement of mutually controlling values is admissible [ST-B030-054].
- Which crossings an internal charge can execute [ST-B030-019].
- Literal, signed or total-phase records [ST-B035-024].
- The return conditions and the four conditions of the nine: "Agreement has not been shown to imply them." [ST-B029-002, ST-B030-003]
- The unrestricted eight-equation case and the global minimum [ST-B033-003, ST-B034-004].

## Changes to the thread

1. **3.11 and gap 7 (too weak).** Add: "The form of the turn is derived from silence, consistency and activity. Consistent composition is acyclic. One round needs groups of at most three. Static data leave continuation, direction and schedule open, each with an exact counter-family. What stays open is occurrence and selection only." [ST-B030-012, ST-B034-006, ST-B030-015, ST-B031-021, ST-B029-023, ST-B031-007, ST-B030-055]
2. **Section 1 item 2 and 3.3 (my calculation M1).** The record states it: q(x+y)=q(x)+q(y)+B(x,y) (Reduction.md:29) and the carry [ST-B035-004]. New wording: "AND cannot be made by XOR of fixed readings. One comparison of two input-dependent expressions makes it."
3. **3.3 and gap 1 (too weak).** Add beside M3: "Invariance under the witness flips forces q=1 on every nonzero profile, and that is possible only in one cell (Reduction.md:31). Beyond one cell the least liftable order-sensitive record has four per profile, and its commutator is the comparison. A shared quarter-turn costs one data slot: n≤r−3." That this q is the fourth table of M3 is my reading. [ST-B035-027, ST-B035-028]
4. **3.4 (silent).** Add the commute-or-braid law from the table, before addition [ST-B035-016].
5. **3.3 (silent).** Add the three derivations of the cell, the counting test for closure, and the silent profile as the unique repair [ST-B030-040, ST-B030-028, ST-B031-016, ST-B029-014, ST-B034-011].
6. **3.9 (silent).** Add strict refinement, gains equal losses, the cycle criterion and the d−2 bits [ST-B030-006, ST-B030-009, ST-B030-051, ST-B034-010].
7. **3.10 (silent).** Add: comparison symmetry alone prices nothing; sign-only exchange can cost double in dimension [ST-B029-009, ST-B033-004].
8. **Section 1 item 1.** State the three conditions; without the zero diagonal AND also survives (REPORT.md:13).

## Joins to other families

- The core test: `Obelisk.recovery_iff_constant_on_fibres` is used in participation-trace, Prediction-Composition and relationship-quotient [ST-B031-025].
- Core v6: the carry locates the extra step of P5 and P6 (REPORT.md:180); the one-cell result is a converse to `otherness_eq_chiB` (relation/README.md:29); the one-cell record is Q8 (Reduction.md:51).
- Physics lines: counts give a patch of de Sitter space, yet free motion is not identified [ST-B029-050].
- Cost: order-rank bounds linear implementations only [ST-B028-020].
- The start: OTHERNESS.md's maxima 1, 10, 16 feed the parity studies [ST-B028-016].
- Outside literature named by the studies: Baumeler et al., Seven's orbit theorem, Frembs.
