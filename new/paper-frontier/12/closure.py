"""Independent orbit census and complete comparison-type classification."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path.cwd()))
from core import *
from functools import lru_cache
def records(X):
    counts=Counter(X)
    assert len(X)==512 and len(counts)==64
    cycles=[]
    for x in range(64):
        if any(x in c for c in cycles):continue
        a=[];y=x
        while y not in a:a.append(y);y=d[y]
        assert x==y
        cycles.append(a)
    m=[counts[x]*(-1)**dot(51,x) for x in range(64)]
    choices=[]
    for mask in range(1,1<<len(cycles)):
        T=[a for i,a in enumerate(cycles) if mask>>i&1]
        if sum(m[x] for a in T for x in a):continue
        for k in (1,2,4,8):
            if any(len(a)%k for a in T):continue
            for rest in product(range(k),repeat=len(T)-1):
                groups=[[] for _ in range(k)]
                for a,s in zip(T,(0,)+rest):
                    for j,x in enumerate(a):groups[(s+j)%k].append(x)
                if all(sum(m[x] for x in g)==0 for g in groups):choices.append((mask,groups))
    def solve(mask):
        if not mask:yield [];return
        for u,G in choices:
            if u&mask==u and u&(mask&-mask):
                for H0 in solve(mask^u):yield G+H0
    def norm(L):return tuple(L.index(v) for v in L)
    got=set()
    for g in solve((1<<len(cycles))-1):
        got.add(norm([next(i for i,c in enumerate(g) if x in c) for x in range(64)]))
    R=json.loads(get('descent.json'))['records']
    assert len(got)==len(R)==18 and got=={norm(r['labels']) for r in R}
    assert [Q(x) for x in range(64)]==R[16]['labels']
    assert all(Q(x)==Q(d[x]) for x in range(64))
    return R
# A tight graph turn with incoming tag t. The extra displacement
# is paired against the local quotient by the four-bit dual index y.
back=[lin(D,sum(dot(v,y)<<i for i,v in enumerate(F))) for y in range(16)]
extra=[f[N.index(r)] for r in back]
def transition(x,z,g,i):
    y=z>>(4*i)&15
    return d[x]^back[y],z^lin(g[4*i:4*i+4],f[x]^extra[y])
def test(G,L,cut=None,witness=False):
    n=len(G)//4
    frontier={(x,0):[] for x in range(64)}
    seen=set();depth=0
    while frontier and (cut is None or depth<cut):
        depth+=1;seen.update(frontier);nxt={}
        for (x,z),path in frontier.items():
            for i in range(n):
                u,h=transition(x,z,G,i)
                if L[u]!=L[d[x]]:
                    if witness:return path+[[x,z,i,u,h]]
                    return depth
                if (u,h) not in seen:nxt[u,h]=path+[[x,z,i,u,h]] if witness else []
        frontier=nxt
    return -len(seen)
def direct(G,L):
    I=sections(G)
    assert gram(I)==G
    A=[tab([walk(lift(v),x) for x in base(6+rank(G))]) for v in I]
    seen=set();todo=list(range(64))
    while todo:
        x=todo.pop()
        if x in seen:continue
        seen.add(x)
        for t in A:
            y=t[x]
            assert t[y]==x and L[y%64]==L[d[x%64]]
            todo.append(y)
    return len(seen)
def census(R):
    QL=R[16]['labels']
    freq=Counter();trials=Counter();surv=[];U=[]
    short=[0]*18;long=[0]*18
    for c in product(range(16),repeat=4):
        unit=c[1]==c[2]
        T=tab(c);T0=tab(transpose(c))
        def second(x):return d[d[x]]^back[T[f[x]]],d[d[x]]^back[T0[f[x]]]
        if unit:
            G=stack(2,[c]);k=rank(G);freq[k]+=1
            pairs=[second(x) for x in range(64)]
            p=[i for i,r in enumerate(R[:-1]) if all(r['labels'][a]==r['labels'][b]==r['labels'][d[d[x]]] for x,(a,b) in enumerate(pairs))]
            for i in p:short[i]+=1
            q=[i for i in p if test(G,R[i]['labels'],3)<0]
            for i in q:long[i]+=1
            trials[k,len(p),len(q)]+=1
            assert not q or q==[16]
        if not all(QL[a]==QL[b]==QL[x] for x in range(64) for a,b in [second(x)]):continue
        G=stack(2,[c])
        if test(G,QL,3)>0:continue
        assert test(G,QL)<0
        surv.append(c)
        if unit:
            assert rank(G)==6
            U.append(c)
    assert len(U)==4 and len(surv)==8
    assert sum(v for (k,p,q),v in trials.items() if p)==48 and sum(long)==4
    good=[];fail=None
    for a,b,c in product(U,surv,surv):
        G=stack(3,[a,b,c])
        z=test(G,QL,3)
        ok=(list(b)==H and c==tuple(transpose(a))) or (list(c)==H and b==a)
        assert (z<0)==ok
        if ok:good.append([a,b,c])
        elif a==b==c==U[0]:
            fail=test(G,QL,3,True)
            assert len(fail)==3
    assert len(good)==8
    allpair=[stack(2,[u]) for u in U]
    reach=[direct(G,QL) for G in allpair]
    assert all(-test(G,QL)==j for G,j in zip(allpair,reach))
    badG=stack(3,[U[0]]*3);I=sections(badG)
    assert gram(I)==badG
    path=[fail[0][0]]
    for x,z,i,y,h in fail:
        path.append(walk(lift(I[i]),path[-1]))
        assert path[-1]&63==y
    assert Q(path[0])!=Q(path[-1]&63)
    return dict(unit=U,allPairs=surv,ranks=freq,accepted=good,bySize=[[*k,v] for k,v in sorted(trials.items())],two=short,three=long,
         witness=fail,path=path,bad=I,reach=reach,good=sections(allpair[0]))
def main():
    X=packet()
    R=records(X)
    for x in range(64):
        assert lin(J,d[x])==x
        for y in range(16):
            z=walk(five,x+(y<<6));h=ej(y)
            assert z==(d[x]^back[h])+64*(y^f[x]^extra[h]) and walk(five,z)==x+(y<<6)
    A=census(R)
    A.update(counts=[X.count(x) for x in range(64)],labels=R,phaseParity=[sum(1 for x in X if Q(x)==k and dot(x,51)==s) for k,s in product(range(2),repeat=2)])
    A['origin']=[origin(n,S) for n,S in [(6,[7,39]),(8,[7,39]),(8,[1,17]),(8,[3,19]),(8,[7,39,3,35])]]
    assert [t['visible'] for t in A['origin']]==[True,True,False,True,True]
    print(json.dumps(A,indent=1))
if __name__=='__main__':main()
