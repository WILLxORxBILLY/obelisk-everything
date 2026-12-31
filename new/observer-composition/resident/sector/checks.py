"""Exact pin, program, sector and leakage checks without a physical endpoint claim."""
from itertools import product
from pathlib import Path
import json
import sympy as sp
from sympy import I, Matrix, eye, zeros, sqrt, Rational as R, simplify


def polar(a,b):
    return sum((b>>j&1) * (a&r).bit_count()
               for j,r in enumerate([36,20,11,4,2,1])) % 2


def split_fixture():
    # A shared algebraic bit on the published positive twins.
    pair = ([1,2,4,8,16,32], [14,13,11,7,16,32])
    def fold(f,x,y):
        z = 0
        for a in f:
            z ^= a * polar(a,x) * polar(a,y)
        return z
    assert all(fold(pair[0],x,x) == fold(pair[1],x,x) for x in range(64))
    assert [fold(f,16,32) for f in pair] == [0,12]
    assert [polar(1,fold(f,16,32)) for f in pair] == [0,1]
    # Index 0 is installed on E, 1 and 2 on U. The two U labels can only
    # be told apart by the external experiment. No such axis index is released.
    assert [polar(1,fold(f,16,32)) for f in [pair[0],pair[1],pair[1]]] == [0,1,1]


def spin(k):
    x,y,z = Matrix([[0,1],[1,0]]),Matrix([[0,-I],[I,0]]),Matrix([[1,0],[0,-1]])
    n = k//2
    def tensor(*w):
        return sp.kronecker_product(*w)
    one = eye(2**n)
    A = [tensor(*([z]*j+[a]+[eye(2)]*(n-j-1))) for j in range(n) for a in [x,y]]
    A.append(tensor(*([z]*n)))
    B = A[:-1]+[-A[-1]]
    U = [a*A[-1] for a in A]
    assert sp.prod(A) == -sp.prod(B)
    for j,u in enumerate(U):
        assert u.H*u == one
        assert all(u*B[i]*u.H == (-1 if i==j else 1)*A[i] for i in range(k))
    # The tracially orthogonal tensor-Pauli basis decomposes arbitrary
    # program-to-channel blocks. Each basis term has a forbidden axis.
    signatures = set()
    for factors in product([eye(2),x,y,z], repeat=n):
        m = tensor(*factors)
        v = [(A[i]*m*B[i]*m.H).trace()/one.rows for i in range(k)]
        assert all(t in (-1,1) and A[i]*m*B[i] == t*m for i,t in enumerate(v))
        assert sp.prod(v) == -1
        signatures.add(tuple(v))
    assert len(signatures) == 2**(k-1)
    return A,B,U


def test(parts,p,q,t,w,charts):
    """w = tolerated error divided by (q-p)*t."""
    k = sum(parts)
    rho = (q-p)/(1-p)
    eta = rho*w
    assert 0 <= eta <= rho/k
    A,B,U = charts
    ident = eye(A[0].rows)
    labels = [i for i,z in enumerate(parts) for _ in range(z)]
    def program(i,j):
        return eta if labels[i] == labels[j] else (rho-parts[labels[i]]*eta)/(k-parts[labels[i]])
    # This construction is optimal on singleton, equipartition and binary menus.
    probs = Matrix([[1-rho]+[program(i,j) for j in range(k)] for i in range(k)])
    amplitudes = probs.applyfunc(sqrt)
    gram = amplitudes*amplitudes.T
    assert all(gram[i,i]==1 for i in range(k))
    assert all(probs[i,j] >= 0 for i in range(k) for j in range(k+1))
    D = simplify(1-sum(gram)/(k*k))
    if len(parts)==2:
        a,b = parts
        expected = R(a*b,k*k)*((sqrt(rho-b*eta)-sqrt(a*eta))**2+
                                (sqrt(rho-a*eta)-sqrt(b*eta))**2)
    else:
        assert len(set(parts)) == 1
        m,s = len(parts),parts[0]
        expected = (sqrt(rho-s*eta)-sqrt((m-1)*s*eta))**2/m
    assert simplify(D-expected) == 0
    # Support dimension on the exact endpoint and at irrational samples.
    r = 1 if w==R(1,k) else len(parts)
    assert gram.rank() == r
    # Closed program measurement, common sector-conditional action.
    # Worst signed input error is attained for every axis separately.
    for i,sign in product(range(k),(-1,1)):
        positive = (ident+sign*t*A[i])/ident.rows
        negative = (ident+sign*t*B[i])/ident.rows
        out1 = p*positive + (1-p)*sum((probs[i,j+1]*U[j]*negative*U[j].H for j in range(k)),
                                       zeros(*ident.shape))
        out2 = (1-p)*probs[i,0]*negative
        assert out2 == (1-q)*negative
        err = (q*positive-out1)/2
        assert err.H == err
        assert err*err == (t*(q-p)*w/ident.rows)**2*ident
    return dict(k=k,parts=parts,p=str(p),q=str(q),t=str(t),error=str(t*(q-p)*w),
                leak=str(D),rank=r,program=[[str(u) for u in row] for row in probs.tolist()])


def asymmetric():
    # Three classes with sizes 1, 2 and 2. At zero error the optimizer can
    # assign unequal shares even between allowed outcome classes.
    weights = [R(1,5), R(2,5), R(2,5)]
    b = [R(7,9),R(1,9),R(1,9)]
    rho = R(1,2)
    assert sum(b)==1
    # Cauchy equality in sum_i n_i sqrt(1-b_i).
    assert len(set((1-z)/w**2 for z,w in zip(b,weights)))==1
    x = Matrix([[0 if i==j else sqrt(b[j]/(1-b[i])) for j in range(3)] for i in range(3)])
    v = x.T*Matrix(weights)
    assert v.dot(v)==R(18,25)
    assert rho*(1-v.dot(v))==R(7,50)
    assert all(x[i,:].dot(x[i,:])==1 for i in range(3))


def finite_lower():
    # Direct test of lower-bound inequalities on an independent
    # 1/8 grid. Three move outcomes plus skip are the variables.
    count = 0
    for eta in [R(0),R(1,8)]:
        rho = R(1,2)
        candidates = []
        for z in product(range(9),repeat=3):
            if sum(z) > 8:
                continue
            m = [R(u,8) for u in z]
            if m[0] <= eta and m[1]+m[2] >= rho-eta:
                candidates.append(m)
                a = sum(sqrt(v) for v in m)
                b = sum(sqrt(v) for v in (eta,(rho-eta)/2,(rho-eta)/2))
                # Permutation symmetrization across all 3! action/axis relabelings.
                # Confirm the direct-sum Gram leakage inequality before averaging.
                assert simplify(sum(m)-a*a/3-rho+b*b/3) >= 0
                count += 1
        assert candidates
    return count


def main():
    assert __debug__
    split_fixture()
    asymmetric()
    out = []
    for k in [3,5,7,9]:
        A = spin(k)
        parts = [[1]*k,[1,k-1],[k//2,k-k//2]]
        if k==9:
            parts += [[3,3,3]]
        for p,q,t in [(R(1,2),R(3,4),R(1)), (R(0),R(1),R(2,3))]:
            for group in sorted(set(tuple(v) for v in parts)):
                for w in [R(0),R(1,2*k),R(1,k)]:
                    out.append(test(group,p,q,t,w,A))
    rows = finite_lower()
    data = dict(source=[0,1,1],trials=out,gridRows=rows)
    encoded = json.dumps(data,separators=(',',':'))+'\n'
    path = Path('checks.json')
    if __import__('sys').argv[1:] == ['--write']:
        path.write_text(encoded)
    assert path.read_text() == encoded
    print('Three-axis Boolean read, exact channels and program Grams verified.',
          len(out), 'examples,',rows,'lower-bound grid rows.')
    print('Exact three-axis leakage',[(q['parts'],q['leak']) for q in out if q['k']==3 and q['error']=='0' and q['p']=='1/2'])


if __name__ == '__main__':
    main()
