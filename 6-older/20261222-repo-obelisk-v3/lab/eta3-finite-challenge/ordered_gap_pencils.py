"""Exact denominator-cleared complex completion for ordered q>p. No anchor inversions."""
from itertools import combinations
import sympy as s


def pencils(p,q,y,B,diag):
    k=1+p+q; gap=q-p; a=(1+k)*y; H=k+a*a
    h=s.Rational(3,2); I=s.I
    # Q_aa inverse = K/H, not K/(-H).
    K=s.Matrix([[k,a],[a,-1]]); W=B.H*K*B
    assert B.shape==(2,2) and len(diag)==4
    den=[1-p,1-q,k+p,k+q]; T=s.prod(den)*H*gap
    def cross(i,j):return (1 if i==0 else -1)*I*B[i,j]*H*gap*s.prod(den[:2*i+j]+den[2*i+j+1:])
    M=s.diag(*[T*z for z in diag]);M[0,1]=T*I*y
    for i in range(2):
        for j in range(2):M[i,j+2]=cross(i,j)
    M[2,3]=-I*W[0,1]*s.prod(den)
    for i in range(4):
        for j in range(i):M[i,j]=s.conjugate(M[j,i])
    # With T>0 both PSD constraints are equivalent including singular pivots.
    return (H,gap,*den), (W[0,0]-H*p,W[1,1]-H*q), T, (h*T*s.eye(4)+M,h*T*s.eye(4)-M)


def minors(M):
    return [s.expand_complex(M.extract(ix,ix).det()).simplify() for n in range(1,5) for ix in combinations(range(4),n)]


if __name__=='__main__':
    import runpy
    from pathlib import Path
    d=runpy.run_path(str(Path(__file__).with_name('perplexity_author_witness.py')))
    pos,eq,T,(L,U)=pencils(d['p'],d['q'],d['y'],d['B'],[0]*4)
    assert min(pos)>0 and eq==(0,0) and (L-U)/(2*T)==d['M']
    assert min(minors(L))<0 and min(minors(U))<0
    print('Passed exact forced-edge and 30-principal-minor pencil regression at original source point.')
