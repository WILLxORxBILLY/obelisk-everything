# Sparse turn geometry · exact reading costs

[Lean proofs](Geometry.lean) · [Independent enumeration and decoders](check.py) · [Run both](verify.sh)

## Scope

Write $V=\mathbf F_2^4\oplus\mathbf F_2^4$ with $a=(x,y)$, encoded by $x+16y$ on integer masks. Put $Q(a)=x\cdot y$ and $B(a,p)=Q(a+p)+Q(a)+Q(p)$. A turn $p\mapsto p+B(a,p)a$ preserves $Q$ on every input exactly when $a=0$ or $Q(a)=1$. Indeed the change in charge is $B(a,p)(Q(a)+1)$, and every nonzero actor hits some payload. Consequently an effective charge-preserving turn has difference $a$ among 120 positive actors, eight choices of $x$ for each nonzero $y$. Each hits exactly 128 payloads.

A stage below returns one linear functional of the **actual ordered array of differences**. Every site separately admits the full positive-actor population, the old payload is unavailable, and either all entries vanish or exactly one is positive. “Idle” below means the zero difference, including any legally silent attempt. We price returned bits. Access, storing both input versions, computing linear forms, addressing, decoding, activation and reversible cleanup are separate resources. The proofs make no authentication claim. An adaptive stage needs further access to the same differences after seeing the preceding answers.

| Required output including idle | Fixed linear bits | Worst adaptive linear bits |
|---|---:|---:|
| One site, detect | 4 | 4 |
| One site, identify actor | 8 | 7 |
| 63 sites, identify site | 10 | 9 |
| 63 sites, identify site and actor | 13 | 13 |

The last line uses a redesigned encoder. Keeping all ten specified receipt bits and appending fixed linear readings requires fourteen bits total.

## Why one local detector spends at least fifteen nonzero outputs

For a fixed linear detector $M$, every element of its kernel has zero charge. The kernel is totally singular, hence isotropic by polarization. Nondegeneracy gives $\dim K+\dim K^\perp=8$, so $\dim K\le4$. Four readings of $y$ work. Following the zero branch gives the identical adaptive lower bound. If $\dim K\le3$, no fibre contains over eight positives. At dimension four, $K=K^\perp$ and any positive $a$ is outside $K$. The charge $Q(a+k)=1+B(a,k)$ is balanced on $K$. Therefore every fibre has at most eight positives and at least $120/8=15$ distinct nonzero outputs are occupied.

**Independent counting proof in Lean.** A positive fibre $P$ is pairwise orthogonal because all its differences have zero charge. With $a\in P$ put $T=P\cup(P+a)$. The halves have opposite charge, and $T$ is still pairwise orthogonal. Set $s(t)=\sum_{u\in T}(-1)^{B(t,u)}$. Then $s(t)=|T|$ for $t\in T$, while $\sum_t s(t)^2=256|T|$ by character orthogonality. Hence $|T|^3\le256|T|$ and $|P|\le8$. Theorems `energy`, `bound`, `fibreBound`, `site` and `bank63` formalize this argument and the summation over output fibres. Their hypotheses are the stated quadratic identities, ordinary finite summation laws and character orthogonality. The latter follows because translating by a vector hitting $u+v\ne0$ cancels the two-character sum. The checker tests the polar formula and every character on the actual cube.

For identification, every nonzero shift $k$ equals the sum of two positives. Indeed with $I=[Q=1]$ the sum of $(1-2I(t))(1-2I(t+k))$ over $t$ vanishes by polarization and balance. Therefore exactly $(480-256)/4=56$ choices have both charges one. Lean `noShift` rules out every nonzero translation preserving an identifying panel. Its kernel must be zero, forcing eight fixed linear bits. Seven adaptive readings suffice by obtaining $y$ first and omitting one coordinate of $x$ where $y$ has a one. Charge determines that missing coordinate. The 121 possible outputs force seven. After observing the ten-bit bank below, a **fixed** extension must still distinguish $x$ from $x+d$ for all nonzero $d$, since some nonzero $y$ annihilates $d$ and allows both positives. Four additional fixed bits are sharp.

## Site localization and complete recovery

Every site's nonzero images must be disjoint from those of other sites for localization. Thus at least $1+63\cdot15=946$ outputs are required. Over $\mathbf F_{64}$ with modulus $X^6+X+1$ include the four low coefficients of $y$, padding by zeros. Use the six-bit site mask $i$ as field element $\alpha_i$. The XOR of the site contributions
\[
 (y,\alpha_i y)
\]
is linear, detects idle and determines $i$ by division on nonzero $y$. Exactly 945 nonzero codes each merge eight actors.

**Packing the full actor into thirteen fixed readings.** Write $\alpha_i y=(m_i(y),c_i\cdot y)$ with the low five product bits in $m_i$. The high bit is linear in $y$, so its four coefficients $c_i$ are fixed by the site. Sum the following contributions using bitwise conjunction $\land$.
\[
 (y,\ m_i(y),\ x'),\qquad x'=x+(c_i\land y).
\]
These are linear readings of the site array. On the active site $1+x'\cdot y=c_i\cdot y$. Recover the missing sixth product bit, divide by $y$ to find the site, and undo the diagonal shear. Lean `recover` and `decode13` prove recovery and uniqueness conditional on product separation. The checker establishes this separation by exhausting the 63 nonzero field multipliers and checks each linear panel against its basis expansion. There are $1+63\cdot120=7561>4096$ possible answers. Hence thirteen bits are sharp even with arbitrary adaptive binary tests. This does not recover the recipient's original value, occurrence identity or private bit.

**Adaptive localization theorem.** For $N\ge1$ sites, the exact worst depth for site and idle alone is
\[
 3+\lceil\log_2(N+1)\rceil .
\]
Follow the all-zero path. At each site retain only stages permitting the first one on some active input at that site. The retained rows detect every positive actor there. Otherwise an actor missed by every retained row also misses each skipped row inductively, reaching the idle leaf. Lean `prune` proves this deletion argument. Thus every site needs at least four such stages. The first three stages account for at most $3N$ incidences. At stage $j$ at most $2^{d-j}$ sites can first answer one because they must then lead to different leaves. Thus $N\le 2^{d-3}-1$. At 63 sites the sum of stage capacities $\min(63,2^{d-j})$ is 189 at depth eight and 252 at nine.

Read the first three $y$ coordinates globally, stopping at the first one. Use that coordinate masked to the sites having each address bit set to read the address. After three zeros only the fourth coordinate can detect activity. Assign distinct nonzero codes of length $\lceil\log_2(N+1)\rceil$ to the sites, and read the fourth coordinate masked by each code bit. Idle gives zero. The checker uses an equivalent sequential search over groups of 32, 16, 8, 4, 2 and 1 sites on this last branch, with binary addressing inside the first active group. Its 253 terminal paths include idle.

## What changes when the old payload is supplied?

A known nonzero $p$ restricts differences to $H=\{a:Q(a)=B(a,p)=1\}$, so $B(p,-)$ alone detects. The checker verifies for **every** nonzero $p$ that $H+H$ is $p^\perp$ when $Q(p)=1$, and $p^\perp\setminus\{p\}$ when $Q(p)=0$. Thus without idle, the largest fixed-panel identification kernels have dimensions one and two respectively. In the second case span $p$ and a vector hitting $p$. Including idle forbids $H$ in the kernel too. Any viable two-space in the second case must contain $p$ and a vector hitting $p$, and exactly one of that vector and its translate by $p$ is positive. Thus seven fixed bits are necessary in either case, and a line outside $(H\cup\{0\})+(H\cup\{0\})$ always works. The checker enumerates these differences and tests the absence of a viable two-space. A calibration or earlier payload reading can change the optimum. The unrestricted lower bounds require that this side information be unavailable.
