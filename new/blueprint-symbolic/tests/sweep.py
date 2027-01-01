"""Independent literal placements, actor order perturbations and long paths."""
from pathlib import Path
import sys,random,itertools as it
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'compiler'))
from twins import Twins
from sweep import sweep
def literal(t):
    data={}
    def go(c,h,e,p):
        k=sum(c)
        if not e and k==t.cut:
            if t.stationary(c):go(c,h+(-1,),1,p)
            return
        if c==t.Q:data[h]=p
        for j in range(t.n):
            if c[j]<t.Q[j] and t.guard(c,j):
                d=list(c);d[j]+=1
                flip=sum(c[i]*t.G[i][j] for i in range(j+1,t.n))%2
                go(tuple(d),h+(j,),e,p^flip)
    go((0,)*t.n,(),0,0);return data
def audit(t,extra=()):
    words=literal(t)
    exact={():[0,0]}
    for w,v in words.items():
        exact[()][v]+=1
        for i in range(len(w)):
            for j in range(i+1,len(w)+1):
                exact.setdefault(w[i:j],[0,0])[v]+=1
    for u in extra:exact.setdefault(u,[0,0])
    for u,want in exact.items():
        for counts in (True,False):
            perm=None if max(map(sum,t.G))<=2 and counts else list(range(t.n))[::-1]
            got,_=sweep(t,u,counts,perm)
            assert list(got)==(want if counts else list(map(lambda x:int(x!=0),want))),(t.P,t.Q,t.G,u,want,got)
    return len(exact)
def graph(n,edges):
    v=[[0]*n for j in range(n)]
    for i,j in edges:v[i][j]=v[j][i]=1
    return v
K=Twins([1,0,1,0],[2]*4,graph(4,it.combinations(range(4),2)),4,(0,[1]*4))
print('Full original fixture including marked positions and controls',audit(K,[(-1,-1),(0,0,0,0)]))
R=random.Random(440)
test=0
for n in range(1,6):
    for _ in range(36):
        p=R.choices([0,1],k=n)
        q=R.choices(range(3),k=n)
        if sum(q)>6:q[0]=0
        G=graph(n,[e for e in it.combinations(range(n),2) if R.random()<0.4])
        k=R.choice([None]+list(range(sum(q)+1)))
        M=Twins(p,q,G,k,(R.randrange(2),R.choices([0,1],k=n)))
        test+=audit(M,[tuple(R.choices(range(-1,n),k=3)) for _ in range(6)])
print('Mixed sparse and dense queries, exact signed placements and both support bits',test)
for n in (4,8,12,16,24):
    t=Twins([1]*n,[2]*n,graph(n,[(j,j+1) for j in range(n-1)]),n)
    v,d=sweep(t,(-1,0,0),False)
    assert any(v)
    print('Path',n,'support',v,d)
for n in (4,6,8,10):
    t=Twins([1]*n,[2]*n,graph(n,[(i,(i+1)%n) for i in range(n)]),n)
    v,d=sweep(t,(-1,0,0))
    assert any(v)
    print('Cycle',n,'signed counts',v,d)
