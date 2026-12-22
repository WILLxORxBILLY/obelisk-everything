# Can two absences distinguish?

[Rotate the comparison table](index.html) · [Vector](split.svg) · [8100 px](split.png) · [Lean and finite checks](check.log)

## The Cancellation Theorem

Use a binary table B and fix an actual pair p,q. Write D(t) for whether B(t,p) and B(t,q) differ. At any existing x the required answer Rₓ(t) is B(t,x) where D(t) is false and its opposite where D(t) is true. This is the only answer that would differ from B(t,x) exactly on D. A failure means no existing y supplies these answers. No hypothetical position enters the domain. All statements compare answers within one table. No shared carrier across systems, time or physical act is inferred.

At every existing t,

    [Rₓ(t) ≠ Rᵧ(t)] = [B(t,x) ≠ B(t,y)].

This follows because flipping both answers leaves their disagreement alone. It holds even without symmetry, a diagonal convention, finiteness or minimality. See [absent_iff and cancel](Absence.lean). When x and y fail in the same context, their difference is an actual pair question. In a symmetric table it can be read as a test on positions. It adds no discrimination beyond those original answers. If two failure contexts differ the masks need not cancel.

## The Finer Distinction Theorem

Take failures with different actual profiles. Either an original probe outside D distinguishes them, or their difference is a strictly smaller nonempty witness set inside D. Equality with D would make them partners, contradicting failure. This is [finer_or_visible](Absence.lean). It gives no reason why different failures cannot coexist. In particular the first alternative remains possible even for minimal D.

## The Two Absences Theorem

Use ordinary inequality on A,B,C,D and the pair A,B. Every pair has an exact exchange. The witness set {A,B} has no smaller nonempty distinction. C and D are both unmatched nonwitnesses. Their required rows are 0001 and 0010 in A,B,C,D order. Their shared split is 0011. Swapping C and D preserves the table, the defining pair and this split. No invariant choice between C and D follows. See [Four.lean](Four.lean).

## The Recovery Threshold Theorem

Every entry below applies [Obelisk.recovery_iff_constant_on_fibres](Recovery.lean) to the specified reading and target. A decoder exists exactly when equal readings imply equal targets. A decoder is a mathematical factorization, with no observer assumed. Fix the defining pair and count distinct profiles. m is the number of failures. The tests of at most one and at most two apply without a finite bound. For an empty input domain the result is vacuous.

| Inputs | Reading | Target | Equal-reading test and minimum repair |
|---|---|---|---|
| One failing x | Failure flag only | Rₓ | [flag and minimum](Absence.lean) give recovery iff m ≤ 1. Any repair must distinguish all m failing profiles. For finite m ≥ 1 the least unrestricted label count is m, attained by the original profiles. |
| Two distinct failing inputs | Only the fact there are two selected failures | Their disagreement function | [Threshold.two](Threshold.lean) gives recovery iff m ≤ 2. For m ≥ 3 compare (x,y) and (x,z). Their targets differ. [pair_repair](Threshold.lean) gives the coarsest repair, the class of pairs with equal original difference. |
| Failure C or D | Any record invariant under the C,D exchange | The individual required row | [invariant_collision and one_bit](Four.lean) show a collision at probe C. One named bit B(C,x) suffices if a name may be marked. That marking is extra information. |
| Original position t | One fixed original comparison B(t,u) | Shared split 0011 | [no_single and two_suffice](Four.lean) give an explicit collision for each u. For u=A, B and C both read 1 but have opposite targets. Two readings B(t,C),B(t,D) suffice by disagreement. Minimum total cost is two original probes. |

Distinct targets cannot be merged in a sufficient reading. Grouping equal targets attains this lower bound. This is the fibre theorem applied to the repaired reading, with no claim about physical availability of that reading. In particular the split is already determined when the pair of failures is unique, while evaluating it at an unknown t using original probes is a different task.

## Replay

Run ./check.sh in this folder with Lean 4.36.0 and Python 3. The recovery source was copied verbatim from the read-only v7 core. The other Lean files import only this source and each other. All compile with lean -j1 -DwarningAsError=true. The finite check enumerates labeled symmetric zero-diagonal tables with distinct rows on two to six names, counting each different nonempty D once per table. The proof does not rely on enumeration. viewer.cjs tests twelve views using Playwright, with PW_PATH and CHROMIUM if needed. The tetrahedron is a layout of the original four positions. The two calculated rows are not new vertices.
