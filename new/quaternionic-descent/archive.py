"""Untwisted obstruction and relative seam replay. Run with python3 archive.py."""
from collections import Counter
from itertools import combinations_with_replacement, product
from bank import V, q, B, axes, planes, span, eta

singular = [a for a in V if a and not q(a)]
commuting = [(r, a) for r in singular for a in singular if not B(a, r)]


class Basis(dict):
    """Binary row elimination, pivoted at highest bit."""
    def add(self, row):
        while row:
            j = row.bit_length() - 1
            if j not in self:
                self[j] = row
                return True
            row ^= self[j]
        return False


def derivatives(degree):
    """Return P -> D_a P(r), one bit per formal monomial, *before* Boolean reduction."""
    mon = list(combinations_with_replacement(axes, degree))
    table = []
    for r in V:
        d = [0]
        for bit in axes:
            row = 0
            for j, m in enumerate(mon):
                power = m.count(bit)
                if power % 2 and (power == 1 or bit & r) and all(t == bit or t & r for t in m):
                    row |= 1 << j
            d.extend([s ^ row for s in d])
        table.append(d)
    basis = Basis()
    for r, a in commuting:
        basis.add(table[r][a])
    print(degree, 'degree, monomials', len(mon), 'ordered probes', len(commuting), 'rank', len(basis))
    return table, mon, basis


cubic, m3, b3 = derivatives(3)
quartic, m4, b4 = derivatives(4)
assert (len(b3), len(b4)) == (111, 202)
F = sum(1 << j for j,(i,k,l) in enumerate(m3) if i == k and (k == l or B(k,l)))
r0, a0 = next((r,a) for r,a in commuting if (F & cubic[r][a]).bit_count()%2)
print('external t F_q /2 leak at r,a', r0, a0)
assert not B(r0,a0) and r0 != a0
triple = next((a,b,c) for a,b in commuting if a < b for c in singular
              if c > b and not B(a,c) and not B(b,c) and a^b != c)
print('totally singular basis', triple)
assert len(span(triple)) == 8 and not any(map(q,span(triple)))
sectors = Counter()
for a,b,c in planes:
    rad = [r for r in singular if not (B(r,a) or B(r,b))]
    assert len(rad) == 27
    for r in rad:
        sectors[tuple(span([a,b,r]))] += 1
        assert not b4.add(quartic[a][r] ^ quartic[b][r] ^ quartic[c][r])
assert len(sectors) == 7560 and set(sectors.values()) == {4}
print(len(sectors), 'sectors, all', sum(sectors.values()), 'slant rows in abelian span')

# Coordinates g = i^x j^y z^s t^u, x,y,s,u bits in that order. The basis signs
# in the bank must be transported with the ordered products, including k=i*j.
X = range(4)
Q = range(8)
E = range(16)
def x(g): return g & 1
def y(g): return (g >> 1) & 1
def t(g): return (g >> 3) & 1
def mul(g,h):
    return g ^ h ^ ((x(g)*x(h) ^ y(g)*y(h) ^ y(g)*x(h)) << 2)
def native(g,h):
    return g ^ h ^ (eta(g&255,h&255)<<8)


def check_sector(a,b,r):
    lift = [0]
    for k in (a,b,256,r):
        lift.extend([native(g,k) for g in lift])
    assert len(set(lift)) == 16
    assert all(native(lift[g],lift[h]) == lift[mul(g,h)] for g,h in product(E, repeat=2))


a,b,_ = planes[0]
r,s = next((r,s) for r,s in commuting if r < s and not any(B(d,w) for d,w in product((a,b),(r,s))))
for z in (r,s,r^s):
    check_sector(a,b,z)
print('additivity counterexample P,r,s,r+s', (a,b), r,s,r^s)
# v6 QuaternionClass.cyc, integer signs retained. Verify in native Q8 coordinates.
cycle = [(-1,0,0,2),(-1,1,0,0),(-1,1,1,2),(1,1,2,1),(-1,1,2,2),
         (-1,1,3,2),(-1,1,4,2),(-1,1,5,2),(-1,1,6,2),(1,2,1,2),(1,2,3,1)]
def beta(g,h,k): return x(g)*x(h)*y(k)
def omega(g,h,k,l): return beta(g,h,k)*t(l)
boundary = Counter()
for n,g,h,k in cycle:
    boundary[h,k] += n
    boundary[mul(g,h),k] -= n
    boundary[g,mul(h,k)] += n
    boundary[g,h] -= n
assert not any(boundary.values())
assert sum(n*beta(g,h,k) for n,g,h,k in cycle) == -3


def slant(f,args,tau=8):
    return sum((-1)**(len(args)-i)*f(*args[:i],tau,*args[i:]) for i in range(len(args)+1))


for p in X:
    def graph(g):
        return g ^ (((g & p).bit_count()%2)<<3)
    assert all(graph(mul(g,h)) == mul(graph(g),graph(h)) for g,h in product(Q, repeat=2))
    cross = [(n,tuple(map(graph,(g,h,k)))) for n,g,h,k in cycle]
    assert sum(n*slant(omega,args) for n,args in cross)%2 == 1
    assert sum(n*slant(omega,args,4) for n,args in cross) == 0

# Marked trivializations and their translation descent, additive numerators mod 2 or 4.
def phi(g,h,m): return x(g)*x(h)*y(m)
def psi(g,h,k,m): return x(g)*x(h)*t(k)*y(m^k)
def alpha(v,g): return y(v)*x(g)
def lam(v,w,m): return y(v)*y(w)*x(m)
for g,h,k,m in product(E,E,E,X):
    assert phi(h,k,m)^phi(mul(g,h),k,m)^phi(g,mul(h,k),m)^phi(g,h,m^k) == beta(g,h,k)
    assert slant(lambda *args: psi(*args,m),(g,h)) == phi(g,h,m)
    for l in E:
        assert (psi(h,k,l,m)^psi(mul(g,h),k,l,m)^psi(g,mul(h,k),l,m)
                ^psi(g,h,mul(k,l),m)^psi(g,h,k,m^l)) == omega(g,h,k,l)
for v,w,u,m in product(X,repeat=4):
    assert lam(w,u,m)^lam(v^w,u,m)^lam(v,w^u,m)^lam(v,w,m^u) == y(v)*y(w)*x(u)
    for g in Q:
        assert (alpha(w,g)-alpha(v^w,g)+alpha(v,g))%4 == 2*(lam(v,w,m)^lam(v,w,m^g))
        for h in Q:
            assert (alpha(v,h)-alpha(v,mul(g,h))+alpha(v,g))%4 == 2*(phi(g,h,m^v)^phi(g,h,m))
print('four graph slants, marked primitives, translation obstruction verified')

# Cl1 channel recoupling and marked odd closure. H below has omitted 1/sqrt(2).
H = ((1,1),(1,-1))
for i,j in product(range(2),repeat=2):
    assert sum(H[i][k]*H[k][j] for k in range(2)) == 2*(i==j)
    assert sum(H[i][k]*(-1)**k*H[k][j] for k in range(2)) == 2*(i!=j)
for g,m in product(Q,X):
    target = m ^ (g&3)
    h = mul(g,m)
    epsilon = (-1)**(h >> 2)
    assert h&3 == target
    for k in Q:
        assert (-1)**(mul(k,h) >> 2) == (-1)**(mul(k,target) >> 2)*epsilon
    if g == 4:
        assert target == m and epsilon == -1
    if g&3:
        assert target != m
print('Cl1 harmonic change and Q8 transport sign verified')

# Independent ordinary Rep(Q8) recoupling. Entries 0,1,-1,+i,-i and all
# products/sums below are exact small Gaussian integers in Python complex.
bits = range(2)
def M(A,D):
    return tuple(tuple(sum(A[i][k]*D[k][j] for k in bits) for j in bits) for i in bits)
I = ((1,0),(0,1))
A = ((1j,0),(0,-1j))
J = ((0,1),(-1,0))
U = (I,A,J,M(A,J))
rho = U + tuple(tuple(tuple(-z for z in row) for row in d) for d in U)
assert all(M(rho[g],rho[h])==rho[mul(g,h)] for g,h in product(Q,repeat=2))
W = tuple(M(d,J) for d in U)
for a,g in product(X,Q):
    G = rho[g]
    sign = (-1)**(x(a)*y(g)+y(a)*x(g))
    Gt = tuple(zip(*G))
    assert M(M(G,W[a]),Gt) == tuple(tuple(sign*z for z in row) for row in W[a])
    assert M(G,U[a]) == tuple(tuple(sign*z for z in row) for row in M(U[a],G))
F2 = []
for a in X:
    row = []
    for b in X:
        for p,d in product(bits,repeat=2):
            overlap = sum((W[a][i][j]*U[a][k][p]).conjugate()*U[b][i][d]*W[b][j][k]
                          for i,j,k in product(bits,repeat=3))
            sign = (-1)**(1+(a!=0)+x(a)*y(b)+y(a)*x(b))
            assert overlap == sign*(p==d)
        row.append(sign)
    F2.append(row)
print('ordinary spin recoupling 2F',F2)

# Decode v6's actual integral Tor chain. Reading the Lean constants as data
# also lets us test the global cocycle (different representative, same phase).
from pathlib import Path
import re
v6 = Path(__file__).resolve().parents[2]/'2-core-and-proofs/20261222-repo-obelisk-v6'
src = (v6/'core/ObeliskV6/Bridges/QuaternionFiveClass.lean').read_text()
packed = re.findall(r'def piece\d+ : .*?:=\s*\(\[([^\]]+)\]', src)
assert len(packed)==16
bd = Counter()
active = []
count = 0
def m8(g,h):
    return mul(g%8,h%8)+8*((g//8+h//8)%8)
for piece in packed:
    for entry in piece.split(','):
        count += 1
        n = int(entry)
        sign = (-1)**(n%2)
        chain = tuple((n >> (1+6*i)) & 63 for i in range(5))
        bd[chain[1:]] += sign
        bd[chain[:-1]] -= sign
        for i in range(4):
            bd[chain[:i]+(m8(*chain[i:i+2]),)+chain[i+2:]] += sign*(-1)**(1+i)
        if chain[3]//8 + chain[4]//8 >= 8:
            active.append((sign,*(g%8 for g in chain[:3])))
assert count == 480 and not any(bd.values())
assert sum(n*beta(g,h,k) for n,g,h,k in active) == 1
def global_beta(u,v,w):
    return eta(w,u&v)  # q_i x_i^3 + B_ij x_i^2 x_j, i<j
for a,b,c in planes:
    project = (0,a,b,c)*2
    total = sum(n*global_beta(project[g],project[h],project[k]) for n,g,h,k in active)
    assert total%2 == 1
print('v6 Tor 480-term boundary zero, global carry phase negative on all',len(planes),'planes')
