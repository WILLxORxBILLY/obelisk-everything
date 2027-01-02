# The long signed power and its effective number of levels

**The unrestricted $1/e$ problem remains open.** This study proves a sign-sensitive trace bound, identifies its sharp limitation for flat incidence, and rules out lifting the classical product construction to a quantum state at comparable entropy. It also certifies a lower bound on the positive Bell operator for **every** $k\ge80$ in the five-direction flat example.

[Proof for arbitrary dimension](Proof.md) · [Finite proofs](Certificates.md) · [Interactive spectrum and Hilbert projection](explore.html) · [Lean](Probe.lean) · [Audit](audit.txt)

![Spectral multiplicity, Bell scores, recovery collision, pressure bound and actual diagonal controls](overview.png)

## Requested scale

Work on one parity component in odd dimension $r$, with $M=2^{r-1}$, incidence signs $\sigma_{ij}$, $Q_j=\prod_{i\sim j}Z_i$ and
$$
 T=\frac1{M\sqrt r}\sum_{i\sim j}\sigma_{ij}X_i Z_iQ_j,
 \qquad B=\|T\|,\quad Z_k=\operatorname{Tr}(T/B)^{2k},
 \quad\rho_k=(T/B)^{2k}/Z_k .
$$
The desired squared constant is $\lim\max_\sigma B^2=1/e$. For Bell labels $W_F=Y^a Q^b$ with $F=(a,b)$, let $d(F)$ count edges with both endpoints marked. The [prior sufficient test](../../Proof.md) asks for
$$
 \lambda_{Mr}=\left\|2^{-M}\sum_F e^{-d(F)/r} W_F^*\rho_{Mr} W_F\right\|
 \ge \exp[-O(M(\ln r)^\gamma/r)]
$$
for some maximizing signing in each large odd dimension, $0<\gamma<1/10$. This requires [log multiplicity](../Proof.md#3-a-necessary-condition-at-the-actual-power) $\ln Z_{Mr}=O(M(\ln r)^{1+\gamma}/r)$. That necessary condition alone would leave a question about eigenvectors. No persistent energy excess is established here.

## General bounds

* **Every signing.** The [conditional qubit argument](Proof.md#1-keeping-the-signs-in-the-pressure-bound) bounds the quantum pressure by the classical bipartite sign partition function with the original signed coefficients. It yields
  $$
  \ln Z_{Mr}\le M\ln2-(B-o(1))M/\sqrt r.
  $$
  For bounded spectral norm $L$ of signed incidence divided by $\sqrt r$, the saving is at least $MB^2/(2L^2)-\ln2$. No uniform bound on $L$ is imposed.
* **Sharp obstruction to that proof.** On flat signs even optimizing the exact classical comparison saves just $B/\sqrt r+O(1/r)$ nats per site. A biased product law matches the energy at that cost. The quantum trace could be much smaller.
* **Quantum cost of the proposed diagonal.** Let $p$ be the actual computational diagonal of $\rho_{Mr}$. The [logarithmic mean bound](Proof.md#5-applying-the-diagonal-test-directly-to-the-maximizing-prefix) gives
  $$
  \ln Z_{Mr}\le\ln2+H(p)-M B^2 2^{-1/r}/(2\bar A).
  $$
  The factor $\bar A$ is a weighted average of logarithmic means of adjacent probabilities, defined in §4. Independent center signs imply $\bar A\le1$. Exact [integer tests](geometric.txt) show that $\bar A>1.44$ for the maximizing three-direction signing class and $\bar A>1.36$ on five flat directions. Thus simply assuming the unit bound would exclude actual input.
* **Hidden labels.** For any mixture of conditionally independent center signs with label entropy $o(M/r^2)$, [§6](Proof.md#6-mixtures-including-the-two-opposite-classical-biases) gives $\ln Z_{Mr}\le H(p)-MB^2/2+o(M)$. This includes the equal mixture of opposite classical biases. The proof compares two different ways to assign the hidden label to both ends of a flip. It controls the energy without assuming a unit logarithmic-mean bound on the mixture. The hypothesis has not been established for the optimizing sequence.

## Full-space five-direction certificate

Fix the flat signing. Its optimality among all signings is unknown. The [certificate](isolate.txt) combines orbit trial vectors with an upper bound on the full trace, so that a larger level outside the invariant sector is excluded. Each displayed positive level also has a negative partner.

| Quantity | Certified result |
|---|---:|
| Largest eigenvalue of raw $K=M\sqrt r\,T$ | $27.055693866964$ to $27.055693866968$ |
| Gap to second positive level | $0.000094503466$ to $0.000094503474$ |
| $Z_{80}$ | $4.739260612$ to $4.739260617$ |
| First integer $k$ with $Z_k<3$ | $99{,}222$ |
| Zero-string Bell score, every $k\ge80$ | $>0.16509948$ |
| Infimum of that fixed score on this range | $0.16509948$ to $0.16509953$ |

The second pair has a higher zero-string reward than the first. Its excess covers the third pair and the entire remaining unfavorable weight for every later power. The [previous optimized interval](../enclose.txt) at 80 is tighter at that one power. The fixed reference need not be optimal.

## Verification and scope

Run `bash finish.sh` here to check the new work, or `bash finish.sh replay` for the inherited calculations too. Use Python with NumPy, SciPy and SymPy, the installed Obelisk binaries, Node and macOS sips. [Canon](canon.txt), [guarded declarations](signatures.txt), [replay log](replay.log), [exact Obelisk results](moments.txt) and [visual checks](visual.txt) are included. The earlier floating matrix multiply emitted warnings during replay. Its receipt matched and the new three-direction calculations use integer powers. The [additional numerical estimates](testdiag.txt) are separate from the integer lower certificates. The interactive controls were exercised in a mock DOM. The static image was visually inspected.

[Lean 4.36.0](lean.txt) ran with `lean -j1 -DwarningAsError=true` and local output only. No Lake build was run. The [axiom receipt](probe.txt) covers 18 new declarations and two imported checks. Lean checks finite variational inequalities, the pressure implication from local entropy budgets, power comparison, relative error arithmetic, spectral exclusion, propagation, crossing logic, the four-pair comparison, the product integrand estimate and the recovery implication. Matrix identifications, conditioning, integration, the mixture theorem and the asymptotic arguments are written proofs. Integer and rational computations run separately in Python. The full theorem is not formalized.

## 1. What the record forced

The measured moments in the three-direction experiment have four records and six distinguishable normalized spectral histories at $k=12$. The five-direction full trace leaves too little weight for an unobserved top pair. The long plateau is forced by two close eigenvalues. It does not require four exactly degenerate levels.

## 2. What it did NOT force

Fourth moments do not recover $Z_{12}$. With $K$ the raw three-direction operator, classes 5 and 6 both have $(\operatorname{Tr}K^2,\operatorname{Tr}K^4)=(192,4224)$ yet have $Z_{12}$ about 2.014699 and 3.636311. On the maximally mixed state their first two effect probabilities coincide at $3/16,33/512$ and their third probabilities differ at $207/8192,219/8192$. [Local full effects](moment-native/uniform5.out.json) and [rational core pinched effects](moment-native/uniform-replay.out.json) check these controls. The list of settings depends on the signing. Classes 1 and 10 are a second collision. Flat signs at five directions, the zero-string reference and product-mixture hypotheses are supplied choices.

## 3. Exact minimum repair

For the target $Z_{12}$ across all 32 three-direction gauge representatives, given the second and fourth traces, one extra freely chosen binary label is necessary and sufficient. Take whether $\operatorname{Tr}K^6$ is in $\{112128,204288\}$. The [local minimum](moment-native/one.out.json) and [core SHA-256 replay](moment-native/full-replay.out.json) verify the repair. This is a label of the exact record, with no claim about single-shot quantum sample complexity.

## 4. Next foundational reduction

For the actual maximizing power, use the positive half $\rho^+$ from [§5](Proof.md#5-applying-the-diagonal-test-directly-to-the-maximizing-prefix), whose diagonal equals $p$. One way to reach the necessary multiplicity scale is to prove
$$
 H(p)-\sum_i c_i(\rho^+) = O(M(\ln r)^{1+\gamma}/r).
$$
Here $c_i$ is the conditional qubit coherence cost from §1. This is sufficient since $\ln(Z_{Mr}/2)\le S(\rho^+)\le H(p)-\sum_i c_i$. The cost estimate might lose an extensive amount through correlations. The exact missing term is $H(p)-S(\rho^+)-\sum c_i$, the difference between sequential and fully conditioned entropy increments. A direct attack should measure that difference before replacing the signed state by a classical law. Neither a bound at the required scale nor the remaining Bell eigenvector statement has been proved.
