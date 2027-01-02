# 33.2 · Force on the whole extension

## What is forced

For any three-space passing the internal plane test, one or two linear parities of six comparison bits separate zero from **all** surviving external signatures. Exactly 280 of 350 allowed base tables require two. These are sharp numbers for the finite relaxation. They are proof costs, not physical output bits. With operator error at most $10^{-6}$ on the readable labels the five-qubit exclusion survives.

## What is supplied

Use the [original protocol §4.1](inputs/Algorithm4.1.md), [dictionary](inputs/Dictionary.md) and [register](inputs/spec). This tests sufficiency and memory. The chosen coordinates order the three labels. For $x\in\mathbb F_2^3$, write $f(x)$ with coefficient mask $k$ in order $x_0,x_1,x_2,x_0x_1,x_0x_2,x_1x_2$. The three alternating coefficients of $g$ have mask $h$ in the same pair order. Bits are low first. For a proposed independent address $v$ let
$$
 b_i=f(v+e_i)+f(v)+f(e_i),\quad s_i=g(v,e_i),\quad t=f(v).
$$
The reading is $b+8s$ in integer encoding. Neither $t$ nor the label $v$ is available to a runtime decoder. Only F8 polar comparisons enter the parity selectors. A parity mask specifies repeated other. F9 change is used in generating the quadratic and alternating columns. Its cost is distinct from the number of parity tests.

## Minimum repair and proof

Test the internal planes first. There are seven. For each remaining base and each possible $b,s,t$, set $Z_x=f(x)+b\cdot x+t$. An external forbidden plane exists exactly if some $x<y$ in binary integer order satisfies
$$
 Z_x=Z_y=f(x+y)=0,\qquad g(x,y)+s\cdot(x+y)=0 .
$$
Its points are $v+x,v+y,x+y$. This checks all 28 other planes, including those where a projection vanishes. Reject those extensions. Existentially eliminate $t$, deduplicate the signatures and put a separate zero case first. Ask whether the retained parity tests determine the target “external” for this joint list. A zero collision makes Force free. Two readings suffice iff no external row vanishes on both masks.

| $k$ | $h$ | Bases | Extensions per base | Distinct rows | First minimum masks | First missed row with first mask alone |
|---:|---:|---:|---:|---:|---|---:|
|1|4|28|32|32|1|–|
|8|6|42|24|24|35|–|
|11|0|7|96|48|4, 32|32|
|11|1|7|96|48|4, 32|32|
|11|2|42|80|48|4, 34|2|
|12|0|28|44|36|4, 8|56|
|12|1|28|44|36|4, 9|35|
|12|2|84|40|40|4, 16|18|
|12|3|84|40|40|4, 18|2|

This is a finite proof with the following reproducible loop bounds. Test $64\cdot8$ base masks, $2^7$ extensions each, and the 35 plane conditions above. For each accepted base try masks 1 through 63, then the unordered pairs in lexicographic order. Verify the table's coverage by sending the three generators through all $7\cdot6\cdot4$ ordered bases. [Generation](force.py) and the [independent incidence calculation](audit.py) agree on all 65,536 four-space tables, including the 15,792 survivors. Each individual pin is also tested natively with covers and force in the nine representatives. The new [Flags88](Flags88.obl) has rows zero and 32 as the least twin for mask 4. They occupy case indices 0 and 17 since accepted rows here have bit 2 or bit 5 set. The second mask resolves the twin and all other failures simultaneously. Any single parity fails on this representative.

At dimension two take front labels $X_1 Z_1$ and $X_1 X_2 Z_2$ modulo phase, with trivial old labels. They are both charged and interact so their sum is charged. Append a pure old $X_1$. No plane has all front charges zero. Its signature is zero. Thus even **all** these linear readings fail in the smaller case. This is an obstruction to the proof strategy, not a physical three-label implementation.

### Stability without an approximate execution assumption

Suppose for each $w\in W$ there is a retained Hermitian contraction $H_w$ with $\|\Phi(H_w)-P_w\|\le\eta$. Service and recovery remain exact. In the operator norm, expanding the square and using $H_w^2\le I$ gives
$$
 \|(I\otimes H_w)V-VP_w\|\le\delta=\sqrt{2\eta}.
$$
On a common singular basis the compression $A$ of $P_d$ satisfies $\|A^t+A\|\le4\eta$ by comparison with $\Phi(H_d)$, whose normalized trace is within $\eta$ of zero. This already rules out an internal forbidden plane for the errors here. Indeed two commuting compressed involutions and their product would all have transpose within $4\eta$ of the negative, whereas reversing the product gives transpose within $8\eta$ of the positive. This would require $2\le12\eta$.

For a retained contraction $H$, take $M=P_u\Phi(H)$ as before. Both $M$ and $P_dM$ are within $\delta$ of image elements by using the lifts of $u$ and $d+u$ separately, with the correct phase. Write $\alpha,\beta$ for the normalized traces of these **image elements**. The two transpose equations for $X,AX$ have errors at most $2\delta$ each. Using $\|X\|\le1$,
$$
 \|(X+AXA)/2-\alpha I-\beta A\|\le 2\delta+2\eta .
$$
For example substitute $A^t=-A+E$ into $X^t A^t$, compare with $2\beta I-AX$, then multiply by $A$ on the right. Taking the commuting coefficient and averaging as in §33.1 bounds the absolute $v$ coefficient by $e=2\delta+2\eta$ whenever a forbidden plane meets the coset. This holds uniformly over $H$ and hence $\|\sigma_v\|_1\le e$ there.

After the parity average every surviving external coefficient has this bound. Also $\|\tau\|\le Q/D$ by partial tracing $VV^*\le I$, so $\|\sigma_w\|_2^2\le Q/D$ by trace norm contraction and order. The unwhitened Choi purity gives
$$
 \frac{D}{4Q}\le D\operatorname{Tr}J^2
 \le 8 Q/D+(D^2-8)e^2 .
$$
At $Q=32,D=256,\eta=10^{-6}$, use $\delta\le3/2000$. The left side is 2 and the right side is less than 1.591. Smaller messages only increase the contradiction.

With **four** labels every external extension fails the five-space test of [§32.5](../report-32/05-robust.md). No parity averaging is needed. Replace $4Q$ by $Q$ and eight by sixteen throughout this last inequality. Even $\eta=10^{-5}$ is then excluded by $\delta\le9/2000$. The stated tolerances are sufficient exclusions, without an optimality claim.

## Next irreducible reduction

The signature test enforces necessary zeros. It cannot certify that arbitrary surviving coefficients satisfy complete positivity, the isometry rank budget and all simultaneous history rotations. Those are exactly the missing constraints after this reduction.
