"""Construct optimal block codes on the actual joint source and audit stochastic rules."""
from pathlib import Path
import json,sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from bill import *
from game import roc,binary,G,comb
def code(t,M,z):
    V=scaled(z['lo'],False)
    out={}
    total=0
    for y,Fibre in groups(8,t).items():
        xs=sorted(Fibre,key=lambda x:(-Fibre[x],x))
        W=tuple(Fibre[x]for x in xs)
        cap=min(M,4*len(W))
        assert cap>=len(W)
        off=0
        for i in reversed(range(len(xs))):
            H=dp(W[:i],V,1)
            best=dp(W[:i+1],V,1)[cap]
            j=next(j for j in range(1,5) if 0<=cap-j<len(H) and H[cap-j]+V[j]*W[i]==best)
            u=z['orientation']
            rule=[[0]*4,[0,1,1,0],[0,1,2,0] if not u else [1,0,0,2],list(range(4))][j-1]
            out[xs[i]]=[off+v for v in rule]
            total+=W[i]*z['lo'][j]
            off+=j;cap-=j
        assert not cap and off<=M
    decoder={}
    for x,L in out.items():
        for w,k in enumerate(L):
            y=x&mask(t)
            assert decoder.setdefault((y,k),x)==x
    return out,total/512
def panel(z,branch):
    # In transformed coordinates 00 and 11 are merged. Reverse odd walk for 01/10.
    n=z['n'];a,b=z['endpoints'][branch]
    if branch and z['orientation']:a,b=b,a
    likelihood=[]
    s=p**(8-2*branch)if z['revisit']else F(1)
    for i in range(n+1):
        for j in range(1+z['revisit']):
            u,v=(F(9,10),F(1,10)) if not j else (F(1,10),F(9,10))
            if not z['revisit']:u=v=F(1)
            x,y=[s*w*comb(n,i)*r**i*(1-r)**(n-i)for w,r in [(u,a),(v,b)]]
            likelihood.append((x,y,i,j))
    left=z['c'][0]
    P=[];xx=yy=0
    for x,y,i,j in sorted(likelihood,key=lambda v:-v[0]/v[1]):
        h=min(1,left/x)
        xx+=h*x;yy+=(1-h)*y
        left-=x*h
        P.append([i,j,h])
    assert not left and xx==z['c'][0] and yy>=z['c'][1]
    matrix=z['rule']
    g=[sum(matrix[j][i]*9**(2-(i^j).bit_count())for j in range(4))/100 for i in range(4)]
    assert min(x*y for x,y in zip(g,[xx,1,1,yy]))>=z['lo'][3]
    return P
def build(rv):
    z=experiment(2,0,16,True,rv,p if rv else F(1))
    codes=[]
    for t,m in [(-1,256),(0,256),(1,256),(-1,512),(-1,585),(-1,779)]:
        d,a=code(t,m,z)
        v=allocate(8,t,z)
        assert abs(float(a)-v['curve'][min(4*v['m'],m)-v['m']])<1e-12
        codes.append(dict(t=t,labels=m,counts=dict(Counter(len(set(L))for L in d.values())),seal=d,paid=a*p**14))
    return dict(codes=codes,orientation=z['orientation'],commission=z['rule'],thresholds=[panel(z,j)for j in range(2)])
if __name__=='__main__':print(json.dumps([build(r)for r in (0,1)],default=str,separators=(',',':')))
