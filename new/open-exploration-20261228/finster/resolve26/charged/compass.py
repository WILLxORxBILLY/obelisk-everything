from itertools import combinations
from sympy import Matrix,eye,zeros,Rational as R
assert __debug__
pairs=list(combinations(range(4),2))
def wedge(a,b):
    return Matrix([a[i]*b[j]-a[j]*b[i] for i,j in pairs])
def obs(u):
    F=eye(4)
    F[0,0]=u[0]
    F[1:,0]=u[1:,:];F[0,1:]=u[1:,:].T
    F[1:,1:]+=u[1:,:]*u[1:,:].T/(1+u[0])
    G=eye(4);G[0,0]=-1
    assert F.T*G*F==G
    X=Matrix.hstack(*[wedge(F[:,j],u) for j in range(1,4)])
    def read(a,b):
        return Matrix([X[i,a]*X[j,b]+(X[j,a]*X[i,b] if i!=j else 0) for i,j in pq]).T
    diag=[read(i,i) for i in range(3)]
    return [read(i,j) for i,j in combinations(range(3),2)]+[diag[i]-diag[0] for i in (1,2)],sum(diag,zeros(1,21))
pq=[(i,j) for i in range(6) for j in range(i,6)]
b=zeros(1,21)
for i in range(3):b[0,pq.index((i,5-i))]=(-1)**i
ranks=[]
for j,u in enumerate([eye(4)[:,0]]+[Matrix([R(5,4)]+[R(3*int(i==h),4) for i in range(3)])for h in range(3)]+[Matrix([2,1,1,1])]):
    readings,T=obs(u)
    if j==0:rest=T
    b=Matrix.vstack(b,*readings)
    ranks.append(b.rank()-1)
ranks.append(b.col_join(rest).rank()-1)
assert ranks==[5,10,14,17,19,20]
print('Five calibrated velocities then rest trace, ranks modulo Bianchi',ranks)
