# 03 · Recurrent conflicts and per-update cost

## Theorem 4 · An exponential alternative

For a strongly connected graph under the contract of 01, fold equalities as follows. Start from reflexivity. For each physical letter collect all edges, including the reversals of edges labelled by its specified physical inverse, when there is one. Close under

* equivalent sources imply equivalent targets of two edges with the same label,
* equivalent targets imply equivalent sources of two edges with the same label,
* symmetry and transitivity.

This is ordinary folding of a labelled graph. We use its finite derivations to quantify cost. If every final class has radius at most $e$, the class register suffices. **Otherwise both dimensions are at least exponential in horizon**, even at fixed positive error. They are also at most exponential unless the ordinary finite-word contradiction in 01 applies. Hence, when finite horizons are possible, $\log D_T$ is either bounded or $\Theta(T)$.

Indeed the descended maps on classes are partial injections. Complete them to permutations, completing paired inverses together and leaving unused points fixed for involutions. A missing letter imposes no obligation. Use one center per class and request.

For the converse let $h$ be the largest among shortest directed distances. Fix one root. At depth budget $t\ge h$, choose $\rho_q^t$ of maximum entropy among convex mixtures of all reached states at $q$ by depth $t$. Write $s_t(q)$ for that entropy and $c_t=\max_q s_t(q)$. These are proof mixtures of entire persistent states. A legal path to $q$ transports the earlier maximizing mixture by one common unitary. Consequently $c_t$ is nondecreasing and
$$
 c_{t-h}\le s_t(q)\le c_t\le\log_2 D_T\qquad (t\ge 2h).
$$
The same proof uses diagonal matrices classically. For any actual edge $q\xrightarrow a r$ the states $U_a\rho_q^t U_a^*$ and $\rho_r^t$ and their mean belong to the hull at $r$ by $t+1$. The entropy of the mean minus the mean entropy is the mean relative entropy to the mean. Quantum Pinsker therefore bounds the trace distance of the two states by
$$
 b_t=\sqrt{2\ln 2\,(c_{t+1}-c_{t-h})}.
$$
The same bound holds on a reversed edge by isometry, even if the reversal is not a command. Thus a folding derivation equating two vertices costs at most $L b_t$ in trace distance. Assign cost zero to reflexivity, preserve cost on symmetry, add costs under transitivity, and add two to the premise cost in either edge rule.

Fix a conflicting class $S$, $\delta=r(S)-e>0$, and derivations from one representative to all members of cost at most $L$. The representative's terminal channels give centers within $e+L b_t$ for every required request, even a request absent at the representative. Hence $\delta\le L b_t$. Sum on disjoint entropy intervals of length $h+1$ starting at $h$ to obtain
$$
 \boxed{\log_2 D_T\ \ge\
 \left\lfloor (T-h)/(h+1)\right\rfloor
       \delta^2/(2\ln 2\,L^2)}\qquad (T\ge h).
$$
Costs are explicit but need not be best. Inside any reachable component the same proof works after a fixed entrance word. One may add terminal tests consisting of any chosen legal suffix and request, reserving the maximum suffix length at the end. Each such test has its own fixed composed channel. This gives an exponential obstruction also on reducible graphs. It is not asserted to classify every reducible graph.

## Theorem 5 · Exact exponent with overlapping outputs

On vertices $0,1$ let reset letters $x=0,1$ each take **both** vertices to $x$. Optionally include a third letter legal only at 0 that keeps 0. The common stop response is a binary symmetric channel of crossover $p\in[0,1/2]$ applied to the current vertex. Let $v=\min(p+e,1/2)$. Then
$$
 \lim_{T\to\infty}\frac{\log_2 D_C(T,e)}{T}
 =\lim_{T\to\infty}\frac{\log_2 D_Q(T,e)}{T}=1-h_2(v).
$$
This includes **exact** simulation of a noisy terminal law at $e=0$. The optional legal hold costs nothing. No hold is needed to make the converse work.

Take independent fair reset letters only. At each step entropy of average memory increases by the Holevo information about the current letter, since the two conditional states are reversible images of the same prior average. The shared stop test guesses this fair letter with mean error at most $p+e$. Data processing and binary Fano give at least $1-h_2(v)$ bits per step (use zero for $v=1/2$). Telescope. The constant fair output works for $v=1/2$. At $v=0$ keep the whole word. A finite root field and a counted clock have sublinear log cost.

### Exact upper construction by recycling a uniform syndrome

Fix $0<v<1/2$ and $0<u<w<v$. With $k=\lfloor n h_2(u)\rfloor$ choose a binary $k$ by $n$ matrix $H$ of full row rank and representatives $l(s)$, $Hl(s)=s$, with uniform mean weight at most $nv$. To prove existence, hash the $M$ nonzero vectors of weight at most $nw$ with an independent fair matrix. For a fixed syndrome, the hit indicators are pairwise independent since distinct nonzero binary vectors are independent in pairs. Chebyshev gives miss probability at most $2^k/M=o(1)$ by the binomial estimate. Some matrix misses a fraction $o(1)$ of syndromes, hence has full row rank for large $n$. Even using weight $n$ as a bound on the missing leaders gives the estimate.

Prepare one uniform $k$-bit seed $s$ and an independent uniform cyclic coordinate shift $R$ among $n$ shifts. The tape begins each block as $R l(s)$, formed injectively from the seed and $n-k$ blank bits (extend to a permutation for each shift). XOR each arriving reset bit into its successive position. At any stop the current position has crossover
$$
 t=\frac1{n2^k}\sum_s |l(s)|\le v
$$
for **each fixed input prefix**. Flip additionally at the terminal channel with probability $(v-t)/(1-2t)$, giving exactly $v$. This prediction has distance $v-p$ from the requested law. At a zero-reset stop use the prepared root. Holds use the identity.

After the last position has remained available for its stop, fold the following into the next reset. Undo the shift and apply any invertible linear coordinate change with first $k$ rows $H$. The first $k$ output bits are
$$
 s'=s\oplus H R^{-1}x^n .
$$
Keep all remaining $n-k$ coordinates permanently. For each fixed block of inputs the new seed is uniform conditional on the shift. This inducts across all blocks, even though the seed and shift can now be correlated with saved coordinates. No new randomness or dependence on the saved coordinates is used. This is exactly where the terminal-only contract matters.

A clock counts resets up to $T$, with fresh blank space preallocated in the counted memory. At each layer the specified transition for a fixed letter is injective, and different source layers have distinct target layers. Extend each letter to one permutation. The log dimension is at most
$$
 \lceil T/n\rceil(n-k)+k+O(\log n+\log(T+1)+1).
$$
Let $T$ grow, then $n$ grow, then $u$ increase to $v$. The diagonal quantum implementation matches the same converse. For $n=7,k=3$ take all seven nonzero columns and leaders of weights zero and one. This gives crossover exactly $1/8$ with four retained bits per block. This finite code illustrates the construction and does not attain the asymptotic infimum.

### The same transport threshold can mean four different growth orders

Use the two symmetric binary laws as $A,B$ in 02 or as the responses in this reset graph. Both tests have critical radius $1/2-p$, even with mixed preparation. At exact error for $0<p<1/2$, one graph needs order $T$ classical states or $\sqrt T$ quantum dimensions, the other $2^{T(1-h_2(p))+o(T)}$ in both. At positive error below threshold the first needs the two polylogarithmic dimensions of Theorem 3 while the second still has positive exponent. Even on the reset graph, varying $p$ below threshold keeps exactly the same feasible profiles and Farkas obstruction at a given $e$, while the exponent varies continuously. Thus neither the support of the profile LP nor its infeasibility ray alone prices the lost information.

### Noncommuting reset outputs

For two target states $\sigma_0,\sigma_1$ and any fixed $e>0$, the **quantum** reset exponent is exactly
$$
 \min_{D(\rho_i,\sigma_i)\le e}\ \max_{0\le p\le1}
 \chi((p,1-p),(\rho_0,\rho_1)).
$$
For the lower bound run the entropy argument for each independent letter prior. The decoded pair at each time lies inside the balls. Exchange minimum and maximum by convexity of Holevo information in a channel and concavity in the prior. For sufficiency move a minimizer slightly toward the targets, creating strict slack, and apply the [closed command code](../capacity/Commands.md) for vanishing error to this new pair. Take the movement to zero by continuity. The extra hold again costs nothing. At zero error this step would fail, as witnessed by distinct nonorthogonal pure targets with exact quantum size $2^T$ after $T$ resets (one fixed root with matching blank response). For these, a decoder dilation takes the two images of the previous span into independent output lines tensored with the environment, so the span doubles each time. Writing into successive blank slots attains it.

In particular for Bloch vectors $(1/5,0,\pm4/5)$ the **reset** formula is the minimum of
$$
 h_2((1+x)/2)-h_2((1+\sqrt{x^2+z^2})/2)
$$
over $x^2+z^2\le1$, $(x-1/5)^2+(z-4/5)^2\le4e^2$. Average under conjugation by $X$ with label exchange and under complex conjugation by convexity, then use the fair prior by symmetry. This is not the two-vertex hidden-predecessor cost. Here the output depends on the letter alone.

## Contract tests and cross-reading

* **Promise or observable refusal.** On the reset graph with the optional partial hold, erase the binary stop test. The unannounced availability of the hold needs just one state. A terminal query reporting its availability reinstates Theorem 5 with $p=0$, or with the stated noise if an explicitly noisy report is required. An actually attempted command returning a result and continuing must also specify the conditioned successor. Completing a permutation never grants that attempt.
* **One stop or many releases.** A fair coin at one arbitrary stop costs one state. Releasing a fresh independent fair bit at every step in a deterministic-emission model with only preparation randomness requires at least $(1-e)2^T$ seeds even for one fixed word, by the support of the transcript at TV tolerance $e$. Cycling a uniform $T$-bit tape suffices exactly for that horizon. This does not price an external random source or a quantum measurement instrument.
* **Current work of the other sessions.** At [observation 43](../pins/43.tsv), hidden-return ce2c2ec7, `new/hidden-return/04/COMPLETION.md`, charges the preparation seed, releases pre-action emissions and tests adaptive cylinder laws. Its survivor tuples are needed for that conditioning. Blueprint 7ddec84a, `new/blueprint-cyclic/{GROWTH,PRODUCT,REPORT-03}.md`, charges labelled slots with an external undo receipt and known letters, and analyzes policy growth through critical components. The entropy branch f02f6327, `signed/Lifts.md`, counts signed parser slots. Here no receipt leaves the memory. No history or unused sign enters the decoder. The proof above uses mixtures for inequalities and recycles a correlated seed only because there is no intervening observation. It does not reproduce a deterministic packing or outcome-language theorem.
