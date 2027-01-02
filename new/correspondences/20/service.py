"""Conditional sustained observation. Exact rational geometry and independent grade gates."""
import sys
from pathlib import Path
from fractions import Fraction as F
sys.path.insert(0,str(Path(__file__).resolve().parent))
from engine import *
def K(x,y):
    m,n=[[sum(v)-a for a in v]for v in [x,y]]
    return tuple(2*(m[i-2]*n[i-1]-m[i-1]*n[i-2])for i in range(3))
def r2(x):return sum(x)**2-3*sum(x[i-1]*x[i]for i in range(3))
def menu():
    P=(F(1),F(0),F(0));Q=tuple(F(a,21)for a in (20,5,-4))
    Z=[a[i:]+a[:i]for a in (P,Q)for i in range(3)]
    x=K(P,Q);assert r2(x)==F(16,21)
    count=collections.Counter()
    for i,j in itertools.product(Z,repeat=2):
        for z in [K(i,x),K(x,i)]:
            for y in [K(z,j),K(j,z)]:
                g=sum(y)/sum(x)
                if g>0 and sum(z)>0 and y==tuple(g*a for a in x):
                    assert sum(z)**2<=r2(z) and min(r2(x),r2(y))<=r2(z)<=max(r2(x),r2(y))
                    count[g]+=1
    assert count=={F(8,21):2,F(128,21):2,F(8):4,F(200,21):2}
    print('rational returns',sorted((str(g),n)for g,n in count.items()))
def gate():
    for a,b,k in itertools.product(range(2),repeat=3):
        u=(7,243)[a];v=(197,41)[b];w=(11,209)[k]
        z=turn(u,v);y=turn(z,w)
        assert B(z,w)==a*b and turn(u,z)==v and y==(11,209)[k^(a*b)]
        # Inverse permission is the same restored-control word.
        assert turn(z,y)==w
    print('three-contact threshold product and its inverse, all 8 inputs')
    for x,m in itertools.product(range(2),repeat=2):
        y=[1,138][m];v=turn(H[x],y)
        assert v==[1,138][x^m]and turn(H[x],v)==y
    print('addressed meter, one F18 each way. First unaddressed false positive:',B(D[4],1),B(D[4],138))
    assert any(B(D[4],s)for s in [1,138])
    assert all(B(x,y)==sum(B(1<<i,x)*B(d,y)for i,d in enumerate(G))%2 for x in O for y in O)
    print('rank-eight comparison decomposition on all 14400 pairs')
def signal():
    b,g=F(8,21),F(200,21)
    # charged work example. In each gap between services allow [1/2,1] and 1 denial per three.
    assert g*g*b>=8
    floor=b/g*b/4
    count=0;low=F(1)
    def dfs(t,r,last):
        nonlocal count,low
        low=min(low,r);assert floor**2<=r<=1
        if t==10:count+=1;return
        for allow in ([1]if t-last<3 else [0,1]):
            factor=g if allow and r*g*g<=1 else b
            for attenuation in (1,2):dfs(t+1,r*factor**2/(attenuation**2),last if allow else t)
    dfs(0,F(16,21),-3)
    print('squared floor',floor**2,'extreme paths',count,'minimum squared radius',low)
    assert b*g<4
    print('period 2 fails at maximal loss. Two-step radius ratio',b*g/4)
if __name__=='__main__':gate();menu();signal()
