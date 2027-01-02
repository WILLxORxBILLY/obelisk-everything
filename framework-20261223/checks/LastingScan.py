"""What lasts while all act? (CHAIN step 498) Agent-written, Jan 2, 2027. Proofs: Lasting.lean.
1. All linked starts of 2 to 6 things, and every way to fix the signs of what is silent to all: is there a made thing, or any meaning, that is the same after a round and is not silent to all? Does a start thing then go out against others with its meaning, and are there two start things with one meaning?
2. Nets without end with the best ring signs (steps 490 and 494): how much of a link is still in its place after t rounds?
3. Nets with points taken out at random, and any signs: how many sums of points last, and how many points has the one colour more than the other?
4. One point taken out of a closed net: one sum lasts. How far from the hole is it? And its size, if it is 1 / (2 d) on the 2 d points next to the hole together, in nets of 1 to 4 directions: does it stay bounded as the net grows?
5. Two points taken out of a closed cubic net, one of each colour: nothing lasts for ever. How far is it turned in each round, by the distance of the holes?
6. A whole record in sums that last, with a thing f at a border that acts as well (steps 482 and 486). In words, whole numbers."""
import itertools, math, os, sys
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import numpy as np
import AskingSides as S, EvenRingScan as E, OneMotionScan as O, StepsScan as T
rng=np.random.default_rng(4)
one=lambda x: bin(x).count('1')
def silent_basis(A): # a basis of the meanings that are silent to all
    n=len(A); got=[]; red=[]
    for x in range(1,1<<n):
        if E.silent_all(A,x):
            y=x
            for b in red: y=min(y,y^b)
            if y: red.append(y); got.append(x)
    return got
def lasting(adj):
    n=len(adj); A=E.bits(adj); I=[]
    def go(i,m,w):
        if i==n: I.append(w); return
        go(i+1,m,w)
        if not A[i]&m: go(i+1,m|1<<i,O.mul(A,(1<<i,1),w))
    go(0,0,(0,1)); B=silent_basis(A); cases=bad=out=0; B_=[tuple(row) for row in ([a>>i&1 for i in range(n)] for a in A)]; twins=len(set(B_))<n
    for sg in itertools.product((1,-1),repeat=len(B)):
        facts={0:1}
        for b,s in zip(B,sg):
            for x,k in list(facts.items()): z=O.mul(A,(x,k),(b,s)); facts[z[0]]=z[1]
        c={}
        for w in I: # write each word with the least name it has once the silent ones are facts: w = (w f) f / f^2
            z=min((O.mul(A,w,(x,k)) for x,k in facts.items()),key=lambda p:p[0]); c[z[0]]=c.get(z[0],0)+z[1]
        words=[x for x,k in c.items() if k]; cases+=1; gone=any(c[min(O.mul(A,(1<<i,1),(x,k)) for x,k in facts.items())[0]]==0 for i in range(n)); b0=bad
        for x in range(1,1<<n):
            if not E.silent_all(A,x): om=lambda y: one(__import__('functools').reduce(lambda p,q:p^q,[A[i] for i in range(n) if x>>i&1],0)&y)&1; bad+=not any(om(y) for y in words)
        out+=bad>b0; assert bad==b0 or gone
    return cases,bad,out,out if twins else 0
def closed(*L,out=()): # the closed net with the best signs, without the points in `out`
    P=[p for p in itertools.product(*map(range,L)) if p not in out]; at={p:i for i,p in enumerate(P)}; A=np.zeros((len(P),)*2)
    for p in P:
        for d in range(len(L)):
            q=p[:d]+((p[d]+1)%L[d],)+p[d+1:]
            if q in at: s=(-1)**sum(p[:d])*(-1 if p[d]==L[d]-1 else 1); A[at[p],at[q]]=s; A[at[q],at[p]]=-s
    return P,A
if __name__=='__main__':
    for n in range(2,7): X=[lasting(a) for a in S.linked(n)]; print('1.',n,'things : starts',len(X),', with their signs',sum(x[0] for x in X),', something lasts that is not silent to all',sum(x[2] for x in X),', each time a start thing goes out; of these starts with two things of one meaning',sum(x[3] for x in X))
    for d,N in ((2,600),(3,120)):
        k=(np.arange(N)+.5)*2*np.pi/N; s=np.meshgrid(*[np.sin(k)**2]*d,indexing='ij'); E2=4*sum(s); e=np.sqrt(E2); ph=2*np.arctan(e); out=[]
        for t in (1,2,5,10,20): out.append((t,float('%.2g'%((np.cos(t*ph).mean()**2+(2*s[0]*np.sin(t*ph)/e).mean()**2)**2))))
        print('2. net of',d,'directions : (rounds, share of a link that is in its place)',out)
    more=same=0; worst=0
    for _ in range(400):
        L=[(5,5),(4,6),(3,3,3)][_%3]; P,Ed=T.box(*L); n=len(P); A=T.table(n,Ed,rng.choice([-1,1],size=len(Ed))); keep=np.nonzero(rng.random(n)<.75)[0]; B=A[np.ix_(keep,keep)]; z=len(keep)-np.linalg.matrix_rank(B); ex=abs(sum((-1)**sum(P[i]) for i in keep)); more+=z>=ex; same+=z==ex
    print('3. nets with points taken out, any signs : 400, sums that last at least as many as one colour has more',more,', just as many',same)
    for L in ((16,16),(32,32),(8,8,8),(12,12,12)):
        h=tuple(x//2 for x in L); P,A=closed(*L,out=(h,)); w,V=np.linalg.eigh(A.T@A); z=int((w<1e-9).sum()); v=V[:,0]**2; r=np.array([math.sqrt(sum(min(abs(a-b),n-abs(a-b))**2 for a,b,n in zip(p,h,L))) for p in P]); print('4. one hole in',L,': sums that last',z,', share of it within 1, 2, 3, 4 links of the hole',[round(float(v[r<=q+1e-9].sum()),3) for q in (1,2,3,4)])
    for d,N in ((1,(8,32,128,512)),(2,(8,32,128,512)),(3,(8,16,32,64,128)),(4,(8,16,32))):
        out=[]
        for n in N:
            q=4*np.sin((np.arange(n)+.5)*2*np.pi/n)**2; t=q
            for _ in range(d-1): t=np.add.outer(t,q).ravel()
            g=float((1/t).mean()); out.append((n,round(g,4),round(1/(2*d)/g,3)))
        print('4.',d,'direction(s) : (points each way, size of the sum that lasts, share of it on the points next to the hole)',out)
    out=[]
    for g in (1,3,5):
        P,A=closed(10,10,10,out=((0,0,0),(g,0,0))); w=np.linalg.eigvalsh(A.T@A); out.append((g,round(2*math.atan(math.sqrt(max(w[0],0))),4),round(2*math.atan(math.sqrt(w[2])),3)))
    print('5. closed net of 10 by 10 by 10, two holes of two colours : (links between, turn in each round, the next slowest turn)',out)
    # 6. four hubs in a row, h0 - h1 - h2 - h3. The first three have four ends each, the last has three, and f touches the border of these three
    hubs=[0,1,2,3]; links=[(0,1),(1,2),(2,3)]; n=4; ends=[]
    for h,m in zip(hubs,(4,4,4,3)): ends.append(list(range(n,n+m))); links+=[(h,x) for x in ends[-1]]; n+=m
    sgn=rng.choice([-1,1],size=len(links)); things=[({1<<a|1<<b:int(s)},{a,b}) for (a,b),s in zip(links,sgn)]; top=ends[3]; f=({sum(1<<x for x in top)|1<<n:1},set(top))
    R={}
    def go(k,used,w):
        if k==len(things):
            for x,v in w.items(): R[x]=R.get(x,0)+v
            if not used&set(top):
                for x,v in T.times(w,f[0]).items(): R[x]=R.get(x,0)+v
            return
        go(k+1,used,w)
        if not things[k][1]&used: go(k+1,used|things[k][1],T.times(w,things[k][0]))
    go(0,set(),{0:1}); sig={frozenset(l):int(s) for l,s in zip(links,sgn)}; rest=[{1<<x:p*sig[frozenset((h,x))] for x,p in zip(ends[h],pat)} for h in range(3) for pat in ((1,1,-1,-1),(1,-1,1,-1),(1,-1,-1,1))]
    same=sum(T.times(R,w)==T.times(w,R) for w in (T.times(rest[0],x) for x in rest[1:])); sq=all(T.times(x,x)=={0:4} for x in rest); two=all(T.times(x,y)=={k:-v for k,v in T.times(y,x).items()} for x,y in itertools.combinations(rest,2)); ctrl=sum(T.times(R,t[0])==T.times(t[0],R) for t in things+[f])
    adj=[[j for j,b in enumerate(things) if j!=i and a[1]&b[1]] for i,a in enumerate(things)]; m=len(adj)
    for i,a in enumerate(things):
        if len(a[1]&set(top))==1: adj[i].append(m)
    adj.append([i for i,a in enumerate(things) if len(a[1]&set(top))==1]); A,w,left=E.left(adj)
    print('6.',n,'points,',len(things),'links and f : ways',w,', the round is a turn',all(E.silent_all(A,x) for x in left),'; nine sums that last, each two change places with a minus, and have one size',two and sq,'; pairs with the first that the whole round leaves as they are',same,'of 8 ; start things that it leaves',ctrl)
