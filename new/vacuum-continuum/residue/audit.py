"""Exact unsigned circuit checks, cyclic clocks and adversarial paths."""
from pathlib import Path
import json,sys
from itertools import combinations
from collections import Counter
assert __debug__
G=json.loads(Path('data/graph.json').read_text())
data=json.loads(Path('data/pulse.json').read_text())
cols=data['pins']
labels=data['labels']
def parity(x):return x.bit_count()&1
def F(x,arr=cols):
    r=0
    for i,v in enumerate(arr):
        if x>>i&1:r^=v
    return r
def shape(x):return x&(x>>1)&85
def code(x):return sum(((x>>(2*i))&3==3)<<i for i in range(4))
def Q(x):return x.bit_count()%4 in [1,2]
def D(x,h):return parity((F(x)>>1)&F(h)&85)
assert all(Q(x)==parity(shape(F(x))) for x in range(256))
assert [[D(x,1<<i) for i in range(8)] for x in range(256)]==data['D']
assert labels==[code(F(3<<i))&7 for i in range(7)] and len(set(labels))==7
# A free permutation of frame inputs preserves Q, but can lose separation.
for i,j in combinations(range(8),2):
    bad=cols[:]
    bad[i],bad[j]=bad[j],bad[i]
    lost=[code(F(3<<t,bad))&7 for t in range(7)]
    if len(set(lost))<7:break
print('alternative optimum',bad,'edge labels',lost)
assert len(set(lost))<7 and all(Q(x)==parity(shape(F(x,bad))) for x in range(256))
# All 256 ways to weight the first and second changes.
def basis(xs,first=False):
    piv={}
    dep=0
    for i,x in enumerate(xs):
        mask=1<<i
        while x:
            p=x.bit_length()
            if p not in piv:
                piv[p]=x,mask
                break
            y,a=piv[p];x^=y;mask^=a
        if not x and not dep:dep=mask
    return len(piv),dep
ranks=Counter()
def read(x,h,u,v):
    a,b=F(x),F(x^h)
    m=b&85|a&170
    return parity((code(a)^code(m))&u)^parity((code(m)^code(b))&v)
for a in range(256):
    u,v=a&15,a>>4
    rows=[]
    for i in range(8):
        x=1<<i
        rows.append(sum((read(x,1<<j,u,v)^read(0,x,u,v)^read(0,1<<j,u,v)^read(1<<j,x,u,v))<<j for j in range(8)))
    r=basis(rows)[0]
    assert r==2*(u^v).bit_count()
    ranks[r]+=1
print('exchange rank distribution',sorted(ranks.items()))
# Substitution maps from actual native pulse table, tested on every outgoing arc.
def app(state,i):
    x,p=state
    return x^(1<<i),p^data['D'][x][i]
def run(w,state=(0,0)):
    for i in w:state=app(state,i)
    return state
def section(x,p):
    w=[i for i in range(8) if x>>i&1]
    return w+[0,0]*(run(w)[1]^p)
states={(x,p):section(x,p) for x in range(256) for p in range(2)}
def sub(w,j):return [k for i in w for k in ([j] if i==j else [i,j])]
for j in range(8):
    S={s:run(sub(w,j)) for s,w in states.items()}
    assert set(S.values())==set(states)
    for s in S:
        x,p=s
        assert S[S[s]]==(x,p^parity(x&~(1<<j)))
        for i in range(8):assert S[app(s,i)]==run(sub([i],j),S[s])
print('right-spelling conjugacy checks',8*512*8)
# Check baseline on all reachable states for 18 hits, keeping the two parity sheets.
z={(85,0):1}
for t in range(18):
    y=Counter()
    for (x,p),n in z.items():
        for v in G[x]:y[v,p^D(x,v^x)]+=n
    z=y
assert z[85,1]==207251920759 and not z[85,0]
print('returns by first-pin parity',z[85,0],z[85,1])
def lab(x,y):return labels[(x^y).bit_length()-2]
def find(ds):
    m=len(ds)
    tip=(85,85)
    levels=[{tip:None}]
    # Restrict pairs by distance from root using the real adjacency.
    dist={85:0}
    for j in range(m):
        for x in list(dist):
            for y in G[x]:dist.setdefault(y,j+1)
    for t,a in enumerate(ds):
        new={}
        for x,y in levels[-1]:
            for u in G[x]:
                if dist[u]>m-1-t:continue
                for v in G[y]:
                    if dist[v]<=m-1-t and lab(x,u)^lab(y,v)==a:
                        new.setdefault((u,v),(x,y))
        levels.append(new)
    path=[tip]
    for level in levels[:0:-1]:path.append(level[path[-1]])
    x,y=map(list,zip(*path[::-1]))
    assert x!=y
    return x,y
def seq(P,T):
    s=[0]*P
    for j in range(3):s[(T*j)%P]|=1<<j
    return s
def colsOf(s,T):
    P=len(s)
    return [sum((((s[(t+r)%P]^s[(t+1+r)%P])>>j)&1)<<r for r in range(P)) for t in range(T) for j in range(3)]
def maskToSteps(mask,T):
    age=[0]*(T+1)
    for t in range(T):
        h=mask>>(3*t)&7
        age[t]^=h;age[t+1]^=h
    return age[::-1]
def schedule(w,s):
    a=list(map(F,w))
    out=[]
    for r in range(len(s)):
        v=0
        for t,(x,y) in enumerate(zip(a,a[1:])):
            mask=s[(len(a)-2-t+r)%len(s)]
            for j in range(4):
                old=(y if mask>>j&1 else x)>>(2*j+1)&1
                v^=((x^y)>>(2*j)&1)&old
        out.append(v)
    return out
def make(P):
    s=seq(P,17)
    cs=colsOf(s,17)
    rank,mask=basis(cs)
    if P==52:
        assert rank==51 and not mask
        # Withhold the last two phases, leaving only 50.
        _,mask=basis([x&((1<<50)-1) for x in cs])
    assert mask
    ds=maskToSteps(mask,17)
    x,y=find(ds)
    u,v=schedule(x,s),schedule(y,s)
    assert [k for k in range(P) if u[k]!=v[k]]==([50,51] if P==52 else [])
    return dict(P=P,s=s,rank=rank,a=x,b=y,u=u,v=v,d=ds)
table=[make(P) for P in range(1,53)]
print('period P, rank, first and last distinct phases',[(w['P'],w['rank'],[i for i,(x,y) in enumerate(zip(w['u'],w['v'])) if x!=y]) for w in table[-3:]])
for m in range(2,102,2):
    assert basis(colsOf(seq(3*m-2,m-1),m-1))[0]==3*(m-1)
    s=[0]*(17*m)
    k=0
    while (1<<k)<len(s):
        s[1<<k]=1<<(k%3)
        k+=1
    assert basis([x&((1<<(16*m))-1) for x in colsOf(s,m-1)])[0]==3*(m-1)
print('periodic and sparse ranks through 100 hits passed')
Path(sys.argv[1]).write_text(json.dumps(dict(pins=cols,labels=labels,ranks=sorted(ranks.items()),table=table),separators=(',',':'))+'\n')
# Independent integer counts and a floating check of the spectral estimates.
import math
rho=2*sum(math.cos(i*math.pi/9) for i in range(1,5))
eta=rho-4*math.cos(4*math.pi/9)
d={85:1}
for t in range(1,101):
    counts=Counter()
    for x,n in d.items():
        for y in G[x]:counts[y]+=n
    d=counts
    if t%2==0:
        assert rho**t/8*(1-1e-12)<=d[85]<=(rho**t+7*eta**t)/8*(1+1e-12)
        if t==18:assert d[85]==207251920759
print('spectral checks through 100 hits, asymptotic excess %.10f bits/hit'%(3-math.log2(rho)))
