# Overlapping stars under one powered trace

**The full complex pair shell now has a certified strict separation $G_2<W_2$ for every $r\ge51$, improving 53.** The least dimension remains open. [Finite proof](Proof.md#8-finite-improvement-and-the-full-pair-shell) · [Threshold arithmetic](Threshold.lean).

**The unrestricted upper bound improved.** In the scaled single-component normalization, the signed norm is below **1.576322**, down from 1.60576. The squared upper bound is **2.484791047684**, down from 2.5784651776. The product lower limit is $1/e=0.36787944\ldots$ in squared units. Neither equality nor a persistent advantage has been proved.

[Interactive explorer](index.html) · [Derivation](Proof.md) · [All 32 words and 20 resource definitions](Dictionary.md) · [Audit](audit.txt) · [Verification script](verify.sh)

![Four-face certificate, overlap ablation and physical controls](figure.png)

Panels 04 and 05 use selected, equally spaced samples. The horizontal labels give the actual dimensions and iteration counts. The physical tests start from seeded random vectors. The two ceilings refer to the same normalization.

![Dimension comparison](threshold.png)

## 1. What the record forced

For a physical response matrix $X$, take the signed cube adjacency $S$ normalized by $\sqrt r$. Its signs may be taken from the state. A three-step walk to a neighbor either backtracks or detours around a square. Consequently the same scalar has both a spectral and an edge reading,
$$
 \tau X(S^3-3S)=-2E_e t_e w_e,
 \qquad t_e=(1+\#\{\text{negative squares through }e\})/r,
 \qquad w_e=\sqrt r\,|\langle P_e\rangle|.
$$
The shared multiplier cancels this scalar. The remaining allowance depends on how the squares meet at vertices. A variance identity makes it possible to combine all four-dimensional faces. The signed response also has a physical penalty from the paired configurations exchanged by each Pauli star flip.

For the externally sampled signing $\sigma$ let
$$
 D_\sigma=0.38612-\tau P(S_\sigma)-E_e R(t_{\sigma,e}),
 \qquad \alpha=2/2.067302670 .
$$
The [two polynomials and normalization](Proof.md) are fixed. They do not depend on the dimension, state or power. The result includes
$$
 D_\sigma\ge 0.159722798\, E_x\operatorname{Var}_{e\ni x} t_{\sigma,e},\qquad
 J_h\le E_{\sigma\sim\nu_h}(1.576322-\alpha D_\sigma)^2 .
$$
The distribution $\nu_h$ is exactly proportional to $\operatorname{Tr} T_\sigma^{2h}$. The two-signing proof in §6 eliminates the mismatch between the externally sampled signing and the signs of the responses. It preserves the [previous conclusion about Q](../Proof.md) and the [disjoint-star reduction](../Window.md) at $h=Mr\lceil\log r\rceil$. The [earlier shell argument](../../../../../Cover.md) transfers the amplitude estimate to the asymptotic uniform-edge normalization. The earlier equivalence uses an asymptotic error.

**Evidence.** Two independent tree choices and counting algorithms give identical [seven-field tables](walks.txt) over 131,072 switching classes. [Twenty whole-cube controls](global.txt) check exact integer powers against the face formula, including the variance, for four sign families in each of dimensions 4 through 8. [Pauli controls](states.json) use the full 65,536-dimensional vector for 16 qubits and both sign choices at eight iterations of each of three experiments. They use floating point. The analytic estimate is uniform.

## 2. What it did NOT force

* The [prior three return counts](../../../../../../../Proof.md) do not determine the new price. At $r=5$, records 121 and 122 both have $(352,1536,3584)$ and different prices, 0.353047790 and 0.358797283. Their fibre contains eleven different prices. These are face evaluations inside a linear average.
* Row 435 costs 0.439360424 in the limit without the overlap constraint. The corrected price is 0.386119491. Assigning that row independently to every face violates the vertex variance inequality.
* The four nonnegative losses of §5 cannot alone be uniformly large enough for the conjecture. The product example gives a limiting upper estimate of 0.748805 for their sum against a required 0.969791. It does not falsify an assertion restricted to the powered eigenstate ensemble.
* At $r=5$, after 64 updates by $I+T$, the three signed expectations are approximately 0.748006, 0.617602 and 0.455840. These are finite trial states. In particular the flat trial exceeding $1/\sqrt e$ does not give an asymptotic advantage.

The window, four-face record, auxiliary prices and two-point tests are supplied choices. The [history index](history.txt) streams the session's recorded user and assistant messages through this pass, including 53 user-role records with context and 45 final answers. The [prior synthesis](../Grounding.md) connects the public-record LP, cocycle, full shell, power pressure, filters and joint states. This is targeted verification of the present argument. It makes no fresh all-session census claim.

## 3. Exact minimum repair

With the triple fixed, rank the seven-field records in that fibre. Eleven symbols suffice for every fibre. The 11-way collision forces eleven, or **four binary bits** in a fixed-width code. This is an exact recovery cost on the enumerated domain. It is distinct from the cost of merely testing an upper inequality. Under a uniform law on those eleven choices, conditional Shannon entropy is $\log_2 11$ bits. A different law has a different entropy.

[Repair.obl](Repair.obl) refutes recovery on the old record and proves it with the extra slot. [Core](native/pressure.out.json) finds four probes and [Local](native/overlap.out.json) finds eleven symbols. The Core quantum control reads one half from a two-outcome qubit. The sixteen-qubit controls are computed separately in [physical.py](physical.py). [Bound.obl](Bound.obl) checks 1,992 comparisons by 50-column binary carry propagation using other and change. Python supplies cleared signed terms, the native program checks final carries, and Lean verifies the listed integer inequalities and their implication over a continuous interval.

**Grounding.** [Runtime conformance](bridge.txt) covers all 32 words. The [registry replay](replay.txt) matched all 224 captured sources and receipts, yielding 3,936 judgments. The three additional incoming programs are Generated, ThreeToggles and During. The [interactive explorer](index.html) includes every receipt and definition. The [earlier source map](../Grounding.md) and [replayed gravity calculations](compass.txt) preserve the distinct models. A two-symbol memory can retain a lost distinction. Equal visible columns can forbid stochastic divisibility. A specified fusion rule can lose invertibility. Cubic lattice turns, angle acceleration and the 56 likelihood products at three draws require their own input sets. Five velocities leave one curvature direction in the shear experiment. A trace reading restores rank 20. None supplies a bound on Pauli signs. Here the extra reading is an incidence count, the orthogonality is that of the cross Gram polar factor, and the disturbance is the physical star flip. The [prior pointer calculation](../Proof.md) handles measurement backreaction separately. Evaluating a short walk polynomial takes polynomial time in explicit graph size. This says nothing about efficient computation of the powered trace from the dimension alone.

**Verification boundary.** Run `bash verify.sh` in this directory with the installed workspace binaries, Python with NumPy and SymPy, Node, sips and the existing Lean libraries. [Probe](Probe.lean), [Atlas](Atlas.lean), [Integrated](Integrated.lean) and [Threshold](Threshold.lean) have 29 axiom reports, all standard or axiom-free. All checks use single-file Lean 4.36.0, one thread and warnings as errors. [The script](lean.sh) writes local outputs only. The spectral theorem application, Pauli representation, rotation, table completeness and combinatorial double counting are outside the formalized portion. The [DOM check](browser.txt) covers 4,482 face views and 24 state views. The static image was also inspected. Discovery scripts such as opt.py were used to choose candidate prices. Only the rational certificate enters verification.

## 4. Next foundational reduction

The signing-only term costs little at the flat endpoint. A successful argument must discriminate physical states even at fixed signs. The sharper inequality in [§6](Proof.md) keeps the paired loss, the rotation slack and the off-diagonal response in the sampled eigenbasis. It already cancels the wrong-sign mass without a limiting argument.

An exact remaining question is whether the leading **eigenstates** under the powered weights can sustain $|\langle T_\sigma\rangle|>1/\sqrt e+\epsilon$ with nonvanishing mass for some fixed $\epsilon>0$ along a subsequence. The previous power concentration and bounded norm make this equivalent to a persistent subsequential excess. The strongest direct test suggested here is to impose the eigenstate equation on pairs of overlapping flips in the same Y-basis amplitude vector. The single-flip loss discarded the relative phase between the two orders. The product obstruction in §7 shows exactly why an unconditioned lower bound on the four losses would fail.
