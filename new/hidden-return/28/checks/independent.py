"""Evaluate actual stationary models in hidden coordinates on interval boxes."""
import sys,json,itertools
from pathlib import Path
sys.path.insert(0,'.')
from source.exact_intervals import Iv,mm,SCALE,pencil,reconstruct
from fractions import Fraction as F
box=next(k for k in json.load(open('source/bm7.json'))['cases']if k['name']=='stationary_design')
def intv(k):
    z=box[k+'_interval']
    return Iv(int(z['lo_numerator']),int(z['hi_numerator']),raw=True)
a,r,h=map(intv,'arh')
d=pencil(a,r,h)
assert d['F'].contains_zero() and d['G'].contains_zero()
p,q,u,v,s=reconstruct(d);assert s==box['feasibility_slacks']
pi=[d[k]for k in ('p','q','rho')]
B=d['b']
def err(x,y):return x.lo<=y.hi and y.lo<=x.hi and max(x.hi,y.hi)-min(x.lo,y.lo)<10**28
for g in [u,v]:
    assert all(err(t,w) for t,w in zip(pi,mm([pi],g)[0]))
    assert all(err(pi[i]*g[i][j],pi[j]*g[j][i]) for i,j in itertools.product(range(3),repeat=2))
data=json.load(open('data/design.json'))
S=int(data['scale'])
for m in range(2):
    Q=[[x,y*Iv(F(1000+m,1000))]for x,y in q]
    assert all(z.abs_upper()<=SCALE for w in Q for z in w)
    for n in range(8):
        high=0
        for ww in itertools.product('AB',repeat=n):
            w=p;target=[[Iv(x)*Iv('0.5'),Iv(y)*Iv('0.5')]for x,y in [(1,0),(-1,0),(0,1),(0,-1)]]
            for l in ww:
                w=mm(w,u if l=='A'else v)
                target=[([x*a,-y*a]if l=='A'else[y*B,x*B])for x,y in target]
            resp=mm(w,Q)
            high=max(high,max((resp[i][j]-target[i][j]).abs_upper()for i in range(4)for j in range(2)))
        assert abs(F(high,2*SCALE)-F(int(data['levels'][n][m][0]),4000*S))<F(1,10**15)
# Direct multiplication for the order-three rational phase.
def prod(x,y):
    return [[sum(a*b for a,b in zip(row,col))for col in zip(*y)]for row in x]
def sub(x,y):return [[a-b for a,b in zip(xx,yy)]for xx,yy in zip(x,y)]
I=[[1,0],[0,1]]
U=[[0,-1],[1,-1]]
def power(r):return [[F(x,r)for x in row]for row in U]
assert prod(U,prod(U,U))==I
A=power(2);B=power(3);a=[[1],[0]];b=[[0],[1]]
for n in range(12):
    u=prod(A,B);c=sub(a,prod(A,[[-b[0][0]],[-b[1][0]]]))
    x=sub(prod(sub(I,A),c),prod(sub(I,u),a))
    y=sub(prod(sub(I,B),a),prod(sub(I,A),b))
    assert x==prod(sub([[0,0],[0,0]],A),y)
    A,B,a,b=u,A,c,a
# Read actual on-disk columns for the two native controls.
import ast,re
text=Path('native/Orbit.obl').read_text()
vals={k:ast.literal_eval(s)for k,s in re.findall(r'read (\w+) = (\[[\d,]+\])',text)}
q=json.load(open('data/frame.json'))
for ix in range(8):
    tag=''.join(str(vals[k][ix])for k in ['left','right','hit'])
    assert q['orbits'][tag]==vals['size'][ix]
port=Path('native/Port.obl').read_text()
assert [sum(a<<j for j,a in enumerate(row))for row in ast.literal_eval(port.split('compare = ')[1].splitlines()[0])]==q['rows']
assert 'pts = [p64,p1,p2,p3]' in port
print('Stationary hidden transitions match 510 word tests. 12 signed vector identities and two native sources verified.')
