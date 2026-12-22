from itertools import product
from sympy import Matrix, eye, trace, zeros

state=[
    Matrix([[-975,312,0],[-936,-624,0],[0,0,0]]),
    Matrix([[-8,-974,0],[-315,-2,624],[-936,0,0]]),
]
state=[m/1521 for m in state]
iso=Matrix.hstack(*(m.reshape(9,1) for m in state))
assert iso.T*iso==eye(2)
N={(a,b):state[a]*state[b].T for a,b in product(range(2),repeat=2)}
Nc={(a,b):state[a].T*state[b] for a,b in product(range(2),repeat=2)}
J=Matrix([
    [664200,-212544,0,-212544,576000,0,0,0,0],
    [0,0,0,793728,0,0,0,0,0],
    [224400,692982,0,-71808,-224400,-529152,0,0,0],
    [0,793728,0,0,0,0,0,0,0],
    [1240200,0,0,0,0,0,0,0,0],
    [0,-4134,-826800,0,0,0,0,0,0],
    [224400,-71808,0,692982,-224400,0,0,-529152,0],
    [0,0,0,-4134,0,0,-826800,0,0],
    [-34025,234124,0,234124,723025,2756,0,2756,551200],
])/1240200

matrix_units=[]
for i,j in product(range(3),repeat=2):
    U=zeros(3)
    U[i,j]=1
    matrix_units.append(U)
images=[J[:,i].reshape(3,3) for i in range(9)]
assert all(images[3*i+j].T==images[3*j+i] for i,j in product(range(3),repeat=2))
assert sum((images[4*i] for i in range(3)),zeros(3))==eye(3)
assert all(trace(images[k].T*N[a,b])==trace(matrix_units[k].T*Nc[a,b])
           for a,b,k in product(range(2),range(2),range(9)))
rho_b=N[0,0]+N[1,1]
rho_e=Nc[0,0]+Nc[1,1]
def pivots(A):
    assert A==A.T
    B=Matrix(A)
    ds=[]
    for i in range(A.rows):
        d=B[i,i]
        assert d>=0
        if d==0:
            assert all(B[i,j]==0 for j in range(i+1,A.rows))
        else:
            col=B[i+1:,i]
            B[i+1:,i+1:] -= col*col.T/d
        ds.append(d)
    return ds

assert all(pivots(rho_b))
assert all(pivots(rho_e))
# Block (a,b) is the operator-valued sesquilinear form on E matrices
# for an input matrix unit E_(a,b). Positive Choi certifies every reference size.
C=Matrix(18,18,lambda r,c:
         trace(matrix_units[r%9].T*Nc[r//9,c//9]*matrix_units[c%9]) -
         trace(images[r%9].T*N[r//9,c//9]*images[c%9]))
deltas=pivots(C)
assert sum(d!=0 for d in deltas)==6
print('Faithful outputs and unbiased unital adjoint-preserving signed lift verified.')
print('18-by-18 CP defect has exact LDL rank 6 and no negative pivot.')

# Choi convention is input B first, output E second.
K=Matrix([[146,92,29],[92,167,50],[29,50,77]])
Z=Matrix([
    [111,45,-27,30,50,-29],
    [45,-16,-24,156,-110,65],
    [-27,-24,-179,-109,-113,10],
    [30,156,-109,127,80,-37],
    [50,-110,-113,80,-34,90],
    [-29,65,10,-37,90,-101],
])
def entry(r,c):
    b,e=divmod(r,3)
    b2,e2=divmod(c,3)
    return (K[b,b2] if e==e2 else 0)-sum(
        N[a,a2][b,b2]*Z[3*a+e2,3*a2+e] for a,a2 in product(range(2),repeat=2))
M=Matrix(9,9,entry)
assert all(pivots(M))
lhs=trace(K)-sum(Nc[a,b][e,f]*Z[3*a+f,3*b+e]
                 for a,b,e,f in product(range(2),range(2),range(3),range(3)))
assert lhs<0
print('9-by-9 Farkas dual is positive definite and the exact affine value is',lhs)
