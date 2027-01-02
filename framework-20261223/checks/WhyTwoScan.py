"""Why there are two alike (CHAIN step 538). Agent-written, Jan 2, 2027. Proof: WhyTwo.lean.
1. The net of step 490, one point at each spot, with the signs that win, in 1 to 4 directions. It comes again after two points in each direction. For long waves its steps are tables on these points. How many numbers has a change of names that passes all steps, and how many of them are turns? How many points has the least place with so many steps, and so how many alike things are there?
2. Three directions: are there new names for the eight points in which each step is a step of the place of four points, done alike on two things?
3. Closed nets: how many waves stand still? In the net of step 490, and in the net of step 506 with four points at each place.
4. A quarter turn of the net of step 490, cells and all (step 526), and the quarter turn of a thing (step 514): what is the one without the other? Does it pass all steps, and what are four of them?"""
import itertools, os, sys
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import numpy as np
from WhyThreeScan import five
rng=np.random.default_rng(11)
def steps(D): # for long waves a step in direction d takes the point c of a cell to the one with c_d turned over, with the sign that wins
    C=list(itertools.product((0,1),repeat=D)); out=[]
    for d in range(D):
        M=np.zeros((2**D,)*2)
        for i,c in enumerate(C): M[i,C.index(c[:d]+(1-c[d],)+c[d+1:])]=(-1)**sum(c[:d])
        out.append(M)
    return C,out
def space(S): # all M with M s = s M, as a basis
    d=len(S[0]); rows=np.vstack([np.kron(np.eye(d),s)-np.kron(s.T,np.eye(d)) for s in S]); u,w,v=np.linalg.svd(rows); r=int((w>1e-9).sum()); return [x.reshape(d,d) for x in v[r:]]
def turns(B): X=np.array([(b-b.T).ravel() for b in B]); return int(np.linalg.matrix_rank(X,tol=1e-9))
def slow(A): return int((np.abs(np.linalg.eigvalsh(1j*A))<1e-9).sum())
if __name__=='__main__':
    least={1:1,2:2,3:4,4:8}; out=[]
    for D in (1,2,3,4): C,G=steps(D); assert all(np.allclose(a@b+b@a,0) for a,b in itertools.combinations(G,2)) and all((g==g.T).all() for g in G); B=space(G); out.append((D,2**D,len(B),turns(B),least[D],2**D//least[D]))
    print('1. (directions, points till it comes again, numbers of a change of names, of these turns, least place with so many steps, alike things)',out)
    C,G=steps(3); T=[np.kron(b,np.eye(2)) for b in five[:3]]; best=None
    X=rng.normal(size=(8,8)); W=sum(a@X@b.T for a,b in ((np.linalg.multi_dot([np.eye(8)]+[T[i] for i in s]+[np.eye(8)]),np.linalg.multi_dot([np.eye(8)]+[G[i] for i in s]+[np.eye(8)])) for k in range(4) for s in itertools.combinations(range(3),k))); u,_,v=np.linalg.svd(W); W=u@v
    print('2. new names for the eight points, W, with W step = (step of four points, on two alike) W :',[bool(np.allclose(W@g,t@W)) for g,t in zip(G,T)],', W keeps sizes',bool(np.allclose(W@W.T,np.eye(8))))
    L=4; P=list(itertools.product(range(L),repeat=3)); at={p:i for i,p in enumerate(P)}; A=np.zeros((64,64)); F=np.zeros((256,256))
    for p in P:
        for d in range(3):
            i,j=at[p],at[p[:d]+((p[d]+1)%L,)+p[d+1:]]; s=(-1)**sum(p[:d]); A[i,j]+=s; A[j,i]-=s; F[4*i:4*i+4,4*j:4*j+4]+=five[d]; F[4*j:4*j+4,4*i:4*i+4]-=five[d].T
    print('3. closed nets of 4 each way, waves that stand still : net of step 490',slow(A),'= 4 times',slow(A)//4,'; net of step 506',slow(F),'= 4 times',slow(F)//4)
    out=[]; V=[]
    for a,b in ((1,2),(2,0),(0,1)): # direction a goes to b, and b to minus a, seen at the eight points next to a place
        Q=np.zeros((8,8))
        for i,c in enumerate(C):
            q=list(c); q[a],q[b]=c[b],c[a]; along=[d for d in range(3) if c[d]]; to=[b if d==a else a if d==b else d for d in along]; s=-1 if b in along else 1
            for x in range(len(to)):
                for y in range(x): s*=-1 if to[y]>to[x] else 1
            Q[C.index(tuple(q)),i]=s
        # which step becomes which: the table of a long wave is the sum of k_d times step d, and k turns with the net
        goes={a:(b,1),b:(a,-1)}; S=(np.eye(8)+G[b]@G[a])/2**.5; okT=all(np.allclose(Q@G[d]@Q.T,(goes.get(d,(d,1))[1])*G[goes.get(d,(d,1))[0]]) for d in range(3)); okS=all(np.allclose(S@G[d]@S.T,(goes.get(d,(d,1))[1])*G[goes.get(d,(d,1))[0]]) for d in range(3)); v=S.T@Q; V.append(v); p4=np.linalg.matrix_power
        out.append((okT,okS,all(np.allclose(v@g,g@v) for g in G),[int(round(p4(x,4)[0,0])) if np.allclose(p4(x,4),p4(x,4)[0,0]*np.eye(8)) else None for x in (Q,S,v)]))
    print('4. for each of three directions : (the net turned does to the steps what it should, the thing turned does the same, the one without the other passes all steps, [four turns of the net, of the thing, of the names])',out,'; half turns of names about two directions change places with a minus',[bool(np.allclose(x@x@y@y,-y@y@x@x)) for x,y in itertools.combinations(V,2)])
