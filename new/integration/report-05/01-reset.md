# 01 · Exact terminal responses from fresh blocks

## Theorem 1 · The faithful reset problem

For a finite alphabet of density matrices $\rho_x$ faithful on one common finite support, let $D_T$ be the minimum Hilbert dimension of a closed device giving **exactly** $\rho_x$ whenever stopped after a word ending in $x$, through horizon $T$. Each update is one fixed unitary per letter. Count every internal clock, seed, blank and record. Only a terminal decoder is used and no history is supplied to it. Then
$$
 \boxed{\lim_{T\to\infty}\frac{\log_2 D_T}{T}=
 C(\rho)=\max_p\left[S\left(\sum_x p_x\rho_x\right)-\sum_x p_x S(\rho_x)\right].}
$$
No commutation is required. Pure preparation suffices. A separate initial answer and optional partial identity holds preserving the last answer cost no exponent if all reset words remain legal.

**Lower bound.** For independent inputs of law $p$ the increase in entropy of the average memory is its Holevo information about the new command, because all conditional states are unitary images of the previous mean. Data processing and summation give $\log_2 D_T\ge S(M_0)+TC(\rho)$ at a maximizing prior.

**Upper bound.** Use the [audited approximate command code](../capacity/Commands.md) of length $m$, with dimension $d_m=2^{m(C+o(1))}$, pure preparation and uniform worst prefix error $\delta_m\to0$. Denote its actual output after local word $w$ by $\omega_w$. Give each of $B$ successive blocks its own fresh register. The nonselected blocks below all use exactly this code. Leave each finished register intact. No prefix of an earlier block affects the output of the current code.

Prepare an internal uniform branch $k\in\{1,\ldots,B\}$. Only block $k$ of branch $k$ replaces the code by an explicit tape of its own at most $m$ commands. At a stop in this block its terminal channel prepares
$$
 \theta_w=B\rho_x-(B-1)\omega_w,\qquad x=\mathrm{last}(w).
$$
This is a density matrix when $(B-1)\delta_m\le\mu=\min_x\lambda_{\min}(\rho_x)>0$. Indeed a traceless Hermitian difference has operator norm at most half its trace norm. The state is tabulated on a finite **internal** tape, not extrapolated by a nonpositive channel acting on the output of the approximate code. All other branches return $\omega_w$. Their mixture is exactly $\rho_x$ at every stop. There is no conditioning on the branch by a controller.

A coherent superposition of the branches and a decoder ignoring off-diagonal blocks suffice. Clock layers, tapes written on blank coordinates and the prescribed transitions of the codes are isometries on their used inputs for each fixed letter, extending to one unitary per letter. A single terminal map uses the internal clock and branch, including a rule for any unused sectors. A stop on a boundary sees the block just completed. The dimension is at most
$$
 \operatorname{poly}(Bm)\,B\, d_m^{B-1} (1+|\mathcal X|)^m .
$$
For each fixed $B$ and all sufficiently large $T$, take $m=\lceil T/B\rceil$. Padding the design never requires padding the actual input. Divide by $T$ after taking logarithms, then let $B\to\infty$. This gives a limsup bound for **all** horizons and proves the theorem. It avoids a uniform rate-of-convergence assumption on $\delta_m$. An incoherent branch index costs $\log_2 B$ bits of seed entropy. The coherent implementation has initial entropy zero. Either pays for the physical dimension.

The independently derived [operator construction](01b-operator.md) obtains the same result by correcting each possible earlier rejected component with an additional short tape. The fresh-block proof needs much less machinery.

**Discontinuity located.** For positive tolerance minimize $C$ over the corresponding output balls as before. For a faithful family, move any minimizing pair or tuple slightly toward the original targets for faithfulness and apply the exact theorem (project to the common support by a fixing channel first). Continuity gives agreement at zero, with the lower bound from the [minimax argument](../report-04/03-entropy.md). Thus the quantum formula and strict advantage of [Report 04 §08](../report-04/08-noncommuting.md) extend to **zero** for its faithful noncommuting qubits. Distinct nonorthogonal pure qubits still require exact rate one bit by the support-span proof. A small fixed admixture of full-rank noise can move that exact rate close to the strictly smaller pure-state Holevo capacity. Full support on the common space is a sufficient condition, not a claimed necessary condition.

## Theorem 2 · Readable control, hidden incoming edge

Use a finite reachable directed graph of deterministic partial commands. At each nonempty legal stop require the current vertex exactly and the specified terminal experiment of the last edge. For each destination and request, conditional states are faithful on one common support. Delete that restriction only on the separately readable vertex flag. Requests can be joint. The predecessor and command history remain hidden. Missing requests are promises. No inverse equation is imposed between commands. For each cyclic strongly connected component $C$ keep only its internal edges and use the [hidden-predecessor operator](../capacity/HiddenQuantum.md)
$$
 F_j(h)=\inf_{\tau}\max_{\pi\in\Delta(E_j)}
 \left[\chi(\pi,\tau)+\sum_{(i,a)\in E_j}\pi_{i,a}h_i\right].
$$
Here $E_j$ denotes the internal incoming edges. A single channel per named request on the common local register must give the exact requested state for every edge requiring it. Two origins at the same letter and destination have orthogonal supports. No other orthogonality is assumed. Take the infimum over all finite dimensions, without bounding them. Write $\lambda_C$ for the additive eigenvalue. Give an acyclic singleton value zero.

**The exact log dimension rate equals $\max_C\lambda_C$.** It is also the vanishing-error rate. This is a maximum over components even when a command from one component and an internal command have a common destination and the same label. Such entries may raise polynomial costs. They cannot occur unboundedly often along a single legal path.

**Lower bound.** Enter a component by a fixed word and restrict to its internal commands. The entropy-center argument of [HiddenQuantum](../capacity/HiddenQuantum.md) gives the lower bound directly at exact error. For vanishing error the undo-and-project argument there gives exact orthogonality and vanishing response error. For the faithful conditional requests, append a disjoint edge-labelled correction summand of weight $p=O(\epsilon)$ when the residual error is $\epsilon$. In this summand output $(\sigma-(1-p)\omega)/p$ on each demanded question with actual approximate response $\omega$ and target $\sigma$. First project to the common support by a channel fixing the targets. A uniform eigenvalue floor ensures positivity. The uniform increase of Holevo information under this input-independent choice of summand is at most $p\log_2|E_j|$. Thus the limiting operator has the exact-constraint value. These arguments need the **actual** readable vertex to undo the preceding step inside the proof.

### A block with a perfectly readable exit

We give the implementation detail that is essential for concatenation. The old approximate theorem alone, with a slightly wrong vertex, would not justify using that vertex at the next block. Fix a cyclic component, an eigenvector $h$, and finite witnesses with tilted relative entropy inequalities
$$
 D(\tau_{i,a}\Vert Q_j)+h_i-h_j\le\lambda_C+\zeta .
$$
Here $\zeta>0$ is arbitrary and $Q_j$ is the optimizing tilted average on joint support. The finite support and centered inequalities follow by differentiation as in HiddenQuantum. The rank writes and independent plan averaging of that proof are used **inside** an $m$-step block with an explicit overflow rule.

At time $t$ permit live ranks up to
$$
 N_t=\left\lceil 2^{t(\lambda_C+2\zeta)+3m^{2/3}}\right\rceil .
$$
Start at rank one. Use block shifts of length $m^2$ with independent signs, the sorted split for the entering eigenvalue law and the coherent merge in the destination center basis. Each letter takes all enabled columns isometrically to their exact destination sectors because the local eigenvectors at a common incoming letter are orthogonal. For live columns at $t-1$ every output rank fits within $C_1(N_{t-1}+m^2)$ by the bounded positive eigenvalue ratios, for a witness-dependent constant $C_1$. Use **all** these ranks. Above $N_t$ retain the overflow in a new orthogonal summand labelled by birth time and current vertex. Never return it to the live calculation. The current vertex here and on every subsequent update is still required exactly.

To continue an overflow born at $t$, use a vertex-only reversible register. For each letter's internal fibre into $j$,
$$
 \sum_{i:f_a(i)=j}2^{h_i}\le2^{\lambda_C+h_j}
$$
by taking priors on those mutually orthogonal states in the eigenvalue equation. Therefore allocate at age $s$ in vertex $j$ a width
$\lceil A\, 2^{s(\lambda_C+\zeta)+h_j}\rceil$
with $A=O_\zeta(N_{t-1}+m^2+1)$ large enough for all initial widths and for the slack factor $2^\zeta$ to absorb at most $|C|$ rounding units on every incoming sum. Match columns per letter. This uses at most $2^{m(\lambda_C+2\zeta)+O_\zeta(m^{2/3}+\log m)}$ total dimension including all birth times, layers and fixed vertices. Answer arbitrary conditional states in overflow, retaining the correct vertex. Coherences between the live and overflow summands never have to be discarded in an update.

For precision about the error estimate, averaging the independent signs makes the propagating rank diagonal. A uniform cyclic shift on each interval of length $m^2$ gives the intended eigenindex probabilities within $O(m^{-2})$ conditional on any incoming rank by the sorted count bounds. Thus the latest full coherent signal has that accuracy in the averaged unbounded design. For propagation only, the scalar process has
$k_t\le B_t k_{t-1}+C_2m^2$ with bounded log multiplier $\log_2 B_t$ of conditional mean at most $\lambda_C+\zeta+h_j-h_i+O(m^{-2})$. This uses squared overlaps with the center eigenbasis. On all subintervals simultaneously, bounded-difference martingale concentration and a union bound give sums at most the interval length times $\lambda_C+\zeta$ plus $\operatorname{osc}(h)+m^{2/3}+O(1/m)$ with probability $1-o(1)$ for each fixed word. Unroll the affine recursion to bound $k_t$ by the largest such product times $1+C_2m^3$. This is below $N_t$ for large $m$. Coupling until first overflow bounds the average error, counting a crossing at the stopping step itself by the gentle measurement bound if the terminal channel removes cross terms there. Equivalently take the stop on the entire current write **before** splitting off newly overflowing ranks, and use the probability of earlier overflow. A uniform list of $m^4$ complete plans suffices by entrywise Hoeffding and a union bound over all words, start vertices and requests. Every plan is correct on the vertex for **every** enabled column. No bound on the local witness dimension needs to be uniform in $\zeta$.

### Stitching and reducible interfaces

At a block boundary keep the completed block register, and start the next fresh one controlled on its exact vertex sector. For a fixed word this sector is certain, so the next block's reduced response is exactly its standalone response for that entrance vertex. Only on the selected branch of Theorem 1 store the entrance vertex and the commands in its selected block, updating the current vertex by a reversible word log. At a requested stop that record determines the appropriate conditional state and the **actual** approximate output of the standalone block. Apply the correction formula to the conditional state on its common support, returning the vertex flag separately. Each block has uniform vanishing error before correction. Fixed $B$, then $B\to\infty$, then $\zeta\downarrow0$ gives the exact rate for internal paths. The initial state can be pure. This construction does not assume that the local $\tau$ are faithful, which would contradict the same-letter constraint.

Finally a path in the condensation DAG has at most $|Q|-1$ exits. On exit keep the entire previous register untouched and store source, exit letter and time, then start the next component with its own register. The exit response is known on that internal record. To charge only elapsed segment lengths, use a fixed large chunk length $n$ in each component, with a fresh exact $n$-step code per chunk. Freeze even an unfinished last chunk at an exit. Direct sums over component itineraries and exit times have only polynomially many branches. Along each, at most $T/n+O(|Q|)$ chunks are needed. For a common rate slack choose $n$ sufficiently large for every component. Fresh chunks start in a state determined by the current exact vertex sector, with old register retained. Clock and itinerary distinguish internal transitions from new entries, and distinct exits retain their source, so prescribed maps for one letter extend to unitaries by partial isometry completion. First let $T$ tend to infinity and then send the slack to zero. A zero-length component needs only its initial vertex and the next exit. This proves the maximum law without leaking entry information.

**Application to the two-vertex Bloch experiment.** The conditional output at each destination is faithful on four dimensions. The theorem identifies the previously vanishing-error unrestricted rate with the **exact** sequential rate. It does not evaluate its zero-price infimum. In particular the same interval applies to exact devices. This use of an internally saved block in rare summands does not give the terminal channel a separate command-history input.
