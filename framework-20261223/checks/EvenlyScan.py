"""Where the even weight comes from (CHAIN step 278). Agent-written, Dec 31, 2026.
1. The strings of step 270 with waiting in place of a beat: a bead does its next act when neither neighbour has done fewer (and the even one first where they have done as many). 200 orders drawn by chance for each of 20 strings, each bead 12 acts: is the end always that of the two sets by turns? 2. The same if beads do not wait. 3. The crowd of step 258 on small rings, every state of n things: what can acts reach from one another (one link turns; all go one link), there and back? Beside it the kinds of states by what is kept: number, sum of ways, the fourth of step 230; with the turning (by remainders of the ring); with the sum of the places as far as going leaves it. How much of all states lies in the largest reach of its kind? 4. The same for the act at a place of step 230. 5. The model of the Turok session (Common_1_Source.obl): 16 ways to choose two turns, all alike likely: how likely is each record of what happened, and each end? 6. Who goes first at a tie (the count is the Lincoln session's): an arrow on each link, a part acts when all its arrows point away from it, then they turn round. How many orders without a loop, and how many kinds that acts do not carry into one another? 7. The rows of step 262: is the order 1 2 0 the order 0 1 2 begun later? And which laws are one law, turned, mirrored or moved? A law: one of 6 orders of the rows; on each row one of two ways to count its links even and odd (by x, by y or by x + y, what goes by turns along the row), and which of them go first: 384. How a law goes over is worked out link by link, and tried on 1,000 crowds. Does the body at rest care how the halves are set? 8. Strings with any number of links that go the one way round and the other."""
import numpy as np, itertools
W=[(1,0),(1,1),(0,1),(-1,0),(-1,-1),(0,-1)]
rng=np.random.default_rng(278)
def string(m):
    while True:
        d=rng.integers(0,6,2*m); x=sum(W[i][0] for i in d); y=sum(W[i][1] for i in d)
        if x==y==0: break
    q=[(0,0)]
    for i in d[:-1]: q.append((q[-1][0]+W[i][0],q[-1][1]+W[i][1]))
    return q
def act(q,i): n=len(q); a,b,c=q[i-1],q[(i+1)%n],q[i]; q[i]=(a[0]+b[0]-c[0],a[1]+b[1]-c[1])
def run(q,K,waits):
    q=q[:]; n=len(q); k=[0]*n
    while True:
        ready=[i for i in range(n) if k[i]<K and (not waits or all(k[i]<k[j] or (k[i]==k[j] and i%2==0) for j in (i-1,(i+1)%n)))]
        if not ready: return tuple(q)
        i=ready[int(rng.integers(len(ready)))]; act(q,i); k[i]+=1
same=0; other=0; ends=[]
for s in range(20):
    q=string(int(rng.integers(3,8))); b=q[:]
    for t in range(24):
        for i in range(t%2,len(q),2): act(b,i)
    same+=sum(run(q,12,True)==tuple(b) for _ in range(200)); free={run(q,12,False) for _ in range(200)}; ends.append(len(free))
print('1. with waiting: the same end as with the two sets by turns in %d of 4000 runs'%same); print('2. without waiting: ends reached in 200 runs of each of 20 strings:',sorted(ends))
sg=lambda i,j:{1:1,5:1,2:-1,4:-1}.get((i-j)%6,0); T=np.array([[{1:(j+2)%6,2:(j+1)%6,5:(j+4)%6,4:(j+5)%6}.get((i-j)%6,i) for i in range(6)] for j in range(3)]); SG=np.array([[sg(i,j) for i in range(6)] for j in range(3)]); WX=np.array([w[0] for w in W]); WY=np.array([w[1] for w in W])
def reach(L,n,law):
    M=6*L*L; C=np.array([[np.prod([a-k for k in range(b)],dtype=object)//np.prod(range(1,b+1),dtype=object) if a>=b else 0 for b in range(n+1)] for a in range(M+1)],dtype=np.int64); S=np.array(list(itertools.combinations(range(M),n)),np.int64); rk=lambda s:sum(C[np.sort(s,1)[:,i],i+1] for i in range(n)); S=S[np.argsort(rk(S))]; X,Y,Z=S//6//L,S//6%L,S%6; maps=[rk((((X+WX[Z])%L)*L+(Y+WY[Z])%L)*6+Z)]
    if law=='links':
        for j in range(3):
            for p in range(L*L):
                q=((p//L+WX[j])%L)*L+(p%L+WY[j])%L; at=(S//6==p)|(S//6==q); g=np.where(at,SG[j][Z],0); ok=(g.sum(1)==0)&(g!=0).any(1); maps.append(np.where(ok,rk(np.where(at&ok[:,None],S//6*6+T[j][Z],S)),np.arange(len(S))))
    else:
        for p in range(L*L):
            c=[((S//6==p)&(Z%3==i)).sum(1) for i in range(3)]; new=S.copy(); ok=np.zeros(len(S),bool)
            for o,f,e in itertools.permutations(range(3)):
                h=(c[o]==1)&(c[f]==2)&(c[e]==0); ok|=h; at=h[:,None]&(S//6==p)&(Z%3==f); new=np.where(at,p*6+e+3*(Z>=3),new)
            maps.append(np.where(ok,rk(new),np.arange(len(S))))
    lab=np.arange(len(S))
    while True:
        old=lab.copy()
        for m in maps: z=np.minimum(lab,lab[m]); lab=z.copy(); np.minimum.at(lab,m,z)
        lab=lab[lab]
        if (lab==old).all(): break
    size=np.bincount(lab,minlength=len(S))[lab]; P,Q=WX[Z].sum(1),WY[Z].sum(1); F=np.where(Z%2,-1,1).sum(1); A=(X*WY[Z]-Y*WX[Z]).sum(1)%L; x,y=X.sum(1),Y.sum(1); pl=np.min([((x+t*P)%L)*L+(y+t*Q)%L for t in range(L)],0); R=[]
    for K in (np.stack([P,Q,F],1),np.stack([P,Q,F,A],1),np.stack([P,Q,F,A,pl],1)):
        u,inv=np.unique(K,axis=0,return_inverse=True); inv=inv.ravel(); big=np.zeros(len(u),np.int64); np.maximum.at(big,inv,size); R.append((len(u),round(float(big.sum()/len(S)),3)))
    return len(S),len(np.unique(lab)),R
for L,n in ((3,3),(3,4),(4,3)): a,b,R=reach(L,n,'links'); print('3. ring %d by %d, %d things, links turn: %d states in %d reaches; kinds, and how much lies in the largest reach of each: by number, sum, fourth %s; and turning %s; and places %s'%(L,L,n,a,b,*R))
a,b,R=reach(3,4,'place'); print('4. ring 3 by 3, 4 things, act at a place: %d states in %d reaches; %s; %s; %s'%(a,b,*R))
import collections
acts={'n':None,'a':(0,1),'b':(1,0),'c':(1,1)}; rec=collections.Counter(); end=collections.Counter()
for p in acts:
    for q in acts:
        z=(1,0); t=''
        for k in (p,q):
            w=acts[k]
            if w and (z[0]*w[1]+z[1]*w[0])%2: z=((z[0]+w[0])%2,(z[1]+w[1])%2); t+=k
        rec[t or 'nothing']+=1; end[z]+=1
print('5. of 16 ways to choose, all alike likely: what happened, in its order',dict(rec),'; the end',dict(end))
def kinds(n,E):
    def loopless(a):
        left=set(range(n))
        while left:
            z=[i for i in left if all((a[k]==0)==(e[0]==i) for k,e in enumerate(E) if i in e and e[0] in left and e[1] in left)]
            if not z: return False
            left-=set(z)
        return True
    A=[a for a in itertools.product((0,1),repeat=len(E)) if loopless(a)]; up={a:a for a in A}
    def f(a):
        while up[a]!=a: a=up[a]
        return a
    for a in A:
        for i in range(n):
            t=[k for k,e in enumerate(E) if i in e]
            if t and all((a[k]==0)==(E[k][0]==i) for k in t): up[f(a)]=f(tuple(1-v if k in t else v for k,v in enumerate(a)))
    return len(A),len({f(a) for a in A})
print('6. (orders without a loop, kinds): a row of five',kinds(5,[(i,i+1) for i in range(4)]),'; rings of 3 to 7',[kinds(n,[(i,(i+1)%n) for i in range(n)]) for n in range(3,8)],'; three and four that all touch',[kinds(n,list(itertools.combinations(range(n),2))) for n in (3,4)])
def half(st,j,par):
    c=1 if j==2 else 0; at=collections.defaultdict(list)
    for x,y,i in st: k=(x,y); at[k if (k[c]-par)%2==0 else (x-W[j][0],y-W[j][1])].append((x,y,i))
    return {(x,y,int(T[j][i])) if sum(sg(z[2],j) for z in g)==0 else (x,y,i) for g in at.values() for x,y,i in g}
row=lambda st,j,F: half(half(st,j,F[j]),j,1-F[j])
def beat(st,o,F,going=True):
    for j in o: st=row(st,j,F)
    return {(x+W[i][0],y+W[i][1],i) for x,y,i in st} if going else st
cells=[(x,y,i) for x in range(5) for y in range(5) for i in range(6)]; crowds=[{cells[k] for k in rng.choice(150,30,replace=False)} for _ in range(12)]; H=list(itertools.product((0,1),repeat=3)); out=[]
for going in (False,True):
    n=0
    for F in H:
        for a in crowds:
            b=row(a,0,F); ok=True
            for t in range(6): a=beat(a,(0,1,2),F,going); b=beat(b,(1,2,0),F,going); ok&=row(a,0,F)==b
            n+=ok
    out.append(n)
print('7. order 1 2 0 begun after the first row of 0 1 2 gives the same run: without going %d of 96, with going %d of 96'%tuple(out))
CH=[(1,0),(0,1),(1,1)]; can=[[c for c in CH if (c[0]*W[j][0]+c[1]*W[j][1])%2] for j in range(3)]; laws=[(o,tuple(zip(c,f))) for o in itertools.permutations(range(3)) for c in itertools.product(*can) for f in H]
def by(st,l):
    for j in l[0]:
        c,f=l[1][j]
        for par in (f,1-f):
            at=collections.defaultdict(list)
            for x,y,i in st: at[(x,y) if (c[0]*x+c[1]*y-par)%2==0 else (x-W[j][0],y-W[j][1])].append((x,y,i))
            st={(x,y,int(T[j][i])) if sum(sg(z[2],j) for z in g)==0 else (x,y,i) for g in at.values() for x,y,i in g}
    return frozenset((x+W[i][0],y+W[i][1],i) for x,y,i in st)
def over(k,m,u,v):
    to=[(k-i)%6 if m else (k+i)%6 for i in range(6)]; ex,ey=W[to[0]],W[to[2]]; pt=lambda x,y:(x*ex[0]+y*ey[0]+u,x*ex[1]+y*ey[1]+v)
    def law(l):
        Q=[None]*3
        for j in range(3):
            q=to[j]%3; c,f=l[1][j]; val={}
            for b in itertools.product((0,1),repeat=2): e=pt(*b) if to[j]<3 else pt(b[0]+W[j][0],b[1]+W[j][1]); val[e[0]%2,e[1]%2]=(c[0]*b[0]+c[1]*b[1]-f)%2
            Q[q],=[(c,f) for c in can[q] for f in (0,1) if all((c[0]*x+c[1]*y-f)%2==w for (x,y),w in val.items())]
        return tuple(to[j]%3 for j in l[0]),tuple(Q)
    return (lambda st:frozenset(pt(x,y)+(to[i],) for x,y,i in st)),law
syms=[(k,m,u,v) for m in (0,1) for k in range(6) for u in (0,1) for v in (0,1)]; ok=0; big=[(x,y,i) for x in range(6) for y in range(6) for i in range(6)]
for _ in range(1000):
    a=frozenset(big[k] for k in rng.choice(216,int(rng.integers(20,120)),replace=False)); l=laws[int(rng.integers(384))]; g,h=over(*syms[int(rng.integers(48))]); ok+=g(by(a,l))==by(g(a),h(l))
def classes(mirror):
    up={l:l for l in laws}
    def f(a):
        while up[a]!=a: a=up[a]
        return a
    for z in syms:
        if z[1]<=mirror:
            h=over(*z)[1]
            for l in laws: up[f(l)]=f(h(l))
    c=collections.defaultdict(set)
    for l in laws: c[f(l)].add('%d%d%d'%l[0])
    return len(c),sorted({' '.join(sorted(v)) for v in c.values()})
print('7. %d laws; a law goes over as worked out in %d of 1000 crowds; turned and moved, classes and the orders in them: %s; mirrored too: %s'%(len(laws),ok,classes(0),classes(1)))
body={(0,0,3),(0,0,4),(0,1,2),(1,0,5),(1,1,0),(1,1,1)}; still=collections.Counter()
for l in laws:
    for u,v in itertools.product((0,1),repeat=2): b=frozenset((x+u,y+v,i) for x,y,i in body); still['%d%d%d'%l[0]]+=by(b,l)==b
print('7. the body at rest of step 262, on four places and with all 64 ways to set the halves, stands still in so many of 256:',dict(still))
n1=0
for _ in range(2000):
    n=int(rng.integers(3,11)); R=int(rng.integers(1,n))
    while True:
        d=rng.integers(0,6,n)
        if sum(W[i][0] for i in d)==0==sum(W[i][1] for i in d): break
    typ=[0]*n
    for i in rng.choice(n,R,replace=False): typ[i]=1            # 1: the bead at the far end of the link goes first
    p=[(0,0)]
    for i in d[:-1]: p.append((p[-1][0]+W[i][0],p[-1][1]+W[i][1]))
    P=p[:]; lk=[(W[d[i]],typ[i],i) for i in range(n)]; done=[0]*n; acts=0; D=[sum(W[d[i]][c] for i in range(n) if typ[i]==0) for c in (0,1)]
    while True:                                                  # any bead that is ready, till each link of the one sort has passed each of the other once
        rd=[i for i in range(n) if lk[i-1][1]==1 and lk[i][1]==0 and done[lk[i-1][2]]<n-R]
        if not rd: break
        i=rd[int(rng.integers(len(rd)))]; act(P,i); done[lk[i-1][2]]+=1; lk[i-1],lk[i]=lk[i],lk[i-1]; acts+=1
    s=[s for s in range(n) if [z[2] for z in lk]==[(i+s)%n for i in range(n)]]
    n1+=acts==R*(n-R) and bool(s) and all(P[i][c]-p[(i+s[0])%n][c]==D[c] for i in range(n) for c in (0,1))
print('8. strings of 3 to 10 links, R of them the one way round and L the other: after R x L acts the same string, moved by the sum of the ways of the one sort: %d of 2000'%n1)
