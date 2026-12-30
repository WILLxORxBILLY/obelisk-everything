# 04 · A sharp classical face and a simultaneous quantum improvement

Fix the uniform input at one destination. A classical intermediate register $X$ is a distribution on labels with a single terminal preparation $\omega_x$ for each label. At fixed $z=(a,c)$ the two origin distributions have disjoint supports. Define $C=I(I,Z;X)$ and $e=I(L;X\mid I,S)$ as in [03](03-information.md). Put $t=\sqrt{2/3}$, $w_y=b+yd/t$ for $y=\pm1$, $W_y=w_{y_0}\otimes w_{y_1}$ for a pair. The one-qubit states are pure. The three-dimensional span of the four requested joint states contains noncommuting matrices.

## Theorem 4 · All possible splits at the minimum classical cost

At $C_{\rm cl}=1+[1-h_2((1-t)/2)]/2=1.278855037293254\ldots$, the exact interval for the unused sign is
$$
 \boxed{(1-t)A+tB_1\ \le e\le\ (1-t)+tB_1}
   =[0.305391329947\ldots,\ 0.460443271664\ldots]\quad\text{bits}
$$
where $p=((1+t)/4,1/4,1/4,(1-t)/4)$, $h(x)=-x\log_2 x$,
$$
 D_+=h(p_0)+h(p_1)-h(p_0+p_1),\qquad
 D_-=h(p_2)+h(p_3)-h(p_2+p_3),\qquad
 A=1-D_+-D_-,\quad B_1=1-D_+.
$$
Indices here start at zero. The interval includes all limiting exact-cost points as well as finite witnesses.

**Rigidity of the intermediate record.** Let $p_z(x)$ be the label law averaged over the origin and $q(x)$ its uniform sign average. Discard unused labels. Then $C=1+\sum_z D(p_z\Vert q)/4$. Whiten with $F_x=q(x)B^{-1/2}\omega_x B^{-1/2}$, $B=b\otimes b$. The $F_x$ form a POVM. In the computational basis the average target for command $z$ after whitening is
$$
 \sum_x \frac{p_z(x)}{q(x)} F_x
 = \mathrm{diag}_y(1+t(ay_0+cy_1)/2).
$$
Apply operator Jensen to $u\log_2 u$ and take the trace against $B$ as in [Bloch](../capacity/Bloch.md). Its diagonal is uniform, giving the stated lower bound. At equality each positive Jensen gap is zero by faithfulness. Diagonal entries then give scalar equality for the strictly convex function. Thus wherever $(F_x)_{yy}>0$, the likelihood ratio for every $z$ equals the indicated diagonal entry at $y$. Different $y$ give different likelihood vectors. Positivity now forces $F_x$ to be supported on a single $y$, so $\omega_x=W_y$, and the total weight at each $y$ is $1/4$.

All four commands occur at every such label. Disjoint support determines a four-bit assignment $f$, giving $I=f(z)$ at that label. Relabel signs by $z\mapsto(ay_0,cy_1)$ and order them $++,+-,-+,--$. Conditional on the label the command distribution is $p$. Since the four $W_y$ are linearly independent (tensor products of two independent one-site matrices), matching the **individual** targets forces the probability of assignment zero at command $j$, over labels within this $y$ weighted by $q$, to be
$$
 r_j=(1+t z_{j,0})/(8p_j).
$$
These are $1/2,(1+t)/2,(1-t)/2,1/2$. Conversely these constraints suffice. In particular $\mathbb E(f_2-f_1)=t$.

**Four-bit enumeration.** At a fixed label the posterior uncertainty $H(L\mid I,S,X=x)$ is the sum of the binary merger terms for commands assigned to the same row. A merged pair has a common selected sign. It contributes $D_+$ or $D_-$ according as it touches $++$ or $--$. Each corner occurs in at most one pair. Thus the label contributes $e_f=1$ minus these terms to the average splitting. The complete possibilities are

| $d=f_2-f_1$ | Possible $e_f$ | Number of rules |
|---:|---|---:|
| 1 | $B_1$ | 4 |
| 0 | $A,B_1,1-D_-,1$ | 8 |
| −1 | $1-D_-$ | 4 |

For example at $d=1$ the two middle commands select different origins with positive selected sign and exactly one can join $++$. At $d=-1$ exchange positive and negative. The bounds
$$
 A+(B_1-A)d\le e_f\le1+(B_1-1)d
$$
follow directly. Average them. For either extreme give rules 0011 and 1010 mass $t/2$ each. For the lower endpoint split the remaining mass equally between 0000 and 1111, for the upper between 0110 and 1001. Both have the four required marginals. Mix to interpolate. The construction of the actual channel from this posterior prescription uses $q(x)=P(f\mid y)/4$ and $P(x|i,z)=8q(x)p_j[\,i=f_j\,]$ in the relabelled coordinates. Uniform prior is worst after the symmetry average in 03.

**Limits.** Even away from equality, any classical solution amounts to a probability measure on the compact space of a prepared density and a posterior on the eight inputs with at most one origin per command. At zero-mass commands choose either assignment. The eight joint output matrices, input probabilities, conditional full entropy and conditional unused entropy are continuous moment coordinates (use entropy differences at zero). The convex hull is compact and every point has a finite representative by Carathéodory. Thus no limit of larger alphabets evades the face. The same conclusion applies to approximate outputs with exact origin support in the limit. For vanishing predecessor read error, discard the wrong-origin entries at each command according to its best label test and renormalize. The change in total variation vanishes and classical conditional entropy of bounded labels is uniformly continuous. Uniform sequential averages are included by the entropy telescope and independent direct sums. This claim concerns a classical memory retaining the support distinction, not a downstream sampled measurement alone.

## A six-flag quantum construction

Take a label space of size six and a joint two-qubit register. For input $(i,z)$ accumulate the following subnormalized matrices. For each $y$ start with $(1+t z_i y_i)W_y/4$. Put $s=z_i y_i$ and $l=z_{1-i}y_{1-i}$. Retain a fraction $q_{s,l}$ in constant block $i$. Use
$$
 (q_{++},q_{--},q_{+-},q_{-+})=(224,274,136,1000)/1000 .
$$
Distribute the rest equally among the following eligible flags.

* Vertical $y_0$ when $i=[ay_0<0]$.
* Horizontal $y_1$ when $i=[cy_1>0]$.

For $s=l$ exactly one is eligible. For $s=+,l=-$ both are eligible. In the remaining case the entire weight already went into the constant block. Crucially $y$ is **summed inside each block**, not retained as a classical output. For fixed command each flag determines the origin, so supports are orthogonal. Tracing the flag gives the required full state by summing over $y$. The common decoder uses neither $z$ nor $i$. The family is transitive by sign flips (relabel $y$ and conjugate the output) and exchange (swap qubits, origins and flag types). Thus its uniform cost is also worst-prior cost.

The [interval calculation](frontier.py) certifies
$$
 1.2760275616494<C<1.2760275616497,\qquad
 0.2821216799696<e<0.2821216799699 .
$$
This one quantum family uses **less total information and less unused information than every classical cost minimizer**, and has smaller total cost than any classical realization. Its local ambient dimension is 24. The constant blocks each use the whole four-dimensional output. Each of the four other blocks needs only the two-dimensional subspace with its specified local pure factor, so a fixed isometric embedding reduces the local dimension to **16**. At this interior choice all those subspaces are spanned since all allowed coefficients are positive. There is no claim of minimum dimension for this pair.

For certification, choose phases so the pure one-site overlap is $1/5$ (squared overlap $1/25$). A block with weights $v_y$ has the nonzero spectrum of the Gram matrix $\sqrt{v_yv_{y'}}5^{-\mathrm{dist}(y,y')}$. Drop structural zeros. The remaining vectors are independent. Arb encloses the eigenvalues and entropies for all eight individual signals, four row averages and the total average. Subtract mean individual entropy from the latter entropy for $C$, and from mean row entropy for $e$. [Exact parameters and outward spectral brackets](certificates/frontier.json) include nine other designs. Interpolation by independent direct sums is achievable. No optimality is inferred from the plotted hull.

The unrestricted coherent witness of [Report 02](../report-02/04-refinement.md) still wins on total cost. Its splitting is about 0.37064108 bit, inside the classical minimizing interval. The classical result therefore cannot be used as its converse.
