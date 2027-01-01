"""Exact charge arithmetic and actual hit paths. No sampling or linear-space norm."""
from collections import Counter, defaultdict
from itertools import combinations, product
from functools import lru_cache, reduce
from operator import xor
from pathlib import Path
import json

B={6:(36,20,11,4,2,1),8:(22,41,73,134,97,146,148,104)}
moves={6:(32,16,8),8:(32,64,22)}
def write(name,obj):
    Path('data',name+'.json').write_text(json.dumps(obj,sort_keys=True,separators=(',',':'))+'\n')
def dot(x,y):return (x&y).bit_count()%2
def lin(c,x):return reduce(xor,(z for i,z in enumerate(c) if x>>i&1),0)
def span(v):
    a={0}
    for z in v:a.update([x^z for x in a])
    return a
def rank(v):return len(span(v)).bit_length()-1
def hit(b,x,y):return dot(lin(b,x),y)
def turn(b,u,x):return x^(u*hit(b,u,x))
def table(b,v):return [[hit(b,x,y) for y in v] for x in v]

# Ordered monomials. Integer real and imaginary parts, denominator sqrt(2)^d.
@lru_cache(None)
def cap(b,x,y):
    return sum(dot(y,c&((1<<i)-1)) for i,c in enumerate(b) if x>>i&1)%2
def normalize(d,t):
    a=sorted((x,u,v) for x,(u,v) in t.items() if u or v)
    assert a
    while d>=2 and all(not((u|v)&1) for x,u,v in a):
        d-=2;a=[(x,u//2,v//2) for x,u,v in a]
    return d,tuple(a)
def times(b,p,q):
    v=defaultdict(lambda:(0,0))
    for x,a,c in p[1]:
        for y,r,s in q[1]:
            z=x^y;t=(-1)**cap(b,x,y);m,n=v[z]
            v[z]=m+t*(a*r-c*s),n+t*(a*s+c*r)
    return normalize(p[0]+q[0],v)
def neg(p):return p[0],tuple((x,-a,-c) for x,a,c in p[1])
def unit(b,x,minus=0):
    return 0,((x,0 if cap(b,x,x) else (-1)**minus,(-1)**minus if cap(b,x,x) else 0),)
I=unit((),0)
def edge(b,x,y):
    assert hit(b,x[1][0][0],y[1][0][0])
    return 1,tuple(sorted(x[1]+y[1]))
def run(b,path):
    return reduce(lambda cur,u:times(b,u,cur),path,I)
def inverse(b,path):
    return run(b,path[::-1])
def action(b,path):
    w=run(b,path);v=inverse(b,path)
    assert times(b,w,v)==times(b,v,w)==I
    out=[]
    for i in range(len(b)):
        z=times(b,w,times(b,unit(b,1<<i),v))
        assert z[0]==0 and len(z[1])==1
        x=z[1][0][0];e=unit(b,x)
        assert z in (e,neg(e));out.append([x,int(z!=e)])
    return out

def faces(k,S):
    s=lambda x:S>>x&1
    f=[]
    for i,j in combinations([1<<a for a in range(k)],2):
        for v in range(1<<k):
            if v&(i+j):continue
            t=s(v)^s(v^i^j)
            if t==s(v^i)^s(v^j):f.append([v,i,j,t])
    return f
def generators(k,S):
    return [2*(i+j)+t for _,i,j,t in faces(k,S)]
def cube(k,S):
    H=span(generators(k,S))
    return len({x>>1 for x in H}),len(H)
def ground(n,k=2,origin=7):
    b=B[n];m=moves[n][:k]
    assert rank(m)==k and all(hit(b,origin,x) for x in m) and not any(map(any,table(b,m)))
    # X,Y and commuting differences C_i, with oriented parents at every vertex.
    X=unit(b,origin);Y=unit(b,origin^m[0])
    Z=[unit(b,m[0]^x) for x in m]
    P=[]
    for v in range(1<<k):
        z=run(b,[w for j,w in enumerate(Z) if v>>j&1])
        p=times(b,X if v.bit_count()%2==0 else Y,z)
        assert p[1][0][0]==origin^lin(m,v) and times(b,p,p)==I
        P.append(p)
    return P
def orientation(n,P):return sum(int(x!=unit(B[n],x[1][0][0]))<<j for j,x in enumerate(P))
def walk(n,P,S,w,o=0):
    b=B[n];u=[];pos=[o];r=o
    def pt(v):return neg(P[v]) if S>>v&1 else P[v]
    for j in w:
        t=r^(1<<j)
        u.append(edge(b,pt(r),pt(t)))
        assert turn(b,moves[n][j],pt(r)[1][0][0])==pt(t)[1][0][0]
        r=t;pos.append(r)
    return pos,u
def checkcube(n,k):
    b=B[n];P=ground(n,k)
    Z=[unit(b,moves[n][0]^a) for a in moves[n][:k]]
    out=[]
    for S in range(1<<(1<<k)):
        actual=set();tr=faces(k,S)
        for i,j in combinations(range(k),2):
            for v in range(1<<k):
                if v&((1<<i)+(1<<j)):continue
                _,path=walk(n,P,S,[i,j,i,j],v)
                w=run(b,path)
                F=[a for x,y,z,a in tr if (x,y,z)==(v,1<<i,1<<j)]
                pred=times(b,Z[i],Z[j])
                assert w==(I if not F else neg(pred) if F[0] else pred)
                actual.add(w)
        h={I}
        for v in actual:h.update([times(b,u,v) for u in h])
        a,l=cube(k,S)
        assert (a,l)==(len({u[1][0][0] for u in h}),len(h))
        out.append(dict(mask=S,edges=tr,signed=a,literal=l))
    return out
def active(n):
    b=B[n];a,c=moves[n][:2];P=ground(n)
    fixtures=[]
    for x in [7]+[u for u in range(1<<n) if u!=7 and hit(b,u,a)*hit(b,u,c)]:
        p=ground(n,2,x);S=orientation(n,p)
        pos,path=walk(n,p,S,[0,1,0,1])
        w=run(b,path)
        assert w[1][0][0]==a^c
        R=action(b,path)
        assert all(v==1<<i and e==hit(b,v,a^c) for i,(v,e) in enumerate(R))
        fixtures.append(dict(origin=x,mask=S,lap=w))
    S=orientation(n,P)
    pos,path=walk(n,P,S,[0,1,0,1]*2)
    tr=[P[v][1][0][0] for v in pos]
    assert tr[:5]==([7,39,55,23,7] if n==6 else [7,39,103,71,7])
    one=action(b,path[:4]);assert run(b,path)==I
    assert all(hit(b,a^c,t)==0 for t in tr)
    # Check Origin's actual uniform site predicate across both installed banks.
    guards=[]
    for F in [list(1<<i for i in range(n)),[14,13,11,7]+[1<<i for i in range(4,n)]]:
        ys=[]
        for x,y,z in zip(tr,tr[1:],tr[2:]):
            H=lambda u,v:hit(b,u,v)
            raw=[v for v in F if H(v,x)*H(v,y)]
            r=x^y
            if n==6:
                for _ in range(3):r=reduce(xor,(v*H(v,r) for v in F),0)
                ok=[v for v in raw if H(v,r)]
            else:ok=[v for v in raw if all(H(t,v^r) for t in [3,35])]
            assert ok==[y^z]
            ys.append(dict(raw=raw,chosen=ok[0]))
        guards.append(ys)
    M=ground(n,3)
    P1=[0,1,0,2];P2=P1[::-1]
    u,w=walk(n,M,3,P1);v,t=walk(n,M,3,P2)
    assert run(b,t)==neg(run(b,w)) and action(b,t)==action(b,w) and u[-1]==v[-1]
    assert run(b,w+t[::-1])==neg(I)
    return dict(square=tr,mask=S,lap=run(b,path[:4]),signed=one,
                guard=guards,squares=fixtures,short=checkcube(n,2),
                cube=checkcube(n,3),points=[p[1][0][0] for p in M],
                signs=orientation(n,M)^3,walks=[u,v],orders=[run(b,w),run(b,t)])
def main():
    d={n:active(n) for n in B}
    assert d[6]['cube']==d[8]['cube']
    for n,r in d.items():print('live',n,r['square'][:5],'lap',r['lap'],'spectators',r['signed'],'cube paths',r['walks'])
    print('signed vs literal fibers in 256 charts',sorted(Counter((x['signed'],x['literal']) for x in d[6]['cube']).items()))
    write('live',d)
if __name__=='__main__':main()
