# 212 · How unevenly can seven-label tests pay for the demicube?

[Local price dual 207](../../matrix30/blocks/README.md) · [Contact rigidity 17](../../support/split/README.md) · [Contact Gram 51](../../hinge/width/README.md) · [Uniform cover 210](../tangent/README.md) · [Exact checker](check.py) · [Independent replay](replay.py) · [Witness data](stencil.json) · [Lean](Stress.lean) · [Native stencil](Stencil.obl) · [Log](verification.log)

A uniform test needs a contact fraction above $67/150$ to absorb the inward velocity. A fixed **nonuniform** fractional cover can give a chosen contact as little as

$$
 \boxed{\quad \inf A_{ij}=\frac{4541}{27275}=0.166489\ldots \quad}
$$

and still certify the sign in a neighborhood of D using sets of at most seven labels. This is a strict infimum for neighborhood certificates. At the endpoint the first derivative test can pass, yet a weighted second-order motion always defeats that certificate. In an actual realization of this failure the full iid price **increases**. The result concerns the information needed by a cover, without any assumption that a minimizing physical population uses a prescribed cover.

The proof works for arbitrary spectral splitting. It finds a 15-dimensional space of admissible redistributions of the linear contact payments and controls their second-order effect by an exact matrix flow. This also explains why average coverage alone fails.

## 1. Setting and theorem

Use [210 §1](../tangent/README.md#1-the-certificate). Write $i$ for an even five-bit word, $\sigma_i$ for its signs with a set bit meaning minus, $v_i=\sigma_i/\sqrt2$, $X_i=I+\Gamma(v_i)$, $q=3/2$. An edge flips a pair of bits, with 80 unordered edges in all. Shapes have trace four. At $\kappa=7/172$ put $\lambda=7/50$, $D_{YY'}=\sqrt{\det Y\det Y'}$, $L=\operatorname{tr}((YY')^2)/4$, $C=.86\overline{|z|^2}-.72\overline{|z|}^2$ for the four product roots counted with multiplicity and $F=C-\lambda D_{YY'}$. The target is $47/50$. All entries use independent conditional draws, including diagonal entries. The weights on the sixteen labels can vary freely. For a profile at each label put $b_i=\sqrt\lambda\,\mathbb E\sqrt{\det Y_i}$, $F_{ij}=\mathbb E F(Y_i,Y_j')$.

Use any fixed nonnegative exact fractional cover with $\sum_{B\ni i}a_B=1$, writing $A_{ij}=\sum_{B\ni i,j}a_B$. Take the full-floor bound of 207 at this cover,

$$
 U=\min_{s\ge0}\left\{s^2+\sum_B a_B\max_{y\ge0}
 \big[2(\mathbf1-sb_B)^\top y-y^\top F_{BB}y\big]\right\}.
$$

Then every iid profile cost is at least $1/U$. Call the cover successful if $1/U\ge47/50$ throughout some neighborhood of the sixteen point masses, using support distance up to a single common unitary.

**Equilibrium test.** Set $\theta=67/150$. Give every unordered edge a number $t_e$. For each vertex i and coordinate r impose

$$
 \boxed{\qquad \sum_{e\ni i,\ e\ \mathrm{flips}\ r} t_e=4\theta,\qquad
             0\le t_e\le A_e.\qquad} \tag{1}
$$

1. Feasibility is necessary and sufficient for nonnegative one-sided derivatives of $1/U$ in all point motions. Infeasibility already gives a strictly negative derivative on a balanced Clifford star.
2. Strict feasibility, with $m\le t_e\le A_e-m$ for some $m>0$, guarantees success, including arbitrary conditional clouds. In normalized Hilbert–Schmidt distance a sufficient input radius at each vertex is $10^{-11}m^2$. Equality at the target for the actual price requires uniform D modulo one common unitary.
3. For blocks of size at most seven, (1) implies $A_e\ge4541/27275$ on **every** edge. The bound is attained for (1) but success requires strict inequality. Successful covers approach it arbitrarily closely.

The minimum edge load by itself need not decide feasibility. The test uses **all** the equations. The infimum applies to one fixed cover used for all motions in its neighborhood. If a new cover can be chosen after each displacement, the order of quantifiers changes.

## 2. Stress space and first variation

For a traceless Hermitian velocity $R_i=\Gamma(u_i)+Z_i$ with bivector component $Z_i$, write $P=(I-\Gamma((v_i-v_j)/2))/2$, $J=\Gamma((v_i+v_j)/(2\sqrt q))$. Set $\mathcal A_e=P(R_i+JR_jJ)P$ on its two-dimensional block and

$$ s_e=\operatorname{tr}\mathcal A_e=-(v_i-v_j)\cdot(u_i-u_j). $$

At D the local matrices $F_{BB}=10I$ are positive definite. The unique scalar minimum and block maxima are interior, with scalar $b_i/(47/50)$ and every block variable $1/(16\cdot47/50)$. Consequently the one-sided derivative of $1/U$ is the same as the derivative at uniform masses with entries $b_i b_j+A_{ij} F_{ij}$. Indeed substituting the interior block inverse gives a strictly convex scalar quadratic locally, with positive optimizer. The objective is globally strictly convex in s after the block maxima. The chain rule at stationarity discards all optimizer derivatives. Thus by [17 §1](../../support/split/README.md#1-the-one-sided-derivative-on-a-contact-graph) the derivative is

$$
 \frac{4q}{16^2}\sum_e\left(A_e\operatorname{tr}(\mathcal A_e)_+-\theta s_e\right) . \tag{2}
$$

The trace of the positive part sums positive eigenvalues. For vector motions the compression is scalar and this trace equals $(s_e)_+$. Let T be the map $u\mapsto s$. Nonnegativity for these motions is the support-function comparison of the compact convex set $T^\top\prod_e[0,A_e]$ with the point $T^\top(\theta\mathbf1)$. Separation gives equivalence to membership. Since each difference of vertex vectors has precisely two nonzero coordinates, membership is exactly (1). Conversely one can replace $\theta$ by $t_e$ in (2) under the sum. The result is nonnegative even for split spectra. With strict margins it is at least $(4q/16^2)m\sum_e\|\mathcal A_e\|_*$, where the norm sums the absolute eigenvalues.

There are only **fifteen** free real parameters before the inequalities. Write $t_{i,rs}$ for the edge flipping r and s from i. Every solution of the equations is

$$
 t_{i,rs}=\theta+w_{rs}+\sum_{k\notin\{r,s\}}\sigma_i(k)\,z_{k,rs}.
$$

Here w is an edge weighting on the complete five-vertex graph with zero unsigned sum around each vertex. Each $z_k$ is such a weighting on the four vertices other than k. To prove the formula, expand in sign characters on the even words, using subsets of size at most two as representatives modulo complement. Endpoint invariance permits a character on edge type rs only if its subset contains both r and s or neither. A two-element subset therefore permits an isolated edge and a disjoint triangle. Their zero-sum equations have only the zero solution. A singleton permits a complete four-vertex graph and the constant character permits the complete five-vertex graph. Unsigned incidence has full row rank on each of these complete graphs by the triangle equations in the transposed kernel. This leaves $5+5\cdot2=15$ parameters.

## 3. Why the equilibrium survives spectral splitting

Compare the covered price with the smooth function of [17 §3](../../support/split/README.md#3-a-smooth-lower-bound-and-exact-second-variations). Keep the exact smooth diagonal costs, the determinant floor elsewhere and add $t_e(L-D_{YY'})/2$ on contacts. Its linear term vanishes by (1). We need the quadratic Taylor coefficient on the zero space of all compressions. By the rank computation of 17 the shape directions there are infinitesimal common conjugations, translations $\Gamma(d)$ and $R_i=qB-X_iBX_i$ with B a common Hermitian Clifford bivector. Put $|B|^2=\operatorname{tr}(B^2)/4$. Conjugations are null for the stationary Hessian by invariance. The difference from the constant-$\theta$ expression has no mixed term with the mass velocities $w_i$ since every changed pair has zero first derivative on this space. Translation contributes $( (v_i-v_j)\cdot d )^2$ per altered edge before weighting. Its sum against $t_e-\theta$ vanishes by (1), on applying the vector equilibrium equation at each vertex. Translation and B do not mix. Indeed the derivative of $L-D_{YY'}$ with a single bivector insertion at any two Clifford vectors vanishes because the sandwich of a scalar plus vector by another scalar plus vector is still scalar plus vector, and the inverse has the same property.

Here is the split calculation for **all** stresses at once. Replace the straight path by the local Riccati solution

$$ Y'=qB-YBY,\qquad Y(0)=X_i $$

at every vertex. The difference of the two smooth functions is stationary even for trace-changing paths. For such increments the only additional terms in $s_e$ are twice the sum of the scalar components at the two endpoints, which cancel since $\sum_{e\ni i}(t_e-\theta)=0$. The Riccati path is used only to compute this difference of Hessians.

On an edge put $N=Y_iY_j-qI$. Then $N'=-Y_i B N-N B Y_j$, hence $N(h)=M_i(h)N(0)M_j(h)$ with left and right factors starting at identity and derivatives $-X_iB,-BX_j$ respectively. Since $N(0)=4\sqrt q JP$, the two potentially nonzero eigenvalue shifts from q are the eigenvalues of

$$
 4\sqrt q\,P M_j M_i J P
 =-4q h\,P(B+JBJ)P+O(h^2)
$$

on the P block. The other two shifts are zero, by the rectangular product identity. The displayed first-order matrix is traceless. If $s,u$ are the mean shift and mean squared shift without absolute values, expansion about q gives $(L-D_{YY'})/2=u-s^2+O(h^3)$. These expansions use traces of powers and require no distinct roots. The quadratic coefficient is therefore

$$
 4q^2\operatorname{tr}\left[(P(B+JBJ)P)^2\right]
   =32 q^2\,|\operatorname{proj}_{\wedge^2(v_i,v_j)^\perp} B|^2. \tag{3}
$$

Indeed $B+JBJ$ doubles the components perpendicular to the J direction and kills those containing it. Compression kills the components containing the direction $(v_i-v_j)/2$. The three remaining basis bivectors commute with P and have compressed trace products $2\delta_{rs}$, by Clifford multiplication. Their squared projection averages to $3|B|^2/10$ over edges. Even sign flips separate the ten coordinate bivectors, permutations act transitively on them, and each projection has rank three.

Only the stress difference uses (3). The uniform straight-path split coefficient in 17 is $1557/100$. As $t_e\ge0$, its loss is at most

$$
 32q^2\cdot(5/8)\theta\cdot(3/10)=603/100 .
$$

Thus the new quadratic coefficient on the compression kernel satisfies

$$
 Q_t\ge10\sum_i(w_i+1.84(v_i\cdot d)/20)^2
       +\frac{2027}{9375}|d|^2+\frac{477}{50}|B|^2. \tag{4}
$$

This does not require a small change of stress.

## 4. An explicit radius and independent conditional draws

Use [210 §§2–5](../tangent/README.md#2-a-sharper-bound-on-a-defective-contact) with the following changes. We give the constants so feasibility with a small margin has a reproducible consequence. Write $\delta=10^{-9}m^2$, $0<m\le1/2$. Align profile means by one common least-squares unitary. Draw once independently per label and write $R_i=Y_i-X_i$, $d_0^2=\sum_i|R_i|^2$, $H=\mathbb E d_0^2$, $V_c=\sum_i\mathbb E|R_i-\mathbb E R_i|^2$. Then $d_0\le12\cdot10^{-11}m^2\le\delta$. For $r^2=|R_i|^2+|R_j|^2$ on an edge the root shifts are bounded by $\sqrt{37r}\le .0002m$. Put $V=\operatorname{Var}|z|$, $I_z=\overline{(\Im z)^2}$ and $B_0=\overline{|z|}^2-D_{YY'}$. Then $|B_0-V|\le .01mV$. Indeed with $l=q-.0002m$, $u=q+.0002m$ the log expansion in 210 puts $x=2(\log\overline{|z|}-\overline{\log |z|})$ between $V/u^2$ and $V/l^2$. Apply $x-x^2/2\le1-e^{-x}\le x$ and use $V\le37\delta$.

Write $S_e=A_e F-t_e(L-D_{YY'})/2$, $\mathcal S=\sum_e\mathbb E S_e$. Now

$$
 S_e=(.86A_e-t_e/2)V+(.14A_e-t_e/2)B_0+t_e I_z
 \ge .99m(V+I_z).
$$

Also $S_e\le1.01(V+I_z)\le40r$, $F\le2 S_e/m$. Using $\overline{|z-q|^2}\le V+1.02 I_z+11r^2$ in the fourth-power estimate of 210 gives $\|\mathcal A_e\|_F\le S_e/m+100r^2$. The triangle inequality, $\sum_e r^4\le10d_0^4$ and the one-vertex Gram lower bound of [51](../../hinge/width/README.md) therefore give

$$
 \mathbb E\|\mathcal A R\|\le \mathcal S/m+317H,\qquad
 V_c\le\mathbb E\|\mathcal A R\|^2
       \le80\delta\mathcal S/m^2+200000\delta^2 H .
$$

Delete distinct noncontact entries of F to obtain T. Minimize $p^\top C_Ap$ with $C_A=bb^\top+A\circ T$ on the affine probability hyperplane. Calling this value c, the same estimates as 210 apply with entry changes from the base bounded by $40(\sqrt{\mathbb E|R_i|^2}+\sqrt{\mathbb E|R_j|^2})$ for either $C_A$ or T. Indeed $F\le1.01V\le1.01\cdot37r$, and $A_e\le1$. Hence $C_A,T\succeq9I$, $p=\mathbf1/16+w$ with $\|w\|\le320\sqrt H/36\le9\sqrt H$, $.062\le p_i\le.063$, $.9\le c\le1$.

In [210 (4)](../tangent/README.md#3-from-profile-draws-to-one-matrix) the same smooth Taylor bounds hold for $t_e\in[0,1]$. The first-order edge contribution per endpoint is at most $6|R_i|$, and the degree-two coefficients multiplying $L,D_{YY'}$ have absolute values at most $.5,.36$ respectively. Thus the quadratic form still has norm at most 26. On the kernel (4) here gives $Q_t\ge.005\|(1-\Pi)(R,w)\|^2$, since after removing the orbit the squared norm is at most $17|d|^2+1296|B|^2$ plus twice the completed-square sum. Projecting onto the kernel costs at most $60\|(R,w)\|\cdot\|\mathcal A R\|$ by the Gram bound and $\|(R,w)\|\le10\delta$. The expected Taylor tail costs at most $40000\delta H$ by the four bounds in 210 §4, since $256\cdot81+1040\cdot9+2080\cdot81\delta+60000\cdot.063<40000$. The orbit projection and switching back to independent diagonal draws cost at most $3V_c$ in total. Combining these gives

$$
 c-.94\ge .005 H+.0076\mathcal S-3V_c
 -600\delta(\mathcal S/m+317H)-40000\delta H .
$$

Finally the half-gradient in the block bound of 210 §5 now uses $A_{ij}-\mathbf1_{j\in B}$ in place of $\rho-\mathbf1_{j\in B}$. Its modulus is at most one for this factor. Summing the correction uses only unit membership at each vertex. Consequently

$$
 1/U\ge c-\frac{20(.07)^2}{9}\sum_e T_e^2
 \ge c-\delta\mathcal S/m
 \ge .94+.004(H+\mathcal S).
$$

Here $T_e\le40\delta$ and $T_e\le2\mathbb E S_e/m$. This proves success with strict margins. At equality $H=0$ and the actual diagonal excess $10I$ forces uniform weights. As in 210, the profiles are fixed conditional laws and each block can optimize its label weights. Assigning a different conditional law to each block would change the problem.

## 5. Sharp single-edge obstruction at order seven

By symmetry single out $e_*=(0,3)$ with integer labels in little-endian bit order. Let G be the 24 permutations of labels obtained by independently permuting the first two and last three bits and optionally flipping the first two together. It fixes the edge as a set. The table gives **total** values of a vertex cost and edge charge on each G orbit, shared equally by its members.

| Vertex representative | 0 | 5 | 12 | 29 |
|---|---:|---:|---:|---:|
| Cost | 512 | 1032 | 354 | 59 |

| Edge representative | 0,3 | 0,5 | 0,12 | 5,6 | 5,9 | 5,12 | 5,29 | 12,15 | 12,20 | 12,29 | 29,30 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Charge | 853 | 1932 | 0 | 0 | 0 | 1254 | 318 | 0 | 288 | 102 | 41 |

Call the resulting per-site and per-edge numbers $f_i,M_e$. These edge charges are **actual rates** $s_e$ for a motion of Clifford vectors. Write $u_{ir}=-v_{ir}x_{ir}$. According to the number of set bits among the last three, take $16x_{ir}$ as follows.

| Count | First two bits | Last three bits, unset | Last three bits, set |
|---|---:|---:|---:|
| 0 | 3412 | −413 | unused |
| 1 | 0 | 423 | −423 |
| 2 | 0 | −29 | 413 |
| 3 | 164 | unused | 1 |

Direct substitution gives $M_{ij}=\sum_{r\ \mathrm{flipped}}(x_{ir}+x_{jr})$. The only finite inequality needed for the linear obstruction is

$$
 \sum_{e\subseteq B}M_e\le \sum_{i\in B}f_i+1091\,\mathbf1_{\{0,3\}\subseteq B},
 \qquad 1\le |B|\le7 . \tag{5}
$$

[check.py](check.py) checks the 26,332 nonempty subsets exactly, with two tight five-sets and 138 tight seven-sets. [replay.py](replay.py) independently reconstructs the rates from the motion and verifies (5) recursively, adding one vertex at a time. Multiply by $a_B$ and sum. By (1),

$$
 (67/150)\,4788=\sum_e M_e t_e\le\sum_e M_e A_e
 \le1957+1091 A_{03}.
$$

This gives the claimed bound. The [122 positive weighted subsets](stencil.json) from ten G orbits and their 80 stresses achieve it exactly. Mixing this cover with any positive fraction of the uniform seven-label cover of 210 gives strict margins by mixing their stresses in the same proportion. The latter cover has $A_e=18/35>\theta$ everywhere and can take $t_e=\theta$.

For a separate negative control fix just **one** coordinate, and on each side use all seven-subsets of its eight labels with weight $1/7$ per set. This has the same average contact fraction $18/35$ but all contacts changing the fixed coordinate are absent. Shrinking that coordinate lowers the squared radius a from $5/2$ and leaves all retained contacts closed, since their edge lengths remain two. The uniform retained trial price is $.14(a-1)^2+a/4<.94$. Thus a mean-load criterion misclassifies an actual fixed cover.

## 6. Why the endpoint cannot succeed

Suppose the lower bound in §5 is attained and (1) holds. Then $A_e=t_e$ whenever $M_e>0$. A trial law with vector points $v_i+h u_i$ from §5 and weights $p_i=1/16+h w_i$ uses $w_i=5,-2,1/4,1/4$ on the four vertex orbits in order. They sum to zero and the matrices are admissible for small h. We show that

$$
 P_A(h)=p^\top(bb^\top+A\circ F)p<.94\quad(0<h\ll1).
$$

This implies failure since $1/U\le P_A$ by inserting $y=p_B/P_A$ in each block, completing the square in s. The same trial argument justifies the preceding negative control.

The balanced excess is the positive part of $(1+v_i(h)\cdot v_j(h))^2-g_i(h)g_j(h)$, with $g_i(h)=|v_i(h)|^2-1$. Distinct noncontacts stay closed. Write $r_i=v_i\cdot u_i$, $d_i=|u_i|^2$. On an edge the unclipped linear term is $3 M_e$ and the quadratic coefficient is

$$
 z_e=(r_i+r_j+M_e)^2+3u_i\cdot u_j-4r_i r_j-\tfrac32(d_i+d_j).
$$

All $z_e\le0$ by exact substitution. Thus edges with $M_e=0$ contribute zero through second order. The total derivative vanishes and the quadratic coefficient is

$$
 .67\bar d+.56\bar r^2+\sum_i(1.84 r_i w_i+10w_i^2)
 +\sum_{M_{ij}>0}t_{ij}\left(\frac{z_{ij}}{128}+
                         \frac38(w_i+w_j)M_{ij}\right).
$$

Bars denote uniform means. This expression is unchanged by averaging t over G. The eleven orbit variables then satisfy (1)'s equations. Fixing $t_{03}=4541/27275$ and $t_{29,30}=\xi$ determines all eleven uniquely, affinely in $\xi$, by exact elimination in [check.py](check.py). At auxiliary endpoints $0,1$ the quadratic coefficients are respectively

$$
 -180708649267/167577600,\quad -70663915721/83788800.
$$

Both are below $-843$. The endpoints need not themselves satisfy every inequality. The interval contains every admissible $\xi$. This proves strict failure for any attaining cover. If (1) fails, §2 already supplies failure. The independent [replay](replay.py) checks actual and retained prices of the 122-block witness at $h=10^{-6},10^{-9},10^{-12},10^{-24}$, finding a full iid premium between $60h$ and $100h$ but a retained deficit between $900h^2$ and $1000h^2$.

## 7. Reproduction and limits

Run [verify.sh](verify.sh) with Python 3.10+, Lean 4.36 with Mathlib, and B set to the Obelisk Rust executable. [Stress.lean](Stress.lean) checks the support-function payment, aggregated dual bound, tilted split scalar, interval endpoint and root-slack estimates. The Riccati argument, measure estimates and reduction to the finite checks are written proofs. Floating LP search suggested the ten orbits and the dual prices. The proof uses only exact integers and rationals for these data. Discovery used an orbit reduction with 1,595 candidate block orbits at orders one through seven. Verification uses 26,332 subsets with at most 21 pairs each and one 11-column exact elimination. The second implementation uses a table of $2^{16}$ entries. No claim of efficient asymptotic search over general supports follows.

[Stencil.obl](Stencil.obl) uses the [201 native bank](../../matrix30/graph/Encoder.obl), its 112 charged productions and a five-bit record. Four bits determine a D label by adjoining their parity. Native comparison, otherness and conjunction compute membership in the ten representative sets and the seven-site control. Together those eleven answers recover the D label, while the fifth record bit remains undetermined. [native.py](native.py) checks the 32-word dictionary, all 120 cases, the 64 live outputs, each of the 12 judgments and every individual reversal. Orbit expansion, weights, the continuous Clifford embedding, iid draws and price calculation are supplied mathematical operations. Neither the native decoder nor the finite certificate authenticates a physical draw. This theorem does not exclude populations outside its neighborhood or give a cheaper iid law.
