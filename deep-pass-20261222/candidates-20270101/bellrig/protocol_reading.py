#!/usr/bin/env python3
"""protocol_reading.py -- concrete numbers for the section 4.1 reading in DOSSIER.md (a reading, not a
native .obl run).  Fixed case order = the n = 2 family order of check_pure.py (seed 20270101).

For each generating rule R(psi) and each state in order, compare R(psi) with the exact kernel K(psi):
  R_aff      : XOR-span of exact affine stabilizer equations                       (`other` only)
  R_core_lin : XOR-span of exact affine equations + core-only exact partial swaps  (`other` only)
  R_core_ide : + products e_u * l with affine l                                    (`other` + `change`)
  R_all_lin  : XOR-span of exact affine equations + exact partial swaps, all frames (`other` only)
Reports Determined or the least failing (state, polynomial), and the D5/F11 price of the repair by
products: the number of independent product nodes that must be added (rank difference).
Also a Force reading (F16) for the record 'origin outside the ID support' and the target
'an exact c = 1 quadratic exists', on stabilizer-free states, n = 2 and n = 3.
Run: python3 protocol_reading.py   (writes protocol_reading.log)
"""
import os
import random
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from bellcore import *  # noqa
import check_pure as cp  # noqa

LOG = []


def log(*a):
    s = " ".join(str(x) for x in a)
    print(s, flush=True)
    LOG.append(s)


def poly_str(t, n):
    """Algebraic normal form of a truth table in variables x_q, z_q (qubit q, our naming)."""
    N = 1 << (2 * n)
    coeffs = [tt_eval(t, v) for v in range(N)]
    for i in range(2 * n):                      # Moebius transform
        for v in range(N):
            if v >> i & 1:
                coeffs[v] ^= coeffs[v ^ (1 << i)]
    names = []
    for i in range(2 * n):
        if i < n:
            names.append(f"z{n - 1 - i}")
        else:
            names.append(f"x{n - 1 - (i - n)}")
    terms = []
    for m in range(N):
        if coeffs[m]:
            vs = [names[i] for i in range(2 * n) if m >> i & 1]
            terms.append("*".join(sorted(vs)) if vs else "1")
    return " + ".join(sorted(terms, key=lambda s: (len(s), s))) if terms else "0"


def sets_for(psi, n, law):
    C = cp.ctx(n)
    supp = support_mask(psi, n, law)
    stabs = stabilizer_labels(psi, n)
    K = kernel_on_support(supp, C.monos)
    e = {u: tt_from_func(lambda v, u=u: symp(u, v, n) ^ (kappa(u, n) if law == "ID" else 0), n) for u in stabs}
    E_lin = [e[u] for u in stabs]
    E_ide = [e[u] & m for u in stabs for m in C.aff]
    fam = (lambda W: [C.sW[W]]) if law == "ID" else (lambda W: C.tw[W])
    P_all = [t for W in C.subs for t in fam(W) if t & supp == 0]
    Sset = set(stabs)
    core = [W for W in C.subs if W.isdisjoint(Sset) and all(symp(w, s, n) == 0 for w in W for s in stabs)]
    P_core = [t for W in core for t in fam(W) if t & supp == 0]
    return K, {"R_aff": E_lin, "R_core_lin": E_lin + P_core, "R_core_ide": E_ide + P_core,
               "R_all_lin": E_lin + P_all}


def main():
    rng = random.Random(20270101)
    fam = cp.build_families(1, rng)   # consume the same RNG stream as check_pure.py
    fam2 = cp.build_families(2, rng)
    for law in ("ID", "CJ"):
        log(f"== n = 2, law {law}: {len(fam2)} states in check_pure.py order")
        first_fail = {}
        price = {}
        for idx, (family, name, psi, r) in enumerate(fam2):
            K, rules = sets_for(psi, 2, law)
            Ks = F2Span(K)
            for rname, gens in rules.items():
                sp = F2Span(gens)
                assert all(Ks.contains(g) for g in gens)
                if sp.rank != len(K) and rname not in first_fail:
                    witness = min(f for f in span_elements(K) if not sp.contains(f))
                    first_fail[rname] = (idx, family, name, poly_str(witness, 2))
            d = F2Span(rules["R_core_ide"]).rank - F2Span(rules["R_core_lin"]).rank
            k = F2Span(stabilizer_labels(psi, 2)).rank
            price.setdefault((k, d), 0)
            price[(k, d)] += 1
        for rname in ("R_aff", "R_core_lin", "R_core_ide", "R_all_lin"):
            if rname in first_fail:
                i, f_, nm, w = first_fail[rname]
                log(f"  {rname:11s}: Collision; least failing case = state #{i} ({f_}, {nm}); least exact "
                    f"polynomial outside the span: {w}")
            else:
                log(f"  {rname:11s}: Determined on all {len(fam2)} states")
        log("  price of the repair by products (k = stabilizer rank, d = added independent product nodes): "
            + ", ".join(f"k={k}: d={d} ({c} states)" for (k, d), c in sorted(price.items())))
        log("  (d is measured against affine equations PLUS the core-lift swaps; against affine equations alone the"
            " ideal adds k(2n-k) + k(k-1)/2 nodes = 3 for k=1 and 5 for k=2 at n = 2)")
    # Force reading on the c = 1 question
    log("== Force (F16): record r = 'origin II outside the ID support', target = 'an exact c = 1 quadratic exists',"
        " stabilizer-free pure states")
    import json
    rows = json.load(open(os.path.join(HERE, "check_pure.json")))["c1_rows"]
    for n in (2, 3):
        comp = [r for r in rows if r["n"] == n and r["origin_zero"]]
        yes = [r for r in comp if r["c1"]]
        no = [r for r in comp if not r["c1"]]
        ans = "Neither" if not comp else ("Is" if yes and not no else ("Isn't" if no and not yes else "Both"))
        log(f"  n = {n}: {len(comp)} compatible states; c = 1 in {len(yes)}, not in {len(no)} -> {ans}"
            + (f"; least yes: {yes[0]['family']} {yes[0]['state']}" if yes else "")
            + (f"; least no: {no[0]['family']} {no[0]['state']}" if no else ""))
    with open(os.path.join(HERE, "protocol_reading.log"), "w") as fh:
        fh.write("\n".join(LOG) + "\n")


if __name__ == "__main__":
    main()
