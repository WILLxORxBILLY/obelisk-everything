# 184 · Crossing on 702 rays via signed support correlations

[Six-star proof 175](../../coherence27/balanced/README.md) · [Product formula 16](../../support/codes/README.md) · [Exact gluing](extra.py) · [Certificate](check.py) · [Second reader](independent.py) · [Ledger](ledger.csv)

## 1. The mixed law

Keep all 222 balanced rays of 175 with arbitrary squared radii $a\ge1$. Add, in every one of the six stars, the **80 oriented ternary directions**
$$
 e_i\wedge(\pm e_j\pm e_k\pm e_l)/\sqrt3
$$
with any three distinct other indices. On the additional rays allow
$$
 a\in[1,21600/12769]\ \cup\ [54/25,\infty).
$$
These 480 directions are distinct from each other and from the original rays by the coordinates of their nonzero edges. Allow arbitrary correlations of direction, radius and trace. The physical matrices on the positive-trace part have the form $t(I+\sqrt a\,H(U))/4$ at physical trace t. There are no further assumptions on the nonpositive-trace part beyond admissibility. Use two independent copies of the whole measure.

**Theorem.** At $\kappa=7/172$, $S+\kappa T\ge47/2752$. Equality consists of the six W and twelve D laws of 175 at their nominal spectra, at physical trace one. In particular, a single population can use every new and old direction together. The bound uses their cross terms. The same interval of W optimality above this crossing follows by interpolation with [155](../../advance25/global/README.md).

There is a real geometric obstruction to dropping the radial condition **in this proof**. The four rows of
~~~
 0  1  1  1
-1  0  1 -1
-1 -1  0  1
-1  1 -1  0
~~~
divided by $\sqrt3$ form an orthonormal frame in four coordinates. Add the remaining coordinate axis of that star and both signs. The ten resulting points at $a=2$ form a rotated W, attaining the exact target with **80 percent** ternary mass. Thus a uniform positive charge on ternary interactions, as below, is impossible over all radii. The obstruction is to a strict remainder and the discrete equality list. It gives no cheaper law and no necessary width for the exclusion interval.

## 2. The new gluing computation

Represent the local direction as $s/\sqrt k$ for $s\in\{-1,0,1\}^5$, $k=|\operatorname{supp}s|\in\{1,3,5\}$. Use the same skew signed matchings as 175. They preserve k. The transported pair cost averaged over the matching is still a lower bound by the convex hinge and the trace-square tilt of 175. Variables below are the two **transported** strings in one chart. Let the supports have sizes k and l, intersection h and m disagreements there. Define
$$
 E_0=h-kl/5,\quad E_j=\sum_{|T|=j}\prod_{a\in T}s_a s'_a\quad(1\le j\le4).
$$
Each is a PSD kernel after matching average. For the sign characters this follows directly from §3 of 175, with zeros allowed in any monomial. For the centered support, sum the axis centered-index features of 175 over the active coordinates. Their averaged matrix is PSD by the six-vertex incidence projection.

On ternary pairs only we also use
$$
 E_1(h-2),\qquad E_2(h-7/3),\qquad E_1\left([h=3]-1/6-(h-2)/2\right).
$$
These involve the **joint location of the omitted and signed coordinates**. The following computation proves PSD and tests a natural but invalid fourth extension.

Index rows by chart i, a signed subset T of size r and the remaining occupied coordinates A of size $3-r$ disjoint from T in that chart. Before transport the unsigned matrix for the residual supports A and B at a common T is
$$
 L_1=|A\cap B|-(3-r)^2/(5-r),\qquad
 L_2=[A=B]-1/\binom{5-r}{3-r}-L_1/\binom{3-r}{2-r}.
$$
Use $L_2$ only for $r=0,1$. Multiply by the signs of T on each side and sum over T. For $(r,j)=(1,1),(2,1),(1,2)$ these are precisely the three new terms. The extra test is $(0,2)$.

For cross-chart entries, transport the first row to the second chart. The common edge gets a minus sign. In each of three matchings the expectation vanishes if T includes exactly one element of a residual matched pair. Each whole matched pair gives minus one. Keep only terms sending T to the target signed subset, apply $L_j$ on the transported residual supports, and average. For diagonal blocks use the identity. The rational symmetric matrix F obtained this way has the following exact annihilators expressed as sets Z with $\prod_{z\in Z}(3F-zI)=0$.

| r | j | Dimension | Z |
|---:|---:|---:|---|
| 1 | 1 | 180 | 0, 4, 8 |
| 2 | 1 | 180 | 0, 4 |
| 1 | 2 | 180 | 0, 6 |
| 0 | 2 | 60 | −6, 0, 3, 8 |

[Exact test](extra.py) clears denominators by 18 and multiplies integer matrices with arbitrary precision. Thus the first three matrices are PSD by symmetry. The last, unsigned, has eigenvalue −2, since removing that factor leaves a nonzero matrix. This invalidates using that full positive channel in the gluing argument even though its local residual projection is positive. Its local positivity follows by projecting the incidence columns of the residual subsets off constants, with centered eigenvalue $\binom{3-r}{2-r}$ by direct counting.

## 3. The radial comparison and its replay

Set $f_1=1,f_3=3/5,f_5=1/2$, $b_k=2kf_k^2$, $x=\sqrt{b_k/a}$, similarly y for l. Let $o=2f_k f_l(h-2m)$, $v(x)=(1,x-1,(x-1)^2,(x-1)^3)^t$. With $G=(b_k-x^2)(b_l-y^2)$, $H=(xy+o)^2-G$, the transported normalized excess above $.94$ times $x^2y^2$ is exactly
$$
 [H]_+ - .94 x^2y^2 + .14 G .
$$
This follows by substituting the dot product into 16. The following lower bound J is the certificate.

Read [nine symmetric blocks](blocks.json) in order, dividing their entries by $10^9$. For the first five use respectively $E_0,E_1,E_2,E_3,E_4$ and index the radial blocks in order by $(1,3),(1,3,5),(3,5),(3,5),(5)$. A missing row or column gives zero. For each add the angular coefficient times $v(x)^t M_{kl} v(y)$. For the next three add the ternary terms of §2 in order, each times its corresponding radial bilinear form on ternary pairs and zero otherwise. The ninth term uses angular coefficient one across all pairs, with the three string sizes in ascending order and **the constant entry removed** from the vectors at sizes one and five. All nine matrices are positive definite by exact pivots. By tensoring with the averaged angular matrices, $J/(x^2y^2)$ therefore integrates nonnegatively against the single iid population. Integrability follows from the same determinant floor as in 175.

On every permitted pair the excess expression above dominates J plus
$$
 10^{-5}\begin{cases}
 (x-1)^2+(y-1)^2 & k=l=1\text{ or } k=l=5\text{ with m even},\\
 1 & \text{otherwise}.
 \end{cases}
$$
There are 27 relations after exchanging strings. [Generator](check.py) applies exact bicubic Bernstein subdivision as in 175. At touching leaves it uses radius $2^{-18}$ about $(1,1)$ and checks constant and linear cancellation, positive diagonal dominance after charging every higher coefficient by absolute value times radius to its excess degree. For orthogonal axes and two-disagreement full rows it uses the affine multiplier of H with center value $17/40$ and $67/150$ respectively and common derivative chosen to cancel the mixed coefficient. The multiplier is bounded between zero and one on every cell using it. The admissible ternary range is exactly $x\le1$ or $x\ge113/100$, besides the global bound $x\le\sqrt{54/25}$. Outside leaves are required to lie **strictly** inside the excluded interval on at least one ternary coordinate. All endpoints are certified. [Independent replay](independent.py) builds the direct 122 strings, reconstructs polynomials by rational interpolation, verifies the ledger by a second subdivision method and tests closure of the entire rectangle tree. Of 30,699 leaves, 225 are outside the domain and 30,474 are proved. None is undecided.

Integrating, any positive mass on a ternary label gives strict excess. More explicitly under the trace-square probability write $M=E(1/x^2)$ and $N=E([k=3]/x^2)$. The normalized excess is at least $10^{-5}(2MN-N^2)$ from the ternary terms alone. Equality therefore reduces to 175. The nonpositive-trace reduction, truncation and restoration of trace one at equality remain those of 175.

Run `sh verify.sh` here with Python 3, NumPy and SymPy. The script also rejects a deleted cell. The original simultaneous full-radius trials failed, including attempts allowing extra angular features and radial degrees. Discovery used sampled cone optimization with iterative cuts (`python3 band.py 135 4 4 b12 1.12 1` followed by `python3 convert.py b124.npz` in a temporary directory with CVXPY and Clarabel). Solver accuracy warnings and discretized minima have no evidentiary role. The exact certificate uses the slightly more conservative endpoint 1.13. At fixed size all matrix contractions require a constant number of operations per supplied atom after label access. Direct price still scales quadratically with sample count. Projection is a proof operation. The added ternary directions are supplied matrix geometry, with no additional primitive, occurrence or physical implementation asserted.
