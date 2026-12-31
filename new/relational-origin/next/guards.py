"""An exhaustive test of local truth tables and an independent affine synthesis."""
from pathlib import Path
import sys,json
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'mark'))
from refine import *
from functools import lru_cache
from itertools import permutations
@lru_cache(None)
def pair(n):
    J,E,U=bank(n)
    return [bytes(dot(apply(J,x),y) for y in range(1<<n))for x in range(1<<n)]

def trace(n,F,x,y,t):
    b=pair(n);assert b[x][y] and x^y in F
    T=[]
    for i in range(4):
        a=x^y
        raw=[v for v in F if b[v][x] and b[v][y]]
        on=[v for v in raw if b[t][v^a]]
        # Independent F18 contact expression, including the shared control.
        def d(v,z):return v*b[v][z]
        u=t^d(x,d(a,t))
        assert on==[v for v in F if d(d(d(v,x),y),u)]
        T.append([x,y,a,raw,on])
        if i:assert T[i-1][2] in on
        if len(on)!=1:break
        x,y=y,y^on[0]
    if len(T)==4 and len(T[-1][-1])==1:
        assert (x,y)==tuple(T[0][:2])
        return T[0][-1][0],T
    return 0,T

def affine(n,F,x,y,v):
    b=pair(n);a=x^y
    assert v!=a and b[x][v] and b[y][v]
    eq=set()
    for p,q,r in [(x,y,v),(y,y^v,a),(y^v,x^v,v),(x^v,x,a)]:
        eq.update(u^p^q for u in F if u!=r and b[u][p] and b[u][q])
    eq.discard(0)
    return eq,a^v

def atlas(n,x,y):
    J,E,U=bank(n);b=pair(n);T=range(1<<n)
    observed=defaultdict(list)
    paths=[]
    for t in T:
        w=[trace(n,F,x,y,t)for F in (E,U)]
        u,v=[z[0]for z in w]
        if u and v:observed[u,v].append(t)
        paths.append([z[1]for z in w])
    C=[[v for v in F if b[x][v] and b[y][v] and v!=x^y] for F in (E,U)]
    rows=[]
    for u,v in cart(*C):
        A,c=affine(n,E,x,y,u)
        D,d=affine(n,U,x,y,v)
        # Any number of required odd rows use the same coset modulo their differences.
        S=A|D|{c^d};r=rank(S)
        count=0 if r==rank([*S,c]) else 1<<(n-r-1)
        sol=[t for t in T if b[c][t] and all(not b[z][t] for z in S)]
        assert len(sol)==count and sol==observed.get((u,v),[])
        rows.append([u,v,r,count,sol])
    print(n,x,y,'(E actor,U actor,homogeneous rank,number of anchors)',[v[:4]for v in rows])
    print(' simultaneous',dict(observed))
    return dict(n=n,x=x,y=y,J=J,E=E,U=U,rows=rows,paths=paths)

def search(t,both):
    n=8;b=pair(n);J,E,U=bank(n)
    @lru_cache(None)
    def masks(F,x,y):
        p=b[t][x];q=b[t][y]
        code=4*p+8*q if both else 4*(p^q)
        return [(v,1<<(code+2*b[v][t]+b[v][x]))for v in F if b[v][y]]
    def trial(F,m):
        x,y=7,39;seen=set();ans=[]
        while (x,y)not in seen:
            seen.add((x,y))
            A=[v for v,l in masks(F,x,y)if l&m]
            if len(A)!=1 or A[0]==x^y:return None,len(ans)
            ans.append(A[0]);x,y=y,y^A[0]
        return tuple(ans),len(ans)
    stats=Counter();live=[]
    for m in range(1<<(16 if both else 8)):
        e,i=trial(E,m);u,j=trial(U,m)
        if e and u:live.append([m,e,u])
        else:stats[min([h for a,h in ((e,i),(u,j)) if not a])]+=1
    assert len(live)==(0 if t==3 else (2 if both else 1))
    assert all(e==u==(64,32,64,32) for _,e,u in live)
    if t==35 and not both:assert live[0][0]==40
    print('tag',t,'bits',16 if both else 8,'finite lengths',dict(sorted(stats.items())),'live',live)
    return dict(t=t,both=both,stats=stats,live=live)
def main():
    Q=[atlas(*args)for args in [(8,7,39),(8,1,17),(6,7,39)]]
    R=[search(t,d)for t in (3,35) for d in (False,True)]
    save('guards.json',json.dumps(dict(Q=Q,R=R),separators=(',',':'))+'\n')
if __name__=='__main__':main()
