---
title: The full critical three-negative-level budget theorem
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/critical-core-square-gram.md
  - theory/acquisition/critical-budget-completion-schur.md
  - theory/acquisition/critical-zero-spare-closure.md
  - theory/acquisition/critical-signed-scalar.md
  - theory/acquisition/critical-three-negative-stratum.md
  - engine/coherent_bridge/verify_critical_core_mass_bernstein.py
---

# The full critical three-negative-level budget theorem

**At $\eta=2\sqrt2$, the three-negative-level sufficient quartic is nonpositive for arbitrary spacings, masses, complex coherences, and compatible finite-dimensional positive completions.** Use the fixed normalized spectral interval $[-1,1]$, the critical gauge $g=-u^*\operatorname{diag}(y)v\ge0$, and $1/2\le s=\|c(G)v\|^2\le2/3$. Here $\chi$ is the squared norm of the positive port in the span of the projections of $v$ onto its occupied eigenspaces. For $\chi\in[1/2,1]$,
$$
 F\le\mathcal P=F_9+\frac{11}{2700}D
 \le-\frac{1-\chi}{750}.
$$
For $0\le\chi\le1/2$ the established low-budget cut gives $\mathcal P<-1/1000$. The result includes zero spare mass, all singular measurement fibers, and arbitrary spectral multiplicities. Zero negative masses or coincident negative levels use the established lower-support results. The unrestricted-support quartic and extension to smaller diameters lie outside this theorem.

## From the core margin to the physical witness

For a fixed negative port and normalized core direction $\widehat u$, use the [half-budget chord and completion bound](critical-budget-completion-schur.md). With $U,B,w$ the filtered core matrices and vector, and $\delta=(3U/4-B+5I/12)w$, it gives
$$
 Q_c-\lambda_+\ \ge\ Q_c-4\delta^*U\delta\ \ge\ T_f .
$$
The final expression is the [phase-uniform square lower bound](critical-core-square-gram.md#an-explicit-four-dimensional-phase-gram). Its defect charge keeps the actual diagonal correction and uses the rational upper bound $3/20+(27/5)a_d$ on the weighted odd defect. If $T_f\ge1/750$, the chord gives $-\mathcal P\ge(1-\chi)/750$ on $[1/2,1]$, since $-\mathcal P(1/2)>1/1000$ by the low-budget cut and $-\mathcal P(1)\ge0$ by the saturation theorem. The exact [one-axis maximization](critical-three-negative-stratum.md) extends the bound, uniform in the one-axis energy, to every compatible finite completion with the same coherence and spare mass. A completing axis on an occupied level stays perpendicular to the negative axis in that eigenspace. The physical sign follows from the established two-sided transfer $F\le\mathcal P$. At $\chi=0$ the low-budget cut applies directly.

## Exact bound for the filter cost

Write $J=i\sqrt2$, $K(y,z)=[1+J(y-z)]^{-1}$ and let $\tau$ be the nine-node tail. For $q_t(y)=2(y-t)^2$, the polynomial
$$
 \prod_t(1+q_t(y))-42000\prod_t q_t(y)
$$
has positive endpoint values and zero roots on $[0,1]$, by exact rational Sturm counting. The ratio is even, so $|\tau(y)|^2<1/42000$ on the whole interval. The difference of each unfiltered and filtered core port matrix has form $\operatorname{diag}(\tau) U_{\rm p}\operatorname{diag}(\bar\tau)$ or the corresponding expression in $B_{\rm p}$. The port matrices are positive contractions, so both differences have norm at most $\epsilon=1/42000$.

The part of $T_f$ preceding the defect charge is
$$
 w^*\left[ 2B^3-\tfrac23B^2-(UB^2+B^2U)
 +\tfrac13(UB+BU)-BUB+\tfrac34 U^3 \right]w-4\delta^*U\delta .
$$
Telescoping the matrix products costs at most $s\epsilon[3(2+2+1+3/4)+2(4/3)]$. For the last term, $\|3U/4-B+5I/12\|\le7/6$ and the operator change has norm at most $7\epsilon/4$. Its cost is at most $4s\epsilon[(7/6)^2+2(7/6)(7/4)]$. Using $s\le2/3$, the total is strictly less than $1/1500$. This compares two scalar core tests.

For the polynomial test use
$$
 a_d^+=\sum_i b_i\frac{2(1-y_i^4)}{9-4y_i^2+4y_i^4}\ge a_d .
$$
This drops the denominator $1+2y_i^2$ from nonnegative terms. Define $T_{\rm p}^{+}$ using the unfiltered port matrices, this upper defect charge and the same $w$, masses and diagonal correction. The estimates show
$$
 T_{\rm p}^{+}\ge1/500\quad\Longrightarrow\quad T_f\ge1/750 .
$$

## Compact raw Gram numerator

Select an axis of maximal negative amplitude and make it first. Use raw ratios $(1,b,k)$ with $b,k\in[0,1]$. The raw positive coordinates are
$$
 u_0=(k-bZ,(1+k^2)Z,-1-bkZ),\qquad
 n=1+b^2+k^2,\quad \nu=(1+k^2)(1+nZ\overline Z).
$$
The ports are obtained by dividing by $\sqrt n,\sqrt\nu$. This affine chart and its projective point at infinity cover the full compatible core space.

Write $D_i=9-4y_i^2+4y_i^4$, $C=\prod_iD_i$, and $L_K=\prod_{i<j}(1+2(y_i-y_j)^2)$. All such factors are strictly positive. Use $B_0,U_0$ for the raw port matrices built from $L_K K$, so $B_{\rm p}=B_0/(nL_K)$ and $U_{\rm p}=U_0/(\nu L_K)$. Put $A_0=3nU_0/4-\nu B_0+5n\nu L_K I/12$. The numerator contracts the endpoint factors $C\bar c_i c_j(v_0)_i(v_0)_j$ with
$$
 \begin{split}
 M={}&2\nu^3 B_0^3-\tfrac23 n\nu^3L_K B_0^2
  -n\nu^2(U_0B_0^2+B_0^2U_0)\\
 &+\tfrac13 n^2\nu^2L_K(U_0B_0+B_0U_0)
  -n\nu^2 B_0U_0B_0+\tfrac34 n^3 U_0^3-4n A_0U_0A_0 .
 \end{split}
$$
On a diagonal entry $C|c_i|^2=C(4+2y_i^2)/D_i$, and on off-diagonals $C/(D_iD_j)$ is a polynomial because $i\ne j$. One factor $D_i$ per level therefore suffices. Subtract the cleared charge
$$
 L_K^3 n^4\nu^3 C\left[
 \frac{11}{2700}\left(\tfrac83 s+\tfrac3{20}+\tfrac{27}{5}a_d^+
        -\sum_i L(y_i)|\widehat u_i|^2\right)+\tfrac1{500}
 \right] .
$$
Here $L(y_i)=4/9-d_u(y_i)$ is the local diagonal defect correction. The result is exactly $(T_{\rm p}^{+}-1/500)n^4\nu^3 C L_K^3$.

Extract the coefficients of $Z^i\bar Z^j$ as a $4\times4$ Hermitian matrix. The checker verifies phase degrees at most three in each variable and a real diagonal. Homogenization retains the point at infinity. Each entry is a polynomial over $\mathbb Q(i\sqrt2)$ in $(y_1,y_2,y_3,b,k)$ with degrees bounded coordinatewise by $(16,16,16,14,20)$.

## Complete tensor Bernstein certificate

Selecting the maximal negative amplitude leaves the three levels in arbitrary order in the algebra. Simultaneous reflection of the levels and conjugation of the ports preserve the scalar test. A global phase resets the critical gauge if required. Thus the pivot level can be in $[-1,0]$. Permute the other axes if exactly one is strictly negative. Every spectrum falls in one of the closed spectral boxes
$$
 [-1,0]^3,\qquad [-1,0]^2\times[0,1],\qquad [-1,0]\times[0,1]^2 .
$$
Each uses the entire mass square $[0,1]^2$. The boxes retain ties at zero, endpoints and ties in selecting the maximal amplitude. The transformations preserve the full normalized spectral interval for the completion.

For a coordinate of degree $d$ on $[\ell,h]$, the Bernstein control of $x^p$ at index $j$ is
$$
 \sum_{k=\max(0,j-d+p)}^{\min(j,p)}
 \frac{\binom{p}{k}\binom{d-p}{j-k}}{\binom d j}\,
 \ell^{p-k}h^k .
$$
It follows by evaluating the order-$d$ blossom of $x^p$ at $j$ upper endpoints and $d-j$ lower endpoints. The code applies the tensor product of these exact rational transforms. Bernstein basis weights on the boxes are nonnegative and sum to one, so PSD of all controls implies PSD of the Gram throughout the closed box. Each control is tested by outward-rounded Hermitian elimination, checking a positive pivot before dividing.

There are $17^3\cdot15\cdot21=1{,}547{,}595$ controls in each box, streamed in 17 slabs of 91,035 controls. **All 4,642,785 controls passed without subdivision.** Hence $T_{\rm p}^{+}\ge1/500$ for every compatible direction. The bound transfers back to the filtered core square and then to the full quartic as above.

## Verification receipt

Run the checker from the repository root.

~~~sh
.venv/bin/python engine/coherent_bridge/verify_critical_core_mass_bernstein.py --identities-only
for box in nnn nnp npp; do
  .venv/bin/python engine/coherent_bridge/verify_critical_core_mass_bernstein.py --octant "$box" --margin 1/500
done
~~~

The identities check includes the rational Sturm count, filter error constant, exact reconstruction of Bernstein basis values, and independent exact evaluation of the cleared numerator at filtered and unfiltered symbols with complex phase. It also evaluates $\mathcal P,F_9,F$ separately on an off-node positive-spare symbol at $\chi\simeq0.779842$. The certified values are approximately $-0.0131743708159$, $-0.0136172659363$, and $-0.0136173271903$, respectively.

The checker also has a direct filtered anchored mode. At margin $1/200$, both pivot charts passed all 20,475 controls each on $-7/8\le y_2\le7/8$ and the full mass square. The overlap bound reduces endpoint-anchored distinct triples to this interval. This gives the stronger anchored bound $\mathcal P\le-(1-\chi)/500$ for $\chi\ge1/2$.

Checker SHA-256 is 971f370a546c8e84b93edf90bb4c35e9ad6526e7e1e2b00bb160d62d78c3846b. It pins the source Gram construction and checker. This receipt is local. No commits or tags were created.
