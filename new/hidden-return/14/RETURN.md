# Appendix C · Which point came back?

## C1 · Actual waits, issued returns and a trusted difference

Extend any finite base realization. A public pair of profiles swaps each wait, with the base clock advancing too. Append m private bits $x\in\mathbb F_2^m$ with labelled sites, $m\ge1$. One fixed W also toggles $e_1$. The only requested return U here is explicitly authorized to invert that wait. This additional operation is distinct from the compulsory read undo in §1. Its specified behavior reverses the base movement and swap and toggles $e_1$ back. The rivals at each attempted U do exactly this plus one private displacement
$$
 \delta\in\Sigma=\{0,e_1,\ldots,e_m\}.
$$
The base apparatus may have arbitrary noisy public sign laws. No base read, timing or public menu depends on x or displacement. Each rival map is itself a permutation. A replacement can agree on every visible profile yet change the private point. The claim of interest is equality of the entire specified state, including x. No further invisible identity tag is assumed.

Fix the policy $(W,U)^T$, $T\ge2$. Every displacement word is possible. This is a worst-case specification. For a literal deterministic implementation preload the fault script and drive it by a supplied public round index. A private script costs $(m+1)^T$ alternatives for all words under a fixed deterministic schedule. It is a static parameter of the rival, unchanged by the actions. An autonomous round counter would be additional state and its restoration a separate obligation. No coordination across trials or fresh noise is needed.

A trusted tap observes the **actual** private versions just before and after U. Their XOR is $e_1+\delta$. Subtract the prescribed change to report $\delta$, including the authenticated zero. This is the active-difference receipt. On a known target bit the [native turn](native/Return.obl) uses $w=\mathrm{other}(u,v)$ with $B(u,v)=1$. Turning by u exchanges v and w. Each of m independently addressable slots can use that same two-value alphabet. This realizes the comparison and toggling logic. The native interpreter does not certify tap isolation or atomic hardware.

<!-- page -->

## C2 · What is the weakest joint observation?

**Theorem 14.6.** Suppose the verifier receives only the public schedule and a memoryless function of the actual difference at each issued return. It may keep its own state. There is no private endpoint lookup, persistent sensor state, rereading old receipts or uncharged transcript. Even for the terminal yes or no question of restoration, the least alphabet at **each** date is $m+1$. The coarsest sufficient partition of the actual ordered boundary pairs among sensors of the difference is precisely displacement. It also suffices for all site flags, exact replay of displacements and detection of any faulty undo.

Indeed the final discrepancy is
$$ V_T=\delta_1+\cdots+\delta_T .$$
If a sensor merges distinct letters $i,j$ at one date, choose another date with letter i and every other letter zero. The two streams have identical sensor outputs while only the first sum vanishes. Outputting the letter itself attains the bound. The proof covers time-dependent encodings with the same public schedule. For a single attempted return a bit for $\delta=0$ would suffice for equality. For the predicate that **every** undo is correct, one such bit per date is enough even over long runs.

**Removing a boundary.** Under a uniform private start the final private state alone is uniform for every fixed script. Even its joint value with the public profiles cannot decide restoration. Actual before and after values on each U supply the difference. If the service allows private start and end access, their difference verifies terminal equality but two equal nonzero errors and two zeros give the same end. If an issuer may substitute a different internal path with exactly the same observed endpoints, no function of that comparison can identify the path. For example interpose two extra equal toggles. A separate authenticated inside observation is needed on that fibre.

Thus “genuine” below means the prescribed transition on this atomic promise. An unauthenticated label could be supplied identically in every world. In the positive-only delivery convention silence does not certify a clean return. A publicly trusted slot for each comparison is essential for the zero symbol here.

<!-- page -->

## C3 · Memory at a time cut

**Theorem 14.7.** Count distinguishable states after t completed pairs, clock supplied, updates on receipts, output required at T. Put $b=\min(m,t)$ and $a=\min(b,T-t)$. Ordinary deterministic memory for terminal equality has exact size
$$
 N_t=\sum_{j=0}^a {m\choose j}+[b>T-t].
$$
A reachable parity set has size at most b. It can be cancelled by a remaining suffix exactly when its weight is at most $T-t$. Such sets have distinct accepting suffixes. Every larger set shares the empty acceptance language. This suffix partition updates consistently by taking residual languages. Under reversible updates and $T\ge2m$, peak memory for this test is exactly $2^m$. The middle cut distinguishes all sets and XOR translations attain it.

For the **joint service** require each site's restoration flag and whether every attempted undo was correct. Ordinary memory at cut t is
$$ J_t=\sum_{j=0}^b {m\choose j}+[t\ge2]. $$
The net vector separates the sets, and only the empty set can have both a clean and faulty past. Two equal nonzero errors realize that extra possibility. Future flags depend only on this pair of data. Appending zeros proves the lower bound. With the single question of uninterrupted fidelity alone the ordinary peak is two.

![The two histories end at the same private point. Their required joint answers differ.](atlas/04.png)

<!-- page -->

## C4 · Exact reversible cost of the joint service

For each time and received letter require injectivity on the entire reachable domain of the update. No past receipt is available as garbage. The exact number of **reachable** states required at cut t is
$$
 R_t=\sum_{j=0}^b {m\choose j}
       \left(1+\left\lfloor\frac{t-j}{2}\right\rfloor\right).
$$
A single carrier of size $R_T$ suffices at every cut. Keep the net vector and the number of nonzero letters. For a set of size j the possible counts are exactly $j,j+2,\ldots\le t$. The update translates the vector and increments the count for a nonzero letter. For each letter it is an injection on the domain before the last step. Extend to a permutation of the whole carrier by pairing the unused sources and targets. The inverse for the observer needs the actual letter.

**Lower bound.** For each set S fix a shortest script $w_S$ listing its elements. For each count $j+2h$ use a prefix of length t consisting of leading zeros, then $2h$ copies of $e_1$, then $w_S$. Different sets require different terminal answers after appending only zeros. For the same set with different h, strip the common suffix consisting of $w_S$ and the shorter repeated run. Earlier prefixes now have equal lengths, one entirely clean and the other faulty. They must already differ, since idle continuation separates them. Injectivity preserves the distinction through the stripped suffix. This proves the bound even for clock-dependent permutations and terminal-only output. For fidelity alone the same argument with runs of all lengths gives $T+1$ states and a counter modulo $T+1$ suffices.

Thus for $m=2,T=4$ equality costs four peak states, joint verification five or nine, and full ordered recovery $3^4=81$. In fixed-length bits these are 2, 3, 4 and 7 respectively. Memoryless raw receipts need three symbols. None of these counts includes the specimen, integrity mechanism, clock or the price of inverse access. [Rust](checks/recheck.rs) checks distinct residuals and pairwise suffix cancellation. [Lean](proof/Boundary.lean) proves the arbitrary-word cancellation step.

<!-- page -->

## C5 · The matrix behind the signed defect

With a supplied probability law use real $L^2$ modulo null atoms, $P=E[\,\cdot\mid\mathcal R]$ on retained data, $T_i$ multiplication by a sign $Z_i$ on this same law and $L_i=(I-P)T_i P$. For a single sign the [December 21 signed identity, G00580](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f1b19da9/recovery-20261228/reports/Codex-verbatim-load-bearing-excerpts.md#L245) gives
$$
 D_i=PT_i^2P-(PT_iP)^2=L_i^*L_i.
$$
For real coefficients u substitute $T=\sum u_iT_i$ in the algebraic difference, retaining $PT^2P$ since the sum need not be an involution. On record functions $L_i^*L_j$ multiplies by the conditional covariance of $Z_i,Z_j$. This follows by expanding and pulling out record-measurable factors. Hence
$$
 K_{ij}=\langle L_i1,L_j1\rangle,\qquad
 u^\mathsf T K u=\min_g E[(\sum u_i Z_i-g(\mathcal R))^2].
$$
The kernel consists of exactly the combinations determined by the record almost surely. The [entropy squared merge loss](https://github.com/WILLxORxBILLY/obelisk-everything/blob/89bbc4144e756157d0945c633e8afc4508d3f894/new/entropy-geometric-frontier-20261228/glue/README.md) for cells with masses s,t and mean vectors x,y adds $st(x-y)(x-y)^\mathsf T/(s+t)$ to K. This is the polarized within-cell variance identity.

With constant record and fair C shifts, K is precisely the temporal Gram in §1. Singularity predicts a recurrence because shifts use one stationary law. A receipt-conditioned null direction may only assert a record-dependent identity. It need not propagate under the shift. Neither matrix is an entitlement to sample the underlying joint signs. Zero loss on a law can ignore allowed rivals of zero weight. The worst-case claims in C2–4 use all allowed words.

<!-- page -->

## C6 · Repeated sites, ordered events and a loss spectrum

A sparse site OR records whether any nonzero event touched each site. It loses a single versus double hit. XOR retains exact restoration but loses a double hit versus none. Counts preserve the joint terminal service but lose order, as $12$ versus $21$ shows. Even knowing total hits and touched sites can lose restoration, as $1122$ versus $1112$ shows. Positions here index discrepancies relative to the commanded change. A log of actual toggles converts to these discrepancies by the known baseline before aggregation.

**Theorem 14.8.** Retain counts of each letter, including zero. Supply uniform order conditional on those counts, $T\ge2$. Put $p_a=n_a/T$, s the number of positive counts and $Z_{ta}=1-2[\delta_t=a]$. Then on this count fibre
$$
 K=\frac{4(TI-J)}{T-1}\otimes(\operatorname{diag}p-pp^\mathsf T),
 \qquad \operatorname{rank} K=(T-1)(s-1),
$$
where J is all ones. A single position has the categorical covariance times four. By exchangeability all distinct-position blocks agree. They sum with the diagonal block to zero along a block row since letter totals are fixed. This gives the formula. Weighted variance vanishes exactly on vectors constant over positive letters, proving the rank. The positive eigenvalues are the positive categorical eigenvalues times $4T/(T-1)$, each repeated across $T-1$ independent time contrasts.

![Reading the same count record through all signed indicators. The cross terms resolve lost order contrasts.](atlas/05.png)

<!-- page -->

## C7 · What a receipt does and does not prove

The number of exact order refinements inside one count fibre is $T!/\prod n_a!$. A full signed order record distinguishes all of them. Even the number of extra **linear** statistics needed to span all signed indicators modulo counts is exactly $(T-1)(s-1)$. Indeed the residual rank lower bounds the dimension of any spanning list. Retain indicators for the first $T-1$ positions and all but one positive letter. Row and column sums reconstruct the rest. This conclusion is for linear span. A single unbounded-precision scalar could encode a whole word nonlinearly.

[Origin 39 §3](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0d07df44/new/relational-origin/REPORT-39.md) compares successive actual endpoints on a one-effective-contact promise. Here the known baseline must first be removed. [Blueprint 13 §4](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4612506b/new/blueprint-reference/REPORT-13.md) specifies versioned taps and a fresh position per invocation. The sparse failures above are counterexamples **after** discarding those positions. [Observer 36](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af835edc/new/observer-composition/REPORT-36.md) separates what a consumer can check from facts of issuance. The observer here pays for processing externally trusted comparisons. [Integration's clock](https://github.com/WILLxORxBILLY/obelisk-everything/blob/26a53edb/new/integration/report-14/05-clock.md) and [Entropy 29](https://github.com/WILLxORxBILLY/obelisk-everything/blob/eb7f2818/new/entropy-geometric-frontier-20261228/receipt/README.md) count additional resources under their own exposure and timing contracts.

In the [atlas](atlas/index.html) a final diagnostic selects a smoothed path using the weighted adjoint of the supplied transition. A zero-probability output has no required conditional path. For a permutation the posterior predecessor on support is a point mass. Computing it issues no command. The public XY swap, the private toggles, the tap and the observer's updates are separate operations. The 3D panel uses only the signed diagnostic's mean and conditional variance as in [13 C5](../13/SERVICE.md). It supplies no spatial trajectory for a hidden clock.

[Replay guide](README.md) · [Proof boundaries, controls and source pins](LEDGER.md)
<!-- page -->

## C8 · The weakest two-verdict service

What if the verifier wants **only** the two answers “is the point restored?” and “were all undos genuine?” The per-site flags in C3 are strictly more information for two or more sites. Put $F_q(a)=\sum_{0\le j\le a}\binom qj$, binomials outside range zero. Assume the public round index is available to the update.

**Theorem 14.9.** Minimum reversible peak states for final equality alone, at any horizon, are
$$
 \begin{cases}F_m(s)&T=2s,\\2F_{m-1}(s)&T=2s+1.\end{cases}
$$
For the two answers jointly the minimum number reachable at cut t is
$$
 M_t=\sum_{u=0}^t F_{m-1}(\min(u,T-u)).
$$
The peak is $M_T$. Ordinary memory for the two answers is $N_t+[t\ge2]$, by splitting the reachable zero set of C3 into clean and faulty.

**Proof.** Use the finite incoming-load rule of [Blueprint 02](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c4efcd5c/new/blueprint-realization/LIFT.md) in a time-indexed setting. Give each distinct residual answer function on suffixes its own class. If the current class sizes are c, the least number of copies at a next class is the maximum over letters of the sum of incoming sizes under that letter. Injectivity forces the sum. For attainment, assign these sources injectively to copies independently per letter. The maximizing letter reaches all allocated copies. The updates extend to permutations on the peak carrier, by time and letter. Starting from one copy gives the simultaneous minima by monotonicity.

Call a set near at step t if its weight is at most $L=T-t$. All reachable larger sets are one far class. For a specified reachable near set of size j the total copies required, including both clean and faulty when appropriate, are
$$
 r_j(t)=1\quad\text{or}\quad 1+\lfloor(t-j)/2\rfloor
$$
for equality alone or two answers respectively. Set $r_j(t)=0$ for $j>t$. For near sets the distinguishing suffix and repeated-run arguments of C3–4 give these lower bounds. The full-vector observers provide the upper bounds.

<!-- page -->

## C9 · The last merge and the price of reversibility

The previous far class always remains far. Under the zero letter the additional incoming load to far is
$\binom m{L+1}r_{L+1}(t-1)$.
Under a specified nonzero letter the extra comes from sets of sizes L and $L+1$ that omit this site. Subtracting the zero-letter load leaves
$$
 \binom{m-1}L\big(r_L(t-1)-r_{L+1}(t-1)\big)\ge0 .
$$
Consequently the increment in total copies is this difference plus
$$
 \sum_{j=0}^{\min(m,L)}
 \binom mj \big(r_j(t)-r_j(t-1)\big).
$$
For equality alone the sum is $\binom mt$ while $t\le L$ and zero later. The difference is nonzero only for $t=L+1$, giving the odd correction $\binom{m-1}s$. Pascal's rule gives the first formula.

For two answers the sum runs over $j\le\min(t,L)$ with the parity of t, each term $\binom mj$. Pascal's rule telescopes this parity sum to $F_{m-1}(\min(t,L))$ when the upper limit has that parity. Otherwise $t>L$ and it comes to $F_{m-1}(L-1)$. The difference above is then exactly the missing $\binom{m-1}L$, and zero in the matching case. Starting at one proves the second formula.

| Two sites, four pairs | Cut 0 | 1 | 2 | 3 | 4 |
|---|---:|---:|---:|---:|---:|
| Equality, reversible | 1 | 3 | 4 | 4 | 4 |
| Two answers, ordinary | 1 | 3 | 5 | 5 | 3 |
| Two answers, reversible | 1 | 3 | 5 | 7 | 8 |
| Site flags and fidelity, reversible | 1 | 3 | 5 | 7 | 9 |

Thus even a small change in stated output can save one bit in a fixed-width reversible register. [Independent construction](cuts.py) groups the whole tree by actual suffix functions, completes each injection and runs every script forward and backward. [Exact transition tables](data/cuts.json) include both four-pair machines.
