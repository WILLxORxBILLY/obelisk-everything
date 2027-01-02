# What is the weakest remaining state assumption?

There is no unique weakest premise across arbitrary changes of language, dynamics and measurement. There are sharp equivalences at specified interfaces. Here is one that **dispenses with the matrix-valued splice law as a physical hypothesis**.

## One unmarked scalar suffices

Keep the charged positive path of [Charge](CHARGE.md) and ordinary counts of [Vacuum](VACUUM.md), but suppose the implemented state is an otherwise arbitrary normalized positive functional on the full finite matrix algebra. Write $\rho$ for its density matrix, $a=\omega(A)$ for the expectation of the **sum of enabled moves**, and let
$$
r_m=\frac{Z_{2m+1}}{Z_{2m}}-1 .
$$
The number on the right uses two ordinary, unmarked integer censuses. No off-diagonal amplitude is used to compute it. At fixed even size the following are equivalent.

1. The implemented state is exactly the half-filled sea.
2. Its single reading $a$ equals $\lim_m r_m$.
3. Its single reading satisfies the one-sided tests $a\ge r_m$ at arbitrarily large depths.

Indeed $r_m\to L$ by strict extremality of $\Lambda$. Since $L I-A$ is positive semidefinite with one-dimensional kernel, the expectation cannot exceed $L$ and equality forces support on that line. No quasifree assumption, occupation product, or prescribed sector is required. These tests characterize this target exactly in the stated positive-state class. The target value is obtained by counted construction rather than an assigned energy. If the actual response does not couple to the word sum, the census cannot certify a physical state.

There is a sharp finite-error version. Put $\Delta=2\sin(\pi/(2N))$, the least absolute one-particle energy, with $N=n+1$. The second-largest eigenvalue of $A$ is $L-\Delta$. A test $a\ge r_m-\eta$ gives
$$
1-\langle\Omega|\rho|\Omega\rangle\le\frac{L-r_m+\eta}{\Delta},\qquad
D_{\rm tr}(\rho,\Omega_n)\le\min\{1,\sqrt{(L-r_m+\eta)/\Delta}\}.
$$
Here $|\Omega\rangle$ is a unit vector for $\Omega_n$. For the second bound split $\rho$ into pure vectors, compute the two-dimensional trace distance to a pure target and use concavity of the square root. A superposition of the first two eigenlines attains both before clipping. With number superselection, an incoherent mixture across particle numbers still attains the first bound. Within the half-filled sector alone the gap doubles and one can take the corresponding coherent particle-hole excitation. In particular a gap-scale error is not harmless. In relative units of the total move sum, uniform certification of full trace convergence by this one-sided measurement needs accuracy $o(n^{-2})$. This is minimax over tested states. A sequence already known to converge can have a larger energy error.

**Measured ingredients.** The primitive hit bit tests whether a move is enabled. Its mean tests a diagonal observable, the degree. The observable $A$ instead joins different endpoints. It is an exchange coherence. In the complex realization one may measure each bond in the sum/difference basis of $01,10$, scoring $+1,-1$ respectively, and zero on $00,11$. Adding the expectations measures $a$. It costs distinct controls and preparations unless compatible measurements are shared. The two unmarked counts supply the calibration target, never the actual apparatus reading.

## A second minimality statement if the roots have already been read

At fixed size the limiting root counts are $\pi_S=|\Omega_S|^2$ by (1). They are strictly positive on every subset of size $n/2$ and zero elsewhere. Indeed adjacent hits connect that entire sector by sliding particles in order. The maximizing vector can be chosen nonnegative by taking absolute values in the Rayleigh quotient and is then strictly positive by the eigenvalue equation and connectivity.

For a positive extension with this diagonal, write $\rho_{ST}=\sqrt{\pi_S\pi_T}\langle u_T,u_S\rangle$ with unit Gram vectors on that support. The equality $\Re\rho_{ST}=\sqrt{\pi_S\pi_T}$ holds precisely when $u_T=u_S$. Thus testing these equalities on a **connected spanning set** of occupied configurations is necessary and sufficient for those tests to force the target. A tree uses exactly $\binom{n}{n/2}-1$ individual edges. Fewer always leave a component whose sign can be reversed without changing a tested edge. The one aggregate above compresses this large family because every tested deficit is nonnegative. Counting an aggregate as one scalar does not make its physical implementation a single elementary act.

## Countermodels and the cost of changing the rule

* **Identical native words, different states.** Keep the entire word graph, root counts and every classical path record. Dephase the sea in the subset basis. All diagonal readings are unchanged and $a=0$ in place of $L$. Or multiply each amplitude by $(-1)^{\sum_{i\in S} i}$. This leaves the diagonal and absolute coherences fixed and gives $a=-L$. Positive, pure, and identical charge statistics still fail to choose between the two signs. If the measurement law is conjugated too, that last change is merely a gauge. Here the probe is held fixed.
* **Same enabled transitions, different multiplicity.** Attempt every edge even on a miss and keep all stutters as distinct records. The transfer is now $I+\sum T_{ij}$ on the path, including their fixed points. Every row sums to $n$. In each conserved sector the uniform vector is a leading eigenvector. Connectivity and a positive diagonal make it unique there (take a maximum component and propagate equality). Thus even powers give an equal mixture across the $n+1$ sector rays. At $n=2$ there are exactly three such rays, while the hit census selects only $(01+10)/\sqrt2$. Counting all attempts is a lawful competing rule and costs a different trace alphabet.
* **No distinguished empty step.** Even hit-only words select both extremal signs, giving zero exchange mean. The subset graph is bipartite by position parity. Reversing oriented histories is different from explicitly adding one identity letter.
* **Same static comparison, different reachable traces.** A fixed initial occupation number other than half never reaches half by these turns. An all-root census is a counterfactual enumeration, not the orbit of a single isolated system. Odd bank sizes in the analogous path model have a zero mode and a leading degeneracy. Without an additional sector rule they do not yield a unique state.
* **Identical signed calculator, different insertion physics.** Unsigned toggles plus a separate symbolic word table retain the archived signed identities. They fail the transported diamond. Conversely genuine signed insertions with a separate unrestricted transition table need not give the transported hopping sum. Each identification is a separate test.

## Ledgers

| Layer | Mathematical quantity | What must be provided |
|---|---|---|
| F8 profile | subset, XOR and alternating pairing | independently addressable frame and formation |
| Binary repair | relative bit on the two insertion routes | reversible transport with equivariant disagreement, one witness |
| F18/F19 | hit, recipient update, signed sorted-label return | deletion/insertion compatibility, common positive labeling, maximal graph |
| Enumeration | integer closed and marked multiplicities | one letter on each hit, one empty letter, all roots, depth |
| State | positive functional on marked differences | count the common endpoints, or independently test the aggregate for exact selection |
| Realization | $-E_0 A$ in joules, gaps $E_0\Delta$ in joules | signed coupling and energy calibration, physical time, preparations and exchange measurements |

The finite replay reconstructs the 120 grades with 7,140 unordered pair tests and retains 112 new grades. It evaluates 1,792 turns including misses and retains 896 directed hit transitions. For each depth the reference propagation uses $2^n$ roots and $2^n$ endpoints. Per half step it copies $4^n$ entries and adds $(n-1)2^{2n-1}$ integers before taking the final inner products. Entries are at most $n^m$, requiring up to $1+m\log_2 n$ bits rounded up. The spectral formula is an independent mathematical reduction. Neither algorithm physically enacts every trajectory. Reading just the hit census does not implement the two-reference controller. If an experiment physically requests passages, debit the actual accepted passages, retries, setup, sorting, storage, idle losses, label transport, endpoint pairing, preparation, calibration and sampling under the separate [N3 service contract](../PHYSICS.md). A word length has no units of time. Neither selecting a zero-temperature mathematical state nor counting continuations extracts work.
