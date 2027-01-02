# Core concordance XXXII — derive the clean center oracle, and prove when uncalibrated phase kills its quantum advantage

2027-01-02. Follow [XXIX](ATTAINABLE-JOINT-FUSION-MEMORY-238.md), [XXX](OPTIMAL-CHARGED-CENTER-ACQUISITION.md) and [XXXI](COHERENT-SHARED-INPUT-ACQUISITION-8.md). Those proofs established 238 independent reachable categorical distinctions, fourteen optimal classical vector settings and eight optimal coherently accessible vector-oracle calls. We now attack the actual bridge: when does the mod-four action supply that oracle, and what changes if a physical implementation preserves the labels but has no calibrated phase reference?

## 1. Exact reversible reduction of the mod-four kernel to the vector oracle

In the fixed-grade fiber, apply a known reference inverse lift to bring the action into its kernel I+2X. The reference operation is separately supplied and must be charged if it is physical. The kernel on a center label is exactly

    (I+2X)(x+2z)=x+2(z+Xx) mod 4.

The two low/high binary digits are here derived from pointed fusion carry, not an imposed probability model. Since M=JX, changing the high coordinates by the known polarization J gives (x,z) -> (x,z+M x). This is exactly the vector oracle of XXXI, with no hidden history tape. In a coherent label representation one can duplicate the common low x in two work registers by reversible linear copying, act on both charts with the shared command, transform their high coordinates, and reverse the low copying. This means duplicate basis *labels* coherently, not clone an arbitrary quantum state. The known coordinate changes between actual E/U B and the common grade bank are invertible binary maps.

Thus if the actual carrier supplies **phase-clean coherent transport of center labels**, the single shared residual invocation realizes the exact oracle, and the eight-query theorem applies. This is a proof of the reduction from a conditional coherent categorical label action, not proof that a categorical functor is physically implemented by such a reversible label carrier. In a physical topological interpretation coherent superpositions of sector labels may require an accessible total-vacuum encoding (e.g. pairs g,-g) and allowed transport across branches. Those are extra resources, not consequences of the fusion rule.

By contrast, any device interface whose outputs and continuations factor only through the grade map is exactly blind to the entire residual group. Equal grade actions remain equal under every grade-only composition. XXIX provides concrete nonzero kernel words in both charts, so no suite of grade-only tests can derive all center differences. This is a force obstruction, not an assertion that more ordinary comparisons will eventually reveal the missing state.

## 2. Sharp phase-reference separation: stable unknown phase alone destroys the forward-only eight-call advantage

Suppose the actual same source implements the correct vector transition on labels, but with an arbitrary stable phase depending only on its common low input:

    U_(M,θ) |x,z_E,z_U> =
        exp(i θ_x) |x,z_E+M_E x,z_U+M_U x>.

There is no access to the unknown phases. The function θ is fixed across all calls; this is a more favorable hypothesis than fresh uncontrolled drift. Permit arbitrary coherent computation, ancilla, measurement and adaptive controls, but only forward invocations of this source. The phases are unrestricted independent scalars indexed by x. Then the exact worst-case number of invocations to recover M is **14**, not eight. This applies even if all phases are stable and all label outputs are exact.

Proof. Purify any strategy. Expand its t-call pure final state as a finite polynomial in the independent scalar phases:

    ψ_(M,θ) = Σ_m exp(i Σ_x m_x θ_x) ψ_(M,m),

where m is a nonnegative occupation vector, Σ m_x=t. The coefficient is the sum over all computational paths whose query input labels have that occupation. Query response labels and other registers may remain fully coherent; no measurement is assumed in the expansion. Average over all independent θ_x as a mathematical indistinguishability device. Distinct occupation characters cancel by orthogonality, leaving ρ_M=Σ_m |ψ_(M,m)><ψ_(M,m)|.

If the protocol succeeds exactly for every θ and every attainable M, these averaged states must have pairwise orthogonal supports. Take any nonzero coefficient ψ_(M,m). For t≤13, the support of m spans at most thirteen shared grade directions. By XXX, there is a nonzero feasible residual K in at least one chart that vanishes on all those directions, with the other residual unchanged. Every oracle response along every path of this occupation sector is identical for M and M+K. Therefore ψ_(M,m)=ψ_(M+K,m) is nonzero. The averaged supports overlap, contradicting exact recovery. The proof allows arbitrary postselection outcomes if the full protocol must succeed exactly without an uncharged failure flag. Randomized controls are covered by purification.

The fourteen-setting classical protocol of XXX ignores all these phases and attains the lower bound. More arbitrary stable phase depending on the entire input (x,z_E,z_U) can only make the forward-only model at least as difficult, and fourteen classical calls still suffice because the labels are correct. Thus this is a sharp **phase-reference theorem** for the same exact 238-bit generated group, not a claim that any noise erases every conceivable quantum advantage. In particular, stable phases with access to inverse calls are a different oracle model.

This uses mathematical averaging over nuisance phases solely to prove impossibility of a uniform exact protocol; it does not stipulate probability as part of Obelisk's primitive derivation.

## 3. Two-call coherent cleanup with true inverse and exact phase cancellation

Let U act on the binary label carrier by the exact permutation above but with arbitrary stable phase of the entire input. Assume its actual adjoint is independently available, acting on the same carrier and same implementation. Insert the known controlled diagonal character Z_y of the high coordinate. Then

    U† Z_(y_E,y_U) U Z_(y_E,y_U)
        |x,z_E,z_U> =
    (-1)^( M_E(x,y_E)+M_U(x,y_U) ) |x,z_E,z_U>.

All unknown input-dependent phases cancel, and the high-coordinate carrier returns exactly. This holds with y_E,y_U in superposition and with any entangled spectator input, because it is a basis operator identity. The ordering written is right-to-left; the first character removes the original high-coordinate phase, U exposes the shifted row, the second character compares it, and U† uncomputes the source action. Fourier transform the response controls to convert this phase oracle to the vector XOR oracle of XXXI.

Thus two actual invocations (one forward, one true inverse) suffice to implement a clean logical query uniformly for arbitrary stable phases, without measuring the orientation. **One forward invocation cannot implement a reusable clean oracle uniformly in this class:** if it did, eight repetitions of that exact simulation would violate the fourteen-call forward-only theorem above. This is a sharp two-call conversion cost under the stated true-inverse interface. A one-call inverse-only conversion is likewise ruled out by uniform sign reversal of the arbitrary nuisance phase, since the residual label permutation is involutive. This does not prove that every mixed forward/inverse *identification* protocol needs sixteen calls; the eight-query clean routine gives a sixteen-call upper bound, while fourteen incoherent forward reads also remain available.

If the phase-free coherent implementation is already calibrated, the exact eight-invocation theorem holds. Without that calibration, the direct echo construction costs sixteen actual uses, so does not beat the fourteen-call classical protocol on raw invocation count. Any stronger practical advantage must establish a cheaper stable coherent phase reference, or an amortized mixed-query theorem. This is a substantive boundary rather than a moving resource definition.

If the reconstructed inverse differs in operator norm by ε from the true adjoint at each call and the forward map is exact, telescoping yields total state-vector deviation ≤8ε after eight logical queries. For the ideal exact readout, erroneous output probability ≤min(1,(8ε)^2) in the purified coherent unitary model. For general noisy channels the appropriate separate diamond-norm telescoping bound applies instead; a classical matching endpoint is not evidence of a small coherent error. No device calibration is performed here.

## 4. Verification, actual peer correspondence and next implementation obligation

The formula for M and the native residue action are pinned in the canonical integration's [center record replay](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ad58868817c2bf97a8beebff2210c243b4f2ea06/canonical/tools/center.py). That replay verifies grade-blind collisions in the actual compiler, not a physical center operation.

Exact host arithmetic on dimension-four norm-zero forms and arbitrary stable fourth-root input phases checked 131,072 forward/inverse echo basis triples. On the degree-sixteen hyperbolic kernel, 256 deterministic seeded thirteen-setting occupation menus each produce a nonzero invisible residue, minimum kernel dimension two, in accordance with the all-size proof. These are reproducible controls, not statistical grounds for the universal theorem.

This analysis explains in one precise interface why the wider research fronts are load-bearing:
- The original F09 defect separates hidden phase/continuation information from visible return. Here grade-only return is blind, and a real inverse restores more than a returned label.
- [Master VII](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7e2f3f98dc3aed90596c6a89b8a0b370cf7772ec/new/master-unification/continuity/SPLIT.md) distinguishes retained phase dispersion from escaped energy information; the nuisance phase theorem is a distinct deterministic control obstruction. Both show that an endpoint average does not supply reusable coherent phase.
- [Quaternionic locator simulation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/98bc101efa050e4caf54cbd1fbd3361cdb5d3b3a/new/quaternionic-descent/LOCATOR-CIRCUIT.md) explicitly requires anchored physical probes and a stable inverse to uncompute an unknown operation. Our exact prospective center echo needs the same source assumption. A grade-returned substitute or a different implementation may fail even when all unsigned data match.
- [Papers 24](https://github.com/WILLxORxBILLY/obelisk-everything/blob/47f4e89be9223e32ebb7bde9864956be84eb6209/new/correspondences/24/Echo.md) derives coherent exceptional supply conditionally from repeated otherness and finite reversible closure. It may furnish the missing center transport, but only after proving actual controlled label access and phase cleanliness.
- The encounter-boundary result and Blueprint36 show why neither an algebraic history nor a correct returned comparison bank forces physical source identity or grouping. The true inverse must be a verified same-carrier operation rather than a nominal repeat.

The highest leverage engineering/mathematical target is now much narrower: prove or implement clean controlled center-label transport from the actual native .obl/charged quarter/port interface with its explicit source and sector constraints. Establish whether the accessible common x menu and the authenticated phase reference give the clean reversible oracle, or only the forward-phase-obscured one. The exact resource consequences are eight, fourteen, or a separately priced mixed-inverse problem depending on that answer. The quantum advantage is falsifiable and does not rest on enthusiasm. 
