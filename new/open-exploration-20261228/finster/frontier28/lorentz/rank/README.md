# 188 · The exact Jordan differential and the five-neighbor test

[Graph and Clifford coordinates in 17](../../../support/split/README.md) · [Minors](minors.txt) · [Direct calculation](check.py) · [Independent inverse calculation](replay.py) · [Replay](verify.sh)

Take $X_i=I+\Gamma(v_i)$ of trace four, as in 17. Use $v_i=\pm\sqrt2 e_j$ for W and the sixteen even sign rows divided by $\sqrt2$ for D. Set $q=|v_i|^2-1$, constant on the respective configurations. An edge has $|v_i-v_j|=2$. On arbitrary nearby trace-four Hermitian shapes use the full matrix equations
$$
 (X_i X_j-\lambda_{ij}I)^2=0,\qquad \lambda_{ij}=(\det X_i\det X_j)^{1/4}>0
$$
on each edge. The derivative permits **all** 15 real traceless Hermitian coordinates at each vertex. In particular the system here is stronger than the first-order compression test of 17.

| Base | Edges | Columns | Exact real rank | Kernel | One moving site |
|---|---:|---:|---:|---:|---:|
| W | 40 | 150 | 130 | 20 | 15 |
| D | 80 | 240 | 220 | 20 | 15 |

## Kernel and proof of rank

For $X=I+\Gamma(v),Y=I+\Gamma(w)$ write $q_v=|v|^2-1$. The Clifford identity gives
$$
 XY+q_vq_w Y^{-1}X^{-1}=2(1+v\cdot w)I .
$$
At a contact $1+v\cdot w=q$ and $\lambda=q$. For vector variations $u_i,u_j$ the derivative of $1+v_i\cdot v_j-\sqrt{q_{v_i}q_{v_j}}$ equals $-(v_i-v_j)\cdot(u_i-u_j)$. Multiplying the identity by XY therefore shows that translations $u_i=c$ annihilate every derivative. Common unitary infinitesimal conjugations also annihilate them by equivariance. These 15 are independent since the supports span the Clifford vectors, whose joint commutant is scalar. The five translations are independent modulo them since conjugation variations average to zero and translations are constant. This gives the upper bounds. Translations are tangents only. This argument does not require finite Euclidean translation invariance.

For $R_i$ traceless Hermitian put
$$
 N=X_i X_j-qI,\quad
 h=\frac q4\operatorname{tr}(X_i^{-1}R_i+X_j^{-1}R_j),\quad
 P=R_i X_j+X_i R_j-hI.
$$
The Jacobian output is $NP+PN$. The direct script takes the five generators of 17 in order, followed by $\mathrm i\Gamma_a\Gamma_b$ for lexicographic $a<b$. All entries lie in $\mathbb Q(\sqrt2,\mathrm i)$ with denominators supported on 2 and 3. Reduction modulo 10009 sends both radicals to the smallest positive roots of 2 and $-1$ respectively. The [ledger](minors.txt) has four lines per graph, giving vertex count, zero-based row indices, column indices and determinant residue. Edges are lexicographic unordered pairs and each matrix is flattened row first. The minors of orders 130 and 220 have residues **8159** and **4907**. These prove nonvanishing over the number field and hence independence also for real coefficients of those columns. The script checks the explicit twenty directions and every one-site block separately.

The second script instead uses $A=X^{-1},B=Y^{-1}$ and the Hermitian equation
$$
 Y-2\lambda A+\lambda^2 A B A=0 .
$$
This is the original residual left multiplied by A and right multiplied by $(XY)^{-1}$, so differentiation at an exact zero gives the same rank. Use $dA=-A(dX)A$, similarly for B. The script changes the Clifford realization, uses ordinary traceless Hermitian matrix units, and performs separate fraction-free elimination modulo 41 with $\sqrt2\mapsto17$ and $\mathrm i\mapsto9$. The second family is exactly the first after swapping tensor factors and rotating each Pauli triple by the even permutation mapping X to Z, Y to X and Z to Y, a unitary change of basis. Neither rank is inferred from a numerical tolerance. Modular array multiplications reduce after each matrix product, with all intermediates within signed 64-bit range.

## A sharp test using just five neighbors

At a single moving site with other vertices held fixed, the restricted Jacobian is injective **if and only if** the selected incident difference vectors span $\mathbb R^5$. Necessity follows from the vector derivative above. For sufficiency select any five spanning differences. By signed permutation symmetry it suffices to check the first vertex. All five-subsets are counted below.

* At W spanning means that each of the four remaining coordinates occurs, with both signs on one. Thus $4\cdot2^3=32$ of 56 subsets span.
* At D after sign changes the differences are proportional to $e_i+e_j$ for the ten pairs of five indices. Along each edge a vector perpendicular to the differences has opposite values at its endpoints. Thus spanning means no bipartite component including isolated vertices. With five edges this requires a connected odd unicycle. There are twelve five-cycles and $10(9+6)$ triangles with two attached vertices, counting two direct attachments or a two-edge chain. Thus 162 of 252 subsets span.

[Independent replay](replay.log) finds exactly 32 and 162 such blocks with **both** full normal rank and full 15-column Jordan rank modulo 41, proving sufficiency by exhaustion. Seven arbitrary neighbors always suffice. Six can miss a coordinate at W, or be a complete bipartite graph of sizes two and three at D. A nonspanning graph at D has at most six edges by the bipartite bound if connected, or the disconnected five-vertex bound otherwise.

For each spanning choice take a real 15-component nonsingular minor. The implicit function theorem with the five neighbor matrices as parameters gives **at most one** nearby central shape solving the full equations for given nearby neighbors. This applies to conditional clouds as well when the five incident equations hold almost surely under the independent products. Fubini gives a common tuple of five neighbors for almost every central point. Those points coincide, provided all six neighborhoods are sufficiently small. This reasoning uses the full matrix equations and supplies no implication from scalar eigenvalue constraints alone.

Run `sh verify.sh` with Python, NumPy and python-flint. The two scripts only require the files here. The rank certificate is exact computational algebra with a written upper bound and uniqueness proof.
