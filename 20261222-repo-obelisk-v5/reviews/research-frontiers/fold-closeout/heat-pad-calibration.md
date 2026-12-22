# Thermal pad maps and the blind-test decision

At heat revision `48e62f5`, the defensible worst-case gap against a single exterior sheet is zero. The available thermal evidence allows a pad coupled entirely to the exterior. The sheet then reproduces the complete pad transfer operator at all depths. The prospective new depth was left unread.

## Reciprocal pad model

The temperature vector is (T), and (M) contains the physical heat capacities of the sites (`host.vol/n²` in the simulation). The two connected sealed components have observable heat generators (L_E,L_I). A pad of depth (d) has nonnegative weight vectors (w_{dE},w_{dI}), each summing to one on its finite surface footprint. Let (a_d) be the fraction of deposited heat entering the interior. Define the column

    q_d = ((1−a_d) w_dE, a_d w_dI),    0 ≤ a_d ≤ 1.

With the pad columns collected in Q and diagonal send and receive gains S and R, the maps and impulse response are

    dT/dt = diag(L_E,L_I) T + M⁻¹ Q S u
    y = R Qᵀ T
    H(t) = R Qᵀ exp(t diag(L_E,L_I)) M⁻¹ Q S.

The same spatial weights on send and receive assume passive reciprocity after gain correction. A unit deposited heat increases total heat by one. A uniformly heated body gives its temperature rise before read gain. For pad q receiving after pad p sends, the ungained kernel is the sum of the exterior kernel times (1−a_q)(1−a_p) and the interior kernel times a_q a_p. A finite pulse and read window integrate this same kernel. Operating assumptions are linear small perturbations around equilibrium, negligible pad heat storage, no thermal losses, a sealed interface, and synchronized reads after drive feedthrough subsides. An absolute gain or a physical footprint must be independently characterized for an absolute transient forecast. The pinned grid resolves meridional bins. Modeling a localized pad at one azimuth also requires angular dynamics or a validated axisymmetric reduction.

## Which calibration identifies what

| Reference observation | Information obtained |
|---|---|
| Independently metered heat input and a common known temperature step | Total send gain and common-temperature receive gain, respectively. Both reference operations are insensitive to the partition. |
| Two separately prepared uniform temperature steps, one per face of the same contact or a validated witness fixture | Divide each reading by its known step. The interior coefficient divided by the sum gives a_d. This calibrates reception. Transmit partition follows under verified reciprocity, or from separate calorimetry on the two sides. |
| Two same-pad time readings after an impulse, with independently known isolated-side kernels | Their gain-canceling ratio identifies a_d when the two kernel vectors at those times are linearly independent. If the kernels are calculated from the cone under test, the inference is conditional on that bulk model. |
| A complete two-pad matrix of long-time returns from separate positive heat pulses | A gain-independent test for unequal contact fractions under the stated model. With known gains and volumes the matrix also identifies signed deviations from capacity-proportional contact up to a common sign, subject to the unit interval. |
| Thermal observations restricted to old depths | A depth-dependent fraction at a wholly unseen pad does not appear in these measurements. Predicting its contact requires independently justified depth dependence, calibration of that pad before the scored transient, or a forecast valid across its entire admissible fraction range. |

At equilibrium let V_E,V_I be the component capacities and A have columns (1−a_p,a_p). Removing gains gives K=Aᵀ diag(1/V_E,1/V_I) A. For the two old pads p,q,

    det K = (a_p−a_q)²/(V_E V_I)
    J = 1 − H_pq H_qp / (H_pp H_qq).

Positive send and receive gains cancel in J. A connected single-sheet heat model has J=0 at equilibrium. A resolved J>0 demonstrates two distinguishable compartment weightings in this model. Equal fractions can give J=0 even with interior coupling. To apply this gate with positive readings and bounded uncertainty, require the lower bound on H_pp times the lower bound on H_qq to exceed the product of upper bounds on H_pq and H_qp. Include temperature drift, losses, incomplete settling, gain drift, and detector precision in those intervals. The individual entries must correspond to the same heat law and clock. A warm/cool pulse pair cancels the equilibrium contribution, so this calibration uses positive pulses separately from the subsequent transient test.

For known gains write a₀=V_I/(V_E+V_I). Then K_pq=1/(V_E+V_I)+(1/V_E+1/V_I)(a_p−a₀)(a_q−a₀). Simultaneously reflecting the fractions around a₀ leaves every plateau reading invariant whenever the reflected fractions stay in [0,1].

## Evidence and obstruction

The [pinned two-mode surface fixture](../../../arena/shared_setpoint/surface-terminals.md) gives coherent amplitudes and powers for a driven wave system. Its gain calibration and pad locations do not supply face-specific heat admittances. The [existing heat aperture comparison](https://github.com/WILLxORxBILLY/obelisk-v5/blob/61534ca/arena/fold_memory/aperture/README.md) prescribes temperatures and reads heat on both bulk windows. The [one-pad gate](../one-pad.md) acts on a prescribed scattering contact. None supplies the four thermal plateau observations or a two-face thermal calibration for this pad model.

Set every a_d=0. With zero initial interior perturbation, the interior stays at zero for every admissible drive. Copy the exterior generator, masses, footprint and gains to a single triangular sheet. The two instruments then have identical impulse kernels for every pair of depths, hence identical returns under every finite or adaptive pulse protocol. This rival is the exterior restriction of the sealed cone. The single-field folded table in the earlier mode test used different masses and conductances. That test constrained time rescaling of the folded table. It supplied no constraint on a_d. A strictly positive worst-case pad separation therefore cannot be frozen from the present evidence.

The [exact replay](heat_pad_calibration.py) uses rational arithmetic on the paired surface bins at depths 3/8 and 1/2 under both diagonal conventions. At n=16 and 32 it checks all four port pairs through derivative order four against the exterior-only sheet, checks the reciprocal mixture coefficients, and checks the determinant and reflection identities for 25 fraction pairs per host and mesh. The finite audit uses radial area weights over a fixed-depth band as a verification fixture. The block-diagonal proof holds for arbitrary exterior footprints and every time. These are model checks. [Recorded output](heat_pad_calibration.json)

## Verdict with independent send and receive partitions

Let s be the fraction of a pad's delivered heat deposited on the interior side. Let r be the interior share of the pad's sensitivity to a uniform temperature rise, normalized to its response when both sides warm together. The observed wave pad coefficients are modal amplitudes and cannot be converted to s or r. The earlier heat-window input was prescribed. At each of the two old pads the admissible partitions are therefore the full square 0 ≤ s,r ≤ 1 under nonnegative normalized contact. Verified reciprocity would restrict this to s=r, including zero. The complementary exterior shares are 1−s and 1−r. The endpoints of these intervals come from the model, without a measured thermal gain or partition.

For the smallest single-pad differential calibration of a two-way interior path, use a metered positive heat pulse of deposited amount Q. Allow both sealed halves to equilibrate separately. Read the pad, return only the interior to baseline without changing the exterior equilibrium or the contact, and read the same pad again. A validated side-selective fixture is needed for that intervention. Writing C_I and C_E for thermal capacities and g for the common-temperature receiver gain, the two incremental outputs are

    y_before = g Q [(1−s)(1−r)/C_E + sr/C_I]
    y_after  = g Q [(1−s)(1−r)/C_E]
    y_before − y_after = g Q sr/C_I.

A positive lower bound on the difference after accounting for finite settling, exterior disturbance, gain drift, and both read errors excludes every exterior-only sheet with the same verified intervention. It certifies both directions without assuming reciprocity. With known positive scale, a lower bound L on sr yields individual lower bounds s,r ≥ L. Under verified reciprocity the common lower bound is sqrt(L). One contrast consumes two scalar readings. A single known interior-only temperature step can establish reception alone; a single separate measurement of deposited interior heat can establish transmission alone. The proposed selective calibration, metering and receiver precision have no completed record in the inspected project evidence. The alternative four-return old-pad determinant uses no side-selective intervention under the assumptions described above.

Thus the earlier 0.003116 signed-pattern gap and the zero guaranteed pad-only gap refer to distinct instruments. Zero is the infimum of the model separation allowed by current evidence and is attained exactly at s=r=0 at every pad. A fully exterior single sheet with the same dynamics and ports then matches every pulse at every depth. No held-out-depth score was taken.
