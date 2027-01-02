# Exact closure of the conditional charged bank

## The question

How much independent action can a single jointly triggered command unlock? In the ordinary service every address sees the **same** real data operator. With K added, one can write any of the 2¹²⁰ possible sign tables and return all sharp labels. More generally the following classification decides membership, even for operations conditional on 120 different addresses. This is a finite exact result for an issued alphabet. It assumes the coherent conditional of [the physical contract](../REALIZATION.md). The comparison grammar alone does not provide coherent control.

Use chronological lists. Take the original rows (22,41,73,134,97,146,148,104), on little-endian V of dimension eight over F₂. Other adds grades. B is the comparison matrix, η its strict lower triangle plus identity, q(v)=η(v,v). Produce the sum of two live grades only on a hit. [bank.py](../bank.py) closes the eight unit masks at 8,20,68,120,120, recording first parents. The result A is exactly q=1. Signed products obey J_v J_w = (−1)^η(v,w) J_(v+w). The four-wire representation and normalized R_a=(I+J_a)/√2 enter at the implementation layer.

Use controller (x,t,e) in A × F₂², independent reference (y,s) in V × F₂ and arbitrary four-wire data. Let h=B(1,x), k=B(7,x), f=B(2,x), j=hk. Ordinary a in A acts by

* x ↦ T_a x = x + a B(a,x). First compute marker increments from the old x,t. For a=1 add (1+h)(1+k) to t and f+h B(34,x) to e. For a=7 add t+(1+k)f to e. All others leave both markers.
* On data apply R_a. On reference apply its conjugation on signed J words, hence y ↦ T_a y, s ↦ s+B(a,y)η(a,y).

K (token 0) performs 1 then 7 on **all** these ports iff j=1. It adds 6j to x and j(t+B(32,x)) to e, leaving t,j fixed. K² therefore fixes x, toggles e by j, and applies (J₇ J₁)^j with corresponding reference conjugation. This data involution has grade 6 on hits. K⁴ is identity. R_a has order eight, with marker part of order at most two. Thus positive words already give a group. Even the other ordinary actors can be issued through the eight and inverse conjugations on data and reference, but their marker rules matter. The theorem uses the full 120 issued ordinary letters with exactly the stated marker rules.

## Classification

Write Γ for the group of the ordinary data rotations. A word acts by

    (x,t,e) ↦ (πx, t+d_x, e+b_x+u_x t)
    data ↦ U_x data
    (y,s) ↦ (M_x y, s+F_x(y))
    U_x J_y U_x⁻¹ = (−1)^F_x(y) J_(M_x y).

**Theorem 1.** These are exactly all tuples with U_x in Γ satisfying

1. π is even and M_x x=πx.
2. The Dickson bits of M_x are constant across x.
3. The sum over A of F_x(x) vanishes mod two.
4. d and u have even weight. b is unrestricted.

Every scalar sign of every U_x is independent. The exact order, retaining the sign against a bypass, is

    120! · 1,451,520^120 · 2^1437      (4,554 bits).

Quotienting by one global data sign divides this by two. There is no assertion of continuous universality. A transposition of two grades fails rule 1. A single nontrivial odd orthogonal stabilizer fails rule 2. A lone Pauli at x with B(x,v)=1 fails rule 3 even though its unsigned action is identity. A lone toggle of t or shear of e fails rule 4. A lone toggle of e succeeds.

### Proof

**Necessary conditions.** Conjugation preserves squares and products, hence M is orthogonal and F has polar form η+M*η (pullback of both arguments). The Dickson invariant on this nonsingular even-dimensional binary orthogonal space is rank(I+M) mod two, a homomorphism. Each ordinary symmetry has bit one and K has bit zero. The remaining parity sums compose by permutation of addresses, using M_x x=πx for rule 3. The generator checks in [group.py](group.py) give 28 and 12 transpositions for an ordinary letter and K respectively, and verify all three zero sums separately on every letter.

**Single fibre.** B is nonsingular of plus quadratic type as witnessed by HYP in bank.py. The ordinary image is transitive on A already using the eight. At x the orthogonal stabilizer acts on W=x⊥/⟨x⟩ preserving its nonsingular alternating pairing. Every nonzero coset has exactly one charged representative a since adding x toggles q there. Its T_a supplies the symplectic transvection. The kernel fixes x⊥ pointwise by the same q argument, and on a vector pairing to one with x can only add 0 or x. Both occur, with T_x odd. By the classical generation theorem for symplectic transvections the image is Sp₆(2). This proves fullness in O⁺(8,2) by orbit and stabilizer, and identifies the even point stabilizer with the nonabelian simple group S=Sp₆(2) of order 2⁹·3·15·63. The ordinary data kernel over M=I has linear F, uniquely B(v,−). Removing J_v leaves a scalar since the 256 real Pauli matrices span the full matrix algebra. Only ±1 are possible, and squares and fourth powers give the whole kernel.

**Address.** The list (K,140,218,227,K,208) repeated 140 times gives (53 229 185) on addresses. Conjugating triples by individual letters starting there connects all 120 vertices by overlapping triples, as checked by an explicit growing list in group.py. Such cycles generate the alternating group. Indeed two shared vertices suffice to adjoin a new one by conjugation and inversion (also for an initial triple). With just one shared vertex, conjugate a cycle on the old vertices containing that vertex by the new cycle, adjoining one new vertex first. This proves the assertion by induction. The projection onto address and uniform Dickson bit is the full product since Alt(120) has no quotient of order two and odd letters exist.

**Independent linear parts.** In the kernel of this last projection the M-tuples lie in a product of 120 copies of S. Each coordinate image is normal in S by conjugating with ordinary words whose projection fixes that point and has even bit. The word (K,104,177) repeated 12 times is in this kernel. Its coordinate at 1 is identity, at 58 it takes the ordered basis to (1,3,5,8,17,32,64,232). Simplicity and transitivity give surjectivity at each coordinate. Double transitivity transports the same split to every ordered pair. A subdirect subgroup here must be the full product. Induct on the factors. The kernel over the first n−1 projects to a normal subgroup of the last. If trivial, the last is the image of a surjection from the product to S. Its commuting normal factor images force dependence on one factor by a single automorphism, contradicting the split. Thus every compatible M-tuple occurs.

**Independent Pauli and scalar parts.** Ordinary squares realize uniform Pauli grades v with no markers. Commute one with a lift supported in linear part at a single x, there T_a T_x for charged a perpendicular to and independent of x. The resulting word has no marker action and is supported in Pauli grade at x with value B(a,v)a+B(x,v)x. These span x⊥ by the coset description. The residual coordinate is B(x,v_x). Commuting a uniform v=32 with K gives at destination z=πx the bit B(z,v+M_x v)=B(z+x,v)=j(x), of weight 24. Alt-translates span all even masks. Indeed a three-cycle on two equal and one different bit gives a weight-two difference, and pairs span. This gives 120·7+119=959 dimensions. An independent orbit calculation using only K and the eight confirms rank 959 and all 30,720 isolated membership decisions. Commuting two such locally supported grades with pairing one in W produces a scalar minus at just x. This supplies all 120 sign bits. For any allowed difference between lifts with identical linear parts, the F parity condition reduces to exactly the even residual mask above.

**Markers.** In the address and Dickson kernel, (d,u) is additive. Its entire image occurs already with M=I since the product S^120 is perfect. Concretely, correct M by a product of lifted commutators, invisible to this additive projection. Remove remaining data differences by the previous paragraph. Letter 1 followed by 2,3,2 fixes address and has even Dickson bit, d of weight 32 and u zero. Its translates give all even d. The list (K,4,122,16,K,192,50,2) repeated six times fixes address, has even bit and gives u of weight 12. Cancel d and translate to get all even u, still ignoring b. Commuting d and u supported on pairs sharing only one point supplies b there, independently of any prior offsets. This completes sufficiency. Counting gives the stated order since |Alt| times two is 120!, and 959+120+119+119+120=1437. ∎

## A short explicit phase library

Let D=K² and g=(81,K,5,K,188,42). In chronological order issue

    ( D g D inverse(g) ) twice.

Both D factors, one transported, fix the address and have only additive e action there. Those toggles cancel in the square. On data this is the commutator of two involutions. The exponent of its sign is

    j(x) · j(gx) · B(M_g(x) 6,6).

Indeed the second involution has grade M_g(x)⁻¹6 on its hit. The only passing triple (x,gx,M_g(x)6) is **(112,112,193)**. Scalar conjugation restores even the signed reference. An input with equal amplitudes on 112 and 1 therefore returns with opposite amplitudes. If the conditional is measured the corresponding coherence can disappear.

Use K³ as inverse of K. Replace inverse(a) by a,b,b,a+b,a+b for any hit b with η(a+b,b)=1. The two squares yield −J_a after the first rotation, so the product is R_a⁻¹, and the marker action is correct. The seed takes 48 ordinary and 24 K. To target x, transport to 112 by x+112 on a hit or through a common neighbor on a miss, then undo. [oracle.py](oracle.py) verifies integer matrices from the physical gate compiler, all 480 controller inputs, 120·512 signed paths, all transporters and six helper deletions. Deleting the second helper still marks one address but the wrong one. Catalogue lengths are 72 once, 78 for 56 addresses and 84 for 63. One can program any subset by concatenation at cost at most **4,868** letters using the cheaper of the subset and its complement plus four ordinary identical letters for global minus (total catalogue length 9,732). This is an upper bound. For ordinary words alone, common data action makes any nonconstant sign table with all sharp labels restored impossible.

These 61,440 checks are a Cartesian product of addresses and signed labels. They do not implement the separate free covariance orbit of that same size.

## Stronger result. Nine commands suffice and every one matters

**Theorem 5.** Restrict the issued alphabet to the **original eight** unit grades and K. The entire group in Theorem 1 survives, with the same order and invariants. Deleting **any one** of these nine commands strictly shrinks the group. This is irredundancy inside this repertoire. It makes no claim about the smallest abstract generating set.

**Proof.** Lift the grade of each positive birth c=a+b by the chronological list for a, then b, then the reversal of a. The grade identity T_a T_b T_a=T_c uses the hit. All lifts have odd length and their projected action is the same on address and reference grade, even when the signs and markers differ. Thus every argument through independent linear parts survives, including the split witness. The eight squares give every uniform Pauli, so the Pauli and scalar arguments survive too.

Here is the marker issue that grade generation by itself misses. Every ordinary lift has zero shear, as it uses no 7. The shear witness above contains no ordinary 7 either. Substitution therefore preserves the entire shear mask since the coefficients of input t add along the same address path. The lifted witness has length 144. For the independent d mask use (1,32,1,32). Its address action is trivial since B(1,32)=0. The two double-miss masks differ on 32 addresses because B(7,32)=1 and the change is gated by B(32,x). Now apply the perfect-kernel and marker argument unchanged. [nine.py](nine.py) checks the lifts, shear and d. In particular the detached ordinary command 7 with its shear is **synthesizable in the group** although it was never issued. The proof does not give a short implementation of every tuple.

Conversely, remove unit grade 2^i for i>0. Its B-dual is precisely row i of the original matrix, since the square of that matrix is identity over F₂. Each row is charged. All remaining ordinary letters fix this address. K fixes it too since B(1,x)=0. Hence the remaining group cannot even be transitive. For removal of 1, no remaining letter can ever change t, while the full action can. Removing K leaves uniform data operators. ∎

**A constructive library in the nine symbols.** Substitute g=(2,32,K,64,16) in the involution construction. The four surviving address pairs after the two hit tests are 3→17, 4→2, 5→119 and 16→112. The transported probe is respectively 102, **33**, 102 and 102. Only 33 pairs with 6. The sign at 4 alone changes. Take seventh powers for ordinary inverses and K³ for K inverse. This gives 64 original turns and 16 K. Breadth-first transport with the eight reaches every target in at most eight steps. The 120 explicit positive programs have lengths 80–144 summing to 13,568. Thus 6,786 issued letters suffice for any Boolean sign table, counting the optional global minus. Under the same narrow measured schedule the grade-4 seed costs (5,760 CX + 144 X + 64 H) plus 16 K, hence **11,632N** gate slots, 320 triples, 16 zero blocks, 976N destructive reads and 33,744 block recoveries. It has more issued symbols and fewer compiled locations than the grade-112 seed. The two seeds address different grades.

The conditional K remains a paid primitive in the nine-symbol interface. It internally uses the calibrated action of 1 and 7. Replacing it by an unconditional pair or by a measurement of the hit would change the problem.
