"""A real link-only countermodel. Every comparison uses the same table of returns."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from base24 import *
from sympy import Matrix,eye,Rational
colors=json.load(open('../18/colors.json'))
c=dict(zip(triangles,map(int,colors['global']),strict=True))
def pauli(w):
 return Matrix(4,4,lambda i,j:(-1)**dot(int(j),w>>2)if int(i)==int(j)^(w&3)else 0)
U0=list(map(pauli,(1,4,7,13,15)))
def change():
 M={a for a in triangles if c[a]==2 and all(c[h]!=0 for h in g[a])}
 assert len(M)==15 and not M&set(Ts)
 Y=(5*U0[2]+4*U0[0])/3
 A={a:Y if a in M else U0[c[a]] for a in triangles}
 for a in triangles:
    m=A[a]
    assert m*m==U0[c[a]]**2 and m.trace()==0 and m.det()==1
    assert all(m*A[b]==-A[b]*m for b in g[a])
 w=Y*U0[0]
 assert w.trace()==Rational(16,3) and w.inv().trace()==-w.trace()
 witnesses=[]
 for t in range(1,256):
    if Q(t):continue
    a=next(a for a in sorted(M)if (a,t)in X)
    b=next(b for b in triangles if c[b]==0 and (b,t)in X)
    witnesses.append((t,a,b))
 print('changed, asymmetric grades, trace and reverse',len(M),len(witnesses),w.trace(),w.inv().trace())
 print('first witness',witnesses[0])
 # A triangle sliding forces the negative, a rebase may invert it.
 n=0;sq={a:int((A[a]**2)[0,0]) for a in triangles}
 for j,(t,u)in enumerate(E):
    if j in J:continue
    L=carried(t,u)
    def sign(a):
        if t^u not in a:return -1
        if dict(paths[a][t])[j]==dict(paths[a][u])[j]:return 1
        return sq[a]
    q={(tuple(A[a]),sign(a))for a in L}
    if any((w,-z)in q for w,z in q):n+=1
 assert n>0
 print('edges failing by equal maps with opposite transport signs',n)
if __name__=='__main__':change()
