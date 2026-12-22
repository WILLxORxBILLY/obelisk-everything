"""Independent exact algebra for the Riccati and weak-mode reductions."""
from sympy import *
import json
from pathlib import Path
r,d,e=symbols('r d e',real=True)
assert expand(r*(1+r)*(2+r)-2*(1+2*r)-(r-1)*(r*r+4*r+2))==0
G=Matrix([[0,sqrt(2)],[sqrt(2),0]])
T=diag(-1,1);V=Matrix([[1,I*sqrt(2)]])
A=(T-I*(G*T-T*G))/9
b=-I*V*A*(eye(2)-I*G).inv()
D=simplify((-I*(V*b.H-b*V.H))[0])
eff=simplify(D-(b*A.inv()*b.H)[0])
assert D==-Rational(10,9) and eff==-1
assert simplify(A+I*(G*A-A*G)-T)==zeros(2)
assert A**2==eye(2)/9
out=dict(anchor=str(A),tail=D,schur=eff)
for name,penalty in [('contrast',54),('pair',Rational(441,4))]:
 Q=Rational(9,2)*e*d-penalty*d*d
 optimum=solve(diff(Q,d),d)[0]
 coef=simplify(Q.subs(d,optimum)/e**2)
 c=limit(coef/(6+e)**2,e,0)
 assert c==1/Integer(384 if name=='contrast' else 784)
 out[name]=[optimum,coef,c]
print(out)
Path('onset.json').write_text(json.dumps(out,default=str,indent=1))
