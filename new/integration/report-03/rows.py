"""Certified rowwise bounds from the two output ensembles alone."""
from flint import arb as R, arb_mat, ctx
from pathlib import Path
import json,sys
ctx.prec=210
b=arb_mat([[5,1],[1,5]])/10
d=arb_mat([[4,0],[0,-4]])/10
def tensor(x,y):
    return arb_mat([[x[i//2,j//2]*y[i%2,j%2] for j in range(4)] for i in range(4)])
def S(A):
    roots=A.eig(multiple=True,algorithm='rump')
    assert all(r.real>0 and r.imag.contains(0) for r in roots)
    return -sum(r.real*r.real.log()/R(2).log() for r in roots)
B=tensor(b,b)
Rplus=B+tensor(d,b)/2
m=Rplus+tensor(b,d)/2
g=S(Rplus)-S(m)
L=1+S(B)-S(m)
delta=S(b)-S(b+d)
k=delta/2-g
upper=R('1.270541306944')
def floor(n):
    # n=2 local or time/destination average of row minimum, n=4 fixed destination.
    a=k-n*(upper-L)
    assert 0<a<1
    return 2*(1-(1-a).sqrt())**2
def bracket(x):
    z=int((x*10**15).mid().floor().unique_fmpz())
    assert x*10**15>z-1 and x*10**15<z+2
    return [z-1,z+2]
assert L+k/2>R('1.331001661498')
assert floor(2)>R('0.00778944') and floor(4)>R('0.00775773')
assert 2*(upper-L)/k<R('0.001968')
vals=dict(base=L,delta=delta,g=g,kappa=k,tied=L+k/2,tiedOneDestination=L+k/4,
          minRow=floor(2),minOneDestination=floor(4),maxTiedFraction=2*(upper-L)/k)
data={name:bracket(x) for name,x in vals.items()}
data.update(scale=10**15,upper=1270541306944000)
p=Path('certificates/rows.json')
s=json.dumps(data,sort_keys=True,indent=1)+'\n'
if '--write' in sys.argv:p.write_text(s)
assert p.read_text()==s
print('Row-wise bounds',data)
