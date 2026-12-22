# A mandatory small pair for all 24 rank-four patterns

Every putative realizing four-space contains the normal plane of at least one of **25,148 explicitly listed affine codimension-two flats** on the real 32 bits. Each normal plane uses at most 12 coordinates in total. Other directions in the four-space may be dense.

## Why a pair is forced

Use the conditional notation in [the earlier derivation](../../deficient/RESULT.md). In every rank-four pattern, the cell parity p belongs to Y+W, has odd mass and vanishing raw means. [any.py](any.py) and [compile.py](compile.py) enumerate all 128 shifts per pattern and retain the 1,792 pattern and word pairs satisfying these conditions. They yield 1,024 distinct (W,p) cases. In every one there is a set m of exactly four of the 16 local cells, annihilating W and entirely on one side of p. [Probe.lean](Probe.lean) checks a witness expressed as a product of two independent affine factors for each distinct case. The span of **all** such normals in a case has dimension four in 936 pattern and word pairs, three in 734, two in 122. They must all use the same linear embedding. The case-to-witness lists are in [modes.json](modes.json).

Lift the indicator to q on the raw input. Then E q = 0 and E(qz) = 0 since S=pL+M with W-valued L,M. The matrix E(qzzᵀ) is a sum over m of pLLᵀ+LMᵀ+MLᵀ; the other terms are annihilated. Restricted to m all columns of L and M belong to the even subspace on four points whose dot product has rank two. The displayed form factors through two copies of that quotient, so **rank E(qzzᵀ) ≤4**.

## Exhaustion on the actual fourth moments

Set H=E(zzᵀ), T(a)=E[(a·z)zzᵀ] and Q(a,b)=E[(a·z)(b·z)zzᵀ]. [prep.py](prep.py) computes all these from the original cover by parity of monomial unions. Write a for a·z inside a product. Every q either misses the origin, hence is ab (replace a(1+b) by a(a+b)), or includes it, hence is (1+a)(1+b). For ab the equations are T(a)b=0, rank Q(a,b)≤4. Its scalar parity follows by contracting the vector equation with a. In the second case the equations are (T(a)+H)b=Ha, aᵀHb=1 and rank(H+T(a)+T(b)+Q(a,b))≤4. No additional unknown directions occur.

[pencil.cpp](pencil.cpp) exhausts a up to the 384 signed witness permutations, which permute the four coordinate bytes as blocks. For the most significant byte, each of the four source bytes can be transported there. Reject a smaller image immediately and test all permutations that tie at the top byte. This yields exactly 11,251,321 nonzero representatives, independently counted by Burnside in [verify.py](verify.py). In the first case choose a minimum among all images of either normal, and in the second a minimum among all images of the three nonzero normals. Thus b≥a and respectively a+b≥a in the second case lose no orbit. Row elimination solves for **all** b and Gray traversal enumerates them. [pencil.log](pencil.log) records 25,834,348 and 22,188,530 pair tests, leaving 813 rows including duplicates. [verify.py](verify.py) independently recomputes every survivor against the cover using monomial sums. [count.py](count.py) expands each survivor by the entire symmetry group and deduplicates by unordered pair or two-plane as appropriate.

| Indicator | Rank 0 | Rank 2 | Rank 4 | Total |
|---|---:|---:|---:|---:|
| ab | 84 | 1,056 | 14,616 | 15,756 |
| (1+a)(1+b) | 0 | 464 | 8,928 | 9,392 |

[planes.json](planes.json) gives type, a, b and rank. This is necessary only. In particular the residual words with two-dimensional total normal span can still require two arbitrary raw vectors. [replay.sh](replay.sh) regenerates the calculations. The packed pair equations and enumeration are executable checks and written arguments. The Lean log covers the product change and witness checks only.

## Record loss

For q=(1+z₀)(1+z₁), toggle the entire four-face on positions 0,1,2,3 with all other bits zero. Every raw parity through degree three stays fixed. The detector E(q z₂ z₃) flips, changing rank E(qzzᵀ) from 2 to 4. On the two-target domain with future toggling of this same face the detector bit is necessary and sufficient for the rank decision (2 versus 4). [native.py](native.py) and [native.json](native.json) give the checked native face and repair receipts.

## Exhausting the common embedding when the normal span has dimension three or four

The dimension here refers to the span of the mandatory plane normals inside the four-dimensional raw prefix. All three ANDs and all their products keep the same raw chart. These are executable exclusions with the mathematical reductions below. The Lean checks cover selected identities and finite certificates.

[witness.py](witness.py) classifies the 1,792 words. For 734, two normal planes span a three-space. For 888, three normal planes can be ordered to give successive ranks 2, 3, 4. For another 48 exactly two planes span dimension four and at least one is of type ab. There are 122 other words.

[residue.cpp](residue.cpp) begins with the 813 representatives of a first plane and indexes the expanded list by any of the three nonzero normals on a plane. The second plane in a rank-three pair shares a nonzero normal with the first. Adjoining every such second plane and keeping rank three gives 175,672 spaces before the symmetry quotient and 13,507 afterwards. For rank four with successive growth, the third plane must meet this three-space in a line. Hence adjoining every plane sharing any of its seven nonzero vectors covers all the required four-spaces. This gives 6,267,487 spaces after row reduction and deduplication. The disjoint case uses every type-ab representative crossed with every plane in the expanded list, keeping rank four. There are 4,197,582 such tests, including repeats. No symmetry operation breaks the single common chart.

### The four-dimensional normal span

For each basis compute p,S,Q by expanding the products of its four linear forms against the exact target and then applying the Boolean subset transform. S requires moments through degree five. Q requires moments through degree six. These higher moments are admissible for the actual SAT function. An exclusion with these extra entries does **not** prove impossibility of matching just a spectrum modulo 32. Test all 2,485 possible W in this basis by the shared even equations and the two odd Gram tests from [the sparse study](../../deficient/RESULT.md). The quick filter bounds the gain from S over the affine evaluations on each parity side by two, since W has just two additional generators. Cases with support at most six were eliminated previously. The accelerated variant caches the admissible W list by p and the two residual S spaces on the two parity sides. The cache only shares membership decisions. Q and the simultaneous lift are tested anew on each four-space.

| Cover | Candidates | Beyond support six | Pass quick filter | Shared even systems | Even survivors | Odd survivors |
|---|---:|---:|---:|---:|---:|---:|
| Consecutive ranks 2,3,4 | 6,267,487 | 6,151,471 | 1,250,753 | 60,855,954 | 0 | 0 |
| Two disjoint planes | 4,197,582 | 3,858,715 | 306,691 | 15,143,815 | 218,760 | 0 |

The first row combines [the initial three million](screen.log) with [the remainder](tail.log). The second uses [the disjoint pass](disjoint.log) and [the odd test](odd.log). Every disjoint even survivor fails the refined odd inequality. The smaller even test uses exactly the same extension unknowns across all even relations. The odd test is a necessary bound, which suffices for exclusion. Candidate counts can overlap between the two covers.

### The three-dimensional normal span

[remap.py](remap.py) and [d3.py](d3.py) transport the 734 words into 90 cases under linear chart change, preserving p and W together. Set the first three normals equal to an ordered basis of the mandatory three-space. Try every one of the 168 labelings of each raw representative. Write d for the unknown fourth linear form. On each three-bit cell i let Pᵢ,Sᵢ,Qᵢ denote the unsplit mass, first moment and second moment. Necessarily

    Pᵢ = p(i,0) + p(i,1)
    Sᵢ·d = p(i,1)
    S(i,1) = Qᵢd
    S(i,0) = Sᵢ + Qᵢd.

A mandatory four-cell relation m is two vertical pairs, with labels i and j. The two labels have equal Sᵢ=Sⱼ=b. Write G=Qᵢ+Qⱼ. Let F be the extension A from the odd side when m is even, or M from the even side when m is odd. Let a be its vertical difference at i and c its horizontal difference between i and j on the lower face. The vertical difference is the same at j, since m annihilates W. With u∧v denoting uvᵀ+vuᵀ, summing the common equations on m gives

    G = b∧c + a∧(Gd)     for even m
    G = b∧(Gd) + a∧c     for odd m.

Thus G has rank at most four and its projection modulo b has rank at most two. When an opposite-side vertical pair k has the same W difference as i, then a=Sₖ, so G vanishes after projection modulo span(b,a). [third.cpp](third.cpp) checks these necessary conditions. Of 734 words, 610 fail by S equality or earlier and four more by the linear system for p(i,1). After all tests 108 labeled cases remain for 120 words.

In every remaining case the opposite-side evaluation is an isomorphism on W. Each horizontal difference c has a unique representation as a sum of opposite-side values of S and is therefore affine in d. The vertical difference a is fixed. [finaltri.py](finaltri.py) recomputes the small projections by a coordinate subset transform and imposes both displayed identities as appropriate in a **single** linear system on d, using two edges of the triangle. All 108 systems are inconsistent. [triangles.py](triangles.py) records subsets of 1 to 19 packed equations whose XOR is exactly the constant contradiction. [Triangle.lean](Triangle.lean) checks all 108 XOR certificates and the Boolean polarization identity. [Axiom log](trianglelean.log). The extraction of the equations from the cover and the coverage of the search are external to Lean.

### Combined conclusion

Of the 1,792 words this calculation rules out 1,670. Intersecting with the parent study's 688 survivors leaves 24 words in IDs 103, 183 and 198. Those have normal span two. No exclusion of those words is claimed here. [joint.sh](joint.sh) replays the common-chart steps after [replay.sh](replay.sh).
