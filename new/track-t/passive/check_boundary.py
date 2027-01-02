"""Independent checks via raw v6 amounts and the Legendre polynomial basis."""
from fractions import Fraction as Q
from math import lcm, comb
from wedge import H, np, here, json
from boundary import compute, height


def cramer():
    # Fixed fixture. This full-size determinant check is not used to find pivots.
    from flint import fmpz_mat
    n = 15
    h = H.Cone3D(n)
    sites = h.sites
    N = len(sites)
    pos = {u:i for i,u in enumerate(sites)}
    D = lcm(*range(1,2*n,2))
    C = fmpz_mat(N,N)
    Y = fmpz_mat(n,N)
    for (u,v),f in h.links.items():
        for x,y in ((u,v),(v,u)):
            i,j = pos[x],pos[y]
            z = D*f/h.vol[x]
            assert z.denominator==1
            C[j,i] += int(z)
            C[i,i] -= int(z)
    for k,(_,i,j) in enumerate(sites):
        Y[i,k] += 1
        Y[j,k] += 1
    # Twice the unscaled pooled amount sensor. No slow or fast graph here.
    rows = []
    for t in range(n+3):
        for i in range(n if not t else n-1):
            row = [Y[i,k] for k in range(N)]
            if t==2 and i==1:missing = row
            elif t<n+2 or i in (0,1):rows.append(row)
        Y = Y*C
    B = int(fmpz_mat(rows).det())
    assert B
    raw = []
    for j in (-2,-1):
        old = rows[j]
        rows[j] = missing
        u = int(fmpz_mat(rows).det())
        raw.append(Q(u*D**n,B))
        rows[j] = old
    out = compute(n,80)
    raw_mod = [x.numerator*pow(x.denominator,-1,2**81)%2**81 for x in raw]
    assert raw_mod==out['R'][0]
    # On densities the original read is the sum with the scaled volumes.
    # Convert twice-amount columns to density columns with multiplier 2n vol.
    cost = (abs(B)&-abs(B)).bit_length()-1-2*n
    assert cost==out['history_index_bits']
    print('15 rings, three exact signed determinants. Index',cost,'bits.')
    return dict(n=n,omit=[2,1],late=[[17,0],[17,1]],R=[str(x) for x in raw])


def legendre(n):
    import sympy as s
    x = s.Symbol('x')
    # Columns are coefficients in increasing powers of x.
    P = [s.Poly(s.legendre(j,x),x) for j in range(n+1)]
    V = s.Matrix(n,n,lambda i,j:P[j].nth(i))
    L = lcm(*range(1,2*n,2))
    c = comb(2*n,n)
    c //= c & -c
    J = s.zeros(n)
    for j in range(n):
        for k in (j-1,j+1):
            if 0<=k<n:
                v = s.Rational(2*max(j,k),2*j+1)
                J[k,j] += v
                J[j,j] -= v
    W = V.inv()
    A = V*J*W
    def dyadic(v):return v.q&(v.q-1)==0
    assert all(dyadic(v) for v in V)
    assert all(dyadic(v) for v in L*W)
    assert all(dyadic(v) for v in c*A[:,n-1])
    for j in range(n-1):
        assert A[:,j]==2*(s.eye(n)[:,j+1]-s.eye(n)[:,j])


if __name__=='__main__':
    for n in [2,3,4,5,9,15,25,33]:legendre(n)
    result=cramer()
    (here/'cramer.json').write_text(json.dumps(result,indent=1)+'\n')
