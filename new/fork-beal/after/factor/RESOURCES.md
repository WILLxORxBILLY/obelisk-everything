# Formation, preservation and access

[Residual checker](history.py) · [Exact counts](history.json) · [Replay](history.log) · [December 21 sources](../../PROVENANCE.md) · [Shared cost](../../ALGORITHM.md)

An algorithm can construct a word of the right length with the entire specified effect even when it is impossible to recover which word occurred. Section 2 gives an exact test and polynomial construction for the full actor alphabet. Section 3 gives a separate sharp tradeoff on actual tagged CNFs. The theorems in those two sections are new deductions here. Their proofs are written below. The small residual instances have independent exhaustive checks.

## 1. What the three sources supply

* **Observer, §17** at `61d0c3ef1908ced46b86a4dc41e78c43ef6f0d4f`. [Theorem 17.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/61d0c3ef1908ced46b86a4dc41e78c43ef6f0d4f/new/observer-composition/REPORT-17.md), [`Lift.Stable` and `Lift.realization`](https://github.com/WILLxORxBILLY/obelisk-everything/blob/61d0c3ef1908ced46b86a4dc41e78c43ef6f0d4f/new/observer-composition/realize/spine/Lift.lean#L32-L56) and [`Launch.finite_selector`](https://github.com/WILLxORxBILLY/obelisk-everything/blob/61d0c3ef1908ced46b86a4dc41e78c43ef6f0d4f/new/observer-composition/realize/spine/Selector.lean) fix the executor, operations, goals, permissions and joint readings. A common finite loader working for all finite terms exists exactly under the following condition. A single relation $R$ is sound for the goal and stable under every supplied unary and binary constructor. For some finite set of readings, each attained cell has a common code $e$ satisfying both the loading permission and $R(g(x),e)$ for every presentation $x$ in the cell. The Lean selector uses a countable menu. The report treats general menus. This is an existence theorem. A table over all readings can be exponential. [Theorem 18.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/61d0c3ef1908ced46b86a4dc41e78c43ef6f0d4f/new/observer-composition/REPORT-18.md) and [`Two.exact_graph`](https://github.com/WILLxORxBILLY/obelisk-everything/blob/61d0c3ef1908ced46b86a4dc41e78c43ef6f0d4f/new/observer-composition/realize/spine/Two.lean#L145) recover the guarded partial action from the answers to **all** feasibility tests $L(awb)$ varying both surrounding actors. Each such test quantifies over starting profiles. A single observed trajectory supplies no such oracle.
* **Entropy, §24** at `016832379c5d0fb22af566b1b6b93673d2526c77`. [Preparing a fair cycle](https://github.com/WILLxORxBILLY/obelisk-everything/blob/016832379c5d0fb22af566b1b6b93673d2526c77/new/entropy-geometric-frontier-20261228/prepare/README.md) has a determined phase but a cost of **258** shared Boolean products to install the prescribed chronological window. [`Prepare.budget_iff`, `nine` and `fixed_no`](https://github.com/WILLxORxBILLY/obelisk-everything/blob/016832379c5d0fb22af566b1b6b93673d2526c77/new/entropy-geometric-frontier-20261228/prepare/lean/Prepare.lean#L124) give the generating-subspace criterion, the 255 lower bound under the nine-window hypotheses and the fixed-turn obstruction under the specified linear advance and probe hypotheses. The extra three use the [lower-bound argument and finite checks](https://github.com/WILLxORxBILLY/obelisk-everything/blob/016832379c5d0fb22af566b1b6b93673d2526c77/new/entropy-geometric-frontier-20261228/prepare/support/Bounds.md) with the [upper witness](https://github.com/WILLxORxBILLY/obelisk-everything/blob/016832379c5d0fb22af566b1b6b93673d2526c77/new/entropy-geometric-frontier-20261228/prepare/support/upper.json). The figure 258 is attributed to that combined evidence. The [alternative phase assignment](https://github.com/WILLxORxBILLY/obelisk-everything/blob/016832379c5d0fb22af566b1b6b93673d2526c77/new/entropy-geometric-frontier-20261228/prepare/Design.md) costs 255 under its changed contract. [`Quartet.obl`](https://github.com/WILLxORxBILLY/obelisk-everything/blob/016832379c5d0fb22af566b1b6b93673d2526c77/new/entropy-geometric-frontier-20261228/prepare/native/Quartet.obl) tests determination by `covers`, refutes zero-product `build` and realizes the indicated outputs with one product on the four-word section. The [native compiler](https://github.com/WILLxORxBILLY/obelisk-everything/blob/016832379c5d0fb22af566b1b6b93673d2526c77/new/entropy-geometric-frontier-20261228/prepare/native/Native.md) illustrates the access needed even to write a product. If $p=B(a,x)$, $q=B(c,x)$, $B(d,x)=0$ and $T$ denotes a **total** turn, then $u=a+T_x(a)=px$ and $T_c(u)+T_{c+d}(u)=pqd$. The write $x\mapsto x+pqd$ uses the requisite listeners, variable actor and reuse. A fixed sequence of linear turns on a single live input lacks these operations.
* **Relational Origin** at `a02af82478e3fb746d717e3e9393c76afaecf16e`. [§09](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a02af82478e3fb746d717e3e9393c76afaecf16e/new/relational-origin/REPORT-09.md) and [`Respelling.again`, `in_context`](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a02af82478e3fb746d717e3e9393c76afaecf16e/new/relational-origin/Respelling.lean#L50) show that a mixed triple has an equally long distinct spelling with identical complete effect, in every earlier and later context. The written replacement bound in §09.2 allows $2r+4$ remaining calls. [§12](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a02af82478e3fb746d717e3e9393c76afaecf16e/new/relational-origin/REPORT-12.md) and [`Transport.back`, `forth`, `common` and `adjacent`](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a02af82478e3fb746d717e3e9393c76afaecf16e/new/relational-origin/Transport.lean#L33) transport guarded calls into tests of a common starting profile and back, given the sequence. This bijection does require the sequence. Its existence gives no way to read an erased trace. An F20 interface retaining intermediate events can change the available information.

These are pinned source statements. Below, `other` is XOR and `change` supplies a Boolean product in the [native dictionary](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md#L59-L94). `force` requires an attained fibre with one resulting answer. `covers` permits arbitrary decoding of a determined value. `build` charges for nonlinear formation. The following contracts are questions about these operations and guarded calls. They impose no new rule.

## 2. Exact completion of a guarded history

Work over a finite binary symplectic space $V$ of dimension $N$ with nondegenerate alternating pairing $B$. Every nonzero actor is available. A guarded call by $a$ moves $z$ to $z+a$ exactly when $B(z,a)=1$ and otherwise fails irrevocably. All words are chronological. Specify a subspace $W$ of dimension $r\ge1$ and two points $x,y$ with $x+y\in W$ and $B(x,-),B(y,-)$ both nonzero on $W$. The requested **whole partial action** has domain $x+W^\perp$ and translates by $x+y$. Assume these coordinates are given. No access to hidden tests is implicit.

A prescribed prefix must be effective from $x$ and use actors in $W$. Reject it otherwise. Let $u$ be the reached point and $P$ the prefix actor span. For any word effective from $x$ with actor span $S$, starting instead at $x+t$ succeeds exactly if $t\in S^\perp$. Each successive test differs by $B(t,a)$ as long as earlier tests passed. By nondegeneracy the action is correct exactly when the endpoint is $y$ and the final span is $W$. This also proves the prefix rejection rule.

We use the following residual data on $W$.
$$
 \delta=u+y,\quad \lambda=B(u,-),\quad \mu=B(y,-)=\lambda+B(\delta,-),
 \quad b=\lambda(\delta)=\mu(\delta),\quad Z=\operatorname{rad}(B|_W),
$$
$$
 F=P+\langle\delta\rangle,\qquad M=1+r-\dim F .
$$
Both functionals are nonzero. A hit preserves the value one on the actor just used.

**Theorem 1.** A completion with exactly $L$ further calls exists by the following exhaustive test.

1. For $L=0$, require $\delta=0$ and $M=1$. For positive $L<M$, reject.
2. With $L\ge M$ and $B|_W=0$, require $L\bmod 2=b$.
3. With $L\ge M$ and $B|_W\ne0$, use this table.

| Remaining calls | Reject exactly when |
| --- | --- |
| 1 | $b=0$ |
| 2 | $b=1$ and $\delta\in Z$, or $M=2$, $b=0$, $\delta\notin Z$ and $B(\delta,F)=0$ |
| 3 | $M=3$, $b=1$, $\delta\in Z$ and $F\subseteq Z$ |
| 4 or more | Never |

A completion can be constructed deterministically in polynomial time in the explicit data and output length.

**Proof.** A first hit $a$ satisfies $\lambda(a)=1$. The new residuals obey
$$
 \delta'=\delta+a,\quad b'=b+\mu(a),\quad F'=F+\langle a\rangle .
$$
The first two identities follow by bilinearity and the third by adjoining $a$ to $P$. Thus $M$ falls by one exactly on a step outside $F$. The last actor must equal the then-current displacement and belongs to the then-current $F$. The final span must be all of $W$. This proves the lower bound and the empty case. The hit set of any nonzero functional spans $W$, since the differences of its hits give the kernel. When the restricted pairing vanishes, every call toggles $b$. Take hits outside $F$ until it is full, then arbitrary hits up to the last call. The required parity makes the last displacement a hit. This proves the second case.

Assume $B|_W\ne0$, so $Z$ has codimension at least two. One step works exactly when the last displacement is a hit and the span bound holds. Two steps require
$$
 \lambda(a)=1,\qquad \mu(a)=1+b,
$$
with $a\notin F$ if $M=2$. Equal functionals give the first two-step exception and otherwise allow all hits. For distinct functionals the solution set spans the hyperplane $\ker(\mu+(1+b)\lambda)$. Indeed it is a translate of the joint kernel by one solution outside that kernel. If $b=1$ this hyperplane misses $\delta\in F$ and hence differs from a codimension-one $F$. If $b=0$ it equals $\ker B(\delta,-)$. This proves precisely the second two-step exception.

For three steps and $M\le2$, choose a hit outside $F$ when $M=2$, so $M'=1$. We must avoid $b'=1,\delta'\in Z$.

* For $b=0$, avoid $\delta+Z$. It contains at most $2^{r-3}$ hits, since $\lambda(\delta)=0$ and the restriction to $Z$ either vanishes or splits $Z$ in half. At least $2^{r-2}$ hits are available even with the outside requirement.
* For $b=1,\delta\in Z$, every hit has $b'=0$.
* For $b=1,\delta\notin Z$, require $\lambda(a)=B(\delta,a)=1$. Those two forms are independent since $\mu\ne0$. These hits span $\ker\mu$, which misses $\delta$, so they can escape a hyperplane $F$. Now $B(\delta',a)=1$.

For three steps and $M=3$, $F$ has codimension two. Take a hit outside $F$, giving $M'=2$.

* If $\delta\notin Z$, the same simultaneous hits $\lambda(a)=B(\delta,a)=1$ span a hyperplane, so one escapes $F$. The value $B(\delta',a)=1$ with $a\in F'$ avoids both two-step exceptions.
* If $\delta\in Z$ and $b=0$, take a hit outside both $F$ and $Z$. Each subspace contains at most $2^{r-3}$ hits. Then $b'=1$ and $\delta'\notin Z$.
* If $\delta\in Z$ and $b=1$, every hit gives $b'=0$. If $F\subseteq Z$, dimension forces $F=Z$. Any escaping hit makes $\delta'\notin Z$ but $B(\delta',F')=0$. This is impossible at two steps. Otherwise choose $z\in F\setminus Z$ and impose $\lambda(a)=B(z,a)=1$. The forms are equal or independent and the solutions span at least a hyperplane. One escapes $F$ and $B(\delta',z)=1$.

For four steps take an escaping hit whenever $F$ is proper. If $M\le3$ this leaves $M'\le2$. When $M=4$, also avoid $Z$, possible by the same count since $F$ has codimension three. Then $F'\nsubseteq Z$ so the three-step exception fails. For more steps use induction, taking a hit outside $F$ whenever possible.

All choices above solve linear equations, with at most two exclusions of affine spaces. Nonmembership amounts to failing at least one defining row. Enumerate at most $r^2$ row pairs and solve the augmented equations by elimination, taking the first feasible choice in a fixed coordinate order. With the pairing matrix and bases supplied, a loose bound is $O((1+L+\text{prefix length})N^5)$ bit operations for the construction, using cubic elimination. A binary length can be tested by the table without writing the word. This is a construction for the full alphabet. Further constraints on legal calls, synthesis by a fixed executor or decoding from observations alone would require further arguments. $\square$

**Corollary 1.1.** For an already attained effect and duration $\ell$, the least universal reserve $s(r)$ ensuring that every effective prefix in $W$ of length $\ell-L$ can be completed whenever $L\ge s(r)$ is
$$
 s(1)=0,\qquad s(2)=2,\qquad s(3)=4,\qquad s(r)=r\quad(r\ge4).
$$

The empty prefix works by attainment. For a nonempty prefix, $M\le r$. In the isotropic case parity follows from attainment and the prefix length. This proves sufficiency for $r\ge3$. Dimension one has a single actor. In dimension two with nonzero pairing, $Z=0$. The only possible two-step concern is $M=2$ with nonzero $\delta\in F$ and $b=0$. Here $P=F$ is a line. The prefix used its sole nonzero actor repeatedly, so the current functional hits that actor $\delta$, contradicting $b=0$. Three steps always work in dimension two.

Sharpness uses the following actual words or instances.

* In a symplectic plane take $A,B$ paired and $C=A+B$. From $C$, $ACB$ reaches $C$ spanning the plane. The prefix $AA$ has no one-step completion to $C$.
* In dimension three take $W=\langle e_1,f_1,e_2\rangle$ in a four-dimensional symplectic space, $x=f_2$ and $y=f_2+e_2$. The basis masks are $1,2,4$. The word $4,5,2,7$ succeeds, spans $W$ and reaches $y$. Three steps fail by the table. Length five is attained by the table. At length five the effective prefix $4,4$ restores $x$ with $F=Z=\langle e_2\rangle$ and cannot be completed in three steps.
* In dimension $r\ge4$ take $W$ spanned by $e_1,f_1,e_2,\ldots,e_{r-1}$, $x=f_2$, $y=f_2+e_2$. Initially $M=r$, so length $r$ is attained. Prefix $e_2$ already reaches $y$ but still has $M=r$. The remaining $r-1$ calls cannot finish the span.

There are $d=2^{r-1}$ choices per effective step in $W$. For $\ell\ge s(r)$ attained, the number $C_\ell$ of spellings of this effect therefore satisfies
$$
 d^{\ell-s(r)}\le C_\ell\le d^\ell .
$$
Different prefixes require different historical identifiers. A fixed-length tag recovering the actual spelling needs at least $\lceil\log_2 C_\ell\rceil$ bits when only this effect and duration survive. No probability or efficient optimal indexing is assumed.

**Independent finite control.** Run `python3 -IB history.py` in this directory. It checks the saved JSON and prints the [log](history.log). A dynamic program advances every reachable displacement and actor span, admitting a call exactly on its current hit and checking the final sum of subspaces directly. For $r=1,\ldots,4$ it uses a canonical alternating pairing at each possible rank, every nonzero start functional, every displacement with nonzero end functional, every prior subspace $P$ and $0\le L\le r+3$. These include abstract prior spans beyond those attained from a particular original start. Of 383,970 tests, 222,175 admit completion. All rejection rows occur, including 80 instances of the three-step exception. The check concerns the residual test. The general proof and time bound are mathematical.

## 3. A sharp tradeoff on actual complete assignments

For integers $p,h\ge0$ take a disclosed sampler with seeds $u$ of length $p+2$ and $w$ of length $h$. Form the chain $t_i=\prod_{j=1}^i u_j$ for $2\le i\le p+2$. Enable on $\neg t_{p+2}$, payload constant one. Include one NOT for every $w_j$, retaining these gate checks even though the enable ignores them. This uses the [Report 05 serialization](../exclusion/PROMISES.md#32-uniform-circuits-and-serialization), which keeps dead gates. Its count tuple $(\ell,a,b,d)=(p+h+2,p+1,h+1,1)$ gives exactly
$$
 \sum_{z\in(\ell,a,b,d)}g(z+1)+a+b+
 (2a+b+1+d)\lceil\log_2(\ell+2+a+b)\rceil
$$
bits with gamma length $g$. The tagged CNF has $\ell+3+a+b$ variables, three units, $2a+2b+2$ binaries and $a$ ternaries. Each enabled seed gives precisely one full assignment, the sole extendible prefix is one, and density is $1-2^{-(p+2)}$.

At fixed attained $u$ the projections of these assignments to $w$ form the full $h$-cube with one model per corner. For any subset $I$ of these coordinates the integer sum of $\prod_{i\in I}w_i$ is $2^{h-|I|}$. Only the full moment is odd, as in the [word-cube calculation](../../Cube.lean). This is multiplicity of witnesses for **one** prefix. It yields no lower bound on the number of surviving answer labels.

Consider this precise two-stage contract on all these attained models. The encoder initially reads $u,w$. It retains $u$ unchanged plus at most $k$ bits formed with up to $e$ shared products. The decoder gets only this record and must output the entire original tagged assignment with up to $d'$ further products. Both stages have constant one, free XOR and reuse. No uncharged nonlinear decoding occurs in this contract.

**Theorem 2.** Such a pair of stages exists exactly when
$$
 k\ge h,\qquad e+d'\ge p,\qquad k+d'\ge h+p .
$$

**Proof.** Distinguishing the $2^h$ choices at a single $u$ requires $k\ge h$. On the punctured $u$-cube the $p$ functions $t_2,\ldots,t_{p+1}$ are independent modulo the affine inputs. Indeed every proper-subset monomial can be recovered as a coefficient by evaluating on the corresponding supports and their subsets, all proper. Thus their distinct monomials of degree at least two are independent of constants and coordinates. Fixing $w=0$ proves this lower bound also in the presence of $w$. Composition of the two stages can add at most one linear dimension per product, so $e+d'\ge p$. Relative to the decoder's affine bank in $u$ alone, the $h$ coordinates $w_j$ supply $h$ more independent directions by toggling them individually. At most $k+d'$ directions can be supplied by retained bits and decoder products.

Conversely store $w$ and the first $j=\min(p,e,k-h)$ chain products. Continue the chain through $t_{p+1}$, using $p-j\le d'$ more products. The last product wire is zero on every attained assignment. The remaining wires, constants, tag and enable are affine or fixed. This constructs the claimed stages including the empty cases. $\square$

This same example gives three different tasks.

* If the endpoint is arbitrary mathematical decoding, retaining $u,w$ suffices without products. If the decoder must form all wires but may choose **any** valid model over the given $u$, set $w=0$ and use exactly $p$ products from $u$ alone, by the same lower bound. For an unrestricted replacement seed the all-zero seed is verified immediately. The common output bit alone is constant.
* If $w$ has already been erased before the encoder reads and $h>0$, every value of $w$ gives the same remaining $u$. No budgets can reconstruct the original model from that cell. Even a decoder with unlimited running time has no common correct output.
* There is a concrete historical realization of the lost bits. In the plane above, use $ACB$ for zero and $BCA$ for one. From $C$ their trajectories are respectively $C,B,A,C$ and $C,A,B,C$. Both span the plane and fix only the sole domain point $C$. Concatenating $h>0$ blocks gives $2^h$ distinct histories with the **same entire partial action and length**. Every surrounding feasibility experiment agrees. A pre-erasure trace revealing the first actor of each block supplies $w$ if such a read is authorized. This is an explicit coding among these histories, with no claim that the code exhausts the history fibre or that an erased record provides the read.

The comparison thus has a constructive side and an obstruction. Exact guarded-effect replacement works by linear algebra under the full-alphabet and coordinate assumptions. Recovering the actual history can fail at the level of information. Even where all information is available the paid cost of forming prescribed wires can grow independently. None of these assumptions supplies a uniform verified proposal on arbitrary disclosed dense circuits. In particular no invalid promise query, hidden trace or free executable selection is used to deduce $D_m\Rightarrow D_1$.
