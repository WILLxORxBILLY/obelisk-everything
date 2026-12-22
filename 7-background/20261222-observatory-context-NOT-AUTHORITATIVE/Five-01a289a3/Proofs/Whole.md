# From the first difference to a physical record

> Two fields meet at a boundary. The dualities emerge.

What can an encounter leave behind that another encounter can use? Consider two histories that differ in one reply no longer visible. A later question can ask for it indirectly. Another system can carry a reference to it. A reversible return can be required to undo its loss. Several reports may have to come from the same physical preparation. Each demand gives a different lower bound. We can derive them by changing what the next encounter is allowed to do.

The opening formulation is the starting point. The reductions below are my synthesis. For the chronological proofs and corrections see [Otherness](#book/ProofO), [joint records](#book/ProofJ), [prior art](#book/ProofP), [COPY](#book/ProofX), [ONE BIT](#book/ProofB) and [CLOCK](#book/ProofC). The additional proofs below restore arguments lost by starting from the final answers.

## 1. Derive the third, then ask whether it exists

Suppose a probe $p$ returns the bit $r_a(p)$ when it encounters $a$. Hide every probe that says yes to $a$. A replacement for $b$ must agree with $b$ wherever we can still look. Require also that restoring any one hidden probe detects the replacement. On exposed coordinates it has value $r_b(p)$ and on hidden coordinates it has value $1-r_b(p)$. Thus its only possible profile is
$$r_c=r_a+r_b\quad\text{over }\mathbb F_2.$$
An actual $c$ exists precisely when that row occurs. Two participants with the same row are still possible. [The one-mask and classification proofs](#book/NewO) separate row closure, anonymous realization and the price of supplying missing participants. Passing to formal sums makes the required row available by construction and erases the original existence problem.

Add symmetry and zero self-reply. Formal sums carry an alternating pairing $B$ by bilinearity. Its radical consists exactly of expressions invisible to all probes. In the quotient $T_a x=x+B(a,x)a$ is an involution preserving $B$ because the cross terms cancel. Conjugation carries $T_b$ to $T_{T_a b}$, so when $B(a,b)=1$ the word $T_aT_bT_a$ implements $T_{a+b}$. A demanded row, a resident participant and an executable transformation can agree on every probe while requiring different resources. [Derive transport, signs and lifted products](#book/MainTransport).

## 2. From a meeting to arbitrary continuations

For each history $h$ record the probabilities $F_h(w)$ of every allowed future word of commands and outcomes, including termination. Include legal domains as tests. For deterministic transitions a proposed label $q(h)$ is an exact record with its own updater iff equal labels have equal current replies and successors with equal labels for each command. Necessity follows by running the decoder and updater. Sufficiency follows by defining both on representatives and inducting on word length. Equality of all future replies satisfies this criterion by prefixing a command. It gives the coarsest partition because every valid label determines all replies.

For stochastic reports use unnormalized rows. After command $a$ and outcome $y$ the residual row is $w\mapsto F_h((a,y)w)$. Its empty-word value is the probability of that branch. Division only makes sense on a positive branch. Prefixing preserves linear relations between rows by evaluation on each suffix, so it induces a linear update on their span. Every linear realization maps its reachable states onto these rows, hence its dimension is at least their rank. The span attains the bound as a linear system. A positive or quantum realization is another existence problem, exactly as for the missing third. [The realization theorem and stopping test](#book/MainCarrier) develop this step.

P040–P041 and C039–C042 supply a decisive qualification. Two records can give the same eventual answer but disagree on when the first event occurred. Adding its time to $w$ refines the partition. For a group clock with visible function $f$, equality of future reads of $g,h$ under unrestricted right multiplication means $f(gx)=f(hx)$ for every $x$. Substituting $y=hx$ shows $gh^{-1}$ lies in the left stabilizer of $f$. A restricted menu may leave a larger equivalence class. [The clock proofs](#book/NewC) derive separate periods for endpoint, crossing and coherent return. [The prior-art supplement](#book/NewP) works out the index and the cost of erasing bounded returns.

## 3. Why a missing joint test changes the foundation

Suppose each of $n$ bits can be read separately. The individual is identified. For a distribution, the uniform laws of opposite parity agree even on every proper subset. A free omitted bit pairs each completion with one of opposite parity. Full parity distinguishes them with certainty.

Take the matrix $M$ whose rows are outcome indicators of allowed tests, including the constant. A target expectation $g$ is determined for every law iff $g$ belongs to the row span. Sufficiency is linearity. Otherwise take a null vector $v$ with $g\cdot v\ne0$. The constant row makes its positive and negative parts have equal mass. Normalizing them gives two indistinguishable laws with different targets. [The support proof](#book/MainSupport) derives the minimum size of such a witness. [COPY](#book/NewX) shows how integral cancellation on balanced cuts forces a cubic obstruction on triangles. [The probability calculations](#book/NewProbability) show how delayed noisy tests change the rank and dimension bill.

Projecting a feasible set onto each coordinate loses constraints between coordinates. In X003–X012 perfect correlations force operator identities on the same support. In B005–B016 different commands must act on the same states at the charged cut. Choosing a mixture after learning the question can solve the projected problems while violating both preparation rules.

## 4. Compute four prices on the same labels

Choose the Pauli realization of the binary pairing. Now $B$ determines the commutator sign. A sign does not fix the phase of an ordered product, and a commuting line need not have the required positive calibration. [The algebra proof](#book/NewAlgebra) derives these distinctions and the Petersen correspondence. Work in eight binary dimensions, hence four qubits.

* **Identify an individual.** Eight independent probe bits suffice by nondegeneracy. Fewer binary answers leave fewer than 256 transcripts even with adaptive choices.
* **Identify every population.** The 255 nonconstant characters and normalization are an orthogonal basis. Omitting one leaves the two laws proportional to one plus or minus that character indistinguishable by the others.
* **Answer one delayed question with two local records.** For a separable source and dimension 16 per writer, the sum of absolute parity strengths is at most 15. A partition into seventeen commuting classes attains strength $1/17$ on all labels. Correctness is $9/17$. [Derive the bound and schedules](#book/NewDesign). Organizing the labels into triples takes 85 unrestricted settings. Requiring activity under a single form raises the weighted optimum to 90 and the uniform optimum to 170.
* **Preserve sharp tests on an unknown input.** Two classes sharing $k$ independent generators require a coherent block of dimension $2^{4-k}$ with free classical flags. Yet when common questions must be perfect, the best equal success on exclusive questions in the two-writer task stays at $3/4$ for every $k<4$. [The general tradeoff and equality cases](#book/NewLaw) extend this to many classes with the same pairwise intersection.

The source of the difference is explicit. The $2^k-1$ common characters consume that much of the strength budget. They remove exactly the same number of questions from **each** family. The ratio stays constant. In the sharp experiment the same common generators split the Hilbert space into $2^k$ sectors. What cancels in a ratio still divides a dimension.

## 5. An endpoint, a reusable apparatus and a reversible history

For a deterministic map $f$ on a finite set, implementing a step injectively while displaying $f(x)$ requires at least $\max_y|f^{-1}(y)|$ auxiliary labels. Numbering each fiber attains it. For a command word $w$ the same bound applies to the composite $f_w$. When the apparatus must respond online, a numbering picked after seeing $w$ may be unavailable. [The worked common realization](#book/MainPlates) starts from 136 charges, couples eight restorations to four clock histories and derives 8, 16 and 32 observable states. Holding the 32 states fixed, changing the commands gives 32, 304 and 108,240 reversible slots at horizon seventeen.

With a quantum record the inequality depends on what crosses the cut. If a classical message $X$ is decoded using memory $M$ and a pre-existing reference $R$, the extra information is $I(X:M\mid R)=S(M\mid R)-S(M\mid XR)\le2\log_2\dim M$ by the two entropy bounds. With classical conditioning registers the lower conditional entropy is nonnegative, giving a single logarithm. [The shared-cut proof](#book/NewJ) treats the actual joint-record source and matching protocol.

Repeated use adds a further cost. On a fixed dimension $D$, $\log_2D-S(\rho)$ is relative entropy to the maximally mixed state. A unital channel preserves that reference, so contraction cannot increase the quantity. Conditioning on a report, changing the dimension or discarding a record changes the argument. [The five-command derivations](#book/NewB) track the charged states, correction to the four-level claim and difference between finite peak and initialization. The prefix lower bound at seven reports is $26/27$ bit in its stated model. Physical distinguishability invisible to the report cannot simply be substituted for the report likelihood ratio.

## 6. The physical question turns the map around

Thus far we chose an instrument and found the smallest surviving record. Reconstruction asks which instruments or geometries could have produced the record. The measurement map may be nonlinear. In the three-frame problem a loop unitary $H$ enters Gram positivity through $H+H^\dagger$. Orientations erased by this projection survive in transported operators. In the Lorentzian bracket model a null reading gives the square of a linear functional. Equality for two sources means each ray annihilates either the sum or the difference. The nonlinear ambiguity becomes a covering problem by two hyperplanes.

For the specified four-dimensional bracket and pooled comparator the independently derived responses satisfy
$$
-A''(0)=\operatorname{Ric}(k,k)=-\frac{9\ln 2}{2}\,(h_2\circ p)''(0).
$$
Both use the same rotation rate. There is no extra entropy–area postulate in this calculation. Changing the detector can change the coefficient. [The optical derivation](#book/NewOptics) proves the exact reconstruction distance $N-6$ for the indicated rays. [The physical comparison](#book/NewPhysics) separates this model from a general tidal screen and the additional data required to reconstruct it. A common threshold or an isotropic screen is an additional hypothesis. Broader gravitational conclusions must retain their hypotheses.

## 7. What the reduction preserves

Given admissible objects $x$, observations $F(x)$ and a demand $G(x)$, the demand can be answered from those observations iff
$$ F(x)=F(y)\Longrightarrow G(x)=G(y). $$
Define the answer on each attained observation using a representative to prove the reverse implication. In a linear experiment this becomes a kernel inclusion. For a history it must survive every legal prefix. For a shared source it must hold on the correct set of joint states. For a physical implementation the resulting map must have a legal realization. For robustness the images of cases requiring different decisions must stay separated after the allowed errors.

The question about the emergence of dualities now has a restricted answer. The pairing gives two roles, participant and probe. A separating finite alternating quotient identifies the space with its dual. That identification follows from the comparison law and quotient. Neither a particular quantum carrier nor a time direction nor a gravitational field follows from the opening sentence alone. The positive results come from deriving what each additional experiment forces, then exhibiting a carrier that meets it.

[Earlier full synthesis](#book/MainRoot) · [Scope and reproducibility](#book/NewAudit)
