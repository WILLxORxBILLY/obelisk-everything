"""What turns of pairs keep (CHAIN step 222). Agent-written, Dec 31, 2026.
1. All amounts kept by each of the nine rules for two others, worked out on whole sets of meanings. 2. Two gases on a square net (the Ellis session's test, own program): what a kept direction does. 3. The square net of step 170: which way a place goes, and that things which go different ways are silent.
4. A crowd of things on a net, turned pair by pair by chance. 5. Amounts of neighbours in a row (the Maldacena session's scan, own program)."""
import numpy as np, itertools, random
from math import sqrt
def form(kind):
    if kind=='one pair': n=2; J=[(0,1)]
    elif kind=='two pairs': n=4; J=[(0,1),(2,3)]
    elif kind=='row of five': n=5; J=[(i,i+1) for i in range(4)]
    elif kind=='square of four, one more silent to all': n=5; J=[(0,1),(1,2),(2,3),(3,0)]
    B=np.zeros((n,n),int)
    for i,j in J: B[i,j]=B[j,i]=1
    V=[np.array(v) for v in itertools.product((0,1),repeat=n)]; return n,B,V
print('1. how many independent amounts each rule keeps, of all amounts on the meanings; "parts": sets of meanings linked by "other"')
for kind in ('one pair','two pairs','row of five','square of four, one more silent to all'):
    n,B,V=form(kind); N=len(V); ix={tuple(v):i for i,v in enumerate(V)}; O=[(i,j,ix[tuple((V[i]+V[j])%2)]) for i in range(N) for j in range(N) if (V[i]@B@V[j])%2]
    p=list(range(N))
    def root(a):
        while p[a]!=a: a=p[a]
        return a
    for i,j,_ in O: p[root(i)]=root(j)
    parts=len({root(a) for a in range(N)}); out={}
    for a,b in itertools.product(range(3),repeat=2):
        R=np.zeros((len(O),N))
        for r,t in enumerate(O): R[r,t[0]]+=1; R[r,t[1]]+=1; R[r,t[a]]-=1; R[r,t[b]]-=1
        out['xyz'[a]+'xyz'[b]]=int(N-np.linalg.matrix_rank(R))
    R=np.zeros((len(O),N))
    for r,t in enumerate(O): R[r,t[2]]=1
    print('  %s: %d meanings, %d parts | kept, for (x, y) to:'%(kind,N,parts),out,'| bare, x + y is added:',int(N-np.linalg.matrix_rank(R)),'| silent to all:',sum(all((v@B@w)%2==0 for w in V) for v in V))
rng=np.random.default_rng(222); full=np.uint64(0xFFFFFFFFFFFFFFFF)
def bits(shape): return rng.integers(0,2**64,shape,dtype=np.uint64)
def count(a): return np.unpackbits(a.view(np.uint8).reshape(a.shape+(8,)),axis=-1).sum(-1).astype(float)
def gas(rule,T,times,L,rounds):
    c=np.arange(L)-L//2; Y,X=np.meshgrid(c,c,indexing='ij'); heap=X*X+Y*Y<=64; acc={t:np.zeros((L,L)) for t in times}
    for _ in range(rounds):
        E,N,W,S=bits((4,L,L))
        for a in (E,N,W,S): a[heap]=full
        for t in range(1,T+1):
            if rule==1:
                h=(E&W&~N&~S)|(N&S&~E&~W); E=E^h; W=W^h; N=N^h; S=S^h
            else:
                two=((E^N)&(W^S))|((E&N)&~(W|S))|((W&S)&~(E|N)); r0,r1,r2=bits((3,L,L)); go=two&~(r2&r1)
                k=[~r2&~r1&~r0,~r2&~r1&r0,~r2&r1&~r0,~r2&r1&r0,r2&~r1&~r0,r2&~r1&r0]      # EN EW ES NW NS WS
                e=k[0]|k[1]|k[2]; n=k[0]|k[3]|k[4]; w=k[1]|k[3]|k[5]; s=k[2]|k[4]|k[5]
                E=(E&~go)|(e&go); N=(N&~go)|(n&go); W=(W&~go)|(w&go); S=(S&~go)|(s&go)
            E=np.roll(E,1,1); W=np.roll(W,-1,1); N=np.roll(N,1,0); S=np.roll(S,-1,0)
            if t in acc: acc[t]+=(count(E)+count(N)+count(W)+count(S))/64/rounds-2/rounds
    return X,Y,acc
print('2. gases on a square net, four seats at a place, each taken by chance 1/2, all taken within 8 links of the middle; mean of 64 x rounds runs')
for rule,rounds in ((1,12),(2,12)):
    X,Y,acc=gas(rule,120,(60,120),288,rounds); r=np.hypot(X,Y); an=np.degrees(np.arctan2(np.abs(Y),np.abs(X)))
    for t,a in acc.items():
        out=[]
        for nm,sel in (('row',(an<8)|(an>82)),('slant',np.abs(an-45)<8)):
            pr=np.array([a[sel&(r>=d)&(r<d+4)].mean() for d in range(12,140,2)]); i=int(pr.argmax()); out.append('%s: highest %.3f at %d'%(nm,pr[i],14+2*i))
        print('  rule %d, beat %d:'%(rule,t),'; '.join(out),'| within 8 links of the middle %.3f | t / root 2 = %.0f'%(a[r<=8].mean(),t/sqrt(2)))
print('3. step 170 on a square net: its links in four sets, one set at a beat. Where the four kinds of places (by odd and even) go in 40 beats')
def go(p,t):
    x,y=p; k=t%4
    if k==0: x+=1 if x%2==0 else -1
    if k==1: y+=1 if y%2==0 else -1
    if k==2: x+=1 if x%2 else -1
    if k==3: y+=1 if y%2 else -1
    return x,y
for p in itertools.product((0,1),repeat=2):
    q=p
    for t in range(40): q=go(q,t)
    print('  from',p,'by',(q[0]-p[0],q[1]-p[1]))
kind=lambda p:(p[0]%2,p[1]%2); box=list(itertools.product(range(4),repeat=2)); things=[frozenset(s) for s in itertools.combinations(box,2) if kind(s[0])==kind(s[1])]
print('  things with both ends of one kind, in a box of 4 x 4: %d; pairs of them that go different ways: %d, of these other to each other: %d; pairs that go the same way and are other: %d'%(len(things),
  sum(kind(min(a))!=kind(min(b)) for a,b in itertools.combinations(things,2)),sum(kind(min(a))!=kind(min(b)) and len(a&b)%2 for a,b in itertools.combinations(things,2)),sum(kind(min(a))==kind(min(b)) and len(a&b)%2 for a,b in itertools.combinations(things,2))))
print('4. one thing on each link of a square net of 81 x 81 places; one try for each thing at each beat: a thing picked by chance is turned by another at one of its ends, if they are other')
random.seed(222); n=81; T=[]; at={}
for x in range(n):
    for y in range(n):
        for q in ((x+1,y),(x,y+1)):
            if q[0]<n and q[1]<n: T.append([(x,y),q])
for i,e in enumerate(T):
    for p in e: at.setdefault(p,set()).add(i)
at={p:list(s) for p,s in at.items()}; out=[]
for t in range(1,9):
    done=0
    for _ in range(len(T)):
        i=random.randrange(len(T)); s=random.randrange(2); q=T[i][s]; j=random.choice(at[q])
        if j==i or set(T[i])==set(T[j]): continue
        r=T[j][0] if T[j][1]==q else T[j][1]
        if r==T[i][1-s]: continue
        at[q].remove(i); T[i][s]=r; at.setdefault(r,[]).append(i); done+=1
    out.append('%d: %.1f'%(t,sum((a[0]-b[0])**2+(a[1]-b[1])**2 for a,b in T)/len(T)))
print('  mean square length of a thing by beat:',', '.join(out),'| turns in the last beat for each thing %.2f | things: %d, as at the start'%(done/len(T),len(T)))
print('5. things in a row, of the kinds x, y, x + y; any two neighbours may act, from either side. Amounts of neighbours without names, not counting those that are 0 on every ring: (all, those that change sign when the row is read backwards)')
perms=list(itertools.permutations((1,2,3)))
def null(M,tol=1e-9):
    u,s,vt=np.linalg.svd(M,full_matrices=True); r=int((s>tol).sum()); return vt[r:].T
def row(r,empty):
    K=(0,1,2,3) if empty else (1,2,3); W=list(itertools.product(K,repeat=r)); cls={}
    for w in W:
        c=min(tuple(0 if a==0 else p[a-1] for a in w) for p in perms); cls.setdefault(c,[]).append(w)
    names=list(cls); of={w:i for i,c in enumerate(names) for w in cls[c]}; n=len(names)
    def vec(seq,ring):
        v=np.zeros(n)
        for i in range(len(seq) if ring else len(seq)-r+1): v[of[tuple(seq[(i+j)%len(seq)] for j in range(r))]]+=1
        return v
    L=max(2*r,3)
    rings=np.array(sorted({tuple(vec(s,True)) for l in range(r,L+1) for s in itertools.product(K,repeat=l)}))
    rev=np.zeros((n,n))
    for i,c in enumerate(names): rev[of[c[::-1]],i]=1
    def dims(A):      # amounts h with A h = 0, modulo those that are 0 on every ring; and how many of them change sign when read backwards
        N=null(A) if len(A) else np.eye(n)
        O=null(np.vstack([A,rev+np.eye(n)])); rank=lambda Z:int(np.linalg.matrix_rank(rings@Z,1e-8)) if Z.size else 0
        return rank(N),rank(O)
    print('up to %d neighbours%s: amounts without names %s (all, odd)'%(r,', with empty places' if empty else '',dims(np.zeros((0,n)))))
    m=r-1; out={}
    for a,b in itertools.product(range(3),repeat=2):
        rows=set()
        for s in itertools.product(K,repeat=2*m+2):
            x,y=s[m],s[m+1]
            if x and y and x!=y:
                for X,Y,fl in ((x,y,0),(y,x,1)):
                    t=(X,Y,6-X-Y); p,q=t[a],t[b]; z=list(s); z[m],z[m+1]=(q,p) if fl else (p,q); d=vec(z,False)-vec(s,False)
                    if d.any(): rows.add(tuple(d))
            if empty and (x==0)!=(y==0):
                z=list(s); z[m],z[m+1]=y,x; d=vec(z,False)-vec(s,False)
                if d.any(): rows.add(tuple(d))
        out['xyz'[a]+'xyz'[b]]=dims(np.array(sorted(rows)) if rows else np.zeros((0,n)))
    print('   kept, for (x, y) to:',out)
for r in (2,3,4): row(r,False)
for r in (2,3): row(r,True)
