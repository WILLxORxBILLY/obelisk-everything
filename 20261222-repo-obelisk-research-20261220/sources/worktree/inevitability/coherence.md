# The flag can be removed

There are two **30-mode channels with the same spectrum** that leave every input diagonal unchanged. One can transmit three perfectly distinguishable messages with the same diagonal. The other can transmit only two. Both channels multiply matrix entries by real rational numbers.

## The channel

Take a finite connected system of triples $e\subset X$, with at least one triple and each label appearing. Distinct triples meet in at most one label. Let $m$ be the number of triples and $d_x$ the number containing $x$. Number the occurrences of $x$ by $t_x(e)=0,\ldots,d_x-1$ in any order. Put $\zeta_x=\exp(2\pi i/d_x)$.

Replace each label by $d_x$ modes $(x,r)$ for $0\le r<d_x$. The input and output are the **same** $3m$-dimensional space. Define diagonal matrices $A_e$ and a channel $\Phi$ by

$$
a_e(x,r)=(A_e)_{xr,xr}=
\begin{cases}
d_x^{-1/2}\zeta_x^{r t_x(e)} & x\in e,\\
0 & x\notin e,
\end{cases}
\qquad
\Phi(\rho)=\sum_e A_e\rho A_e^\dagger .
$$

The squared amplitudes sum to one at each mode. Hence $\Phi$ preserves the trace, identity and all diagonal entries. It acts by entrywise multiplication with the matrix $C=\sum_e a_e a_e^\dagger$, viewing each diagonal as a column. No outcome reports $e$. The construction pays for this by expanding the original label space to the incidence count before encoding.

Allow any density matrices with a common diagonal, one use of the channel, no reference and any output measurement. Let $K$ be the maximum number of messages distinguishable without error. Write $H_{ex}=\mathbf1_{x\in e}$. Then

$$
K=\begin{cases}
3 & \text{if the labels admit three colors with all three in each triple},\\
2 & \text{otherwise, if }\ker H\ne0,\\
1 & \text{otherwise}.
\end{cases}
$$

## Perfect decoding forces a common subspace

Factor each input as $\rho_j=B_jB_j^\dagger$ and write $b_j(x,r)$ for a row of $B_j$. Perfect decoding is equivalent to pairwise orthogonal output supports. A correct effect must be identity on its own support and zero on all others. Conversely, the support projections distinguish orthogonal states. The output support is the span of the columns of all $A_eB_j$. Thus

$$
 B_j^\dagger A_e^\dagger A_f B_k=0\qquad(j\ne k,\ \text{all }e,f).
\tag{1}
$$

Assume at least two messages. For $e\ne f$ meeting at $x$, (1) says

$$
\sum_r \zeta_x^{r(t_x(f)-t_x(e))}
 b_j(x,r)^\dagger b_k(x,r)=0 .
$$

The differences run over every nonzero residue. Fourier inversion makes the outer product constant in $r$, entry by entry. For $d_x=1$ constancy is automatic. The one-label intersection assumption is what isolates this Fourier sum.

The common diagonal gives $\|b_j(x,r)\|^2=p_{xr}$ for all $j$. The Frobenius norm of each outer product is therefore $p_{xr}$, constant in $r$. Where this is positive, the fixed nonzero outer product fixes both row directions. Each row differs from its value at $r=0$ by a unit phase. Equality of the products forces these phases to agree for every pair of messages. Thus $b_j(x,r)=\eta_{xr}b_j(x,0)$ with the same $\eta$ for every message. Use phase one at inactive labels.

Define the isometry

$$
 D|x\rangle=\frac1{\sqrt{d_x}}\sum_r\eta_{xr}|x,r\rangle.
$$

Then $B_j=D\widetilde B_j$ with rows $\widetilde b_j(x)=\sqrt{d_x}b_j(x,0)$. The compressed states have a common diagonal $p_x=d_xp_{x0}$. For each incidence define

$$
 |e,x\rangle_\eta=\frac1{\sqrt{d_x}}\sum_r
 \eta_{xr}\zeta_x^{r t_x(e)}|x,r\rangle .
$$

These vectors form an orthonormal basis by Fourier orthogonality at each $x$. Now $A_eD|x\rangle=|e,x\rangle_\eta/\sqrt{d_x}$ for $x\in e$, and zero otherwise. Thus every successful code with at least two messages splits at the output into orthogonal three-dimensional blocks indexed by $e$. This basis can depend on the code. Conversely every code for this block experiment lifts by choosing $\eta=1$. No flag was supplied to the receiver.

## Counting the messages

Every occupied block has the same positive probability $\sum_{x\in e}p_x/d_x$ for each message. Three is the dimension bound. If three fit, the conditional states are rank-one projections forming an orthonormal basis. Their diagonals agree, so summing the projections shows each diagonal is uniform. Hence $p_x/d_x$ agrees throughout every occupied triple. Connectivity forces all triples occupied and $p_x=d_x/(3m)$.

For each message the three rows $\widetilde b_j(x)$ in a triple span one line by the rank-one conclusion. Every shared row is nonzero, so these lines agree throughout the connected system. The compressed inputs are pure. Divide the amplitudes of the second by those of the first, obtaining phases $z_x$. Orthogonality within each triple gives $\sum_{x\in e}z_x=0$. Three unit complex numbers summing to zero are a common rotation of $1,\omega,\omega^2$, where $\omega=e^{2\pi i/3}$. Indeed, after division by the first, $|1+z|=1$ gives $\operatorname{Re}z=-1/2$. Connectivity propagates one common set of three colors. Conversely, given those colors, the three amplitudes $\sqrt{p_x}z_x^j$ for $j=0,1,2$ give orthogonal vectors in every triple.

For a pair, (1) with $e=f$ becomes

$$
 \sum_{x\in e}\widetilde b_1(x)^\dagger\widetilde b_2(x)/d_x=0 .
$$

Some matrix entry is nonzero at an occupied label, so taking this entry across labels gives a nonzero kernel vector of $H$. Since $H$ is real we can take a nonzero real vector $w$ in that kernel. Conversely choose $p_x$ proportional to $d_x|w_x|$. The vectors with amplitudes $\sqrt{p_x}$ and $\operatorname{sgn}(w_x)\sqrt{p_x}$ have the same diagonal and are orthogonal in every occupied block by $Hw=0$. This completes the count.

## The pentagonal prism and the Petersen graph

For a simple cubic graph take its edges as labels and its vertices as triples of incident edges. All $d_x=2$. Three messages require a proper three-edge-coloring.

Use outer vertices $u_i$ and inner vertices $v_i$, with indices modulo five. Direct the outer cycle from $u_i$ to $u_{i+1}$, the spokes from $u_i$ to $v_i$ and the inner cycle from $v_i$ to $v_{i+s}$. Set $t_x=0$ at the tail and $1$ at the head of each edge. Both graphs have ten triples and fifteen labels. Both incidence matrices have nullity five. Indeed $H^\mathsf{T}y=0$ forces opposite values at adjacent vertices, so the outer odd cycle and connectivity force $y=0$.

* **Pentagonal prism, $s=1$, three messages.** Alternate two colors on the ten-cycle $u_0,u_1,u_2,u_3,u_4,v_4,v_3,v_2,v_1,v_0,u_0$ and use the third on the remaining matching.
* **Petersen graph, $s=2$, two messages.** Each color would be a perfect matching whose complement alternates the other two colors. Every perfect matching uses an odd number of spokes because the two pentagons each have five vertices. Three spokes would leave two indices adjacent on both pentagons, impossible for steps one and two. Five spokes leave odd cycles in the complement. With one spoke, rotate indices so it is $u_0v_0$. The two remaining four-vertex paths each have a forced perfect matching. The complement then contains the odd cycle $u_0,u_1,v_1,v_4,u_4,u_0$. Thus no such coloring exists, and positive nullity gives two messages.

In either system the columns $a_e$ have squared norm three and are mutually orthogonal by Fourier cancellation. Thus $C$ has eigenvalues three and zero with multiplicities ten and twenty.

Even the spectra of the linear maps $\Phi$ agree. The matrix units are eigenvectors with eigenvalues given by the entries of $C$. The diagonal contributes thirty ones. For two incident labels the corresponding two-by-two block is all $+1/2$ when both point outward at their meeting vertex. Otherwise it contains two of each sign. Of the thirty unordered incident pairs, five point jointly outward at the five outer vertices. Counting both orders gives $140$ entries $+1/2$ and $100$ entries $-1/2$. All remaining $630$ entries vanish, including the entries between different modes of the same label.

The [integer check](paired.py#L21-L56) verifies $C^2=3C$ and the entry counts. The [matched results](paired.log) also record the two nullities and the compatible colorings. Neither the spectrum nor the nullity decides whether the local choices fit together.

The separate four-label example in that log concerns the flagged experiment. Its distinct triples share two labels, outside the hypothesis of the Fourier argument here. The reduction above concerns perfect decoding. A small-error version would require a stability estimate for the common subspace.

