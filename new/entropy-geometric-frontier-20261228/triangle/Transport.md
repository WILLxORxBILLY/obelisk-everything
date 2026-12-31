# A single crossing test for the conditional phase law

[Report 26](README.md) · [Exact program](width.py) · [Data](width.json) · [Checks](width.log) · [Lean squares](lean/Crossing.lean) · [Observer 24](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a93293dc/new/observer-composition/REPORT-24.md)

## 1. Returning to the original scalar equation

Use the original counted mass $\alpha=4/147$ on the active part, signed contribution $d_0=6/7$ from the known flats and $t_0=d_0^2+\alpha=16/21$. Retain the address and any further record $Z$ on the active part. Allow **arbitrary** conditional starting-phase laws in its attained cells. This even allows unequal address masses with the same total. Scripts use the same starting law and are read at the original input. No law of elapsed time occurs.

After an initial delay $j$ toggle the address by the original sign bit at offsets **0, 4, 6, 10** from that delay. Compare the initial and terminal address signs. This is the product of four signs, since the code is unchanged by each two-turn slide. The supplied advance visits successive phases at every address. The script can restore phase by a complementary number of advances. Read the old flat sign on each inactive name. These are actual composite comparisons under the supplied controls. The original isolated sign remains a different question.

Write $m_j(Z)$ for the conditional active bias, $u_j=E_Z m_j$, $v_j=E_Z m_j^2$. Here $Z$ includes the old address and the expectation is conditional on activity. For the composite sign, the exact December coordinates and oriented crossing error are
$$
 d_j=d_0+\alpha u_j,\quad U_j=\alpha(1-v_j),\quad
 t_j=r_j^2=d_j^2+U_j,\quad R_j=3t_j^2-64 U_j .
$$
Let brackets denote the arithmetic mean over the **list of 512 specified tests**. The actual product trace has sum zero. Therefore $[u]=0$ by counting cyclic shifts for each start separately. Expand around $3t_0^2=64\alpha$ to get
$$
 \boxed{[R]=3[(t-t_0)^2]+6t_0\alpha^2[u^2]
              +\alpha(64-6t_0)[v].}
$$
No cancellation between signs of different individual errors can hide a nonzero conditional prediction. The last term is a positive multiple of the average local area lost from a perfectly hidden active sign, divided by $\pi$.

**The following are equivalent.** The one scalar $[R]$ vanishes. Every test crosses. Every conditional active product bias vanishes at every delay. The starting phase is uniform conditional on every retained active cell. Every one of these conditional answers has one full bit of entropy. Indeed the first three equivalences follow from the square identity and the original point. For the fourth, the shifted product signs span the entire real mean-zero space by the exact residue test in [E](Reading.md). A probability vector perpendicular to it must be constant. The last equivalence uses strict binary entropy. With deterministic extra information this permits no further phase split. No phase assignment is selected, even by this stronger test.

**Exact scope.** The same square identity works for every balanced trace. The conclusion about uniformity holds for a family of such traces iff together their translates span the mean-zero space. A missing direction gives positive invisible perturbations of the uniform law. For the isolated sign there are 31 such directions. For the four specified slides there are none. One can also use just two slides at spacing 31, the first of eleven balanced complete spacings. With a nonzero trace mean the discarded linear term need not vanish. Changing the calibrated masses changes the expansion point. For example any redistribution among the eight addresses with uniform conditional phase preserves every one of these crossings. They cannot recover the original raw weights by themselves.

## 2. The sharp price of the stronger question

Here the observer's interface matters. Use [Observer 24 `5](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a93293dc/new/observer-composition/REPORT-24.md) with one persistent address bit and one loaded phase. Expose advance and a **completed** phase-restoring XOR toggle and their inverses. Charge binary persistent width including the address, with arbitrary installation, affine updates and an affine address decoder. Both initial address bits occur. Internals of a block are private. The following bounds extend the two-slide result to arbitrary products. They are separate from dimensions of an isometric F18 lift.

For $n=2^k\ge32$, $L=n/2$, consider any toggle bit $h(i)$ around the cycle. Call it complete if its translated *signs*, together with constants, determine any phase law by exact means. Then

* The minimum width of a complete toggle is $L+2$. At that width the least possible absolute sign bias is $4/n$.
* The minimum width of a **balanced** complete toggle is $L+3$. This is the sharp threshold for the unconditional one-bit maximum at every delay to force uniform phase. The same lower bound holds for any menu of individually balanced toggles tested by their separate translated means.

**Proof.** Write $P_j(i)=\binom ij\bmod2$. These are the square-free bit monomials indexed by $j$ by factoring $(1+X)^i$ in binary. They form a triangular basis. Shift plus identity lowers their index by one, including at wrap. If $H$ is the largest occupied index of $h$, its binary translates span $P_0,\ldots,P_H$. The difference of address before and after the toggle following an arbitrary delay produces every such translated function on the loaded inputs. The independent address adds one column, the affine constant saves one. Thus the exact width is $H+1$. Store $P_1,\ldots,P_H$ and the bit. Shift is invertible triangular and the toggle is affine. For several toggles take the maximum index.

If $H<L$ the period divides $L$. At $H=L$ opposite signs always negate and every nonconstant even frequency is missing. For $H=L+1$ the difference bit on opposite halves is $i_0$ up to a constant. Only one parity contributes to the sum, and the alternating sum equals that sum up to sign. A balanced trace therefore misses order two. A complete one has nonzero sum divisible by four. This proves all lower bounds, even for a balanced menu at the smaller width.

For attainment split the halves by $i_0$, so at even $i<L$ the signs agree with their mates. Give $n/8-1$ of these even indices negative sign and the rest positive. The total is four. For the second construction split by $i_1$. The unsplit indices are 0 and 1 modulo four. Give $n/16-1$ and $n/16+1$ negative signs respectively there. The total is zero, with first-half residue sums $2,-2$ on those classes. In both constructions split indices may have arbitrary orientation. The corresponding highest indices are $L+1,L+2$ by the opposite differences.

In each case the top order is present by splitting. Orders two and four follow by the indicated totals on unsplit residues. At each higher proper order, opposite residue sums cannot all agree. In one unsplit class the number of negatives is odd. Matching all opposite counts would make it even since opposite residues have equal cardinalities and stay in that class. This proves completeness by the irreducible-polynomial test. These are abstract trace witnesses. On the actual packet we can use the sign port alone.

## 3. Exact attainment on the 512-phase packet

For offsets $S$ reduced modulo 512 with duplicates cancelled, the combined bit is the shift polynomial $\sum_{j\in S} X^j$ applied to the original bit. Its highest Pascal index drops from 264 by the multiplicity $h$ of the polynomial at one, until the function is zero. This follows by writing shift as identity plus the lowering operator. The [executable proof](width.py) checks all two-slide spacings and the following two products independently from the trace.
$$
 \begin{array}{c|r|r|r}
 \text{offsets}&h&\text{width}&\text{sign sum}\\ \hline
 0,1,2,6,7,11,12,13 &7&258&4\\
 0,4,6,10 &6&259&0
 \end{array}
$$
Both have real rank 512 including constants. At width 258 the first reaches exactly the least possible bias, hence the best worst-delay entropy $g(1/128)$ among complete toggles of that width. With one more affine bit the second attains one bit and the exact crossing criterion. If exposed separately, the original sign slide restores the 265-bit requirement. Neither workaround chooses any particular advance on raw codes.

These scripts also use the fewest slides at their respective optima. Modulo $(X+1)^8=X^8+1$ the first polynomial must equal $(X+1)^7$, with all eight coefficients odd. For $h=6$ the only two possibilities are $(X+1)^6$ or its sum with $(X+1)^7$, each of weight four. The [short-duration check](width.log) enumerates every subset of slots through 13 up to removal of the initial delay. The earliest final slots at the two respective optima are 13 and 10.

For comparison the two-slide widths have minimum 261 among the 172 complete spacings, first at 12, as independently established by Observer 24. The real ranks include the normalization. The corrected rank at spacing six is 497. These width statements concern the specified public command set and decoder. They give no path sampler or required objective.
