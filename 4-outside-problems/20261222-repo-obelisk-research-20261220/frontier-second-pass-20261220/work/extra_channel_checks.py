from math import log2
from sympy import Matrix, Rational, eye

m = [
    Matrix([[-975, 312, 0], [-936, -624, 0], [0, 0, 0]]),
    Matrix([[-8, -974, 0], [-315, -2, 624], [-936, 0, 0]]),
]
v = Matrix.hstack(*(a.reshape(9, 1)/1521 for a in m))
assert v.T*v == eye(2)
blocks = [[m[i].T*m[j]/1521**2 for j in range(2)] for i in range(2)]
choi_pt = Matrix.vstack(*(Matrix.hstack(*(a.T for a in row)) for row in blocks))
psi = Matrix([0,-2,3,2,0,0])
assert (psi.T*choi_pt*psi)[0] == -Rational(8772524,2313441)
rho_b = sum((a*a.T for a in m),Matrix.zeros(3))/(2*1521**2)
rho_e = sum((a.T*a for a in m),Matrix.zeros(3))/(2*1521**2)
def entropy(matrix):
    roots = [(float(x.evalf(chop=True)), count) for x, count in matrix.eigenvals().items()]
    return -sum(count * x * log2(x) for x, count in roots if x > 0)
print('Exact Stinespring normalization and NPT arithmetic verified.')
print('Coherent information at the maximally mixed input:', entropy(rho_b)-entropy(rho_e))
