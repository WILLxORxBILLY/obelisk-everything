# When the third reading becomes a return

A binary alternating pairing B gives each vector x its reading against all probes. For a nondegenerate pairing, the **unique** reading that disagrees exactly where the readings of x and q differ belongs to x+q. The reversible action of question q on x is the symplectic transvection

    T_q(x) = x + B(x,q) q.

Every such action is an involution preserving all pairings. The answer to a question and the update of a state have different types. In particular, Tₓ(x) = x while x+x = 0. This reconciles a self-return with the fourth, silent reading.

## One plane and its extensions

For a nontrivial nondegenerate binary alternating space the following statements are equivalent, even at infinite dimension.

1. Every distinct pair of nonzero vectors satisfies T_q(x) = x+q.
2. Some nonzero q moves every nonzero vector except q itself.
3. Every permutation of the nonzero names respects the action.
4. The space consists of 0, p, q, p+q with B(p,q) = 1.

Indeed, if the kernel of B(q,−) contains only 0 and q, choose p with B(q,p)=1. Every vector outside the kernel enters it on adding p. Thus these are all four vectors. The zero space passes the all-pairs test vacuously. A nondegenerate alternating binary space of dimension one is impossible.

An **anonymous output** on even one distinct pair means a nonzero result fixed by every permutation of all nonzero names preserving that unordered pair. It exists precisely in one plane and must be the third vector. If a deterministic interaction respects every renaming and one reversed pair gives the same result, it must be the transvection everywhere on the active names, including the diagonal. See [Plane](Plane.lean) lines 25–82 and 103–138 and [AnonymousPlane](AnonymousPlane.lean) lines 24–145.

Every larger space contains the same four-profile algebra locally on each positive pair. Every nonzero axis has both kinds of distinct partner. The following periods concern the **operators on the whole space**. Individual vectors may return earlier.

| Inputs | Two outputs Tₚ(q), T_q(p) | Do the operators commute? | Order of TₚT_q |
|---|---|---|---|
| p=q | p, p | yes | 1 |
| p≠q, B(p,q)=0 | q, p | yes | 2 |
| B(p,q)=1 | p+q, p+q | no | 3 |

A permutation of active names preserves the action exactly when it preserves B. Any pairing-preserving permutation of the full space also fixes silence and preserves addition. The conjugation law Tₚ T_q Tₚ = T_{Tₚ(q)} gives the third period. See [Transvection](Transvection.lean) and [SymmetryPeriod](SymmetryPeriod.lean).

## The actual v6 charges

[NativePlane](NativePlane.lean) imports the v6 theorems on chiB, neutral charge and fusion. In probe order X, Z, XZ it identifies the readings of X, Z, XZ and 0 with the exact rows 011, 101, 110 and 000 of the anonymous study. It proves that the charge addition reads as row XOR. The native operation conditionally adds q exactly at a positive comparison. Its restriction to active charges is the anonymous return. For each positive ambient pair, the earlier embedding now intertwines this operation with the ambient transvection, including zero. It fills the whole space precisely in the one-plane case.

## How far a single linear cycle can reach

Let V be finite and put Q(x)=B(x,Jx) for any linear J. Call a point positive if Q(x)=1. Define P(u,v)=B(u,Jv)+B(v,Ju). The four Q-values at x, x+u, x+v and x+u+v sum to P(u,v) modulo two. A nonzero P gives a choice of u,v with at most three positive points per quartet. Summing over x counts each point four times. If P vanishes, Q is linear, so zero or half the points are positive. Therefore **at most three quarters of V are positive**. This estimate uses bilinearity alone. See [QuarterBound](QuarterBound.lean).

Now assume B alternating and J²=I+J. Each nonzero orbit is a triple x,Jx,x+Jx with all three comparisons equal to Q(x). [CycleIndex](CycleIndex.lean) constructs representatives using an arbitrary finite ordering. [OrbitBound](OrbitBound.lean) counts three positive points per active triple. For disjoint triples the upper bound in dimension eight is 64.

For a complete such spread write k for the number of active triples and r for the dimension of the radical of P. The integer sum S of the signs (−1) raised to Q(x) satisfies

    S = |V| − 6k,       S² = |V| · 2^r.

To square the sum, group pairs by their difference v. If v lies outside the radical, translating x by a vector pairing to one under P reverses the sign product. In the radical Q(v)=P(v,Jv)=0, so every product is one. Exactly the radical contributes. The finite implications in [Spectrum](Spectrum.lean) give the full list below. [Realizations](Realizations.lean) proves that every row occurs on the same nondegenerate eight-dimensional form, the sum of four paired determinants.

| Polar radical dimension | Polar rank | Positive points | Active triples | Four-bit blocks for J |
|---:|---:|---:|---:|---|
| 8 | 0 | 0 | 0 | 0,0 |
| 6 | 2 | 192 | 64 | 1,0 |
| 4 | 4 | 96 | 32 | 2,0 |
| 2 | 6 | 144 | 48 | 2,1 |
| 0 | 8 | 120 | 40 | 2,2 |

The least-significant-bit-first column lists for block types 0, 1 and 2 are (4,8,5,10), (4,13,5,14) and (2,3,8,12). Their sign sums are 16, −8 and 4. Taking two independent blocks multiplies the sums. In particular the second row gives S = −128 and k = 64. The single-linear-cycle hypothesis is essential to this classification. It does not apply to arbitrary partitions of the nonzero points into binary lines.

## Provenance and verification

Two files are unchanged dependencies. [AnonymousThird](AnonymousThird.lean) is Third.lean from the [anonymous-charge session](codex://threads/01a26759-4efe-76b1-b0b8-2292d8568d7c), visualization directory stress, main report line 6380. It proves the permutation argument, diagonal, return and row identities. [BlockDeletion](BlockDeletion.lean) is the earlier edition’s checks/block/BlockDeletion.lean. It supplies plane rank and the concrete charge embedding. The v6 imports at b52ee00427ee9f7ac1e694f1b616ac3aac4450c8 include core/ObeliskV6/Bridges/ConstitutiveDistinctions.lean lines 762–785.

The earlier minimum-recovery/relation/OneCell.lean line 50 already characterized when direct positivity equals distinguishability among active profiles. The witness study already pairs witnesses by addition. Here we identify the anonymous operation and its exact permutation group, derive the period distinction and connect them to the actual native charges. The spread study supplied the explicit block examples and the counting question. This supplement proves the bound, classification and realizability directly in Lean. These are local scope statements, with no claim of literature priority.

Run `./replay.sh` with the existing pinned v6 checkout at `$HOME/Developer/obelisk-v6` or set `V6`. It uses Lean 4.36.0, compiled v6 and Mathlib packages, fresh local objects, a single worker and warnings as errors. [Replay evidence](replay.log) records file hashes and axiom reports. The import order is AnonymousThird, BlockDeletion, Transvection, Plane, AnonymousPlane, NativePlane, SymmetryPeriod, QuarterBound, OrbitBound, Spectrum, CycleIndex, Realizations.

The final replay also includes [two orbit tests](OrbitTests.lean), [the zero-or-six rule](OrbitCount.lean) and [the exact recovery criterion](Answer.lean), in this order. See [the comparison table](OrbitNotes.md) and [the coordinate identification](../../tower/README.md).
