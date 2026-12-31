"""When is "it has happened" a fact, and can a part stop alone? (CHAIN step 274). Agent-written, Dec 31, 2026.
1. Can one look at a crowd tell the order of the rows (step 262)? Rings of 6 by 6, all seats taken by chance 1/2, after 10 beats of the law of step 258 in one order, in another, and with no law at all: how often each of the 12 forms of the body at rest is there, for each crowd. 2. Two looks: the body with nothing else about, at one beat and at the next, in each order. 3. Laws that can be undone on 12 states, drawn by chance, and starts drawn by chance: up to how many acts can any reading tell, and is (acts + 1) x starts ever more than 12? 4. Parts on a net that wait for their neighbours (step 238), one part at a time by chance; one part stops after 5 acts: how many acts do parts d steps away do in the end? The same without waiting. 5. The rule that each thing meets the less deep before the deeper (from the Lincoln session), start x and y: [a, b] is made if a and b are other by odd and even; a may act with b when a has met all that is less deep than b and other to a, and b likewise. One act is left out for good: after how many acts can nothing more be done? The depth cut at 2, 3 and 4. 6. The model of the Turok session (Common_1_Source.obl): start (1,0), two turns, in each nothing or one of (0,1), (1,0), (1,1): how many ways to choose, how many records of what moved, with and without the turn noted?"""
import random
import numpy as np, itertools, collections
W=[(1,0),(1,1),(0,1),(-1,0),(-1,-1),(0,-1)]; sq=lambda a,b:a*a-a*b+b*b
sg=lambda i,j:{1:1,5:1,2:-1,4:-1}.get((i-j)%6,0)            # way i along link j: +1, -1, or silent
T=[[{1:(j+2)%6,2:(j+1)%6,5:(j+4)%6,4:(j+5)%6}.get((i-j)%6,i) for i in range(6)] for j in range(3)]
for j in range(3):                                            # the turn by w=W[j]: a goes to a - (a.w) w
    for i in range(6): assert W[T[j][i]]==(W[i][0]-sg(i,j)*W[j][0],W[i][1]-sg(i,j)*W[j][1])
def links(st,order=(0,1,2)):
    for j in order:
        for par in (0,1):
            c=1 if j==2 else 0; at=collections.defaultdict(list)
            for (x,y,i) in st:
                k=(x,y); b=k if (k[c]-par)%2==0 else (x-W[j][0],y-W[j][1]); at[b].append((x,y,i))
            st={(x,y,T[j][i]) if sum(sg(z[2],j) for z in g)==0 else (x,y,i) for g in at.values() for x,y,i in g}
    return st
go=lambda st:{(x+W[i][0],y+W[i][1],i) for x,y,i in st}
width=lambda st:max(sq(a[0]-b[0],a[1]-b[1]) for a in st for b in st)**.5
ORD=list(itertools.permutations((0,1,2)))
s0={(0,0,0),(0,0,1),(0,-1,5),(-1,-1,3),(-1,-1,4),(-1,0,2)}
L=6
def ring(st,o):
    for j in o:
        for par in (0,1):
            c=1 if j==2 else 0; at=collections.defaultdict(list)
            for (x,y,i) in st: g=(x,y) if (x,y)[c]%2==par else ((x-W[j][0])%L,(y-W[j][1])%L); at[g].append((x,y,i))
            st={(x,y,T[j][i]) if sum(sg(z[2],j) for z in g)==0 else (x,y,i) for g in at.values() for x,y,i in g}
    return {((x+W[i][0])%L,(y+W[i][1])%L,i) for x,y,i in st}
rot=lambda s:{(x-y,x,(i+1)%6) for x,y,i in s}; mir=lambda s:{(y,x,(2-i)%6) for x,y,i in s}
forms=[]
for m in (0,1):
    z=mir(s0) if m else s0
    for r in range(6): forms.append(z); z=rot(z)
placed=[[frozenset(((x+a)%L,(y+b)%L,i) for x,y,i in f) for a in range(L) for b in range(L)] for f in forms]
def seen(st): return [sum(p<=st for p in P) for P in placed]
rng=np.random.default_rng(274); N=1000; seats=[(x,y,i) for x in range(L) for y in range(L) for i in range(6)]
for o in (None,ORD[0],ORD[1]):
    one=np.zeros(12)
    for run in range(N):
        st={z for z in seats if rng.random()<.5}
        for t in range(10):
            if o: st=ring(st,o)
        one+=seen(st)
    print('1. %s: each of the 12 forms, times there for each crowd: %s (by chance %.3f)'%('order of the rows '+str(o) if o else 'no law at all',np.round(one/N,2).tolist(),36/64))
for o in ORD: print('2. order',o,': forms that are the same at the next beat, nothing else about:',[k for k,f in enumerate(forms) if go(links(f,o))==f])
best=collections.Counter(); more=0; M=12
for run in range(20000):
    p=rng.permutation(M); a=int(rng.integers(1,5)); A=set(rng.choice(M,a,replace=False).tolist()); used=set(A); B=set(A); n=0
    while True:
        B={int(p[s]) for s in B}
        if B&used: break
        used|=B; n+=1
    more+=(n+1)*a>M; best[a]=max(best[a],n)
print('3. 20,000 laws on 12 states: most acts a reading can tell, by how many starts:',dict(sorted(best.items())),'; (acts + 1) x starts more than 12:',more)
V=[(x,y) for x in range(12) for y in range(12)]; near={v:[((v[0]+w[0])%12,(v[1]+w[1])%12) for w in W] for v in V}; dist={(0,0):0}; todo=[(0,0)]
for v in todo:
    for u in near[v]:
        if u not in dist: dist[u]=dist[v]+1; todo.append(u)
for waits in (True,False):
    n=dict.fromkeys(V,0)
    for t in range(200000):
        v=V[int(rng.integers(144))]
        if v==(0,0) and n[v]>=5: continue
        if not waits or all(n[u]>=n[v] for u in near[v]): n[v]+=1
    by=collections.defaultdict(list)
    for v in V: by[dist[v]].append(n[v])
    print('4. %s: acts done, by steps from the part that stopped after 5: %s'%('with waiting' if waits else 'without waiting',{d:(min(x),max(x)) for d,x in sorted(by.items())}))
oth=lambda a,b:a!=0 and b!=0 and a!=b
def universe(D):
    U=[('x',1,0),('y',2,0)]; ids={('x',):0,('y',):1}; T=[(1,0,None),(2,0,None)]            # meaning, depth, makers
    for d in range(1,D+1):
        new=[(a,b) for a in range(len(T)) for b in range(len(T)) if oth(T[a][0],T[b][0]) and max(T[a][1],T[b][1])==d-1]
        for a,b in new: T.append((T[a][0]^T[b][0],d,(a,b)))
    return T
def deeper(T,out=(),seed=0,free=False):
    """acts by chance under the rule, those in out are never done; ends when nothing may be done (up to the depth of T)"""
    ix={t[2]:i for i,t in enumerate(T) if t[2]}; n=len(T); there={0,1}; met=[set() for _ in T]; rng=random.Random(seed)
    cnt=collections.Counter((t[0],t[1]) for t in T)
    def less(m,d): return sum(c for (k,e),c in cnt.items() if e<d and oth(m,k))
    lessmet=[collections.Counter() for _ in T]; done=0; todo=[(a,b) for a in there for b in there if oth(T[a][0],T[b][0])]; waiting=todo
    top=max(t[1] for t in T)
    while True:
        ready=[]; rest=[]
        for a,b in waiting:
            if (a,b) in out: continue
            da,db=T[a][1],T[b][1]
            ok=free or (sum(lessmet[a][e] for e in range(db))==less(T[a][0],db) and sum(lessmet[b][e] for e in range(da))==less(T[b][0],da))
            (ready if ok else rest).append((a,b))
        if not ready: return done,len(there),len(rest)
        rng.shuffle(ready)
        for a,b in ready[:max(1,len(ready)//2)]:
            done+=1
            if b not in met[a]: met[a].add(b); lessmet[a][T[b][1]]+=1
            c=ix.get((a,b))
            if c is not None and c not in there:
                for z in there:
                    if oth(T[z][0],T[c][0]): rest+= [(z,c),(c,z)]
                there.add(c)
        waiting=rest+ready[max(1,len(ready)//2):]
for name,o in (('[y, x]',(1,0)),('[x, [x, y]]',(0,2)),('[[x, y], x]',(2,0)),('[y, [y, x]]',(1,3))): print('5.',name,'left out: acts done till nothing more can be done, depth cut at 2, 3, 4:',[deeper(universe(D),{o},1)[0] for D in (2,3,4)])
acts={'n':None,'a':(0,1),'b':(1,0),'c':(1,1)}; R=[set(),set()]
for p in acts:
    for q in acts:
        z=(1,0); t=[]
        for i,k in enumerate((p,q)):
            w=acts[k]
            if w and (z[0]*w[1]+z[1]*w[0])%2: z=((z[0]+w[0])%2,(z[1]+w[1])%2); t.append((i,k))
        R[0].add(tuple(t)); R[1].add(tuple(k for i,k in t))
print('6. two turns of the Turok session: ways to choose',len(acts)**2,', records of what moved with the turn noted',len(R[0]),', without it',len(R[1]))
