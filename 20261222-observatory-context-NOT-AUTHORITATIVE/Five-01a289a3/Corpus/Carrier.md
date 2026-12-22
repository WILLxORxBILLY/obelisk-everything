# What it takes to put all the answers in one machine

B001–B016, J001–J005, P006–P010, P024–P030, C021–C032 and X003–X017 change the quantifier on an experiment. First reproduce one reading. Next reproduce a list. Then update the same preparation, including the branch on which the previous reading occurred. We derive a common realization test, including a finite cutoff.

## 1. Reconstruct the state from a controlled table

Let $i$ be a start and $e=(a,y)$ an imposed command and observed report. For a word $w$, $H_i(w)$ is its probability under its listed commands. Assume finite alphabets and starts, $H_i(\epsilon)=1$, nonnegativity and $H_i(w)=\sum_y H_i(w(a,y))$ for every command. Include refusal if observable. Equality of word laws implies equality for all finite adaptive protocols. Each policy choice multiplies the corresponding path probability by a known factor. Sum over its paths. Conversely every fixed word can be tested directly.

Set $p_{i,u}(v)=H_i(uv)$ and take their real span $V$ of dimension $r$. Define $L_ep(v)=p(ev)$ and $l(p)=p(\epsilon)$. A linear combination vanishing on all suffixes vanishes on those starting with $e$, so the shifts are well-defined. We get $L_ep_{i,u}=p_{i,ue}$ and $\sum_y lL_{(a,y)}=l$. Thus
$$H_i(e_1\cdots e_n)=lL_{e_n}\cdots L_{e_1}p_{i,\epsilon}.$$
Every linear realization maps its reached states onto the residuals by suffix evaluation. Their span therefore has dimension at least $r$, and the displayed construction attains it. Equivalently $r$ is the supremum of ranks of finite matrices with entries $H_i(uv)$, as finite independent families of functions are separated by finite lists of evaluations. Normalize by prefix mass only on possible branches. Zero prefix mass forces zero extensions by nonnegativity.

## 2. What positivity adds

For a classical $d$-state realization take nonnegative vectors $s_i$ of sum one and nonnegative matrices $A_e$ with column sums one after summing reports at each command. For a quantum realization take positive $d$-by-$d$ density matrices and completely positive maps whose command sums preserve trace. Write $q$ for mass, $W$ for the real span of reachable unnormalized states and $K$ for vectors in $W$ with $qA_w v=0$ for every word. Then
$$W/K\simeq V,\qquad [v]\mapsto(w\mapsto qA_w v).$$
The map is onto by generation, has kernel $K$ and intertwines each update. A vector outside $W$ need not give a response in $V$.

Conversely suppose valid physical maps on the **whole** space admit an invariant $W$ containing valid starts and a surjection $\pi:W\to V$ satisfying
$$\pi s_i=p_{i,\epsilon},\qquad \pi A_e=L_e\pi,\qquad q|_W=l\pi.$$
Induct through the word to recover every law. Thus physical realization is exactly such an extension. Positivity restricted to reachable states need not extend to complete positivity. Transposition preserves positive matrices yet acting on half of a maximally entangled pair of qubits yields the swap divided by two, with eigenvalue $-1/2$ on the antisymmetric line. C041 exploits this distinction.

The dimensions give $r\le d$ classically and $r\le d^2$ quantum mechanically. A sufficient classical construction is a list of $d$ unit-mass vectors in $V$ whose convex hull contains the starts and whose cone contains every shifted list element. Choose nonnegative expansion coefficients. Applying $l$ gives the required column sums over outcomes. Necessity of such a list follows when each physical coordinate response lies in $V$, for example when $W$ is the entire space. Silently projecting an arbitrary hidden machine to $V$ can lose this qualification.

## 3. An exact stopping depth even for the existence problem

Assume $r<\infty$. Put $b=\dim\operatorname{span}_i p_{i,\epsilon}$ and $D=d$ or $d^2$ according to the model. With the same time-independent maps at every use, feasibility through depth
$$N=r+D-b$$
is equivalent to feasibility forever at this fixed dimension. If $r>D$ no realization is possible forever and the same test will detect it. A known, possibly nonminimal, linear target representation of dimension $r'$ and initial span $b'$ gives the valid alternative $r'+D-b'$.

**Derivation.** On the direct sum evolve both systems by $L_e\oplus A_e$. Start with pairs $(p_{i,\epsilon},s_i)$, whose span has dimension at least $b$. Let $U_j$ be the span reached through length $j$. The next space is $U_j+\sum_e(L_e\oplus A_e)U_j$. A plateau is invariant. Otherwise dimension increases by at least one until at most $r+D$. So $U_N$ contains every future pair. The discrepancy functional $l\oplus(-q)$ vanishes on $U_N$ exactly when all tests through $N$ agree. It then vanishes forever. The witness chosen for the finite feasibility problem itself works for all time. No exchange of existential quantifiers over different machines is needed.

J004 obtains shorter tests by exploiting its geometry. B007–B011 exploit independent directions already consumed by known equivalences. The formula here gives a uniform safe ceiling. For a rank-three target with starts spanning all three dimensions, a four-level quantum candidate matching through 16 reports matches forever. This does not settle the seven-report four-level problem, nor does it apply when the question concerns a different property, such as hiding one input for seven rounds.

A direct finite formulation uses one variable for each initial state and one matrix for each letter. In the quantum case put
$$J_e=\sum_{ij}|i\rangle\langle j|\otimes A_e(|i\rangle\langle j|).$$
Require $J_e\succeq0$ and $\sum_y\operatorname{Tr}_{out}J_{(a,y)}=I$. A positive decomposition into vector outer products reshaped as matrices gives Kraus operators. Conversely the vectors of the Kraus operators give that decomposition. Evaluate each word by multiplying the same maps and impose $qA_w s_i=H_i(w)$ through $N$. This is finite polynomial feasibility with positivity constraints. It is generally nonconvex because the maps being multiplied are unknown. One separate matrix per word would discard precisely the common-implementation requirement.

## 4. What survives without finite rank

For fixed finite alphabets, starts and $d$, the set of physical parameters is compact. Classical entries lie in $[0,1]$ with closed constraints. Density matrices are positive with trace one. Positive Choi matrices have trace at most $d$ by command normalization, so their entries are bounded, and positivity and the linear constraints are closed. Each fixed word probability is continuous in these parameters. Closed finite-horizon accuracy constraints define nested compact feasible sets. If every finite horizon has a witness of that same dimension with those constraints, a convergent subsequence has a limit satisfying every horizon. This works for arbitrary consistent tables, including prescribed uniform error envelopes, and for fixed closed restrictions on the maps.

An unbounded fresh memory at each horizon destroys the argument. A deterministic single-command process emitting one precisely at square-numbered times is realizable to any finite depth by a finite chain. It has infinitely many distinct deterministic tails, since the gaps grow without bound and no nonzero eventual period is possible. Two distinct tails require orthogonal conditional states by a finite separating test. Indeed a positive effect with values one and zero on two densities has their supports in its one and zero eigenspaces. Hence no fixed quantum dimension suffices.

A tolerance at the exact cutoff cannot generally be reused at arbitrary length. Compare one-state processes with independent Bernoulli reports of parameters $0$ and $\delta$. The total variation at length $n$ is $1-(1-\delta)^n$ by measuring whether a one ever occurred. It can be arbitrarily small at any given positive finite depth and approach one later. The finite exact test used a vanishing linear functional. Smallness on a spanning list does not bound all coefficients needed later.

## 5. A computable obstruction before constructing the lift

Fix starts $i,j$ and a positive scalar $s$. For each protocol $\pi$ pull every terminal report back to effects $E_y$ with $\sum_y E_y=I$. This follows inductively by applying adjoints at each node. The best event on that protocol has value
$$ \sum_y (P_i^\pi(y)-sP_j^\pi(y))_+
 \ \le\ \operatorname{Tr}(\rho_i-s\rho_j)_+. $$
Sum only the positive terms and use $0\le\sum E_y\le I$ on that event. Diagonalizing the state difference proves the upper bound. Saturation by its positive spectral projection is an unrestricted measurement statement. An admitted command tree may have no such projection.

There is an exact recursion for the left side optimized over depth. Set $F_0(p)=(l(p))_+$ on signed residuals and
$$F_{n+1}(p)=\max\{F_0(p),\max_a\sum_y F_n(L_{(a,y)}p)\}.$$
The first choice stops. The others independently optimize each subsequent branch after the common first command. Unnormalized states include branch probabilities, so no division through zero is required. Randomizing a choice cannot improve a linear optimum. Apply the recursion to $p_i-sp_j$. It is finite even for fixed-depth tables with no claimed infinite extension. This connects O060's order of interrogation to B014's comparison curves and to the physical constraints of J001.

Every $F_n(p_i-sp_j)$ vanishes for all $n$ iff all word ratios in that direction are bounded by $s$, interpreted by inequalities at zero. Necessity uses a single word as an event. Sufficiency sums the inequalities at every leaf. If $\rho_i\le s\rho_j$ the physical upper bound vanishes. Conversely word inequalities imply a physical domination certificate only with enough effects to test the positive part or an independent realization theorem. Pairwise feasible models need not share a single choice of states and updates, as the three-start optimization at B015 demonstrates.
