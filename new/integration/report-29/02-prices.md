# 29.2 · A sharp sequential separation with one terminal law

Let $N=256$, let $\nu=0$ without the vertex and $\nu=1$ with the hidden-origin guard menu of §29.1 (any menu with a silent cover). In both games the adversary can issue arbitrarily many shared turns at any time after the first write. Every price includes all timing and selector information held by the machine.

## Theorem 3 · The charged point

For $m_d$ as in §29.1 and $p_d=K(d)^2$ the exact prices are

| Persistent memory | Price |
|---|---|
| Unitary, complex or real, including rational matrices | $D_T=(2^\nu\,120)^T$ for **every** $T\ge1$ |
| Permutations, arbitrary mixed initialization | $R=\nu+8-\frac{13}{15}-\frac2{15}\log_2 3$ |
| Permutations, point initialization | $D_T=(2^\nu\,256)^T$ for every $T\ge1$ |

The same optima hold for the minimax requirement $p_0=1$, $p_d\le1/225$ otherwise. The asymptotic classical construction can use rational probabilities. The gap in bits per write with paid mixed seeds is
$$
 \log_2(32/15)-\tfrac{13}{15}-\tfrac{2}{15}\log_2 3
 =0.0151144042953\ldots
$$
independent of the vertex option. Even without an alphabet of separate grades at the stop the joint response costs strictly more classically. At **one write** the classical price is $2^\nu 256$ points even with mixed initialization.

## Theorem 4 · Continuous variation in the allowed false return

For $2\le s=1+255c\le3$ the optima under the minimax requirement are
$$
 \boxed{\begin{aligned}
 R_Q&=\nu+\log_2(N/s),\\
 R_C&=\nu+\log_2 N-(3-s)\log_2 2-(s-2)\log_2 3 .
 \end{aligned}}
$$
At every rational $s$ these rates hold also with rational data and even for **prescribed** $p_d=c$ at all nonzero differences. The strict separation at every interior point vanishes at both ends. No unpriced convexification of machines is used. These are rates, with a finite equality in Theorem 3 at the distinguished point. Equations in this report identify optimal rates as limits over horizon-dependent devices. They need not be attained by a uniform bounded overhead at every parameter.

### Lower bounds with no commutation or auxiliary cutoff

For the proof only, choose each incoming grade $x$ independently and uniformly and supply a fixed ordered pair realizing it. In the vertex case also choose a fresh independent fair destination, and choose a silent actor as a fixed function of $x$. Issue no optional transports. Both possible old vertices must then deliver grade $x$. This is an admissible strategy against every compiler. It does not use the old vertex. In particular the **same full command** acts on the entire old memory distribution or density.

Let $M$ be the prior mean of memory over histories. At the current step and fixed destination the states $\rho_x$ are unitary images of $M$ or permuted versions in the classical case. Their common entropy equals $S(M)$. The information increment for the new full command is precisely the change of mean entropy. Distinct current destinations have orthogonal supports because they are always readable at the stop. Thus the increment is $\nu$ plus the average, over destinations, of the information about $x$. This argument never grants the terminal receiver an old vertex. Conditioning on the current one in an inequality is allowed.

Fix a destination. Write $\rho=N^{-1}\sum_x\rho_x$ and $F_x$ for the effect of return at target $x$. Then
$$
 \operatorname{Tr}\rho_x F_x=1,\qquad
 \operatorname{Tr}\rho F_x\le s/N.
$$
By relative entropy data processing for that binary measurement,
$D_2(\rho_x\Vert\rho)\ge\log_2(N/s)$. Average in $x$ and telescope to obtain
$$
 \log_2 D_T\ge S(M_{\rm initial})+T(\nu+\log_2(N/s)).
$$
This is stronger than a packing bound on a chosen collection of pure states.

In a classical realization, each occupied memory point $w$ gives a posterior support list $L(w)$ of possible $x$. Every one of those targets must return with certainty there. Extra acceptance at other targets can only increase the sum. Therefore
$$
 \mathbb E|L|\le \sum_x\operatorname{Tr}\rho F_x\le s,\qquad
 H(X\mid w)\le\log_2 |L(w)|.
$$
Interpolate $\log_2 k$ linearly at consecutive **integers**, obtaining the increasing concave function $\ell$. Conditional entropy given the memory is at most $\ell(s)$. This proves the classical lower bound including initial entropy. It also applies to any jointly commuting family of reached diagnostic densities for each destination, by working in a common eigenbasis. It is not a general inequality on the rank of a quantum effect.

These rate converses are stable under vanishing worst-history probability error. The binary bound tends to the displayed one by binary divergence. In the classical bound use the list of targets accepted with probability at least $1-\sqrt\epsilon$ at each point. The true grade lies outside with probability at most $\sqrt\epsilon$. The expected list length is at most $(s+N\epsilon)/(1-\sqrt\epsilon)$. Condition on containment, using that bound divided by its probability, and charge the failure flag entropy and at most $\sqrt\epsilon\log_2 N$ extra bits. A vanishing vertex error likewise costs $o(1)$ by Fano. No statement here exchanges a fixed positive two-sided error with exact diagonal success.

**Point seeds and a one-write lower bound.** With point initialization two last grades cannot share a point because a late return separates them. Each of the $2^\nu N$ choices in the diagnostic subalphabet preserves the number of old reachable points and sends them to disjoint sets. A tape of $T$ slots of those sizes attains the lower bound by storing the latest grades and vertices. For only one write, even mixed states on fewer than $N$ points at one destination would yield an affine dependence of the $N$ distributions. Split it into equal mixtures on disjoint label sets. A label of weight $a$ has acceptance at least $a$ on its own side and at most $c$ on the other. Thus each side needs at least $1/c$ labels. At $c=1/225$ this contradicts $N=256$. The argument does not multiply this one-shot price across mixed-state writes.

### A single attaining measurement from native incidence

Use the real space on the generated 120 coordinates. Put
$$
 u_x(a)=(-1)^{B(a,x)}/\sqrt{120},\quad P_x=u_x u_x^\top,\quad
 Z_x=\operatorname{diag}((-1)^{B(a,x)}),\quad C_{ab}=B(a,b).
$$
The ordinary adjacency matrix $C$ has row sum 56. Its ordered edges have each odd difference exactly 56 times and no other differences, since $q(a+b)=B(a,b)$ on this bank. Thus
$$
 \langle u_x,Z_z C Z_z u_x\rangle=56 K(x+z).
$$
Set $M_z=(I+Z_z C Z_z/56)/2$. The norm bound by degree makes this an effect. It equals one on $u_z$, so $M_z-P_z\ge0$. The three effects
$$
               P_z,\qquad M_z-P_z,\qquad I-M_z
$$
are the required **single** POVM. It retains the charge sign in the agreement margin while the first effect reaches the squared-contrast calibration. All matrix entries are rational. A second check is $C^2=32 I+24 J+4C$ with $J$ all ones, giving the spectrum $56,8,-4$ with multiplicities $1,35,84$. The two nonconstant agreement eigenvalues are $4/7,13/28$. The $P_z$ are generally noncommuting, since distinct lines have overlap magnitude $1/15$. This construction imports no physical phase reader. The stipulated terminal instrument is exactly a mathematical resource of the quantum game.

**Writer at every horizon.** Initialize $T$ slots at the rational density $P_0$ each. If needed each slot also contains a zero vertex bit. Write by rotating a blank from the back to the front and applying $Z_x$ to it. With a previous vertex compute the mask as $T_b^i(u+v)$ controlled by the old first vertex, then rotate by moving the newly written back slot to the front. Here the controlled operation acts on the back slot **before** the rotation, with the old first bit still in place. Put the new vertex there by XOR against $j$ on its blank bit. For $T=1$ simply use the known initial vertex. No old bit is erased. Between writes permute the first coordinate bank by $a\mapsto T_i a$ for the issued actor. This sends $u_x$ to $u_{T_i x}$ by F18. Conditioning a mask on one bit and applying a signed permutation give one fixed unitary per command. Decode the front slot only at stop. The dimension attains the entropy lower bound since $s=32/15=N/120$. The deterministic classical grade tape uses the analogous XOR on a blank grade.

### What is lost by relaxing or enlarging the test

* **Agreement only.** The exact rate in both models is $\nu+1$. The same divergence argument uses $M_x$ in place of $F_x$ with mean acceptance $1/2$ because $\sum_x K(x)=0$. For the matching classical writer prepare a paid uniform actor $a$ once, store $B(a,x)$ in each new tape bit, and apply $T_i$ to $a$ on a transport, leaving the bit unchanged. The common actor stays uniform for every fixed history and F18 preserves its comparison to the current grade. At stop compare to $B(a,z)$. This costs $120(2^{1+\nu})^T$ points. It would not supply independently resampled answers at multiple released times.
* **Explicit individual comparison on demand.** Section 29.1 forces $2^{8+\nu}$ growth per write. Pairwise entropy of two frame rows is identical for both charges. A single late request to discriminate all grades needs their full deterministic distinctions.
* **Bounded transports without replacing the pair.** Only the one-write price is needed for arbitrarily many turns. The exponential cost is a consequence of changing the demanded record under closed reversible execution.

The remaining constructions for Theorems 3 and 4 are [the uniform projection writer](03-writer.md) and [the common three-outcome decoder](04-frontier.md).
