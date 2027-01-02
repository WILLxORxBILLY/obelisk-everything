import sys, itertools, collections, numpy as np
rng=np.random.default_rng(2782)
W=[(1,0),(1,1),(0,1),(-1,0),(-1,-1),(0,-1)]; sg=lambda i,j:{1:1,5:1,2:-1,4:-1}.get((i-j)%6,0)
T=[[{1:(j+2)%6,2:(j+1)%6,5:(j+4)%6,4:(j+5)%6}.get((i-j)%6,i) for i in range(6)] for j in range(3)]
def half(st,j,par):
    c=1 if j==2 else 0; at=collections.defaultdict(list)
    for x,y,i in st: k=(x,y); b=k if (k[c]-par)%2==0 else (x-W[j][0],y-W[j][1]); at[b].append((x,y,i))
    return {(x,y,T[j][i]) if sum(sg(z[2],j) for z in g)==0 else (x,y,i) for g in at.values() for x,y,i in g}
row=lambda st,j,F:half(half(st,j,F[j]),j,1-F[j])
go=lambda st:{(x+W[i][0],y+W[i][1],i) for x,y,i in st}
def beat(st,o,F,going=True):
    for j in o: st=row(st,j,F)
    return go(st) if going else st
cells=[(x,y,i) for x in range(5) for y in range(5) for i in range(6)]
crowds=[{cells[k] for k in rng.choice(len(cells),30,replace=False)} for _ in range(12)]
O=list(itertools.permutations(range(3))); H=list(itertools.product((0,1),repeat=3)); laws=[(o,F) for o in O for F in H]
# a. orders of one round, the second begun after the first row of the first
for going in (False,True):
    same=[0,0]
    for F in H:
        for s in crowds:
            a=s; b=row(s,0,F); ok=True
            for t in range(6): a=beat(a,(0,1,2),F,going); b=beat(b,(1,2,0),F,going); ok&=(row(a,0,F)==b)
            same[0]+=ok; same[1]+=1
    print('going' if going else 'no going','order 1 2 0 begun after the first row of 0 1 2: the same run',same)
# b. alike by turning, mirroring, moving the net
def lin(k,m):
    w=[W[(k-i)%6 if m else (k+i)%6] for i in range(6)]; ex,ey=w[0],w[2]
    return lambda st,t:{(x*ex[0]+y*ey[0]+t[0],x*ex[1]+y*ey[1]+t[1],(k-i)%6 if m else (k+i)%6) for x,y,i in st}
sig={}
for l in laws: sig[l]=tuple(frozenset(beat(s,*l)) for s in crowds)
print('different laws of 48:',len(set(sig.values())))
def joined(mir):
    up={l:l for l in laws}
    def f(a):
        while up[a]!=a:a=up[a]
        return a
    miss=0
    for m in mir:
        for k in range(6):
            g=lin(k,m)
            for t in itertools.product((0,1),repeat=2):
                inv=[c for c in crowds]
                for l in laws:
                    # law l' with g beat_l = beat_l' g
                    z=[(g(s,t),frozenset(g(beat(s,*l),t))) for s in crowds[:4]]
                    hit=[q for q in laws if all(beat(a,*q)==b for a,b in z)]
                    if len(hit)!=1: miss+=1
                    else: up[f(l)]=f(hit[0])
    c=collections.defaultdict(list)
    for l in laws:c[f(l)].append(l)
    return miss,[(len(v),sorted({''.join(map(str,o)) for o,F in v})) for v in c.values()]
print('turned and moved:',joined((0,))); print('mirrored too:',joined((0,1)))
# c. kinds of tie orders
def kinds(n,E):
    seen={}; 
    def loopless(a):
        left=set(range(n))
        while left:
            s=[i for i in left if all((a[k]==0)==(e[0]==i) for k,e in enumerate(E) if i in e and e[0] in left and e[1] in left)]
            if not s:return False
            left-=set(s)
        return True
    A=[a for a in itertools.product((0,1),repeat=len(E)) if loopless(a)]; up={a:a for a in A}
    def f(a):
        while up[a]!=a:a=up[a]
        return a
    for a in A:
        for i in range(n):
            t=[k for k,e in enumerate(E) if i in e]
            if t and all((a[k]==0)==(E[k][0]==i) for k in t): b=tuple(1-v if k in t else v for k,v in enumerate(a)); up[f(a)]=f(b)
    return len(A),len({f(a) for a in A})
ring=lambda n:[(i,(i+1)%n) for i in range(n)]
print('row of 5',kinds(5,[(i,i+1) for i in range(4)]),'rings 3..7',[kinds(n,ring(n)) for n in range(3,8)],'three, four, seven that all touch',[kinds(n,list(itertools.combinations(range(n),2))) for n in (3,4)])
# d. strings of every kind
ok=bad=0; per=collections.Counter()
for _ in range(400):
    n=int(rng.integers(3,11)); R=int(rng.integers(1,n))
    while True:
        d=rng.integers(0,6,n)
        if sum(W[i][0] for i in d)==0==sum(W[i][1] for i in d):break
    typ=np.zeros(n,int); typ[rng.choice(n,R,replace=False)]=1   # 1: the bead at the far end goes first
    p=[(0,0)]
    for i in d[:-1]:p.append((p[-1][0]+W[i][0],p[-1][1]+W[i][1]))
    first=lambda i,j:(typ[i]==0) if j==(i+1)%n else (typ[j]==1)
    P=p[:]; k=[0]*n; arrow=list(typ)
    S=(sum(W[d[i]][0] for i in range(n) if typ[i]==0),sum(W[d[i]][1] for i in range(n) if typ[i]==0))
    links0=[(P[(i+1)%n][0]-P[i][0],P[(i+1)%n][1]-P[i][1],arrow[i]) for i in range(n)]
    for _ in range(R*(n-R)):
        rd=[i for i in range(n) if arrow[i-1]==1 and arrow[i]==0]; i=rd[int(rng.integers(len(rd)))]
        a,b,c=P[i-1],P[(i+1)%n],P[i]; P[i]=(a[0]+b[0]-c[0],a[1]+b[1]-c[1]); arrow[i-1]=0; arrow[i]=1; k[i]+=1
    L=[(P[(i+1)%n][0]-P[i][0],P[(i+1)%n][1]-P[i][1],arrow[i]) for i in range(n)]
    same=any(L==links0[s:]+links0[:s] and all((P[i][0]-p[(i+s)%n][0],P[i][1]-p[(i+s)%n][1])==S for i in range(n)) for s in range(n))
    ok+=same; bad+=not same
print('strings: the same again, moved by S, after R L acts',ok,'not',bad)
