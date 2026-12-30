# The literal sliding chart costs exactly 258 products

[Report 24](../README.md) · [Gate list](upper.json) · [Compiler](upper.py) · [Cubic obstruction](../Cubics.md) · [Quartic check](quartic.py) · [Replay](verify.sh)

## 1. The precise preparation problem

Use the [512 signs of Report 23](../../cycle/winner.txt), in their given order. At phase $i$ the nine raw coordinates are the signs at $i,\ldots,i+8$ in binary. The centre and the address reconstruction keep their old meanings. All gates act on the same raw word. Constant one, linear combinations and reuse of available answer columns are free in this experiment. Charge one for each product of two available columns. This is the shared Boolean bank contract. Installing the output profiles is a separate operation. The result applies whether the three address bits are free controls or fixed, since the upper bound ignores them and the lower bound restricts to one address.

**The least number of products is 258.** The proof uses exhaustive finite calculations with explicit reductions. The gate list prepares the actual private payload. The lower bound applies to any encoding whose prepared state rows, together with the raw inputs, span the 265-dimensional cyclic shift space in this chart.

Let $x_i$ be the raw window and pair $x_i$ with $x_{i+256}$. For a Boolean function $f$ write $\Delta f(i)=f(x_i)+f(x_{i+256})$, $0\le i<256$. Let $R$ denote the linear span of the raw coordinates and the constant, and $I=\ker\Delta$. The required span is
$$
 H=R+I,\qquad \dim R=10,\quad \dim I=256,\quad \dim H=265.
$$
Indeed the cyclic shift space contains all the functions of the residue modulo 256, by the 256 independent periodic rows in [Report 23](../../cycle/Memory.md). The nine raw coordinates have independent opposite differences, by rank nine of the half-difference trace. Thus $R\cap I$ consists of constants.

A product column dependent on previous columns can be removed. If $g$ products suffice then the bank has dimension $10+g$ and its image under $\Delta$ has dimension $g-246$, since the final kernel is exactly $I$. Call a product an auxiliary product when it increases the dimension of the image under $\Delta$. Every other independent product supplies a new invariant modulo older columns. Exactly 255 such gains are needed. This gives a general test for any matching and input record. In dimension $k$ with the optimal sliding chart of Report 23 it gives exactly $2^{k-1}-1$ gains for $k\ge3$. Auxiliary costs can depend on the matching.

## 2. A constructive split with three auxiliary products

Encode the raw window by an integer with its first sign at bit zero. Write $[m]$ for the parity on mask $m$. Use the six linear reads
$$
 (a,b,c,d,e,f)=([51],[102],[204],[408],[480],[272]).
$$
Take $p=ac$, $q=bd$, $r=(a+c)(b+d)$. Now a fourth product gives
$$
 E=(e+a+r+q)(f+c+d+p+q)+r+[427].
$$
On the given 512 inputs this is exactly the **indicator of even phase**. It is computed from the raw bits alone. The first three products raise the rank of the difference columns to 12. These facts are checked directly.

Starting from the two masks $E,1+E$, consider any current cell $S$ of paired residues with indicator $h$. Solve for a linear combination $v$ of the raw coordinates and $p,q,r$ satisfying $\Delta v|_S=0$ but taking both values in $S$. When one exists, $hv$ and $h+hv$ split the cell for one product. A nullspace basis suffices since a sum of constants is constant. The compiler chooses the most balanced available basis split with a deterministic tie break. Every encountered nonsingleton admits a split. The remaining 254 products separate all 256 pairs. Thus the bank contains $I$ and all required outputs. The formula uses a fixed gate list, without a phase query at execution.

[upper.py](upper.py) checks the resulting private bits against [install.json](../install.json) on every input and checks actual placement. [upper.json](upper.json) encodes each gate by two XOR masks in hexadecimal and its depth. Bit zero of a mask selects constant one, bits 1 through 9 select the chronological signs, then the gate outputs follow in order. The 255 private output masks use that same list. The displayed compiler has depth 10. The theorem optimizes product count.

## 3. Why two auxiliary products can never suffice

Suppose $g\le257$. By the [degree checks](../Cubics.md) neither of the first two products can supply a gain. Consequently the first two products $P,Q$ must be auxiliary and every subsequent product must lie in
$$
 H+\langle P,Q\rangle .
$$
In particular the third product, corrected by a combination of $P,Q$ and the original readings, gives a nonconstant invariant $F$ of degree three or four. The cubic cases are excluded in [the separate proof](../Cubics.md). We now exclude every quartic case.

Use equality modulo affine functions throughout the classification. Such corrections can be added to any input of a later product. Normalize $P=ab$ for linear $a,b$. If $Q$ uses no $P$, a quartic requires the third product to multiply two independent linear combinations of $P,Q$ with affine shifts. Boolean squaring is identity, so a product using $P+Q$ on one side and $P$ on the other becomes a product using $P,Q$ separately after absorbing a linear multiple of $P$. More explicitly,
$$
 (P+u)(P+Q+v)=(P+u)(Q+1+u+v).
$$
Corrections by $P,Q$ can be absorbed by changing the opposite constants modulo affine. Thus the invariant has form A below. For nested $Q$, use the same squaring identity to write $Q=(P+c)d$ up to an available multiple of $P$ and an affine correction. Here $c,d$ are affine. The third product must involve $Q$. A factor containing both $P,Q$ alongside another containing $Q$ can be reduced by the same identity. Absorb any output multiple of $Q$ by shifting the other factor. A remaining term $Q+\alpha P$ in the first factor becomes $(P+c)(d+\alpha)$ up to affine terms, with the same stored span. This leaves two cases.

* **A.** $F=(P+u)(R+v)$, where $P=ab$, $R=ij$ and $u,v$ are affine. This includes the independent case $Q=R$. It also covers a nested third product $(Q+e)(P+u)+\rho P$, since
$$
 (Q+e)(P+u)+\rho P=(P+u)\big(d(1+c+u)+e+\rho\big)
$$
modulo affine. Here the second actual stored product remains $(P+c)d$. Its correct recovery is essential.
* **B.** $F=((P+c)d+e)f+\rho P$, with affine $c,d,e,f$ and $\rho$ a bit. Here the stored $Q=(P+c)d$.

In either case the degree-four coefficients form the exterior product of four independent linear forms. Indeed the coefficient of a square-free four-element monomial is the determinant of the associated four columns in characteristic two. Write $W$ for their span. In A it is spanned by $a,b,i,j$. In B use $a,b$ and the linear parts of $d,f$. Changing the basis of the first plane only adds linear terms to $P$ and these are absorbed in the remaining parameters. This also holds for $R$ in A.

## 4. A finite enumeration with small certificates

The following are the full reductions used in [quartic.py](quartic.py). Its internal nine-bit integers put the first sign at the high bit, a simultaneous coordinate reversal of the input and all masks.

**Leading terms.** Iterate all 3,309,747 four-planes in reduced row echelon form, one per possible $W$. Their basis products agree with the desired top term. Apply $\Delta$ to the nonconstant monomials of degrees at most three. The 129 columns have rank 125. A quartic leading product has a correction iff its difference belongs to this image. Sixteen verified orthogonal tests discard immediate failures before full elimination. Exactly 3,619 planes pass. Each has 16 corrections modulo constants, from the four-dimensional kernel. This enumerates 57,904 invariants.

**Essential coordinates.** Let $K=\{v:F(x+v)+F(x)\text{ is constant in }x\}$ and $E=K^\perp$ in the linear dual. These directions form a subspace, and their constant changes are linear in $v$. Extend that functional to the whole space and subtract it. Thus $F$ is a function of $E$ modulo affine terms. Necessarily $K\subseteq W^\perp$, since otherwise contraction of the quartic term has a nonzero cubic part. The checker tests all 31 nonzero directions in $W^\perp$ against the lower-degree correction. The distribution of $\dim E$ is

| Dimension | 4 | 5 | 6 | 7 | 8 |
| --- | ---: | ---: | ---: | ---: | ---: |
| Invariants | 28 | 32 | 324 | 28,568 | 28,952 |

Three products involve at most six linear input forms. Thus only 384 candidates remain. Restricting their descriptions to $E$ preserves all possible first two product spaces. In A a constant change along $v_0\in K$ has quadratic part $u(v_0)R+v(v_0)P$ where the coefficients mean linear parts. Both must vanish. In B the same test first forces the change of $c$ to vanish by the $df$ term, then that of $e$ by the nonconstant $f$ term. Thus all actual factors, including the stored nested factor in A, use only $E$ and constants.

**Symmetry.** The affine permutation shifting the window left and appending $1+[385]$ in high-bit-first encoding preserves the matching. The program checks this on all pairs. Conjugating the input by this permutation preserves both the allowed linear reads and the invariant target. Modulo affine functions it reduces the 384 candidates to 60 representatives. Computing the truth table on a linear section of $E$ determines the required function modulo affine.

**Factor recovery.** A four-plane has 280 unordered splittings into complementary two-planes. Enumerate all, with canonical basis products $P,R$. Modulo functions of degree at most two solve
$$
 F+PR=uR+vP.
$$
In A this follows by expansion. In B choose the second plane from $d,f$. The function $df+R$ is affine, so take $u=c$ and $v=df+R$. In either case the kernel of the displayed linear system consists precisely of additions from the plane of $R$ to $u$ and the plane of $P$ to $v$. This follows in coordinates adapted to the two planes by comparing cubic monomials. The checker confirms rank $2\dim E-4$ in every splitting.

* For A enumerate all solutions and both constants on each side. Test the full equation modulo affine. Retain $P,R$. Also try both choices for the stored first product and each nonzero direction $d$ of the opposite plane. If $w$ completes $d$ to that plane then $c=w+u$ modulo $d$ and constants by the nested identity above. Replacing $w$ by $w+d$ changes the stored product only by an affine function. Changing the constant of $d$ adds $P$ plus an affine function. Keep the span of $P,(P+w+u)d$ as well.
* For B try both orders, every ordered basis of the second plane for $d,f$, and both constant shifts on each. The component of $v$ outside $W$ must vanish. For $c$ take the representative $u$ just solved. Replacing it by an affine function of $d,f$ added to $u$ changes $cdf$ by a multiple of $df$, absorbed into $ef$. Test membership of $F+(P+u)df$ in the span of $P$, affine functions and all products of $f$ with a linear form. For the stored second product retain both $c=u$ and $c=u+f$. The other choices add only affine terms or multiples of $P$.

Exactly 10 representatives have surviving choices. Deduplicate by the two-dimensional span of the first two gates modulo affine, using its two smallest nonzero truth tables after removing constants and linear terms. This leaves 8,969 candidate spaces.

## 5. A certificate that no later gate escapes

Let $B$ consist of the nine raw columns and the two candidate auxiliary columns. Find a set $S$ of paired residues on which every product $uv$ of linear combinations of $B$ satisfies the following implication for $w$ in the span of $B$.
$$
 \Delta(uv+w)|_S=0
 \quad\Longrightarrow\quad (uv+w)|_S\text{ is constant}.
$$
On the right both members of each pair are included. Constants in factors are immaterial since the extra terms can go into $w$ or the final constant. Given this certificate, all later columns restrict to the affine span of $B$ on $S$, by induction. Indeed each new gate has global difference in the span of $\Delta B$, so there is a correcting $w$ to which the displayed implication applies. This proves the induction without assuming any particular gate order after the first two. On more than 12 pairs the restricted span cannot contain all indicators, since its dimension is at most 12.

To find a certificate first even allow arbitrary quadratic combinations in $B$. Eliminate the difference columns on the current mask $S$, carrying along the actual truth columns. Every relation gives an invariant on $S$. Retain a largest cell of common agreement of all basis relations and iterate until all relations are constant on the mask. This guarantees the implication there. The selection is only a way to find a certificate. Its success or failure is checked for every candidate. For 13 candidates this relaxation gives too little. Start over for those and enumerate each nonzero first factor in the span of $B$, solving linearly for all second factors and corrections. Retain a largest common cell as before. Every successful terminal mask passes the implication for all products.

| Pairs on terminal mask | 192 | 224 | 228 | 232 | 240 |
| --- | ---: | ---: | ---: | ---: | ---: |
| All quadratics | 59 | 644 | 7 | 35 | 8,211 |
| Individual products | 12 | 0 | 0 | 0 | 1 |

Every terminal mask has at least 192 pairs. The [data](quartic.json) include one certificate per size and method and the digest of the complete regenerated list. Each example gives two normalized truth tables in binary window order, the two ancillary columns in phase order and the paired-residue mask. Bit zero always has index zero. This finishes the quartic exclusion. Together with the cubic exclusion, 257 is impossible and the 258-gate construction is sharp.

Run `bash verify.sh` in this directory for the upper construction and both lower checks. These are Python integer certificates with exhaustive finite reductions and written proofs. The .obl and Lean scopes are given in the parent report.
