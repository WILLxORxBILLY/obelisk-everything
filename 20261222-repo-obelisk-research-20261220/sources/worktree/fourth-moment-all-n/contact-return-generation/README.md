# When can two contacts build the Clifford experiment?

[Interactive instrument](instrument.html) · [Three-pass certificate](Echo.md) · [All-history theorem](Access.md) · [General feedback](General.md) · [Factor theorem](Proof.md) · [Odd periods](Periods.md) · [Noise](Noise.md) · [Verification](Evidence.md)

![Exact charge motion and reset ranks](Access.svg)

**An arbitrarily long classical record of the original two directed contacts can hide the difference between one active qubit and nine. Yet on the calibrated nine-mode device, keeping just the first switch coherent lets the second remain fully measured and prepares a common ray in the optimal nine reads. Both switches are needed for the whole frame to act on arbitrary unknown inputs in this menu.**

The [previous question](../overlap-01a283f2/README.md) was whether contact and return can themselves generate the common preparation, grading and access to continuations. There are two quantifiers. Such contacts **exist at every finite size**. The isolated contact laws do **not** compel that size. The missing variable is how the same carrier is passed from one action to the next, including what remains coherent.

## The decisive calibration experiment

**The single coherent switch can also certify the window.** Starting with a full-support state, run the second directed contact followed by the first coherent switch, $n$ times, recording $x$. Reverse their order for $n$ steps. The expected responses are the reversed list with every sign negated. Apply the first charge phase. Run the forward sequence again. Now only the first sign of $x$ should flip.

[Probability one for this joint event is equivalent to the operator window below](Echo.md). Matching the first two passes implies that all earlier measured effects are projections. The third tests how the charge moves their joint sectors. The one-qubit impostor passes the backward match but fails the final comparison with certainty for $n>1$. The result needs neither a second coherent switch nor a pre-existing pure reference. At $n=9$ this is a trial with 27 binary readings. With uniform input and true joint failure $e$ it forces $d^2\ge 4^9(1-7080e)$. Finite sampling and exact population identities are distinguished in the proof.

## 1. What is forced

A normalized compatible contact consists of directed matrices $N,M=N^*$ with $N^2=M^2=0$, $NM+MN=I$. The earlier [nilpotent calculation](../../gamma-half-01a2913b/Report.md) obtains $M=LNL$ from $NL+LN=I$. The charge is $A=NM-MN$ and the switch is $R=N+M$. The switch interchanges the two charge sectors. One such contact generates only a two-by-two algebra. The compatible metric and coherent use of the switch are operational inputs.

Take two contacts $(A,R)$ and $(B,S)$, one common carrier, and put $T=SR$, $B_j=T^jBT^{-j}$. The following finite set of comparisons suffices.

$$AB=-BA,\qquad [A,B_j]=[B,B_j]=0\quad (1\le j<n).$$

The products of the earlier outcome projections form successively halved sectors. The translated charge flips supply equivalent corners. Together they generate an internal $M_{2^n}$ with explicit matrix units. Its common logical vacuum, grading and Clifford letters follow from the corners. No initial tensor decomposition, known pure state, odd period, or pre-labelled occupation rays enter this implication. [Nonperiodic theorem](General.md)

The same size has three equivalent definitions for any finite-dimensional complex operation algebra. It is the largest number of internal qubits, the largest lag of an exact first reversal following commuting comparisons among internal devices, and the minimum power-of-two valuation among the simple block sizes. [Proof of equivalence](Proof.md)

## 2. What is not forced

The [bare field predicates](../../../obelisk-v7/core/Obelisk/Primitives.lean) and a single linear contact supply no second embedding. Even when two compatible anticommuting charges are given, take the identical $A,B$ and replace the switches by $R'=B,\ S'=A$. The resulting algebra has one active qubit. In both the small and large devices a directed contact reports the incoming charge and flips it. Switching to the other charge gives a fair bit on every vector in the known sector. This is an exact collision for **all finite adaptive directed histories and every initial density**, including identical histories under charge phase interventions. The devices differ in their unobserved output states. [Proof and separating B–R–B experiment](Access.md)

For a second collision, two qubit reflections realize an odd orbit with the last comparison anticommuting even though the earlier signs do not satisfy the required relations. The [explicit latitude construction](Periods.md) prevents removing the signed-comparison promise from the special prime-period shortcut. An unsigned transition table alone misses interference, as in [closed route 68](../../../obelisk-v7/OPEN.md#L4162) and the 320 signed controls in [controls.log](controls.log).

## 3. The sharp repair

Count coherent switch **types**. Both directed instruments and the charge phases are available. No independent ancilla, fresh quantum reset, arbitrary coherent sums or external unitaries are allowed. For the calibrated delayed family at $n\ge3$ the thresholds are exact.

| Accessible switches | What is achievable |
|---|---|
| Neither | Starting with the uniform state, every conditional output has rank at least $d/2$, even with postselection. |
| $R$ alone | One common logical vacuum from every input, in exactly $n$ binary reads. |
| $R,S$ | All $2n$ Clifford letters by executable unitary words on an unknown input. One switch permits a unitary word span of dimension at most 16. |

**One round** uses $S(I+tB)/2$ with recorded sign $t$. Apply $A$ on a negative answer, then apply $R$. Both branches fix the leading charge and carry every earlier fixed charge one position. This is a constructive reset algorithm. It preserves the required support for each history independently. The reversal experiment certifies exactly these relations with the same access and a faithful test input.

**Return to the previous extremizer.** Choose the calibrated minimal period-19 realization. In the translated frame $Z_i'=A_{i+1}$, $0\le i<9$, five rounds fix the last five occupation bits. The support is $P=I_{16}\otimes|00000\rangle\langle00000|$. More generally after $k$ rounds on $n$ modes its rank is $r=2^{n-k}$. Exactly $2(n-k)$ Majoranas preserve that support and the others compress to zero. The preserving ones are trace orthogonal on the sector. Hence

$$G_{ij}=\tfrac12\operatorname{Tr}(P\gamma_iP\gamma_j),\qquad
G=(r/2)\Pi_{2(n-k)},\qquad S=(n-k)r,\qquad \tau(PN(P))=kr/2^n.$$

Here $N$ in the energy denotes the number operator, unrelated to the directed contact matrix. At $n=9,k=5$ the [integer control](controls.log) gives $S=64,\ \operatorname{tr}G^2=512,\ \tau(PN(P))=5/32$. The formula identifies the support of the prepared uniform-input density. This constructs a known attaining example independently of the [signed-lift upper bound](../nine-mode-rank-sixteen-chirality/README.md). It makes no claim that an unknown logical input survives the reset unchanged.

**Two further consequences.** Under scalar signed commutations, at odd periods 11 and 19 one observed anticommutation forces a full five- or nine-mode algebra. Period 17 has 30 nonzero exceptions. One extra measured product type always repairs the full-rank odd case, and is necessary in the worst case in the raw charge-readout menu of [Periods](Periods.md). This additional result prices new observables, a different intervention from preserving a switch.

For imperfect comparisons, at mean normalized-trace failure $\bar\delta$ over the $n$ delayed tests, [the quantitative theorem](Noise.md) gives

$$d^2\ \ge\ \dim_{\mathbb C}\mathcal A\ \ge\ 4^n(1-8n^2\bar\delta).$$

The proof decodes $2n$ uniformly random bits from word vectors in the operator Hilbert space. It allows arbitrary pair relations outside the tested window. This is a dimension witness with a specified trace experiment, not a representation-distance estimate.

## 4. Next irreducible reduction

The absolute collision between resolved histories is closed with one coherent switch. What remains at the foundation is whether a specified physical interaction **preserves the relative phase between its two directed outcomes**. A classical branch log and a phase-preserving return can have exactly the same recorded charge laws. The former has no such coherent switch in its declared menu.

A concrete next question concerns the minimum interaction time for calibration. For the class of compatible pairs on unrestricted finite carriers, with one coherent switch, charge phases, a faithful density and sequential directed instruments, what is the least worst-case number of directed outcomes in a single exact probability-one test equivalent to the window? The echo gives $3n$. The $n$-read lower bound is for deterministic preparation. Transferring it to certification would require a separate argument.
