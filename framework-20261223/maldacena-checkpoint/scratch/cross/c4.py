from spin import *
sys.path[:0]=['../joint']; part=sys.argv[1]; rng=np.random.default_rng(4)
if part=="words":
    X=np.array([[0,1],[1,0]],complex);Z=np.diag([1.,-1]).astype(complex); k4=lambda P:np.kron(np.kron(P,P),np.kron(P,P)); W=(np.eye(16)+k4(X))@(np.eye(16)+k4(Z))/4; w,v=np.linalg.eigh(W); V=v[:,w>.5]
    print("shared WORDS only (XXXX, ZZZZ): dimension",V.shape[1]); 
    for A in((0,1),(0,2),(0,3)):
        r=analyse(cutT(V,[2]*4,A),rng,harlow=2); print("   cut",A,"exact; blocks",len(r[0]),"areas",sorted({round(a,4)+0 for *_,a in r[0]}))
    a,b=[V.conj().T@M@V for M in(np.kron(np.kron(X,X),np.eye(4)),np.kron(np.kron(np.eye(2),np.kron(Z,Z)),np.eye(2)))]; print("   reading XX on 12 and reading ZZ on 23: |ab+ba| = %.0e"%np.linalg.norm(a@b+b@a))
    for n in(2,4,8,16,32):
        d=.5*math.log2((n+1)/(n-1)); print("   levels",(n,n,n),": area about %.2f bits, |[area,area]| = %.5f"%(math.log2(n),2*d*d*3**.5/2))
else:
    sys.argv=["code4.py","1","0"]; import code4; from code4 import build,tens,least
    cf=[r for r in itertools.product((0,1),repeat=4) if sum(r)%2==0]; _,tm=build(1,0,cf); V,_=code([2]*4); Ls={}
    for A in {"a":[(0,1)],"b":[(0,3)],"c":[(0,2),(0,)]}[part]:
        T1=tens(tm,8,A).astype(complex); T2=cutT(V,[2]*4,A); T=np.einsum('abk,cdl->acbdkl',T1,T2).reshape(T1.shape[0]*T2.shape[0],-1,16); r=analyse(T,rng,harlow=1)
        L=sum(a*(Q@Q.conj().T) for Q,_,_,a in r[0]); L1=np.diag([2.*min(least(c,A)[1:]) for c in cf]); L2=areaop(V,[2]*4,A,rng)[0]
        print("stacked with the loop model, cut",A,": exact; area = least lines + spin part, error %.0e; Harlow error %.0e; areas"%(np.abs(L-np.kron(L1,np.eye(2))-np.kron(np.eye(8),L2)).max(),r[1]),sorted({round(x[3],3)+0 for x in r[0]}))
