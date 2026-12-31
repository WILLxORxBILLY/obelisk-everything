# What a free crossing can identify

[Report 27](README.md) · [Lean calculations](lean/Lean.md) · [Nine laws](mass.json) · [Exact tests](mass.py)

## 1. Hold the experiment fixed and vary its law

Use the [Obelisk algorithm](../../../algorithm-20261223/ALGORITHM.md) on two levels. On words, compare actual answers and legal continuations. On candidate laws, keep just the specified tests of those laws. Identification requires constancy of the requested result on each attained fibre. An actual census of visits or a measured histogram of every named input would already disclose more.

The [three-block instance](../intrinsic/packet/README.md) has 36 counters, 286 indexed late covers and one early history. The early history admits 4,096 sign words with three visible address bits and nine remaining bits. The 286 positive and negative flat names number 269 and 17 respectively. Their named covers are the copies of $012$ or $015$ hitting $E_0$ together with the corresponding completion. The early address is $A_j=w_j+w_{j+3}+w_{j+6}$ modulo two. Use [all 4,382 original rows](../signed/atlas/partition1.csv) with the raw code given by the prescribed [nine-window installation](../prepare/install.json). The old count column stays fixed as evidence. The candidate laws in this report are alternative ensemble assignments on those same rows.

The [prediction experiment](../../../3-studies/gravity-and-charge/earlier/gravity-complexity/prediction.md#L19-L30) supplies conditional fair independent signs given history and allocation. Under it, conditional on the early history all 4,096 words have equal weight. The masses of the histories remain free. A second question asks how much of this fairness can be **inferred** from crossings if the conditional law is also unknown. The latter allows additional alternatives. All laws used for the main theorems give each raw word positive mass.

Write $a$ for total active mass, $L=1-a$, $x_i$ for flat masses, $b=\sum_i\epsilon_i x_i$ for the signed flat contribution. Let $w_A$ be the conditional address weights and $p_A$ the laws of phase given address. The counted law has
$$
 a_*=4/147,\qquad b_*=6/7,\qquad
 x_i=1/294,\qquad w_A=1/8,\qquad p_A(j)=1/512 .
$$
Every flat word then weighs 512 times one active word. None of these values is used as an axiom of the identification test below.

## 2. The same disk and the same defect

Use [F09–F11](../history/README.md) and [the actual four slides](../triangle/Transport.md). At each delay $j$ the active sign is $f(i+j)$ for phase $i$, where $f$ is the product of the chronological signs at offsets $0,4,6,10$. Its sum is zero. The shifts span the real mean-zero functions. Keep the flat signs $\epsilon_i$ and the old names. Put $m_{Aj}=E_{p_A} f(i+j)$, $u_j=E_w m_{Aj}$ and $v_j=E_w m_{Aj}^2$.

For multiplication by the answer sign $T_j$ and conditional projection $P$, the defect $PT_j(I-P)T_jP$ multiplies by $1-m^2$ on each cell, zero on every flat. Its expectation is $U_j=a(1-v_j)$. This is the signed defect, even if the address permutation is not measure preserving. Do not replace it by the constant-mode defect of an ordinary pullback, which is zero. With signed depth $d_j=b+a u_j$ the height is $1-|d_j|$. Write $t_j=r_j^2=d_j^2+U_j$. Folding takes the annulus to the disk of area $\pi U_j$ in the half-ball. Sphere and cylinder area agreement on the wall gives no mass for an indexed history.

Let $T_0=b^2+a$, $F=3T_0^2-64a$ and $R_j=3t_j^2-64U_j$. Here $T_0$ is a scalar reference radius squared, independent of the sign operator. With brackets for an arithmetic average of tests, $[u]=0$ by balance at each input. [Appendix on the formal calculation](lean/Lean.md) proves
$$
 [R]=F+3[(t-T_0)^2]+6T_0a^2[u^2]+a(64-6T_0)[v].
$$
Therefore $[R]=0$ requires $F\le0$. At $F=0$ it forces each $p_A$ uniform. At $F<0$ an error of at least $58a[v]$ above the baseline can be hidden. The [countermodels](Ambiguity.md) work even with each $R_j=0$ separately. Appendix B proves attainability for the mean test throughout the feasible interior. Its individual-delay examples do not assert the same for the whole interior.

A useful independent test is the fourth return $W_j=aE_w[(1-m_{Aj}^2)m_{Aj}^2]$. On the stated positive support $|m_{Aj}|<1$, so $[W]=0$ is equivalent to all conditional phases uniform, without knowing either mass. In that case $U=a$. This fourth return concerns conditional answer reuse. The four slides themselves yield just **one** binary answer. They are different tests. The signed entropy of the answer given the names is $aE_w g(m_{Aj})$, with $g(x)=h_2((1-x)/2)$. Axial and spectral entropies are $g(d_j)$ and $g(\sqrt{t_j})$. Joint entropy adds the name entropy to the conditional one. The equilibrium circle at depth zero has radius $1/\sqrt2$ and concerns a distinct sum maximum. None of these distinctions is removed by the crossing.

## 3. All invariant crossing laws

Grant stationarity under the supplied advance and any menu of total permutations of raw words. An invariant positive law is constant on each orbit of the generated group. Conversely such masses suffice, without any clock choice. To admit the target every permutation must preserve the active and flat blocks since their target atom weights differ. The [fixed linear obstruction](native/Native.md) even separates those blocks independently of stationarity on the disjoint implementation. With advance every active orbit consists of whole addresses. Requiring the source's conditional sign law directly has the effect of joining all active atoms for this calculation.

Let $c$ count active orbits and $k$ flat orbits, including any extra equalities granted within a block. Choose positive conditional masses on the orbits in each block and spread each evenly inside that orbit. Write $\rho=b/(1-a)$, the mean flat sign under this conditional choice. All $m_{Aj}$ vanish. Every crossing now reduces to
$$
 3\left(a+\rho^2(1-a)^2\right)^2-64a=0.
$$
For $\rho\ne0$ this has exactly one root in $(0,1)$. The squared radius in parentheses belongs to $[0,1]$ and its derivative has magnitude at most one. The residual decreases with derivative at most $-58$ and the endpoint signs are opposite. If $\rho=0$ no positive solution exists. Thus the two open orbit simplices with $\rho=0$ removed parametrize the **whole** solution set. Its dimension near the counted law is $c+k-2$. The full counted law is unique precisely when both blocks are individually transitive. Stationarity alone would still leave the relative mass free.

With the four-slide port available separately in three directions, its shifts and the advance connect all active states. At each phase one can advance to a hit, toggle a chosen bit and reverse the advance. The inactive names stay fixed. This leaves **285** free parameters, even after crossing. Grant symmetry under all indexed copy permutations of each triple type and one parameter survives. Under the fair-sign source an explicit alternative has $a=12/961$, $b=22/31$, positive and negative flat totals $1631/1922$ and $267/1922$. It passes all delays and all the original within-type symmetries. This point appeared in [the historical weight calculation](../intrinsic/README.md). The orbit classification explains its persistence here. [Lean](lean/Lean.md) gives an entire rational curve.

If equality among all flat masses is added, $\rho=126/143$ fixes the counted aggregates by the same argument. Equality of those masses does not follow from relabeling copies of one indexed triple. On the other hand, even if $a,b$ are fixed, moving one count unit from the second positive flat to the first leaves every old scalar crossing and every signed moment intact. Just two atoms change, the minimum possible for normalized laws. Equalities demanding preservation of a selected probability measure are separate from the existence of a reversible word. A single actual trajectory of the present block-preserving controls stays in its starting block, so it cannot realize the full-support ensemble by its visit frequencies.
