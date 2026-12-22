# Boundary memory, configuration return, and v2 candidate observations

Date: 2026-11-16. Conditional research, not canon.

Active-copy terminology updated on 2026-11-17 at the founder's request. Equations and model assumptions are retained; the archive preserves the original source version.

## Authority and reconciliation

The inspected foundation is the frozen five-file v2 canon at commit `8ffde112`, in `/Users/will/Developer/obelisk/.claude/worktrees/obelisk-technical-debt-9af1bd/canon/`. In particular: measurement §§3–10, fields §§1–3, state §§2–4, geometry §6. The earlier inventor brief is historical input to this lane, not authority over v2.

V2 separates instantaneous organization, observation, temporal comparison, and reliability. G is configuration-determined instantaneous volume separation. L3_geom=G is a candidate structural realization; R_G=n(G(t')-G(t)) is a candidate temporal comparison, not general L3. General L2 has open type, source, range and temporal scope. The externally supplied scalar L2_ext is a particular candidate. V_product=L2×L3 is conditional on compatible numerical realizations; the ordered pair is primary. A signed temporal composite must be declared separately.

For this report only, define the candidate T_ext,G(W)=L2_ext(W) R_G(W). This is neither unconditional V nor a new canonical name. General V need not be zero on a configuration-returning excursion: a geometric instantaneous structural candidate could have positive gap at the returned configuration.

Earlier endpoint-graph and terminal-anchor arguments survive as results about D_G and its injective normalized encoding R_G, conditional on actual access to those records. They do not establish a canonical acquisition operation. Prior finite-rank results survive relative to their declared experiment families, not as universal representations of state. The trace-holonomy coefficient survives for its smooth transition and observation assumptions, before normalization. The original note remains a record of the derivation under the former brief; this report supersedes its canonical measurement interpretation.

Use candidate-specific validity. Missing A, required operativity failure, missing drawing rules, missing endpoints, missing numerical activation for a composite, and unsigned comparisons do not acquire numerical values. Required continuous operativity includes both endpoints of the closed chronological span. V2 supplies no universal verdict precedence. A failure record may be part of an experiment only if explicitly observable; it is not another physical state.

## Fixed access and two distinct fields

Fix an intervention menu and an observation family before identifying hidden distinctions. Consider a realization with configuration q, hidden historical variables z, and any other required state explicitly included. Two fields can have boundary-side structures only when the realization supplies them. No boundary trace, equality, exchange or transmission follows merely from shared geometric Γ.

A write experiment is an allowed configuration excursion L with q(Lx)=q(x). It can change hidden state. A read experiment is an already allowed continuation, such as releasing an external clamp and observing ordinary field evolution. No extra probe may be added after selecting the hidden difference.

The exact necessary-and-sufficient operational condition is that at least one allowed read experiment has different outcome laws from Lx and x. This condition alone does not explain existence. The following model makes its structural content finite and explicit.

## Linear-release boundary-memory theorem

Assume an invariant finite-mode sector with exterior expressed coordinates y∈R^n and interior hidden response coordinates z∈R^m. These are field modes at fixed domains, not moving cells. Other configuration coordinates agree and remain fixed during readout. After a permitted write excursion returns y to y0, release follows the same predeclared dynamics in both experiments. Differences obey the exact homogeneous equations

    d/dt [δy;δz] = M[δy;δz],   M = [[F,B],[0,A]].

A common affine forcing cancels. B is an explicitly supplied interior-to-exterior boundary response; it is not inferred from adjacency. A is hidden evolution during release and F is exterior evolution. An affine configuration gap on this sector is g=g0+cᵀy. The selected region of state space must keep g≥0 and admit a drawing S realizing it. The time interval is a realization-specific chronological parameter, not another spatial coordinate.

Write E=[0;I_m], H=[cᵀ,0], d=n+m. Let W be the linear span of all actual hidden differences w left by the allowed configuration-returning write protocols at the chosen preparation. Linear combinations need not themselves be writable. Define

    N = ⋂_{k=0}^{d-1} ker(H M^k E).

**Theorem.** For an actual write difference w, the subsequent gap path differs from the reference release iff w∉N. Some allowed write excursion is detectable by a gap observation during any permitted nonempty open release-time interval iff W⊄N.

**Proof.** The initial difference is Ew, so the gap difference is f_w(t)=H exp(tM)Ew. Its kth derivative at zero is HM^kEw. If every derivative up to d−1 vanishes, Cayley–Hamilton makes every later derivative vanish; the entire function is zero. If one does not vanish, the analytic function is not identically zero and cannot vanish on an open interval. This proves the criterion for an actual w. If all actual differences are in N, their span is in N. If their span is not in N, at least one actual difference is outside N. ∎

The conclusion asserts existence of a discriminating observation time in the allowed interval, not a uniform lower bound or discrimination at every fixed sample time. Exact equality of complete configuration at the end of the write is an assumption, not inferred from equal gap.

For endpoint comparisons on the common initial configuration, the contraction contrast is −f_w(t). Strict monotonicity of n preserves a nonzero contrast at any such selected time. No derivative of n is taken. Matching known positive L2_ext values preserve it in T_ext,G; unequal known values must be retained or divided out before comparison.

The first possible coefficients are

    HE=0,
    HME=cᵀB,
    HM²E=cᵀ(FB+BA).

A hidden mode can be invisible immediately and become visible later through hidden mixing A or exterior mixing F. B≠0 alone does not guarantee a signal: reachable write differences may lie in N, or c may ignore the driven exterior mode. The theorem is invariant under invertible changes of hidden and exterior mode coordinates with corresponding transformations of the matrices and output.

For a genuinely nonlinear field model linearized around a trajectory, this is only a first-order test, not the exact nonlinear no-go. For an exact invariant linear sector it is an exact criterion. Arbitrary PDE fields require justified mode closure or a suitable infinite-dimensional observability argument.

## Positive realization with one drive and release

Take the interior field to have a uniform hidden response mode m∈{0,1}; take the exterior field to have a uniform expressed amplitude q. This defines separate field objects on the canonical interior and cell domains. Their boundary-side quantities and the following response laws are additional model structure. Configuration is the exterior expressed pattern q plus other fixed expressed variables; m is an internal historical response mode, not an additional expressed configuration coordinate.

The apparatus has one exterior clamp input u and a release operation. It can impose piecewise monotone q=u; its access is fixed independently of m. Interior memory obeys the relay boundary law

    m ← 1 when q crosses the upper threshold +1/2,
    m ← 0 when q crosses the lower threshold −1/2,
    m is retained between thresholds.

On release, the fixed field law is

    q̇ = κ(m−q),    κ>0,

with the same relay rule retained for m. No independently selectable readout vector field is added. Initial preparation is q=0,m=0. Compare a reference preparation with a clamped excursion 0→3/4→0 followed by the same release. The excursion returns the entire expressed configuration q to zero while leaving m=1. It requires no inverse transition of the hidden state and no pair of independent configuration controls.

The two release solutions are

    q_ref(t)=0,       q_loop(t)=1−exp(−κt).

The relay remains consistent: the reference never reaches the upper threshold, while the written state never reaches the lower threshold.

Choose the explicitly declared gap rule g(q)=g_*+q with g_*>0 on q≥0, and

    S(q)={0≤h≤1, 0≤r≤sqrt((1−h)²+(g_*+q)/π), 0≤θ<2π}.

This contains C, stays in the prescribed height slab, has finite volume π/3+g_*+q, and hence realizes gap g_*+q. The allowed experiment stays in q≥0. If negative drives used for other preparations are admitted, restrict them to q≥−g_* or separately extend the drawing rule outside this sector.

The loop D_G and R_G are zero when evaluable. Subsequent reference release has D_G=0; the written release has D_G=−(1−exp(−κt))<0. Their R_G values differ for every t>0. A positive activation-weighted candidate also differs with appropriately recorded external activation. None of these is asserted to be general V.

During readout, differences have F=−κ, B=κ, A=0, c=1 and w=1. Thus cᵀBw=κ≠0, exactly the positive side of the theorem.

The substantive additions are hysteretic writing, persistence through configuration return, interior-to-exterior feedback on release, and gap sensitivity to the exterior response. This is a mathematical realization, not a claim that the canonical fields are hysteretic. No conservation, passivity or energetic cost theorem is asserted. A measure-first version can use Dirac laws on these deterministic field states.

## Matching obstructions

1. **Exact linear obstruction.** W⊆N is necessary and sufficient for every permitted configuration-returning write to be invisible throughout the prescribed release observation family. This is stronger than B=0 and captures cancellations and invisible modes.
2. **No return feedback.** In the example change the fixed release law to q̇=−κq, independent of m. The same loop writes m, but no later release-gap response can reveal it. Geometric adjacency is unchanged. If all other allowed clamp operations are also independent of m, every future configuration experiment is blind to it.
3. **No retained write.** Replace the relay by a single-valued, instantaneously relaxed response m=f(q). Returning q returns m. This removes the stored difference rather than merely hiding it. Merely declaring distinct fields is insufficient.
4. **Nonlinear/stochastic general obstruction.** Suppose every allowed transition kernel has configuration projection depending only on current configuration: q_*K_a(x,·)=Q_a(q(x),·). Assume observation kernels and applicability records also depend only on configuration endpoints and fixed external settings. Induction over interventions proves that states with common q have identical future configuration-observation laws, including under adaptive policies. Historical distinctions can persist and alter hidden dynamics, yet cannot be detected by this interface. This condition is sufficient, not necessary, for blindness; its failure alone does not establish detection.

## Relation to the earlier smooth holonomy result

The relay example proves that smooth connections and two-sided invertible controls are unnecessary. In the earlier smooth transport class, an allowed opposite-orientation loop pair writes

    Δz=2εηF_ij+O(|εη|(|ε|+|η|)).

In a linear-release read sector its gap-contraction contrast is

    −2εη H exp(tM) E F_ij + higher-order loop terms.

Thus the relevant curvature component is its image under the predeclared read transfer, not curvature by itself. It vanishes for every release time precisely when F_ij is in N at leading order. This is only a leading-order obstruction for the nonlinear write family; higher-order loop displacements can still matter.

For a short smooth probe R, the prior third-order coefficient is recovered as −[[H_i,H_j],R]g. Noncommutation, its vertical component and the output pairing are coordinate-independent differential-geometric operations. Differentiating R_G itself would require further regularity of n. Smooth flat responses can escape every finite local Taylor test, so the exact operational equivalence remains more general.

## What depends on the cone

The proof uses no slope, apex exchange, equal arm, meridional reflection, or two-setpoint incidence. The positive model uses the cone only to place its two field objects and to realize a legal S with vol(C)=π/3. It works equally on other adjacent domains with an appropriate gap drawing.

The canonical pairing (a,b,θ), 0≤b≤a<1, and equal arms a−b are geometric address information. They do not supply the relay, transmission, feedback or a pair of channels. No theorem here establishes a 45° detectability, reliability or cost advantage. In v2 the meridional swap is an isometry in each fixed-angle plane, not a three-dimensional Euclidean isometry; its 3D volume factor is (1−h)/r. The earlier brief's unqualified isometry language must not be carried into a 3D field mechanism.

## Relation to acquisition

The inspected acquisition source is `research/independent-discovery-2026-11-14/access-continuation/ACQUISITION.md`, especially its access contract and Theorems A/A2. Under its paired-Poisson model, independent boundary attenuation α and a pooled empty/nonempty observation yield

    log P(empty|α)=−2mᵀα+αᵀKα,
    ∂_i∂_j log P(empty|α)=2K_ij.

These symmetric mixed responses reveal hidden association under a declared probability-native observation operation. They neither write historical memory nor require a noncommuting state transformation. A nonzero K does not establish any closed-loop state change. Conversely, deterministic relay memory requires no paired-Poisson source or same-episode pair detector.

What can be reused across the lanes is the composition: an independently specified intervention acts on hidden structure; an independently specified observation map transmits some components and annihilates others. Acquisition classifies the mask-induced observation map on associations; this theorem classifies the fixed-release observation map on actually writable hidden displacements. A physical bridge would have to show how boundary history changes the acquisition law or how an acquisition operation reads the stored mode. Neither shared Γ nor two setpoints proves that bridge.

The strongest reusable result is the exact write-space versus unobservable-space criterion W⊄N for an invariant linear release sector, accompanied by a hysteretic two-field realization and the configuration-projection no-go beyond smooth dynamics. The next obstacle is a justified boundary response law and observation operation whose coefficients or access constraints follow from a particular realization, allowing the criterion to be applied without assuming a favorable write/read channel.
