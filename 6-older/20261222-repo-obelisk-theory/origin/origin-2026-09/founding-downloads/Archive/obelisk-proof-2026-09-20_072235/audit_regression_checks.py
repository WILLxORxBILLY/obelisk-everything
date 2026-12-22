#!/usr/bin/env python3
"""Exact, independent regressions for integration audit findings."""
from pathlib import Path
import json
import sympy as s

root=Path(__file__).resolve().parent
checks=[]
def check(name,condition,evidence):
    assert bool(condition), name
    checks.append({'name':name,'passed':True,'evidence':str(evidence)})

t=s.symbols('t',nonnegative=True)
# F02: B=0, fixed A0=1/2<d/c, c=d=kappa=1, h=1/5.
E=s.Rational(1,2)+s.Rational(7,10)*s.exp(-t)
q=-s.Rational(1,5)+t/2+s.Rational(7,10)*s.exp(-t)
v=s.diff(q,t)
turn=s.log(s.Rational(7,5))
check('B0 allocation equation',s.simplify(s.diff(E,t)-(s.Rational(1,2)-E))==0,E)
check('B0 actual gap equation',s.simplify(v-(1-E))==0,v)
check('B0 initial excess effort',E.subs(t,0)==s.Rational(6,5),E.subs(t,0))
check('B0 initially inward',v.subs(t,0)==-s.Rational(1,5),v.subs(t,0))
check('B0 eventually outward',s.limit(v,t,s.oo)==s.Rational(1,2),s.limit(v,t,s.oo))
check('B0 positive finite turning time',turn>0,turn)
check('B0 derivative zero at turn',s.simplify(v.subs(t,turn))==0,turn)
qmin=s.simplify(q.subs(t,turn))
check('B0 positive gap at minimum',s.simplify(qmin-s.Rational(3,10))>0,qmin)
# The anchored B0 family is different: A0=d/c=1.
Ea=1+s.exp(-t)/5
va=1-Ea
check('anchored B0 no reversal',s.simplify(va+s.exp(-t)/5)==0,va)
# F09: legitimate subjective likelihood channels, no damped-Bayes identity claim.
r,z=s.symbols('r z',positive=True)
likelihood_h=s.Rational(1,2)
likelihood_n=s.exp(-r*z)/2
check('subjective channel Bayes factor',s.simplify(likelihood_h/likelihood_n-s.exp(r*z))==0,likelihood_h/likelihood_n)
# F10: work includes the reopening term, even when the net gap falls.
a,Q,k,S,g=s.symbols('a Q k S g',positive=True)
gprime=g*(a*(1-g/Q)-k*S)
check('gross work identity',s.simplify(k*S-(-gprime/g+a*(1-g/Q)))==0,'P = -qdot/q + a(1-q/Q)')
# F06: a change of progress score is not invariance of marginal cost.
x=s.symbols('x',positive=True)
rho=1/s.sqrt(x)
score=s.sqrt(x)
check('cost per transformed score differs',s.simplify(rho/s.diff(score,x))==2,'rho_V=1/sqrt(x), dE/dsqrt(x)=2')
# F07: multiplicative realization preserves positive initial conditions.
u=s.symbols('u',real=True)
gamma=2+s.sin(u)
g0=s.symbols('g0',positive=True)
trajectory=g0*gamma/gamma.subs(u,0)
check('unrestricted positive trajectory realization',s.simplify(s.diff(trajectory,u)-s.diff(gamma,u)/gamma*trajectory)==0,trajectory)

report={'status':'passed','verification_kind':'exact symbolic counterexamples/identities, not a full proof-assistant certificate','sympy_version':s.__version__,'check_count':len(checks),'checks':checks,'B0_counterexample':{'turn_exact':str(turn),'turn_numeric':str(s.N(turn,25)),'minimum_gap_exact':str(qmin),'minimum_gap_numeric':str(s.N(qmin,25))}}
(root/'audit_regression_verification.json').write_text(json.dumps(report,indent=2)+'\n')
print(json.dumps(report,indent=2))
