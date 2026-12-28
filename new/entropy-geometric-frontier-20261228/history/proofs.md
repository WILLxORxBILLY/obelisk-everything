# What has to survive the next operation?

These are fresh written derivations of recovered claims and their limits. [Source map](README.md) identifies the displays. [Finite tests](controls.py) and [their output](controls.txt) check examples independently. Only the separate [pickup replay](replay.txt) in this directory is a new Lean run.

## B06. The actor is an observable choice

Use $m\ge1$ supplied positive anchor pairs, silent across pairs. In this frame $B((A,C),(Y,Z))=A\cdot Z+C\cdot Y$ over $\mathbb F_2$. Its F18 turn adds $B(a,x)a$ to $x$. Self-silence makes this an involution. The carrier is the full profile cube. Let $(O,W)$ be the image of $(Y,Z)$, retain $O$ and an actor label $L=L(A,C)$, and ask for $Y$. Apply the same turn backwards.

$$
Y=O+A(A\cdot W+C\cdot O).
$$

For a given actor, $A=0$ forces $Y=O$. Otherwise both answers occur, since $W$ can flip the dot product. For a label let $S_L$ collect its possible nonzero $A$. The exact answer set at any $O$ is $O+(\{0\}\cup S_L)$. This calculation only uses occurrences. It gives a collision for a proposed decoder whenever two distinct answers survive in a fibre.

**Conditional calculation.** Supply an independent uniform profile and any actor law. Conditional on each actor, $(O,W)$ is uniform, so $O$ discloses nothing about the actor. For nonzero $\ell$ put $X=(-1)^{\ell\cdot Y}$ and $p_L=\Pr(\ell\cdot A=0\mid L)$. Nonzero $A$ give fair alternatives. Thus

$$
E[X\mid O,L]=(-1)^{\ell\cdot O}p_L,\qquad
d=0,\quad V=E p_L^2,\quad U=r^2=1-V,\quad H(X\mid O,L)=E g(p_L).
$$

A constant $p_L=p$ yields the sharp upper curve. For uniform actors and $q=2^m$, hiding the actor gives $p=1/2$. Revealing it gives $p_L\in\{0,1\}$ with equal probabilities. Thus **the latter achieves the equilibrium radius and misses the equilibrium entropy** ($1/2$ bit). More generally $E p_L=1/2$, so $1/4\le V\le1/2$ by Jensen and $p_L^2\le p_L$. In this experiment any label reaching the radius must already decide $\ell\cdot A$. For the whole answer $H(Y\mid O,A,C)=1-1/q$. When the actor is hidden $Y=O$ has mass $(q+1)/(2q)$ at that record and each other answer mass $1/(2q)$.

For arbitrary finite occurrence multiplicities one positive pair suffices for the scalar bias. With a hidden actor, take $a$ tickets for $A=0$ and $b$ for $A=1$, say $C=0$, crossed with every profile. Give tickets equal weight. Then $p=a/(a+b)$. These counts are supplied by the preparation. A fair $n$-bit actor index comparing its binary value with an integer threshold implements every dyadic $p$ by `other` and `change`. The whole independent fair profile still occurs for each actor. Thus even this restriction gives dense radii. Exact finite rational weights cannot give the sharp equilibrium at $d=0$, since every attained conditional bias is rational.

### Label and supplement

Permit $b$ label bits about the actor and $k$ additional bits computed from $Y$ with the label available, $1\le k<m$. Use all actors. Exact recovery is possible iff $b+k\ge m+1$. Indeed each label permits at most $2^k-1$ nonzero directions. If $b+k\le m$, even $2^{m-k}(2^k-1)<2^m-1$. Conversely take a $k$-dimensional coordinate plane $H$. Use one label for $H$, split each other coset of $H$ in two along its last coordinate, giving $2^{m-k+1}-1$ labels. For $H$ retain its coordinates. For each half-coset retain the first $k-1$ coordinates of $H$ and one outside coordinate equal to one on that coset. The resulting linear map separates zero and every possible nonzero difference from $O$ in that label. Compute its value on $O$ and subtract to decode. If instead the supplement is one fixed function of $Y$ alone, any collision $y\ne y'$ survives at $O=y,A=y+y'$, even with the complete actor. Then $m$ bits are necessary and sufficient. This specifies the access model behind the partly cropped width claim.

### Further turns

For known composition let $R$ be the original $m$-plane of linear questions, $W'$ the retained $m$-plane pulled back to original inputs and $j=\dim(R\cap W')$. Their sum has rank $2m-j$, so $2^j$ original parities are forced and each retained fibre contains $2^{m-j}$ answer words. Uniform inputs give uniform weights by linearity. Entropy and minimum supplement width both equal $m-j$, attained by a basis extension. If recoveries must be repeated along a specified trace, check each corresponding pulled-back question. For a single initial record covering all of them, use the span of their union. Overlaps preclude simply summing per-step losses.

Under independent uniform actors, follow a nonzero question relative to a fixed maximal silent plane $R=R^\perp$. Its probability to stay inside from inside is $1/2$ because a positive actor must be outside. From outside, entry requires an actor $a=x+w$, $w\in R$, $B(x,w)=1$, giving $q/2$ of $q^2$ actors. For a question initially forced, uninterrupted survival and current recoverability are therefore

$$
S_n=2^{-n},\qquad F_n=\frac1{q+1}+\frac q{q+1}\left(\frac{q-1}{2q}\right)^n .
$$

The second solves $F_{n+1}=F_n/2+(1-F_n)/(2q)$. Even two applications of one identical actor restore the full input. The independent law cannot be transferred to such a trace.

### B07. Learning and restoration

Given $Y$ initially, observe just the first half after each turn, learn all of $Z$ and restore the profile. Count turns, with the observation history and computation of the actors supplied. The sharp counts are $2m$ for a fixed actor sequence and $m+1$ for feedback. These allow the observer to keep the answers.

For a fixed sequence let $(MZ,NZ)$ be the current dependence on $Z$ with the known contribution of $Y$ removed. The image is silent since turns preserve $B$. An actor $(A,C)$ updates $M$ to $M+A\lambda$ for $\lambda=A^\top N+C^\top M$. A new independent observation needs $A\ne0$ and $\lambda$ outside the span of all previous visible rows. In particular $\lambda$ is nonzero somewhere on $\ker M$. If $A=Mz$ then silence implies $A\cdot Nw=Nz\cdot Mw=0$ for all $w\in\ker M$, impossible. Thus $A$ is outside $\operatorname{im}M$ and the new kernel is $\ker M\cap\ker\lambda$. Every one of $m$ independent gains raises rank by one. Rank begins and ends at zero and a step changes it by at most one. The fixed lower bound follows. Actors $(e_i,0)$ in succession reveal $Z_i$ from changes, and reversing the sequence restores the profile.

With feedback each observation adds at most one bit given history and the final observation is fixed. For attainment use actor $(e_i,C_i)$ at step $i$. Let $z$ be the current profile and $D$ its accumulated difference from the initial one, known by recording each change. If $D=0$ take $C_i=0$. Otherwise choose $C_i$ so $B(D,(e_i,C_i))=1$, possible because the visible part of $D$ is the sum of distinct basis vectors for previous changes. A change by $a$ replaces $B(D,z)$ by $B(D+a,z+a)=B(D,z)+B(D,a)+1$. Thus after the first change the pairing stays one. Each step reads $Z_i$ up to a known correction since all previous increments are known. The final actor $D$ restores the entire profile, including the unchanged branch. No erasure of the observation history has been priced.

## B11–B14. From a signed plane to an actual sequence

**Rank-two route.** Three signed readings on one positive weighted space have adjacent correlations $t,t$ and end correlation $u$. Rank at most two makes the Gram determinant $(1-u)(1+u-2t^2)$ vanish. Exclude return at two ($u=1$) and collinear neighbours ($|t|=1$). Pointwise $(1\pm AB)(1\pm BC)\ge0$ for signs $A,B,C$ gives $u\ge2|t|-1$, so $t=0,u=-1$. Thus $C=-A$ on every attained point. Repeating with the same hypotheses gives return at four. Ordinary planar vectors at successive angles $0,60,120$ degrees violate that sign inequality. Repeated swap instead has $u=1$. Both exclusions matter.

**Two snapshots.** Suppose every pair occurs, each forces its successor and there is a single orbit through all pairs. Write $T(a,b)=(b,f(a,b))$. A permutation without fixed points has $f(0,0)=1,f(1,1)=0$. Injectivity fixes the other two, giving $T(a,b)=(b,1\oplus a)$. In sign coordinates this is $(x,y)\mapsto(y,-x)$. Stationarity now forces uniform phase. Swap has the same uniform invariant distribution, the same fair one-step pairs and forced successors, yet its orbits are disconnected. The [replayed pickup theorem](../../../beal-pickup-20261223/lean/QuarterTurn.lean#L79) uses a different equivalent sequence test. Along one infinite binary sequence, the previous and current observations cover the next, and each attained current value leaves the next free. This forces all four pairs on one trajectory and the same rule, with the converse in [conditions_of_law](../../../beal-pickup-20261223/lean/QuarterTurn.lean#L182).

On a full $k$-bit shift window, bijectivity requires feedback $x_1\oplus h(x_2,\ldots,x_k)$. For $k\ge3$ a coordinate swap acts by $2^{k-2}$ transpositions, so rotation is even. A single cycle is odd, forcing odd weight of $h$ by counting feedback flips. Reversal of every bit at half-period would make the shift commute with complementation, pairing equal $h$ values and giving even weight. The two-bit conclusion has a sharp size limit.

**Minimum predictive record.** For deterministic continuation $T$ and observation $b$, require equal records to imply equal $b(T^i x)$ for every $i\ge0$. For each symbol $a$ suppose a run of at least $m$ copies ends in a change. Its final $m$ positions have distinct futures classified by current $a$ and countdown $j=1,\ldots,m$ to the next change. This gives $2m$ required records. At equality every future has one of these types, each type exactly one record. Thus no longer run is possible. Within each countdown the successor for $j>1$ is $(a,j-1)$. If both witness runs were **entered** from the opposite symbol, $(1-a,1)$ has observed successor $(a,m)$. Future sufficiency fixes it throughout. Hence the observable cycle is $0^m1^m$, reversal at $m$, return at $2m$, and the bound is sharp. For $m=2$ the four phases are precisely distinguished by two snapshots. No assertion of underlying state return follows. Without entry, use the four states $(a,2)\to(a,1)\to(1-a,1)$ with the latter alternating forever. Both length-two runs occur from suitable starts.

For uniform phase on a cyclic word of length $N=2m+e$ containing both constant $m$-blocks, the sliding sum of $m$ bits travels from zero to $m$ and back. Its total variation equals the number of mismatches at separation $m$. Thus reversal probability is at least $2m/N$, attained by $0^m1^{m+e}$. This word bound uses a cyclic observation and uniform phase.

**Stochastic and irreversible tests.** Use a stationary binary process alternating symbols at run ends. Each symbol has two predictive states. After entering the first, advance to the second. From the second change symbol with probability $p$, otherwise either remain there or return to the first. These are four distinct current-and-future laws since only the second can change immediately. The stationary mass of first states together is $q_0$, so storage is $1+h_2(q_0)$ and entropy rate $(1-q_0)h_2(p)$ by the observable progress within the run.

| Run law | Failure transition | $p$ | $q_0$ | Change rate | Storage in bits |
|---|---|---|---|---|---|
| Length two | unused | 1 | $1/2$ | $1/2$ | 2 |
| All lengths at least two | stay | $1/3$ | $1/4$ | $1/4$ | $1+h_2(1/4)$ |
| Even lengths | restart | $1/2$ | $1/2$ | $1/4$ | 2 |

The last two agree even in mean length and symbol frequencies. At length at least two, adjacent change indicators sum to at most one. Stationary change rate $1/2$ forces equality at every step almost surely, recovering the quarter turn. Uniform finite admissible strings need not be consistent with any process. For instance banning 11 gives first-bit probability $1/2$ at horizon one and $1/3$ at two.

A second information loss test uses a stationary uniform $k$-bit word. Replace all bits with fresh fair bits each step or shift out one and append one fresh bit. Each nonzero lag has zero mean signed correlation on every individual coordinate in both experiments. Yet $H(X_j\mid X_0)$ is $k$ versus $\min(j,k)$, and independent repeats from one input agree with probabilities $2^{-k}$ versus $2^{-\min(j,k)}$. The same signed scalar can miss the retained subword.

## F11 and B09. Hidden words, panel cost and rigidity

On a fibre realizing the full $k$-cube, select one representative per word and weight equally. For $\chi_a(y)=(-1)^{a\cdot y}$ the $2^k$ characters are orthonormal by cancellation. The nonzero ones have identity covariance, equivalently the Hessian at zero of the natural log moment generating function in these coordinates. Thus $k$ hidden bits can require $2^k-1$ extra signed directions over one constant. Conversely vanishing of all nontrivial means forces uniformity by character inversion. This construction chooses the witness weights.

Consider $k$ disjoint blocks of $m\ge1$ free bits, targets $Y_i$ their conjunctions. Each is the conflict flag of an implication chain with all its switches active and incompatible endpoints. A panel $Q$ exposes $w$ bits computed by a shared Boolean DAG with $s$ paid `change` gates and free constant, `other` and reuse. Minimize the **worst** $H(Y\mid Q)$ over panels, with worst case over arbitrary input distributions. For any fixed panel this worst case is the logarithm of the largest attained answer support on one record, by choosing representatives. With strictly positive weights use the supremum. Then

$$
E(s,w)=k-t,\qquad t=\min\{k,w,\lfloor(s+w)/m\rfloor\}.
$$

**Proof.** For $t$ targets partition their $mt$ bits into $\min(mt,w)$ nonempty groups within their respective blocks and expose each group's product. This costs $mt-\min(mt,w)\le s$ and recovers $t$ targets. For $t=0$ take constants. Conversely at most $2^w$ records cover $2^k$ answers. For the other bound take the record $r$ emitted by the all-ones input and its indicator $g_r=\prod_{i=1}^w(1+Q_i+r_i)$ in Boolean algebra over $\mathbb F_2$. Its multilinear degree is at most $w+s$. Treat gate outputs as independent variables and eliminate in reverse order, substituting one product of affine forms at a time. Each substitution raises degree by at most one.

Choose a smallest $S$ with $\sum_x g_r(x)\prod_{i\in S}Y_i(x)=1$ modulo two. The full set works by the unique all-ones input. Odd sum needs degree $mk$ by cancellation of every proper monomial. Thus $|S|\ge k-\lfloor(s+w)/m\rfloor$. Prescribing any zero values on $S$ replaces the respective $Y_i$ by $1+Y_i$. Expansion adds only smaller products of even sum. Every prescription occurs, proving the bound.

### Saturated panels recover a fixed subset

At $m\ge2$, $1\le w\le k$ and $s=w(m-1)$, every optimum is a reversible relabeling of a fixed $w$-coordinate projection of $Y$. Here is a direct proof including the shared-gate step.

1. All $2^w$ answer supports must be disjoint and of size $2^{k-w}$ by counting. Thus $g_r=h_r(Y)$. Disjoint blocks multiply multilinear degree by $m$, so $\deg h_r\le w$. A nonzero function of degree $d$ on $k$ bits has weight at least $2^{k-d}$. Indeed fix the variables outside a highest monomial arbitrarily. Its coefficient survives, forcing odd weight on each remaining subcube. Hence $\deg h_r=w$. For distinct $r,r'$ the degree-$w$ product in the output variables cancels in $g_r+g_{r'}$, so its degree is at most $mw-1$. All $h_r$ have the same degree-$w$ part.
2. The degree-$mw$ part of $g_r$ is a product of $mw$ linear forms **in the square-zero algebra** on the input variables. To see this, at the initial stage the top of the product of $w$ affine forms is the product of their linear parts modulo squares. Every reverse gate substitution must raise degree by exactly one to reach $w+s$. If the current top is a product of $d$ linear forms and the gate variable is $z$, only terms containing $z$ can contribute to degree $d+1$. Choose a factor containing $z$ and add it to every other factor containing $z$. This preserves the product since every linear form squares to zero in this algebra. The coefficient of $z$ is now a product of $d-1$ forms. Multiply by the two linear parts of the gate inputs. Repeated variables contribute only to lower degree in the Boolean algebra. This proves the assertion inductively.
3. The nonzero top monomials of this product are precisely bases of the matrix whose rows are the forms, by the determinant expansion in characteristic two. Two different bases admit a one-column exchange. Indeed expand a column of the second outside the first in the first basis. Some nonzero coefficient lies outside the common columns by independence of the second basis. Replacing that first-basis column preserves independence. Yet every top monomial consists of entire $m$-blocks, so a single exchange across blocks is impossible. There is just one common highest monomial in $h_r$, on a fixed coordinate set $I$.
4. For $j\notin I$ the difference of $h_r$ with its translate flipping $j$ has degree at most $w-2$, and weight at most $2^{k-w+1}$. The weight bound forces zero (for $w=1$ the difference vanishes directly). Thus each support depends only on $I$ and by size is one assignment there. No paid conversion of an arbitrary relabeling was assumed in the argument.

### Cost of specified rows

A separate question asks for the actual output bits of linear rows in disjoint nonempty conjunction decisions of sizes $m_i$. With shared affine and product computation, the minimum cost is $\sum_{i\ \mathrm{used}}(m_i-1)$.

Suppose a circuit outputs $F(X)$ requiring at least $r$ gates and also $G(X,Z)$ with signed mean over uniform $Z$ at fixed $x$ of reduced denominator $2^p$. Then it needs at least $r+p$ gates. For $p=0$ this is immediate. For $p>0$ some product gate must use $Z$, since otherwise the output at fixed $x$ is affine in $Z$ with integral signed mean. Take the first such gate, choose a $Z$ variable in a gate input and solve for it separately to set that input to zero or one. In either branch this removes the gate, leaves $F$ unchanged, and uses only free affine combinations of earlier wires for substitution. At fixed $x$ these two equally likely branches have uniform remaining inputs. At least one signed mean has denominator exponent at least $p-1$ by averaging. Induct on gate count.

Process rows in reverse, taking $F$ to be earlier rows, $Z$ the newly used blocks of the last row. Its signed mean at fixed other inputs is up to sign $\prod_{i\ \mathrm{new}}(1-2^{1-m_i})$. A size-one block would obscure this product, so fix all such uncharged blocks to constants before applying the argument. Every remaining factor has odd numerator over $2^{m_i-1}$. This charges exactly the new blocks, and induction gives the lower bound. Computing each used conjunction once attains it. Even a single output parity of many conjunctions can therefore cost the entire sum. This exact row law does not give the cost of arbitrary decoders of a record. It also supplies no asymptotic complexity separation.
