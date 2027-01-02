# What comes back and which source performed it?

## 1. Forced return, including a private reset branch

The six-contact factory of [Six](Six.md) has a stronger branch. Pick **only y live in the final projection**, so x,z are tested for minus. Prepare x as an actual probe of a fixed known parity r if desired, or as a live block giving a random r. Match the live y report to r. The accepted hidden action, apart from reporting factors, is
$$ K_{101}=\frac{\mathrm{tr} A\,\mathrm{tr} B}{4}(BA-AB)^2
=-\frac{\mathrm{tr} A\,\mathrm{tr} B}{4}\det(BA-AB)\, I.$$
The first equality is the two equal middle histories in Six. The second follows because a traceless two-by-two matrix squares to minus its determinant times identity. This branch restores the original private qubit exactly, including its reference. The success condition on the chosen parity is precisely two nonzero traces and a noncommuting pair. For unitaries the commutator difference, up to a global phase, is an imaginary quaternion, hence invertible if nonzero.

**Apply it to the actual obstruction.** At [47f4e89b](../24/Echo.md), $A=(1+2i)/\sqrt5,\ B=(1+2j)/\sqrt5$ in unit quaternions, independent of parity. Thus $C=BA-AB=-8k/5$ and $K_{101}=-64 I/125$. In this special case use fixed even probes for x,z. Every y report uses the same A,B, so no report matching is necessary. A six-call attempt returns the exact cat and restores the private state with probability

$$\boxed{4096/15625=0.262144.}$$

With matching required, the probability for this setting alone is half of that. Failed attempts may change the private state. A successful reset is relative to the start of **that attempt**. No claim is made that arbitrary prior failures have been undone. This result coexists with the impossibility for every positive word. Coherent sums with opposite signs fall outside that proof.

For any fixed hidden qubit, on paths with matching reports every Walsh coefficient is a scalar multiple of a unitary. Three occurrences of each letter give a common phase multiplying a real quaternion sum. This prevents the successful fine labels from learning the starting memory. It does not make the conditional unitary the identity. The factory selects and returns a data resource even when the memory changes.

## 2. What must be independently supplied

Source has three possible meanings.

| Requested continuation | Result |
|---|---|
| Same exposed data wires, including all references | Exact projectors by the four corrected pair reads |
| Same private state on success, including all correlations | Exact on the stated scalar branch. Universal guarantee impossible |
| Same underlying material carrier throughout | Indistinguishable replacement remains possible |

Suppose all four hidden updates equal the same unitary V, independent of the data. The ideal sharp contact is already coherent, while the private update after n contacts is $V^n$ independently of all decisions. Choose V with an irrational eigenphase difference. No positive n returns an arbitrary entangled private input exactly. Postselection on accessible systems cannot alter this. A coarse mixture cannot equal the identity channel unless every positive-weight refined channel has that same Choi ray. Zero contacts fail by the paired-state obstruction. Thus even heralded exact **universal private restoration** is impossible. This also explains why paying for direct physical reversibility would change the result.

## 3. F16 collision and minimum separating information

Fix all requested preparations, selective outcomes, interventions and return wires. Compare a resident execution with another in which a hidden swap transfers the complete incoming state to an isomorphic carrier, performs the same instrument there, and reverses the swap before any exposed cut. The spare starts independently and ends in the same state. This is transfer with a spare, never copying an unknown quantum state. All exposed completely positive branches agree on arbitrary extensions. Induction on the classical decision tree gives identical probabilities and conditional outputs, including stopping times and failed attempts. An additional occupancy flag in a protected apparatus can distinguish the two worlds by definition of the alternative, but it is outside this interface. Equivalently one may realize the same private-qubit channel on a different physical implementation. The hidden dimension in the theorem bounds retained information at contact boundaries. It does not name the material carrier inside a contact.

In the two-world class the empty additional record fails, and one independently located binary reading with disjoint support suffices. Any *exact* finite decision needs disjoint support of the records for the two alternatives. On equal priors the best possible accuracy for the unmodified visible interface is 1/2. Without an independently trusted placement the binary witness can be routed through the same replacement. This is a sharp information statement for two alternatives, with no finite whole-trajectory claim. See also the stronger intervention and timed access models of Master VII and Quaternionic descent in [Sources](Sources.md).

## 4. Next question

The hidden dimension and stationarity contract cannot be certified by any finite prefix of these public comparisons against all larger machines. Counted process memory, physical locality during a contact, and literal identity must have independent evidence. Numerical simulation and a passing native judgment establish none of them.
