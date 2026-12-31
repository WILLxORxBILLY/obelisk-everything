# 02 · The joint price and the correct quotient

**Theorem 20.1.** Take §01, or replace the active inputs by a finite set of $N$ distinguishable final values, the calibration by a permutation $D$, the public label by any equivariant $f$, and the valid paid block by any deterministic map $L(x)$. Require a common program, no random seed, and the exact validity, name and payload duties of §01. Classical states are points, with randomization allowed only at terminal decision. Quantum preparation is a pure isometry for each load, with exact phase-sensitive calibration. No entanglement resource is supplied to the decoder. Let $g(x)$ be the payoff variable, for instance the sign or the full answer signature.

At the offline interrupt, consider **every** finite decision problem with payoffs in $[0,1]$ depending only on $g$ and the action. For each payoff table choose one rule before the input is known. Compare on each input with the maximum payoff attainable knowing $g$. Use worst expected regret over inputs, payloads and words, and worst table. The minimal bound is exactly the minimax error of guessing $g$. The identity guessing game gives the lower bound. For the upper bound, guess and use an optimal action for that guess, losing at most one only on a mistake. This uses the same guess procedure for all tables. Deterministic terminal choices eliminate the benefit of splitting ties randomly.

Let $d$ be the minimum following **single-cut** cost at error $e$, in units without payload. Set $M=2^n(h+1)$. The exact least closed dimension is
$$
 \boxed{\quad b\,[N+(M-1)d]\quad} .
$$
The same dimension is sufficient throughout, including the compulsory FINISH step. A side-informed decoder which could still see the valid paid block at its output would instead need $bMd$ at the retained cut. The difference $b(N-d)$ is a consequence of closing that interface. Counting $M$ copies of the final width would overcharge all the invalid alternatives. If all names must also be recorded, use $b[286+8(64+(M-1)d)]$ with identical active designs. Having a free name register would change this sum.

### Single-cut minimizations

**Classical.** Minimize the number of classes of an equivalence relation on $x$, subject to

1. equal $f$ inside each class and $x\sim y$ iff $Dx\sim Dy$,
2. no distinct pair in one class with $L(x)=L(y)$,
3. at most $1/(1-e)$ different values of $g$ per class for $e<1$.

The last test follows by summing required guessing probabilities and is attained by uniform guessing. With deterministic decisions only one value is allowed below error one. All constraints apply simultaneously. An individual possible merger need not be part of a minimum partition.

**Quantum.** Minimize $\operatorname{rank} K$ over complex Hermitian matrices on the input set satisfying
$$
 K\succeq0,\quad K_{xx}=1,\quad K_{Dx,Dy}=K_{xy},\quad
 K_{xy}=0\ \ (x\ne y,\ f(x)\ne f(y)\ \text{or}\ L(x)=L(y)).
$$
Here the distinctness condition applies to both conflicts. Require positive pieces $K^a$ summing to $K$ with $K^{g(x)}_{xx}\ge1-e$. Factor $K$ into vectors. The equalities give a unitary for $D$ by preserving all linear relations and norms. Since each piece is dominated by $K$ it vanishes on the null space of $K$ and descends to a measurement on that span. Conversely the matrix elements of any guessing measurement supply the pieces. A fixed reply class is an orthonormal list, so one reversible gate can send that list to the appropriate distinct successful outputs. These tests, including a rank cap by minors or factorization, give a terminating real algebraic decision for algebraic tolerances. They also specify the answer at every panel length, even in instances without a compact formula. For a finite menu of installed panels minimize over their actual allowed maps and charge their actual lengths. Adaptive policy requires its available transcript and sharp requests. One cannot replace it by an arbitrary free partition.

### Why a protected payload really multiplies here

On the empty contribution word the offline interrupt has a single exact payload recovery on all encoded isometries $V_x$. Purify that recovery. For a pure payload its recovered component is pure, so the environment factors off. Applying the equality on superpositions of basis vectors forces the environment vector to be independent of the payload. Thus
$$
                          V_x^*V_y=K_{xy}I_b .
$$
Consequently the input span is isometric to the Gram vectors tensored with the payload. Restrict any offline measurement to a fixed payload vector for the necessary scalar test. Conversely use the scalar test tensored with identity. This proof uses a **single interrupt with payload return before fresh replies**. Recovery only after seeing a side letter would not imply the same factorization. For classical input restrict to each fixed payload separately and use the disjointness forced by return. The argument allows an unknown quantum input entangled with an inaccessible reference. The ancilla starts blank. It does not provide a free ensemble index.

### The monitor forces every copy in the formula

Take the canonical word listing subset $A$ once and pad it with $n+i-|A|$ bad letters for $0\le i\le h$. There are $M$ words. Their entire input spans, for all active $x$, are pairwise disjoint or orthogonal. To compare $(A,i),(B,j)$ order them by decreasing padding, cancel the common bad suffix by injectivity or unitarity, then append the complement of $B$ to both stripped words. The second is valid. The first has length $n+i-j\le n+h$, valid only if no bad letter remains and $A=B$, hence $i=j$. These new words are legal for every input. The exact offline verdict forces orthogonality backwards over the common continuation and forwards over the stripped suffix. This is the two-way argument of Integration 18 with the Papers 07 witness set. It uses no available undo command. Full rectangular support of the word language with the inputs matters here.

Exactly one witness is valid. The other $M-1$ spans survive the **same** invalid FINISH letter. On the valid witness exact answers after FINISH force $Nb$ dimensions, orthogonal to every rejected output. This proves the displayed lower bound. If invalid words were allowed to request different replies for free the common-letter step would fail.

For attainment keep the good-letter parity vector and increment a residue mod $h+1$ on every event, including bad. Accept just all ones with residue $n$. Odd coverage requires at least $n$ events. At this residue no larger length fits. Each transition permutes the $M$ banks. Put one copy of the optimal encoding in each bank. Enlarge the unique accepting bank to size $N$ per payload, leaving the extra directions idle during monitoring. The bad finish acts by identity. For each valid delivered block send its orthonormal list in the accepting bank to the corresponding $x$ axes, completing that partial injection or isometry arbitrarily there, within each public sector. Use identity on the payload. Controls for reissue act by the declared permutation or unitary on live banks and extend on unused directions. This construction accounts for time without a supplied step counter. It works even at $h=0$. Require the actual letter tape separately if chronological undo is demanded.

### Failure of the ordinary quotient

Already with one total letter and two distinct answer states, the transition $0\mapsto0,\ 1\mapsto0$ has indistinguishable children if only their subsequent answers matter. A reversible realization cannot merge them. One state alone cannot witness this failure. If the states are themselves supplied as distinct parents the common suffix must be cancelled even when there is no legal inverse. The contribution language supplies an internal instance. All its padded failed witnesses have the same dead forward decision after a bad letter, yet are mutually orthogonal. Pairwise compatibility also fails transitivity on three values with paid replies $0,1,0$ and full naming. Either neighbour pair may merge at a static cut, both together cannot.

In a deterministic partial presentation the general point test is simultaneous equivalence on attained nodes, respecting common sharp labels and propagating equality **both ways** along each jointly present same-letter edge. A feasible class map defines partial injections and conversely. Complete each separately to a permutation. The Hilbert replacement is equality of the corresponding Gram entries with common sharp orthogonality and compatible effects. Equal Gram data give well-defined partial isometries and unitary extensions. Add the prescribed payload returns, preparation and any tests on the *whole* public fibres. This is an optimization over feasible identifications, not necessarily a largest congruence. A balanced parent can have unbalanced children. Thus forcing a refinement after public disclosure can destroy the information constraint even when it repairs the response. On the present experiment the two finite minimizations plus the monitor extension resolve all these obligations together.
