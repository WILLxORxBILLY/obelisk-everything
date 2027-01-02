"""Signed actions, all transported names, lift repair and a real twist control."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from cells import *
from functools import reduce
def mul(a,b):
    return tuple(b[abs(x)-1]*(1 if x>0 else -1)for x in a)
def inv(a):
    t=[0]*len(a)
    for j,x in enumerate(a):t[abs(x)-1]=(j+1)*(1 if x>0 else -1)
    return tuple(t)
def neg(a):return tuple(-x for x in a)
def ext(a,h): # signed basis action tensored with J^h
    return tuple((2*(abs(x)-1)+1+(j^h))*(1 if x>0 else -1)*(-1)**(j*h)for x in a for j in range(2))
def walk(M,f):
    return reduce(mul,(M[i]if s>0 else inv(M[i]) for i,s in f))
def lift(y):
    # All discrepancies including triangles. Eliminate low pivots independently.
    p={}
    for j,f in enumerate(loops):
        a=code(i for i,s in f);b=y[j]
        while a and (u:=a&-a)in p:
            r,h=p[u];a^=r;b^=h
        if a:p[u]=a,b
        elif b:return None
    x=0
    for u,(r,h)in sorted(p.items(),reverse=True):
        if (x&r).bit_count()%2!=h:x|=u
    assert all(parity((x>>i)&1 for i,s in f)==y[j] for j,f in enumerate(loops))
    return x
def test():
    M={i:tuple((move(E[i][0],actor(i),p,0)[1]+1)*(-1)**move(E[i][0],actor(i),p,0)[2]for p in range(8))for i in active}
    I8=tuple(range(1,9))
    U0={(a,t):walk(M,paths[a][t])for a,t in X}
    Y=[neg(I8)if j<len(F) else walk(M,f)for j,f in enumerate(loops)]
    assert all(walk(M,f)==m for f,m in zip(loops,Y))
    assert all(mul(u,U0[b,t])==neg(mul(U0[b,t],u))for (a,t),u in U0.items()for b in g[a]if (b,t)in X)
    count=0
    for i in sorted(active):
        t,u=E[i]
        for a in carried(t,u):
            v=U0[a,u]
            if actor(i)not in a:v=neg(v)
            elif dict(paths[a][t])[i]!=dict(paths[a][u])[i]:v=inv(v)
            assert mul(U0[a,t],M[i])==mul(M[i],v)
            count+=1
    print('charge, positions, transport comparisons',charge,len(X),count)
    flips={i for i in active if (i*i+17*i+3)%47<13}
    for twist in (0,1):
        T={i:ext(neg(m)if i in flips else m,twist*delta(i))for i,m in M.items()}
        obs=[]
        for f,m in zip(loops,Y):
            r=walk(T,f);v=ext(m,0)
            assert r in (v,neg(v))
            obs.append(int(r!=v))
            assert obs[-1]==(twist*beta(f)^parity(int(i in flips)for i,s in f))
        assert parity(obs[j]for j in six)==twist
        x=lift(obs)
        assert (x is None)==bool(twist)
        if x is not None:
            for i in T:
                if x>>i&1:T[i]=neg(T[i])
            assert all(walk(T,f)==ext(m,0)for f,m in zip(loops,Y))
        print('twist, discrepancies, global bit, repair',twist,sum(obs),parity(obs[j]for j in six),x is not None)
    # All actual four-actor orbits with one vertex deleted.
    addr={frozenset(i for i,s in f):j for j,f in enumerate(F)}
    tested=set()
    for a,b,c in C(U,3):
        d=a^b^c
        if d<=c or d not in U or not all(e in Pset for e in C((a,b,c,d),2)):continue
        h=(a,b,c,d)
        for t in V0:
            if not all(B[t][x]for x in h):continue
            ids=tuple(sorted(ix(t^next(z for z in h if z not in (x,y)),x,y)for x,y in C(h,2)))
            assert parity(code(i for i,s in F[j])for j in ids)==0
            assert parity(beta(F[j])for j in ids)==1
            assert parity(obs[j]for j in ids)==1
            tested.add(ids)
    assert six in tested
    print('equivalent six-square tests',len(tested))
if __name__=='__main__':test()
