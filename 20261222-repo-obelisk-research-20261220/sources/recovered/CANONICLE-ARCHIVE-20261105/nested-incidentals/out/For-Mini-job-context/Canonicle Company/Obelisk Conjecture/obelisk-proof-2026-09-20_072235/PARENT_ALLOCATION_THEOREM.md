# A heterogeneous allocation theorem with a genuine gap reversal

Status: independent reviewer 09 accepted P0–P5; P6's cumulative-work wording was repaired as recorded below and in PARENT_AUDIT_FINDINGS.md. This is an explicit conditional model, not a claim that its added mechanisms follow from the author's geometry or that the equations have been empirically measured. Numerical support is in parent_verification.json and is not the proof below.

## P0. Definitions and assumptions

Choose dimensionless units after fixing reference volume, effort and time scales. Let K be a fixed solid right circular reference cone with volume 1, and I=boundary K its target ideal surface in this representation. Neither K nor I is a materially realized ideal object; semantic display regions inside K are not material occupancy. Scaling is about a point o in int K. For a gap coordinate q>0 define lambda(q)=(1+q)^(1/3), the enclosing body B(q)=o+lambda(q)(K-o), and residual region R(q)=B(q) minus K. Then vol R(q)=q. The worked surface is the outer boundary of B(q), not the set of adherents. A positive gap keeps the scaffolding strictly outside the ideal. Homothetic cones are a deliberately restricted witness, not the unique semantic geometry.

Fix a,k,Q>0. Assume an explicit gross gap-opening rate D(q)=a q(1-q/Q) for 0<q<Q. This reopening/maintenance-loss process is an additional constitutive assumption. It is NOT obtained from thermodynamic entropy, fewer donors, or lower progress alone.

There are finitely many types j, representing individuals or locales, with w_j>=0, sum w_j=1, v_j>0, beta_j>=0 and finite b_j. A_j:[0,infinity)->R is C1. For every type with w_j beta_j>0 assume A_j'(t)>0 and A_j(t)->infinity. At least one such type exists for the strict-turning result. These A_j are subjective alternative-return scores; no universal cross-person semantic utility unit is assumed. Weights aggregate effort budgets in the previously selected effort units.

For each type choose effort fraction x in [0,1] to maximize

    x [beta_j(v_j q-A_j(t))+b_j] - x log x - (1-x)log(1-x),

with 0 log 0=0. Let s_j be its unique maximizer, S=sum w_j s_j, and let productive effort input be P=kS. Required energy per unit removed gap volume is stipulated as rho(q)=1/q. Hence gross productive removal is P/rho=kS q. Combining gross reopening and gross productive removal defines

    q' = q F(q,t),
    F(q,t)=a(1-q/Q)-k S(q,t),       q(0)=q0 in (0,Q).

This is a net geometric law. Continued endorsement can be represented by a separate fixed belief/endorsement variable and is not identified with S or q.

The allocation choice problem, reopening law, density law, subjective return functions and cone witness are editor-added assumptions. Author-supplied roles are: variable receptivity/return-seeking, locality, shifting effort, scaffolding, gap-defined growth/decay, and nonattainment. The distinction is part of this theorem's statement.

## P1. Allocation formula and comparative statics

For z=beta_j(v_j q-A_j)+b_j the objective has first derivative z+log((1-x)/x) and second derivative -1/x-1/(1-x)<0 in (0,1). Its derivative tends to +infinity at 0 and -infinity at 1, so the unique global maximizer is

    s_j = sigma(z),     sigma(z)=1/(1+exp(-z)).

Thus 0<s_j<1. Differentiation gives

    S_q = sum_j w_j beta_j v_j sigma'(z_j) >= 0,
    S_t = -sum_j w_j beta_j A_j'(t) sigma'(z_j) <= 0.

The time inequality is strict if any w_j beta_j A_j'(t)>0. This conclusion is derived from a specified heterogeneous choice problem; it is not assumed merely by calling agents progress-maximizers. A beta=0 type allocates the fixed fraction sigma(b_j). This permits zero sensitivity to changing return comparisons and persistent allocation; it does not mean the type fails to optimize its stated entropy-regularized objective.

## P2. Global existence, boundedness and finite-time nonattainment

The right-hand side is continuous in t and locally Lipschitz in q, so a unique local classical solution exists. At q=0 it is zero. At q=Q it is -k Q S(Q,t)<0. A solution starting in (0,Q) cannot cross either boundary; at the upper boundary the vector field points strictly inward, and uniqueness forbids crossing the zero solution. More explicitly, within this interval F>=-k, so

    q(t)>=q0 exp(-kt)>0

for every finite t on its interval of existence. Boundedness q<Q and regularity on finite time intervals give global forward continuation. Thus 0<q(t)<Q for every finite t and the ideal is never reached.

## P3. Long-run behavior including zero-sensitivity types

Let

    S_inf = sum_{j:beta_j=0} w_j sigma(b_j),
    r = a-k S_inf.

Because the number of types is finite and A_j(t)->infinity for every relevant beta_j>0, sigma(beta_j(v_j q-A_j(t))+b_j)->0 uniformly for q in [0,Q]. Therefore S=S_inf+delta, where delta>=0 and sup_{q in [0,Q]}delta(q,t)->0.

If r>0, define q_star=Qr/a. The equation can be written

    q'=q[r-aq/Q-k delta(q,t)].

It is bounded above by the autonomous logistic equation y'=y[r-ay/Q], giving limsup q<=q_star. For any epsilon with 0<k epsilon<r, eventually delta<=epsilon uniformly. Logistic comparison from that time gives

    liminf q >= Q(r-k epsilon)/a.

Letting epsilon down to zero proves q(t)->q_star. This also covers S_inf=0, where q_star=Q is approached without being reached at finite time.

If r<=0, q'<=-(a/Q)q^2<0. Consequently

    q(t)<=1/(1/q0+(a/Q)t)->0,

while P2 still excludes finite-time attainment. Thus persistent allocation by zero-sensitivity types can prevent the predicted decay regime. It is not legitimate to delete this case because it is inconvenient.

## P4. Exactly one growth-to-decay turning point under explicit conditions

Assume r>0, q0<q_star, F(q0,0)<0, and S_t(q,t)<0 for every t>=0 and q in (0,Q). Then q initially decreases. By P3 its eventual limit q_star is greater than q0, so its derivative cannot remain negative forever. At a critical point t* with q'(t*)=0,

    q''(t*)=q(t*) F_t(q(t*),t*)>0,

because the terms containing q' vanish and F_t=-k S_t>0. Thus every critical point is a strict negative-to-positive crossing of q'. There cannot be two: after the first crossing, a later first zero would require a positive-to-nonpositive approach, contradicting the strict crossing direction at every zero. A finite first zero exists by continuity and the limit argument. Hence exactly one turning point exists.

Before it, the residual gap shrinks (growth/progress). After it, the gap expands (decay) toward q_star. No zero-gap state, literal completion, or exhausted-work phase occurs. Effort loss causes an actual sign change only in combination with the explicitly included reopening process and changing alternative returns.

## P5. Why an autonomous scalar model does not automatically reverse

Suppose instead q'=f(q), with f locally Lipschitz and no explicit time dependence or additional dynamic state. A nonstationary solution cannot reach and pass an equilibrium q_e with f(q_e)=0 in finite time: uniqueness would force it to be the constant solution through q_e. Its derivative therefore cannot change sign along its orbit. Falling returns with instantaneous allocation can generate approach to a positive equilibrium, rather than a reversal. Changing opportunities, lag, another state variable, or another nonautonomous mechanism is needed for a scalar reversal of this sort.

This is an exact structural obstruction, not a criticism of allowing application-specific dynamics.

## P6. Work accounting and limits of the result

On productive removal alone, required instantaneous work is rho(q) times gross removed volume: (1/q)(kS q)=kS=P. Net q' is not the productive removal rate when reopening occurs. This distinction prevents the false conclusion that gap growth means negative energy expenditure or that expended work was stored in the scaffolding.

For a one-pass removal with no concurrent reopening, the productive work under rho=1/q is integral(q1,q0) du/u = log(q0/q1). It diverges as q1 approaches zero. This is a property of this selected density, not of every diverging density. It is NOT the cumulative productive work along the actual dynamics merely because the net path happens to be inward.

For the stated dynamics, define W(T)=integral(0,T) kS(q(t),t) dt. Dividing the ODE by q and integrating gives the exact identity

    W(T)=log(q0/q(T)) + integral(0,T) a(1-q(t)/Q) dt.

The second term pays for removal that is offset by concurrent reopening. It is strictly positive for T>0 under the present assumptions. Thus net geometric displacement does not determine gross work, and work can remain positive during outward motion. Independent reviewer 09 found this distinction necessary and numerically verified the identity and a counterexample to omitting the reopening term.

P2's nonattainment is independently established by the differential equation. Nothing here proves a thermodynamic law for schools or a universal genetic/receptivity distribution.

## Executed witness

parent_dynamics_checks.py uses four types, including one beta=0 type, and verifies actual finite-set/Bayes identities and the synthetic trajectory. On the recorded run it found an inward-to-outward turning bracket [6.87,6.875], minimum gap about 0.06684772, predicted limit 0.8, and gap about 0.79999071 at t=240. Step-halving maximum gap discrepancy was about 2.12e-11. These observations support implementation correctness, not the universal proof or empirical validity. Exact values, parameters and the measured run timestamps are in parent_verification.json.
