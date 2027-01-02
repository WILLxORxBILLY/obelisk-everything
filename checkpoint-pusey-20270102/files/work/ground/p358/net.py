"""scratch: how the gaps of a flat closed net change when its lengths change. M[a,b] = d gap_a / d length_b"""
import numpy as np, itertools, math, time
def cubes5(s):
    """each cube cut in five cells, the colours of the cubes alternate (s even)"""
    T=[]
    for o in itertools.product(range(s),repeat=3):
        c=[tuple(np.add(o,d)) for d in itertools.product((0,1),repeat=3)]; ev=[p for p in c if sum(p)%2==0]; od=[p for p in c if sum(p)%2]; T.append(ev)
        for p in od: T.append([p]+[q for q in ev if sum(abs(np.subtract(p,q)))==1])
    return T
def cubes6(s):
    """each cube cut in six cells along its long diagonal"""
    T=[]
    for o in itertools.product(range(s),repeat=3):
        for P in itertools.permutations(range(3)):
            p=np.array(o); t=[tuple(p)]
            for d in P: p=p+np.eye(3,dtype=int)[d]; t.append(tuple(p))
            T.append(t)
    return T
def angles(L):
    """six dihedral angles of a cell from its six lengths, order 01 02 03 12 13 23"""
    pr=[(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]; D=np.zeros((4,4))
    for (i,j),l in zip(pr,L): D[i,j]=D[j,i]=l*l
    G=np.array([[(D[0,i]+D[0,j]-D[i,j])/2 for j in (1,2,3)] for i in (1,2,3)]); H=np.linalg.inv(G); B=np.zeros((4,4)); B[1:,1:]=H; B[0,1:]=-H.sum(0); B[1:,0]=-H.sum(1); B[0,0]=H.sum()
    o=[]
    for (i,j) in pr: k,l=[x for x in range(4) if x not in (i,j)]; o.append(math.acos(-B[k,l]/math.sqrt(B[k,k]*B[l,l])))
    return np.array(o)
def net(T,s,jit=0.,seed=0):
    rng=np.random.default_rng(seed); w=lambda p:tuple(int(x)%s for x in p); pos={}; E={}; R=[]; V={}
    for t in T:
        for p in t:
            if w(p) not in V: V[w(p)]=len(V); pos[w(p)]=rng.normal(size=3)*jit
    xyz=lambda p:np.array(p,float)+pos[w(p)]; rows=[]
    for t in T:
        for i,j in itertools.combinations(range(4),2):
            a,b=V[w(t[i])],V[w(t[j])]; v=xyz(t[j])-xyz(t[i]); d=tuple(np.subtract(t[j],t[i])); key=(a,b,d) if (a,d)<(b,tuple(-x for x in d)) else (b,a,tuple(-x for x in d)); vv=v if key[0]==a and key[2]==d else -v
            if key not in E: E[key]=len(E); R.append((key[0],key[1],vv))
            rows.append(E[key])
    rows=np.array(rows).reshape(len(T),6); ell=np.array([np.linalg.norm(r[2]) for r in R]); M=np.zeros((len(E),len(E))); gap=np.full(len(E),2*math.pi)
    for r in rows:
        L=ell[r]; gap[r]-=0; th=angles(L)
        for a,x in zip(r,th): gap[a]-=x
        J=np.zeros((6,6)); h=1e-5
        for k in range(6): u=L.copy(); u[k]+=h; v=L.copy(); v[k]-=h; J[:,k]=(angles(u)-angles(v))/(2*h)
        M[np.ix_(r,r)]-=J
    # moves of the points and even stretches of the whole
    D=np.zeros((len(E),3*len(V)+6)); q=0
    for e,(a,b,v) in enumerate(R):
        n=v/ell[e]; D[e,3*a:3*a+3]-=n; D[e,3*b:3*b+3]+=n; D[e,3*len(V):]=[n[0]*v[0],n[1]*v[1],n[2]*v[2],n[0]*v[1]+n[1]*v[0],n[0]*v[2]+n[2]*v[0],n[1]*v[2]+n[2]*v[1]]
    return V,R,ell,gap,M,D
if __name__=='__main__':
    for name,f,s,j in (('five cells a cube',cubes5,4,0),('five cells a cube, points moved by lot',cubes5,4,.06),('six cells a cube',cubes6,3,0),('six cells a cube, points moved by lot',cubes6,4,.06)):
        t0=time.time(); V,R,ell,gap,M,D=net(f(s),s,j,5); rk=lambda A:np.linalg.matrix_rank(A,tol=1e-6*np.linalg.norm(A,2)); print(name,': places',len(V),'links',len(R),'; largest gap',float('%.1e'%abs(gap).max()),'; M against M turned',float('%.1e'%(abs(M-M.T).max()/abs(M).max())),'; rank M',rk(M),'; moves and stretches',rk(D),'; M on them',float('%.1e'%(abs(M@D).max()/abs(M).max())),'; together all links:',rk(M)+rk(D)==len(R),round(time.time()-t0,1))
