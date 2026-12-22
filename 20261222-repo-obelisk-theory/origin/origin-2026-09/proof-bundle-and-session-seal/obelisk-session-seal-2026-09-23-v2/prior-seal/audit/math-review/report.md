# Obelisk mathematics/formula/geometry/proof delta audit

**Audit boundary.** Read-only assessment of commit `12e1cf1ef69c6425c73822f74916d4f636f1ec9a`, package `docs/research/obelisk-three-layer-reproof`, against the 22 founder messages in `/Users/founder/.hermes/tmp/obelisk-155232187-audit/DIALOGUE.md`. No repository or canonical source was changed. The exact computations in `diagnostics.py` / `diagnostics.json` are **synthetic diagnostics, not proofs or observations of the theory**.

## Verdict

The discussion requires a substantial extension of the modeled **exterior scaffold state and work mechanism**, but it does not invalidate the core typed product or most existing conditional mathematics.

There is no demonstrated contradiction among the founder's new claims once these distinctions are respected:

1. per-capita activation versus total effort;
2. installed exterior volume versus an as-yet-untyped fixed “area” comparison;
3. geometric evenness versus equal marginal returns;
4. smoothness, symmetry and height-profile alignment;
5. semantic-expression efficiency on the cone versus progress-work efficiency while approaching the cone;
6. remaining opportunity versus capacity to exploit it.

The main defects are missing constitutive bridges and theorem overreach if the current sufficient subclass is mistaken for the intended full 3D mechanism. Two small conjunctions are genuinely impossible:

- **affine radial profile in height + shared rim/apex + nonflush gap**; and
- **the C3 allocation law `e=Eθ(1-a)` + an all-else-equal requirement that effort supplied strictly increases with the same activation variable**.

Neither impossible conjunction is currently imposed as a universal theorem. The first tells the revision not to define the founder's “linearity” as literal affine `R(h)`. The second preserves C3 as conditional algebra but prevents citing it as the new activation-to-effort mechanism.

## 1. Geometry: what already covers full 3D and what does not

### 1.1 Non-axisymmetric scaffold shapes already fit S9

S9 uses `R:S¹×[0,1]→[0,1]`, not merely `R(h)`, so the radius may vary both with height and angular direction. Its constraints

`1-h ≤ R(θ,h) ≤ 1`, `R(θ,0)=1`, `R(θ,1)=0`

encode the cylinder bound and shared rim/apex while permitting a lopsided exterior (`proofs/surface.md:108-120`; `MODEL.md:240-244`). This is compatible with the founder's correction that the gap varies in three dimensions and may be close on a quantitative side while far on a means side (`DIALOGUE.md:564-578`, founder message `1552316897171865671`). H10 also permits angularly varying partition weights `w_j(θ,h)` (`proofs/height-composition.md:145-169`).

The exact diagnostic D2 constructs two admissible smooth profiles with the same installed exterior volume `11π/120`:

- axisymmetric: `R=1-h+(1/2)h(1-h)`;
- lopsided: `R=1-h+h(1-h)(a+(1/4)cos θ)`, `a=(-20+√574)/8`.

Their volume difference is exactly zero. Therefore `G` does not identify symmetry or the 3D configuration. This supports, but does not empirically prove, the founder's warning that one successful side or an average misses the whole shape (`DIALOGUE.md:568-576`).

### 1.2 H10 is only a strict-interior subclass

For finite times H10 assumes every logistic coefficient satisfies `0<β_j<1`; because the nonnegative weights sum to one, it gives `R>1-h` at every interior height (`proofs/height-composition.md:149-169`). It therefore cannot represent an **exactly flush interior patch** alongside a positive gap elsewhere. General S9 can: its inequality allows equality on a patch and strict inequality elsewhere (`proofs/surface.md:108-120`).

The founder's “really flush” quantitative side may be colloquial rather than exact (`DIALOGUE.md:564-576`). The theorem scope must say:

- H10 remains a valid nonflush logistic-profile witness;
- it is not a theorem over every S9 profile, every locally flush profile, or every lopsided scaffold;
- an extension to local flushness requires a new boundary-capable evolution law, not merely relabeling H10.

### 1.3 Shared apex/rim/cylinder constraints remain valid

The new discussion explicitly remembers the shared apex (`DIALOGUE.md:498-510`, message `1552310075253596161`) and does not withdraw the rim/cylinder constraints. S9's common endpoint and positive-aggregate-gap results survive. In particular, zero separation at rim and apex still coexists with positive installed exterior volume (`proofs/surface.md:112-120`; `MODEL.md:242`). The historical homothetic family remains mathematically valid only in its old scope and still must not be transferred to this geometry (`proofs/surface.md:122`; `MODEL.md:244`).

## 2. “Linearity,” lower-versus-upper shrinkage, smoothness and symmetry

The new source distinguishes four properties that the active package does not yet jointly type.

### 2.1 Literal affine height is impossible for a nonflush profile

If “linear profile” were defined as `R(h)=α+βh`, the shared endpoints force `α=1`, `β=-1`, hence `R(h)=1-h`, exactly the cone. The exterior gap is zero. Diagnostic D1 verifies this symbolically.

Thus the conjunction

`affine in h` + `R(0)=1` + `R(1)=0` + `G>0`

is contradictory. The founder did not explicitly adopt affine `R`; the dialogue instead describes an alignment relation in which an inward upper movement calls for a greater lower narrowing (`DIALOGUE.md:498-516`, messages `1552310075253596161`, `1552311301018222605`). The revision must therefore preserve **“linear profile” as an unresolved geometric relation**, not silently equate it with an affine radial graph.

### 2.2 Lower-versus-upper shrinkage needs a typed comparison

The current equations do not imply “if the upper region moves inward, the lower region must shrink even more.” Endpoint constraints only fix `δ(θ,0,t)=δ(θ,1,t)=0` for `δ=R-(1-h)`; they impose no ordering on interior changes. H10's common factor `h(1-h)` is symmetric about `h=1/2`, and angular/height weights can alter that pattern (`proofs/height-composition.md:149-169`).

To state the founder's relation mathematically, a future revision must declare, without prematurely choosing it:

- which upper and lower locations are paired;
- whether “more” compares radial displacement, normal displacement, local volume change, surface displacement, or another declared quantity;
- whether it is instantaneous, finite-step, or a shape admissibility condition;
- how angularly different regions are handled.

Only after those types are fixed can an inequality be stated. The present source does not license a metric or a universal lower/upper pairing.

### 2.3 Smoothness, symmetry and linearity are independent

The founder corrected the assistant twice: evenness concerns the **shape**, not equal marginal returns (`DIALOGUE.md:524-536`, message `1552314420061806613`), and uneven progress is not inherently destabilizing; its effect depends on the starting shape and where work occurs (`DIALOGUE.md:552-562`, message `1552316180952256524`). Those corrections rule out both substitutions.

Mathematically:

- a surface can be smooth and lopsided (diagnostic D2);
- it can be rotationally symmetric but nonlinear in height (`R=1-h+(1/2)h(1-h)`);
- it can be continuous but jagged/non-differentiable in angle by replacing `cos θ` with `|cos θ|` in an admissible bounded coefficient;
- a literal affine shared-endpoint profile is flush, as above.

S9 assumes continuity, not differentiability, curvature bounds, rotational symmetry, or a jaggedness functional (`proofs/surface.md:108-118`). No current theorem links any such property to stability. The new hypothesis needs separate predicates for:

- symmetry under a declared group of transformations;
- smoothness/regularity or jaggedness;
- the still-unresolved profile-alignment notion called linearity;
- a non-geometric stability outcome.

No unapproved norm, curvature penalty or stability functional should be inserted.

## 3. Fixed envelope **area** is not installed exterior volume

The founder holds “a given total area of envelope space” fixed while proposing that linearity and symmetry affect stability (`DIALOGUE.md:486-496`, message `1552309041219371040`). The active model instead defines `G` as a three-dimensional exterior **volume** (`proofs/surface.md:112-118`; `MODEL.md:234-242`; `proofs/coupling.md:110-116`).

This is a missing typed comparison, not a contradiction. “Area of envelope space” could refer to lateral scaffold area, total scaffold boundary area including caps, cone-to-scaffold cross-sectional area, or colloquially to volume. The mathematics must not choose among them.

If a later application chooses lateral area for a radial graph, its integrand depends on derivatives of the profile—schematically `sqrt(R²(1+R_h²)+R_θ²)`—whereas `G` depends on `R²-(1-h)²`. They are different observables. Holding one fixed does not hold the other fixed. Diagnostic D2 already proves that holding `G` fixed does not hold shape fixed.

Required update:

1. introduce a separately typed `A_env(S)` only after its geometric locus and measure are declared;
2. state fixed-area comparisons as comparisons between states, not automatically as a conservation law along time;
3. retain `G` for installed exterior volume and C7 volume accounting;
4. do not claim stability follows from either scalar without a declared outcome/transition bridge.

## 4. Per-capita activation, total effort and production

### 4.1 The new source does not authorize `E=N·a`

The founder clarified that L2 is “in a certain sense” per-capita activation; a larger group at the same per-capita activation has more total effort input (`DIALOGUE.md:394-410`, messages `1552300577885523991`, `1552301971845943307`). The earlier “linearly, all else equal” answer was immediately clarified after the assistant had conflated effort required, effort supplied and efficiency (`DIALOGUE.md:382-410`). It therefore does **not** ratify an exact universal identity `E=N·a`.

M2 correctly says L2 is activation, not expenditure or achieved progress (`MODEL.md:18-30`). That distinction survives. What is missing is a constitutive bridge with separate types, for example at the abstract level:

- group population/exposure/capacity record;
- per-capita activation readout from that group's retained participant record;
- total mobilized effort as an application output;
- productive conversion of that effort by region and time.

The functional forms and calibration remain application parameters. “All else equal, larger group gives more total input” can be imposed as a monotonicity condition after the relevant “else” is declared; it does not select proportionality.

### 4.2 H10 cannot express population-size scaling as written

H10 uses scalar activation `a(t)` in `β'_j=-τaβ_j(1-β_j)I_ju_j` and contains no group size variable (`proofs/height-composition.md:157-169`). Diagnostic D3 evaluates its one-channel formula at fixed displayed inputs and gets `G'=-π/40` for both `N=10` and `N=1000`, because `N` is absent.

This does not make H10 false. It narrows its scope to a normalized per-capita/aggregate-rate construction whose scale is already hidden in `τ`, controls or other supplied parameters. H10 cannot be cited as the new per-capita-to-total-effort-production law unless an explicit, non-double-counting population/capacity bridge is added and its observer is rederived.

### 4.3 C3's old allocation direction must not be reused as the new mechanism

C3 assumes `e_i=E_iθ_i(1-a_i)` (`proofs/coupling.md:39-60`). At fixed `E=θ=1`, diagnostic D4 gives effort `3/4` at activation `1/4` and `1/4` at activation `3/4`. This runs opposite to a premise that supplied effort rises with the same activation variable, all else equal.

C3 already labels that rule as an added historical allocation assumption and not a universal activation law (`proofs/coupling.md:43-48`; `PROOF.md:61-71`). Its affine comparison theorem remains correct under its own premises. Required scope correction: preserve C3 as a conditional countermodel/theorem, but do not present it as evidence for the newly clarified activation-effort mechanism.

## 5. Group/region fields, overlap and production

The founder now supplies a richer index structure:

- groups differ in specialties, technology, resources and human capital;
- each group can work only on some region;
- group regions may overlap;
- each group has an endogenous continuous distribution of effort required per unit progress (`DIALOGUE.md:406-422`, messages `1552301971845943307`, `1552303515903201402`).

M3/M18 already retain cost fields, contacts, resources and regional discrepancy (`MODEL.md:34-42`, `MODEL.md:234-238`), and C7 proves finite-additive accounting on a **disjoint spatial partition** (`proofs/coupling.md:110-124`). M7/P8 correctly separates required-input density from installed volume and stored energy (`MODEL.md:91-108`; `PROOF.md:81-91`). These are reusable.

What is not yet represented is the full group-by-region interface. A future equation family must type, but not preselect:

- group records and time-varying population/capacity;
- each group's accessible subset or exposure relation;
- group-specific local marginal required-input/cost data;
- allocation of group effort over accessible locations;
- an interaction/conversion rule for overlapping effort;
- local reduction/reopening and aggregation to the chosen whole-system observable.

C7's disjoint regions can still be used for geometric accounting after overlap effects have been converted into local net rates. It cannot itself add overlapping group contributions or prove a production law. C4's same-histogram/different-cost-association result remains directly relevant: a scalar activation histogram cannot recover group-cost association (`proofs/coupling.md:68-80`).

## 6. Asymmetric diminishing returns and the two frontier domains

The founder states that further shrinkage becomes more costly closer to the axiomatic cone and later emphasizes **asymmetrically diminishing returns** across the lopsided shape (`DIALOGUE.md:382-386`, message `1552299865068019712`; `DIALOGUE.md:638-656`, message `1552321075491246155`). This strengthens the need to carry last-mile cost as a spatial/group-specific hypothesis. It still supplies no exponent, distance metric, effort unit, or global integrability/nonattainment result.

M7 currently calls rising last-mile density tentative and correctly refuses an exponent (`MODEL.md:91-99`). C5 proves a valuable limitation: even `c(g)=g^{-p}` diverging pointwise does not imply infinite total work or nonattainment when `p<1` (`proofs/coupling.md:82-92`). Preserve that theorem. Update the prose status to reflect the new founder hypothesis while retaining the theorem's warning that:

- “closer” needs a declared local discrepancy coordinate;
- asymmetric comparisons need group/location conditioning;
- diminishing marginal returns do not select a cost exponent;
- divergence, total work and arrival time remain separate.

### Frontier scope is compatible, not a blind deletion

The new statement “the axiomatic surface is not the efficient frontier itself” occurs in a discussion of effort per unit **scaffold shrinkage** (`DIALOGUE.md:382-390`). A13's CE is explicitly a different frontier: author effort, argument salience and reader clarity for semantic expressions under axiomatic alignment (`proofs/applications.md:151-159`; `MODEL.md:246-252`). The original dialogue confirms that older domain (`sources/l3-closure/ORIGINAL-DIALOGUE.md:1937-1962`, founder row 3311).

These are jointly consistent if scoped:

- **semantic-expression frontier CE:** retained hypothesis and restricted finite nondominance/placement theorem;
- **progress-work frontier:** the cone is a costly ideal limit, not asserted to maximize shrinkage efficiency.

The risky text is any unqualified “cone surface is the efficient frontier” or any transfer of A13 into scaffold production. A13/S10 remain valid at their semantic comparison scope; they must not establish a physical/social last-mile optimum.

## 7. Shape, workforce distribution, mobilization and population collapse

The founder proposes fewer potential workers high on the scaffold and many more near material conditions; a mobility shock changes the workforce distribution but does not by capacity alone determine the resulting shape (`DIALOGUE.md:524-550`, messages `1552314420061806613`, `1552315694018986015`). The later correction expressly rejects “uneven progress itself” as destabilizing (`DIALOGUE.md:552-562`). Therefore a revised mechanism must keep separate:

- potential workers/capacity;
- actual allocation and progress;
- resulting shape;
- stability outcome.

The founder also supplies a failure mode where destructive means deplete people/resources until no progress work can be done even while the gap is large (`DIALOGUE.md:615-636`, message `1552320257060769993`). Current H10 fixes a finite participant set and assumes positive continuous activation (`proofs/height-composition.md:145-175`). H7 handles empty populations only as static inoperative cases (`proofs/height-composition.md:104-116`). No current theorem covers a trajectory in which population/capacity collapses to that boundary.

Required update:

1. add time-varying group population/capacity to application state;
2. separate per-capita activation from total feasible effort;
3. allow gap/opportunity to grow while feasible productive work tends to or reaches zero;
4. scope H10 to intervals on which its fixed nonempty population and positive-readout premises hold;
5. at an actually empty receptor population, report inoperation under the existential L1 bridge rather than fabricate numeric L2/V.

No mortality law, suppression threshold, cost exponent or stability functional is supplied by the dialogue. “No longer thwartable” remains a threshold relation whose organizing capacity, suppressive capacity, group-specific costs and available work must be declared prospectively; it cannot be defined retrospectively by successful revolt (`DIALOGUE.md:615-656`).

## 8. Equation and theorem-scope delta

The update should add a **typed interface**, not a single guessed master equation. At minimum the active mathematical exposition needs symbols for the following roles, with application-specific maps left explicit:

- `S(t)` or `R(θ,h,t)`: full exterior scaffold shape;
- `G(S)`: installed exterior volume, retained from S9;
- `A_env(S)`: only if and after the founder's fixed-area object is identified;
- group records `(P_g,D_g)` and per-capita activation readouts `a_g`;
- total mobilized effort/capacity `E_g`, not definitionally equal to `a_g` or `N_ga_g`;
- group accessibility/contact relation over scaffold regions, allowing overlap;
- group/location/time cost or required-input fields;
- local productive and reopening rates under a declared interaction/conversion law;
- separate geometric regularity/evenness descriptors and a separately observed stability outcome.

The following implications must remain **hypotheses or constitutive assumptions**, not be presented as consequences of `V=L2·L3`:

- activation/population → total effort;
- effort/cost/overlap → local progress;
- local shape descriptors → stability;
- last-mile proximity → a specified marginal-cost curve;
- organized/suppressive capacity and returns → an action threshold;
- population destruction → a particular collapse trajectory.

The whole-system product remains usable as a signed readout once an L3 observation is declared. It does not become total effort, production, stability, area or volume. Any revised motion/product bridge must be rederived and checked for activation counted exactly once, as H10 currently does for its own restricted law (`proofs/height-composition.md:161-169`; `proofs/coupling.md:122-124`).

## 9. Proof reuse map

| Existing result | Disposition | Exact reusable content | New boundary |
|---|---|---|---|
| P1 / Core product algebra | **Reuse unchanged** | Bounds, sign, operative `V=0 iff L3=0` under `L2>0` (`PROOF.md:11-17`) | No effort, production, shape or stability implication |
| P2–P4 | **Reuse unchanged** | Tagged operativity/missingness; scalar information loss; compatibility/direct-image loss (`PROOF.md:19-43`) | Per-capita reading still needs declared group/population bridge |
| P5 / historical cone homothety | **Historical only** | Its enclosure/cubic-volume theorem remains valid (`PROOF.md:45-57`) | Not shared-rim/apex/cylinder geometry |
| S9 | **Core geometry reuse** | General angular radial graph, cylinder containment, shared rim/apex, volume, flush iff zero (`surface.md:108-122`) | Not every non-radial scaffold; continuity only; no area/stability law |
| H10 | **Preserve, narrow explicitly** | Arbitrary-finite nonflush logistic profile and derived observer (`height-composition.md:145-175`) | No exact local flush, population-size scaling, group overlap production, stability theorem or exhaustive shape class |
| C2 | **Reuse** | Product magnitude does not entail geometric acceleration (`coupling.md:31-37`) | Still blocks causal claims from `V` alone |
| C3 | **Reuse conditional algebra; detach mechanism** | Affine matched-state theorem under displayed laws (`coupling.md:39-66`) | Its `1-a` allocation is not the new activation-effort mechanism |
| C4 / P3 | **Reuse** | Cost/activation association nonidentification and allocation bound (`coupling.md:68-80`) | Does not select group cost field or optimizer |
| C5–C6 / P7–P8 | **Reuse** | Last-mile integrability limits, zero/nonattainment distinctions, small incompatible conjunctions (`coupling.md:82-102`) | No cost exponent or universal nonattainment conclusion |
| C7 | **Reuse accounting** | Additive local exterior-gap balance; maintenance/opportunity distinctions (`coupling.md:110-124`) | Disjoint accounting regions are not overlapping group production channels |
| C8 | **Reuse at semantic-measure scope** | Shared finite reference measure and information-loss limits (`coupling.md:126-134`) | Not envelope area, installed volume or effort density |
| T1–T8 | **Reuse under declared laws** | Zero-permitted observation, endpoint and logit criteria (`temporal.md:1-83`) | No population-collapse or universal effort law |
| A10 | **Reuse** | Maintenance can be grossly active at zero net movement (`applications.md:120-132`) | No universal pressure/cost law |
| S10/A13 | **Reuse only for semantic-expression CE** | Finite nondominance and conditional frontier placement (`surface.md:124-138`; `applications.md:151-159`) | Must not be transferred to progress-work efficiency near the cone |
| S12 symmetry observation | **Reuse** | Total gap and asymmetry can move independently (`surface.md:150-162`) | Does not define symmetry, smoothness, evenness or stability |

## 10. Exact diagnostics

Executed with:

```text
/Users/founder/Developer/canonicle-build-product/.venv/bin/python \
  /Users/founder/.hermes/tmp/obelisk-155232187-audit/math-review/diagnostics.py
```

Observed exit code: `0`. Exact results are in `diagnostics.json`.

- **D1:** shared-endpoint affine profile solves to `R=1-h`; gap integrand `0`.
- **D2:** smooth axisymmetric and lopsided profiles both have installed exterior volume `11π/120`; exact difference `0`.
- **D3:** one-channel H10 example has `A_total=π/20`, `G'=-π/40` for both synthetic `N=10` and `N=1000` because no `N` occurs.
- **D4:** C3's auxiliary rule gives effort `3/4` at `a=1/4` and `1/4` at `a=3/4`; difference `-1/2`.

These diagnostics establish only the stated algebraic limitations. They do not validate the founder's stability, social mobilization, cost, revolt or population-collapse hypotheses.

## 11. Incorporation priorities

1. Correct the explanatory scope first: full 3D shape, per-capita activation, area/volume distinction, separate shape/stability and the two frontier domains.
2. Extend the abstract state with group × region accessibility, costs, capacity/population and overlapping interaction interfaces, without selecting their functional forms.
3. State the new alignment, evenness, smoothness and asymmetric-return claims as hypotheses with named-but-unselected comparison data.
4. Preserve S9 and all restricted theorems; narrow H10/C3/A13 at their exact interfaces.
5. Add proof obligations only after a concrete application declares its area object, discrepancy, effort scale, conversion law and stability outcome.

No interior state or interior evolution model is required. The theoretical interior can retain its explanatory/semantic role while the new mathematics concerns the observed exterior scaffold and application state (`MODEL.md:246-260`).
