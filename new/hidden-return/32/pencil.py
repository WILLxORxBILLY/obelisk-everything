"""Universal residual phase exclusion via eight rational matrix pencils."""
from chart import *
import sympy as sp
from sympy.polys.matrices import DomainMatrix
p=1009
def piv(M):
    z=M.copy()%p
    pivots=[]
    for j in range(len(M)):
        i=np.flatnonzero(z[j])
        if i.size:
            i=i[0];z[j]=z[j]*pow(int(z[j,i]),-1,p)%p
            z[j+1:]=(z[j+1:]-z[j+1:,i,None]*z[j])%p
            pivots.append(int(i))
    return pivots
def inv(M):
    n=len(M);A=np.hstack([M%p,np.eye(n,dtype=int)])
    for j in range(n):
        k=j+np.flatnonzero(A[j:,j])[0];A[[j,k]]=A[[k,j]]
        A[j]=A[j]*pow(int(A[j,j]),-1,p)%p
        t=A[:,j].copy();t[j]=0
        A=(A-t[:,None]*A[j])%p
    assert (A[:,:n]==np.eye(n)).all()
    return A[:,n:]
def analyze(a):
    A,D=pencil(a)
    cols=piv(A);assert len(cols)==96
    A=A[:,cols];D=D[:,cols]
    r=len(piv(D))
    assert DomainMatrix.from_list(D.tolist(),sp.ZZ).rank()==r
    rows=piv(A.T)
    M=inv(A[rows])@(D[rows]%p)%p
    Y=(D-A@M)%p
    stack=Y;ranks=[len(piv(Y))]
    while ranks[-1]<r:
        Y=Y@M%p
        stack=np.vstack([stack,Y])
        ranks.append(len(piv(stack)))
        assert len(ranks)<=4
    assert ranks[-1]==r
    return [a,r,ranks]
if __name__=='__main__':
    info=[analyze(a) for a in L]
    print('Pencil checks',info)
    Path('data/pencil.json').write_text(json.dumps(info)+'\n')
