import numpy as np, itertools
perms=list(itertools.permutations((1,2,3)))
def null(M,tol=1e-9):
    u,s,vt=np.linalg.svd(M,full_matrices=True); r=int((s>tol).sum()); return vt[r:].T
def run(r,empty):
    K=(0,1,2,3) if empty else (1,2,3); W=list(itertools.product(K,repeat=r)); cls={}
    for w in W:
        c=min(tuple((0,)+p)[0] if False else tuple(0 if a==0 else p[a-1] for a in w) for p in perms); cls.setdefault(c,[]).append(w)
    names=list(cls); of={w:i for i,c in enumerate(names) for w in cls[c]}; n=len(names)
    def vec(seq,ring):
        v=np.zeros(n)
        for i in range(len(seq) if ring else len(seq)-r+1): v[of[tuple(seq[(i+j)%len(seq)] for j in range(r))]]+=1
        return v
    L=max(2*r,3)
    rings=np.array(sorted({tuple(vec(s,True)) for l in range(r,L+1) for s in itertools.product(K,repeat=l)}))
    triv=null(rings) if len(rings) else np.eye(n)
    rev=np.zeros((n,n))
    for i,c in enumerate(names): rev[of[c[::-1]],i]=1
    def dims(A):      # amounts h with A h = 0, modulo those that are 0 on every ring; and how many of them change sign when read backwards
        N=null(A) if len(A) else np.eye(n)
        val=rings@N; tot=np.linalg.matrix_rank(val,1e-8); odd=np.linalg.matrix_rank(rings@null(np.vstack([A,rev+np.eye(n)]) if len(A) else rev+np.eye(n)),1e-8) if null(np.vstack([A,rev+np.eye(n)]) if len(A) else rev+np.eye(n)).size else 0
        return int(tot),int(odd)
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
for r in (2,3,4): run(r,False)
for r in (2,3): run(r,True)
