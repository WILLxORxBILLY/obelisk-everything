import itertools, random, numpy as np
exec(open('/tmp/claude-0/s/717049487620/scratchpad/audit/attack1.py').read().split("print('--- C4")[0])
rnd=random.Random(11)
def left(L,K,w,n): return sum((w(i,j)*(i.M@j.M) for i in L for j in K),np.zeros((2**n,2**n),int))
def tot(L,n): return sum((i.M for i in L),np.zeros((2**n,2**n),int))
print('=== C6: two and three pairs, right angle = trace(P T)=0')
for n in (2,):
    G=[(a,b) for a in range(2**n) for b in range(2**n) if a or b]; it=[Item(m,1,0,n) for m in G]
    z,keep,A=solve(it); N=len(it)
    sil_diff={i*N+j for i in range(N) for j in range(N) if i!=j and not B(G[i],G[j])}; same={i*N+i for i in range(N)}
    print(f'  {n} pairs: zero = all silent pairs of DIFFERENT meaning: {z==sil_diff}; a thing on its own meaning left free: {len(same-z)}; free weights in all {null(A,len(keep))}, of them positive {null(A,len(keep))-len(same-z)}')
    planes={frozenset((u,v,add(u,v))) for u in G for v in G if B(u,v)}; print('  other pairs (planes):',len(planes))
    col={p:rnd.randrange(3) for p in planes}; w=lambda i,j: col[frozenset((i.m,j.m,add(i.m,j.m)))] if B(i.m,j.m) else 0; bad=0
    for _ in range(300):
        P=rnd.choices(it,k=rnd.randint(1,5)); Q=rnd.choices(it,k=rnd.randint(1,5)); T=left(P,Q,w,n); bad+=tr(tot(P,n),T)!=0 or tr(tot(Q,n),T)!=0
    print('  random weight per plane, 300 random pairs of wholes: right-angle violations',bad)
    print('=== the literal lift of C1: the trace must be OTHER to both makers. Between signed words other = anticommute: P T + T P = 0')
    for nn in (1,2):
        GG=[(a,b) for a in range(2**nn) for b in range(2**nn) if a or b]; its=[Item(m,1,0,nn) for m in GG]; NN=len(its); R=[]
        for j in range(NN):
            for i in range(NN):
                for k in range(i,NN):
                    for side in (0,1):
                        def ac(k,i,j):
                            T=its[i].M@its[j].M if side==0 else its[j].M@its[i].M
                            return its[k].M@T+T@its[k].M
                        D=ac(k,i,j); E=ac(i,k,j) if k!=i else np.zeros_like(D)
                        for c in set(np.nonzero(D.flatten())[0])|set(np.nonzero(E.flatten())[0]):
                            r=np.zeros(NN*NN,int); a=(i*NN+j,k*NN+j) if side==0 else (j*NN+i,j*NN+k)
                            r[a[0]]+=D.flat[c]; r[a[1]]+=E.flat[c]
                            if r.any(): R.append(r)
        z2=forced_zero(R,NN*NN); kp=[p for p in range(NN*NN) if p not in z2]; A2=[r[kp] for r in R if r[kp].any()]
        posz=[p for p in kp if B(GG[p//NN],GG[p%NN])]
        print(f'  {nn} pair(s): positive pairs that may still leave a trace: {len(posz)} of {sum(B(u,v) for u in GG for v in GG)}; free weights {null(A2,len(kp))}')
    a,b_,c=Item((1,0),1,0,2),Item((0,1),1,0,2),Item((2,0),1,0,2)
    T=a.M@b_.M; P=[a,c]
    print('  smallest case: P={a,c}, Q={b}; a other b; c silent to a and b. Trace a*b. Anticommutes with total of P?',not (tot(P,2)@T+T@tot(P,2)).any(),'| right angle?',tr(tot(P,2),T)==0,'| c vs trace compare',B(c.m,add(a.m,b_.m)))
print('=== C7: a whole as F4/F8 define it: a query of queries, meaning = XOR of its parts')
M3=[(1,0),(0,1),(1,1)]; prs=list(itertools.product(M3,M3))
def xs(L):
    t=(0,0)
    for m in L: t=add(t,m)
    return t
wh=[c for k in range(1,5) for c in itertools.combinations_with_replacement(M3,k)]
def f4(w,ret=False):
    for P in wh:
        for Q in wh:
            p,q=xs(P),xs(Q)
            if not B(p,q): continue
            t=(0,0)
            for u in P:
                for v in Q:
                    if w[(u,v)]: t=add(t,add(u,v))
            if not(B(p,t) and B(q,t)): return (P,Q,p,q,t) if ret else False
    return True
ok=[t for t in itertools.product((0,1),repeat=9) if f4(dict(zip(prs,t)))]
print('  yes/no laws whose XOR-trace of two other wholes is other to both makers:',len(ok),ok)
print('  "every positive" fails first at (P,Q,P meaning,Q meaning,trace):',f4({p:B(*p) for p in prs},True))
print('  treating the whole as ONE item (F4) the trace p+q is other to both, for any w:',all(B(p,add(p,q)) and B(q,add(p,q)) for p in M3 for q in M3 if B(p,q)))
print('=== unsigned counts with each size form: which positive pairs may still act?')
for F in ((1,1,-1),(1,1,1),(-1,-1,-1)):
    f=dict(zip(M3,F)); P=list(itertools.permutations(M3,2)); R=[]
    for i,j in P:
        k=next(m for m in M3 if m not in(i,j)); r=[0]*6; r[P.index((i,j))]+=f[k]; r[P.index((k,j))]+=f[i]; R.append(r); r=[0]*6; r[P.index((i,j))]+=f[k]; r[P.index((i,k))]+=f[j]; R.append(r)
    print('  form',F,'pairs left able to act:',6-len(forced_zero(np.array(R),6)))
