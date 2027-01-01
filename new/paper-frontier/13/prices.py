"""Counted decision frontier. Bracket all three-label values rationally."""
from pathlib import Path
import sys,json
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'12'))
from game import planes,line,roc,binary,extra,G,F,M,assign,audit
from source import groups,T,Counter
from functools import lru_cache
def tight(P,Q):
    l,h=F(0),F(1)
    for _ in range(260):
        x=(l+h)/2
        y,m=min(line(P,x),line(Q,x))
        v,d=max(((a/x+b/y+F(2,9))/u,(-a/x**2-b*m/y**2)/u) for a,b,u in planes)
        w=v+min(d*(l-x),d*(h-x))
        if w>0 and 1/w-1/v<F(1,10**49):
            assign(1/v/x,1/v/y,1/v)
            return 1/v,1/w,x,y
        if d>0:h=x
        else:l=x
    raise AssertionError
A,B=[tuple(F(M[k][2][j],6*4**k) for j in (0,2-k%2))for k in (2,3)]
assert (A,B)==((F(1,32),F(1,24)),(F(7,128),F(3,64)))
def solve(n,fresh):
    # No imputed admission rate. Count on complete scripts only.
    P,Q=roc(*A,n),roc(*B,n)
    f,prior=min(map(binary,(P,Q)))
    assert F(1,10)<=prior<=F(9,10)
    v1=G*f*(F(9,10)if fresh else F(1,2))
    if fresh:
        P,Q=extra(P),extra(Q)
    v,pi=min(map(binary,(P,Q)))
    assert F(1,10)<=pi<=F(9,10)
    if fresh:assert max(binary(roc(*a,n))[0]for a in [A,B])<G*v
    W=[tight(P,Q),tight(P,[(b,a)for a,b in reversed(Q)])]
    L,_,x,y=max(W);U=max(t[1]for t in W)
    assert G*v<L<=U<=G
    if fresh:
        base=F(81,110)
        if n<=14:
            assert L<=base<=U
            L=U=base
        else:assert L>base
        assert (v==F(9,10))==(n<=27)
    return dict(n=n,fresh=fresh,values=[0,v1,G*v,L,G],upper=U,correct=[x,y],
                orientation=int(W[1]>W[0]),support=pi)
@lru_cache(None)
def dp(W,V):
    H=[0]
    for w in W:
        J=[-10**63]*(len(H)+4)
        for i,c in enumerate(H):
            if c>=0:
                for j in range(1,5):J[i+j]=max(J[i+j],c+w*V[j])
        H=J
    return H
def curves(v,t):
    W=Counter(tuple(sorted(z.values()))for z in groups(8,t).values())
    m=max(map(len,W));D=10**51
    def table(Y,u):
        V=tuple(int(-((-x*D)//1)if u else x*D//1) for x in Y)
        Q=[(dp(w,V),a)for w,a in W.items()]
        return [sum(a*h[min(i,len(h)-1)]for h,a in Q)for i in range(m,4*m+1)]
    Z=v['values']
    l=table(Z,False);h=table(Z[:3]+[v['upper'],G],True)
    assert max(y-x for x,y in zip(l,h))<=512*102
    return [round(x/(512*D),12)for x in l]
def color(q,r,h,fresh):
    # left/right signed renewals return q and r possibilities respectively.
    d=max(q,r)if fresh else q*r
    Z=[(a,b,k,(k*d+((a+b)%d if fresh else a*r+b)))for a in range(q) for b in range(r)for k in range(h)]
    for i in (0,1):
        assert len({(t[i]if fresh else -1,t[-1])for t in Z})==len(Z)
    return h*d
if __name__=='__main__':
    audit()
    V=[solve(n,v)for v in (0,1)for n in (0,1,8,14,15,16,27,28)]
    C=[[curves(z,t)for t in T]for z in V]
    D=[color(4,4,h,s)for s in (0,1)for h in (1,4)]
    assert D==[16,64,4,16]
    for i,t in enumerate(T):
        m=len(C[0][i])//3
        assert m==max(len(w)for w in groups(8,t).values())
    print(json.dumps(dict(lags=T,games=V,curves=C,factors=D),default=str,separators=(',',':')))
