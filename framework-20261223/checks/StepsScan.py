"""What does the round of all ways do in a net of links, and what do the ring signs do to space? (CHAIN step 490) Agent-written, Jan 2, 2027. Proofs: Steps.lean.
A is the table of the links: A[x][y] is the sign of the link from x to y, and A[y][x] is minus that.
1. Is the round a turn of the points, x -> (1 + A) / (1 - A) x? In words, with whole numbers, on nets with even and odd rings and any signs. And is its number det(1 + A)?
2. Every choice of ring signs in small nets: which has the greatest number, and what are its signs?
3. Larger nets: is any choice better than -1 on each square? Climb from random choices. And what does one link that is turned cost in each round?
4. Does A done twice go on the slant?
5. Long waves: how far does a wave go in one round, direction by direction, with the best signs and with all links alike? What is the greatest speed?"""
import itertools, math
import numpy as np
rng=np.random.default_rng(1)
def box(*L):
    P=list(itertools.product(*map(range,L))); at={p:i for i,p in enumerate(P)}; E=[]
    for p in P:
        for d in range(len(L)):
            q=p[:d]+(p[d]+1,)+p[d+1:]
            if q in at: E.append((at[p],at[q],d,p))
    return P,E
def table(n,E,s):
    A=np.zeros((n,n),dtype=int)
    for e,x in zip(E,s): A[e[0],e[1]]=x; A[e[1],e[0]]=-x
    return A
best=lambda E: [(-1)**sum(p[:d]) for _,_,d,p in E]
number=lambda A: np.linalg.det(np.eye(len(A))+A)
def squares(P,E,s):
    at={p:i for i,p in enumerate(P)}; x={(i,j):v for (i,j,_,_),v in zip(E,s)}; out=[]
    for p in P:
        for a,b in itertools.combinations(range(len(p)),2):
            up=lambda q,d: q[:d]+(q[d]+1,)+q[d+1:]
            q,r=up(p,a),up(p,b); t=up(q,b)
            if t in at: out.append(x[at[p],at[q]]*x[at[q],at[t]]*x[at[p],at[r]]*x[at[r],at[t]])
    return out
# words of points: a set of points as bits, in order, each point twice is 1, two points change places with a minus
def times(a,b):
    out={}
    for x,p in a.items():
        for y,q in b.items():
            m=sum(bin(x>>(i+1)).count('1') for i in range(y.bit_length()) if y>>i&1); out[x^y]=out.get(x^y,0)+p*q*(-1)**m
    return {k:v for k,v in out.items() if v}
def ways(A):
    n=len(A); R={0:1}; L=[(i,j) for i in range(n) for j in range(i+1,n) if A[i,j]]
    def go(k,used,w,R):
        if k==len(L):
            for x,v in w.items(): R[x]=R.get(x,0)+v
            return
        go(k+1,used,w,R); i,j=L[k]
        if not used>>i&1 and not used>>j&1: go(k+1,used|1<<i|1<<j,times(w,{1<<i|1<<j:int(A[i,j])}),R)
    R={}; go(0,0,{0:1},R); return {k:v for k,v in R.items() if v}
def turns_points(A):
    R=ways(A); n=len(A)
    for k in range(n):
        up={1<<k:1}; dn={1<<k:1}
        for j in range(n):
            if A[k,j]: up[1<<j]=int(A[k,j]); dn[1<<j]=-int(A[k,j])
        if times(R,up)!=times(dn,R): return False # R (1 + A) x = (1 - A) x R, for each point x
    return sum(v*v for v in R.values())==round(number(A))
if __name__=='__main__':
    ok=0; all_=0
    nets=[(3,[(0,1),(1,2),(0,2)]),(4,list(itertools.combinations(range(4),2))),(4,[(0,1),(1,2),(2,3),(0,3)]),(5,[(0,1),(1,2),(2,3),(3,4),(0,4)]),(5,list(itertools.combinations(range(5),2)))]
    for L in ((2,3),(3,3),(2,2,2)): P,E=box(*L); nets.append((len(P),E))
    for n,E in nets:
        for _ in range(4): all_+=1; ok+=turns_points(table(n,E,rng.choice([-1,1],size=len(E))))
    print('1. the round turns the points by (1 + A) / (1 - A), and its number is det(1 + A) :',ok,'of',all_)
    for L in ((2,2),(2,3),(3,3),(3,4),(2,2,2),(2,2,3)):
        P,E=box(*L); n=len(P); tree=set(); seen={0}; todo=[0]
        while todo:
            x=todo.pop(0)
            for k,e in enumerate(E):
                if x in e[:2]:
                    y=e[0]+e[1]-x
                    if y not in seen: seen.add(y); tree.add(k); todo.append(y)
        free=[k for k in range(len(E)) if k not in tree]; C={}
        for v in itertools.product((1,-1),repeat=len(free)):
            s=[1]*len(E)
            for k,x in zip(free,v): s[k]=x
            C.setdefault(round(number(table(n,E,s))),[]).append(set(squares(P,E,s)))
        top=sorted(C,reverse=True); print('2.',L,': choices',2**len(free),', greatest number',top[0],'next',top[1],', choices with the greatest',len(C[top[0]]),', signs of its squares',C[top[0]][0])
    for L,N in (((4,4),12),((5,5),4),((3,3,3),6),((4,4,4),2)):
        P,E=box(*L); n=len(P); log=lambda s: np.linalg.slogdet(np.eye(n)+table(n,E,s))[1]; b=best(E); top=log(b); assert set(squares(P,E,b))=={-1}; c=[]
        for _ in range(N):
            s=list(rng.choice([-1,1],size=len(E))); v=log(s); go=True
            while go:
                go=False
                for k in rng.permutation(len(E)):
                    s[k]*=-1; w=log(s)
                    if w>v+1e-9: v=w; go=True
                    else: s[k]*=-1
            c.append(v)
        one=[]
        for k in range(len(E)): s=list(b); s[k]*=-1; one.append(math.exp(log(s)-top))
        print('3.',L,': climbs',N,', better than -1 on each square',sum(x>top+1e-7 for x in c),', the same',sum(abs(x-top)<1e-7 for x in c),'; one link turned keeps between',round(min(one),3),'and',round(max(one),3),'in each round')
    for L in ((6,6),(4,4,4)):
        P,E=box(*L); n=len(P); far=lambda A: int(sum(abs(v) for (i,j),v in np.ndenumerate(A@A) if sum(a!=b for a,b in zip(P[i],P[j]))>1)); print('4.',L,': A twice, all that is on the slant, best signs',far(table(n,E,best(E))),', all alike',far(table(n,E,[1]*len(E))),', random',far(table(n,E,rng.choice([-1,1],size=len(E)))))
    def angles(k,signs): # waves on a net without end, 2^d points to a cell: how far the round turns each
        d=len(k); C=list(itertools.product((0,1),repeat=d)); A=np.zeros((2**d,)*2,dtype=complex)
        for i,x in enumerate(C):
            for a in range(d):
                j=C.index(x[:a]+(1-x[a],)+x[a+1:]); A[i,j]+=(signs(a,x))*(np.exp(1j*k[a])-np.exp(-1j*k[a]))
        return 2*np.arctan(np.abs(np.linalg.eigvals(A).imag))
    win=lambda a,x: (-1)**sum(x[:a]); alike=lambda a,x: 1
    for D in ([(1,0),(1,1),(1,-1),(3,4)],[(1,0,0),(1,1,0),(1,-1,0),(1,1,1),(1,2,2)]):
        q=1e-4; f=lambda v,s: [round(float(x),3) for x in sorted(set(np.round(angles([q*c/math.sqrt(sum(t*t for t in v)) for c in v],s)/q,3)))]
        print('5. links in one round, by direction : best signs',{v:f(v,win) for v in D},'; all alike',{v:f(v,alike) for v in D})
    top=0
    for _ in range(4000):
        k=rng.uniform(-math.pi,math.pi,3); E2=lambda k: 2*math.atan(2*math.sqrt(sum(math.sin(x)**2 for x in k))); g=math.sqrt(sum(((E2(k+h)-E2(k-h))/2e-5)**2 for h in np.eye(3)*1e-5)); top=max(top,g); assert np.allclose(angles(k,win),E2(k))
    print('5. three directions, 4000 waves of any length : all turn by 2 arctan(2 sqrt(sum of sin^2)), and the greatest speed is below 4 :',top<4,round(top,2))
