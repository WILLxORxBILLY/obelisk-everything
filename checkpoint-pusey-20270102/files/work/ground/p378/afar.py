import sys, numpy as np; sys.dont_write_bytecode=True; import StrongScan as T; d=int(sys.argv[1]); G={4:T.ONE,5:[[3,1,0,1,0],[1,2,1,0,0],[0,1,4,1,1],[1,0,1,5,0],[0,0,1,0,-3]]}[d]
V,cells,L,Q,rows=T.conditions(d,[[1 if i==j else 0 for j in range(d)] for i in range(d)]) if d<5 else (None,)*5
if d==5:
    import itertools; V=[v for v in itertools.product((0,1),repeat=5) if any(v)]; E={v:i for i,v in enumerate(V)}; cs=[]
    for p in itertools.permutations(range(5)):
        v=[(0,)*5]
        for k in p: w=list(v[-1]); w[k]+=1; v.append(tuple(w))
        cs.append([(E[T.sub(v[j],v[i])],v[i]) for i,j in itertools.combinations(range(6),2)])
    L={k:i for i,k in enumerate(sorted({T.key(x,y) for c in cs for x in c for y in c}))}
R=np.load(f'left{d}.npy'); e,U=np.linalg.eigh(R); z=int((e<1e-6).sum()); N=U[:,:z]; print('directions',d,'laws that go on',z,'; eigenvalues round the gap',[float('%.1e'%x) for x in e[z-2:z+2]])
rng=np.random.default_rng(1); ks=[rng.normal(size=d) for _ in range(40)]; hs=[(lambda m:m+m.T)(rng.normal(size=(d,d))) for _ in range(40)]; keys=list(L.items()); VA=np.array(V,float)
def energy(t):
    W=np.zeros((40,z))
    for n,(k,h) in enumerate(zip(ks,hs)):
        k=t*k/np.linalg.norm(k); q=np.einsum('ai,ij,aj->a',VA,h,VA)*np.exp(.5j*VA@k); c=np.array([(1 if x==y else 2)*(np.conj(q[x[0]])*q[y[0]]*np.exp(1j*np.dot(k,T.sub(y[1],x[1])))).real for (x,y),_ in keys]); i=np.array([j for _,j in keys]); W[n]=(c[:,None]*N[i]).sum(0)
    return W/t**2
for t in (.04,.02,.01): print('  wave',t,': sizes over k^2 of the laws that go on, sorted',[float('%.1e'%x) for x in np.linalg.svd(energy(t),compute_uv=False)[:8]])
