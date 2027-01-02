# A single product probe and the missing Fibonacci edge

> **Subsequent result.** [Theorem N](NINE.md) with [O](THICKENING.md) settles the nine-constituent vacuum case under actual common inclusion. The earlier arguments below stop at their stated boundaries.

## Conclusions and dependencies

Fix six identical Fibonacci τ labels, total vacuum, two triples 123 and 456. Use only finite signed braids with no extra strands, measurements or limits. Interior leakage is allowed. Put $a=1/φ$, $b=√a$, $q=\exp(3πi/5)=-ζ^{-1}$ for $ζ=\exp(2πi/5)$. With the unitary Fibonacci data

$$F=\begin{pmatrix}a&b\\ b&-a\end{pmatrix},\quad R=\operatorname{diag}(q^2,q),$$

write $B$ for the braid matrix divided by $q$ per positive crossing and multiplied by $q$ per negative one. This character leaves all zero tests unchanged. Use the basis and columns

```text
  rows                                  columns
  (12)i 3 → t    4 (56)j → t           (12)i    (34)k    (56)j
          t ⊗ t → 1                         i ⊗ k ⊗ j → 1
  t=1     e                              111        |00⟩
  t=τ     |00⟩ |01⟩ |10⟩ h               1ττ, ττ1   |01⟩, |10⟩
          h=|11⟩                         τ1τ        χ=a e+b h
  qubit digits 0=vacuum, 1=τ             τττ        v=b e−a h
```

The normalized generators on $C=e^\perp$ at 1,2,4,5 are respectively $U⊗I,V⊗I,I⊗V,I⊗U$, fixing e, with $U=\mathrm{diag}(q,1), V=FUF$. Generator 3 acts by V on (e,h) and by diag(q,1,1) on the others. This is exactly [Ng §2](https://hexagonmath.org/pdf/2612.12609v1) with his r equal to a, and [Cui et al.](https://doi.org/10.1088/1751-8121/ab488e) up to normalization. Kachon Ng's *Leakage-free braids on six Fibonacci anyons* is an external Hexagon preprint, v1. Its geometric results below are stated inputs. We have not independently verified its conformal-block/Hodge theory. The two arguments using it have different intermediate dependencies.

**Theorem A.** For every B, $0<p=|v^*Be|^2<1$. In the v6 matched three-column model every one of the five column labels has nonzero amplitude and the complete index is **6**. For the conjugated column parity test the squared worst-case leakage is exactly $4p(1-p)$.

**Theorem B.** For every B the following tests are equivalent.

1. $e^*Bh=0$.
2. B preserves the code.
3. B is a local braid times an optional whole-triple exchange, modulo projective kernel.

Any local braid applied to h before the test also works, since it is invertible and preserves C. This single input detects *whether* there is leakage, without determining its magnitude on other inputs. For example the single middle crossing leaks on h and fixes the line of |00⟩. Even the swap of e and |00⟩ fixing the rest would defeat this test for arbitrary unitaries.

**Theorem C.** Write $t=\operatorname{arsinh}\sqrt φ$, $M_j=\sinh^2(jt)$. Count only letters at positions 2,3,4, giving k. Put $d_v$ and $d_h$ equal to the $(ζ-1)$-valuations of the integral amplitudes specified below, when nonzero. Then

$$p\ge 5^{d_v}/M_{k+1},\quad 1-p\ge1/(1+M_{k+1}),\qquad
L=\|e^*B|_C\|^2\ge |e^*Bh|^2\ge 5^{d_h}/M_k\quad(L>0).$$

For matched B, $d_v≥1$. For leakage with split-preserving permutation $d_h≥1$. The individual p and h inequalities attain equality at identity and a single middle crossing respectively. No optimality claim at larger k. The numeric bounds for **nonzero coefficients** are independent of Ng. They also make precision grow with the word. At $5^N>M_j$ a zero residue certifies an actual zero for that coefficient. This does not contradict false positives at every fixed N for unbounded words.

## A. Two obstructions

In the original phases $D=(σ_1σ_3σ_5)^5$ has eigenvalue $(-1)^{\#τ}$ in column coordinates. Vacuum total rules out a single τ, so $D=I-2vv^*$. For $u=B^*v$ the off-diagonal block of $B^*DB$ has norm $2|e^*u|\,\|P_Cu\|$. This proves the leakage formula including attainment along the projected u when nonzero. In the normalized convention D has the opposite overall sign.

If p vanishes, u lies in C. Its four entries are algebraic integers by the matrices above (a is a unit, b integral), as are their conjugates. A maximally entangled unit vector would have a marginal diagonal entry 1/2, impossible for a rational algebraic integer. In Schmidt bases let $u=c|00⟩+d|11⟩$, $c≥d≥0$. If $d>0$, reflection of |00⟩ has nonzero determinant $-2cd(1-2c^2)$. If $d=0$, reflection of |++⟩ has determinant −1/2. The change of bases is a mathematical separability test. This is the v6 reflection argument. **Ng Theorem 1.1** forbids precisely that leakage-free entangler. The upper endpoint p=1 is independently impossible by the negative conjugate in C below.

There is also a direct geometric proof of nonvanishing using **Ng §§4–6 and Proposition 7.1**, bypassing entanglement. In the root cover, continue the increasing real configuration to the three-pair star boundary point. Its top line is the all-τ line by the type table in §5. In the flat frame the three pair meridians identify that line uniquely by simultaneous τ eigenvalues. Following a braid before or after transport just takes a lift of a possibly relabeled star. More explicitly, the identical-label modular functor is permutation equivariant, and the Hodge grading used here is permutation compatible (Ng §4). The conjugated projective braid carries a period point to a period point over the permuted configuration, with inverse convention immaterial. A star has only 2|4 edges. If $e^*B^*v=0$, continuing this algebraic zero to the conjugate frame puts that period point in the code hyperplane. Proposition 7.1 puts it over a 3|3 edge, impossible. The reflection proof needs no frame identification at the star.

For the index use the [v6 connectivity and shared-row calculation](https://github.com/WILLxORxBILLY/obelisk-v6/blob/5ef91bb9c3c6b99046c3fd0d788605ac82b76e89/research/categorical-overlap/fibonacci.md). For a matched permutation every even label meets Be by the forced two-column transitions. An independent residue calculation in replay.py tests all 288 matched permutations. The new edge joins v, so the full matrix units act irreducibly on all five dimensions. The three weight-one copies contribute $3·2/1=6$, their private rows 2, all isolated full blocks 1. A missing v would have contributed $6+5=11$. This completes $L F_L/F_{L-1}$ for **all L≥2 in that fixed-vacuum label-consistent cable model**. In particular B includes unrestricted pure corrections on the six active labels. A braid on nine elementary strands that splits upper pairs need not even transport the common cell projections. No index for arbitrary such braids follows.

## B. Why one product state works

Use the conjugate embedding of Ng §2.3. Algebraic zero is preserved in either direction. In the real chamber collapse 123|456 and then the outer pairs 12,56. This is a point y of the selected lift of the separating divisor. The all-τ internal labeling is again uniquely highest (four τττ vertices). In the continued frame its line is $[h]$. Indeed the commuting twists around 123,12,56 distinguish the labels by factorization. Their actions are the triple full twist and the two outer squared generators in this chamber. In the rank-two four-point factors the τ channel is the top line by Proposition 4.1. Root choices change only phases.

For a pure braid with $e^*Bh=0$, equivariance puts its translate of y in the inverse image of the code hyperplane. Ng Proposition 7.1 says this inverse image is **one connected lift** of the separating divisor. Deck translates of this component coincide or are disjoint. Consequently B stabilizes that component. Its period lines span the code hyperplane by Proposition 8.1 (an open bidisk of products spans the four-space). Thus B preserves C, and this descends by the field embedding. Only the span assertion is needed from §8.

For a permutation preserving the unordered triples, multiply on the left by the inverse of a local/exchange lift to reduce to the pure case, changing the tested row by a phase. Every other permutation belongs to $K(34)K$ for K the split stabilizer, by transitivity on the nine other splits. Modulo a prime over 5 the exchanges are involutions, so work with these permutation representatives. A left K factor preserves the e row. On the right each triple contributes, up to phase, a diagonal 11 entry of a local permutation matrix in the two-dimensional representation. This entry is nonzero: the six group elements are represented by $I,U,V,UV,VU,UVU$ and it is 1 or $V_{11}=1-2a≡2$ (indices 0,1). A swap fixes h. The middle crossing then contributes $ab(q-1)≠0$ in residue. This proves the remaining implication. Conversely code preservation implies the zero immediately. For the group identification use Ng Theorem 1.2. This criterion neither implements a perfect single-shot zero measurement nor claims that a nonzero leak is an entangler.

## C. Size versus divisibility

Use $D_0=\mathrm{diag}(b,b^2,b,b,1)$ and $X=D_0^{-1}BD_0$. In this gauge a mixing vacuum projector has both rows $(a^2,a)$, so X is integral over $\mathbb Z[ζ]$ with entries in that ring. Define $z_v=X_{00}-X_{40}, z_h=X_{04}$ (0-based). Then $p=a|z_v|^2$, $|e^*Bh|^2=a|z_h|^2$. In reduction at $ζ-1$ the split-preserving case gives $z_h=0$. For the standard matched shuffle $σ_4σ_2σ_3$, $z_v=0$ in residue. All matched permutations differ by input row permutations and output pair flips preserving the two lines, so this residue holds for all.

Under $ζ↦ζ^3$, $a↦-φ$, $b↦±i√φ$. The conjugate of either **real algebraic number** $r=a z\bar z$ is $r'=-φ|z'|^2$. Thus $p≠1$. For nonzero z,
$$r |r'|=|N_{\mathbb Q(ζ)/\mathbb Q}(z)|≥5^{\operatorname{ord}_{ζ-1} z}$$
since $N(ζ-1)=5$ and a has absolute quadratic norm one. Also $1-p$ is a nonzero algebraic integer of quadratic norm at least one in absolute value.

In the conjugate orthonormal coordinates split indices as negative (e,01,10) and positive (00,h). In each mixed block the absolute diagonal entries are φ and off-diagonals $√φ$ by (2.1) of Ng, also for inverse crossings. Each mixed block pairs opposite signs. By the triangle inequality the vector of the two component norms is bounded after one mixing letter by multiplication by
$\left(\begin{smallmatrix}φ&√φ\\√φ&φ\end{smallmatrix}\right)$, a hyperbolic addition matrix since $φ^2-φ=1$. Diagonal letters cost zero in this estimate only. Starting at h bounds the e amplitude by $\sinh(kt)$. Starting at e, the final v row has absolute coefficients $√φ,φ$, giving $\sinh((k+1)t)$. Squaring gives the bounds on $|r'|$ and proves C. For $k=0$ leakage is zero. No analytic rounding is required: $M_0=0,M_1=φ$ and $M_{j+2}=(2+4φ)M_{j+1}-M_j+2φ$.

For the actual reflection word of length $2m+15$ before cancellation, one direct lower bound on its squared leakage is $4·5^{d_v}/[M_{k+1}(1+M_{k+1})]$. There is no length-independent positive floor: projective pure-braid density as cited in Ng §1 permits approximating either endpoint at any prescribed permutation. Exact zero is stronger than arbitrarily small leakage.

## Constituent strands. A transfer result and its boundary

For the concrete $3L$ strands (two upper τ's per cell, one lower τ), suppose the strand permutation implements the cell reordering, possibly swapping within a cell. Impose just the **endpoint** condition that every individual upper pair charge projector is transported to its designated output projector. No geometric cabling of intermediate words is required. Then the v6 index formula still follows for L=2 or L≥4, and the alternatives 6/11 still follow at L=3.

To see this, compare with a genuine cable lift of the same permutation. On the whole fixed-vacuum space both matrices reduce identically modulo a prime above 5 in the orthonormal gauge, since exchange squares reduce to identity. All F moves and inverses used to resolve the upper pairs are integral, with integral inverses, so this equality survives in the resolved basis. The exact endpoint condition makes the relative matrix block diagonal on active sets. Each block therefore agrees **in residue** with its cable counterpart. The column commutant in output coordinates and the row generator transported into those coordinates have exactly the nonzero reduced blocks used in the v6 connectivity proof. Every forced edge persists. For weight zero or one the row charge is scalar even before reduction. The support separation, shared weight-one copies and dimension maximum are then unchanged. At L=3 the remaining characteristic-zero matrix coefficient belongs to an induced five-space unitary. Endpoint transport alone has not shown this unitary to be in the six-strand image. An independently certified six-strand action up to phase on that block suffices. No claim that this condition is necessary.

**A same-permutation failure at L=2.** Take rows (12)(34) | 5,6. Both $B_0=σ_3σ_4$ and $B_1=B_0σ_2^2$ give columns 125 | 346. In the output presentation the triple-vacuum line e commutes as a projector with the column algebra. For the input vacuum projector P of pair 12, direct evaluation gives
$$\|PB_0^*e\|^2=0,\qquad \|PB_1^*e\|^2=7-4φ\in(0,1).$$
A rank-one projector commutes with a projection exactly at these endpoints 0 or 1. Therefore $B_1 P B_1^*$ is outside the column algebra. The proposed refinement inclusion fails, even though the two permutations and the residue matrices agree. This prevents extending the index by ignoring the inclusion problem.
