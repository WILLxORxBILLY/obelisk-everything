"""Exact rational checks of every stated witness, by two independent routes
(direct four-replica index sum = definition; realignment Tr[(R^dag R)^2]).
Own code only. Run: python3 check_witnesses_exact.py  (writes check_witnesses_exact.log via tee)."""
import sys, os, math, json
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as Fr
from fm_core import (rho_AB_from_psi, z2_direct, z2_realign, purities, z_n3_direct,
                     renyi3_purity, parity_of)

results = {}

def basis(bits):
    return int(bits.replace(',', '').replace(' ', ''), 2)

def state(M, terms):
    """terms: dict bitstring -> integer amplitude (unnormalised)."""
    v = [0] * (2 ** M)
    for k, a in terms.items():
        v[basis(k)] = a
    return v

def invariants(psi, MA, MB, MC, n3=False):
    N = sum(a * a for a in psi)  # real integer amplitudes here
    rho, dA, dB = rho_AB_from_psi(psi, MA, MB, MC)
    Zd = z2_direct(rho, dA, dB)
    Zr = z2_realign(rho, dA, dB)
    assert Zd == Zr, (Zd, Zr)
    EA, EB, EC = purities(rho, dA, dB)
    out = dict(N=N, Z=Fr(Zd, N ** 4), EA=Fr(EA, N ** 2), EB=Fr(EB, N ** 2), EC=Fr(EC, N ** 2))
    out['ratio'] = out['Z'] / (out['EA'] * out['EB'] * out['EC'])
    out['GM2'] = -0.5 * math.log(out['ratio'])
    pars = {parity_of(i) for i, a in enumerate(psi) if a != 0}
    out['parities'] = sorted(pars)
    if n3:
        Z3 = z_n3_direct(rho, dA, dB)
        tA, tB, tAB = renyi3_purity(rho, dA, dB)
        out['Z3'] = Fr(Z3, N ** 9)
        out['trA3'] = Fr(tA, N ** 3); out['trB3'] = Fr(tB, N ** 3); out['trC3'] = Fr(tAB, N ** 3)
        r3sq = out['Z3'] ** 2 / (out['trA3'] * out['trB3'] * out['trC3']) ** 3
        out['ratio3sq'] = r3sq
        out['GM3'] = -(1.0 / 12) * math.log(r3sq)
    return out

def show(name, d):
    keys = ['parities', 'Z', 'EA', 'EB', 'EC', 'ratio', 'GM2', 'Z3', 'ratio3sq', 'GM3']
    print(f"--- {name}")
    for k in keys:
        if k in d:
            print(f"   {k:9s} = {d[k]}")

S = {}
# (1,1,1) witnesses, mode order A,B,C
S['W (1-particle Slater, odd)'] = (state(3, {'100': 1, '010': 1, '001': 1}), (1, 1, 1))
S['Bogoliubov (-|000>+|011>+|110>)/sqrt3 (even)'] = (state(3, {'000': -1, '011': 1, '110': 1}), (1, 1, 1))
S['2-fermion Slater (|011>+2|101>+2|110>)/3 (even)'] = (state(3, {'011': 1, '101': 2, '110': 2}), (1, 1, 1))
S['equal-weight dimer (|000>+|011>+|101>+|110>)/2 (even)'] = (state(3, {'000': 1, '011': 1, '101': 1, '110': 1}), (1, 1, 1))
S['biseparable Bell (|000>+|011>)/sqrt2 (even)'] = (state(3, {'000': 1, '011': 1}), (1, 1, 1))
S['product vacuum |000>'] = (state(3, {'000': 1}), (1, 1, 1))
# negative controls: parity-mixing qubit states (not admissible fermionic states)
S['CONTROL GHZ (|000>+|111>)/sqrt2 (parity-mixing)'] = (state(3, {'000': 1, '111': 1}), (1, 1, 1))
S['CONTROL gen. GHZ (|000>+2|111>)/sqrt5 (parity-mixing)'] = (state(3, {'000': 1, '111': 2}), (1, 1, 1))

for name, (psi, (MA, MB, MC)) in S.items():
    d = invariants(psi, MA, MB, MC, n3=True)
    results[name] = {k: (str(v) if isinstance(v, Fr) else v) for k, v in d.items()}
    show(name, d)

# (2,1,1) non-Gaussian witness: A = 2 modes. |00,0,0>, |01,1,0>, |10,0,1>, |11,1,1>
psi_nG = state(4, {'0000': 2, '0110': 1, '1001': 1, '1111': -1})
d = invariants(psi_nG, 2, 1, 1)
results['nonGaussian (2,1,1)'] = {k: (str(v) if isinstance(v, Fr) else v) for k, v in d.items()}
show('non-Gaussian witness (2|00,0,0>+|01,1,0>+|10,0,1>-|11,1,1>)/sqrt7 on (2,1,1)', d)

# Vacuum padding: W (odd) and Bog (even) padded with vacuum modes on min=1 partitions
def pad(psi, M, MA, MB, MC, kA, kB, kC):
    """insert kA vacuum modes after A, kB after B, kC after C (mode-grouped order kept)."""
    out = [0] * (2 ** (M + kA + kB + kC))
    for idx, a in enumerate(psi):
        if a == 0: continue
        bits = format(idx, f'0{M}b')
        A, B, C = bits[:MA], bits[MA:MA + MB], bits[MA + MB:]
        nb = A + '0' * kA + B + '0' * kB + C + '0' * kC
        out[int(nb, 2)] = a
    return out
print("--- vacuum padding (factorisation check on min=1 partitions)")
for nm, (psi, _) in [('W', S['W (1-particle Slater, odd)']), ('Bog', S['Bogoliubov (-|000>+|011>+|110>)/sqrt3 (even)'])]:
    for (kA, kB, kC) in [(1, 0, 0), (0, 1, 0), (0, 0, 1), (1, 0, 1), (2, 0, 0)]:
        pp = pad(psi, 3, 1, 1, 1, kA, kB, kC)
        dd = invariants(pp, 1 + kA, 1 + kB, 1 + kC)
        print(f"   {nm} padded to {(1+kA,1+kB,1+kC)}: Z={dd['Z']} E=({dd['EA']},{dd['EB']},{dd['EC']}) ratio={dd['ratio']} parities={dd['parities']}")
        results[f'pad {nm} {(1+kA,1+kB,1+kC)}'] = str(dd['ratio'])

# Collision 1 (manuscript Lean pair; even sector, p0=|000>, p1=|011>, p2=|101>, p3=|110>)
def even_state(n0, n1, n2, n3):
    return state(3, {'000': n0, '011': n1, '101': n2, '110': n3})
c1 = invariants(even_state(41, 37, 37, 1), 1, 1, 1)
c2 = invariants(even_state(47, 29, 29, 23), 1, 1, 1)
print("--- collision pair from manuscript (Lean witness1/witness2), amplitudes n_i/sqrt(4420)")
for nm, d in [('w1', c1), ('w2', c2)]:
    print(f"   {nm}: E=({d['EA']},{d['EB']},{d['EC']})  Z={d['Z']}  GM2={d['GM2']:.6f}")
assert (c1['EA'], c1['EB'], c1['EC']) == (c2['EA'], c2['EB'], c2['EC']) and c1['Z'] != c2['Z']
results['collision_manuscript'] = dict(E=[str(c1['EA']), str(c1['EB']), str(c1['EC'])],
                                       Z1=str(c1['Z']), Z2=str(c2['Z']))
# local parities for the pair
for nm, (n0, n1, n2, n3) in [('w1', (41, 37, 37, 1)), ('w2', (47, 29, 29, 23))]:
    p = [Fr(x * x, 4420) for x in (n0, n1, n2, n3)]
    a = p[0] + p[1] - p[2] - p[3]; b = p[0] + p[2] - p[1] - p[3]; c = p[0] + p[3] - p[1] - p[2]
    print(f"   {nm}: (a,b,c) = ({a},{b},{c}),  abc = {a*b*c}")

# GKS 2022 isospectral pair (their Eq. 23 table): W vs (|000>+sqrt2|111>)/sqrt3 -- uses sqrt2, do with sympy
import sympy as sp
def sym_invariants(amps, MA=1, MB=1, MC=1):
    psi = [sp.nsimplify(0)] * 8
    for k, a in amps.items():
        psi[basis(k)] = sp.nsimplify(a)
    N = sp.simplify(sum(sp.Abs(a) ** 2 for a in psi))
    rho, dA, dB = rho_AB_from_psi(psi, MA, MB, MC)
    rho = {k: sp.expand(v) for k, v in rho.items()}
    Z = sp.nsimplify(sp.simplify(z2_direct(rho, dA, dB) / N ** 4))
    Zr = sp.nsimplify(sp.simplify(z2_realign(rho, dA, dB) / N ** 4))
    EA, EB, EC = [sp.nsimplify(sp.simplify(e / N ** 2)) for e in purities(rho, dA, dB)]
    return Z, Zr, EA, EB, EC
print("--- GKS 2022 isospectral pair (negative control: partner superposes parities 0 and 3)")
for nm, amps in [('W', {'100': 1, '010': 1, '001': 1}), ('genGHZ (|000>+sqrt2|111>)', {'000': 1, '111': sp.sqrt(2)})]:
    Z, Zr, EA, EB, EC = sym_invariants(amps)
    assert sp.simplify(Z - Zr) == 0
    print(f"   {nm}: Z={Z}  E=({EA},{EB},{EC})  GM2={float(-sp.log(Z/(EA*EB*EC))/2):.6f}")
# Collision 2 (own, cross-sector, Gaussian on both sides): W (odd) vs even twin p=(1/2,1/6,1/6,1/6)
print("--- own exact collision: W (odd) vs its even twin with the same local parities (a,b,c)=(1/3,1/3,1/3)")
Zt, Ztr, EAt, EBt, ECt = sym_invariants({'000': sp.sqrt(3), '011': 1, '101': 1, '110': 1})
assert sp.simplify(Zt - Ztr) == 0
print(f"   even twin: Z={Zt}  E=({EAt},{EBt},{ECt})  ratio={sp.nsimplify(Zt/(EAt*EBt*ECt))}  GM2={float(-sp.log(Zt/(EAt*EBt*ECt))/2):.6f}")
results['collision_own'] = dict(W=dict(Z='1/9', E='5/9'), even_twin=dict(Z=str(Zt), E=str(EAt),
                                ratio=str(sp.nsimplify(Zt/(EAt*EBt*ECt)))))

with open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'check_witnesses_exact.json'), 'w') as f:
    json.dump(results, f, indent=1, default=str)
print("ALL EXACT ASSERTIONS PASSED")
