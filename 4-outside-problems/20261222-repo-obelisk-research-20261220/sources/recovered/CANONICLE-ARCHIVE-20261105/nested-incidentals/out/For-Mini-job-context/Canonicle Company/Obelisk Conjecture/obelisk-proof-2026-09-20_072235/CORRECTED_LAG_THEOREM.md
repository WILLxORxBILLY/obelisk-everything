# Corrected lagged-allocation theorem

This theorem supersedes the unqualified `iff B>0` comparison in workstreams/05-allocation/REPORT.md. That report's B>0 sufficient result survives; its B=0 comparison requires the equilibrium anchor below. The discovered failure and exact counterexample are retained in PARENT_AUDIT_FINDINGS.md and audit_regression_verification.json.

## Statement

Choose c,d,kappa,q_star>0 and B>=0. Require A0>=0 and the explicit anchor

    A0+B q_star=d/c.

Consider

    q'=d-cE,
    E'=kappa(A0+Bq-E),
    q(0)=q_star, E(0)=d/c+h,

where h>0 is sufficiently small to keep the selected trajectory's q and effort in the modeled admissible range. A concrete sufficient gap condition for B>0 is

    h<q_star sqrt(kappa B/c).

For B=0, use h<kappa q_star/c. If effort must stay nonnegative also take h<d/c. An effort capacity above d/c+h bounds actual E. To bound the desired aggregate A0+Bq as well, for B>0 take capacity above d/c+h max(1,sqrt(cB/kappa)); A0>=0 and q>0 already ensure its nonnegativity. Further individual-allocation constraints require the corresponding local interior bounds, as in the workstream's quadratic-choice construction.

Within this equilibrium-anchored family, the initially decreasing gap has a finite negative-to-positive derivative crossing iff B>0. It need not have only one turn in the underdamped case. Its gap remains strictly positive under the displayed bound. The theorem uses a real additional allocation state E, so it does not contradict the memoryless one-state obstruction.

## Proof

Put x=q-q_star. The anchor cancels the constant term and gives

    x''+kappa x'+kappa cB x=0,
    x(0)=0, x'(0)=-ch.

If B=0, x'=-ch exp(-kappa t)<0 and

    q=q_star-(ch/kappa)(1-exp(-kappa t))>0

under the stated bound. There is no reversal. Notice that B=0 in this family forces A0=d/c.

If B>0, let Delta=kappa^2-4 kappa cB.

- If Delta>0, the distinct roots r1>r2 are both negative. Then

      x=-ch(exp(r1 t)-exp(r2 t))/(r1-r2).

  The derivative is initially negative and has its first zero at

      t_star=log(r2/r1)/(r1-r2)>0.

  After that zero the derivative is positive. The strict inequality r2/r1>1 proves the displayed time is finite and positive.

- If Delta=0,

      x=-ch t exp(-kappa t/2),
      x'=-ch exp(-kappa t/2)(1-kappa t/2).

  The derivative changes from negative to positive at 2/kappa.

- If Delta<0, write omega=sqrt(4 kappa cB-kappa^2)/2. Then

      x=-(ch/omega)exp(-kappa t/2)sin(omega t),
      x'=-ch exp(-kappa t/2)[cos(omega t)-(kappa/(2omega))sin(omega t)].

  Its first negative-to-positive crossing satisfies

      tan(omega t_star)=2omega/kappa,
      0<omega t_star<pi/2.

For positivity in all B>0 cases, the energy-like mathematical Lyapunov expression

    L=(x'^2+kappa cB x^2)/2

has derivative L'=-kappa x'^2<=0. It is not physical stored energy. Since L(0)=c^2 h^2/2,

    |x|<=h sqrt(c/(kappa B)),  |x'|<=ch.

The chosen bound gives q=q_star+x>0, and E=d/c-x'/c stays between d/c-h and d/c+h. This proves the stated trajectory and effort bounds and the anchored iff. QED.

## Counterexample when the anchor is omitted

Take c=d=kappa=1, B=0, A0=1/2, E(0)=6/5, q(0)=1/2. Then

    E(t)=1/2+(7/10)exp(-t),
    q(t)=-1/5+t/2+(7/10)exp(-t),
    q'(t)=1/2-(7/10)exp(-t).

The derivative initially equals -1/5 and tends to 1/2. It reverses at log(7/5)>0 even though B=0. The minimum gap is

    3/10 + (1/2)log(7/5)>0.

This exact symbolic counterexample passed the independent audit regression script. It refutes an unanchored claim of necessity, not the corrected theorem. Lower allocation to the old target can produce expansion here because its asymptotic effort is below the maintained opening load; the model need not have an equilibrium at the initial gap.

## Claim boundary

This is a conditional dynamics theorem with a specified opening load, response law, equilibrium anchor and initial perturbation. It is not a universal law of schools, an empirical fit, or a proof that increasing cost alone causes decay.
