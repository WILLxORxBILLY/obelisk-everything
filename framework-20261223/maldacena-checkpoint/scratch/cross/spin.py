"""Shared-rule codes: vertex i carries a spin with n_i levels (n_i - 1 cells kept symmetric). Code = total spin zero."""
import os,sys,itertools,math; os.environ["OPENBLAS_NUM_THREADS"]="1"; sys.path[:0]=['../pool']
import numpy as np; from glue import analyse,ent,H
def J(n):
    j=(n-1)/2; m=j-np.arange(n); p=np.diag(np.sqrt(j*(j+1)-m[1:]*(m[1:]+1)),1); return [(p+p.T)/2,(p-p.T)/2j,np.diag(m).astype(complex)]
def at(op,i,ns): return np.kron(np.kron(np.eye(int(np.prod(ns[:i]))),op),np.eye(int(np.prod(ns[i+1:]))))
def code(ns):
    D=int(np.prod(ns)); C=np.zeros((D,D),complex); JJ=[[at(o,i,ns) for o in J(n)] for i,n in enumerate(ns)]
    for a in range(3): t=sum(JJ[i][a] for i in range(len(ns))); C+=t@t
    w,v=np.linalg.eigh(C); V=v[:,w<1e-9]; return V,JJ
def cutT(V,ns,A):
    k=V.shape[1]; B=[i for i in range(len(ns)) if i not in A]; T=V.reshape(*ns,k).transpose(*A,*B,len(ns)); return T.reshape(int(np.prod([ns[i] for i in A])),-1,k)
def cuts(N): return [A for r in range(1,N//2+1) for A in itertools.combinations(range(N),r) if 2*r<N or 0 in A]
def areaop(V,ns,A,rng,harlow=2):
    r=analyse(cutT(V,ns,A),rng,harlow=harlow)
    if r is None: return None
    L=sum(a*(Q@Q.conj().T) for Q,da,db,a in r[0]); return L,sorted({round(a,4)+0 for *_,a in r[0]}),r[1],[(da,db) for _,da,db,_ in r[0]]
com=lambda a,b:a@b-b@a
