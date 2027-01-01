# How much charge storage does the signed route need?

The [new six-phase result](https://github.com/WILLxORxBILLY/obelisk-everything/blob/32ceeb8072a9f67428e4314a2840764e1cc26965/new/joint-acquisition-frontier/delayed-production/SIGNED-LOCAL-ROUTING.md) proves that any observable commuting with all six signed rotations on the bare carrier is scalar. It asks for the price of compensation. Here is an exact answer **on the routed paths**, for a diagonal additive conserved quantity. This real-valued charge is an additional hypothesis. F5 charges and the binary quadratic refinements of [the contact proof](native/Theorem.md) do not supply it.

## Force on the prefix bank

Supply orthogonal target phases p with charges qₚ, and read-only actor and control basis states left unchanged, with diagonal charges. Supply a single auxiliary register with Hermitian charge and the same independent initial state on every input. Require ideal target basis phases on every prefix of the 36 issued steps, including the start. Each actor setting has one fixed unitary on target and register preserving total additive charge. It may act arbitrarily outside occupied paths. No outside tag, compensator or clock register may exchange charge. An external schedule and the ability to perform the resulting unitaries are supplied.

The admitted observations are the eight logical paths with arbitrary prefix cuts, controls X,Y and start a∈{0,3}. At each cut compare the pairs (a,p). Grouping by present p alone hides the initial charge when q₀≠q₃. For instance at p=0 the start 0 and the first visit from 3 require different compensations. Relative to an initial sharp charge b, the supplementary value forced at every cut is

    w(a,p) = qₐ − qₚ,      battery charge = b + w(a,p).

The same requirement applies to every occupied initial spectral component separately. Applying the force test to all cuts pools the required values across times, using one fixed spectrum. On the source route both starts visit all six phases even with the controls fixed at 00. The replay also checks that no path ever occupies the negative reverse leg at an issue.

**Theorem.** The minimum auxiliary dimension for the prefix basis service is

    L = |{q₀,q₃} − {q₀,q₁,q₂,q₃,q₄,q₅}|,

where subtraction takes all pair differences. Exact coherent logical Toffoli is possible iff q₀=q₃. When possible the same L suffices, the auxiliary returns exactly and is immediately reusable. When q₀≠q₃ and the register starts sharp, the optimal worst-case half diamond error on the logical channel is 2/3, even allowing subsequent output-only recovery.

**Necessity.** Choose any occupied initial spectral value b. On each fixed basis path, input components of different total charges remain orthogonal. Projecting on an incorrect target phase commutes with total charge, so zero probability of any such phase forces zero separately in each component, also for a mixed preparation by positivity. Since actors are unchanged, conservation forces b+w at every cut on that component. Distinct values need orthogonal subspaces. This gives L even if the initial state was coherent across several charges. At the output, a perfect channel on arbitrary logical superpositions requires identical final environment states, including a purification if needed. This follows by testing the two relative phases of every pair. Conservation of the mean would then force the same transfer for every input. The three transfers are 0 and ±(q₀−q₃), giving the criterion. Already one unchanged and one changed input suffice for impossibility.

**Construction.** Use one level per required value with b=0. A common offset can make them nonnegative. For each actor j let u=j+2, v=j+1 mod 6. For every w in the register with w′=w+qᵤ−qᵥ also present, rotate

    |u,w⟩ ↦ |v,w′⟩,      |v,w′⟩ ↦ −|u,w⟩.

Fix the remaining vectors. These are disjoint pairs of equal total charge. On every prescribed hit both levels exist by definition, and the reverse leg is unoccupied. Induction gives the prescribed phase, sign + and charge transfer on all 296 cuts. The controlled versions are block diagonal in the actual actor. The inverse is the reversed list of adjoints with the register retained. At equal logical charges there is only one final tag, proving clean coherent reuse. An inverse cannot restore discarded inter-sector coherence.

**Error.** At unequal charges a sharp start makes the three final classes orthogonal, of sizes 6,1,1. Tracing the level in this construction is exactly pinching by the three transfers followed by the ideal gate. The three Fourier combinations of one representative per class give identical reduced outputs for *any* realization with a sharp start. Thus the [pinching lower bound and matching phase average](branches/Feedback.md) give 1−1/3. This is a full-channel statement. Reading only the Boolean answer cannot see this loss. The error claim does not optimize over coherent battery preparations.

## Costs and boundaries

* On q=(0,1,2,3,4,5) the set is the nine integers from −5 to 3. A half-turn-degenerate assignment (0,1,2,0,1,2) costs three levels and allows clean reuse. A scalar charge costs one. For the six phases the worst L is 11, attained by (0,3,5,1,7,9). Two six-element translates must share zero.
* Count 36 issue slots with fixed actors and at most L disjoint plane rotations per actor setting. The joint space has dimension 6L excluding controls. Fixed binary storage of a sharp transfer takes ceil(log₂ L) bits. The minimum **auxiliary dimension** prices a tensor factor with its own charge spectrum. A redefinition of the target code or an unconstrained external reservoir changes the problem. Computing L for rational charges uses twelve differences and equality checks. No energy scale or physical duration follows.
* In general use the union of attained prefix differences for any such forward-only path menu avoiding the reverse legs. Conservation gives the same lower bound and the same construction works. If each logical path returns its initial target charge, concatenation adds no spectrum. If a path has a net transfer, a later path must be priced starting at the actual level, including every intervening prefix.
* [Exact enumeration](charge.py) reads the [independently replayed source register](logs/hex.json), tests the signed permutations on the entire extended basis and both directions of every path, and checks four named cases and the full ternary charge cube. [Log](logs/charge.log). This is an extension in linear algebra. It assumes no physical mechanism that selects an act or prepares a compensator. The earlier non-scalar obstruction for the bare six-dimensional representation remains intact.

## How much coherence can a finite supply buy?

Assume Δ=q₀−q₃ ≠ 0. Relax to one test, the off-diagonal element between the two moving inputs (X=Y=1), retaining perfect basis paths on the whole bank. With initial battery spectral support S let m be the largest number of consecutive members of an arithmetic progression of step 2|Δ| contained in S. Allow unused levels in the battery. Then the maximum modulus of the surviving coherence factor is bounded above by

    cos(π/(m+1)).

This is sharp as a function of m. It prices initial coherence separately from total available storage. The number of levels required for a prescribed support S is exactly |S + {q₀,q₃} − {q₀,…,q₅}| by the same prefix argument, using the same paired construction on that larger set.

**Proof.** Purify the initial supply. Write a_b for the norm of its b spectral component, so Σ a_b²=1. For the two moving inputs these components finish at b+Δ and b−Δ respectively. Their total overlap therefore has modulus at most Σ_b a_b a_(b+2Δ), with absent components zero. Split S into disjoint chains of that step. On a chain of length l the quadratic form has matrix 1/2 on neighbour edges. The l sine vectors with entries sin(πki/(l+1)), 1≤i≤l for k=1,…,l, have distinct eigenvalues cos(πk/(l+1)) by the sine addition formula. The Rayleigh bound gives the claim. Choose a single length-m chain and use its normalized positive first eigenvector as amplitudes. The same extended rotations give no extraneous phases, attaining equality. Thus the best trace distance on the equal superposition of this moving pair, under this support-length budget, is (1−cos(π/(m+1)))/2. The other six inputs retain their original level distribution. For this single-chain construction their tags are orthogonal to the moved tags. Optimizing this one test alone can lose every coherence across the two groups. This is a further reason to require the whole service at once.
