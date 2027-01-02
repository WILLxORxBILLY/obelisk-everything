import numpy as np, itertools, time
rng=np.random.default_rng(1)
def box(*L,wrap=False):
    P=list(itertools.product(*map(range,L))); at={p:i for i,p in enumerate(P)}; E=[]
    for p in P:
        for d in range(len(L)):
            q=list(p); q[d]+=1
            if q[d]==L[d]:
                if not wrap: continue
                q[d]=0
            E.append((at[p],at[tuple(q)],d,p))
    return P,E
def signed(P,E,s):
    A=np.zeros((len(P),)*2)
    for (i,j,d,p),x in zip(E,s): A[i,j]=x; A[j,i]=-x
    return A
def eta(E): return [(-1)**sum(p[:d]) for i,j,d,p in E]
def w(A): return np.linalg.slogdet(np.eye(len(A))+A)[1]   # log of the number: ways = det(1+A)
def faces(P,E,s):
    at={(i,j):x for (i,j,d,p),x in zip(E,s)}; idx={p:i for i,p in enumerate(P)}; D=len(P[0]); out=[]
    for p in P:
        for a,b in itertools.combinations(range(D),2):
            q=list(p); q[a]+=1; r=list(p); r[b]+=1; t=list(q); t[b]+=1
            q,r,t=map(tuple,(q,r,t))
            if t in idx: out.append(at[idx[p],idx[q]]*at[idx[q],idx[t]]*at[idx[p],idx[r]]*at[idx[r],idx[t]])
    return out
for L in ((2,2),(2,3),(3,3),(3,4),(4,4),(6,6),(2,2,2),(2,2,3),(3,3,3),(4,4,4)):
    P,E=box(*L); s0=eta(E); A=signed(P,E,s0); best=w(A); f=faces(P,E,s0)
    K=-A@A; off=max(abs(K[i,j]) for i in range(len(P)) for j in range(len(P)) if sum(x!=y for x,y in zip(P[i],P[j]))>=2)
    m=-9; one=0
    for t in range(400):
        s=rng.choice([-1,1],size=len(E)); m=max(m,w(signed(P,E,s)))
    fl=[]
    for e in range(len(E)):
        s=list(s0); s[e]*=-1; fl.append(w(signed(P,E,s)))
    plain=w(signed(P,E,[1]*len(E)))
    # climb from random starts
    top=-9; same=0
    for t in range(12 if len(E)<60 else 3):
        s=list(rng.choice([-1,1],size=len(E))); c=w(signed(P,E,s)); go=True
        while go:
            go=False
            for e in rng.permutation(len(E)):
                s[e]*=-1; c2=w(signed(P,E,s))
                if c2>c+1e-9: c=c2; go=True
                else: s[e]*=-1
        top=max(top,c); same+=abs(c-best)<1e-7
    print(L,'faces all -1:',set(f),'| slant part of square',off,'| log ways',round(best,4),'random best',round(m,4),'climb best',round(top,4),'reached',same,'| one link turned: ratio',round(float(np.exp(max(fl)-best)),3),round(float(np.exp(min(fl)-best)),3),'| all alike',round(plain,4),flush=True)
