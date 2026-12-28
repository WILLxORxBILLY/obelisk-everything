# Obelisk v5

Fix a reference and two fields that meet along a three-dimensional cone. For each exterior location, ask whether a horizontal arm and a vertical arm can both reach the finite cone. This one requirement determines the outer extent of the exterior field, gives each off-interface cell a unique fourth corner in its meridian, and fixes each setpoint's distance to the apex.

For the current results, the strongest rivals and the commands that reproduce each comparison, start with [the research status](OPEN.md). The [Wall](WALL.md) links the machine-checked statements. The [three-lane closeout](reviews/research-frontiers/three-lane-closeout.md) gives the current folding, arity and exterior-sensing results, including the physical tests that failed.

## The four primitives

1. **A fixed reference $A$.** One independently given reference defines a space. Its geometric location is the apex $(r=0,h=1)$. Changing the reference defines a different space.
2. **A conical interface in three dimensions.** Use cylindrical coordinates $(r,\theta,h)$ in three-dimensional Euclidean space ($ds^2 = dr^2 + r^2 d\theta^2 + dh^2$, $dV = r\,dr\,d\theta\,dh$) with unit height and unit base radius on the same length scale. Height $h$ increases from base to apex; angle $\theta \in [0,2\pi)$ carries no primitive pole label. At each $\theta$, the lateral surface $\Gamma$ is the 45° line $r=1-h$ for $0\le h\le1$. The base disk closes the solid cone $C$. The Euclidean reading in this primitive is provisional pending [decision 19](decisions.md).
3. **Two fields.** The interior field is associated with $I = \{0\le h<1,\; 0\le r<1-h\}$. The exterior field is associated with fixed admissible sites at or beyond the lateral surface. The fields are distinct and can each change. Their common geometric interface is $\Gamma$. The apex designates $A$ and is a [limit point of both domains](Obelisk/DomainBoundary.lean); it belongs to neither field domain.
4. **Two setpoints determine admissibility.** A candidate exterior site $P=(r,\theta,h)$ has $0\le h<1$ and $r\ge1-h$. Project it radially inward at its own height and vertically downward at its own radius, keeping $\theta$ fixed. A site is a **cell** exactly when both projections land on the finite cone $C$. A projection can have zero length.

![Meridional drawing showing the fixed apex, two fields, two arms, interior partner square, and derived outer radius](meridian.svg)

The drawing shows one constant-$\theta$ half-plane through the axis. Revolving the diagonal about the height axis sweeps out the two-dimensional conical surface in three dimensions (circumference $2\pi(1-h)$ at height $h$). The dashed line at $r=1$ marks the greatest admissible radius; its top endpoint $(r=1,h=1)$ is excluded.

## What follows

**1. The setpoints.** Intersect the horizontal line through $P$ with $r=1-h$. This gives $P_r=(1-h,\theta,h)$. Intersect the vertical line through $P$ with the same equation. This gives $P_v=(r,\theta,1-r)$.

**2. The outer boundary.** The radial setpoint always lands on $C$ because its height is already in $[0,1)$. The vertical setpoint lands on $C$ exactly when its height $1-r$ lies in $[0,1]$. Since radius is nonnegative, admissibility requires $r\le1$. Thus the entire cell domain is

$$
E=\{(r,\theta,h): 0\le h<1,\quad 1-h\le r\le1\}.
$$

For every allowed height, $r=1$ works: its vertical setpoint lies on the base rim. Any $r>1$ projects below the base. The outer boundary is derived from the finite cone **and** the setpoint rule, not postulated as an independent wall.

The physical cone and closed cylinder are the upper halves ($h\ge0$) of the unit balls of $r+|h|$ and $\max(r,|h|)$. Reflecting them across the base plane gives the full balls used in the duality proof. For a covector with horizontal magnitude $a$ and vertical magnitude $b$, the horizontal directions and vertical signs can align on those full balls. The sum ball then has support $\max(a,b)$ and the maximum ball has support $a+b$. The distinction matters for a downward unit covector: its support is zero on either physical upper half and one on either full ball. [Unit balls and sharp support bounds](Obelisk/DualNorms.lean)

**3. The arm lengths.** The radial displacement $r-(1-h)$ and vertical displacement $h-(1-r)$ both equal the **departure** $d=r+h-1$, with $0\le d\le h<1$. Their meridional dot product vanishes: for $d>0$ the arms meet at a right angle; at $r=1-h$ ($d=0$) the site and both setpoints coalesce on $\Gamma_0$, the lateral surface $\Gamma$ without the apex; at $h=0$ the only cells lie on the base rim ($r=1, d=0$).

**4. The interior partner and meridional square.** Reflecting $P=(r,\theta,h)$ across $r+h=1$ at fixed $\theta$ gives

$$
\Phi(P)=(1-h,\theta,1-r).
$$

$\Phi$ is an involution ($\Phi(\Phi(P))=P$) that fixes $\Gamma_0$ pointwise and bijectively exchanges off-interface cells ($1-h<r\le1$) with off-axis interior points ($0<r<1-h$), swapping radial and vertical setpoints. This geometric pairing assigns a location. A field interaction there requires a coupling law. In the $(r,h)$ half-plane, $(P, P_r, \Phi(P), P_v)$ is a square of side $d$ whose diagonal $P\leftrightarrow\Phi(P)$ crosses $\Gamma_0$ perpendicularly when $d>0$. At $d=0$ all four corners coincide.

For comparison, take a straight cone with positive slope $m$ defined by $r=m(1-h)$. Its partner exchanges the two depths $1-h$ and $r/m$ and preserves their sorted ratio at every slope. Equal arms on every cell, meridional isometry, and agreement with Euclidean reflection each force $m=1$. The theorem `canonical_cells_iff` tests size with the apex height fixed at one. A 45° cone of apex height two includes the cell $(2,0)$, outside the canonical unit domain. The signed meridional cone is self-dual under the Euclidean metric pairing exactly at this slope; order self-duality holds at every slope. [Slope-family proofs](Obelisk/SlopeFamily.lean)

**5. What three dimensions add.** Although $\Phi$ is an exact Euclidean isometry in each 2D half-plane, revolving around the axis weights rings by $r$: the solid cone has volume $\operatorname{vol}(C)=\pi/3$ and the exterior cell domain has volume $\operatorname{vol}(E)=2\pi/3$ ($\operatorname{vol}(E)/\operatorname{vol}(C)=2$), with exterior-to-interior Euclidean volume factor $(1-h)/r \in (0,1)$ for off-interface cells. Meanwhile, 3D Euclidean distance $\rho = \sqrt{r^2+(1-h)^2}$ to the apex $(0,0,1)$ satisfies $\rho(\Phi(P))=\rho(P)$ and takes exact values at the two setpoints:

$$
\rho(P_r)=\sqrt2\,(1-h), \qquad \rho(P_v)=\sqrt2\,r, \qquad \frac{\rho(P_r)}{\rho(P_v)}=\frac{1-h}{r}.
$$

Lean proves the rational slice and volume identities, including the polynomial primitive identities. The integrals use the Euclidean volume element. The integrations, probability densities and Exp(1) and Exp(2) laws follow by calculus in the prose below.

Under uniform cylindrical volume write $D=1-h$ and let $u$ be the smaller of $r,D$ divided by the larger. On the exterior, fixing $r$ leaves depth width $ur$ below ratio $u$. On the interior, fixing $D$ leaves a disk of radius $uD$. The normalized CDFs are $u$ and $u^2$, so the densities are $1$ and $2u$ on $(0,1)$. For $t\ge0$, substitution of $u=e^{-t}$ gives the survival laws $e^{-t}$ and $e^{-2t}$ for $-\log u$. These are Exp(1) under exterior volume and Exp(2) under interior volume. Reflecting an exterior draw preserves its ratio and therefore its Exp(1) law. A strict folded address has exterior-to-interior odds $r/D$ in exterior coordinates. At each cell depth $0<D≤1$, the shift $q=r^2-D^2$ carries the annular interval in squared radius onto the disk interval and preserves the area of every radial band. The top plane $D=0$ belongs to the closure. At depth $D$ the exterior annulus and the unit hemisphere disk both have area $\pi(1-D^2)$. Holding departure $d=r-D$ fixed and integrating $2\pi r$ from $d$ to 1 gives density $\pi(1-d^2)$ before normalization. The exterior height centroid is $\int_0^1 h(2h-h^2)\,dh/(2/3)=5/8$. [Rational volume identities](Obelisk/VolumeLaws.lean)

**Read the drawing numerically.** For $P$ at $(r,h)=(3/4,1/2)$, the setpoints are $P_r=(1/2,1/2)$ and $P_v=(3/4,1/4)$, the interior partner is $\Phi(P)=(1/2,1/4)$, and all four sides of $(P,P_r,\Phi(P),P_v)$ have length $d=1/4$. In 3D, their distances to the apex are $\rho(P_r)=\sqrt2/2$ and $\rho(P_v)=3\sqrt2/4$ (ratio $2/3$). The same ratio appears in the volume factor. A law relating field values at those points requires an additional assumption.

## The first open question

The [first open question](first-open-question.md) asks what the two fields do with the association between a cell’s setpoints that makes the conical geometry observable.

**Where it stands (5 December).**
- **The ceiling.** A cell that drives and reads at the same place cannot tell the cone from a free material: a positive chain gives identical readings. Driving at one setpoint and reading at the other lies outside this theorem.
- **How the fields touch decides what the cells see of A.** Sealed, with a no-flow top face, the field near A has exponents that are invariants of the geometry; inside, the first m = 1 exponent equals 2 only at 45°. The 45° values were first computed in v1 on 14 November ([run](https://github.com/WILLxORxBILLY/obelisk-theory/blob/3a067ad6f04b13d9929b88047bd31e958665df5f/records/runs/20261114-foundations-onslaught/03_VORTEX_VACUUM_SUPERRADIANCE.md)). Plain transmission between fields with equal coefficients gives the welded response. A conductivity contrast or a finite contact conductance exposes A again. A scale-free contact c/ρ gives exponents that depend on both the half-angle and c ([decisions](decisions.md), item 1).
- **The 45° fold class.** Under the sealed isotropic heat law, for smooth axisymmetric mirror-symmetric patterns with a no-flow outer wall, a nonconstant fold-safe class exists only at 45°, the one slope at which the setpoint partner preserves distance from A. At 45° the sealed cone and the open cylinder keep the same class.
- **Three Euclidean identities at 45°.** The hemisphere at A splits in the ratio `1 + √2`; the isotropic Euclidean law is mirror-symmetric only at slope 1, so the fold keeps the circles about A; and, if a field on Γ carries a direction (decision 7), a cell's two axles agree only at that slope. These hold under primitive 2's Euclidean metric, which is provisional pending decision 19. They are results of seats 5, 13 and 3; Lean checks their arithmetic. [FortyFive](Obelisk/Bridges/FortyFive.lean)
- **The choices.** What the program adopts depends on the open choices in [decisions](decisions.md).
- **Status and record.** [Research status](OPEN.md#what-the-december-5-research-team-established) · [Synthesis](reviews/2026-12-05/research-team.md)

The [two-setpoint response](candidates/two-setpoint/results.md) and [fixed-mode calculation](candidates/two-setpoint/fixed-mode.md) are shelved because both assume the field operator and readout that remain open here.

Under an isotropic law the degree-two field `xz` satisfies the cone’s zero-flux wall condition exactly at unit positive slope. Lean also checks the sector-one lattice polynomial on the equal-half interior sheet away from the base, including its sealed diagonal. [Sealed-apex certificates](Obelisk/Bridges/SealedApex.lean)

Surface measurements can identify the cone opening by registered chord ranging and calibrate a uniform contact under a specified law. Isolated pair sweeps can leave the joint response undetermined. [Scope and evidence](OPEN.md#surface-access-and-calibration)

A candidate sealed instrument measures a mixed pairing response with one pad held at mid-depth. Its point-pad angular convergence and rival fits are recorded with the sealed-law assumptions. [Apex pairing experiment](arena/apex_pairing/README.md)

## Check the proofs

[Obelisk/Primitives.lean](Obelisk/Primitives.lean) and [Obelisk/Geometry.lean](Obelisk/Geometry.lean) machine-check admissibility (`IsCell ↔ InCellDomain`), equal orthogonal arms, departure bounds, the involution and off-axis domain pairing of $\Phi$, the meridional square and its zero diagonal dot product, and the exact squared 3D apex-distance identities and strict ordering $\rho^2(P_r)<\rho^2(P_v)$ for off-interface cells. [Obelisk/Pairs.lean](Obelisk/Pairs.lean) and [Obelisk/Obstructions.lean](Obelisk/Obstructions.lean) check part 1 and the coordinate-level items of part 2 of the first open question. [WALL.md](WALL.md) lists every theorem and the arena results.

From this directory, with Lean installed through elan, run:

```sh
python3 tools/obelisk.py check
```

The [toolchain pin](lean-toolchain) selects Lean 4.34.0. The check builds the Lean core library, audits axioms and compiled statements, reproduces the 4- and 8-bin [transport certificates](arena/certs), and runs the reference checks for the other readings. The [research status](OPEN.md) identifies the larger numerical replays and their dependencies.

The geometric definitions and proof bodies were selected from Obelisk v3 at revision `60077f138e0fb75b26fc4d6f2fd8c9fb764306e5`: [geometry §§1–5](https://github.com/WILLxORxBILLY/obelisk-v3/blob/60077f138e0fb75b26fc4d6f2fd8c9fb764306e5/canon/geometry.md), [field domains §2](https://github.com/WILLxORxBILLY/obelisk-v3/blob/60077f138e0fb75b26fc4d6f2fd8c9fb764306e5/canon/fields_and_state.md), [Geometry.lean](https://github.com/WILLxORxBILLY/obelisk-v3/blob/60077f138e0fb75b26fc4d6f2fd8c9fb764306e5/lean/Canon/Obelisk/Geometry.lean), and [Swap.lean](https://github.com/WILLxORxBILLY/obelisk-v3/blob/60077f138e0fb75b26fc4d6f2fd8c9fb764306e5/lean/Canon/Obelisk/Swap.lean). The v5 foundation is self-contained. The [open-question page](first-open-question.md) cites v1 and v3 proofs by commit.
