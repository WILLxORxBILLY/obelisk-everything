"""Real 16x16 signed labels, calibrated probes and one-use readout, all exact."""
from collections import Counter
from itertools import combinations
from math import log2

from bank import B, V, axes, eta, q, span

assert __debug__
# Build a hyperbolic basis, then convert its section to the original ordered one.
pairs = []
residual = [x for x in V if x and not q(x)]
for _ in range(4):
    u,v = next((a,b) for a,b in combinations(residual,2) if B(a,b))
    pairs.append((u,v))
    residual = [x for x in residual if not (B(u,x) or B(v,x))]

X = {t:sum(B(t,v)<<i for i,(_,v) in enumerate(pairs)) for t in V}
Z = {t:sum(B(t,u)<<i for i,(u,_) in enumerate(pairs)) for t in V}


def dot(x,y):
    return (x & y).bit_count() & 1


def theta(t):
    return sum(eta(a,b)^dot(Z[a],X[b]) for a,b in combinations(axes,2)
               if a&t and b&t) % 2


D = range(16)
# J[t][i] gives the row and sign in column i.
J = {t:[(i^X[t],1-2*(theta(t)^dot(Z[t],i))) for i in D] for t in V}
for t in V:
    for u in V:
        factor = 1-2*eta(t,u)
        for i,(j,s) in enumerate(J[u]):
            k,r = J[t][j]
            assert (k,s*r*factor) == J[t^u][i]
print("Signed orthogonal representation, 65536 products, hyperbolic pairs",pairs)

# Use exactly four singular directions in each of the two specified cells.
A,C = [[s for s in span(base) if s and not q(s)][:4]
       for base in ([1,2,6,33],[9,18,97,134])]
assert all(B(x,y) for cell in (A,C) for x,y in combinations(cell,2))
assert all(not B(x,y) for x in A for y in C)
assert len(span(A+C)) == 256
assert len({tuple(B(t,s) for s in A+C) for t in V})==256


def bloch(cell):
    result = [[2*int(i==j) for j in D] for i in D]
    for x in cell:
        for j,(i,s) in enumerate(J[x]):
            result[i][j] += s
    return result


def mul(M,N):
    return [[sum(M[i][k]*N[k][j] for k in D) for j in D] for i in D]


N = mul(bloch(A),bloch(C))
assert mul(N,N) == [[16*z for z in row] for row in N]
assert all(N[i][j] == N[j][i] for i in D for j in D)
assert sum(N[i][i] for i in D)==64
avg = [[0]*16 for _ in D]
for t in V:
    Nt = [[0]*16 for _ in D]
    for i,(r,s) in enumerate(J[t]):
        for j,(c,h) in enumerate(J[t]):
            Nt[r][c] = h*s*N[i][j]
            avg[r][c] += Nt[r][c]
    for x in A+C:
        assert sum(s*Nt[j][i] for j,(i,s) in enumerate(J[x])) == 32*(1-2*B(t,x))
    # Conditional probabilities of the product POVM with t=0 input.
    overlap = sum(N[i][j]*Nt[j][i] for i in D for j in D)
    nA,nC = [sum(B(t,x) for x in cell) for cell in (A,C)]
    assert overlap == 64*(4-nA)*(4-nC)
assert all(avg[i][j]==1024*int(i==j) for i in D for j in D)
print("Calibration directions",A,C,"all 256 biases, product POVM, twirl")

# For each reference dimension m, unnormalized Bell orbit columns have
# squared norm m. Their outer products sum to 16I on the 16m space.
for m in range(1,17):
    gram = Counter()
    for t in V:
        col = [(16*i+r,s) for i,(r,s) in enumerate(J[t][:m])]
        for i,s in col:
            for j,h in col:
                gram[i,j] += s*h
    assert all(gram[i,j] == 16*int(i==j) for i in range(m*16) for j in range(m*16))
print("Bell probe dimensions 1..16 verified")
print("Accessible bits for calibrated ensemble",1.25 + .75*log2(.75) + .25*log2(.25))
