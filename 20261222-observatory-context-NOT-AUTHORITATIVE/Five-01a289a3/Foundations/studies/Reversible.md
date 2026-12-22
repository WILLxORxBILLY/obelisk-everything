# What does it cost to preserve only the answers?

A written result of this synthesis, extending the fully visible recurrence in P036 and the reset calculation in J064. B013 and P033 allow the observer to ask for less than the full state. C031 motivates comparing a generated schedule with external intervention. O045 shows why the allowed tests matter. No external priority claim or Lean certification is made.

## Contract

A finite source X has a nonempty menu of total maps fₐ and a deterministic report h. Prepare any x. At any stopping word w of length at most T, including the empty word, require the answer h(f_w x) with certainty. One preparation per x must serve every stopping word. A simulator uses one permutation per input letter and one fixed final readout. Count all its states. There is no free age register, reset, postselection or discarded output. The chosen word is supplied, its history need not be recoverable. A second model allows density operators, one fixed unitary per letter and a fixed final measurement. Count the entire complex Hilbert dimension. Only a terminal measurement is needed.

Call two states equivalent at depth r when all reports on words of length at most r agree. Write Qᵣ for the resulting classes. Compute Q₀ by h and obtain Qᵣ₊₁ by recording h and the Qᵣ class after each letter. At each depth r≥1 there are two kinds of well-defined maps from Qᵣ to Qᵣ₋₁. The map π forgets the longest tests, keeping the same state. Each a sends a class to the class after fₐ.

## The exact recursion

Start at t=0 with one slot per class of Q_T. At step t let r=T−t. For each C in Qᵣ₋₁ set

    m₀(B) = 1
    mₜ₊₁(C) = max over g in {π} ∪ {a} of Σ over B with g(B)=C of mₜ(B)
    D(T) = Σ over C in Q₀ of m_T(C).

**D(T) is both the minimum number of classical states and the minimum complex dimension.** The π term matters. Slots already needed by shorter runs must still exist. The maximum matters because different commanded permutations can use the same destinations.

**Lower bound.** At step t take all states reached by words of length at most t. Group them by the Qᵣ class of the intended source state. Two groups cannot share a simulator state. Some common suffix of length at most r gives distinct answers. For the quantum model take spans of the supports of the reached densities. Two different groups have orthogonal spans. A distinguishing suffix pulls a measurement effect back to an effect with value one on one support and zero on the other. Its one and zero eigenspaces are orthogonal. This argument works pair by pair even when the suffix depends on the pair.

For any fixed g, the old groups mapped to C either remain in place under π or undergo the same permutation or unitary. Their distinct states, or independent orthogonal dimensions, add inside C. Each g separately gives a lower bound. Taking the maximum and iterating proves necessity.

**Attainment.** Maintain nested slot sets S₀ ⊆ … ⊆ S_T with the stated multiplicities. Keep old slots and relabel them by π. Add just enough slots of each type to reach the maximum. For each letter separately extend the already assigned injection from Sₜ₋₁ to Sₜ into one from Sₜ to Sₜ₊₁. Earlier assignments remain legal because forgetting one depth commutes with taking one step wherever both are defined. Among the inputs now requiring C, the already assigned ones use exactly that many distinct destinations of type C. Subtract their number from demand and capacity. The remaining inputs fit. At t=0 there are no earlier assignments. At the end complete each partial injection to a permutation by pairing its unused sources and destinations. Initialize each x at its Q_T slot. The final class labels in Q₀ give a fixed readout, also correct at all earlier stops by nesting. Permutation matrices on a basis indexed by the slots give the quantum upper bound. For T=0 the initial labels alone suffice.

A different probability law does not make two preparations orthogonal. B013's three-dimensional odd-cycle construction and qubit predictor do not contradict the result. Missing questions, hidden scheduling, approximate reports, disturbing measurements and outputs sent to an uncharged environment change the problem.

## What remains once every future distinction is known?

Let d be the first depth with Q_d = Q_{d+1}. The finite partition has then stabilized by recursion. Let F(s) be the cost of displaying the entire stable class at every possible stop up to s. For T≥d,

    F(T−d) ≤ D(T) ≤ F(T).

The first T−d updates of the partial recursion run entirely on the stable partition. Subsequent updates cannot decrease dimension because π keeps every slot. The full machine also answers h. This gives an exact infinite-horizon criterion. A finite reversible implementation exists for all words precisely when every induced command on the stable quotient is a permutation. Permutations suffice on the quotient. For necessity, repeat a non-surjection. On a fully observed n-state set a single map raises the total by n−|image| each step, since each missing output needs one persistent slot and the other outputs divide the entire predecessor mass. The same lower bound applies to that letter in the menu. Thus even a single missing class makes the lower bound diverge. This argument concerns the induced maps. A raw erasure confined to an invisible class can be free.

For example, take a star and its 40 other predecessors in J064. Read all 41 distinct graph labels and the cost over the settled star is 1+40T. Read only whether the input is settled and the quotient has two states. Its reset uses 1+T slots over the settled answer. Read only whether the graph has the same hub and the answer is constant, with cost one. The same update admits all three prices.

## The four-phase test

This is a new controlled composition using C031's slot pattern 0011. It does not assert the original quaternion system contains a shift register. Prepare any phase j modulo four and any n-bit queue. On an update advance the phase by one, discard the oldest bit and append the scheduled slot bit at the old phase. At specified open phases the input letter b instead sets the new bit. Both letters are always legal and have identical action at closed phases. Return the phase and oldest bit. Current reports have eight values. From n−1 steps onward the future classes are exactly all 4·2ⁿ initial states, independently of which phases are open. Their first n reports expose the queue.

For the full report let Uₜ(j) be the total number of slots at phase j, initially 2ⁿ. Every target queue has two predecessors for a matching last bit. At a closed phase half the targets have none and keep a slot each, the other half receive all the old mass. At an open phase the two input letters fill disjoint halves, each receiving all the old mass. Thus

    Uₜ₊₁(j+1) = Uₜ(j) + 2ⁿ⁻¹     if closed
                 2 Uₜ(j)         if open.

For k open phases per four-step cycle the four-step map at each phase is affine with multiplier 2ᵏ. For k=0 both full and partial costs grow linearly. For k>0 both have log₂ capacity growth k/4 bits per step, by the two-sided bound. With every phase open the partial cost is exactly 4·2^(T+1). Up to the last n−1 steps the slot counts double uniformly on full states. Whenever the remaining test length drops below n−1, the old classes are indexed by a visible prefix of length ℓ and the new ones by length ℓ−1. Each new prefix has two old prefixes mapping to it under forgetting and under each shift, so each slot multiplicity doubles while the number of classes halves. This also proves the formula when T<n−1.

For n=2 the attached code constructs both command permutations and tests every reachable source/simulator pair through the specified horizon. At T=8 the 16-state predictive quotient costs 76 reversible states under the fixed schedule, 160 when just phase 0 is open and 2,048 when every phase is open. Two open phases yield 368 or 379 according to spacing. The same asymptotic rate permits different finite prices. Asking for the full queue instead of the oldest bit changes the three corresponding prices to 80, 172 and 4,096.

[Code](../../lift.py) · [Counts](../../costs.json) · [Explicit machine](../../machine-1000.json) · [Native partitions](../../receipts/clock-tape.json) · [Independent small-machine comparison](../../exhaustive.json)

All 24,728 small contracts received constructed machines. A separate search with sorted binary readouts and all permutations tested smaller dimensions up to four, eliminating every smaller size for 19,762 cases and ruling out sizes through four for 4,966 further cases. Padding with unused fixed points makes a check at the highest excluded dimension sufficient. The general optimality proof is above. The native partition check uses all six schedules and 30 constructed machines. It does not prove the recurrence.
