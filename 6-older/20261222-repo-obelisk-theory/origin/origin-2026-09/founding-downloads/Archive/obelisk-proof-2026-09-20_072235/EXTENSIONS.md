# Distributional, axes, and limiting-state extensions

This supplement closes additional mathematical interfaces from the author's earlier dialogue. It supplements PROOF.md; it does not select an empirical adoption instrument, a canonical semantic metric, or an interpretation of `T3`.

The original turns and their modality are itemized in [workstream 19](workstreams/19-adoption-distribution/REPORT.md) and [workstream 20](workstreams/20-axes-poles-limits/REPORT.md). The author's preference for a distribution is retained. The earlier assistant's preferred mean is not promoted to the modeled object.

## D1. Adoption is a law on joint patterns, not a compulsory mean

Fix a finite observed belief panel F in the discrete belief set B. For each b in F choose a measurable adoption-state space A_b and a measurable active/inactive map alpha_b. These are application inputs: they may describe categories, graded states, binary adoption, or explicitly encoded missingness. No numerical adoption scale is imposed.

Let Z be the measurable set of joint patterns whose active belief package belongs to the compatibility family C. Assume Z is inhabited. Measurability follows because the finite panel induces finitely many Boolean activity patterns. An inactive option for each belief is a sufficient inhabitation condition, since the empty package belongs to C.

If an application observes people professing incompatible beliefs, it can instead measure the full product of the A_b and retain compatibility as a separate predicate. Requiring every observed participant to be internally compatible is a selected restriction, not an assertion about all humans.

For a population probability space (I,pi) and measurable observation A_t:I->Z, retain

    P_t=(A_t)_# pi.

One-belief marginals, the full joint pattern law, and social clustering are different objects. With a nonnegative measurable network weight W on I×I having finite positive total weight, define the edge-pair law by pushing forward the normalized weighted pair measure under (i,j)->(A_t(i),A_t(j)). A histogram alone does not specify this relational law.

Gap, effort, sentiment and adoption remain separate state coordinates. A score, variance or mode requires its own scale/order/category convention. A mean does not presume a normal distribution; treating it as sufficient may nonetheless discard information.

### Proposition D1 — existence and the nondegeneracy boundary

Every probability law P on Z has a population realization: choose I=Z, pi=P and A the identity. A finitely supported rational law has a finite equally weighted realization by repeating each pattern according to a common denominator.

On a finite discrete, inhabited Z, a non-point-mass law exists if and only if Z has at least two points. If Z is a singleton, its only probability law is its point mass. If z≠z' exist, half the mass at each is not a point mass. Thus a nonempty compatibility family alone does not imply nondegenerate adoption; C={empty package} with one available pattern is a counterexample.

A nondegenerate joint witness for the established three-token compatibility complex is a four-person population with packages {p,r}, {p}, {n,r}, {n}. Every package is admitted, each unary marginal is 1/2, and p and n never occur together within a participant. It can coexist with any positive scaffold state without coercing adoption into distance. A causal effect on the scaffold still requires a declared interaction law.

## D2. Exactly when a summary is sufficient

### Proposition D2 — functional fiber criterion

For a state class P, a summary S:P->R and a selected law L:P->Y, there is a function ell on S(P) with L=ell∘S if and only if

    S(P1)=S(P2) implies L(P1)=L(P2).

The forward implication is substitution. Conversely, define ell(s)=L(P) for any state having summary s; the fiber condition makes the value independent of the chosen representative. This is functional sufficiency for the specified law, not a claim of statistical sufficiency for an unknown parameter.

### Proposition D3 — sharp affine criterion for a mean

Let Z be finite and nonempty. Select real-valued score s and individual response h on Z. Over all probability laws P on Z, the mean M(P)=E_P[s] determines the linear population response L(P)=E_P[h] if and only if

    h(z)=a+b s(z)

for constants a,b and every z in Z.

The reverse implication follows by linearity. For necessity, if all scores coincide, Dirac laws force h to be constant. Otherwise let u and v be the attained minimum and maximum scores. The endpoint mixture with the same mean as any Dirac law at z must give the same response. Hence h(z) lies on the affine line between the two endpoint responses. This proves the criterion without assuming normality or regularity of an unspecified interpolation.

For nonlinear or pair/network responses, apply Proposition D2 to that actual law. A mean is neither automatically sufficient nor automatically insufficient for every possible law.

### Exact counterexamples and the binary exception

- On a selected graded scale {0,1/2,1}, the point mass at 1/2 and the equal mixture at 0 and 1 have the same mean. Their variances are respectively 0 and 1/4.
- For two jointly permitted binary beliefs, the equal mixture of patterns (0,0),(1,1) and the equal mixture of (1,0),(0,1) have identical unary marginals. Their joint-adoption probability is respectively 1/2 and 0, and their covariance is respectively 1/4 and -1/4.
- On the same four-cycle network, placements (1,1,0,0) and (1,0,1,0) have the same adopter fraction and pattern frequencies. The fractions of equal-state edges are respectively 1/2 and 0.

These rational values were independently rerun in workstream 19's `exact_checks.py`.

For one genuinely binary belief, however, the mean does determine its one-belief distribution: P(X=1)=E[X], P(X=0)=1-E[X]. It does not determine multi-belief dependence or placement on a network. Claiming otherwise would be a false counterexample.

### Proposition D4 — distribution does not fix the geometric sign

Hold the adoption law, network placement, effort, sentiment and positive initial gap fixed. For any chosen nonnegative adoption functional R(P), put c=1+R(P). Both

    q'=cq,    q'=-cq

preserve a positive gap at every finite time, with respective solutions q0 exp(ct) and q0 exp(-ct). They have opposite geometric directions. Their only difference is the added sign of the constitutive coupling.

Under a separately supplied law q'=q F(q,E,H,R,t), monotonicity of F in R yields the corresponding instantaneous matched-state comparison. It does not by itself compare entire evolving trajectories, or supply an order on arbitrary adoption distributions. No mandatory exhaustion or zero-gap phase is introduced.

## A1. Axes and poles can coexist with positive separation

The source supplies the names `isn't`–`is` and `ought not`–`ought`, the top-down circular picture, and proposed center/perimeter roles. It does not select numerical intermediate coordinates, a potency scale, an arbitrary-utterance placement rule, or a shortest-path metric.

For a conditional realization, keep the right circular carrier K of radius R and height H. At a fixed height z in (0,H), put R_z=R(1-z/H), and label angular directions 0,pi,pi/2,3pi/2 by is,isn't,ought,ought not respectively. This is a declared orientation of the labels, not a discovered universal coordinate system.

Choose positive d0,d1,epsilon and an angular gap

    g_P(theta)=d0+d1 sin²(2theta).

Use an enclosing body's radius R+g_P below z=0, R_z+g_P within the cone's height, and g_P above its apex, with vertical extent [-epsilon,H+epsilon]. The positive radial margin and vertical buffers put K strictly inside this body. In each core slice the residual area is

    R_z ∫g_P + (1/2)∫g_P² >0.

Integrating over a nonzero height interval proves genuinely positive three-dimensional residual volume. This is an anisotropic worked scaffold around a circular ideal carrier, not an assertion that the ideal itself loses rotational symmetry.

### Proposition A1 — pole-minimal approach in the declared slice

Constrain paths to the chosen horizontal plane and use Euclidean length. For the worked point with radius R_z+g_P(theta), its distance to the closed ideal disk of radius R_z is exactly g_P(theta): radial projection attains the bound, and the reverse triangle inequality excludes a shorter path.

Therefore the four labeled poles, and only those angular directions modulo a full turn, minimize this distance, with value d0. The proof is the nonnegativity and zero set of sin²(2theta).

This is a conditional realization, not a derivation from qualitative labels alone. It explicitly supplies the endpoint set, plane, path class, Euclidean metric, shape law, and alignment between poles and gap minima. It is NOT a theorem that the same radial segment is the shortest unrestricted three-dimensional path to the sloped cone.

### Proposition A2 — labels alone do not entail closest approach

Keep all labels and the slice metric, but choose an isotropic gap g=d0. Every direction is equally short. Alternatively choose

    g_D(theta)=d0+d1 cos²(2theta).

Now diagonal directions are strictly closer than the four poles. Both models preserve strictly positive scaffold separation and the same named axes. Thus the labels do not entail the shortest-path property without additional geometric or metric structure.

If both shape and metric are fully invariant under rotations, distance is constant around each orbit; four uniquely minimal directions require some symmetry-breaking structure. A fourfold anisotropic scaffold can supply it while the ideal carrier remains circular.

“Most potent semantic truths” remains the author's qualitative phrase. A distance formula does not supply a potency order or a truth valuation. Likewise, placing selected standalone uses of `the` and `a` at the center is possible without proving a universal classification rule for arbitrary utterances in context.

## T. Positive gap, instantaneous zero and zero average are not the same

The source token is exactly `T3`. The source says that it cannot actually be zero and also calls it instantaneous and not measurable by time. The earlier assistant's reading as an instantaneous signed-rate crossing was not confirmed. This supplement does not silently rename T3 as L3, q, q', an apex, or a limit operation.

The following alternatives have rigorously different consequences:

1. If T3 is identified with a strictly positive gap q, finite-time zero is excluded. A limit q(t)->0 is still possible. A positive integrable gap has positive average over every interval of positive length.
2. If T3 is identified with q', a zero means zero instantaneous rate, not completion. A positive gap can have isolated turning points and approach zero asymptotically.
3. An isolated zero need not change sign: a square has an isolated zero without crossing. A continuous sign crossing must include a zero by the intermediate value theorem.
4. A zero plateau has positive interval duration. No zero plateau, a measure-zero zero set, and isolated zeros are different properties.
5. A signed signal may average to zero by cancellation. For absolutely continuous q, the average of q' is its endpoint change divided by the interval length; equal endpoint gaps do not mean the path was static or the ideal was reached.

For point 1, positivity of the integral follows, for example, by considering the sets where q≥1/n. Their countable union covers the interval, so at least one has positive measure and gives a positive integral lower bound. Integrability is required for a finite-valued average.

For point 2, the explicit curve

    q(t)=exp(-t)(1+(9/10)sin t), t≥0,

satisfies q(t)≥(1/10)exp(-t)>0 and tends to zero. Its derivative is

    exp(-t)[(9/10)cos t-1-(9/10)sin t].

The bracket is negative at zero and positive at 7pi/4; the checked squared comparison is 31/50>0. Thus a rate zero occurs between them. The nonzero analytic bracket has isolated zeros. These facts coexist with an everywhere positive gap, but do not establish that the author's T3 is this rate.

For point 5, q(t)=2+sin(2pi t) on [0,1] stays positive and moves, while its average signed rate is zero because the endpoints agree. It is only an averaging counterexample, not a trajectory claimed to approach the ideal.

A singleton event is mathematically measurable and has zero time measure. The source's phrase “not measurable by time” has not been assigned that technical meaning. Mathematical analysis of the alternatives is complete enough to separate them; choosing which object T3 denotes is still an author-level interpretation decision, not something a proof engine can decide.

## Extension verdict

Distributional adoption, joint compatibility, relational clustering, geometric separation and named axis displays can be represented together without reducing one to another. The displayed sufficiency, existence, closest-path and non-entailment results have explicit hypotheses and exact witnesses.

These results add meaningful mathematical content. They do not convert candidate measurement/dynamics choices into author-ratified definitions, resolve T3 by renaming it, or establish a universal adoption-to-decay law. The separate unified-realization construction links the distributions and cost-frontier inputs to a volume-exact anisotropic scaffold under a declared coupling; its scope is listed in the final certificate map.
