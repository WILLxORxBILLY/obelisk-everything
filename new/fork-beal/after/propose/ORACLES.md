# How the least exclusion parameter changes with oracle access

[Report 08](REPORT.md) · [Shielding](SHIELD.md) · [Joint list construction](../exclusion/PROMISES.md) · [Earlier table model](../exclusion/ROUNDS.md)

This is a conditional theorem about **full oracle circuits**. All gates and wiring are disclosed. Both the circuit and the proposed deterministic solver can query the same oracle, and the solver can inspect the entire circuit. No unconditional separating oracle is constructed here. The arguments below are written proofs.

## 1. Exact multiplication

Write $d(A)$ for the least $t\ge1$ with $D_t^A$, or infinity if none exists. The oracle gates in this notation have explicit query wires. The task is to exclude a colour on the dense single-colour promise with $t+1$ colours. Let $S(A)$ mean that a polynomial-time deterministic machine with access to $A$ finds an enabled seed of **every** disclosed $A$-circuit enabled on at least half the seeds. There is no correctness requirement on sparser circuits.

Suppose $d(A)=t<\infty$ and $S(A)$ fails. For each fixed integer $q\ge2$ there exists an oracle $B$ containing a tagged copy of $A$ such that

$$
                         d(B)=qt.
$$

When $t>1$ the search premise follows from the minimum, since finding a seed would read the true colour. For $t=1$ the failure of search is a substantive additional hypothesis. The parameter being multiplied is the list bound, so the first alphabet admitting deterministic exclusion over $B$ has **$qt+1$** colours.

### 1.1 Representation

Use $[a]=\{0,\ldots,a-1\}$. Keep the explicit circuit convention of [Report 05 §3.2](../exclusion/PROMISES.md#32-uniform-circuits-and-serialization), extending the gate format by a two-bit type in place of one, a gamma header for the number of oracle gates plus one, and gamma length $g(v+1)$ followed by $v$ explicit references for an oracle gate of arity $v$. Include all gates in the index width. In particular both query length and seed length are bounded by the description length. A gated oracle query costs at least its arity in written bits. Any polynomially interconvertible such format suffices.

At a sparse sequence of active lengths $n_i$, publish one legal $t$-colour $A$-circuit $X_i$ of exact bit length $n_i$. For $t=1$ use the enable circuit alone with a constant implicit colour 0. Give the stage a private index $h_i\in[q]$. Use these binary tags for $B$.

| Query | Returned bit |
|---|---|
| $00x$ | $A(x)$ |
| $01\,1^n0$ | Is $n$ active? |
| $10\,1^n0\,1^j0$ | Bit $j$ of the active description, indexed from zero |
| $11\,1^n0\,r\,1^j0$ | Bit $j$ of the mark at seed $r$ |

Use the published seed width to parse the mark field. At an enabled seed of $X_i$ of colour $a$, the mark is a 1 followed by the fixed-width binary code of $th_i+a$ in $\lceil\log_2(qt)\rceil$ bits. Otherwise it is all zeros. Inactive, out-of-range and malformed requests in the last three rows yield zero. In particular, every private-index-dependent reply costs a query longer than $n$. The binary marks contain no recursive calls to $B$.

### 1.2 Upper bound with arbitrary syntax

Choose $n_{i+1}>2^{n_i}$. Given a $B$-circuit of length $H$, scan the activity and description fields through $H$. The scan uses at most $H+H(H+1)/2$ oracle queries of length at most $2H+4$. At active $n\le\log_2 H$, evaluate the published circuit on all at most $2^n\le H$ seeds to find a live mark and read its private index. At most **one** other active length can affect this circuit. If it exists, try each of the $q$ possible indices.

For each trial compile the original circuit into an $A$-circuit. Decode each query and use the scanned constants, the trial index, and copies of the published $A$-circuits on the requested seed wires to evaluate marks. For query widths at least two, the $00$ case is a direct $A$ query on the suffix. Shorter strings return zero. Even if query strings depend on previous replies, in the true trial induction through the gate order reproduces the entire computation. A crude polynomial implementation tests every possible length and bit position through $H$ per gate, with a circuit copy of length at most $H$ per case. This takes $O(H^4)$ gates including equality tests and multiplexers for fixed $q,t$, with $O(H^5\log(H+2))$ bits allowing arity $H$ throughout. The preprocessing is charged.

Apply the $D_t^A$ joint list algorithm to each trial. The [tuple proof](../exclusion/PROMISES.md#31-a-list-form-of-promise-derandomization) carries oracle gates through unchanged. It gives at most $t$ words per trial, also on malformed replies after normalization and truncation. The correct trial contains the true word on a legal original input. Other trials may be illegal. Their arbitrary replies cannot enlarge the union beyond $qt$. Return a missing colour from $[qt+1]$. This proves $D_{qt}^B$ and works for polynomial-width promised words as well.

### 1.3 Lower bound by choice of the private index

Enumerate all deterministic clocked oracle machines for excluding from $[qt]$, normalizing replies into the alphabet. At stage $i$ confront machine $M_i$ with a circuit reading the mark at a candidate length $n$ and returning its colour when enabled. The circuit uses $1+\lceil\log_2(qt)\rceil$ mark gates, fixed unary length fields, and the seed wires of the public candidate $X$. Its description length is polynomial in $n$. The machine may also read every bit of $X$ and query $A$ directly.

With all earlier stages fixed, simulate this run in polynomial time with $A$ on input $X$. Publish $X$ as active, keep all later stages absent and provisionally reply zero to every current mark query. Check each well-formed in-range mark probe by evaluating $X$ on its seed. Count a hit whenever that seed is enabled, even if the particular bit requested would be zero. The earlier finite data can be hardcoded in this one simulation.

For $t>1$, on a hit, use the observed $a$ to exclude a different colour in $[t]$. With no hit, take the simulated output $th'+a'$ and exclude $a'$ in $[t]$. This is a deterministic polynomial-time candidate for $D_{t-1}^A$. It must fail on arbitrarily long legal inputs. Otherwise a finite correction using exhaustive seed search at the exceptional lengths would contradict minimality. On each failure there was **no hit** and $a'=a$. For $t=1$, the analogous candidate returns the first hit as a seed, or a failure flag on no hit. Failure of $S(A)$ gives arbitrarily long legal no-hit inputs, where $a'=a=0$ automatically.

Choose such an $X$ at a length beyond the spacing requirement and every query length of earlier diagonal runs. Set $h_i=h'$. Every actual reply on the recorded path agrees with the simulation. The live source colour is exactly the machine's proposed exclusion. The next stage will again start beyond every query of this finite run. Thus $D_{qt-1}^B$ fails. The [surjection direction](../exclusion/ROUNDS.md#11-direction-and-access) rules out every smaller parameter. This existence construction needs no efficient procedure for choosing the active lengths.

## 2. Arbitrarily slow growth

For a nondecreasing unbounded integer $q(n)\ge2$, polynomially bounded and computable in polynomial time on unary $n$, the same premises yield a single oracle where **every fixed exclusion bound fails**, yet a deterministic list of size at most $tq(H)$ suffices on each legal single-word circuit of length $H$.

Use the same public layout, now with a dense enable circuit and a mark encoding one private colour from $[q(n)]$ on its successful seeds. Enumerate all fixed alphabets $[m+1]$ and clocked machines. At each stage take $n$ sufficiently large that $q(n)\ge m+1$. Map the mark payload onto $[m+1]$ by fixing those first $m+1$ values and mapping extras to zero. A no-hit simulation exists at arbitrarily large lengths by failure of $S(A)$. Choose the machine's answer as the private colour. The upper bound tries at most $q(H)$ possibilities in polynomial time. For separate circuits one can compile under the same guesses for all of them and apply the joint-list algorithm once per guess, taking $H$ as their total framed length. The ordinary circuit encoding charges every reference. This is a statement about oracle list bounds, without a claim about an Obelisk cap on ordinary CNFs.

## 3. What a relativizing proof would buy

[Fortnow, *ZPP and Promise-ZPP*, Conjecture 1.1 and Definition 1.5, SIGACT News 55(4), pp. 33–34](https://salil.seas.harvard.edu/sites/g/files/omnuum4266/files/2025-01/ACM%20SIGACT%202024.pdf#page=2) asks whether putting Promise-ZPP in P puts Promise-BPP in P. He records there that Promise-RP in P implies Promise-BPP in P.

For any **one** fixed $m>1$, a proof of $D_m^B\Rightarrow D_1^B$ valid for all $B$ would give $D_1^A\Rightarrow S(A)$ for all $A$. Otherwise §1 with $t=1,q=m$ contradicts that proof. In particular a proof giving the frequent low-degree proposal uniformly relative to every oracle would have this consequence if its evaluator and sound verifier can be run with the same oracle. [Report 07 §4.3](../replace/SLICE.md#43-rare-outputs-may-fill-the-entire-cube) enumerates test tapes independently of the oracle and verifies the proposals with those programs. The same holds for [partial proposals](SPAN.md) by preserving oracle gates in the batch circuits and their recodings.

Even at $A=\varnothing$ this would resolve Fortnow's implication. $D_1$ decides the indexed binary sampler and captures Promise-ZPP by uniform circuit simulation. Dense search decides Promise-RP by checking the returned seed, since in a no instance there is no accepting seed. Apply the cited Promise-RP implication in the ordinary setting. No oracle separation or resolution of the conjecture is assumed.

In the other direction, putting Promise-BPP in deterministic polynomial time with $A$ gives $S(A)$ directly. For $l>0$ seed bits, use a grid of step $1/(16l)$ and threshold tests with this same additive tolerance. Estimate acceptance probability by averaging $O(l^2)$ independent runs for each test, using Chebyshev's inequality to bound the error probability by $1/3$ outside the tolerance. The largest accepted grid point, including zero by convention, approximates each conditional density within two steps even if replies near the threshold are arbitrary. Choosing the apparently heavier child at each step loses at most four steps per level. From density at least half, the final density is at least one quarter, hence one. Check the empty seed directly when $l=0$.

## 4. How far the converse goes

Suppose $d(B)=k>1$ is finite. There exists a total binary language $G$ solving the universal dense binary **$B$-circuit** decision promise such that even with $B\oplus G$ no deterministic polynomial machine finds seeds for all dense $B$-circuits.

To prove this, start with any finite partial assignment to $G$ consistent with the promise. If one clocked machine succeeded for every total extension and every dense input, hardcode those finitely many answers. On the remaining queries [shield the binary answers](SHIELD.md) using $D_k^B$ and a legal $k$-colour source. Repeated identical queries are cached. If the guessed colour holds and no reserved reply occurs, the simulated answers agree with some total extension. A reserved reply immediately excludes its associated colour. Without such a reply, a verified seed reveals the actual colour, while failure of the final seed check excludes the guess. Malformed queries outside the fixed prefix get a cached default. This would yield $D_{k-1}^B$, a contradiction. Hence choose a defeating input and extension for the next machine and fix the finitely many answers it actually used. Repeat through all clocks and fill remaining values consistently.

The resulting $G$ solves the first level. A circuit with gates querying $G$ can itself be a new legal sampler, even if the queries it makes are outside the first promise. The construction gives no solver for every such circuit. In particular, blanking on child failure can erase all parent runs if a child always blanks. Defaulting after finitely many failures can introduce a wrong answer with positive probability on a legal child. Both problems concern the exact zero-error promise.

**Conditional full converse.** If instead the universal binary $B$-promise has a total extension $G$ in $\mathrm{ZPP}^B$, put $A=B\oplus G$. A dense $B$-search algorithm with $A$ would again yield $D_{k-1}^B$ by shielding, since each $G$ question has a legal sampler on every string. Yet $D_1^A$ holds. In an $A$-circuit with $u$ calls to $G$, simulate each by $\lceil\log_2(4(u+1))\rceil$ independent trials of its total zero-error sampler, blanking the run on exhaustion. The union bound preserves at least three quarters of the runs conditional on each fixed original seed, without changing any successful output. Two independent whole attempts raise success from at least $3/8$ to above half. The resulting binary $B$-circuit can be decided with $G$. Tagged variable queries to the two oracles use the corresponding branch, with unused results ignored. Thus this additional premise would give $D_1^A$ with failed dense search, and therefore a relativized counterexample to Fortnow's implication. Total extension is an extra assumption. It has not been derived from a finite list bound.
