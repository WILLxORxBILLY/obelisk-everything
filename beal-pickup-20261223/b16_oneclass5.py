"""Section 49: a one-class law at 5?  A in one class mod 5 (translate: A in 5Z); equal means up to order 6 give
S_j(B) = 0 mod 5^j (j = 1..6).  B's entries outside 5Z have class counts N_1..N_4.  The achievable
(S_1..S_6 mod 5^j, N_1..N_4 mod 5^K) form a lattice (generators: x = unit residues mod 5^6); its part with S = 0 is the
set of class-count patterns the congruences allow.  For each open length m, list the non-zero patterns with
N_1 + .. + N_4 <= m that the lattice allows.  None => at that length a partner with A in one class mod 5 has B in that
class too (not lowest form).  Usage: b16_oneclass5.py"""
import itertools, json
P, J, K = 5, 6, 8
mods = [P ** j for j in range(1, J + 1)] + [P ** K] * 4
dim = len(mods)
def reduce_basis(rows):
    # integer row echelon (Hermite-like) with column order as given
    rows = [r[:] for r in rows if any(r)]; basis = []
    for col in range(dim):
        piv = [r for r in rows if r[col] != 0]; rest = [r for r in rows if r[col] == 0]
        while len(piv) > 1:
            piv.sort(key=lambda r: abs(r[col])); p0 = piv[0]; new = [p0]
            for r in piv[1:]:
                q = r[col] // p0[col]; r2 = [a - q * b for a, b in zip(r, p0)]
                (new if r2[col] != 0 else rest).append(r2)
            piv = new
        if piv: basis.append(piv[0])
        rows = rest
    return basis
gens = []
for x in range(P ** J):
    if x % P == 0: continue
    c = x % P
    gens.append([pow(x, j, P ** j) for j in range(1, J + 1)] + [1 if c == k else 0 for k in range(1, 5)])
# incremental: fold generators in batches to keep the basis small
basis = [[mods[i] if k == i else 0 for k in range(dim)] for i in range(dim)]
for s in range(0, len(gens), 500):
    basis = reduce_basis(basis + gens[s:s + 500])
    # reduce entries modulo the moduli (the moduli rows are in the lattice)
    basis = reduce_basis(basis + [[mods[i] if k == i else 0 for k in range(dim)] for i in range(dim)])
Nrows = [r[J:] for r in basis if not any(r[:J])]               # lattice of allowed (N_1..N_4) patterns mod 5^K
NB = reduce_basis([r + [0] * 0 for r in [[0] * J + nr for nr in Nrows]])
NB = [r[J:] for r in NB]
print("allowed class-count lattice (rows, mod 5^8):", NB)
def allowed(N):
    # solve N = sum c_i NB_i (mod 5^K) with NB in echelon form over the 4 coordinates
    v = list(N)
    for r in NB:
        col = next(i for i in range(4) if r[i] != 0)
        if v[col] % r[col]: 
            # allow adding multiples of 5^K to v[col]
            g = r[col]; q = None
            for t in range(0, g):
                if (v[col] + t * P ** K) % g == 0: q = t; break
            if q is None: return False
            v[col] += q * P ** K
        k = v[col] // r[col]; v = [a - k * b for a, b in zip(v, r)]
    return all(a % P ** K == 0 for a in v)
res = {}
for m in (23, 24, 26, 30, 33, 34, 40, 47):
    found = [N for N in itertools.product(range(m + 1), repeat=4) if 0 < sum(N) <= m and allowed(N)]
    res[m] = found[:10]
    print(f"m={m}: non-zero class patterns (N_1..N_4) with sum <= m allowed by orders 1..6: {len(found)} {found[:6]}", flush=True)
json.dump({"lattice": NB, "allowed": {str(k): v for k, v in res.items()}}, open("b16_oneclass5.json", "w"), indent=1)
