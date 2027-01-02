import numpy as np, itertools, sys, random
N=6; M=1<<N
J=np.zeros((N,N),np.uint8)
for i in range(N//2): J[2*i,2*i+1]=J[2*i+1,2*i]=1
X=np.array([[(v>>j)&1 for j in range(N)] for v in range(M)],np.uint8)
def B(s,t): return ((s@J)*t).sum(1)%2
def turn(s,t): b=B(s,t); return (t+b[:,None]*s)%2
def fixed(v): return np.tile(np.array([(v>>j)&1 for j in range(N)],np.uint8),(M,1))
# every linear subspace as (list of elements, coordinate map element -> basis coefficient vector)
subs={0:[((0,),(0,))]}
seen={frozenset({0})}
for d in range(1,N+1):
    subs[d]=[]
    for els,basis in subs[d-1]:
        S=set(els)
        for v in range(1,M):
            if v in S: continue
            T=frozenset(S|{s^v for s in S})
            if T in seen: continue
            seen.add(T); subs[d].append((tuple(sorted(T)),basis+(v,)))
# for each subspace, the matrix A (|S| x (d+1)) of affine coordinates: an f is affine on base+S iff f restricted lies in the column space of A over F2
import functools
def coords(els,basis):
    # express every element as a combination of the basis (d small): brute force
    d=len(basis); table={}
    for c in itertools.product((0,1),repeat=d):
        v=0
        for ci,b in zip(c,basis):
            if ci: v^=b
        table[v]=c
    return [table[e] for e in els]
prep={d:[(np.array(els),np.array([[1]+list(c) for c in coords(els,basis)],np.uint8)) for els,basis in subs[d]] for d in subs if d>0}
def rank2(A):
    A=A.copy()%2; r=0; R,C=A.shape
    for c in range(C):
        p=next((i for i in range(r,R) if A[i,c]),None)
        if p is None: continue
        A[[r,p]]=A[[p,r]]
        for i in range(R):
            if i!=r and A[i,c]: A[i]^=A[r]
        r+=1
    return r
def dmax(f):
    for d in range(N,0,-1):
        for els,A in prep[d]:
            ra=d+1
            for base in range(M):
                vals=f[els^base]
                Ab=np.concatenate([A,vals[:,None]],1)
                if rank2(Ab)==ra: return d
    return 0
if __name__=="__main__":
    rng=random.Random(int(sys.argv[1])); K=int(sys.argv[2]); TRIES=int(sys.argv[3]); best={}
    for _ in range(TRIES):
        things=[X.copy()]; acts=0
        for k in range(K):
            pool=things+[fixed(rng.randrange(1,M)) for _ in range(2)]
            a,b=rng.sample(range(len(pool)),2)
            t=turn(pool[a],pool[b]); things.append(t); acts+=1
            pool=things+[fixed(rng.randrange(1,M)) for _ in range(2)]
            u,w=rng.sample(range(len(pool)),2); f=B(pool[u],pool[w])
            Lf=N-dmax(f); key=acts+1
            if Lf>best.get(key,(-1,))[0]: best[key]=(Lf,)
    for k in sorted(best): print(f"acts {k}: largest lower bound found {best[k][0]}")
