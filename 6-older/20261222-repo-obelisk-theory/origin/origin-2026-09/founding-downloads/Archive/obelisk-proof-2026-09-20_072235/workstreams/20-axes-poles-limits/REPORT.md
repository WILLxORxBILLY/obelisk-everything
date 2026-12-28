# Axes, poles, center/perimeter, and the unresolved `T3` limit

## Verdict

The omitted material admits a rigorous **conditional realization**, but not a source-derived unique geometry.

1. A three-dimensional conical carrier can have a strictly enclosing, everywhere positive-gap scaffold while every horizontal slice displays the author's top-down circle, the `isn't`–`is` and `ought not`–`ought` axes, a center, a perimeter, and four labeled poles.
2. In one explicit Euclidean cross-sectional realization, the four poles are exactly the directions of minimum scaffold-to-ideal approach. This result requires an anisotropic gap function whose minima are linked to the poles. The qualitative pole labels alone do not imply it.
3. Full rotational symmetry, a chosen coordinate frame, pole-minimal distance, and anisotropic gaps are different commitments. A circular ideal can retain full rotational symmetry while the labeled axes break that symmetry; an isotropic scaffold makes every direction equally short; and an anisotropic scaffold can make either the poles or non-pole directions shortest.
4. “The most potent semantic truths within that local space” remains an author description. Neither semantic potency nor truth has a source-defined numerical map, and neither is a distance definition. They can be added consistently as separate predicates or orders, but cannot be derived from path length.
5. The exact token `T3` remains unmapped. It must not be silently replaced by `L3`, the positive gap `q`, or a signed rate. Gap, signed-rate, isolated-zero, no-zero-interval, and window-average readings have different compatibility facts. The source does not choose among them.

This report proves existence and non-entailment results. It does not claim that its coordinates, gap profile, metric, or contextual placement rule were selected by the author or empirically realized.

## 1. Source boundary and preserved modality

The controlling source is the recovered dialogue in `reading/part-06.txt`, with later scaffold corrections in `SOURCE_CONTRACT.md`.

| Source | What is actually stated | Status retained here |
|---|---|---|
| T127, lines 98–100 | Looking directly downward, the cone “looks like a circle”; “that circle has axes”; the axes range from “isn't to is” and from “ought not to ought.” | Author proposal/affirmation. No numerical scale or metric is supplied. |
| T129, lines 120–121 | The outer edges “i think” are the things with the most application or that share a surface with the material world; standalone “the” or “a” is proposed for the center. | Tentative author proposal. “Most application” is not operationally defined. |
| T130, lines 123–134 | The assistant suggests minimal standalone commitment, contextual placement, and a distinction between broad applicability and material specificity. | Assistant interpretation, not automatically adopted. |
| T131, lines 136–137 | The poles “represent the shortest path between the real material world and the axiom,” are “boundaries of axiomatic allowance,” and are “the most potent semantic truths within that local space.” The cone is “not real, only approachable.” | Author claim at the qualitative level. The source supplies no endpoints, admissible paths, metric, potency map, or truth semantics from which a shortest-path theorem could yet follow. |
| T132, lines 139–150 | The assistant reads the cone as an ideal boundary, says shortest path needs a measure, and proposes an exhausted-transformations interpretation. | The metric warning is valid; the proposed exhaustion reading was not accepted in the next author turn and is not imposed here. |
| T133, lines 152–153 | “completion can't actually happen because T3 can't ever actually be 0, it is instantaneous, not measurable by time. the material world is measurable by time”. | Exact token and wording preserved. Its mathematical type remains unresolved. |
| T134, lines 155–164 | The assistant reads `T3` as a zero with no duration, permits an instantaneous sign crossing, and distinguishes a zero window average. | Unconfirmed assistant interpretation, analyzed below but not attributed to the author. |
| `SOURCE_CONTRACT.md:14–17,24` | The ideal is unoccupied and approachable; separation never reaches zero; the worked surface is a scaffold whose gap can shrink or expand; literal rotation is only a candidate realization; measurement is application-dependent; `T3` must not be silently identified with `L3`. | Latest constraints governing every candidate construction here. |

The source therefore supports the names, orientations, and intended qualitative roles. It does **not** yet fix real-valued coordinates, a path class, a metric, the relation of radial position to application, a truth valuation, a potency order, or the type of `T3`.

## 2. Types that must remain separate

The following objects are different even if one application later links them:

- `D`: a top-down semantic display disk;
- `(x,y)`: optional display coordinates for the two named axes;
- `h`: semantic-resolution height;
- `I`: an unoccupied ideal boundary;
- `W`: a worked/material-side scaffold strictly outside `I`;
- `g`: a geometric separation selected for one realization;
- `d` or `L`: a declared distance or path-cost rule;
- `Pot`: an optional semantic-potency predicate/order;
- `Val`: an optional local truth/semantic valuation;
- `T3`: the unresolved source token;
- `q`: fresh notation for a positive gap, used only when explicitly declared;
- `v=q'`: a signed rate, which is not the gap itself.

In particular, none of the following identities is licensed by the source:

`Pot = 1/d`, `Val = Pot`, `T3 = q`, `T3 = q'`, `T3 = L3`, or “semantic perimeter radius = material gap.”

## 3. A joint three-dimensional, positive-gap realization

### Construction AP0 (editor-added realization)

Choose `R,H,epsilon,delta_0,delta_1 > 0`. Let the ideal solid carrier be the right circular cone

`K = {(r,theta,z): 0 <= z <= H, 0 <= r <= R(1-z/H)}`.

Its top-down projection is the radius-`R` disk. At each height `z<H`, its cross-sectional ideal boundary is the circle

`I_z = {(r,theta,z): r=R_z}`, where `R_z=R(1-z/H)`.

Declare an oriented top-down frame:

- `theta=0`: `is`;
- `theta=pi`: `isn't`;
- `theta=pi/2`: `ought`;
- `theta=3pi/2`: `ought not`.

This orientation is a selected embedding of the author's labels, not a magnitude scale. The origin is the display center; the circle `r=R_z` is the display perimeter at height `z`.

Define the positive angular gap

`g_P(theta)=delta_0 + delta_1 sin^2(2 theta)`.

Build a compact three-dimensional worked solid `W_P` over `-epsilon <= z <= H+epsilon` by using cross-sectional radius

- `R+g_P(theta)` for `-epsilon <= z <= 0`;
- `R(1-z/H)+g_P(theta)` for `0 <= z <= H`;
- `g_P(theta)` for `H <= z <= H+epsilon`.

The lateral worked scaffold in an interior slice is

`S_z = {(R_z+g_P(theta),theta,z): theta in [0,2pi)}`.

The vertical buffers ensure that the base and apex of `K` are not shared with the boundary of `W_P`. Since `g_P >= delta_0>0`, compactness and the buffers give

`K subset interior(W_P)`.

Thus the ideal boundary is unoccupied by the worked scaffold, and a positive residual region `W_P \ K` exists. This does not replace the current positive-gap scaffold; it is one explicit member of that class.

### Lemma AP1 (positive residual volume)

For every `z in [0,H]`, the residual cross-sectional area is

`A_gap(z) = R_z integral_0^{2pi} g_P(theta)dtheta
            + (1/2) integral_0^{2pi} g_P(theta)^2 dtheta > 0`.

Consequently `volume(W_P \ K)>0`.

**Proof.** In polar coordinates, subtract the area of the radius-`R_z` disk from the area bounded by radius `R_z+g_P(theta)`:

`A_gap(z)=(1/2) integral [(R_z+g_P)^2-R_z^2]dtheta`.

Expanding gives the displayed formula. Both integrands are nonnegative and `g_P` is strictly positive, so the area is positive at every core slice. Integrating over any nonzero interval of heights gives positive residual volume. QED.

The exact identities used by the check artifact are

`integral g_P = pi(2 delta_0+delta_1)`

and

`integral g_P^2 = pi(2 delta_0^2+2 delta_0 delta_1+3 delta_1^2/4)`.

### Theorem AP2 (explicit pole-minimal approach in the declared slice)

Fix `z in (0,H)`. Measure paths **within that horizontal slice** by ordinary Euclidean length, and take the destination to be the closed ideal cross-sectional disk `D_z={r<=R_z}`. For the scaffold point

`p_theta=(R_z+g_P(theta),theta,z)`,

`dist_slice(p_theta,D_z)=g_P(theta)`.

The global minimum is `delta_0`, attained exactly at

`theta in {0,pi/2,pi,3pi/2}`,

the four labeled pole directions. A shortest path is the radial segment from radius `R_z+g_P(theta)` to radius `R_z`.

**Proof.** The Euclidean distance from a point of radius `rho>=R_z` to a centered closed disk of radius `R_z` is `rho-R_z`; radial projection attains it, and the reverse triangle inequality proves no shorter path exists. Substitution gives distance `g_P(theta)`. Since `sin^2(2theta)>=0`, equality with `delta_0` occurs exactly when `sin(2theta)=0`, i.e. at the four cardinal angles. QED.

This is a valid realization of pole-minimal approach while the material scaffold remains a positive distance from the ideal. It is expressly **cross-sectional**. It does not assert that the same radial segment is the shortest three-dimensional Euclidean path to the sloped cone; that would be a different endpoint/path problem requiring its own normal-distance analysis.

### What AP2 additionally assumes

AP2 needs all of these links, none of which follows from the qualitative pole names alone:

1. an oriented embedding of the two named axes into a disk;
2. identification of the local axiom-facing endpoint with the ideal cross-sectional disk/boundary, rather than, for example, the cone apex;
3. identification of the material-side endpoint with `S_z`;
4. a restriction to one horizontal slice;
5. Euclidean path length in that slice;
6. the anisotropic shape law `g_P`;
7. the constitutive alignment “minima of `g_P` occur at the four semantic poles.”

Remove item 7 and the pole-minimal conclusion fails. Remove items 2–5 and “shortest” is not yet a well-typed optimization problem.

## 4. What qualitative poles do and do not entail

### Theorem AP3 (non-entailment without metric data)

A disk with four qualitatively labeled pole points and the two opposite-pair relations does not entail that those points minimize any material-to-ideal path length.

**Proof by paired models.** Keep the same disk, axis labels, ideal cross-sections, positive-gap condition, and Euclidean slice metric.

- **Isotropic model:** let `g(theta)=delta_0`. Every direction has distance `delta_0`. The poles are shortest only non-uniquely; nothing singles them out.
- **Diagonal-minimum model:** let
  `g_D(theta)=delta_0+delta_1 cos^2(2theta)`.
  The poles have gap `delta_0+delta_1`, while the diagonal directions `theta=pi/4+k pi/2` have the smaller gap `delta_0`. The poles are not shortest.

Both models satisfy the same qualitative axis/pole data and retain a strictly positive scaffold gap. They disagree on the shortest directions. Therefore the qualitative data do not entail the shortest-path claim. QED.

For the exact check instance `delta_0=2/5`, `delta_1=3/7`, `g_P` is `2/5` at poles and `29/35` at diagonals, while `g_D` reverses those two values.

### Metric-choice countermodel

Even a fixed shape does not select a unique shortest-path semantics. Consider the graph consisting of one ideal node `A`, four material nodes carrying the four pole labels, and four radial edges from those nodes to `A`. Assign arbitrary positive edge lengths `ell_is`, `ell_isn't`, `ell_ought`, and `ell_ought-not`. The induced shortest-path metric is valid, and the shortest material-to-ideal edge can be whichever label receives the least positive length. The opposite-pair relations impose no equality or ordering on these lengths.

This graph is not proposed as the intended cone. It is a rigorous independence model: qualitative labels and incidence do not determine metric weights. Conversely, AP2 shows that a suitable declared Euclidean geometry can realize the author's shortest-path role. Existence and entailment are different claims.

## 5. Rotational symmetry, axes, and anisotropic choices

The unlabeled right circular cone `K` is invariant under the full rotation group `SO(2)` around its axis. Three distinct symmetry questions follow.

1. **Ideal-shape symmetry.** `K` remains circular and `SO(2)`-invariant.
2. **Frame symmetry.** Choosing the named `isn't`–`is` and `ought not`–`ought` axes adds an oriented semantic frame. A rotation generally moves the labels. If each of the four tokens must remain fixed, only the identity rotation is label-preserving.
3. **Scaffold symmetry.** `g_P(theta)=delta_0+delta_1 sin^2(2theta)` has square/dihedral geometric symmetry: quarter-turns and cardinal/diagonal reflections preserve its unlabeled shape. This is less than continuous rotational symmetry. The distinct semantic labels need not share all of that geometric symmetry.

Therefore there is no contradiction in retaining a perfectly circular ideal while using an anisotropic worked scaffold. But the anisotropy is extra structure. If full `SO(2)` invariance is imposed on both ideal and scaffold under a rotationally invariant metric, the gap is direction-independent, so the poles cannot be uniquely shortest. To obtain four isolated equal minima as in AP2, some part of the material/scaffold coupling must break continuous rotational symmetry at least to a fourfold pattern.

An anisotropic **gap** and an anisotropic **metric** are also different choices:

- AP2 uses an anisotropic scaffold with an ordinary Euclidean slice metric.
- One could keep a circular scaffold and assign direction-dependent path costs, but that would be a new metric/cost functional.
- One could use both, in which case the ranking is determined by their combination.

The source chooses none of these implementations. A theorem must state which object carries the anisotropy.

## 6. Center and perimeter: coherent realization, unresolved rule

A source-faithful conditional placement can be stated without pretending that a lexicon has been fixed.

Let `U` be semantic contents **in context**, and let `c:U -> D` be an editor-added display map. One may require:

- selected standalone uses of `the` and `a` map to the center `c(u)=0`;
- selected contents judged to have maximal material contact map to the perimeter `|c(u)|=R`;
- intermediate contents map inside the disk;
- height is assigned separately by semantic resolution.

This is mathematically coherent and compatible with AP0: a perimeter point can be an idealized direction/contact limit, while an actual worked marker remains at radius `R+g(theta)>R`. Thus “closest approachable edge” need not mean material occupation of the perfect boundary.

What remains unresolved is the placement rule itself:

- T129 says “most application **or** share a surface with the real material world”; it does not establish whether broad applicability, material specificity, actionability, or some combination controls radius.
- The assistant's claim that placement must be contextual, including the example of `yes` inheriting an earlier proposition, is sensible but unconfirmed.
- The occurrence of a token and a proposition asserting that token's existence are distinct logical objects, but the source does not provide a formal utterance semantics.
- Axis coordinates do not by themselves determine radius. A point can have descriptive/normative orientation without a source-defined degree.
- “Center” does not automatically mean zero truth, zero potency, zero confidence, or zero material importance.

Accordingly, the center/perimeter proposal is realizable but underdetermined. It cannot yet support classification theorems for arbitrary utterances.

## 7. Semantic potency and truth are not a metric

The phrase “the most potent semantic truths within that local space” can coexist with AP2, but AP2 does not prove it.

Formally, let `Pot` be any potency preorder on contextual contents and let `Val` be any local semantic/truth predicate. Let `d` be the geometric distance of AP2. The source has supplied no axiom of the form

`d(u)<d(v) iff Pot(u)>Pot(v)`

or

`Val(u) iff u lies at a pole`.

Two immediate countermodels prove independence:

1. Hold the geometry and `d` fixed, but assign the same potency to all four poles and all diagonal contents, or reverse their potency ranking. Distances do not change.
2. Hold the potency/truth assignments fixed, but replace `g_P` by `g_D`. The semantic assignments do not change, while the shortest directions move from poles to diagonals.

Thus distance, potency, and truth can be jointly stipulated, but no one of them defines the others. Moreover, the framework's nonrejection membership rule is not a truth valuation. Calling pole contents “truths” in the author's phrase does not supply a formal `Val`, and this report does not fabricate one.

## 8. `T3`: separate readings and exact compatibility facts

### 8.1 The ambiguity cannot be repaired silently

The source says both that `T3` “can't ever actually be 0” and that “it is instantaneous, not measurable by time.” In standard mathematics these can point in different directions:

- “never equals zero” excludes even an instantaneous zero;
- “zero has no duration” permits equality at one or more instants but excludes a nondegenerate zero interval;
- an asymptotic limit can equal zero while no finite-time state does;
- “not measurable by time” has no declared technical definition. A singleton is Lebesgue measurable with measure zero, and an event may have a timestamp despite zero duration.

T134 selected the second reading and added sign crossing/window averaging. The author did not confirm that selection. The following results are therefore conditional analyses, not a resolution of `T3`.

### 8.2 Reading G — `T3` is a nonnegative geometric gap

Declare `T3(t)=q(t)`, where `q(t)>0` is scaffold separation at every finite material time.

- This is compatible with the current positive-gap/nonattainment scaffold.
- It is compatible with `lim_{t->infinity} q(t)=0`; a limit value is not a finite-time state.
- It is incompatible with `T3(t_0)=0` at an isolated finite time.
- On any finite window of positive duration, a measurable strictly positive gap has strictly positive average. More generally, a nonnegative integrable gap has zero average iff it is zero almost everywhere. Hence a zero window average is incompatible with strict positive-gap separation.
- The word “instantaneous” receives no clear role under this reading unless it refers to an idealized limiting operation rather than an attained state.

A canonical conditional witness is `q(t)=q_0 exp(-ct)` for `q_0,c>0`: it is positive at every finite time and tends to zero. This proves coherence, not that `T3=q`.

### 8.3 Reading R — `T3` is a signed rate

Declare instead `T3(t)=v(t)=q'(t)` for an absolutely continuous positive gap `q`.

Then `T3=0` means instantaneous zero **rate**, not zero geometric separation and not completion. A turning point can have `q(t_0)>0` and `q'(t_0)=0`.

An explicit positive asymptotic-gap witness is

`q(t)=exp(-t)(1+(9/10)sin t)` for `t>=0`.

It satisfies

`q(t)>=(1/10)exp(-t)>0` and `q(t)->0`.

Its derivative is

`q'(t)=exp(-t)[(9/10)cos t-1-(9/10)sin t]`.

The bracket is `-1/10` at `t=0` and is `-1+9sqrt(2)/10>0` at `t=7pi/4`, because `(9sqrt(2)/10)^2-1=31/50>0`. Continuity therefore gives a derivative zero between those times. The bracket is a nonzero real-analytic function, so its zeros are isolated. Thus positive gap, asymptotic approach, and instantaneous zero signed rates coexist.

This witness is compatible with T134's no-duration-zero reading. It is incompatible with the literal reading that `T3` never actually takes value zero. The source has not said which reading governs.

### 8.4 Reading Z — `T3` itself has an isolated zero

For a scalar signal `T3(t)`, an isolated zero at `t_0` means there is `epsilon>0` such that `T3(t_0)=0` and `T3(t) != 0` whenever `0<|t-t_0|<epsilon`.

Exact facts:

- An isolated zero has zero duration in the Lebesgue-measure sense.
- It need not be a sign crossing: `(t-t_0)^2` has an isolated zero and keeps one sign.
- A continuous sign crossing must take value zero by the intermediate value theorem.
- If `T3` is the strict positive gap, this reading is incompatible with the current scaffold.
- If `T3` is a signed rate or another signed transition variable, it is compatible with a positive gap.

Hence “instantaneous” does not determine whether there is a crossing, tangency, or no zero at all.

### 8.5 Reading P — zero plateau versus “zero-duration plateau”

A zero plateau in the standard temporal sense is a nondegenerate interval `[a,b]`, `a<b`, on which `T3(t)=0`. Its duration is `b-a>0`. A “zero-duration plateau” is therefore not a plateau under this definition; it is at most a singleton zero.

The condition “no zero plateau” is weaker than “all zeros are isolated.” A continuous function can vanish on a nowhere-dense set with no intervals and still have non-isolated zeros. Even requiring the zero set to have measure zero does not force isolated zeros (a Cantor-type zero set is a counterexample).

Accordingly:

- “never remains at zero” can be formalized as “the zero set contains no nondegenerate interval”;
- “zero occurs only instantaneously” might instead mean “the zero set has measure zero” or “every zero is isolated”;
- these are different properties, and the source chooses none explicitly.

### 8.6 Reading A — a zero time-window average

For an integrable signed signal `s` on `[a,b]`, define

`Avg_[a,b](s)=(1/(b-a)) integral_a^b s(t)dt`.

Then:

1. `Avg(s)=0` does not imply `s` is ever at rest. Positive and negative values can cancel.
2. If `s` is continuous and never zero on a connected interval, it has constant sign, so its average cannot be zero. Thus a continuous signed signal with zero average must take value zero somewhere unless it is the zero function (which also takes zero).
3. If continuity is dropped, `s=-1` on the first half and `s=1` on the second half has zero average and need never be assigned value zero.
4. If `s=q>=0` is the gap, zero average implies `q=0` almost everywhere and is incompatible with a strictly positive gap.
5. If `s=q'` and `q` is absolutely continuous, then
   `Avg(q')=(q(b)-q(a))/(b-a)`.
   It is zero exactly when the endpoint gaps agree; it does not imply that `q` was constant inside the window or that the ideal was reached.

For example, `q(t)=2+sin(2pi t)` on `[0,1]` is strictly positive, varies in time, and has zero average signed rate because `q(1)=q(0)`. It does not approach the ideal and is used only to prove the averaging distinction.

### 8.7 Compatibility table

`P` means `q(t)>0` at every finite time; `L` means `q(t)->0` asymptotically; `IZ` means `T3` has an isolated zero; `NP` means no zero interval; `WA` means a selected window average is zero.

| Declared type of `T3` | `P` | `L` | `IZ` | `NP` | `WA` | Exact conclusion |
|---|---:|---:|---:|---:|---:|---|
| `T3=q` strict gap | yes | yes | **no** | yes, vacuously | **no** on every positive-length window | Positive nonattaining approach is coherent; instantaneous or averaged zero gap is not. |
| `T3=q'` signed rate | yes | yes | yes | yes under a selected trajectory | yes on a window with equal endpoint gaps | Rate zeros and cancellation do not imply gap zero. |
| independent continuous signed transition signal | unrelated | unrelated | yes | possibly | yes, but continuity forces at least one zero | Requires a bridge to geometry before saying anything about completion. |
| independent discontinuous signed signal | unrelated | unrelated | may have none | yes | yes by cancellation | A zero average need not include a zero-valued instant. |
| asymptotic limit value `lim q` | yes | value can be `0` | not a finite-time event | not applicable | not applicable | Mathematical zero of a limit is not material attainment. |

No row is identified with the author's `T3`; the table shows why the type must be settled first.

## 9. Strongest established statements

### Established as conditional mathematics

- A strict three-dimensional positive-gap scaffold and the top-down axis display coexist.
- Under a declared horizontal Euclidean metric and the explicit anisotropic gap `g_P`, the four poles are exactly the closest scaffold-to-ideal directions.
- Qualitative axes/poles alone do not entail shortest paths: isotropic and diagonal-minimum positive-gap countermodels preserve those labels while changing the minimizers.
- Continuous rotational symmetry of the ideal does not require continuous rotational symmetry of the worked scaffold; four isolated pole minima require symmetry-breaking structure somewhere in the scaffold/metric coupling.
- Semantic potency/truth assignments are logically independent of path distance absent an explicit bridge.
- Strict positive gap is compatible with asymptotic zero, but incompatible with an attained isolated zero or a zero average gap.
- A signed rate can have isolated zeros and zero window averages while the geometric gap remains strictly positive.
- No-zero-interval, measure-zero zero set, isolated zero, sign crossing, and zero average are pairwise distinct notions except where additional hypotheses yield the implications proved above.

### Uninterpretable or underdetermined from the source

The following cannot presently be proved as author-model theorems without new declarations:

1. what numerical values, if any, intermediate positions on either axis carry;
2. whether the path endpoint called “the axiom” is the apex, the local ideal boundary, an axiomatic statement, or another object;
3. which paths are admissible and which metric/cost makes one shortest;
4. whether all four poles are equally short, uniquely short, or only qualitatively direct;
5. whether radial position means breadth of application, material specificity, actionability, or another property;
6. a context-complete rule locating `the`, `a`, `yes`, or arbitrary utterances;
7. a formal meaning or scale for “potent,” or a truth semantics for “semantic truths”;
8. whether pole potency causes, corresponds to, or is merely illustrated by geometric proximity;
9. the type and referent of `T3`;
10. any relation between `T3` and `L3`, `q`, `q'`, a tangent, a duration, or an averaging instrument;
11. the technical meaning of “not measurable by time”;
12. whether T133 excludes every zero value, only a persistent zero state, or describes an asymptotic ideal.

Omission or underdetermination is not refutation. It is the exact boundary between what the source says and what a candidate formalization must add.

## 10. Executed checks

`check_realizations.py` is dependency-free and checks 14 exact rational/trigonometric obligations used above. Its successful output is stored in `exact-checks.json`. It verifies the cardinal/diagonal gap values for the realizing model and countermodel, the coefficients of the two angular integrals, the positive lower bound for the asymptotic gap witness, opposite signs forcing a rate zero, and the zero-average-rate endpoint identity.

The first attempted version required unavailable `sympy` and exited 1. It was replaced rather than treated as evidence. The dependency-free version exited 0. These checks support the displayed witnesses; the general conclusions rest on the written proofs.
