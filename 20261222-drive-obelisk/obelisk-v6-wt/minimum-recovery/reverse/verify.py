"""Exact finite certificates, followed by a separate numerical illustration."""
from fractions import Fraction as Q
from itertools import combinations, product
from math import log, log1p, sqrt

def vec(a,b,c,d=1):
    return tuple(Q(x,d) for x in (a,b,c))

X,Y,Z = vec(1,0,0),vec(0,1,0),vec(0,0,1)
N,S,U = vec(1,2,2,3),vec(2,1,-2,3),vec(2,-2,1,3)
def dot(x,y):
    return sum(a*b for a,b in zip(x,y))

def det(M):
    (a,b,c),(d,e,f),(g,h,i)=M
    return a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

refs=(X,Y,Z,N,S)
minors=[det(M) for M in combinations(refs,3)]
assert all(minors)
print('Ten determinants in lexicographic order:',*minors)
p,q=vec(2,-1,2,3),vec(2,-1,-2,3)
assert [abs(dot(p,r))==abs(dot(q,r)) for r in refs]==[True]*4+[False]
print('Fifth projections:',dot(p,S),dot(q,S))
pairs=[(v,X) for v in (Y,vec(0,-1,0),Z)] + [(v,Y) for v in (X,vec(-1,0,0),Z)] + [
       (v,Z) for v in (X,vec(-1,0,0),Y)] + [(S,N),(U,N)]
assert all(dot(v,n)==0 and dot(v,v)==dot(n,n)==1 for v,n in pairs)
# Subtract A_11 I, eliminating the first column in row-major ordering.
rows=[tuple(a*b for a in n for b in v)[1:]+n for v,n in pairs]
def inverse(M):
    d=len(M)
    A=[list(row)+[Q(i==j) for j in range(d)] for i,row in enumerate(M)]
    for i in range(d):
        k=next(j for j in range(i,d) if A[j][i])
        A[i],A[k]=A[k],A[i]
        A[i]=[a/A[i][i] for a in A[i]]
        for j in range(d):
            if j!=i:
                A[j]=[a-A[j][i]*b for a,b in zip(A[j],A[i])]
    return [row[d:] for row in A]

B=inverse(rows)
assert all(dot(r,c)==int(i==j) for i,r in enumerate(rows) for j,c in enumerate(zip(*B)))
print('11 unit ties verified. Reduced matrix rank 11. Inverse row norms:')
print(*(sum(map(abs,r)) for r in B))
# Exact l-infinity bound over input cube. An affine function on a cube
# attains its maximum at some vertex. Absolute readout errors are bounded by 1.
L=[[Q(0)]*11]+B
def norm(i,x):
    return sum(abs(dot(x,col[3*i:3*i+3])+col[9+i]) for col in zip(*L))
bounds=[max(norm(i,x) for x in product((-1,1),repeat=3)) for i in range(3)]
print('Uniform component bounds on the cube:',*bounds)
print('Numerical example, gamma=log(2), initial v=X, fixed reference X')
def deficit(m):
    return ((1+m)*log1p(m)+(1-m)*log1p(-m))/(2*log(2)) if m<1 else 1.
print('t   coherence   fold_bits     fixed_gap     self_gap      fixed_scale  self_scale')
for t in (0,1,2,3,4,6,8):
    a=2.**(-t)
    x,y=a/3,a*a/3
    print(f'{t}   {a/2:<11.7g} {deficit(a):.7e} {deficit(x):.7e} {deficit(y):.7e} {1/x**2:12.0f} {1/y**2:12.0f}')
    for m in (x,y):
        assert m*m/(2*log(2))*(1-1e-9)<=deficit(m)<=m*m
