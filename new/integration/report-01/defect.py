"""Exact output projection and matching population checks."""
from fractions import Fraction as F
from bloch import sig,zz,m,B,s,k
import json
from pathlib import Path
if not __debug__:raise RuntimeError("assertions required")
q=[]
for z in zz:
    M=m[z]
    D=sig[z,0]-M
    A=(2*(k(s.eye(4),M)+k(M,s.eye(4))).inv()*D.reshape(16,1)).reshape(4,4)
    assert A==A.T and M*A+A*M==2*D
    assert 1-(D*A).trace()==s.Rational(2117,3125)
    assert 1-sum(D[i,i]**2/M[i,i] for i in range(4))==s.Rational(17,25)
    assert (M*A-A*M).norm()**2==s.Rational(115408,9765625)
    q.append(dict(signs=z,A125=[int(125*x) for x in A]))
    assert all((125*x).is_Integer for x in A)
for i in (0,1):
    assert sum((sig[z,i] for z in zz),s.zeros(4))==4*B
# A matched classical record, on a separate preparation of this same ensemble.
# The response is the first qubit Z sign under a fixed command.
p=[F(9,10),F(1,2)]
d=lambda t:4*t*(1-t)
assert d(sum(p)/2)==F(21,25)
assert sum(map(d,p))/2==F(17,25)
assert d(sum(p)/2)**2/4==F(441,2500)
# A one-site reused stop, supplied weights two to one.
law=[(0,2),(1,1)]
assert sum(w*(v^v) for v,w in law)==0
assert F(sum(w*(v^v^v) for v,w in law),sum(w for _,w in law))==F(1,3)
Path('data/projection.json').write_text(json.dumps(q,indent=1)+'\n')
print("four exact Sylvester solves, two hidden-command means, classical projections, return control passed")
