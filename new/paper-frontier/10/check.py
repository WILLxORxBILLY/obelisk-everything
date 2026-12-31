"""All checks use finite arithmetic. The T-join oracle uses exponential subset DP for independence."""
import sys, json, random
from pathlib import Path
from functools import cache
from itertools import combinations,product,permutations
from collections import Counter
from fractions import Fraction
sys.path.insert(0,str(Path.cwd()))
from switch import *
def encode(v):
    return sum((m&v==m)<<m for m in range(1,64) if m.bit_count()<=3)
def allframes(pool,prev=()):
    if len(prev)==6:yield list(prev);return
    for v in pool:
        if dot(v,v) and all(v>u and not dot(u,v) for u in prev):
            yield from allframes(pool,prev+(v,))
def audit():
    K=sorted(closure(ten))
    assert len(K)==36 and all(sorted(closure(f))==K for f in bases)
    assert len(set(bv))==64 and B==[bv[e] for e in E]
    pivot={};null=[]
    for v in K:
        a,b=encode(v),1<<v
        while a and a.bit_length() in pivot:
            x,y=pivot[a.bit_length()];a^=x;b^=y
        if not a:null.append(b)
        else:pivot[a.bit_length()]=(a,b)
    assert null==[sum(1<<v for v in K)]
    frames=list(allframes(range(1,64)))
    lawful=[f for f in frames if sorted(closure(f))==K]
    assert len(frames)==32 and len(lawful)==4
    extensions=[[f for f in frames if all(mu(f,x,y)==mu(ten,x,y) for y in E)] for x in E]
    assert all(len(group)==1 for group in extensions)
    assert [group[0] in lawful for group in extensions]==[False,False,True,True,True,False]
    assert add(map(encode,ten))==add(map(encode,eight))
    assert sorted(set(eight)-set(K))==[28,31,61,62]
    table=[]
    native=json.loads(Path('native.json').read_text())['payload']['result']['values']
    for i,f in enumerate(bases+[ten,eight]):
        assert all(mu(f,x,x)==mu(f,x,63)==x for x in range(64))
        for x,y in product(range(64),repeat=2):
            assert mu(f,x,y)==echo(f,x,y)
            assert mu(f,x,y)==add(turn(turn(v,inv[x])^inv[x],inv[y])^inv[y] for v in f)
        z=mu(f,5,8);u=mu(f,5,z)
        sel=[dot(mu(f,1,2),x) for x in (4,8,16)]
        if i<4:
            assert [native[s][i] for s in ['s4','s8','s16','before','twoTurn','after','broken','aggregate']]==sel+[dot(z,2),dot(z,2),dot(u,2),dot(u^z,2),1]
        table.append(dict(f=f,slots=sel,first=z,again=u))
    assert table[3]['first']==34 and table[3]['again']==0
    # Enumerate the entire unit-calibrated affine space independently.
    T=list(combinations(range(5),3))
    def code(f):return sum(dot(mu(f,1<<i,1<<j),1<<k)<<l for l,(i,j,k) in enumerate(T))
    yes={code(f) for f in frames}
    assert [code(f) for f in bases+[ten]]==[1,2,4,7]
    expected={}
    for I in combinations(range(6),3):
        a=sum(1<<i for i in I)
        f=[e for e in E if not e&a]+[a,63^a]+[63^e for e in E if e&a]
        expected[code(f)]=(a,[(i,j) for i,j in combinations(range(6),2) if (i in I)!=(j in I)])
        for x in range(64):
            h=x&a;g=x&(63^a)
            h^=dot(x,a)*a;g^=dot(x,63^a)*(63^a)
            for y in E:
                assert mu(f,x,y)^mu(f,x,mu(f,x,y))==dot(y,h)*g^dot(y,g)*h
    assert len(expected)==20
    good=[];bad={}
    for d in range(1024):
        arr=[[x if x==y else 0 for y in E] for x in E]
        for l,t in enumerate(T):
            if d>>l&1:
                for i,j,k in permutations((*t,5),3):arr[i][j]^=1<<k
        if not all(lin(row,y)==y for row in arr for y in row):continue
        def passed(i,j):
            c=[x^y for x,y in zip(arr[i],arr[j])]
            return all(lin(c,y)==y for y in c)
        miss=[(i,j) for i,j in combinations(range(6),2) if not passed(i,j)]
        if miss:bad[d]=miss
        else:good.append(d)
    assert set(good)==yes and bad=={d:v for d,(_,v) in expected.items()}
    counts=[sum(all(set(panel)&set(m) for m in bad.values()) for panel in combinations(combinations(range(6),2),r)) for r in range(4)]
    assert counts==[0,0,0,255]
    return dict(charged=K,momentRank=len(pivot),lawful=lawful,singleSlices=extensions,models=table,
                panels=counts,frameCodes=sorted(yes),badColors={d:a for d,(a,m) in sorted(expected.items())})

def flower(r):
    n=3*r+1
    return n,[(0,a) for a in (1,r+1,2*r+1)]+[(a+j,a+(j+1)%r) for a in (1,r+1,2*r+1) for j in range(r)]
def meet(n,edges,tax,penalty):
    # Double the price, then subtract the unavoidable base cost.
    N=n+len(edges)+1;inf=10**8
    d=[[0 if i==j else inf for j in range(N)] for i in range(N)]
    for j,(x,y) in enumerate(edges):
        for v in (x,y):d[v][n+j]=d[n+j][v]=tax[v]
        d[-1][n+j]=d[n+j][-1]=2*penalty[j]
    for k in range(N):
        for i in range(N):
            for j in range(N):d[i][j]=min(d[i][j],d[i][k]+d[k][j])
    @cache
    def pair(t):
        if not t:return 0
        return min(d[t[0]][t[i]]+pair(t[1:i]+t[i+1:]) for i in range(1,len(t)))
    c=pair(tuple(range(n))+((N-1,) if n%2 else ()))-sum(tax)
    assert c%2==0
    return c//2
def options(n,edges):
    menu=[[1<<j for j,e in enumerate(edges) if i in e] for i in range(n)]
    assert all(1<=len(s)<=3 for s in menu)
    for s in menu:
        if len(s)==3:s.append(sum(s))
    for z in product(*menu):
        w=add(z)
        yield [i for i,a in enumerate(z) if a.bit_count()==3], [j for j in range(len(edges)) if w>>j&1]
def audit_graph():
    rng=random.Random(1001)
    tests=0
    graphs=[]
    for n in range(2,6):
        ed=list(combinations(range(n),2))
        for w in range(1,1<<len(ed)):
            edges=[e for i,e in enumerate(ed) if w>>i&1]
            if all(1<=sum(i in e for e in edges)<=3 for i in range(n)):graphs.append((n,edges))
    graphs+=[flower(3),(6,[(i,j) for i in range(3) for j in range(3,6)])]
    hist={}
    for n,edges in graphs:
        choices=list(options(n,edges))
        if n>=6:
            h=Counter((len(a),len(b)) for a,b in choices)
            hist[n]=[[i,j,c] for (i,j),c in sorted(h.items())]
            if n!=6:assert h[1,0]==1 and h[0,0]==0 and min(j for i,j in h if i==0)==2
            else:assert h[0,0]==6
        for _ in range(3):
            t=[rng.randrange(12) for _ in range(n)]
            c=[rng.randrange(12) for e in edges]
            assert meet(n,edges,t,c)==min(sum(t[i] for i in a)+sum(c[j] for j in b) for a,b in choices)
            tests+=1
    return dict(tests=tests,hist=hist)
def law(r):
    # Three histories with uniform weights. The two inactive modes on each petal are opposite.
    n,edges=flower(r)
    opts=[]
    for h in range(3):
        sel=[1+h*r]
        for i in range(3):
            base=1+i*r
            for j in range(r):
                if i==h:
                    target=0 if not j else base+j+(1 if j%2 else -1)
                else:
                    sign=(1 if (h-i)%3==1 else -1)*(-1)**j
                    target=base+(j+sign)%r
                sel.append(target)
        assert sum((sel[x]==y)^(sel[y]==x) for x,y in edges)==2
        opts.append(sel)
    for x,y in edges:
        assert sum(s[x]==y for s in opts)==sum(s[y]==x for s in opts)>0
    return opts
if __name__=='__main__':
    print(json.dumps(dict(block=audit(),graph=audit_graph(),couplings={i:law(i) for i in (3,5,7,9)}),indent=1))
