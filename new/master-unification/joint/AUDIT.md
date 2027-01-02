# Certifying reset on the same returned records

[Native derivation](issue.py) · [All fixed subspaces at rank eight](data/controls.json) · [Verified issue log](logs/issue.log) · [Access theorem](ACCESS.md) · [Quantum extensions](operator/README.md) · [Actual finite batches](BATCH.md)

## 1. The result

The comparison panel that **the verifier privately audits** plays a different role from the panel **exposed to the selector** in Master XII. The verifier checks the joint state of the returned record averaged over each audit cell. The selector gets that record, never the cell label or a private seed. Under the model of §2, let s fresh fair signs be available and write r=2m−s for the saving relative to independent full averaging, with 0≤r≤m−1.

For r positive, the following minima hold for a single controller protecting every coupling consistent with the audit.

| Resource | Sharp minimum |
|---|---:|
| Cells in an arbitrary deterministic audit partition | 2ʳ |
| Independent scalar contrasts of the hidden binary coupling across addresses, with global mean given | 2ʳ−1 |
| Comparisons in one fixed linear panel | 2r+1 |
| Worst depth of one adaptive linear tree | 2r |
| Paid products for forward private recoding in the XII model | r |

The same construction attains these rates with separate fixed and adaptive acquisition options. A contrast is an independently verified linear functional on the unknown coupling, not an information bit. The first two rows allow nonlinear grouping. In the linear rows one may coarsen the transcript privately after reading. For r=0 no audit is needed. No stronger fixed-seed saving than m−1 is possible here.

At m=4 the operator can trade three products and five fresh signs for complete protection against the declared correlated meter and return. Only **eight joint pools** are needed, computed with six adaptive comparisons or seven fixed ones. In E and U all queried directions can be charged. The reader uses the actual production closures, without postulating comparison access to an arbitrary device.

## 2. Precisely what the verifier gets

Let V be the comparison space, d=2ᵐ and D=d². Address b is uniform. Its conditional payload action is the signed word J_b of [XII](../selection/parity/README.md#2-the-same-calibrated-contact). The unknown joint return ρ_b, independent of the live input given b, can include many records. For the sharp price assume the allowed set contains the product reference

    ρ_b⁰ = diag(1−p_b,p_b) ⊗ τ,        p_b=ε+(1−2ε)q(b),     0<ε<1/2,

with a common mixed return τ. The nominal release can be a binary sign of an intact early Bell label. The actual marginal law of the meter at each b and the separate return are held fixed. The allowed variations must include a common nonzero direction H of joint dependence with zero partial traces, times every sufficiently small address function h obeying the audit's homogeneous equations. For two classical bits the direction is the signed square (+,−,−,+). Strict positivity on the product support guarantees both signs of the perturbation. The [complete Bell-parent model](operator/README.md#3-exact-response-theorem) permits a common direction for two returned shares by assigning opposite small biases on two Bell labels. One returned share is an important exception. The conclusion also requires the selector to have an effect sensitive to H.

Let A be the real linear span of the address functions used to audit the joint record, including the constant. The complete calibrated sums against these functions agree with the nominal sums. A functional on b applied to matrix entries is verified by the appropriate joint probabilities. For the simple binary case the only unknown per b after separate calibration is one scalar. The audit gives equations on those scalars. The result is conditional on the equations at the actual service interface. Finite imprecision is addressed below.

The controller privately sees b and produces y with probability P(y|b), implementing J_y J_b⁻¹ on the live payload. For every y put f_y(b)=P(y|b)−1/D. The following condition is necessary and sufficient for conditional tracial replacement against every permitted effect on the returned systems and every admitted record:

    f_y ∈ A,       Σ_b f_y(b)=0,       Σ_b f_y(b) (−1)^q(b)=0.         (1)

Indeed a Bell input turns all y into orthogonal outcomes. Uniform conditional y for every effect is equivalent to Σ_b f_y(b)ρ_b=0 by separation of the full joint matrices. Conversely uniform signed averaging gives replacement even on entangled inputs. At the reference the two scalar conditions follow from the distinct meter probabilities. Perturbing by h(b)H for any h perpendicular to A gives f_y perpendicular to that kernel, proving necessity. Membership in A cancels *every* perturbation with the prescribed sums, even beyond this one direction, proving sufficiency. Classical conditioning on side information requires including it in the record. General supports use [the operator criterion](operator/README.md#7-arbitrary-separately-calibrated-supports).

## 3. Lower bounds and rigidity

Use N=2ˢ seeds. Let n_y(b)=N P(y|b) be integer multiplicities. By (1)

    Σ_b n_y(b)=N,       Σ_b n_y(b) (−1)^q(b) = N/d = 2^(m−r).         (2)

Each q class has size d(d±1)/2. Its preimages per output must be N(d±1)/(2d), an integer, so s≥m+1. The [XII output parity argument](../selection/PRICE.md#full-private-b-and-reversible-recoding) gives k+s≥2m with k paid AND nodes. In detail, otherwise some output parity cancels all seed and gate coefficients. It reduces to an affine function of b and optionally q. On a q class this parity is constant or biased by the nonvanishing quadratic transform. This forbids conditional uniformity. Free arbitrary functions of b, including a free nonlinear audit label reused by the controller, would change that circuit model.

**Dimension.** P is doubly stochastic by (2). It contracts Euclidean norm by Jensen's inequality and the column sums. Each row has at most N entries of positive weight. Its squared Euclidean norm is therefore at least 1/N. Hence

    dim A ≥ rank P ≥ ‖P‖²_F ≥ D/N = 2ʳ.

In particular one cannot replace the required span by fewer exact pooled linear tests. This does not count nonlinear functionals or assume a free answer from an apparatus.

**Equality for partitions.** If A is generated by a partition, every row of P is constant within its cell. A cell containing b has at most N addresses, since some positive output there has n_y≥1 on the entire cell and its total is N. With exactly D/N cells all sizes must be N. Every row in one cell is then uniform on its own N-element output block, and distinct cells have disjoint blocks. Each cell contains N(d±1)/(2d) addresses of the respective charges. This proves the rigidity of the minimum audit, even for arbitrary private dispatch tables.

**Adaptive linear depth.** A leaf after l independent questions is an affine flat of codimension l. If its direction has polar rank 2t, the charge sign sum there is zero or ±2^(2m−l−t). To see this, cancel along a radical direction with nonzero linear variation. Otherwise descend to the nonsingular quotient, whose signed sum has magnitude 2ᵗ by squaring and translating. Thus every leaf sum is divisible by 2^(m−⌊l/2⌋). If depth is below 2r, every integer combination is divisible by 2^(m−r+1). This contradicts (2) since n_y is constant on each leaf. Redundant and offset questions do not help.

**Complete fixed-panel classification.** For a fixed space of comparison directions of dimension h, polar rank 2t and radical dimension a=h−2t, the largest saving is

    r_max = t  if a>0,          r_max = max(0,t−1)  if a=0.

The kernel of the readings has dimension 2m−h, radical dimension a and polar rank 2(m−t−a). Its affine cells have sign sum zero or ±2^(m−t). Thus (2) forces r≤t. If a=0 and r=t>0 all signs sums are nonzero, and the sum of n_y over **cell representatives** is N/2^(2m−h)=2ᵗ, even. A signed sum of those integers cannot be one. So r<t in this case. The shortest panel allowing r>0 has at least 2r+1 directions. [Exhaustion](certify.py) recomputes the complete rank distribution and affine sign sums via integer Walsh transforms over all 417,199 subspaces in an eight-dimensional chart. Both physical charts are isometric. The argument is all-size.

## 4. Native repairs attaining the bounds

Take r complete coordinate pairs x_i,v_i and one extra comparison v_{r+1}. These can be chosen inside any space with the resources above by symplectic elimination, taking an extra radical vector when necessary. Complete the coordinates to symplectic pairs on the full space. A translation absorbs any linear part of the quadratic in those coordinates, since the polar form is nonsingular. Constants are declared and cost no products. Up to a constant q=Σ x_i v_i.

Use the rule discovered by the [E](data/RulesE.obl) and [U](data/RulesU.obl) banks,

    w_i = v_{i+1} + x_i + x_i v_i,                   i=1,…,r.

These replace v₂,…,v_{r+1} in descending order and can be undone in ascending order. Every w word occurs equally often. For every nonempty subset of w's, adding their parity to q cancels x_i v_i at a selected index and leaves x_i linearly with coefficient one. Flipping that x_i cancels the sign sum. Therefore q and w are independent by character inversion. Adding independent fair signs to all remaining coordinates gives a private recoder, a permutation at every seed. It uses r forward products and O(m) Boolean operations after a coordinate change. It satisfies (1) as soon as the joint record averages are calibrated on the 2ʳ groups of w. The computation of w for auditing is separately priced. Computing it twice costs twice the gates if no isolated reuse is allowed.

A fixed panel reads all 2r+1 coordinates. An adaptive tree first asks for the r values x_i, then asks r linear questions v_{i+1}+x_i v_i with the coefficients now known. This attains depth 2r. A single binary probe of b uses no nonlinear gate if the linear comparison itself is available. An adaptive switching apparatus and actual arrival of the answers still have to be provided.

### The actual charged instruments at m=4

In the returned hyperbolic coordinates u,v take x_i=u_i+v_i+1, which leaves Σ x_i v_i unchanged. Starting with the original profile bank the host offers the eight local rules v_{i+1}+A x_i+B v_i+C x_i v_i, ordered by A+2B+4C. The reader computes their 256 rows and all coverage failures. None of the eight records forces q. Only rules 5, 6, 7 have exactly the required 17 and 15 preimages per group. The first linear control splits the majority as 24 and seven sixteens. Counts supply the distinction missing from support. The host chooses the first passing rule.

[Acquire E](data/AcquireE.obl) and [Acquire U](data/AcquireU.obl) issue the seven fixed directions, derive the three-bit result in the switched version and test all seven deletions in the coordinate panel. The first deletion gives witnesses (0,85) in E and (0,79) in U. The charged basis found by searching the produced stock in that span is 2,4,8,16,32,69,139 in E and 1,7,10,16,32,66,130 in U.

For the adaptive solution the first three actual grades are 83,119,10 in E and 163,126,10 in U. Complement their replies to obtain the x_i. Each second-stage question has a singular direction. Add a previously read charged grade perpendicular to it, read the resulting charged grade, remove the earlier reply by XOR and add x_i. The [tables](data/charts.json) store both alternatives as (grade, zero-based earlier index). The native bank evaluates both continuations and multiplexes them by change and otherness to certify the policy. Physical adaptive execution issues only the chosen continuation. Every one of the 64 full switched transcripts occurs four times. The fixed transcripts have two cases each. Only the eight w groups need to be retained for calibration.

Under [XII's sequential protected flag menu](../selection/READ.md), on 2N_c waste shares a charged comparison costs 4N_c positive turns, a singular one 8N_c. Thus for three saved signs the minimum audit acquisition prices are **24N_c adaptive or 28N_c fixed**, with six or seven flag reads respectively. These prices exclude the original source, memory, extra coherent couplings, calibration and transport. They apply to reading the net address on the full share bank before release, or a faithful copy of the relevant eigenvalue data. Full access, ordering and nondisturbance must be verified. In the Bell model each addressed state is supported in the required joint eigenspace, so a faithful flag query leaves that state unchanged, including its correlations with the meter. If private classical b is already held the Boolean implementation uses a different cost model. The correction itself uses the [four-turn mask table](../matching/WIRE.md). Holding or erasing the addresses, group, controller data and recoder seeds is an additional isolation requirement.

## 5. Imperfect joint calibration and a sharp operational norm

For a minimum audit of g=2ʳ groups let σ_i be the actual record averaged on group i, τ their mean. The groups feed disjoint output blocks. Conditional on any effect F with tr(Fτ)>0, the exact worst-case Bell distance is

    Σ_i |tr F(σ_i−τ)| / (2g tr Fτ).

Indeed the output is uniform inside each block, and the block weights are the normalized responses. A Bell input realizes the total variation exactly. For arbitrary inputs it is an upper bound by convexity. The supremum over effects equals the maximum over subsets J of

    λ_max( τ^(−1/2) [Σ_{i∈J}(σ_i−τ)] τ^(−1/2) ) / g

on the support of τ, by the total-variation subset formula and the Rayleigh quotient. It is zero iff all σ_i agree. The classical criterion needs only the maximum conditional variation over individually returned symbols of positive mass. Vanishingly rare symbols still count.

If (1−a)τ≤σ_i≤(1+a)τ for all i with a∈[0,1], then every selection has error at most a/2. This is sharp at even g by using opposite deviations on equal halves. It remains sharp even with the separate meter and return calibrations in the binary model for sufficiently small a. Take the return fair, and use the same signed square perturbation of size a times the smallest nominal joint cell probability at each b within one group, reversing it on the other half of the groups. Every cell remains nonnegative for small a because ε>0. The smallest global cell attains equality. A mere trace-distance guarantee T(σ_i,τ)≤δ instead gives δ/(2p) at acceptance p by bounding each response separately. This coefficient need not be optimal under further restrictions.

When the physical history is restricted differently, apply (1) to the correct support. A perfect meter ε=0 has no independent coupling direction. At ε=1/2 it loses the reference contrast g. Both changes invalidate the lower-bound assumptions. A trusted device with smaller variation space can also require fewer tests. Conversely a leak of the audit label itself allows selection on a whole output block, yielding distance 1−1/g. Retesting the joined record is essential.
