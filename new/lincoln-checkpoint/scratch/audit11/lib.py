# AUDIT11 own code. A family S = meanings (closed under positive sums), B = comparison. All starts are parametrized backwards:
# take A>0 with largest eigenvalue of 2K(A) equal to 1; then z_c*x0 = A - M(A) (needs >= 0). No critical-point solving needed.
import numpy as np, itertools
def sym(r):
    def B(u,v): return sum(((u>>2*k)&1)*((v>>2*k+1)&1)+((u>>2*k+1)&1)*((v>>2*k)&1) for k in range(r))%2
    return B
def closure(gen,B):
    S=set(gen); 
    while True:
        new={u^v for u in S for v in S if B(u,v)}-S
        if not new: return sorted(S)
        S|=new
def full(r): return list(range(1,4**r)), sym(r)
def edges(n):
    # marks 0..n-1, edge = bitmask; B = overlap mod 2
    return [ (1<<i)|(1<<j) for i in range(n) for j in range(i)], lambda u,v: bin(u&v).count('1')%2
def quad(r,eps):
    B=sym(r)
    def q(u):
        s=sum(((u>>2*k)&1)*((u>>2*k+1)&1) for k in range(r))
        if eps<0: s+=(u&1)+((u>>1)&1)
        return s%2
    return [u for u in range(1,4**r) if q(u)],B
class Fam:
    def __init__(s,S,B):
        s.S=list(S); s.B=B; s.ix={m:i for i,m in enumerate(s.S)}; n=s.n=len(s.S)
        s.adj=np.array([[B(u,v) for v in s.S] for u in s.S])
        s.sum=np.array([[s.ix.get(u^v,-1) for v in s.S] for u in s.S])
        assert ((s.adj==0)|(s.sum>=0)).all(),'not closed'
    def K(s,y): return np.where(s.adj==1,np.asarray(y)[s.sum],0.0)
    def M(s,y): return s.K(y)@np.asarray(y)
    def crit_from_dir(s,A):
        """scale A so that top eigenvalue of 2K(A) is 1; return A, x0 (times z_c), v"""
        e,V=np.linalg.eigh(2*s.K(A)); A=np.asarray(A)/e[-1]; v=np.abs(V[:,-1]); return A,A-s.M(A),v/v.sum()
    def solve(s,x0,tol=1e-15):
        """critical point for a given start by Newton on (A,v,z): 2K(A)v=v, A=z x0+M(A), |v|=1. Returns z,A,v"""
        x0=np.asarray(x0,float); n=s.n; I=np.eye(n)
        def A_of(z):
            x=np.zeros(n)
            for _ in range(500):
                Kx=s.K(x)
                if np.linalg.eigvalsh(2*Kx)[-1]>=1-1e-13: return None
                d=np.linalg.solve(I-2*Kx,z*x0+Kx@x-x); x=x+d
                if abs(d).max()<1e-15: return x
            return None
        lo,hi=0,1/(2*max(x0))*1.000001
        for _ in range(30):
            m=(lo+hi)/2
            if A_of(m) is None: hi=m
            else: lo=m
        z=lo; A=A_of(lo); v=np.abs(np.linalg.eigh(2*s.K(A))[1][:,-1])
        for _ in range(60):
            F=np.concatenate([A-z*x0-s.M(A),2*s.K(A)@v-v,[v@v-1]])
            J=np.zeros((2*n+1,2*n+1)); J[:n,:n]=I-2*s.K(A); J[:n,-1]=-x0; J[n:2*n,:n]=2*s.K(v); J[n:2*n,n:2*n]=2*s.K(A)-I; J[2*n,n:2*n]=2*v
            d=np.linalg.lstsq(J,-F,rcond=None)[0]; A=A+d[:n]; v=v+d[n:2*n]; z=z+d[-1]
            if abs(d).max()<1e-14: break
        return z,A,v/v.sum()
FAMS={}
S,B=full(1); FAMS['full3']=Fam(S,B)
S,B=full(2); FAMS['full15']=Fam(S,B)
S,B=full(3); FAMS['full63']=Fam(S,B)
for n in (5,7,9): 
    S,B=edges(n); FAMS['edges%d'%n]=Fam(S,B)
S,B=quad(3,1); FAMS['quad28']=Fam(S,B)
S,B=quad(3,-1); FAMS['quad36']=Fam(S,B)
