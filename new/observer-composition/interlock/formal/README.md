# No nonconstant quotient survives static assignment of live turns

[Lean](Quotient.lean) · [Axiom log](verify.log) · [Exact finite proof](check.py) · [Counts](checks.log) · [First-activation service](../../encounter/First.md)

## Statement

In the Report 51 first-activation service, include **both** directions of travel. Each of the 56 directed contact proposals defines a total transformation on reachable ordered cuts. It performs its authorized update or leaves the cut unchanged. Include a separate silent label if desired.

Take any quotient of those cuts respecting all 56 transformations. Use any number of raw physical slots with the alternating binary grade law. Every directed physical contact is available, including both orientations. Assign each to an arbitrary fixed proposal label or to silence, with repetitions allowed. Require one decoded cut class after each raw contact, correct for that assignment from every legal physical representation. Each target class must have a representation. It suffices to cover labels 01 and 02 among the physical assignments.

**The only possible quotient has one class**, in each bank separately. Thus even a single nonconstant observation demanded under all future proposals is impossible in this model. Indeed, identify two service states if every word yields identical demanded observations. This equivalence respects all proposals. A physical implementation with the same responses on all words and static coverage of every proposal would give a decoded class on each reachable physical representation.

The requirements permit an arbitrary initial encoding and a many-to-one decoder. The representation domain can be smaller than the space of physical rosters. It must be closed under the directed contacts. Any correlated physical work state carried by additional grade slots obeys the same proof. The result concerns stepwise execution. A protected multi-turn block, dynamically interpreted raw actions, an unobserved external record or a restriction on physical contact order changes its premises.

## Two identities that survive all encodings

Let $R_{ij}$ mean a raw turn from i to j, acting on the current physical grades. Repeating it twice gives identity. Alternating it with $R_{ji}$ six times also gives identity, by the grade hexagon even when both endpoints miss. Raw turns with disjoint endpoints or a common actor and different recipients commute. All these word equalities pass through any common closed decoder. Lean proves the underlying raw identities in arbitrary slot types and grades.

Call a directed edge of label a *isolated from b* if b does nothing at both endpoints. Here a is an involution exchanging those endpoints. The six alternating proposals a,b,a,b,a,b carry one endpoint to the other. Thus if opposite physical directions have labels a,b, such an edge must collapse in every implemented quotient. The same argument covers a silent b.

The [checker](check.py) constructs the full directed service from the 73 pairs of fourth walk counts, independently of the Report 51 reachability code. It verifies all inverse edges and checks all 3,080 ordered pairs of distinct proposal labels for each bank. Each pair has an isolated edge. For example in U use prefix 34, then a = 01 and b = 10. In E use prefix 32 27 07 23 32. In each case 01 exchanges two states at which 10 does nothing.

## Why even a much coarser answer fails

Select raw pairs serving 01 and 02. If the reverse of either selected physical arrow has a different assigned label, take the first isolated edge found by the checker for that ordered label pair. Its endpoints must coincide in the quotient. The computation needs only six distinct forced identifications in E and eight in U to handle all these cases. Imposing **any single one** forces the universal equivalence.

Otherwise each selected pair can be oriented freely with the same decoded effect. They are distinct unordered pairs since the assigned labels differ. If they intersect, choose the common slot as actor. Now they commute, just as they would for disjoint pairs. At the launch both 01 and 02 are granted, and each is refused immediately after the other. Commutation therefore identifies the two launch children. This single identification also forces the universal equivalence.

Here is the finite proof rule. Start by identifying the specified pair of cuts. Each time two equivalence classes merge, enqueue the images of their two representatives under each proposal that moves either one. Every such identification follows from compatibility. The other proposals fix both. There are at most $N-1$ successful merges and the queue drains. In every case the routine ends with one class. The trivial quotient is implemented by a constant decoder. No assumption of eventual scheduling enters.

## General limit on what a fixed interpretation can retain

Lean also checks a stronger structural lemma for targets in which no two distinct labels have alternating product of cube identity on the whole target. The isolated edges just verified imply this premise for the unquotiented service, including silence by reversing the order in the same argument. An arbitrary coarsening need not preserve that premise, which is why the finite proof above treats coarsenings separately.

In such a target opposite physical directions always have equal labels. Therefore all assigned transformations commute, by freely orienting two physical contacts as above. An action that fixes the decoded answer at a cut fixes it throughout the orbit. This follows by commutation and invertibility. Lean proves the one-step pullback and the following local conclusion.

**Only an isolated two-vertex component of the initial physical comparison graph can have any effect.** A miss fixes the physical state. For a hit between i and j, take any third k incident to i or j. If k hits both, turn k onto i to make i and j miss. If k hits i alone, turn i onto k first, so that k hits both. The case of k hitting j alone follows by reversing the roles of i,j. Pull back along the one or two turns. The original action also fixes the decoded answer. This is the theorem `neighbour`. It holds on every representation. Both E and U start with every degree above one, so every possible first action fixes the decoded launch. Induction on words makes the entire decoded orbit stationary.

For a general launch with m isolated hitting pairs, every other assigned action fixes the whole decoded orbit. The two orientations of each remaining pair agree and square to identity. At most $2^m$ decoded points are reachable. The bound is sharp in this broader class. Each isolated pair moves on a hexagon with its two colours flipped by either orientation. Separate components stay orthogonal because every new grade remains in its original component span. Decode the m colours as independent bits, assign each isolated contact its bit flip and every other contact silence. Distinct flips or a flip paired with silence do fail the alternating cube identity. This construction realizes the stated general maximum.

## Replay and scope

With Lean 4.36.0 run `bash verify.sh | cmp - verify.log`. It compiles the supplied Report 51 Cycle.lean from a temporary directory. The 14 checked declarations cover the raw equalities, the isolated-edge test, descent of orientation equality and commutation under the stated label separation condition, and the impossibility of any effect in the presence of an incident third slot. Run `python3 -B check.py | cmp - checks.log` for the two reachability and forced-coarsening calculations. The universal coarsening argument and the sharp disconnected example are written proofs.
