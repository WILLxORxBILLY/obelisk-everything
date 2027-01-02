from spin import *
rng=np.random.default_rng(1)
# A. four cells
X=np.array([[0,1],[1,0]],complex);Z=np.diag([1.,-1]).astype(complex)
def sh(P,N): 
    U=(np.eye(2)+1j*P)/2**.5; o=np.eye(1)
    for _ in range(N): o=np.kron(o,U)
    return o
for N in(4,6):
    M=np.vstack([sh(X,N)-np.eye(2**N),sh(Z,N)-np.eye(2**N)]); s=np.linalg.svd(M,compute_uv=False); print(N,"cells: states unchanged by the shared turns by X and by Z: dimension",int((s<1e-9).sum()),"; total spin zero:",code([2]*N)[0].shape[1])
for ns in([2,2,2,2],[2,3,5,4]):
    V,JJ=code(ns); k=V.shape[1]; print("levels per vertex",ns,"code dimension",k); Ls={}
    for A in cuts(4):
        r=areaop(V,ns,A,rng); 
        if r is None: print("   cut",A,"NOT exact"); continue
        Ls[A]=r[0]; print("   cut",A,"exact two-sided recovery; areas (bits)",r[1],"= log2 of",[round(2**a,3) for a in r[1]],"; Harlow error %.0e"%r[2])
    for a,b in(((0,1),(0,3)),((0,1),(0,2)),((0,2),(0,3))):
        P,Q=[(lambda M:(M-np.trace(M)/k*np.eye(k)))(Ls[c]) for c in(a,b)]; P/=np.linalg.norm(P,2);Q/=np.linalg.norm(Q,2)
        print("   cuts",a,b,": normalised areas p,q: |pq-qp| = %.4f, |pq+qp| = %.1e"%(np.linalg.norm(com(P,Q),2),np.linalg.norm(P@Q+Q@P,2)),"; |[area,area]| = %.4f"%np.linalg.norm(com(Ls[a],Ls[b]),2))
