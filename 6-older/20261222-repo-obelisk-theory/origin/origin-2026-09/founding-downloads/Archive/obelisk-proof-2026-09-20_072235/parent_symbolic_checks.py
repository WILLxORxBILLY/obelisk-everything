#!/usr/bin/env python3
"""Exact symbolic checks supplementing the written parent theorem."""
from pathlib import Path
import json
import sympy as s

root=Path(__file__).resolve().parent
checks=[]
def check(name, expression):
    reduced=s.simplify(expression)
    assert reduced==0,(name,reduced)
    checks.append({'name':name,'residual':str(reduced),'passed':True})

x=s.symbols('x',positive=True)
z=s.symbols('z',real=True)
sigma=1/(1+s.exp(-z))
objective=x*z-x*s.log(x)-(1-x)*s.log(1-x)
check('entropy-choice first derivative',s.diff(objective,x)-(z+s.log(1-x)-s.log(x)))
check('entropy-choice second derivative',s.diff(objective,x,2)-(-1/x-1/(1-x)))
check('sigmoid derivative',s.diff(sigma,z)-sigma*(1-sigma))
check('sigmoid stationary odds',sigma/(1-sigma)-s.exp(z))
q,q0,V=s.symbols('q q0 V',positive=True)
scale=(1+q/V)**s.Rational(1,3)
check('homothetic cone residual volume',V*(scale**3-1)-q)
check('inverse-gap work antiderivative',s.diff(s.log(q),q)-1/q)
a,k,Q,floor=s.symbols('a k Q floor',positive=True)
qstar=Q*(1-k*floor/a)
check('limiting logistic equilibrium',a*(1-qstar/Q)-k*floor)
P=s.symbols('P',positive=True)
check('gross removal work accounting',(1/q)*(P*q)-P)
t=s.symbols('t',real=True)
y=s.symbols('y',real=True)
f=s.Function('f')(y,t)
vector=y*f
curvature=s.diff(vector,t)+s.diff(vector,y)*vector
check('flow curvature decomposition',curvature-y*s.diff(f,t)-y*f**2-y**2*f*s.diff(f,y))
beta,v=s.symbols('beta v',positive=True)
alt=s.Function('A')(t)
sig=1/(1+s.exp(-beta*(v*y-alt)))
selected=a*(1-y/Q)-k*sig
check('strictly negative spatial slope formula',s.diff(selected,y)-(-a/Q-k*beta*v*sig*(1-sig)))
check('positive time slope formula',s.diff(selected,t)-k*beta*s.diff(alt,t)*sig*(1-sig))

result={'status':'passed','kind':'exact symbolic identities, not a proof-assistant certificate','sympy_version':s.__version__,'check_groups':len(checks),'checks':checks}
(root/'parent_symbolic_verification.json').write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps(result,indent=2))
