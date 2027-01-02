"""Single-bit aperture protocol. Each call to process() yields after each external read.
Only the caller's own resident can be changed. No location, time or expected move is fed in.
"""
import os,sys,itertools,functools,json,random,collections
from pathlib import Path
os.chdir(Path(__file__).resolve().parent)
sys.path.insert(0,os.getcwd())
import compiler
G=[22,41,73,134,97,146,148,104]
U=[230,217,185,118,110,157,155,103]
def charge(x,g=G):return sum(1+(x&g[i]&((1<<i)-1)).bit_count()for i in range(8)if x>>i&1)%2
def pair(x,y,g=G):return sum((y&g[i]).bit_count()for i in range(8)if x>>i&1)%2
O=[x for x in range(256) if charge(x)]
BM={x:{y:pair(x,y) for y in O}for x in O}
def B(x,y):return BM[x][y]
def turn(a,x):return x^(a*B(a,x))
H=[71,139,177,160]
D=[252,68,187,128,199,229,162,3]
I=[64,81,218,140,203,22,157,224]
labels=[64,81,218,140,203,22,157,224,140,157,22,81,224,203,64,218,157,140,22,64,224,218,81,203,157,64,203,81,22,218,140,224]
groups=[H,D,I]
tags=H+D+I
def f(x,b):
    t,off=('H',0) if b<4 else ('D',4)if b<6 else ('P',6)
    a,y=compiler.logic(t,b-off,x)
    return y,off+a
def role(v):return 1-B(71,v)+2*B(221,v) # H=1, D=0, I=2
types=[D,H,I]
pins=[(230,229,196),(197,238),(197,228,226)]
def payload(v):return tuple(B(a,v)for a in pins[role(v)])
code={(role(v),payload(v)):v for v in tags}
rows=[]
for x,b in itertools.product(range(4),range(8)):
    y,c=f(x,b);i=labels[8*x+b]
    rows.append([(H[x],D[b]),(H[x],i),(D[c],i),(D[c],H[y])])
maps=[{},{}]
for rev in range(2):
    for row in rows:
        R=row[::-1] if rev else row
        for j,(p,t)in enumerate(zip(R,R[1:])):
            a=1-j%2
            assert p[1-a]==t[1-a]
            k=p[a],p[1-a]
            delta=p[a]^t[a]
            assert B(delta,p[a]) and turn(delta,p[a])==t[a]
            assert k not in maps[rev]
            maps[rev][k]=delta
# Observation trees for the accepted neighbour. The site knows its own tag.
# Unused codes are excluded by preparation. Minimise worst depth then total path length.
@functools.cache
def best(nodes):
    if len({a for v,a in nodes})==1:return 0,0,nodes[0][1]
    opts=[]
    for t in O:
        L=tuple(z for z in nodes if not B(t,z[0]))
        if not L or L==nodes:continue
        R=tuple(z for z in nodes if B(t,z[0]))
        u,b,l=best(L);w,c,r=best(R)
        opts.append((1+max(u,w),len(nodes)+b+c,(t,l,r)))
    return min(opts,key=lambda z:z[:2])
def trees():
    return [{u:best(tuple(sorted((v,a)for (x,v),a in m.items()if x==u)))for u in tags}for m in maps]
T=trees()
# Forward: D waits for H behind, H for I ahead, I for D behind.
# Reverse: D waits for I ahead, H for D ahead then reads D behind, I for H behind.
check=[[( -1,71,0),(1,221,1),(-1,71,1)],[(1,221,1),(1,221,0),(-1,71,0)]]
def probe(x,p,r):
    u=x[p];k=role(u)
    off,t,bit=check[r][k]
    a=B(t,x[(p+off)%len(x)])
    yield (p,off,t,a)
    if a!=bit:return
    off=-1 if k==1 and r else off
    node=T[r][u][2]
    while isinstance(node,tuple):
        t,l,h=node;a=B(t,x[(p+off)%len(x)])
        yield (p,off,t,a)
        node=h if a else l
    assert x[p]==u and B(node,u)
    x[p]=turn(node,u)
    yield (p,0,node,2)
def option(x,i,r):
    off,t,b=check[r][role(x[i])]
    if B(t,x[(i+off)%len(x)])!=b:return None
    v=x[(i+(-1 if r and x[i]in H else off))%len(x)]
    return maps[r][x[i],v]
def act(x,r):
    (i,a),=[(i,a)for i in range(len(x))if (a:=option(x,i,r))!=None]
    x[i]=turn(a,x[i]);return i,a
def program(n,gates):
    z=compiler.compile_bits(n,gates)
    return z+[0,0] if len(z)==1 else z
def tape(n,v,gates):
    prog=program(n,gates);m=(n-2)|1
    tail=[v>>(2+j)&1 for j in range(m)]
    ds=[v%4]+[4+w for w in tail[:0:-1]]+[6+w for w in prog[:0:-1]]
    assert len(ds)>=2
    return [H[tail[0]+2*prog[0]]]+[D[b]for b in ds],len(prog),m
def decode(x,m):
    i=next(i for i,v in enumerate(x)if v in H)
    a=H.index(x[i]);ds=list(map(D.index,x[i+1:]+x[:i]))
    return ds[0]+4*(a%2)+sum((c-4)<<(3+j)for j,c in enumerate(ds[1:m][::-1])),[a//2]+[c-6 for c in ds[m:][::-1]]
def execute(n,v,gates,trace=False):
    X,L,m=tape(n,v,gates);initial=X[:];N=len(X);steps=3*L*(N-1)
    pool={i for i in range(N)if option(X,i,0)!=None}
    record=[];tally=0
    def run(r):
        nonlocal tally
        for j in range(steps):
            assert len(pool)==1
            p=pool.pop();u=X[p];a=option(X,p,r)
            if trace and not r:record.append([X[:],p,a])
            events=list(probe(X,p,r));tally+=len(events)-1
            assert events[-1]==(p,0,a,2)and X[p]==u^a
            for i in [(p-1)%N,p,(p+1)%N]:
                if option(X,i,r)!=None:pool.add(i)
    run(0)
    q,prog=decode(X,m)
    assert q==compiler.reference_gate(v,gates)and prog==program(n,gates)
    assert X.index(next(a for a in X if a in H))==(-L)%N
    pool={i for i in range(N)if option(X,i,1)!=None}
    run(1);assert X==initial
    return dict(output=q,program=L,sites=N,forward=steps,queries_both=tally,trace=record)
def adversary(start,r,seed,count):
    # Independent stations, arbitrarily interleaved single-comparison instructions.
    z=random.Random(seed);X=start[:];Y=X[:];runs=[None]*len(X);polls=0;commits=0
    while commits<count:
        i=z.randrange(len(X))
        if runs[i]==None:runs[i]=probe(X,i,r)
        a=next(runs[i],None)
        if a==None:runs[i]=None;continue
        if a[-1]==2:
            assert act(Y,r)==(i,a[2])and X==Y
            commits+=1;runs[i]=None
        else:polls+=1
    return polls
def main():
    assert len(code)==len(set(tags))==20 and len(O)==120
    assert all((B(71,t),B(221,t))==z for A,z in zip(groups,[(0,0),(1,0),(1,1)])for t in A)
    for j in range(4):assert len(set(row[j]for row in rows))==32
    print('32 tiles, four injective cuts, 20 distinct tags. Installed displacement counts',*[len(set(m.values()))for m in maps])
    for r in range(2):
        print('direction',r,'depth histograms D H I',*[dict(collections.Counter(T[r][u][0]for u in g))for g in types])
    # All three-site admissible states and all single-site candidates.
    states=set()
    for r0 in rows:
        for p in r0[:3]:
            for b in D:
                for j in range(3):
                    X=[*p,b];states.add(tuple(X[j:]+X[:j]))
    assert len(states)==2304
    for S in sorted(states):
        for r in (0,1):
            X=list(S);p,a=act(X,r);assert tuple(X)in states
            for i in range(3):
                Z=list(S);ev=list(probe(Z,i,r))
                assert Z==(X if i==p else list(S))and (ev[-1][-1]==2)==(i==p)
            assert act(X,1-r)==(p,a)and X==list(S)
    print('all 2304 states, both directions, 13824 probe histories')
    for g in [[[0,1,2]],[[0,1]],[[0,1,2],[0]]]:
        for v in range(8):y=execute(3,v,g)
        print(g,'all eight inputs and exact reverse',y['sites'],y['forward'])
    print('routed',execute(5,21,[[4,0,1],[2]]))
    X,_,_=tape(3,3,[[0,1,2]])
    print('interleaved reads, 16 x 300 commits',sum(adversary(X,i%2,i,300)for i in range(16)))
    # Duplicate positive permit. Second delayed issue silently cancels the first.
    Y=X[:];p,a=act(Y,0);Y[p]=turn(a,Y[p]);assert Y==X
    print('duplicate issue undoes a commit at',p,'actor',a)
    # A stale positive from a flipped epoch after reversal.
    # An uncoordinated mode change can expose two productive choices.
    Y=X[:];p,a=act(Y,0)
    assert option(X,p,0)and option(X,0,1)
    print('mixed directions offer distinct targets',p,0)
if __name__=='__main__':main()
