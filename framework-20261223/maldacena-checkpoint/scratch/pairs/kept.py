# A row of places. Kinds 1,2,3 (x, y, x+y: any two are other); 0 = empty place. A move acts on two neighbouring places that hold two others, at any link, at any time, and from either side.
# Which sums over the row of an amount F(s1..sr) of r neighbouring places are kept? Sums that are 0 on every ring (total differences) do not count.
import itertools, numpy as np
def rank(M): return 0 if M.size==0 else int(np.linalg.matrix_rank(M.astype(float),tol=1e-7))
def null(M):
    w,v=np.linalg.eigh(M.T@M); return v[:,w<1e-7*max(1,w.max())]
third=lambda a,b:6-a-b
rules={f"(x,y)->({n1},{n2})":(p,q) for n1,p in (("x",0),("y",1),("x+y",2)) for n2,q in (("x",0),("y",1),("x+y",2))}
def kept(S,rule,hop,r):
    st=range(4-S,4); idx={t:i for i,t in enumerate(itertools.product(st,repeat=r))}; W=2*r
    G=np.zeros((len(idx),len(idx))); rows=[]
    for c in itertools.product(st,repeat=W):
        a,b=c[r-1],c[r]; outs=[]
        if a and b and a!=b:
            v=(a,b,third(a,b)); outs.append((v[rule[0]],v[rule[1]])); v=(b,a,third(a,b)); outs.append((v[rule[1]],v[rule[0]]))
        if hop and (a==0)!=(b==0): outs.append((b,a))
        for (p,q) in outs:
            if (p,q)==(a,b): continue
            d=c[:r-1]+(p,q)+c[r+1:]; row={}
            for i in range(1,W-r):
                row[idx[c[i:i+r]]]=row.get(idx[c[i:i+r]],0)+1; row[idx[d[i:i+r]]]=row.get(idx[d[i:i+r]],0)-1
            for i in (0,W-r):
                row[idx[c[i:i+r]]]=row.get(idx[c[i:i+r]],0)+1; row[idx[d[i:i+r]]]=row.get(idx[d[i:i+r]],0)-1
            k=[(i,v) for i,v in row.items() if v]
            for i,v in k:
                for j,u in k: G[i,j]+=v*u
    w,v=np.linalg.eigh(G); N=v[:,w<1e-6*max(1,w.max())]
    # quotient by total differences
    D=[]
    for h in itertools.product(st,repeat=r-1):
        f=np.zeros(len(idx))
        for s in st: f[idx[h+(s,)]]+=1; f[idx[(s,)+h]]-=1
        D.append(f)
    D=np.array(D).T; q=np.linalg.qr(D)[0][:,:0] if D.size==0 else np.linalg.svd(D,full_matrices=False); 
    U=q[0][:,q[1]>1e-9]; 
    R=np.zeros((len(idx),)*2)
    for t,i in idx.items(): R[idx[t[::-1]],i]=1
    P=np.zeros_like(R)
    for p in itertools.permutations((1,2,3)):
        m=(0,)+p
        for t,i in idx.items(): P[idx[tuple(m[z] for z in t)],i]+=1/6
    out=[]
    for sign in (1,-1):
        for names in (False,True):
            Q=N@N.T; X=(np.eye(len(idx))+sign*R)/2@(np.eye(len(idx)) if names else P)@N
            X=X-U@(U.T@X); out.append(rank(X))
    return out
def free(S,r):
    st=range(4-S,4); idx={t:i for i,t in enumerate(itertools.product(st,repeat=r))}; D=[]
    for h in itertools.product(st,repeat=r-1):
        f=np.zeros(len(idx))
        for s in st: f[idx[h+(s,)]]+=1; f[idx[(s,)+h]]-=1
        D.append(f)
    u,s,_=np.linalg.svd(np.array(D).T,full_matrices=False); U=u[:,s>1e-9]; X=np.zeros((len(idx),)*2)
    for t,i in idx.items():
        for p in itertools.permutations((1,2,3)):
            m=(0,)+p; X[idx[tuple(m[z] for z in t)],i]+=1/12; X[idx[tuple(m[z] for z in t[::-1])],i]-=1/12
    return rank(X-U@(U.T@X))
print("amounts WITHOUT names that change sign when the row is read backwards (not counting total differences):")
for S,n in ((3,"no empty places"),(4,"with empty places")): print("  ",n,{f"{r} neighbours":free(S,r) for r in (2,3,4)})
print("kept sums per rule, moves at any link and time, from either side: [even nameless, even, odd nameless, odd]; the length of the row counts as one")
for S,hop,t in ((3,False,"full row"),(4,True,"with empty places, things step into them")):
    print(t)
    for n,ru in rules.items(): print("  ",n,{r:kept(S,ru,hop,r) for r in ((2,3) if S==4 else (2,3,4))})
