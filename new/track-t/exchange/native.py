"""Exact three-bit preparation code on the actual n=2 algebraic blind curve."""
from decode import Decoder,H,here,s
import json
from itertools import product
g=s.Symbol('g')
d=Decoder(H.Cone3D(2))
A,B,R=d.A,d.B,d.R
L=A+g*B
P=4*g**5-10*g**4+145*g**3-518*g**2+768*g-128
den=3*g*g-5*g+14
J=R
for j in range(1,4):
    J=J.col_join((R[:1,:]*L**j))
J=J.col_join((R*A*B)[:1,:])
assert s.expand(J.det(method='domain-ge')+32*den/729)==0
m=J.inv()
assert (J*m).applyfunc(s.cancel)==s.eye(6)
# All rational functions are checked modulo a polynomial known to vanish at g*.
def zero_at_root(a):
    u,v=s.fraction(s.cancel(a))
    assert s.rem(u,P,g)==0 and s.gcd(v,P,g).is_number
def clause(cols):
    return '['+','.join(map(str,cols))+']'
cases=list(product([0,1],repeat=3))
prepared=[]; reads=[]
for a,b,c in cases:
    p,q=a^b,b^c
    x=(m*s.Matrix([p,-p,q,0,0,c])).applyfunc(s.cancel)
    y=[(R[:1,:]*L**k*x)[0] for k in range(6)]
    for u,v in zip(y[:4],[p,q,0,0]):zero_at_root(u-v)
    # The final bit has no effect on any passive read by Cayley-Hamilton.
    for k in range(6):zero_at_root((R[:1,:]*L**k*m[:,-1])[0])
    zero_at_root((R*A*A*x)[0]+g*c)
    # Uniform positive background: the contrast is scaled by 1/4096.
    for u in x:
        poly=s.Poly(s.cancel(u*den),g)
        assert sum(map(abs,poly.all_coeffs()))<4096*11
    prepared.append([str(u) for u in x])
    reads.append([p,q,c,a,b,c])
lines=['model SwitchRepair { case ['+','.join('s'+str(i) for i in range(8))+'] }']
for name,col in zip(['value','slope','release','leftbit','middlebit','rightbit'],zip(*reads)):
    lines.append('read '+name+' = '+clause(col))
lines+=['refute covers([value,slope],leftbit)',
        'refute covers([value,slope],middlebit)',
        'refute derive([value,slope],rightbit)',
        'prove force([value,slope],0,leftbit,"free")',
        'prove covers([value,slope],other(leftbit,rightbit))',
        'prove covers([value,slope,release],leftbit)',
        'prove covers([value,slope,release],middlebit)',
        'prove covers([value,slope,release],rightbit)',
        'prove derive([value,slope,release],change(leftbit,middlebit))']
# Explicitly test the XOR decoder by forcing each error bit to zero.
for name,decoded in [('leftbit','other(value,other(slope,release))'),
                     ('middlebit','other(slope,release)'),('rightbit','release')]:
    for v in [0,1]:
        lines.append(f'prove force(value,{v},other({name},{decoded}),0)')
(here/'switch.obl').write_text('\n'.join(lines)+'\n')
(here/'switch_inputs.json').write_text(json.dumps(dict(sites=H.Cone3D(2).sites,
    polynomial=str(P),states=prepared,readings=reads),indent=1)+'\n')
print('8 exact states, switch sign and six passive powers verified')
