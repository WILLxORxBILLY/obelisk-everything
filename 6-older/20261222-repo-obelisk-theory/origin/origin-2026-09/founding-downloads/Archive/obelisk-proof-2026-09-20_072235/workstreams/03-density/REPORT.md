# Energy density and the asymptotic last mile

## Result and scope

This report closes the conditional mathematics of the energy-density part of the model. The key distinctions are exact:

1. **Required-energy density** is energy required per unit residual volume removed. It is not stored energy, emitted energy, thermodynamic entropy, or power.
2. A density can diverge while its integral (total remaining work) is finite.
3. Finite remaining work can be approached only at infinite time, and divergent remaining work can be approached at a finite calendar horizon if one permits a nonintegrable power singularity. Work, time, and marginal density are different questions.
4. “Diminishing returns” is meaningful only relative to a named progress measure. For raw removed volume its instantaneous efficiency is exactly the reciprocal density. For gap depth it also contains the geometric Jacobian. For weighted volume it contains the declared weight.
5. Exact nonattainment is a kinetic/path restriction, not a consequence of density divergence by itself.

The author-stated content used here is limited to: a fixed ideal is unoccupied but approachable; a worked surface/scaffold has a positive separation from it; shrinking the intervening residual region is progress and expansion is decay; and density means required energy per unit residual volume removed. Everything else below—regularity, coordinates, staticity, additivity, a path, and a power law—is an explicitly editor-added mathematical realization. No empirical universality is claimed.

## 1. Status ledger and primitive definitions

### 1.1 Claim-status ledger

| Item | Status | Role |
|---|---|---|
| Ideal boundary is approachable and unoccupied; separation is never zero | author-stated | admissibility condition for intended trajectories |
| Worked surface is scaffolding around an ideal; gap shrinkage is progress | author-stated | geometric interpretation |
| Density is required energy per unit residual volume removed | author-stated | units and meaning of `rho` |
| A fixed compact body `K` in Euclidean 3-space | editor-added representation | supplies an exact 3D realization |
| Nested one-parameter scaffolds `B(q)` | editor-added representation/path | makes one gap coordinate meaningful |
| Absolute continuity of volume and a positive Jacobian | editor-added regularity | permits one-dimensional change of variables |
| Static, additive, local cost field | editor-added constitutive assumption | permits work to be a state integral |
| Exact work balance with supplied power | editor-added dynamics | links energy to time |
| Any exponent, weight, or power schedule | editor-added example | not an empirical law |
| Social applicability or calibration | empirical and open | not proved here |

### 1.2 Geometry

Let `K subset R^3` be a fixed compact nondegenerate ideal body: it has positive volume and nonempty interior. Let `q in (0,q0]` be a gap coordinate. A selected scaffold path is a nested family of compact bodies `B(q)` satisfying

- `K subset int B(q)` for every `q>0`;
- if `0<q1<q2`, then `B(q1) subset B(q2)`;
- the residual region is `Omega(q)=B(q)\K`;
- `V(q)=|Omega(q)|`, with `V(0):=0`;
- `V` is absolutely continuous and `J(q)=V'(q)>0` for almost every `q`.

`J` is the geometric Jacobian, with units volume per unit `q`. If `q` is a length, `J` has units area. If `q` is dimensionless, `J` has units volume. Nonattainment is imposed on intended trajectories by `q(t)>0` for every finite modeled time; it is not built into the volume formula.

A trajectory is **pure monotone removal** when `q` is locally absolutely continuous and nonincreasing. The raw residual volume removed between `q0` and `q` is

`R(q)=V(q0)-V(q)=integral_q^q0 J(s) ds`.

Thus positive progress has differential `dR=-J(q)dq` along decreasing `q`.

### 1.3 Required-energy density, marginal cost, and work

Let `rho(q)>0` be a measurable shell density with units energy/volume. Operationally, removing shell volume `dR` at coordinate `q` requires

`dE = rho(q) dR`.

This is the definition of required-energy density. It says nothing about energy stored in `K`, in `B(q)`, or in any physical reservoir.

The energy required per unit decrease in the gap coordinate is the **coordinate marginal cost**

`M(q)=rho(q)J(q)`  (energy per unit `q`).

`M` is not a volume density. The expended work to move from `q0` down to `q` is

`E(q0 -> q)=integral_q^q0 M(s) ds`,

and the total work formally required to reach the ideal boundary is

`W_* = integral_0^q0 M(s) ds in (0,infinity]`.

The remaining work at state `q`, when finite, is

`C(q)=integral_0^q M(s) ds`.

These formulas require the static additive shell model. They are not valid merely because a color field has been drawn.

### 1.4 Three progress measures and their units

Fix the direction of progress as removal while `q` falls.

1. **Gap-depth progress:** `X(q)=q0-q`, with units of `q`. Then
   
   `dX/dE = 1/M(q)=1/[rho(q)J(q)]`.

2. **Raw-volume progress:** `R(q)=V(q0)-V(q)`, with units volume. Then
   
   `dR/dE = 1/rho(q)`.

3. **Weighted-volume progress:** for a declared positive measurable weight `w(q)`,
   
   `Y(q)=integral_q^q0 w(s)J(s) ds`,
   
   so `dY=w(q)dR` and
   
   `dY/dE = w(q)/rho(q)`.

If `w` is dimensionless, `Y` still has units volume. If `w` has units `U`, `Y` has units `U*volume`, and `dY/dE` has units `U*volume/energy`. If one wants dimensionless progress, one must explicitly normalize, for example `y=Y/Y_ref`; then `dy/dE=w/(Y_ref rho)`. Replacing `R` by `Y`, or by a normalized score, changes the measure and possibly the units. Nothing below silently identifies them.

## 2. Accounting theorem

### Theorem D1 (Jacobian accounting and coordinate invariance)

**Statement.** Under Sections 1.2–1.3, for every `0<q<=q0`:

`E(q0 -> q)=integral_q^q0 rho(s)J(s)ds`.

For almost every state, the marginal cost per gap coordinate is `M=rho J`, while the marginal cost per raw volume is `rho`. Under a `C^1` increasing reparameterization `q=h(u)` with `h'(u)>0`,

`J_u(u)=J(h(u))h'(u)`, `M_u(u)=M(h(u))h'(u)`,

and `M_u du=M dq`; hence total work and `rho=dE/dR` are invariant, although coordinate marginal cost is not.

**Proof.** By absolute continuity, shell removal under a decrease `dq<0` has positive volume `dR=-J(q)dq`. The density definition gives `dE=rho(q)dR=-rho(q)J(q)dq`. Integration from `q0` to `q` yields the formula. For `q=h(u)`, the chain rule gives `dV/du=J(h(u))h'(u)` and multiplication by the same physical density gives the expression for `M_u`. Therefore `M_u du=M dq`. The quotient `dE/dR=rho` is unchanged. QED.

**Why this is consequential.** A claim that “the density diverges” is coordinate-independent only when it concerns energy per physical/model volume. A divergence of `M=dE/dq` can be created or removed by a bad coordinate transformation and must not be renamed density.

### Corollary D1.1 (weighted progress)

For the declared weighted-volume progress `Y`, the marginal energy cost is `dE/dY=rho/w` and efficiency is `dY/dE=w/rho` wherever the quantities are finite and positive.

**Proof.** Divide `dE=rho dR` by `dY=w dR`. QED.

## 3. Static power balance and the exact arrival criterion

Let supplied power `P:[0,T_max)->[0,infinity)` be measurable and locally integrable. Thus every finite compact time interval receives finite energy. Define cumulative supplied energy

`A(t)=integral_0^t P(s)ds`.

Assume exact conversion into removal work and no overhead, recovery, storage, or rework:

`P(t)=M(q(t))[-qdot(t)]` almost everywhere.

This is a constitutive kinetic assumption, not a consequence of the geometry.

### Theorem D2 (work clock)

**Statement.** Suppose `M` is positive and locally integrable on `(0,q0]`, and `q` is a locally absolutely continuous pure-removal trajectory satisfying the exact power balance and `q(0)=q0`. Define

`F(q)=integral_q^q0 M(s)ds`.

Then for every modeled time,

`F(q(t))=A(t)`.

Conversely, wherever `A(t)<W_*`, the formula `q(t)=F^{-1}(A(t))` defines the unique pure-removal state compatible with the balance. If boundary attainment is allowed, its first arrival time is exactly

`T_arr=inf{t>=0: A(t)>=W_*}`,

with the convention that the infimum of the empty set is infinity. If boundary attainment is forbidden, admissibility is exactly `A(t)<W_*` at every finite time; asymptotic approach additionally requires `A(t)->W_*` as `t->infinity` (including the extended value `W_*=infinity`).

**Proof.** `F` is continuous and strictly decreasing as a function of `q`, with `F(q0)=0` and `F(q)->W_*` as `q downarrow 0`. The chain rule for absolutely continuous functions gives

`d/dt F(q(t))=-M(q(t))qdot(t)=P(t)`

almost everywhere. Equality at time zero and integration give `F(q(t))=A(t)`. Strict monotonicity makes `F` invertible from `(0,q0]` onto `[0,W_*)`, proving existence and uniqueness before the work threshold. A state with `q=0` requires the cumulative work threshold, and the first such time is the stated generalized inverse. Under the no-attainment rule, `q(t)>0` is equivalent to `A(t)<W_*`; convergence `q(t)->0` is equivalent by monotonicity and continuity to `A(t)->W_*`. QED.

### Corollary D2.1 (power bounds, with sharp directions)

Let `W_*>0`.

1. If `W_*<infinity` and `P(t)>=p_->0` until arrival, then boundary arrival (if permitted) occurs by `W_*/p_-`. Hence a finite-work, infinite-time nonattaining path cannot have a global positive lower power bound.
2. If `P(t)<=p_+<infinity`, then any permitted finite-work arrival satisfies `T_arr>=W_*/p_+`.
3. If `W_*=infinity` and `P` is locally integrable on every finite interval, no finite time supplies the required work, so `q(t)>0` at every finite time. A global upper bound is sufficient but not necessary for this conclusion.
4. If `0<p_-<=P(t)<=p_+<infinity`, then finite work is equivalent to finite permitted arrival and
   
   `W_*/p_+ <= T_arr <= W_*/p_-`.

**Proof.** Integrate the pointwise power inequalities and apply Theorem D2. For item 3, local integrability makes `A(t)<infinity` at each finite `t`, while `W_*=infinity`. QED.

The bounds are one-sided for a reason. An upper bound alone cannot ensure arrival: `P(t)=e^{-t}` may never supply a finite threshold larger than one. A lower bound alone cannot turn infinite required work into finite work.

### Theorem D3 (state-dependent power: sharp asymptotic condition)

**Statement.** Suppose power is prescribed by state, `P(t)=p(q(t))`, where `p:(0,q0]->(0,infinity)` is continuous, and `M` is positive continuous. The removal ODE is

`-qdot=p(q)/M(q)`.

The time to descend from `q0` to `q>0` is

`t(q)=integral_q^q0 M(s)/p(s) ds`.

Consequently, the ideal is approached only as `t->infinity` if and only if

`integral_0^q0 M(s)/p(s) ds=infinity`.

If this integral is finite, the maximal positive-gap trajectory has a finite limiting horizon and reaches `q=0` at that horizon if the state space is extended to include it.

**Proof.** Positivity permits separation of variables: `dt=-M(q)dq/p(q)`. Integrating gives the displayed expression. As `q downarrow 0`, monotone convergence yields the exact total time, finite or infinite. No weaker test based only on `rho`, only on `W_*`, or only on `p` can replace this integral because all three factors enter `M/p`. QED.

### Corollary D3.1 (sharp power-law phase diagram)

Assume, for some positive constants and all sufficiently small `q`,

`c1 q^(-alpha) <= M(q) <= c2 q^(-alpha)`,

`d1 q^beta <= p(q) <= d2 q^beta`.

Then:

- total remaining work near zero is finite iff `alpha<1`;
- calendar arrival time is finite iff `alpha+beta<1`;
- asymptotic approach takes infinite time iff `alpha+beta>=1`.

These are comparison-test equivalences. In particular, divergent marginal cost (`alpha>0`) can coexist with finite total work (`alpha<1`) and either finite or infinite arrival, depending on `beta`.

**Proof.** Compare `M` with `q^(-alpha)` for work and `M/p` with `q^(-alpha-beta)` for time. The integral `integral_0^epsilon q^gamma dq` is finite exactly when `gamma>-1`. QED.

## 4. Density, work, and time: classification without conflation

Assume a regular nondegenerate 3D scaffold near the fixed ideal so that

`0<J_- <= J(q)<=J_+<infinity`

for all sufficiently small `q`. This is true for the spherical and smooth normal-offset examples below. Then `M=rho J` is comparable to `rho`.

### Theorem D4 (local density/work classification)

**Statement.** Under the Jacobian bounds:

1. `rho(q)->infinity` if and only if `M(q)->infinity`. (This is a statement about limits to infinity; bounded positive multiplication need not preserve ordinary finite limits or remove oscillation.)
2. If `rho` is bounded near zero, remaining work is finite there.
3. Density divergence does not decide integrability. If `rho(q)` is comparable to `q^(-alpha)`, it diverges exactly for `alpha>0`, while work is finite exactly for `alpha<1`.
4. Therefore the regimes are:

| exponent `alpha` | density as `q->0` | remaining work | time under `p(q) comparable q^beta` |
|---|---|---|---|
| `alpha<=0` | bounded (or vanishing for `<0`) | finite | finite iff `alpha+beta<1` |
| `0<alpha<1` | divergent | finite | finite iff `alpha+beta<1` |
| `alpha>=1` | divergent | infinite | finite iff `alpha+beta<1`, which requires sufficiently singular power (`beta<1-alpha`) |

**Proof.** Positive upper and lower bounds on `J` preserve limits to infinity and integral convergence by comparison. The power-law statements follow from elementary improper-integral tests and Corollary D3.1. QED.

The table separates three propositions:

- **divergent density:** a local marginal statement;
- **integrable work:** an area-under-the-curve statement;
- **finite arrival:** an area-under-`M/p` statement.

No pair is logically identical.

## 5. Diminishing returns relative to a named progress measure

Call the instantaneous efficiency for progress measure `Z` the derivative `eta_Z=dZ/dE` along a pure-removal path. “Last-mile diminishing returns” can mean either (i) efficiency tends to zero or (ii) efficiency monotonically decreases as the ideal is approached. These are distinct.

### Theorem D5 (sharp efficiency criteria)

**Statement.** Assume positive quantities along the selected path.

1. Raw volume: `eta_R(q)=1/rho(q)`. Hence `eta_R(q)->0` iff `rho(q)->infinity`.
2. Gap depth: `eta_X(q)=1/[rho(q)J(q)]`. Hence `eta_X(q)->0` iff `rho(q)J(q)->infinity`.
3. Weighted volume: `eta_Y(q)=w(q)/rho(q)`. Hence `eta_Y(q)->0` iff `rho(q)/w(q)->infinity`.
4. Along decreasing `q`, efficiency is nonincreasing precisely when its reciprocal marginal cost is ordered accordingly. For example, weighted efficiency diminishes monotonically as the ideal is approached iff `rho/w` is nonincreasing as a function of `q` (equivalently, it grows or stays flat when `q` decreases). If differentiable, this is `(rho/w)'(q)<=0`.

All equivalences are sharp.

**Proof.** The three formulas were derived in Section 1.4 and Corollary D1.1. For positive functions, a reciprocal tends to zero exactly when its denominator tends to infinity. Along a path where time increases while `q` decreases, `w/rho` is nonincreasing in time exactly when `rho/w` is nondecreasing in time, which is nonincreasing as a function of `q`. QED.

**Consequences.** Divergent volume density proves vanishing raw-volume efficiency, but not vanishing efficiency for every weighted score. If `w=rho`, weighted efficiency is identically one even while both diverge. Conversely, with bounded density and `w(q)->0`, weighted efficiency can vanish. The selected progress measure must therefore be stated before claiming diminishing returns.

### Theorem D6 (rate of progress is not marginal efficiency)

**Statement.** Under state-dependent power, the rates are

`Xdot=p/M`, `Rdot=p/rho`, and `Ydot=pw/rho`.

Vanishing efficiency does not imply vanishing progress rate unless power is controlled. In particular:

- if `eta_Z->0` and `p<=p_+`, then `Zdot<=p_+ eta_Z->0`;
- without an upper power bound, `eta_Z->0` may coexist with constant or divergent `Zdot`;
- a positive lower power bound does not prevent rates from vanishing when efficiency vanishes.

**Proof.** Multiply progress per unit energy by energy per unit time. The bounded-power implication follows by squeezing. For failure without an upper bound, take raw-volume efficiency `eta_R=q` and power `p=1/q`; then `Rdot=1`. Taking `p=1/q^2` gives `Rdot=1/q->infinity`. QED.

Thus “each unit of energy buys less” and “progress per unit time slows” are not interchangeable.

## 6. Exact 3D scaffolding examples around fixed nondegenerate ideals

### Example S1: spherical scaffold with divergent, nonintegrable density

Let the fixed ideal be the closed ball

`K={x in R^3: |x|<=a}`, `a>0`,

and the scaffold body be `B(q)={|x|<=a+q}` for `q>0`. The Euclidean separation of the two boundaries is exactly `q`, so positive `q` is literal positive separation. The residual shell volume and Jacobian are

`V(q)=4*pi/3[(a+q)^3-a^3]`,

`J(q)=4*pi(a+q)^2`.

Choose the static spatial required-energy density

`rho(x)=kappa/[4*pi |x|^2 (|x|-a)]` for `a<|x|<=a+q0`,

where `kappa>0` has units energy. On the shell at depth `q=|x|-a`,

`rho(q)=kappa/[4*pi(a+q)^2 q]`, `M(q)=kappa/q`.

The density genuinely has units energy/volume and diverges as `q downarrow 0`. Remaining work is infinite:

`C(q)=integral_0^q kappa/s ds=infinity` for every `q>0` if interpreted as work all the way to zero,

while expended work from `q0` to `q` is `kappa log(q0/q)`.

Under constant supplied power `P0>0`, Theorem D2 gives the exact trajectory

`q(t)=q0 exp[-P0 t/kappa]`.

For every finite `t`, `q(t)>0`; `q(t)->0` only as `t->infinity`. Power remains positive and work continues at every finite time. There is no completed state and no subsequent exhausted-work phase. The separation is exactly positive in 3D at every finite time.

This example proves coherence of an asymptotic last mile with divergent density, infinite total work, and bounded positive power. It does not prove that an application has this density.

### Example S2: spherical scaffold with divergent but integrable density and no finite-time exhaustion

Use the same `K`, `B(q)`, `V`, and `J`. Fix `0<alpha<1`, give `kappa` the corresponding units `energy*length^(alpha-1)`, and set

`rho(q)=kappa q^(-alpha)/[4*pi(a+q)^2]`,

so `M(q)=kappa q^(-alpha)`. Density diverges, but total work is finite:

`W_*=kappa q0^(1-alpha)/(1-alpha)`.

Choose the power schedule

`P(t)=lambda W_* exp(-lambda t)`, `lambda>0`.

Its cumulative energy is `A(t)=W_*[1-exp(-lambda t)]<W_*` at every finite time. The exact state is

`q(t)=q0 exp[-lambda t/(1-alpha)]`.

Indeed, remaining work is

`C(q(t))=kappa q(t)^(1-alpha)/(1-alpha)=W_* exp(-lambda t)`,

and `-Cdot=P`. Therefore:

- density diverges;
- total work is finite;
- every finite time has exact separation `q(t)>0`;
- power and progress remain strictly positive at every finite time;
- cumulative work tends to, but never equals, `W_*` at a finite time.

This is the requested positive finite-time separation without illicit completion or an exhausted phase. It also refutes “finite total work implies finite arrival.” The missing hypothesis is a sufficiently persistent power schedule, such as a positive lower bound.

For contrast only, constant power `P0` would attain the boundary after `W_*/P0` if exact attainment were allowed. That trajectory is a counterexample to “divergent density forces infinite arrival,” but it is not admitted as an intended author-model trajectory because the author excludes zero separation.

### Example S3: homothetic ellipsoidal scaffold with an exact Jacobian

Let

`K={x: x1^2/a^2+x2^2/b^2+x3^2/c^2<=1}`, `a,b,c>0`,

with volume `V0=4*pi*a*b*c/3`. Let `B(q)=(1+q)K`, with dimensionless `q>0`. Then `K` is fixed and nondegenerate, `K subset int B(q)`, and

`V(q)=V0[(1+q)^3-1]`, `J(q)=3V0(1+q)^2`.

The Hausdorff boundary separation is positive for every `q>0`; along each ray from the center the radial separation is exactly `q` times the ideal radial length, hence lies between `q min(a,b,c)` and `q max(a,b,c)`.

For constant volume density `rho0`,

`M(q)=3rho0 V0(1+q)^2`,

`W_*=rho0 V0[(1+q0)^3-1]<infinity`.

Choosing remaining work `C(q(t))=C(q0)e^{-lambda t}` gives the exact nonattaining trajectory

`q(t)=[1+((1+q0)^3-1)e^{-lambda t}]^(1/3)-1>0`

and power `P(t)=lambda C(q0)e^{-lambda t}>0`. This shows that nonattainment does not require divergent density at all; it can be entirely kinetic. Again there is no finite completed or exhausted interval.

### Example S4: smooth normal offsets and why nondegeneracy matters

If `K` has `C^2` boundary and positive reach, the outer parallel body at small depth `q` has

`J(q)=A(K)+2H_int q+4*pi q^2`

for convex `K`, where `A(K)>0` is surface area and `H_int` is the integrated mean curvature (Steiner’s formula). Hence `J(q)->A(K)` is positive and finite. Near a regular fixed 3D ideal, density and depth-marginal cost therefore have the same power-law integrability class. A degenerate “ideal” of lower dimension or a singular coordinate can make `J` vanish or blow up and changes that classification; such behavior must be stated, not smuggled into the word density.

## 7. Counterexamples and failure of assumptions

### Counterexample C1: divergent density, finite work, finite permitted arrival

In Example S2, use constant power `P0` and permit the endpoint. Density diverges for `0<alpha<1`, work is finite, and arrival occurs at `T=W_*/P0`. Therefore divergent density implies neither infinite work nor infinite arrival.

### Counterexample C2: finite work, infinite arrival

Example S2 with exponentially decaying power has `W_*<infinity` but no finite arrival. Thus finite work does not imply finite time without a lower/persistence condition on power.

### Counterexample C3: bounded density, infinite-time approach

Example S3 has constant density and finite work but an exponentially decaying schedule that leaves `q(t)>0` for every finite time. Thus neither density divergence nor infinite work is necessary for asymptotic nonattainment.

### Counterexample C4: infinite work, finite calendar horizon without local integrability at the horizon

Let `M(q)=kappa/q`, choose horizon `T>0`, and prescribe

`P(t)=kappa/(T-t)` for `0<=t<T`.

Then `A(t)=kappa log[T/(T-t)]` and the exact state is `q(t)=q0(T-t)/T`. Thus `q(t)->0` as `t up to T`, although work diverges. The schedule supplies infinite energy in finite calendar time and is not integrable on `[0,T]`; it has no finite-energy value at the horizon. Therefore “infinite work implies infinite calendar approach time” needs local integrability through every claimed finite arrival horizon (a finite upper power bound is a simple sufficient assumption). Infinite work still forbids a finite-energy completion.

### Counterexample C5: no upper power bound, no rate conclusion

Let raw-volume efficiency be `1/rho=q->0`. If `P=1/q`, raw-volume progress rate is one; if `P=1/q^2`, it diverges. Diminishing progress per energy does not imply slowing progress per time without an upper power bound.

### Counterexample C6: no lower power bound, no finite-arrival conclusion

For any finite `W_*`, `P(t)=W_*e^{-t}` has cumulative energy strictly below `W_*` at every finite time and tends to it only asymptotically. A positive lower bound would rule this out. An infinite total integral alone is also insufficient to give a uniform time bound unless one knows when the threshold is crossed, though continuity and `A(t)->infinity` do ensure every finite threshold is eventually crossed.

### Counterexample C7: time-varying field breaks “remaining cost decrease = progress”

Keep the scaffold fixed at `q(t)=q0` and let `rho(x,t)=e^{-t}rho0(x)`. Then

`C(t)=integral_Omega(q0) rho(x,t)dV=e^{-t}C(0)`

decreases strictly while geometric progress is exactly zero. Conversely, `rho=e^t rho0` makes remaining cost rise with zero geometric decay. Therefore a changing capability/difficulty field can alter assessed remaining work without moving the scaffold.

For a sufficiently regular moving residual region, Reynolds transport gives

`dC/dt = integral_Omega(t) partial_t rho dV + integral_boundary B(t) rho v_n dA`,

with the inner ideal fixed. The removal-power term is

`P_rem=-integral_boundary B(t) rho v_n dA`

when inward normal speed has `v_n<=0`. Hence

`dC/dt=integral_Omega partial_t rho dV-P_rem`.

Only for a static field (`partial_t rho=0`) and the declared conversion rule does `-Cdot=P_rem`. A drop in `C` is not by itself evidence of removed volume.

### Counterexample C8: endpoint state does not determine work without path assumptions

In a static additive shell model, a monotone nested path removes each volume element once, so its work is the volume integral and is endpoint-determined. Drop monotonicity or no-rework. Move from `q0` to `q1`, expand back to `q0`, then remove again to `q1`, assigning positive cost to both removal passes. The same final scaffold now costs at least twice the one-pass removal work (plus any expansion cost). Repeating the loop makes cost arbitrarily large with identical endpoints.

Alternatively, in a multidimensional scaffold space, let two equal-volume patches have densities `rho_L=1` and `rho_H=N`. A path removing the low-cost patch first and a path removing the high-cost patch first have the same raw-volume progress but energies differing by factor `N`. Unless the endpoint specifies exactly which spatial subset remains, a scalar volume coordinate does not determine cost. Thus one must specify a nested path, a full residual set, or an optimization convention (minimum, maximum, or expected work).

### Counterexample C9: weighted progress can reverse a density-only diminishing-return claim

Let `rho(q)=1/q`. For raw volume, efficiency is `q->0`. If weighted progress uses `w(q)=1/q`, then `dY/dE=1` identically. If `w(q)=1/q^2`, weighted efficiency is `1/q->infinity`. The density has not changed; the progress measure has. This is not a paradox but a units/valuation choice.

### Counterexample C10: a coordinate Jacobian can fake marginal divergence

Let physical gap depth be `q` with `rho=1` and `J_q=1`. Reparameterize by `q=u^2`. Then `J_u=2u` and `M_u=2u`; reparameterize instead by `q=sqrt(u)`, giving `M_u=1/(2sqrt(u))`, which diverges as `u->0`. Physical density remains one and total work is unchanged. Therefore divergence of energy per coordinate is not automatically divergence of energy per residual volume.

## 8. Strongest surviving theorem package

Under a fixed nondegenerate ideal, a declared nested scaffold path, a positive absolutely continuous volume Jacobian, a static additive required-energy density, and exact conversion of supplied power into removal work:

1. `M=rho J` is energy per gap coordinate; `rho` alone is energy per raw volume.
2. Work is the line/volume integral `integral rho J dq`.
3. Progress efficiencies are exactly `1/(rho J)` for depth, `1/rho` for raw volume, and `w/rho` for weighted volume.
4. The cumulative-energy clock `F(q(t))=integral_0^t P` is exact.
5. Permitted arrival is governed by whether cumulative power reaches total work, while state-dependent arrival is governed by `integral M/p`.
6. For a regular 3D ideal with `J` bounded above and below and `rho comparable q^(-alpha)`, density diverges iff `alpha>0`, work diverges iff `alpha>=1`, and for `p comparable q^beta` time diverges iff `alpha+beta>=1`.
7. Vanishing efficiency and monotone diminishing efficiency have the sharp ratio criteria in Theorem D5.
8. The no-zero-gap author condition is coherently realized by many trajectories, including both infinite-work/constant-power and finite-work/decaying-power examples. It is not derived from density alone.

Without the static-field assumption, remaining-cost changes mix geometric removal with field revaluation. Without a nested/no-rework path, endpoint volume need not determine work. Without an upper power bound or local integrability at a proposed finite horizon, infinite required work need not force an infinite calendar horizon (though it still forces infinite supplied energy). Without a positive lower or threshold-crossing condition, finite work need not yield finite arrival. Without fixing the progress measure and its units, “diminishing returns” is underdetermined.

## 9. What is proved, refuted, and open

### Proved conditionally

- Exact Jacobian, marginal-cost, total-work, efficiency, and power-clock formulas.
- Sharp work and time integrability criteria.
- Sharp diminishing-return criteria for depth, raw volume, and declared weighted volume.
- Exact 3D spherical and ellipsoidal nonattaining constructions with positive finite-time separation and no exhausted phase.
- Necessity of the stated power/staticity/path qualifications through explicit countermodels.

### Refuted as unconditional statements

- “Divergent density implies infinite total work.”
- “Divergent density implies infinite arrival time.”
- “Finite total work implies finite arrival time.”
- “Diminishing progress per energy implies slowing progress per time.”
- “A decrease in assessed remaining work proves scaffold movement.”
- “A scalar endpoint gap or removed volume always determines expended work.”
- “Divergence of energy per an arbitrary coordinate is divergence of volume density.”

### Open / not claimed

- Which density, Jacobian, progress weight, trajectory, and power schedule fit any particular school of thought.
- Whether receptivity or adoption selection generates any exponent `alpha`.
- Whether energy is literal joules or another calibrated expenditure unit.
- Any universal causal relation from beliefs to scaffold movement.
- Empirical truth of a last-mile law across applications.

## 10. Supplementary executable checks

`check_density.py` verifies symbolic identities for the sphere and ellipsoid, exact work-clock solutions, exponent classifications on representative values, coordinate invariance, weighted-progress formulas, the finite-horizon singular-power counterexample, and numerical quadrature/ODE residuals. Its JSON output is `verification.json`. These checks are supplementary regression evidence, not substitutes for the proofs above, not a proof-assistant certificate, and not empirical validation.
