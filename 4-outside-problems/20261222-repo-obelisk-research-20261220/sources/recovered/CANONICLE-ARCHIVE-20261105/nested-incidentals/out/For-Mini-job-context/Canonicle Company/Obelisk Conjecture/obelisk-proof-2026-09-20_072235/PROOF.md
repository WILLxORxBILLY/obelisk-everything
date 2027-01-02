# The obelisk framework: representation, geometry, limits, and conditional dynamics

## Verdict and proof target

The structural fragment formalized below has a non-vacuous mathematical realization. Discrete, individually nonrejected but sometimes jointly incompatible beliefs; declared semantic-resolution levels; rotating and inactive contact markers; an outer three-dimensional scaffold; a positive, unattained ideal gap; and both gap contraction and expansion can coexist in one model. Theorems below establish the representation and measurement results and give fully specified examples of the proposed mechanisms.

This does **not** mean that the framework's unspecified application parameters determine a universal social trajectory. They do not. A countertheorem below proves that distinction. Nor does choosing a sigmoid, a density, or a maintenance law turn that choice into one of Will's original claims.

The authorial specification is frozen in [SOURCE_CONTRACT.md](SOURCE_CONTRACT.md). Here:

- **Author commitment** names the intended role or qualitative relation.
- **Definition** introduces a mathematical object, not a discovered empirical law.
- **Construction/assumption** is an explicitly selected implementation supplied in this proof.
- **Theorem** is a consequence proved from the displayed assumptions.
- **Empirical hypothesis** is not claimed proved by mathematics.

The written arguments are mathematical proofs, not just simulations. Separate Lean certificates check signed updates, compatibility, continuous analysis, Bayesian odds, measurement ordering, dynamical restrictions, productive-work accounting and actual three-dimensional cone geometry within their documented scopes. Numerical and symbolic checks are supplementary. CERTIFICATE_MAP.md and the final verification index identify those scopes; they are not machine certification of every page.

## 1. The authorial boundary

The referent is schools of thought interacting with the ideals they espouse, not institutions by definition. Growth means shrinking the selected separation between worked scaffolding and ideal; decay means its expansion. Money, membership, morale, and organizational capacity may influence a chosen application but do not replace that dependent variable.

Beliefs are discrete. Their compatibility is not the same as deduction, truth, adoption, or contact. Their movements and interactions need not determine school boundaries first. Measurement and the law connecting interactions to movement are parameters of an application; this proof does not require one universal interaction law.

The ideal is unattained in finite modeled time but can be approached. This is not an assertion that every decaying trajectory must eventually converge to it. Receptivity is the adopted term; its origins are bracketed. Bayesian updating is a candidate implementation. Perceived comparative progress and allocation may vary across people and locales. Continued endorsement is distinct from continued effort.

Required density means input required per unit selected residual region removed. It is not stored energy, emitted energy, probability, or literal matter density. A physical-energy interpretation requires an application to supply units and accounting; no Gödel-to-thermodynamic bridge is used here.

## 2. Exact nonrejection and an honest lossy representation

### Definitions

The compatibility complex, compatibility worlds, sector layout, quotient/direct-image rule, and rejection-preserving apex convention in this section are editor-added representations, not uniquely author-ratified semantics. Let B be finite or countable. Let C be a nonempty, downward-closed family of finite subsets of B. Thus empty belongs to C, and if A belongs to C and F is a subset of A, then F belongs to C. A finite package F is jointly nonrejected exactly when F belongs to C. A token b is individually nonrejected exactly when {b} belongs to C.

This is a compatibility interface. If a logical theory T is supplied, one possible instance is the family of finite packages consistent with T. The abstract construction neither supplies a truth valuation nor identifies nonrejection with derivability.

Set X=C. Its elements are compatibility worlds, not necessarily complete theories. For each b define

    E_b = {A in C : b in A}.

For a finite F define E_F={A in C : F is a subset of A}.

### Theorem 1 — exact finite joint nonrejection

For every finite F,

    E_F = intersection of E_b over b in F,
    F belongs to C  iff  E_F is nonempty.

Proof. Membership in the intersection says that one A in C contains every b in F, which is exactly F subset A. If F belongs to C, F itself witnesses nonemptiness. Conversely, a witness A in C containing F implies F in C by downward closure. The empty intersection is X, which is nonempty. QED.

This handles higher-order incompatibility, not just pairwise checks. For instance, C may contain every proper subset of {a,b,c} but exclude the triple. All pairs then have overlapping regions but the triple intersection is empty.

### Exact geometric display

Partition a radius-R disk into nonempty disjoint Borel sectors P_A indexed by X. For finite X use equal half-open angular intervals; for countably infinite X use interval widths 2 pi / 2^(i+1), assigning the origin to one sector. Set S_b to be the union of sectors for A in E_b.

The map U -> union of P_A for A in U preserves unions, intersections and complements: each point belongs to one unique sector. Every sector is nonempty. For R,H>0, the cone

    K = {(x,y,z) : 0<=z<=H, x^2+y^2<=R^2(1-z/H)^2}

is genuinely three-dimensional. For z<H the map

    Phi_z(u,v)=((1-z/H)u,(1-z/H)v,z)

is a bijection from the disk onto the corresponding slice. It therefore preserves the exact region theorem. At the apex it identifies all nonempty regions, and no longer preserves conjunction in general. Preserving empty versus nonempty is this proof's chosen convention. A more destructive total apex collapse could also lose rejection status, requiring rejection to be checked outside that display. Neither option was selected by the author merely because a construction is possible. The cone is a construction, not a uniquely derived semantic geometry.

### Theorem 2 — precisely what survives loss

Let pi:X->Y be a surjective quotient specifying a semantic-resolution level. Direct image D(U)=pi[U] preserves emptiness/nonemptiness, arbitrary unions, and inclusions. It satisfies

    D(intersection U_i) subset intersection D(U_i),

but equality, complements, and differences need not survive. They do survive for sets that are unions of complete pi-fibers.

Proof. An image has an element exactly when its source does. A point in the image of a union has a preimage in one member. A preimage in every U_i gives a point in every image; the converse can use different preimages in one fiber and fail. If membership is constant on each fiber, all the Boolean operations are instead computed cellwise. QED.

Consequently a joint compatibility query can safely propagate D(E_F), computed as an image of the fine joint region. It cannot in general be recovered from intersection of separately coarsened unary regions. For incompatible p,n whose two nonempty regions collapse into one quotient cell, the unary images overlap while D(E_p intersect E_n) stays empty.

Height may label declared quotient levels. The algebraic factorization between quotient maps establishes refinement, not Euclidean height itself. Neither numerical height differences nor the direction of increasing resolution is asserted canonical. A hierarchy resolves every distinction only with an additional point-separation condition. These restrictions preserve resolution without smuggling in correctness, confidence, or an unratified metric.

Full countable constructions and proofs: [semantic composition report](workstreams/11-semantic-composition/REPORT.md), SC1–SC3.

## 3. A scaffold around the same three-dimensional ideal

Let K be the compact solid reference/semantic carrier above, choose o in its interior, and set I=boundary K as this construction's target ideal surface. K and I are mathematical references, not materially occupied ideal objects. Semantic regions displayed in K do not assert material occupancy. W below is an enclosing-body representation; the modeled worked surface is its boundary, not an assertion that its entire interior is realized material. For lambda>1 put

    W_lambda=o+lambda(K-o),
    Sigma_lambda=boundary W_lambda,
    Omega_lambda=W_lambda minus K.

### Theorem 3 — strict enclosing scaffold and geometric gap

K is contained in the interior of W_lambda, the outer surface is disjoint from K, and

    volume(Omega_lambda)=volume(K)(lambda^3-1)>0.

Moreover lambda_1<lambda_2 gives Omega_lambda1 subset Omega_lambda2, with positive difference volume.

Proof. Translate o to zero and choose a small ball around zero inside K. For each x in K, x/lambda is a convex combination of x and the interior point zero, so lies in the interior of K. Hence x is interior to lambda K. Homotheties preserve boundaries. Change of variables has determinant lambda^3, so volume(lambda K)=lambda^3 volume(K); subtract K. Convexity and zero in K give nesting; the displayed volume difference is strictly positive. QED.

After choosing reference units so volume(K)=1, set lambda(q)=(1+q)^(1/3). Then the residual volume is exactly q>0. This is a selected, explicitly volume-valued coordinate, not an identification of every application with volume.

### Content and contact are different typed maps

A content region for b lies in the reference carrier K. A contact marker for b can lie on the worked surface Sigma_lambda, disjoint from both K and I, through

    m_b(t,q)=o+lambda(q)(a_b(t)-o),

where a_b(t) lies on boundary K. Base-rim anchors

    a_b(t)=(R cos(t+phi_b),R sin(t+phi_b),0)

rotate around the cone axis. The homothety places their markers on the outer scaffold. Contact gates and signed interaction coefficients are separate data and may be zero.

The pair (content region, contact marker) is well typed even though its two values inhabit disjoint geometric locations. They share a belief label, not one spatial value. This two-map implementation is an editorial construction, not a claim that Will uniquely intended it. It supplies a simultaneous realization rather than silently identifying inside-semantic membership with outside physical contact.

School labels can be omitted, overlapping, or attached later. None of these local constructions uses a school partition.

## 4. What growth means when measurement depends on the application

For fixed measurable residual regions A,B of finite measure mu and a fixed bounded measurable strictly positive weight w, let

    G_w(A)=integral_A w dmu.

A change A->B is measured growth if G_w(B)<G_w(A), decay if the inequality reverses, and neutral for equality. These labels are definitions. The following comparison is a theorem.

### Theorem 4 — exactly when the direction is measurement-robust

    G_w(B)<=G_w(A) for every bounded measurable strictly positive w
    iff mu(B minus A)=0.

If the inclusion is strict on positive measure, every such positive weight gives a strict decrease. If both A minus B and B minus A have positive measure, some positive weights report growth and others report decay.

Proof. Almost-everywhere inclusion immediately gives the integral inequality. Conversely choose C=B minus A. If mu(C)>0, weights w=1_C+epsilon are strictly positive and bounded. Their difference is mu(C)+epsilon(mu(B)-mu(A)), which is positive for sufficiently small epsilon, contradiction. For incomparable regions, put a sufficiently large positive weight on either of the two disjoint changed pieces in turn. Their exact differences have opposite signs. QED.

Thus an application need not inherit one universal metric. It must declare its comparison. Nested removal yields a common sign for all positive weights; mixed local changes need not. A strictly increasing re-expression of one fixed gap preserves the interval comparison. Time-changing weights introduce measurement drift and should not be mistaken for surface movement.

For a smooth moving outer boundary with fixed inner ideal and fixed w, transport gives

    dG_w/dt=integral_on_outer_boundary w v_n dA,

under the usual differentiability and integrable-domination assumptions. Outward normal velocity has the gap-expanding sign. Simultaneous inward and outward patches can have opposite readings under different weights. The full moving-boundary and parallel-body proofs and their regularity conditions are in the [geometry report](workstreams/02-geometry/REPORT.md).

## 5. Nonattainment and expensive last-mile work are different assertions

### Theorem 5 — finite-time positivity barrier

Let q be an absolutely continuous trajectory on [0,T), initially positive, and suppose

    q'(t)>=-k(t)q(t)

almost everywhere, with nonnegative k locally integrable. Then

    q(t)>=q(0) exp(-integral_0^t k(s)ds)>0

at every finite time in its interval of existence.

Proof. Multiply by exp(integral_0^t k). Its absolutely continuous derivative is nonnegative almost everywhere. Integration gives the bound. QED.

Existence and uniqueness require their own regularity hypotheses on a proposed vector field; the inequality alone does not supply them. The explicit trajectory q=q0 exp(-ct), q0,c>0, stays positive and approaches zero. In contrast q'=-sqrt(q) can reach zero in finite time. Restricting to positive states in a definition is not, by itself, a derivation that every proposed evolution stays there.

### Required density and a shell Jacobian

Let s>0 denote a gap-depth coordinate, V(s) its residual volume, J(s)=V'(s)>0 its shell-volume Jacobian, and rho(s)>0 required input per unit removed volume. For static additive one-pass removal,

    W(s1,s0)=integral_s1^s0 rho(s)J(s)ds.

It is rho J, not rho alone, that decides total work. If gross productive power P acts on pure removal, then

    -rho(s)J(s) s'=P.

This equality is a constitutive accounting law for that selected application, not a result of the cone's appearance.

### Theorem 6 — last-mile classification

Suppose near zero rho(s) is bounded above and below by positive multiples of s^(-alpha), and J(s) by positive multiples of s^beta, with beta>-1 for a finite residual volume vanishing at the ideal. Then total work to the ideal is finite exactly when

    alpha<beta+1.

It is infinite at equality and above. With pure removal and power bounded between two positive constants, the same threshold determines finite versus infinite arrival time. With merely a finite upper bound on power, infinite required work excludes finite arrival, but finite required work does not force arrival. Without a power bound, even infinite work can be compressed into a finite time only by allowing an infinite delivered budget at that endpoint.

Proof. Compare the work integral to integral_0^epsilon s^(beta-alpha)ds. This is finite iff its exponent exceeds -1; at -1 it diverges logarithmically. Under positive upper and lower power bounds, dt=rho J ds/P is bounded by positive constant multiples of the same integral. The one-sided statements use the corresponding one-sided comparison. QED.

For a nondegenerate thin outer shell around a fixed solid ideal, J tends to a positive surface-area constant, so beta=0. Divergent density 1/sqrt(s) then still has finite one-pass work; density 1/s does not. A candidate pure-removal law that reaches zero violates the author's nonattainment condition and needs a different power or kinetic restriction; it is a counterexample to deriving nonattainment from density alone, not an accepted zero-gap embodiment. The detailed density report gives explicit trajectories demonstrating these distinctions, including approaches with finite total work and infinite elapsed time.

If a new coordinate h(s) is used, the Jacobian transforms too. Density per fixed volume remains dE/dV. Marginal cost per a different progress score is a different quantity and need not have the same divergence. For example changing score from V to sqrt(V) changes marginal cost 1/sqrt(V) into the constant 2. This is not a contradiction: the denominator changed.

### Remaining work need not be a gap score

For rho=1/s, remaining work integral_0^q rho ds is infinite at every positive q, not a finite scalar vanishing at the ideal. With static integrable density on nested residual sets whose indicators shrink to zero, dominated convergence instead gives a finite remaining-work score tending to zero; positivity on every residual shell gives strict orientation. A changing capability field can reduce assessed work while the geometric surface does not move. No such reduction is automatically growth in the geometric sense.

## 6. Receptivity, Bayes, and selection of resistant holdouts

For an individual with prior pi in (0,1), a valid evidence model with Bayes factor L gives

    posterior odds = prior odds times L.

If the selected evidence path has log L(e)=r e with r>0, and adoption is a separate threshold tau in (0,1), the least effort on that path is

    c=max(0,(logit(tau)-logit(pi))/r).

This is conditional on the specified likelihood channel and realized evidence path. It is not guaranteed persuasion under random evidence, and agreement is not the definition of receptivity. A proper channel exists, for example Pr(E_e|H)=1/2 and Pr(E_e|not H)=exp(-r e)/2 for e>=0; observing E_e gives the stated Bayes factor. Different r may describe different evidence channels or subjective likelihood models, not arbitrary damping of one shared Bayesian posterior.

### Theorem 7 — selection raises marginal difficulty under explicit conditions

Take finitely many cases N with fixed nonnegative costs c_i, equal measured contributions, additive costs, no spillovers, and an allocator choosing the least-cost cases first. Order them c_(1)<=...<=c_(N). For integer 0<=m<=N, the least cost of selecting m cases and ensuring their thresholds is

    C(m)=sum_(i=1)^m c_(i),

and, for m<N, the next marginal cost c_(m+1) is nondecreasing in m.

Proof. If a selected set contains a larger-cost case while a smaller-cost case is omitted, exchange them. Repeat until the first m ordered costs are selected. Its prefix differences are the ordered costs. QED.

For new conversions, restrict to initially unadopted cases. If already-adopted cases have zero cost, the unrestricted theorem concerns selected threshold-satisfied cases or at least m total adopters, not m new conversions.

In an atomless population with cost quantile Q_C(u), least-cost selection gives, for x in [0,1] and with the endpoint integral permitted to be infinite,

    C(x)=integral_0^x Q_C(u)du.

Marginal cost is the quantile at its continuity points, and diverges at full coverage only if the upper cost tail is unbounded. Finite populations, bounded costs, heterogeneous progress contributions, spillovers, credibility changes, or a different adoption order can remove the asserted divergence or monotonicity.

As one candidate generating construction, let individual u in (0,1) have threshold odds 1, r=1, and prior odds exp(-1/(1-u)). Then its conditional threshold cost is 1/(1-u). Selecting lowest costs first gives residual fraction q=1-x and marginal cost 1/q. The heavy-tailed prior/cost profile and identification of selected adoption fraction with this application's progress measure are explicit assumptions. This does not derive 1/q as the universal density of every geometric gap.

The full [receptivity report](workstreams/04-receptivity/REPORT.md) proves the discrete and continuous selection results and shows counterexamples. Genetics is not needed.

## 7. An actual growth-to-decay theorem with heterogeneous allocation

The following model is a chosen application, not a universal primitive. Work in fixed normalized effort, volume and time units. Use the three-dimensional volume coordinate q of Section 3. Let a,k,Q>0, 0<q0<Q, and required density rho(q)=1/q. Add an explicit gross opening process

    D(q)=a q(1-q/Q).

This is a maintenance-loss/reopening assumption. Lower productivity alone does not imply D>0.

There are finitely many types j with weights w_j>=0 summing to 1, finite real sensitivities beta_j>=0, positive finite local valuations v_j, finite real biases b_j, and subjective alternative returns A_j:[0,infinity)->R. For each type, choose x in [0,1] to maximize

    x[beta_j(v_j q-A_j(t))+b_j] - x log x - (1-x)log(1-x).

Its unique maximizer is s_j=sigma(beta_j(v_j q-A_j)+b_j), where sigma(z)=1/(1+exp(-z)). Strict concavity proves uniqueness: the second derivative is -1/x-1/(1-x)<0, and the first derivative crosses zero exactly at that sigmoid. This is an explicit entropy-regularized choice model, not a claim that people perfectly maximize raw progress.

Put S=sum w_j s_j and productive input P=kS. Gross removal is P/rho=kS q. Therefore

    q'=q F(q,t),
    F(q,t)=a(1-q/Q)-k S(q,t).

Assume every positive-sensitivity, positive-weight type has C1 alternatives with A_j'(t)>0 and A_j(t)->infinity. At least one such type exists. Zero-sensitivity types remain allowed. Define

    S_infinity=sum_(beta_j=0) w_j sigma(b_j),
    r=a-k S_infinity.

### Theorem 8 — positivity, limit, and a unique genuine reversal

1. A unique global solution exists, with 0<q(t)<Q at every finite time.
2. If r<=0, q decreases to zero without attaining it in finite time.
3. If r>0, q tends to q_star=Q r/a>0.
4. In case 3, if q0<q_star and F(q0,0)<0, exactly one finite turning point occurs. Before it q decreases; after it q increases. At the turn q''>0. This is growth followed by decay under the author's geometric definition, without zero-gap completion.

Proof. The vector field is continuous in time and locally Lipschitz in q. At Q it points inward, and q'>=-kq on (0,Q), so the positivity barrier and upper boundary prevent finite escape. Boundedness gives global continuation.

For positive-sensitivity types the sigmoid arguments tend uniformly to minus infinity on q in [0,Q], so S(q,t) tends uniformly to S_infinity. Also S>=S_infinity. If r>0, comparison with logistic equations traps the limit between Q(r-k epsilon)/a and Qr/a for every sufficiently small epsilon, giving q_star. If r<=0, q'<=-(a/Q)q^2 and hence q(t)<=1/(1/q0+(a/Q)t), while finite-time positivity remains valid.

Under item 4 the initial derivative is negative but the eventual limit exceeds q0, so a finite derivative zero must exist. At every such zero,

    q''=q F_t,
    F_t=-k S_t>0.

Thus each zero is a strict negative-to-positive derivative crossing. Two such crossings cannot occur without an intervening crossing of the opposite direction. There is exactly one. QED.

The complete regularity and comparison argument is in [PARENT_ALLOCATION_THEOREM.md](PARENT_ALLOCATION_THEOREM.md), independently reviewed in [workstream 09](workstreams/09-parent-review/REPORT.md).

The executed four-type example includes a zero-sensitivity type. Its full parameters, convergence checks, turning bracket and step-halving comparison are in [parent_verification.json](parent_verification.json). The numerical path supports the implementation; the proof is the preceding argument.

### Exact productive-work identity

Cumulative productive work is not net displacement when reopening occurs. The exact identity is

    W(T)=integral_0^T kS dt
        =log(q0/q(T)) + integral_0^T a(1-q(t)/Q)dt.

It follows by dividing the differential equation by q and integrating. The second term pays for productive removal offset by concurrent reopening. The logarithm alone is the one-pass removal cost without reopening. Work can remain positive while the net gap expands. An independent reviewer found and corrected an earlier sentence that blurred these two quantities.

### Theorem 9 — the memoryless scalar obstruction

For an autonomous locally Lipschitz law q'=f(q), a nonstationary scalar solution cannot reverse direction by crossing an equilibrium in finite time.

Proof. Every derivative zero is an equilibrium f(q_e)=0. The constant solution through q_e is unique, so a nonconstant solution cannot reach and pass it. Continuity prevents a derivative sign change without such a zero. QED.

This is an important constraint on a proposed mechanism: falling returns and instantaneous reallocation in an otherwise fixed scalar model can yield stagnation at a positive gap, not a turn into decay. A changing opportunity set, lag, additional dynamic state, or another nonautonomous mechanism removes that particular obstruction. These are application choices, not new universal primitives demanded of the framework.

## 8. A joint witness including discrete belief contact and selection

The preceding results fit together; they are not merely incompatible isolated examples. Here is one explicit finite-horizon construction, with every added bridge declared.

Take compatibility complex

    C={empty,{p},{n},{r},{p,r},{n,r}}.

The exact semantic regions of p and n are individually nonempty but disjoint; r is compatible with either. Represent all three by the content map of Section 2 and by rotating outer-scaffold markers of Section 3. Choose antipodal phases for the two productive markers so contact weights (1+cos t)/2 and (1-cos t)/2 sum to one. Give r a zero interaction coefficient. This realizes movement, interaction, and noninteraction under the selected marker and kernel maps, without requiring all token contents to be jointly endorsed by one person.

For the optional updating layer, use individuals with log prior odds -2, threshold posterior odds 1, and valid likelihood channels with gains r_j in {2,1,1/2,1/4}. Their conditional threshold indices are 1,2,4,8. As easier types clear their thresholds, a selected next-tranche multiplier rises from 1 to 2. The observation index is an external input, not automatically the productive work budget.

Now explicitly choose the application bridge rho(u)=kappa/u, where u is the shell-volume coordinate and kappa is that tranche multiplier. This proportionality is a constitutive bridge, not a Bayesian identity. Endorsement remains a distinct variable during later surface reopening.

Use two equally weighted locale sensitivities 1 and 4. The alternative's return is 2/5. Desired A share at perceived marginal return R is

    F(R)=[sigma(R-2/5)+sigma(4(R-2/5))]/2.

The following are editor-added local mechanism assumptions: on epoch [3n,3(n+1)), review once and hold a_n=F(q(3n)/kappa_n) fixed; set kappa_0=1 and kappa_n=2 for every n>=1; and use the constitutive surface law q'=q(3/10-a_n/kappa_n). Its productive part comes from input a_n and density kappa_n/q; its gross opening term is D(q)=(3/10)q. Let q0=1 and a0=F(1). The first exact solution is

    q(t)=exp[(3/10-a0)t], 0<=t<=3.

At review time set q1=q(3), kappa1=2 and a1=F(q1/2). Then

    q(3+s)=q1 exp[(3/10-a1/2)s], 0<=s<=3.

### Theorem 10 — full-witness contraction followed by expansion

Under the explicit review/hold, one-way density-multiplier switch, and surface-law assumptions just stated, the first epoch contracts, allocation to A falls at the review, the second epoch expands, and every finite-time gap remains positive. Continued endorsement need not be reversed.

Proof. Both arguments defining F(1) are positive, so a0>1/2>3/10, proving first-epoch contraction. It also gives q1<exp(-3/5)<4/5: the latter inequality follows from exp(3/5)>1+3/5>5/4. Thus q1/2<2/5. Both sigmoid arguments defining a1 are negative, hence a1<1/2 and 3/10-a1/2>1/20>0. Therefore the second epoch expands. F is strictly increasing and q1/2<1, so a1<a0. Both exact exponential solutions are positive. The same recurrence extends through all later review epochs: each positive endpoint times a positive exponential gives the next positive endpoint. Reviews do not accumulate in finite time, and q'/q is bounded between 3/10-1 and 3/10, so every finite-time gap remains positive and finite. No backward Bayesian update is required: q measures this application's residual realization, not its endorsement count. QED.

This is an existence witness, not a claim that an unmeasured world must take these parameter values. Removing the opening process removes expansion. Removing the timing/composition change restores the memoryless obstruction. Removing the density bridge leaves Bayesian selection intact but no longer derives the geometric return q/kappa.

The matching executable is [integrated_witness.py](integrated_witness.py), with [actual output](integrated_witness.json), a separate [acceptance test](test_integrated_witness.py), and [trajectory plot](integrated_trajectory.svg). It uses exactly the three tokens, four likelihood gains and allocation sensitivities 1 and 4 written here. The older [workstream 08](workstreams/08-composition/REPORT.md) contains a neighboring five-token, five-gain, 2-and-8-sensitivity witness, not the execution of this theorem's parameters. Its earlier 'tempered likelihood' labels are superseded by the proper type-specific channels here and audit F09. Evidence collection is not free work if an application claims to charge it to the same budget.

## 9. Why no universal social trajectory has been smuggled into the proof

### Theorem 11 — an unrestricted framework cannot identify its dynamics

For this theorem, consider a dynamics class that permits every time-forced scalar linear law q'=c(t)q with c continuous and locally bounded; this is an explicitly broad class, not a claim that every application must permit it. Let gamma:[0,infinity)->(0,infinity) be any C1 path. The law in that class

    q'=[gamma'(t)/gamma(t)]q,  q(0)=gamma(0),

has the exact solution q(t)=gamma(t). Its coefficient is locally bounded; all positive initial conditions remain positive by the exponential solution formula. Lifting q through the homothetic cone produces the corresponding positive-gap scaffold.

Proof. Differentiate gamma and substitute; uniqueness of the linear scalar equation identifies the solution. Positive initial conditions give q(t)=q(0) gamma(t)/gamma(0)>0. QED.

Thus unrestricted application laws admit growth, decay, stasis, or reversals. Geometry, rotating markers, and nonrejection alone cannot select among them. This is a rigorous limit on prediction, not a demand to fill in one universal interaction rule. The conditional laws in Sections 7–8 are informative precisely because their additional assumptions restrict that freedom.

Similarly, a diverging density does not alone imply infinite work or geometric decay; reduced effort without an opening mechanism cannot itself expand a gap; priors and likelihoods cannot be separately identified from posterior changes alone without extra observations; and matching a trajectory by selecting a law after the fact is not empirical confirmation. Detailed countermodels are in [workstream 06](workstreams/06-adversary/REPORT.md).

## 10. Machine verification, diagnostics, and scope

The initial Lean interface accidentally required one belief to strictly remove residual space from *every* state, including an already-empty residual. Its activity predicate did not depend on state. The parent proved in Lean that this makes every active premise impossible. Passing those original conditional proofs did not certify active interaction.

The repaired certificate instead uses admissible residual states, state-indexed inward/outward/inactive effects, and an explicit inhabited rational interval model. Its concrete maps are q->q/2, q->q+1, and q->q, with proofs of proper inclusion, the three scalar signs, and positivity after every finite action list. Its compiled trace is

    4 -> 2 -> 3 -> 3.

It is not assuming an unspecified mechanism exists. The code constructs one and discharges its obligations. The separate general update-invariant statements are definition consequences; the instantiated rational inequalities and concrete trajectory checks do not depend on the impossible original active premise. The generic Nat-valued strict-measure lemmas are not being confused with ordinary Lebesgue volume on all subsets of R^3.

The accepted certificate is [ObeliskRepair.lean](workstreams/10-formal-repair/ObeliskRepair.lean), with a separate import/API smoke test. The parent reran the compiler successfully. Every declared theorem has an axiom report; no project axiom, sorry, admit, or native-decision soundness axiom is used. Standard Lean foundations are reported explicitly. The original failed-interface proof is retained as diagnostic history, not counted as positive evidence for active dynamics.

The verification package also includes exact symbolic counterexamples to an overbroad lagged-allocation 'iff' claim, the [repaired equilibrium-anchored theorem](CORRECTED_LAG_THEOREM.md), finite compatibility and measurement enumeration, symbolic work identities, and independent checks of the cumulative-work correction. These are distinguished from general proofs and from numerical samples.

## 11. What is now established

1. The clarified structural primitives admit a joint nontrivial realization, with three-dimensional geometry, exact finite joint compatibility, honest lossy resolution, rotating contact markers and optional interaction.
2. Measurement-dependent growth has a precise ordering criterion universal within the stated fixed positive measurable weighted-integral class: almost-everywhere nested removal is exactly what makes its direction robust across all positive fixed weights.
3. Unattained approach, increasing required density, total work and elapsed time are mathematically distinct, with explicit necessary/sufficient thresholds under stated assumptions.
4. Under fixed threshold costs and least-cost selection, selected cases can leave a weakly harder remainder; the Bayesian prior/likelihood/threshold model is one candidate generator. No numerical receptivity scale has been author-ratified. Infinite last-mile difficulty requires further tail assumptions and is not implied by a finite population.
5. A heterogeneous allocation model can generate a genuine positive-gap growth-to-decay transition. Its opening process, timing/opportunity structure and measurement bridge are visible hypotheses, not concealed conclusions.
6. A universal trajectory or empirical law does not follow from the abstract framework alone. The countermodels prove why.

The remaining unproved empirical claims are whether particular schools, populations, measures, likelihood channels, densities, allocation responses and opening processes actually match these hypotheses. Their calibration is application work. The two-map display and other representational choices remain proposed implementations, not retrospectively attributed author decisions.

The accompanying [EXTENSIONS.md](EXTENSIONS.md) retains L2 as an adoption distribution, proves precise limits on mean-based summaries, and gives conditional axes/pole realizations and countermodels. The [unified realization](workstreams/22-unified-realization/REPORT.md) connects a typed adoption/frontier state, exposure, allocation and an anisotropic three-dimensional scaffold through an invertible exact volume polynomial. Its controller does not pretend that an unlabelled adoption histogram determines the persuasion frontier.

T3 remains an unconfirmed historical token, not silently identified with L3, q or q'. A canonical metric, semantic potency, arbitrary-content placement and empirical rates are not established by these constructions. Those boundaries do not create a requirement for one universal belief–surface law. Domain measurements and dynamics remain explicit application parameters.

This closes the displayed parametric fragment and its stated conditional theorems. It does not mislabel mathematical coherence, a selected dynamical example, or a partial machine certificate as proof that every real school must behave that way.
