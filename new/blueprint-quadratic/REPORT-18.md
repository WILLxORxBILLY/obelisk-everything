# 18 · Learning a reusable geometry from installed comparisons

**The leading constant can be closed.** One measured projection column determines a piece of each of two complementary subspaces. Using both before choosing the next input gives an exact, polynomial-time, zero-error decoder with at most $\binom r2$ scalar requests in expectation on every admissible frame. The information lower bound is $\binom r2-\log_2(r!)+O(1)$. Thus the ratio tends to **one**. This improves the audited packet's factor two. There is still a finite gap.

There are also two polynomial-time noise guarantees. Under bounded conditional response noise the expected cost at confidence $1-\delta$ is $O((r^2+\log(1/\delta))/(1-2p)^2)$. Under concentrated adversarial response errors a separate controller tolerates one flip per 720 issued responses **in total**, with a high-probability quadratic budget at fixed confidence. Noise protection operates on the same one-bit interface.

[Interactive atlas](visual/index.html) · [Five plates](visual/plates.pdf) · [Physical ledger](ACCESS.md) · [Global errors](WALK.md) · [Stochastic errors](noise/README.md) · [Lean](lean/README.md) · [Replay](REPLAY.md)

## 1 · Audit of the pinned theorem

I used [Quadratic-acquisition.md at 6908bc54](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6908bc54a24dec79622bbb145a50c59b1550a039/new/joint-acquisition-frontier/Quadratic-acquisition.md), [its exact checker](packet/quadratic-check.mjs) and [the reuse theorem](../blueprint-resident/packet/Reuse-rigidity.md). Node reproduced [the archived JSON](packet/quadratic-checks.json) byte for byte. The proof is sound under its access promise. The checks below separate mathematical identification from physical acquisition.

* In an orthonormal cell the characteristic vector $c$ satisfies $g(c,z)=g(z,z)$. It is the sum of both the reference basis and the true factors. The contraction $P=M_x$ is a self-adjoint projection, $Pc=x$, $Px=x$. Symmetry fixes the diagonal by $C(x,y,y)=g(x,y)$. The paper's row parity completion is valid. A nontrivial uniform mask is uniform in hidden coordinates as well.
* The supplied orthonormalization uses a norm-one anchor when only alternating planes remain. Replacing the anchor and a symplectic pair $p,q$ by $a+p,a+q,a+p+q$ gives three orthonormal vectors. This works on the true cells, which are nondegenerate and nonalternating. The singleton frame at sizes 1–3 follows because a non-basis odd vector there can only be the all-ones vector at rank three, whose complement is alternating.
* With $a$ selected and $s-a$ rejected the pair potential drops by $a(s-a)$. Its conditional expectation in the paper gives the stated recurrence and $r(r-1)$ bound. The [independent recurrence](costs.py) uses exact rational arithmetic through rank 24 and 52-digit arithmetic to 256. The [original script](packet/quadratic-check.mjs) exercises 1,152 seeded sample frames. Its 32-bit masks, nonuniform finite generator and truth assertions are finite diagnostics. Its internal hidden-column checks supply no data for the next query. They would be inadmissible as a service interface.
* Counting ordered orthonormal bases gives the stated $M_r$. In odd dimension fixing the characteristic vector reduces the problem to a symplectic complement. In even dimension any odd vector has a nonalternating odd-dimensional complement so all $2^{r-1}$ are possible first vectors. Divide by $r!$. The resulting count and prefix-code bound apply to the unrestricted frame class. A known two-frame promise alone gives just one bit of lower bound. [Rust](audit.rs) independently enumerated the unordered frames through rank eight.
* Distinct frames have distinct cubics by uniqueness of the minimal elements in the meet order. A difference is alternating and descends modulo $c$. The three contraction probabilities are at least $7/8,3/4,1/2$, giving $21/64$ pointwise pair separation for independent random triples. For the rank-four twins the quotient has dimension three and equality holds. The packet's simultaneous union bound and nearest-word reliability are valid. Its existential fixed panel does not supply polynomial-time decoding.

The target is the unordered frame of a promised product. A general calibrated symmetric cubic with the same unit allows every alternating three-form on the quotient, a space of dimension $\binom{r-1}3$. Learning that larger family exactly costs at least that many bits, attained on basis triples after public subtraction. Without a fixed unit the analogous count is $\binom r3$. No frame decoder below certifies an arbitrary tensor against every non-reusable alternative. The physical representation uses the stronger promise of a fixed honest basis and correct connections.

## 2 · The native scalar

![One measurement with returned residents](visual/contact.svg)

In aggregate coordinates supply $X,Y,Z$ only. In the installed chart let $D=L^{-1}$, $x=DX$, $y=DY$, $z=DZ$, so $B(v,x)=g(v,X)$, and similarly in the other two slots. A signal at each fixed path undergoes $T_v,T_x,T_v$ in that order. With $a=B(v,x)$, $b=B(v,y)$ and $d=B(x,y)$ the last displacement is $(b+ad+ab)v$. Let $R$ be the XOR of those **last displacements**. Then the native result is

$$Q=R+Y+dX=\sum_v g(v,X)g(v,Y)v,\qquad B(z,Q)=C(X,Y,Z).$$

The service consumes all three transported arguments, restores each signal in reverse order, checks the captured resident and its return, and releases a status and one gated bit. The success flag is constant on admissible runs. None of the internal $Q$, factor coordinates, per-lane results or checks enters the [controller](controller.py). Coded readings use changed inputs on the very same circuit. [Access and costs](ACCESS.md) specifies the mounting obligation, an actual source-substitution failure and the external work required for each command. These are unmodified interpreter experiments on installed data. No hardware test or autonomous source attachment is claimed.

## 3 · Two free directions

Fix a recovered cell $W$ with public orthonormal reference $e$ and size $s\ge4$. Choose $x$ uniformly outside $\{0,c\}$ in that cell. Let $C_e$ denote the reference cubic. Then

$$A(y,z)=C(x,y,z)+C_e(x,y,z)$$

is alternating, and both $c,x$ are in its radical by calibration, the unit and idempotence. They are independent. Omit one reference index inside and one outside the mask for $x$. The remaining $k=s-2$ axes complement $\langle x,c\rangle$. Every vector has public coordinates on this quotient, including both omitted axes, obtained by removing those two pivot bits. The strict triangle of $A$ in these coordinates determines the entire contraction. This uses $\binom{s-2}2$ actual calls, saving $s-2$ at each split. For arbitrary alternating defects on the unit quotient this dimension is necessary to specify a single contraction, since any alternating form on the smaller quotient extends by wedging with a dual coordinate of $x$. Frame products admit further savings.

![Recovering a complete projection from the smaller triangle](visual/split.svg)


## 4 · Paired columns close the leading constant

Let $U=\operatorname{im}P$ and $V=\ker P$ for the actual projection $P=M_x$ on the cell. These are complementary orthogonal spaces of unknown dimensions $a,b$. Keep bases of known subspaces $A\subset U$ and $H\subset V$, initially $\langle x\rangle,\langle c+x\rangle$. Denote the remaining dimensions by $i=a-\dim A$ and $j=b-\dim H$. **The controller only needs their sum** $k=s-\dim A-\dim H$.

Choose a uniform nonzero coset of $W/(A+H)$ by extending the known bases and using a nonzero mask on the new directions. Take its chosen representative $y$. To learn $u=Py$, every scalar pairing against $A$ equals the pairing against $y$, every pairing against $H$ is zero and $g(u,y)=g(x,y)$. Thus only $k-1$ queries remain, against any completion of $A,H,y$ to a basis. Solve the nonsingular linear system in the **whole cell**. The partial subspaces need not have invertible metrics. No inverse of a partial Gram matrix is used.

Append $u$ to $A$ and $y+u$ to $H$, discarding dependent vectors. At least one dimension is gained and often two. A final $k=1$ step is free. Once the sum fills $W$, orthonormalize the two sides independently and recurse in sizes above three. Every response is used immediately in [paired.py](paired.py). The resulting frame is exact by induction on the dimensions. There are at most $s-2$ columns per split, so the worst cost per split is still at most $\binom{s-2}2$, with polynomial binary elimination.

**Exact recurrence.** The quotient is the direct sum $(U/A)\oplus(V/H)$ even when the partial metrics are singular. A uniform nonzero coset therefore advances only the first side, only the second, or both with integer weights

$$m_i=2^i-1,\quad m_j=2^j-1,\quad m_i m_j,\qquad N=2^{i+j}-1.$$

Let $D(i,j)$ be the expected remaining scalar reads. For $k>1$,

$$D(i,j)=k-1+\frac{m_i D(i-1,j)+m_j D(i,j-1)+m_i m_j D(i-1,j-1)}{N}.$$

Omit zero-weight terms and set $D=0$ for $k\le1$. The potential $P_0(i,j)=\binom{i+1}2+\binom{j+1}2$ drops by $i,j,k$ respectively. The mean drop is

$$k-\frac{j m_i+i m_j}{N}\ \ge\ k-1.$$

Indeed $j/(2^j)\le1/2$ and $m_i/N\le 2^{-j}$, and likewise with indices exchanged. [Paired.lean](lean/Paired.lean) verifies the integer inequality and the algebra of the two gains. Telescoping proves $D(a-1,b-1)\le\binom a2+\binom b2$.

Let $H(s)$ denote the total expected cost of the paired algorithm. Average $D(a-1,b-1)+H(a)+H(b)$ with weights $\binom sa/(2^s-2)$ on $0<a<s$. This is an exact recurrence independent of the installation. Under the induction bound $H(t)\le\binom t2$ the total is at most twice the expected number of same-side unordered pairs. Each pair stays together with probability $(2^{s-1}-2)/(2^s-2)<1/2$. Therefore

$$\log_2 M_r\ \le\ H(r)\ \le\ \binom r2,\qquad H(r)/\log_2 M_r\longrightarrow 1.$$

The lower bound is on the worst-frame expectation. Here the expectation is the same on every frame. For a particular random tape some instances finish earlier than the mean information bound. The [exhaustive transcript check](evidence/finite.log) verifies prefix freedom even for the short paths.

![The asymptotically optimal leading coefficient](visual/cost.svg)

| Rank | Frame entropy | Packet | Triangle | Paired | Arbitrary defect |
|---:|---:|---:|---:|---:|---:|
| 6 | 5.00 | 12.81 | 7.13 | 6.08 | 10 |
| 8 | 12.17 | 29.85 | 19.38 | 14.95 | 35 |
| 16 | 75.21 | 171.97 | 136.27 | 87.55 | 455 |
| 64 | 1,719.47 | 3,632.72 | 3,365.69 | 1,824.75 | 39,711 |
| 256 | 30,955.47 | 63,171.70 | 61,595.41 | 31,613.84 | 2,731,135 |

[Recurrence data](evidence/scale.csv) are scalar costs, not time measurements. The rank-six expectation is exactly $1320/217$. The seed-71 native runs on E and U used four calls each at six, eleven each at eight. [The recorded paired columns](evidence/paired.json) include free completions. In E6 the first selector 21 and signal 9 yield $1$ and $8$. With both appended, one further bit suffices. A blind triangular read there would cost six.

## 5 · Three noise contracts

![The finite repair panel](visual/noise.svg)

**Local adversarial flips.** If the input code has generator rows $m_a$, request the scalar on $x,\sum m_{ai}e_i,\sum m_{bj}e_j$ on the complement. Subtract the public reference. This measures the single encoded position $(GAG^\top)_{ab}$ directly. XOR after receiving uncoded noisy scalars would not give this guarantee. [The coding proof](noise/README.md) constructs binary constant-rate codes, including arbitrarily large message lengths, and a polynomial matrix decoder below half the design distance $d^2$. Reading only the upper triangle and mirroring corrects $4E<d^2$ errors at a split.

There is a sharp finite improvement. For the shortened Hamming masks at $2\le k\le12$ the strict triangle has distance **exactly eight** on alternating messages. Every nonzero difference has rank at least two. Two independent columns and their sum have weight at least three each. Every occupied position in their union is counted twice, so at least five rows are nonzero. Each has weight at least three. Symmetry makes the full weight even, hence at least 16. The wedge of the first two systematic message directions attains it. Their encoded support sizes are 3 and 3 with intersection 1, giving three nonzero symbol classes of sizes $2,2,1$ and $4+2+2=8$ differing edges. [triangles.py](triangles.py) tries no change and every single-edge toggle. At most three bad edges leave at most two after a correct guess, hence at most four mirrored errors within the product radius. Re-encode and check the original distance. At four a midpoint ties, at five the other codeword can be closer. This exact radius concerns the alternating panel, not an optimum over frame-specific acquisition.

**Fresh bounded noise.** Under error chance at most $p<1/2$ conditional on the past and present command, code each split, protect the whole candidate with fresh independent comparisons and restart upon refusal. The [construction and matching order converse](noise/README.md) give expected cost $\Theta((r^2+\log(1/\delta))/(1-2p)^2)$ uniformly near $1/2$ and for fixed positive $p$ up to constants, $\delta\le1/4$. The rank-six native trial on a third installation used 49 acquisition and 384 validation calls. Two acquisition errors and six validation discrepancies were corrected or tolerated. Exact output with confidence differs from zero error. Even two frames cannot be distinguished with absolute certainty by a finite almost-sure stopping rule under a full-support binary symmetric channel.

![Checking and retracting adaptive claims](visual/walk.svg)

**Global concentration.** [The rollback theorem](WALK.md) checks the current partition and the complete unfinished claim in constant scalar cost. It admits a causal adversary who can target one decisive split repeatedly. It gives a fixed polynomial-time budget and high probability of exact recovery with no per-split limit. This stronger error model buys a smaller certified fraction than the packet's existential nearest-word panel. No optimal fraction or efficient decoder at the existential threshold is claimed.

## 6 · What is transferable

The output is an unordered matrix $F$. A learned interaction is the circuit $F((F^\top X)\odot(F^\top Y))$ in the public orthonormal chart. It costs two forward transforms, one entrywise AND layer and one return transform. It admits direct repeated action and uses $r^2$ stored bits before packing. The identification theorem explains why an acquisition stack can stop short of cubic expansion. No claim follows for a general real-valued learned architecture or a measurement of an unbound source.

In particular the [learned native U8 circuit](native/U8predict.obl) uses **zero** mounted residents. It is useful for numerical prediction. Its success cannot authenticate even one present contact. The [installed circuit](native/U8reuse.obl) must retain the mount, invocation and return costs for that obligation. The distinction survives every amount of training on the recorded bits.
