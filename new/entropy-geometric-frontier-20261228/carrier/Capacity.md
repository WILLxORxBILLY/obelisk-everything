# 20 · What an intermediate sign reading costs

The literal-plane condition has an operational witness in two different terminal experiments. It survives summing out the name. Keeping the intermediate signs changes the resource question again.

Use [report 19 §1](../signed/README.md) and its exact partitions [H=1](../signed/atlas/partition1.csv) and [H=13](../signed/atlas/partition13.csv). Draw a name once from its specified mass. Within its minimal block start at $e_i$. This is a **supplied coherent preparation**. The tests below conditionally grant $Q=JT$ and the projective measurement of $T$ with the Born law. They neither derive a device for those operations in Obelisk nor assign the occurrence weights.

## A two-experiment test of the literal plane

Suppress the name, put $m=\cos\theta$, $\delta=1-m^2$, $\lambda=2m^2-1$. In $(e_i,f_i)$ the state after $n$ ticks is $(\cos n\theta,-\sin n\theta)$. The positive sign axis of $T$ lies at angle $\theta/2$. Measuring $T$ only at the end gives mean $\cos((2n+1)\theta)$. With a previous projective read the state is on one of the sign axes. Over a gap of $g$ ticks the conditional flip probability from **either** sign is $\sin^2(g\theta)$, by rotation of those orthogonal axes. One tick has transition rows $(m^2,\delta),(\delta,m^2)$. Forced rows keep their sole sign, consistent with these formulas.

Let $C_n$ denote the terminal-only mean. In a second run measure $S_0$ initially and $S_j$ at every tick. Write $F_n=E S_n$, $G_n=E[S_0 S_n]$. Averaging over the *same* name law gives
$$
 C_n=E\cos((2n+1)\theta),\qquad F_n=E[m\lambda^n],\qquad G_n=E[\lambda^n].
$$
Thus $d=F_0$, $U=(1-G_1)/2$ and
$$
 \Pr_F(+;1)-\Pr_C(+;1)=(F_1-C_1)/2=E[m\delta].
$$
Indeed $m\lambda-\cos 3\theta=2m\delta$. For $U>0$, the unit hidden residue $h=(I-P)Te/\sqrt U$ satisfies $\langle h,Th\rangle=-E[m\delta]/U$ and $\langle e,Th\rangle=\sqrt U$. The compression to $(e,h)$ therefore has diagonal $(d,-d)$ **iff the oriented difference is $dU$**. Magnitude alone loses the orientation. The off-diagonal already equals $\sqrt U$. At the counted chart each repaired marginal distance is $8/343$. This operational equality is separate from the scalar crossing.

| Observation | $C_1$ | $F_1$ | $G_1$ | $G_2$ | Hankel rank |
|---|---:|---:|---:|---:|---:|
| Original | 6/7 | 6/7 | 139/147 | 1 | 2 |
| H=1 | 262/343 | 278/343 | 139/147 | 187749/204085 | 3 |
| H=13 | 262/343 | 278/343 | 139/147 | 2209/2401 | 2 |

A second correlation separates these repairs. In fact $G_2=1-4U+4E\delta^2$, so the next test reads defect dispersion at fixed crossing. On the original seven-sphere it gives an unlabelled fourth moment. Its inability to label axes is exact under any permutation of equal-mass names.

**All orders.** If $W_n$ is a formal symmetric walk of length $n$, then
$$
 F_n=E_{W_n} C_{(|1+2W_n|-1)/2}.
$$
Expand $\cos\theta\cos^n(2\theta)$ by exponentials. The transform is triangular with diagonal $2^{-n}$, hence invertible. Summed means carry equal exact information in these experiments. The walk is an algebraic expansion, with no assumed walk source.

Add $G$ and one recovers the entire mass distribution of the signed biases. For $r$ distinct $\lambda$ values the Hankel matrix $(G_{i+j})$ is a Vandermonde matrix times the positive diagonal masses times its transpose. Its leading minors are positive through size $r$ and zero thereafter. For known $r$, solve
$\sum_{j=0}^{r-1}b_jG_{i+j}=-G_{i+r}$ for $0\le i<r$. The monic polynomial with these lower coefficients vanishes on exactly the support by invertibility. For unknown $r$ use the first singular minor as well. Solve the first $r$ moments of $G,F$ in that same Vandermonde basis to obtain the mass $w$ and signed first moment $z$ per root. At $a=\sqrt{(1+\lambda)/2}>0$ the masses at $\pm a$ are $(w\pm z/a)/2$. Zero needs no split. Thus these observations determine $H(X\mid R)=E h_2((1+m)/2)$ and the per-tick entropy $E h_2(\delta)$ conditional on name and previous sign. They leave arbitrary splittings among names with the same bias unresolved, including their contribution to joint entropy. The signed $F$ alone misses balanced mass or equal opposite contributions. These are exact inversion statements without a noise guarantee.

## One second-lag statistic controls two sharp entropy minima

Fix $d,U$ with $U>0$ and require the literal plane. Write $\nu_i=M_i\delta_i/U$. The plane says exactly $E_\nu m=d$. Consequently
$$
 1-4d^2U-G_2=4U\,\mathrm{Var}_\nu(m)\ge0 .
$$
The same equality case **simultaneously** minimizes the conditional initial sign entropy for the selected observation and the entropy of each measured transition given the name and last sign. Put $a=U/(1-d^2)$. Then
$$
 E h_2((1+m)/2)\ \ge\ a h_2((1+d)/2),\qquad
 E h_2(\delta)\ \ge\ a h_2(1-d^2).
$$
These give the sharp lower bound on the full every-tick transcript entropy conditional on the name, by adding $N$ times the second to the first. They do not price the entropy of the name itself.

**Proof.** Divide each integrand by $1-m^2$ on free bins, take expectation under $\nu$, then multiply by $U$. Both quotients are strictly convex on $(-1,1)$. For the first, expanding the logarithms and the geometric series gives coefficients of $m^{2j}$ equal to
$1-\sum_{k=1}^j 1/[2k(2k-1)\ln2]$, all positive by the alternating harmonic sum. In fact the first entropy excess is at least
$(1-1/(2\ln2))(1-4d^2U-G_2)/4$.
For the second quotient, with $x=m^2>0$, its second derivative times $\ln2$ equals
$$
 \frac{-2(1+3x)\ln x-4(1-x)}{(1-x)^3}>0
$$
using $-\ln x>2(1-x)/(1+x)$ from the inverse hyperbolic tangent series. Its derivative extends to zero with value zero. Jensen proves both claims.

Equality in **any** of these three bounds forces $m=d$ on every mixed bin. Conversely put mass $a$ there and $(1-a)(1\pm d)/2$ on the pure signs. This is feasible as a bias law since $U\le1-d^2$. At the counted chart the masses are $4/39,5/6,5/78$. Thus the unique extremal unlabelled bias law needs $13\mid H$ for any partition of the counted integer mass $150528H$ with uniform copies. The H=13 assignment attains it, as do replications thereof. H=1 misses the second-lag ceiling by exactly $16/204085$. The original observation lies outside the literal condition and has smaller conditional and transition entropies, $4/147$ and zero. No minimization objective follows from the native operations.

## Which capacity is being priced?

**1. Only a final answer, earlier reads summed out.** Fix one free repaired bin, start at either known sign $s$, request the sign after any $0\le n\le N$. The required mean is $s\lambda^n$. Use a closed register with a preparation per root, one fixed permutation or unitary and one terminal decoder. No letter supplies time, slot or intermediate sign. Here $0<\lambda<1$.

[Integration 03, conditioned test](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b6253222ee43157f3d0345a596e17a95190595e/new/integration/report-03/02-conditioned.md) applies to the two-state positive kernel above. Inserting the second power of its single loop at time zero changes the answer. This fails the first test before [profile transport](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b6253222ee43157f3d0345a596e17a95190595e/new/integration/report-03/01-partial.md). At the original balanced blocks the kernel swaps signs and two one-copy profiles suffice. Coherent rotation prior to a single read has signed amplitudes beyond this nonnegative kernel.

For this exact terminal problem the dimensions satisfy
$$
 N+1\le d_C\le 2(N+1),\qquad d_Q(d_Q-1)\ge N,\qquad
 d_Q\le k+\lceil(N+1)/k\rceil
$$
for $N,k\ge1$. A permutation yields at most $d_C$ unit frequencies, conjugation at most $1+d_Q(d_Q-1)$. If there were at most $N$, the polynomial annihilating them would annihilate $\lambda$ by matching samples from zero through its degree. Classical sign-labelled clock cycles give the upper bound with a randomized terminal response.

For the quantum bound fold the [Integration 02 clock](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b6253222ee43157f3d0345a596e17a95190595e/new/integration/report-02/02-pulse.md). The cyclic sequence $\lambda^{\min(n,2N-n)}$ on $2N$ points has Fourier probabilities
$$
 p_j=\frac{(1-\lambda^2)(1-(-1)^j\lambda^N)}
 {2N(1-2\lambda\cos(\pi j/N)+\lambda^2)}
$$
by summing geometric series. Pool $j,-j$ once per pair into cosine weights $j=0,\ldots,N$. Place them at $j=a+kb$ in a zero-padded rectangle $P$, $0\le a<k$, with margins $u,v$. Prepare $(\sqrt u,s\sqrt v)/\sqrt2$. Advance the two sectors by phases $e^{-i\pi a/N},e^{i\pi kb/N}$. Use a Hermitian terminal sign observable with zero diagonal blocks and upper block $P_{ab}/\sqrt{u_a v_b}$, zero at null margins. It is contractive by Cauchy–Schwarz under $P$. Its expectation is precisely the desired signed cosine sum. Both roots share one clock.

For fixed worst terminal TV error $0<\epsilon<1/4$, dimensions become
$$d_C=\Theta_\epsilon(\log^2 N/\log\log N),\qquad d_Q=\Theta_\epsilon(\log N).$$
The quantum bounds follow directly from the same Integration 02 empirical phase and recurrence proof, reversing the relative preparation sign for the other root. Adapt [Integration 04 prime clocks](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b6253222ee43157f3d0345a596e17a95190595e/new/integration/report-04/02-clocks.md) to this decaying sequence. Choose uniformly at preparation among prime cycles $p\in[x,2x]$, keep $s$, return mean $s\lambda^{n\bmod p}$. For each alias $j<n$ at most $\log N/\log x$ primes divide $n-j$. Summing their error weights $\lambda^j$ gives TV at most
$\log N/[2(1-\lambda)\log x\,\#\{p\}]$.
Take $x=C\log N$ with sufficiently large fixed $C$ and use the prime number theorem. Conversely choose fixed $l$ with $\lambda^l<1-4\epsilon$. A return at $l$ times the permutation order within horizon contradicts the two accuracy requirements at zero and return. [Landau's order estimate](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b6253222ee43157f3d0345a596e17a95190595e/new/integration/report-04/01-collision.md) gives the lower bound. At tolerance $1/4$ the constant mean $s/2$ suffices.

**2. Supplied slots and local reversal.** Given independent fresh slots, consider any deterministic sign map per slot with slot law independent of current sign. There are only four maps. To match the transition their probabilities in order (identity, flip, constant plus, constant minus) must be
$$
 (1-\delta-b,\delta-b,b,b),\qquad 0\le b\le\min(\delta,1-\delta).
$$
Equate the two flip probabilities. Thus even the complete sign trajectory law fails to specify the response to the same slot from opposite starts. Under [Blueprint 03 §1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7ddec84acad45adf724a4f89182199d8e64b6b8d/new/blueprint-cyclic/REPORT-03.md#1-a-compiler-principle) the inverse gets that slot. With only permutations, one copy per sign and radix one work. A single enabled constant letter on both signs requires $c_++c_-\le R c_{\rm target}$, excluding $R=1$ for any finite positive capacities. Two receipt values suffice with one copy per sign. Count enabled slots even if their mass is zero. For fair stationary signs the conditional entropy of the previous sign given next sign and slot is $2b$ bits. This local uncertainty is distinct from reconstructing the entire trajectory with the whole slot sequence, when just the initial sign suffices.

**3. A measured trajectory with private randomness.** Supply a starting sign and declare a classical seed at initialization, no fresh random inputs. Allow arbitrary later choices of which ticks receive projective reads through tick $N$, including adaptive choices. Count seed support only. A reversible implementation may retain seed, schedule and transcript, with all such storage charged separately. Fresh fair binary digits of fixed length cannot exactly supply the laws below.

For reduced $m=a/q$ in any repaired mixed bin, $q$ is odd. **The least equiprobable seed size is $q^{2N}$.** Put $A_g=q^g\cos(g\theta)$. The recurrence $A_{g+1}=2aA_g-q^2A_{g-1}$, $A_0=1,A_1=a$, makes $A_g$ prime to $q$. Thus even the one-read flip probability $(q^{2g}-A_g^2)/q^{2g}$ has full denominator. Necessity follows at $g=N$. Conversely consume $g$ unused independent base-$q^2$ digits at each read and threshold their integer against that numerator. This works conditionally after every history. Retaining digits allows inversion by the same flip. One common uniform seed independent of the bin requires the least common multiple, attained by a common base divisible by each $q^2$ with reduction modulo the selected base. It is $354025^N$ for H=1, $49^N$ for H=13, and one for original balanced and forced rows. These seeds exclude the initial sign and the register used to form the observation.

With arbitrary positive masses the minimum for a fixed every-tick schedule is $2^N$, by full flip-word support and direct preparation. For arbitrary schedules and $N\ge2$ the single-bin minimum lies between $5\,2^{N-2}$ and $(3^N+1)/2$. **Exactly five atoms are needed for two ticks.** Four would have weights proportional to $a^4,a^2B,a^2B,B^2$ for $B=q^2-a^2$. No subset sums to $4a^2B$, the numerator for skipping the first read. [Exact controls](capacity.json) enumerate all 16 subsets for all three biases. One split at that cumulative cut suffices. Apply this argument after every fully read prefix of length $N-2$. For the upper bound use one uniform real and recursively subdivide each current interval in the requested conditional proportions. At tick $j$ there are at most $3^{j-1}$ prior histories of skips and two read results, each adding at most one cut. The final positive interval masses supply a finite seed for all adaptive policies. Every update can preserve the history by appending the new decision and result to blank cells. This proof supplies no bounded autonomous source for unbounded time.

[Replay](capacity.py) with **python3 -I capacity.py** regenerates the [data](capacity.json) and prints the [log](capacity.log). Controls use all raw words, exact moment and denominator tests through 16 ticks, both slot constructions and prime-clock errors through 1,024 stops. The asymptotic proofs are mathematical. Add **--git** to verify the six peer files when the two commits are present.
