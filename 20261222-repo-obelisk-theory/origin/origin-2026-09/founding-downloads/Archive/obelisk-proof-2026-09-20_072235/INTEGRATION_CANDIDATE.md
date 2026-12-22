# Parent composition candidate — NOT author-ratified or yet audited

Owner: parent integration. This is a suggested theorem interface, not a requirement to abandon a better construction.

Let a fixed 3D cone K have volume V>0 and use a homothetic scaffolding with residual volume proportional to q in (0,Q). Set its scale to (1+q/V)^(1/3), so it never touches K while q>0. General nonspherical/local geometry remains a separate theorem.

Required cost density rho(q)=1/q is an explicit illustrative constitutive choice. Gross productive removal per unit time is k S(q,t) q when k S is work-input power. Add an explicitly stated gap-opening process a q(1-q/Q). This process is an additional mechanism, NOT a consequence of thermodynamics or falling returns. Then

    q' = q [a(1-q/Q) - k S(q,t)].

For finitely many individual/locale types with weights w_j>=0 summing to 1, sensitivities beta_j>=0 and valuations v_j>0, put

    s_j(q,t) = sigmoid(beta_j(v_j q - A_j(t)) + b_j),
    S(q,t) = sum_j w_j s_j(q,t).

These shares arise by maximizing binary entropy plus x[beta_j(v_j q-A_j)+b_j] over x in [0,1]. Thus heterogeneity remains explicit and the allocation condition is derived from a declared choice problem. Utilities are individual/type-specific; this does not posit a universal cross-person utility unit. Constant energy-budget weights aggregate effort, not semantic desirability.

Assume each positive-sensitivity type's A_j is C1, strictly increasing and tends to infinity. Zero-sensitivity types retain fixed sigmoid(b_j) shares. Let S_inf = sum_{beta_j=0} w_j sigmoid(b_j). Candidate long-run limit when a>k S_inf:

    q_star = Q (1-k S_inf/a).

F(q,t)=a(1-q/Q)-kS is strictly decreasing in q and increasing in t. q>0 and q<Q should be invariant, and S converges uniformly in q in [0,Q] to S_inf. Logistic comparison should prove q(t)->q_star. If q0<q_star and F(q0,0)<0, q initially shrinks but eventually rises to q_star. At any critical point q'=0,

    q''=q F_t > 0,

provided a positive-weight, positive-sensitivity type has A'_j>0. Hence all turning points are strict minima, suggesting exactly one growth-to-decay transition. Prove carefully, including existence/uniqueness and no-zero finite-time gap. If a<=k S_inf, investigate monotonic convergence toward zero instead; this is a useful contrast, not an error to conceal.

Important no-go: with fixed alternatives and scalar autonomous locally-Lipschitz q'=F(q), a solution cannot cross an equilibrium and reverse direction. Rising local costs plus instantaneous allocation need not yield decline; they can settle at a positive gap. A genuine reversal needs changing alternatives, a lag/state variable, or another explicitly stated mechanism. The author supplied changing comparative opportunity as plausible; do not smuggle it into a universal assertion.

Possible receptivity connection: Bayesian log-prior deficit c and log-likelihood gain e make an adoption threshold e>=c. An effort-cost quantile c(u)=1/(1-u) for u in [0,1) gives marginal conversion cost 1/q at remaining fraction q=1-u. This is an explicit unbounded heterogeneity assumption, NOT a theorem from Bayes alone. Identifying that adoption-related fraction with selected gap volume is an application-specific bridge, not universal author semantics. Retreat may require reopening already addressed work/evidence; do not silently apply a one-way sorted-adoption derivation to reversals without a reset/maintenance assumption.
