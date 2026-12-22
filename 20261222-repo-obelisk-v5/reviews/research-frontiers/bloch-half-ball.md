# The cell domain is half the Bloch ball

**Read a cell as the qubit state whose Bloch vector has length $r$ and axial component $\pm D$, with $D = 1-h$. Then the cell domain $E$ is the Bloch ball folded across its equator, with the same volume and the same measure, off sets of zero volume.** The two hemispheres land on the same cells, so the reading is two to one. Uniformly random qubit states (the Hilbert–Schmidt measure) land uniformly on $E$. A cell's squared coherence factors through its departure, $4|\rho_{01}|^2 = d\,(r+D)$, so the coherence-free cells are exactly the lateral interface $\Gamma_0$. Departure itself is not a coherence measure ([seat 2, §4](../2026-12-05/seats/seat-02-report.md)).

This is one reading of 45°, and v5 has not chosen it. The rival quantum reading takes the interior points as the states, and then a cell is not a state. Both are open choices ([decisions](../../decisions.md), items 6 and 19). The reading adds no dynamics. As a measure statement it is not cone-specific: the flat table is also a Duistermaat–Heckman measure, through the Hopf map ([December 5 team](../2026-12-05/research-team.md)).

## The reading

A site $p=(r,\theta,h)$ is read as the Bloch vector $n$ with $|n| = r$, $n_z = \pm D$ and transverse part of length $\sqrt{r^2-D^2}$ pointing along $\theta$. This is the chart of [ArchimedesChart](../../Obelisk/Bridges/ArchimedesChart.lean) centred at $A$: depth below $A$ is $|n_z|$ and distance from $A$ is $|n|$. Under it:

- the apex $A$ is the maximally mixed state $n = 0$;
- the outer wall $r = 1$ holds the pure states;
- $\Gamma_0$ ($r = D$) holds the diagonal states; each of its circles, the base rim included, collapses to one point of the axis per hemisphere, and the rim goes to the poles $n = (0,0,\pm1)$;
- the equatorial plane $n_z = 0$ maps to $h = 1$, which is not a cell height.

So the reading is onto and two to one, and one to one on each open hemisphere off the polar axis.

## What the Lean states

The Lean states the reading's $(r, D)$ algebra only. `BlochFor p nx ny nz` is a relation: $n_z = \pm D$ and $|n|^2 = r^2$. It never mentions $\theta$, so every vector on the circle at that height is related to $p$. It does not tell $r$ from $-r$, and it also relates sites above $A$. The chart as a map, its angle, its inverse and its bijectivity are not in Lean. Over the rationals a cell need not have a related vector at all: $(r, h) = (1, 1/2)$ needs $n_x^2 + n_y^2 = 3/4$.

| Statement | Lean core, [BlochHalfBall](../../Obelisk/Bridges/BlochHalfBall.lean) | Already in v5 or v3 |
|---|---|---|
| A site at or below $A$ with $r \ge 0$ is a cell exactly when a related vector lies in the closed unit ball off the plane $n_z = 0$. | `cell_iff_in_ball_off_equator` | `VolumeLaws.cell_iff_archimedes_disk`, `ArchimedesChart.chart_in_half_ball` |
| $n_x^2 + n_y^2 = d\,(r + D)$, with $d$ the arm length of [README §3](../../README.md#what-follows). | `transverseSq_eq_departure_mul` | half of `Geometry.sqDistApex_setpoint_diff`; v3 `represents_transverseSq_departure` |
| On a cell, $n_x^2+n_y^2 = 0$ exactly on $\Gamma_0$. | `coherence_zero_iff_interface` | v3 (northern branch) |
| The radial setpoint is related to $(0,0,n_z)$, the full dephasing. The vertical setpoint is related to $(0,0,r)$, the diagonal vector of the same length; that half holds for every site. | `setpoints_carry_diagonal_states` | v3 `dephase_represents_radialSetpoint`, `diagonal_represents_verticalSetpoint` |
| If $n$ is related to $p$, then $c\,n$ is related to $T_c\,p$ ([Contraction](../../Obelisk/Contraction.lean)). The relation sees only $\lvert n\rvert$ and $\lvert n_z\rvert$, so this is consistent with depolarizing but does not single it out. | `contract_scales_bloch` | `contract_D` with `contract_scales_sq_dist_to_apex`; v3 `scale_represents_contract` |
| The README reference cell $(3/4, 1/2)$ is related to $(1/2, 1/4, 1/2)$, so the hypotheses can be met. | `blochFor_sampleCell` | |

The v3 source is [`QubitChart.lean`](https://github.com/WILLxORxBILLY/obelisk-v3/blob/60077f138e0fb75b26fc4d6f2fd8c9fb764306e5/lean/Lenses/QubitChart.lean), which used only the northern branch $n_z = D$. Two related v5 statements predate this module: a cell's squared coherence equals the determinant of the positive block at its mirror partner ([`coherence_eq_partner_det`](../../Obelisk/Bridges/ArchimedesChart.lean)), and slice by slice the shift $q \mapsto q - D^2$ in squared radius carries each exterior annulus onto the hemisphere disk and preserves every radial band's area ([`archimedes_slice_equivalence`, `archimedes_area_increment`](../../Obelisk/VolumeLaws.lean)).

## The measure statement

**Claim.** On either open hemisphere, off the polar axis, the reading is a volume-preserving bijection onto the strict exterior $1-h < r \le 1$. The Hilbert–Schmidt measure on qubit states is uniform on the Bloch ball ([Życzkowski and Sommers 2001](https://doi.org/10.1088/0305-4470/34/35/335)). The reading therefore sends it to uniform volume on $E$, two to one.

**Proof** (hand). Write $n = \rho(\sin\vartheta\cos\phi, \sin\vartheta\sin\phi, \cos\vartheta)$. On $n_z > 0$ put $r=\rho$, $\theta=\phi$ and $t=\cos\vartheta \in (0,1)$. Ball volume $\rho^2\sin\vartheta\,d\rho\,d\vartheta\,d\phi$ becomes $r^2\,dr\,d\theta\,dt$. The reading gives $D = |n_z| = rt$. At fixed $r$, $dD = r\,dt$, so the volume is $r\,dr\,d\theta\,dD$, the cylindrical volume on $E$ (README §5 uses the same factorization). The ranges agree: $0 < t < 1$ exactly when $0 < D < r$, and $\rho \le 1$ exactly when $r \le 1$. The polar axis ($t = 1$) goes to $\Gamma_0$ and has zero volume. Both totals are $2\pi/3$. The hemisphere $n_z<0$ is the mirror image. ∎

The December 5 team recorded the same identification as a hand derivation with a Monte Carlo check ([research team](../2026-12-05/research-team.md)), as did seat 2. The numeric check [`bloch_half_ball.py`](bloch_half_ball.py) runs in `python3 tools/obelisk.py check`. It finds $|J - 1| < 10^{-8}$ on both hemispheres. It draws 200,000 density matrices $GG^\dagger/\operatorname{tr}GG^\dagger$ from complex Ginibre matrices $G$, which is the Hilbert–Schmidt measure, and reads each one's Bloch vector from its entries. These give $E[r] = 3/4$, the uniform-cell value, within sampling error. A rotation-invariant control with $r$ uniform gives $E[r] = 1/2$ and fails that test. The means of $D/r$ and $-\log(D/r)$ come out at $1/2$ and $1$ for both laws, because they cannot tell rotation-invariant laws apart.

## Consequences

- **The exponential law is Archimedes' hat-box theorem.** $D/r = |\cos\vartheta|$ is uniform for every rotation-invariant law of Bloch vectors, so $-\log(D/r) \sim$ Exp(1) holds for all of them. Classical theorem; in v5 the Exp(1) law is Lean CDF identities plus calculus (README §5). Uniform volume on $E$ is the case in which $r$ also has density $3r^2$. Pure states keep the Exp(1) law and move every $r$ to 1.
- **The volume ratios.** $\mathrm{vol}(E) = 2\pi/3$ is half the Bloch ball, so the whole ball is four times the cone $C$. Arithmetic on the volumes in README §5.
- **The one-bit ledger.** With $f(s) = 1 - h_2\big(\tfrac{1+s}{2}\big)$, one bit splits into three parts: $f(D)$ kept by the dephased state, $f(r) - f(D)$ lost, and $1 - f(r)$ absent (the mixedness). The lost part is the relative entropy of coherence $S(\Delta\rho) - S(\rho)$. The parts sum to 1 by construction and are nonnegative because $f$ increases on $[0,1]$. This is the complete complementarity relation, true for every qubit state; the cone adds nothing to it ([seat 2, §4](../2026-12-05/seats/seat-02-report.md)). Hand proof and numeric check. obelisk-v3 draft PR [#20](https://github.com/WILLxORxBILLY/obelisk-v3/pull/20) claims more: no measurement extracts more than $f(D)$ about the sign of $n_z$ that the fold forgets, and measuring $\sigma_z$ attains it. That claim is unreviewed and not in v5.

## What this does not settle

- **What a cell reads.** The reading assigns states to cells. Nothing here derives Obelisk from a qubit or adopts the assignment, and the rival reading puts the states in the interior ([decisions](../../decisions.md), item 19).
- **Departure as coherence.** Departure is not monotone under incoherent operations (1,193 violations in 26,297 random incoherent channels) and is not convex. Only its zero set and the product $d\,(r+D)$ carry over ([seat 2, §4](../2026-12-05/seats/seat-02-report.md)).
- **Contraction as depolarizing.** That identification holds in this chart only. In the other readings of 45° the contraction is not depolarizing (seat 2, §4).
- **Cone specificity.** The flat table is also a Duistermaat–Heckman measure, so a measure statement of this kind does not single out the cone ([December 5 team](../2026-12-05/research-team.md)).
- **The pairing.** On the rotation-invariant class either endpoint total determines the joint law, so the pairing lives in the anisotropic part ([December 5 team](../2026-12-05/research-team.md)). A measure statement cannot see it.
- **The real slice.** This reading uses the full Bloch ball. The cited obstruction is narrower than a ban on real states: transpose-averaging, applied to one cell of a pair, keeps positivity and fails two-positivity ([first open question](../../first-open-question.md)). A rebit reading of the body is a separate option ([decisions](../../decisions.md), item 6).
- **Dynamics and 45°.** The result is about measures and volumes. It gives the 45° angle no advantage without a law of change. The 'cells as states' reading holds at every slope once r is rescaled, so it singles out 45° only because r and depth share a unit ([`Slope.cell_depths`](../../Obelisk/SlopeFamily.lean): at slope $m$ a site is a cell exactly when $0 < D \le r/m \le 1$). At slope $m$ the reading is volume-preserving only after normalising, since the slope-$m$ cell domain has $m^2$ times the volume. The coherence identity uses the depth arm $r/m - D$, as $4|\rho_{01}|^2 = (r/m - D)(r/m + D)$, and the radial arm is $m$ times that ([`Slope.arm_ratio`](../../Obelisk/SlopeFamily.lean)).

## Where it came from

The v2 half-ball map ([carryover, v2 row 12](../2026-12-04/carryover/8-v2-v4.md)) and the v3 qubit chart ([QubitChart.lean](https://github.com/WILLxORxBILLY/obelisk-v3/blob/60077f138e0fb75b26fc4d6f2fd8c9fb764306e5/lean/Lenses/QubitChart.lean)) had the map. The December 5 research team and seat 2 found the Hilbert–Schmidt identification independently. The v3 note `theory/lenses/bloch-ball-cell-measure.md` stated the volume result in obelisk-v3 draft PR [#19](https://github.com/WILLxORxBILLY/obelisk-v3/pull/19) (commits `7507e05`, `7cf68bf`). The interactive "One cone" page that made it visible is obelisk-v3 commit `7cf68bf` from that PR; the copy with its captions corrected for v5 is kept outside the repository, in `~/Developer/obelisk-library/claude-projects/obelisk-v3-project/one-cone/`. Its first two panels show this note. Its last two show the v3 three-mode acquisition threshold and the v3 apex extension. v5 records that the apex parameter is not a cone effect, since every interior point and every smooth Neumann boundary point admits one ([OPEN.md](../../OPEN.md), "What did not survive").
