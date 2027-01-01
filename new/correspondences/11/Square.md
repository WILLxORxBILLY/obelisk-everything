# 3 · The selected square and the archived field

Use the actual columns
$$B_6=(36,20,11,4,2,1),\quad B_8=(22,41,73,134,97,146,148,104).$$
A list denotes a binary linear map, with the first entry the low bit column. Compare by dotting the mapped input with the other input modulo two. [Route6](Route6.obl) and [Route8](Route8.obl) start with the original Origin model headers. They check both installed PairFold frames E and U, the outcomes on all basis directions of every selected turn (just the first edge at rank six), all 16 cross matrices each and the 512 archived starts. The original matrices, trace, tap offsets and stored profiles are checked by the predecessor replay. The rank-eight proposals use actors 32,64,32,64 in order. E and U are different rosters for the same comparison, with independent permissions.

## A minimal sign update with no independent clock

Origin 62 derives a unique star in the positive closure of $x=7,a=32,v=64,t_0=3$. We use its actual construction. Since $t_0$ hits x and a but misses v, the four parents are
$$g=(3,35,4,68)=(t_0,t_0+a,x+t_0,x+t_0+v).$$
Their six hits are one. Thus $a=g_0+g_1,v=g_2+g_3,x=g_0+g_2$. The star is calculable on the pending cut. In particular, it does not certify that the target moved. [square.py](square.py) regenerates the ten-profile positive closure. The pairs 3,35 against 39,103 give mixed 0011. Against 36,100 they give genuine 0000. Using 7,39 and 39,103 has a shared grade, outside the independent test.

Write the current projected state as $w=x+i a+j v$. The two turns toggle i and j respectively because a,v commute and both hit x. On the unsigned monomial of these four parents the corresponding swaps act exactly the same way. The four states form a free orbit, so [Theorem 1](Price.md) requires just **one additional bit** to keep the literal central sign. It can be updated without an event index. Compute
$$j=B(w+x,g_2).$$
Indeed g₂ misses a and hits v. For current sign s use
$$A(i,j,s)=(i+1,j,s+j),\qquad V(i,j,s)=(i,j+1,s).$$
These are involutions. Interchanging them changes s by one at every state. Thus the square is lifted to an eight-state regular dihedral action. The value s is the sign of the ordered product relative to the section $A^i V^j$ starting from x. It is a coordinate on a programmed lift. It does not measure an unknown literal action. A choice of a different initial sign changes neither relative answer.

[Square.obl](Square.obl) computes the four parents from the actual header using aux, left, e5 and e6. It turns by their pair sums. The extra state is realized by four live profiles initialized as left,left,aux,left. Each A uses the F8 result j directly as two crossing indices in 0,j,j,0,j,j. For zero this is identity, for one D on the first triple. The first and fourth slots compare to s. The two orders 7→39→103 and 7→71→103 give 0 and 1. The first lap returns to 7 with sign 1. The second lap restores the raw register. Replacing the dynamic indices by zero gives the identical projected trajectory without sign. Reverse judgments fail as required. The alternate order is an algebraic control, with no claim that Origin authorizes it as the next directed service.

The first lap uses four turns of the target, two differences and two comparisons for steering, twelve crossings on the auxiliary, plus initialization and readout. Four grades, three construction turns, two sums and six tests specify the parent chart here given the source header and the selected actors. The direct comparison read is one bit. In the replay, exposing place k as the first element of a **value expression** costs another 2k crossings by moving left with inverse letters. In-place inspection would require its own access and restoration. The programs retain intermediate values for auditing. This distinguishes the one information bit from physical storage and evaluation cost.

## What changes when the whole four-contact law is required?

A complete pairwise positive eight-parent frame can extend this star. Its remaining four members are $96+u_i$ where $96=3+35+4+68$ (binary sums) and the $u_i$ form a mutual-hit basis of the orthogonal complement. Indeed 96 hits each old parent and the common solution set is this coset. The complement is symplectic of dimension four. Its ordered hit bases number $15\cdot8\cdot3\cdot2=720$ by changing between symplectic bases. Modulo permutations, then choosing a matching of the four new parents, there are 90 completions. They require additional profiles beyond the ten-element closure. Rank six cannot contain eight independent grades. The extra two contacts in rank eight stabilize each square point on grades, giving H of dimension two containing singular axes. Four states over each square point are necessary and sufficient for this larger service.

**Incompatibility with the historical volume.** The sum of all eight hits every parent, so misses each paired actor. The historical volume 204 hits 32. Hence no such chart with the selected actor can have this volume. In contrast [fibres.py](fibres.py) constructs the distinct historical-volume chart 39,103,20,28,31,73,118,164, by searching for mutual hits with sum 204. Its first pair produces 64. On 7,39,103,71 its four-contact prices are 4,8,8,4 sheets. It has no claim to be the issued parent chart of the first act. This also distinguishes the rank-eight volume completion of 10 from the newly selected star.

## A common price despite different completions

For each archived start take $X=(c_0,c_4,c_2,c_8,c_6,c_{10},c_1,c_3)$ from cyclic offsets of [the trace](trace.txt). The first six entries form the rank-six word. The scalar h is parity on mask 51, equivalently $B_8(204,X)$ or $B_6(51,X_6)$. Exactly 256 starts in each rank give a positive pair of the volume with its input. The native route applies the simultaneous D flip to the seed of [2](Crossing.md) made from this pair. On positives the return at (0,5) is one. On silent inputs every encountered pair lies in a silent span, crossings just exchange the slots and each D is the identity permutation. The result is zero and the active receiver must be refused. This is no inference of a latent sign from silence. No phase selection rule is inferred.

**Quotient theorem.** Let S be a subspace of a nondegenerate binary comparison space. Suppose a finite list projects with equal counts to every coset modulo S. For every independent list of actors in $S^\perp$, the joint vector of their hits has equal counts at every value. Conversely equal counts on a basis of $S^\perp$ imply the coset condition. The evaluation map on the quotient is well-defined and onto by nondegeneracy and independence. Its fibres are translates of one kernel, and in the basis case that kernel is zero. ∎

For $S=\langle32,64\rangle$ deleting those two positions means taking mask 159. The 512-start trace gives **eight occurrences of every one of the 64 quotient values**, checked directly. The full words take only 195 values. Each completion supplies four independent mutually silent pair sums including a and v, all in $S^\perp$. The four hit bits thus take all 16 values exactly 32 times. In an all-hit basis the hit against a pair sum is precisely the XOR of the two membership bits of that pair. Consequently m in Theorem 1 is the number of zeros among the four answers. This proves the following common distribution on every extension, also recomputed separately for all 90.

| Minimal sheets over the unsigned grade | 2 | 4 | 8 | 16 |
|---|---:|---:|---:|---:|
| Starts | 160 | 192 | 128 | 32 |

The sum of pointwise binary log costs is 1,056. This counts independently priced fibres of the **full** action visited by the list. It is neither a compression lower bound for a predetermined walk nor a time average under a postulated law. A uniform live auxiliary must cover the peak of four bits. The historical-volume chart instead has counts 157,190,136,29. Same trace, different constrained action. Positive PairFold transition weights and empirical time are outside this proof.
