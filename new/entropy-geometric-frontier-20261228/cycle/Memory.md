# How many private states actually occur?

[Report 23](README.md) · [Independent reader](memory.py) · [Data](memory.json) · [Replay](memory.log)

Use the minimal span $r=M+k$ and the direct-sum boundary model of [Carrier](Carrier.md). Keep the public $k$-bit fibre and vary the fair trace and implementation. Count distinct private projections on one orbit. This differs from their binary dimension and also from the number of possible values in an unrestricted private register. For entropy **supply** the uniform empirical distribution of the $N=2M$ phases at one active address. No assertion about an arrival measure is needed.

## 1. Sharp support and entropy

Put $p=2^{\lceil\log_2 k\rceil}$ and $w=2^{\operatorname{popcount}(p-k)}$. For $k\ge8$ the least number of distinct private states at a fixed even orbit comparison rank $q$ is
$$
 \begin{cases}
 M+(M/p)w-1-[k\text{ odd}]&q=2,\\
 M+(M/p)w& q\le M,\ q\ne 2,\\
 2M & q>M .
 \end{cases}
$$
For $k\ge8$ the least private Shannon entropy in bits is respectively
$$
 k-1+w/p-4/N,\qquad k-1+w/p,\qquad k .
$$
The constructions simultaneously minimize private span and F18 word length at that $q$. For $k=9$ we have $p=16,w=8$. Rank two permits **382** states with **8.4921875 bits**. Every other rank up to 256 requires at least **384** states and **8.5 bits**. Above it every private projection distinguishes the entire phase. This is entropy of the private projection alone. Conditional on the public word it is zero in the displayed constructions because the complete word determines the phase. No thermodynamic interpretation follows.

### Opposite phases

Let $W=\langle e_0,\ldots,e_{k-1}\rangle$ in the difference basis. The projection of $v_i$ onto the remaining $M$ coordinates depends only on $i\bmod M$. Indeed each such row is killed by $D^M$ and the $M$ rows are independent. The $M$ resulting columns therefore form a basis. Write $u$ for a residue modulo $M$. The two phases over $u$ differ by
$$
 z_u=v_u+v_{u+M}=(d_u,(Dd)_u,\ldots,(D^{k-1}d)_u,0,\ldots,0),
 \qquad d=D^M s .
$$
So $z_u$ has last occupied coordinate $k-1$ equal to one, $d$ has rank $k$ and period $p$. Any function of the form $\phi(z_u)$ for a linear functional $\phi$ with $\phi(e_0)=1$ also has rank $k$. It is obtained by applying an invertible polynomial in $D$ to $d$.

A binary word of period dividing $p$ and rank $k$ has weight at least $w$ per $p$ entries. To see this, take halves. If $k\le p/2$ the halves agree, doubling the smaller problem's weight. Otherwise their sum has rank $k-p/2$, and its weight is bounded by the weight of the whole word. Iterate down to one bit. The doubling steps count the ones of $p-k$. The rank-$k$ word with initial window $0^{k-1}1$ attains the bound. Its entries are $\binom{u}{k-1}\bmod2$ by the difference recurrence. The one positions are exactly the supermasks of $k-1$, numbering $2^{\operatorname{popcount}(p-k)}$. The constructed cycle has precisely this difference.

### A private collision test

Let $L$ denote the kernel of the private projection on the full orbit span. It lies in the radical of the private form $G$ of Carrier section 3. Also $L\subset\ker c$ for $q<r$ because $c$ is a private row. If $q=0$ then $L\subset\ker\lambda$. If $0<q<r$, put $t=r-q$. The invariant form on the tail pairs $e_t$ with $c$ by the fixed-vector argument of Carrier section 3. Consequently
$$
 \operatorname{rad}G=\langle e_1,\ldots,e_{t-1},e_0+e_t\rangle .
$$
The private projection of two phases differs unless their difference belongs to this space. When $q=r$ the radical meets $\ker c$ in just $\langle e_0\rangle$. Indeed $G$ drops the first row and column of $H$ to zero and the block on indices 1 through $r-2$ is nonsingular by expansion on the first index of $H$. Phase differences always lie in $\ker c$.

For $q>M$ we have $t\le k-2$. Thus every possible difference in the private kernel and $\ker c$ lies strictly below coordinate $k-1$. Distinct residues differ in a higher coordinate, while opposite phases differ at $k-1$. All $N$ phases have distinct private states.

For $q\le M$ the private kernel on $W$ is contained in $\ker\lambda$, since $t\ge k$ when $q>0$. By the private span bound $\dim L\le k$.

### How many opposite pairs must separate?

Let $b=k-1-\dim(L\cap W)$, $a=\dim L-\dim(L\cap W)$, and $B=M/p$. We have $a\le b+1$. There are at least $(w+b)B$ residues where the opposite phases separate. To prove this choose $b$ independent functionals on $W$ annihilating both $L\cap W$ and $e_0$. These exist because $e_0$ is outside the kernel. The columns $z_u$ span $W$ even over a single period $p$, by independence of the first $k$ differences of $d$. Select $b$ columns on which the functionals have an invertible evaluation matrix. None belongs to $L$. Add a combination of the functionals to $\lambda$ to make it zero on these columns. Its value on $e_0$ remains one. The resulting evaluations have at least $w$ ones elsewhere and vanish on every column belonging to $L$. This gives the assertion on repeating the period.

### What could be gained by crossing between residues?

Temporarily distinguish the residue $u$ along with each private state. If $n$ opposite pairs separate, this observation has $M+n$ states and entropy $k-1+n/M$ bits. Hiding the residue can only merge across groups of residues which become equal modulo the projection of $L$ onto the last $M$ coordinates. Since the projected phase columns are a basis, a group of $\ell$ residues uses $\ell-1$ independent differences, and these requirements add across groups. Thus $\sum(\ell-1)\le a$.

The support can fall by at most $2a$. The entropy reduction multiplied by $N$ is at most $\sum 2\ell\log_2\ell$ by conditioning on the group, at most $4a\log_2(k+1)$. This bound counts only groups with two or more residues. For $k\ge8$, $B\ge4\log_2(k+1)$. Check 8 and 9 directly and use $p<2k$ and exponential growth from 10. If $b\ge1$, then $a\le2b$ and the extra $bB$ split pairs pay both losses. Indeed each such split adds one state and $2/N$ bits. Thus no improvement over $M+wB$ states or $k-1+w/p$ bits is possible in this case.

Suppose now $b=0$. Then $L\cap W=W\cap\ker\lambda$, so exactly the ones of $d$ separate opposite phases. If there is any crossing, $a=1$ and $\dim L=k$. The public projection is injective on $L$. Its restriction to $W\cap L$ already occupies the whole sign-zero subspace of the public address kernel. Every vector of $L$ outside $W$ must therefore have sign one. This excludes $q=0$. For $q>0$ the radical formula forces the highest occupied index of such a vector to be $t=r-q$.

For two distinct phases at distance $j$ the difference of their state columns has highest occupied index $r-1-2^{\nu_2(j)}$. In fact $(1+X)^j+1$ has lowest nonzero term at $2^{\nu_2(j)}$. Substitute $J$ and use the last coordinate one. Consequently a crossing here requires $q=1+2^{\nu_2(j)}$. As $q$ is even, **only $q=2$ works**, and the two residues must have opposite parity. A single group of size two can save at most two states and $4/N$ bits.

At even $k$ the two-state saving requires both residues to split. If the half-difference weight exceeds $w$ per period, at least $B$ additional splits already preclude improvement. At weight $w$, all ones of $d$ have the same parity. Indeed $D^{k-2}d$ alternates as $D^{k-1}d=1$. On the parity where it is one, $D^{k-2}=(1+E^2)^{k/2-1}$ implies that the parity subsequence has rank exactly $k/2$. This already costs $2^{\operatorname{popcount}((p-k)/2)}=w$ ones. Thus at even $k$ at most one state can be saved.

### Equality constructions

Use the paired trace of Orders section 3. For $q=0$ store $\lambda$ and all rows of indices $k$ through $r-1$. For $0<q\le M$ store those same high rows with the row at $t$ replaced by $e_t^*+\lambda$. This spans the required image of $G$ and completes the public rows as in Carrier section 3. Opposite phases separate exactly when $d_u=1$. The ordinary choices at $q\ne2$ attain the bounds. Above $M$ every choice is injective on phases.

For $q=2$ choose two residues of opposite parity. At odd $k$ choose consecutive one positions of $d$ (supermasks $k-1,k$). In each residue the two phases have opposite signs. Choose phases $i,j$ on the two residues with different signs. Use the private kernel
$$
 L=(W\cap\ker\lambda)+\langle v_i+v_j\rangle .
$$
The extra vector has sign one and coordinate $t=r-2$ equal to one, so $L\subset\operatorname{rad}G$. The public projection on $L$ is injective by the sliding-window chart. Take any basis of the annihilator as private rows. Descent and the same F18 construction work. This merges the two pairs crosswise and saves two states and $4/N$ bits. In the [nine-sign file](actors.json) the last list uses residues 8 and 9. The [independent reader](memory.py) checks **252 singleton and 130 double** private fibres.

At even $k$ instead choose two opposite-parity zero positions of $d$ with different signs on their phase pairs. Both parities of zero occur since the minimum-weight pattern uses at most $p/4$ ones for even $k$. Among zero positions both signs occur, by balance and the equal contribution of plus and minus from split pairs. Hence different signs across parities are available. The same construction merges two size-two fibres, saving one state and $4/N$ bits. This completes both minima.

## 2. Initialization has a nonlinear cost

The one-cycle realization accepts a phase-matched private input. Suppose instead every one of the $2^k$ public words is to start at its point of this same cycle. What must a preparation map from that raw word compute? Use affine coordinates on the fibre with $s_i$ as the first bit. For $k\ge3$ and any optimal trace, at least one private coordinate function must have algebraic degree $k-1$ or greater.

Indeed $s_{i+k}$ is a linear combination of initial coordinates by F18 linearity. As a function on the raw cube it has even total weight. Its coefficient on the monomial of all variables except the first is the XOR of its values over first bit zero, which is $b_k=1$ by Orders section 4 and balance. Public coordinates have degree at most one. This obstructs a clean common private start and every affine initializer. It does not charge a choice of the single starting phase.

For the sliding-window chart the sharp claim is stronger. The next $k$ signs against the first $k$ sign variables have parity matrix $(b_{k+j-i})_{0\le i,j<k}$, triangular with ones on the diagonal. These entries give the degree-$(k-1)$ coefficients by the same argument. Hence the private rows must span **all $k$ leading monomials**. No degree-$k$ term occurs at minimum orbit dimension. All coordinates lie in the cyclic shift span of the balanced sign and therefore have even weight. The reader verifies this by an independent binary Möbius transform on all 512 inputs for each of the six lifts. This prices correlations in the supplied preparation. It supplies no new native operation for preparing them.
