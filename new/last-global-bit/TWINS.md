# Two shortest returns disagree even on whether 255 occurs

Use all generated profiles as callable F18 actors. The following are witness words, not a requirement to execute a loop. They refute recovery even after granting substantially stronger evidence than the static primitive data. In application order the native search finds

| | Actors | Moving case from mask 1 |
|---|---|---|
| A | **255**, 1, 8, 32, 254, 223, 41, 222 | 1 → 254 → 255 → 247 → 215 → 41 → 246 → 223 → 1 |
| B | **246**, 8, 1, 41, 254, 223, 32, 215 | 1 → 247 → 255 → 254 → 215 → 41 → 246 → 214 → 1 |

In B, 255 occurs as a state but **never as an actor**. Neither word repeats an actor. Both are the identity transformation on the entire probe space. On every launch they have exactly the same number of effective steps. For the same 16 launches, every step moves, with no repeated state before return. On each of those launches both words give identical ordered charges and identical pairwise comparisons among **all eight actors and all nine states**, including actor-to-state tests. Observations using external named probes at intermediate cuts are stronger. For example the first intermediate masks above differ.

[TwinMaps.obl](data/TwinMaps.obl) · [TwinGram.obl](data/TwinGram.obl) · [Native force and empty control](data/First.obl) · [Exact trajectories](data/twins.json). The empty word has the same complete map. Seeing eight actual hits rules it out but still leaves firstness open. The words are possible witnesses in the turn algebra. No symmetry-respecting scheduler is inferred.

## What an ideal meter of total movement knows

For a fixed word of nonzero actors let Pᵢ be the prefix map before step i. Pull the i-th actor back to rᵢ=Pᵢ⁻¹ aᵢ. Since turns preserve comparison, the hot bit on launch x is B(rᵢ,x). Knowing the total number h(x) of hot turns on **every** launch determines exactly the multiset of pulled-back labels. Indeed with N the size of the finite separated space,

    multiplicity(r) = −(2/N) Σ_x h(x) (−1)^B(r,x)     for r≠0.

Expand the bit as half of one minus its character. Any nontrivial character sums to zero by pairing probes differing by a vector it sees. The formula also recovers total word length by adding multiplicities. Ordered pulled-back labels would recover the word recursively by applying the already known prefix. The all-launch total loses order. For A and B it gives the same multiset {215,222,223,246,247,247,254,255}. An apparent 255 in this spectrum need never have been a physical actor. Direct inversion costs O(N²) signed scalar operations or O(N log N) using a binary Walsh transform after indexing by comparison coordinates.

## Eight is sharp

Consider any nonempty identity word of length m with distinct nonzero actors, all hot on at least one common launch. Let r be their span dimension and D the matrix of actor columns in span coordinates. Every vector of initial contacts is of the form Dᵀu and all such vectors are attainable by separation. The actual flags b satisfy

    bᵢ = (Dᵀu)ᵢ + Σ_{j<i} B(aᵢ,aⱼ) bⱼ.

The triangular transformation is invertible, so attainable flag vectors form a subspace of dimension r. Identity requires Db=0 on it. Hence 2r≤m. On an all-hot launch the sum of the columns is zero.

If m≤7 then r≤3. At ranks one and two the supply of 2^r−1 distinct nonzero labels is already below 2r. At rank three, six distinct columns omit exactly one nonzero vector, so cannot sum to zero. Seven columns use every nonzero vector. The number of unordered hot pairs in that three-space is zero or twelve. In the nonzero form the radical has dimension one, leaving six nonradical vectors each with four neighbours. Summing the flag equations when all flags are one gives odd parity on the left, zero initial parity and even pair parity on the right. Contradiction. This bound needs neither an imposed shortest history nor a simple path. It certifies the severity of the counterexample.

## Construction for every hot target

In any separated binary alternating space of finite rank at least eight with a quadratic refinement Q, prescribe a candidate actor c and launch x with B(c,x)=1. Even with these prescribed, two such eight-step returns exist. One starts at c, the other omits c.

Choose a,b,d mutually silent, independent, of unit charge, each meeting c and silent to x. To construct them, work in the perpendicular complement of the hot plane spanned by c,x. Its dimension is at least six. Obtain a singular u from two planes by summing a unit-charge vector from each. Split off a hot plane containing u. In its remaining complement (dimension at least four) repeat for v. Split off a plane containing v. In the remaining space of dimension at least two choose w=0 if Q(x)=1 and a unit-charge w otherwise. Such a vector exists in every hot plane by polarization. Put a=x+w, b=a+u and d=a+v. The three are independent by their x component and the independence of u,v. They meet all the stated tests. The four labels c,a,b,d are independent.

Use the four-bit masks below with least significant axis c followed by a,b,d.

    A   1  2  4  8  3  9 14 11
    B   7  4  2 14  3  9  8 13

Here the second row is the coordinate spelling of the native search result. Their verification is a finite algebraic proof. The comparison on coordinates is the star with centre 1 and leaves 2,4,8. For each row, start m=0 and for each actor t replace m by m+t if and only if f(t)+B(t,m)=1. For each of the four coordinate functionals f the final m is zero. This recurrence is linear in f, so the maps agree on the entire ambient space even when the span is degenerate. The pulled masks are respectively (1,3,5,9,13,7,5,11) and (7,3,5,9,11,1,5,13). They have identical multiplicities and every one meets the prescribed launch, whose functional on the span reads precisely the first coordinate. The two actor lists have equal comparison matrices and their charges agree position by position (including if Q(c)=1). Adding the successive hot actors to the launch therefore preserves equality of all internal comparisons and charges across histories. Their partial sums are distinct up to the final zero.

[twins.py](twins.py) searches basis-normalized words, then isometries preserving the gate multiset, and embeds the result by testing the native contact rows. The finite rank-four search is a construction, not a count of all witnesses. The general minimality argument is independent of it. On the cube the code checks all input trajectories and the 17×17 matrices on all 16 fully moving probes.
