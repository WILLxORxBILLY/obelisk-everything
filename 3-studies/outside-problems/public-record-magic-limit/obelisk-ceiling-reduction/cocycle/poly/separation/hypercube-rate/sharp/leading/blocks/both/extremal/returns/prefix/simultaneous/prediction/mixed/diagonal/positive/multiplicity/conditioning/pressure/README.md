# Spectral pressure of the signed odd cube

**The log pressure loses at least 0.028397 nats per site asymptotically against the dimension bound for every maximizing signing.** The previous uniform determinant estimate saved a vanishing amount per site. This is an exponential improvement in the trace bound. The unrestricted $1/e$ energy limit remains open. No nonvanishing energy advantage is established here.

[General proof](Proof.md) · [Cutoff theorem](Cutoffs.md) · [Moment theorem](Moments.md) · [Finite certificates](Certificates.md) · [Interactive plots and Hilbert projection](explore.html) · [Lean](Probe.lean)

![Full trace, residual filter, asymptotic bounds and finite decoder](overview.png)

## The actual weights

On a single odd cube component put $M=2^{r-1}$ and $D=2^M$. For sites $i$ and centers $j$, let $Q_j$ be the product of $Z$ over the sites adjacent to $j$. With arbitrary edge signs define
$$
 T=\frac1{M\sqrt r}\sum_{i\sim j}\sigma_{ij}X_i Z_i Q_j,\quad
 B=\|T\|,\quad H=T/B,\quad P(t)=\operatorname{Tr}e^{t(H-I)}.
$$
The question is whether $\max_\sigma B^2\to 1/e$. The [preceding reduction](../README.md#4-next-foundational-reduction) asks for a maximizing signing with $\ln P(2Mr)=O(s)$, where in this folder $s=M(\ln r)^{1+\gamma}/r$, $0<\gamma<1/10$. This includes the extra log factor of the necessary Bell scale. The actual positive power has log trace within $2M/(r-1)+e^{-(2-\ln2)M}$ of that pressure. Even the desired pressure bound would leave the [Bell eigenvector question](../../../Proof.md#3-a-necessary-condition-at-the-actual-power).

Write $p_r=(1-1/r)^{(r-1)/2}$. For every signing and complex density matrix the [entropy inequality](Proof.md) gives
$$
 p_r^2 |\operatorname{Tr}T\rho|^2\le\tfrac{16}3(\ln2-S(\rho)/M).
$$
The key step is to extend the signed incidence matrix to a contraction. Added entries cancel between the two orientations of each flip. Revealing the center signs sequentially then splits the energy into a predictable part charged to classical entropy loss and a centered part charged to conditional coherence. The logarithmic mean controls flips joining very unequal probabilities.

Apply this to the actual Gibbs state or the normalized projector onto any near-top interval. With $u^2=a(1-a/r)^{r-1}$, $v=1-(1-2a/r)^r$, $0<a\le1$, the [rescaled bound](Proof.md#5-using-the-true-row-norm) is
$$
 \frac{\ln P(2Mr)}M\le \ln2-\frac{u^2B^2}{2+10v/3}.
$$
The stated saving uses $a=3/4$ and $B\ge p_r$ for maximizing signs. The blue curve uses the [determinant estimate](../../Proof.md#2-all-signings-at-the-long-power) directly for $P$, since each shifted exponential decreases in $t$ and the earlier smaller parameter is admissible. Thus no factor of two for spectral pairing is needed in that curve. The green curve uses the rescaled bound.

## Finite test of the pressure argument

For the flat five-direction signing the computation covers all 65,536 eigenvalues by tracing fixed-point powers, including those orthogonal to all invariant vectors. It does not assume the flat signing is globally optimal.

| Certified quantity | Enclosure |
|---|---:|
| $P(160)$ | $(2.37297934,2.37297936)$ |
| $\ln P(160)$ in nats | $(0.86414626,0.86414629)$ |
| Excess over $\ln\operatorname{Tr}H_+^{160}$ | $(0.0014,0.0015)$ |
| Gibbs probability outside the symmetry sector | $(0.0078191\%,0.0078194\%)$ |
| Sixth normalized eigenvalue, in the complement | $(0.930,0.937)$ |

[Two positive filters](Certificates.md#resolving-the-first-level-outside-the-invariant-sector) on five residual traces isolate that sixth level. The interactive projection uses the first three spectral amplitudes of a Gibbs purification. Its values are rounded for display. The intervals above come from the [rational checker](certify_heat.py).

## Verification and scope

Run `bash finish.sh` in this directory for the new work or `bash finish.sh replay` to include the entire inherited replay. The latter regenerates a roughly 76 MiB intermediate array. Only files here are written. Requirements are Python with NumPy, SciPy and SymPy, the read-only Obelisk binaries and Lean cache, Node and macOS sips. [Canon search](canon.txt) · [Signatures](signatures.txt) · [Inherited replay](replay.log) · [Native checks](windows.txt) · [Thermal checks](thermo.txt) · [16 numerical controls](sample.txt) · [Visual checks](visual.txt)

The inherited floating search raised NumPy matrix multiplication warnings while reproducing its earlier receipt. The eigenvalue enclosures use integer residuals. The controls check the decomposition for flat and random signs with Gibbs or truncated Gibbs, biased and rank-four inputs. They are numerical tests. The static figure was inspected and the interactive controls were exercised in a mock DOM.

[Lean 4.36.0](lean.txt) ran directly with one worker, warnings as errors and local output. [30 new declarations and two imported checks](probe.txt) passed the [standard axiom audit](audit.txt). No Lake build or native decision procedure was used. Lean checks flip cancellation, scalar logarithmic-mean bounds given the secant inequality, quadratic budgets, energy and pressure implications, bin sums, a two-level square collision, thermal gain and recovery logic. The rotation construction, martingale estimate, quantum entropy inequalities, analytic rescaling, sharp asymptotics and weighted comparison construction are written proofs. The full theorem has not been formalized end to end.

## 1. What the record forced

A cumulative count $C(w)$ of deficits $2Mr(1-x)\le w$ forces $\ln P\ge\ln C(w)-w$. A fixed grid with $m$ queries brackets the log pressure to width at most $M\ln2/(m+1)+\ln(m+1)$ for every cube signing. Thus $O(r/(\ln r)^{1+\gamma})$ such counts suffice at the needed scale. This is a bound on the number of exact records, with no assumption that one is cheap to compute.

## 2. What it did NOT force

At three directions, classes 1 and 6 have identical counts $(2,2)$ at .77 and .89, but pressures $\ln(1.1566228\ldots)$ and $\ln(1.8193782\ldots)$. In the broader class of paired spectra a whole list of counts can miss an exponentially important group inside an unqueried interval, even holding the second moment and simple top fixed. [Six explicit compressed examples](cutoffs.py) check the exact squares and integer multiplicities at $r=11$ ([output](cutoffs.txt)). Those examples impose no Pauli relations. The selected angle, nonadaptive cutoff model and flat test signing are supplied choices.

## 3. Exact minimum repair

For the three-direction family the exact minimum is three fixed cutoffs restricted to $[.75,1]$, or two allowed in $(0,1]$. [Local](window-native/resolve.out.json) and [core](window-native/counts-replay.out.json) check the supplied triple. The full cutoff exclusion uses root intervals. For paired comparison spectra, the [minimax error](Cutoffs.md) is $M\ln2/(2(m+1))+O(\ln M)$, giving the sharp leading query constant $\ln2/2$ for error $s$. For the different record of all power traces through a degree, the [comparison-class minimum degree](Moments.md) is $\Theta(M\sqrt r)$. Both upper estimates transfer to signed cubes. Matching lower bounds for the cube remain open.

## 4. Next foundational reduction

For $h=M\ln2/(m+1)$ and $m=\lceil r/(\ln r)^{1+\gamma}\rceil$, prove $\ln C(ih)\le ih+O(s)$ uniformly over $1\le i\le m$ for one maximizing signing in each odd dimension. This is equivalent to the target pressure scale. The new entropy bound controls each count with an extensive saving but leaves a linear term. A specific further test is to bound the trace of a positive polynomial concentrated on each interval using cancellations of signed cube returns. The complement calculation at five directions illustrates why a symmetry-sector count by itself cannot serve as the full record.
