# What the original six turns can distinguish

Start with a minimum reading of the fifteen edges. Require recovery and distinguish the two orders of every active pair. Test transport of active products **only** by the six edges inside $A=\{0,1,2\}$ and $B=\{3,4,5\}$. These are the six doubled gaps of the [seven-point bank](../six/Incidence.lean). We quantify over the two readings per direction in this table. There is no group, no associativity test and no return hypothesis.

## Four answers with the same six turns

Choose orientations $e_{ji}=-e_{ij}$ and start with $e_{ij}*e_{jk}=e_{ik}$. Change the sign only for **two crossing inputs**. Their output is internal. Reverse the output according to one bit $a$ if it lies in $A$, and one bit $b$ if it lies in $B$.

These are exactly the four cases up to independent renaming over the fifteen fixed labels. The six internal turns are identical in these four representatives. Even the entire histories using only these six actors are identical. A mixed actor distinguishes them.

| $ab$ | Triangles of type AAA or BBB | AAB | ABB | Carrying directions | Least faithful group |
|---|---|---|---|---:|---|
| 00 | quaternion | quaternion | quaternion | 15 | 64 |
| 01 | quaternion | quaternion | dihedral | 6 | impossible |
| 10 | quaternion | dihedral | quaternion | 6 | impossible |
| 11 | quaternion | dihedral | dihedral | 6 | 32 |

The triangle names refer to their [individual universal groups](COMPLETION.md). Exchanging the names of the two blocks identifies 01 with 10. Neither admits a symmetry **of itself** exchanging the blocks.

## Derivation

Write $d_{ijk}$ for the sign change relative to oriented concatenation. Order separation says $d_{ijk}=d_{kji}$, since reversing the directed path already reverses the answer. Turning twice by $jk$ on $ij$ has bit $1+d_{ijk}+d_{ikj}$. Write $E(i,j,k)=d_{ijk}+d_{ikj}$ for the failure to flip.

The standard turn by $uv$ swaps the two sites, with an endpoint sign as in [Oriented](Oriented.lean). Relative to this turn the new turn adds a symmetric sign $s_{ij}$ on each input edge. It is zero on $uv$ and disjoint edges, and $s_{iu}=d_{iuv}, s_{iv}=d_{ivu}$. Subtracting the standard transport equation leaves, with $\sigma=(uv)$,

$$d_{ijk}+s_{ik}=s_{ij}+s_{jk}+d_{\sigma i,\sigma j,\sigma k}.$$

This is [Axial.Turn](Axial.lean). The opposite actor gives the same test because its extra sign is the comparison bit, additive across the active product. This coordinate translation is by hand. The following reductions are proved in Lean.

1. Using $u,i,v$ in the equation forces $E(i,u,v)=0$ for every internal actor. Adding two equations that interchange $j,k$ shows that $E$ is invariant under internal swaps. On a mixed actor it can depend only on the block of $i$. [Axial.ticks](Axial.lean) gives the two surviving bits by explicit permutations.
2. The two-bit change described above has exactly these failures to flip and satisfies the six tests. Subtract it from $d$. The remaining function on triples is symmetric, since both endpoint reversal and interchange of the last two sites preserve it.
3. A path ending in an internal edge has equal bracketings by transport. This holds for the remaining function by subtraction. For each four-set, at least two of the last three sites lie in the same block. Symmetry puts those sites last without altering the four-term equation. So all such equations hold for the remaining function. Its values on triangles at site zero give the required edge renaming. [Axial.normal](FourCases.lean) proves the resulting normal form. The two bits are read off by squaring turns and cannot be removed by an edge renaming.

## One decisive comparison

With $x=e_{03}$, $y=e_{31}$ and $z=e_{14}$,

$$(x*y)*z=(-1)^a e_{04},\qquad x*(y*z)=(-1)^b e_{04}.$$

Under just the stated six tests, the following are equivalent.

* This single comparison agrees.
* All paths agree.
* A lifted permutation can exchange the two blocks.
* $a=b$.
* A faithful group realization exists.

[Witness](Witness.lean) proves the first four in orientation coordinates. The [path construction](COLOURS.md) gives the last equivalence. Indeed an exchange must preserve the failure to flip, interchanging the two bits. When they agree the permutation $i\mapsto i+3\bmod6$ lifts after undoing the renaming. For unequal bits, exactly the alternating paths fail. There are $2\cdot3\cdot3\cdot2\cdot2=72$ out of 360. [Four.obl](native/FOUR.md) performs the particular comparison above and realizes 11 on two wires by removing the final wire of 00.

## What symmetry and one more turn buy

Within-block permutations always lift in the displayed representatives. Every individual direction can therefore be moved in **all four** cases. Transitivity on the six internal directions requires an exchange and leaves 00 and 11. The former has a central fourth root of the sign. The latter admits the [order-32 shared-sign product of two quaternion groups](../six/TRANSPORT.md). In that model the two internal triples commute across blocks, share the sign, and generate all 32 elements. The comparison of all 30 readings requires distinct images, so this size is minimal.

Even **one** mixed actor carrying all active products forces 00. Its local tests see both types AAB and ABB, so both bits must vanish by [Triad.local_transport](Triad.lean). Conversely 00 passes every turn. This conclusion concerns the two readings per edge. In the [all-lifts problem](../six/TRANSPORT.md) an extra mixed direction instead forces collapse of order distinction. The difference in quantifiers is essential.

The four tables concern distinguishable readings of the same active construction. No added instruction chooses one of them or schedules a firing.
