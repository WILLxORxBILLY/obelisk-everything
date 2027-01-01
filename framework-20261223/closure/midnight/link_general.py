#!/usr/bin/env python3
"""General supports: where order, refusal and backreaction come from (framework session, Jan 1, 2027). Standard library only.
Cases X = {0,1}^3 (8 cases); question bank Q = the three coordinates a, b, c and their XORs a+b, a+c, b+c, a+b+c (7 questions,
every nonzero parity; F12's S). A support is any nonempty subset of X (255). A support is a product support (message world)
when it is a subcube: the set of cases agreeing with it on its forced coordinates. Otherwise it carries a correlation
(a link: a forced parity whose parts are free). Same send rule as link_model.py."""
import itertools
X = list(range(8)); QS = [m for m in range(1, 8)]          # question = parity mask
ask = lambda q, x: bin(q & x).count('1') & 1
def force_vals(U, q): return {ask(q, x) for x in U}
def K(U): return frozenset(q for q in QS if len(force_vals(U, q)) == 1)
def val(U, q): return next(iter(force_vals(U, q)))
def restrict(R, q, v): return frozenset(x for x in R if ask(q, x) == v)
def moves(A, B):
    out = []
    for d, (S, R) in (('AB', (A, B)), ('BA', (B, A))):
        for q in K(S):
            v = val(S, q)
            if any(ask(q, x) == v for x in R): out.append((d, q, v))
    return out
def apply(A, B, m):
    d, q, v = m
    return (A, restrict(B, q, v)) if d == 'AB' else (restrict(A, q, v), B)
def productive(A, B): return [m for m in moves(A, B) if apply(A, B, m) != (A, B)]
memo = {}
def terminals(A, B):
    if (A, B) in memo: return memo[(A, B)]
    ms = productive(A, B)
    r = frozenset([(A, B)]) if not ms else frozenset().union(*(terminals(*apply(A, B, m)) for m in ms))
    memo[(A, B)] = r; return r
def subcube(U):
    cube = frozenset(x for x in X if all(((x >> i) & 1) == val(U, 1 << i) for i in range(3) if (1 << i) in K(U)))
    return cube == U
def main():
    S = [frozenset(c) for n in range(1, 9) for c in itertools.combinations(X, n)]
    assert len(S) == 255
    prod = [U for U in S if subcube(U)]
    out = [f'supports: {len(S)}; product supports (subcubes): {len(prod)}; supports carrying a link: {len(S) - len(prod)}']
    stats = {}
    for worldname, fam in (('product supports only', prod), ('all supports', S)):
        agree = conf = multi = dis = nonconf = refuse_agree = flips = 0
        for A in fam:
            for B in fam:
                T = terminals(A, B); common = bool(A & B)
                if common:
                    agree += 1; conf += len(T) == 1; multi += len(T) == 1 and len(productive(A, B)) >= 2
                    for d, q, v in [(d, q, val(Sx, q)) for d, (Sx, R) in (('AB', (A, B)), ('BA', (B, A))) for q in K(Sx)]:
                        R = B if d == 'AB' else A
                        if not any(ask(q, x) == v for x in R): refuse_agree += 1
                    pr = productive(A, B)
                    if pr and {m[0] for m in pr} == {'AB'}:
                        for m in pr:
                            a, b = apply(A, B, m)
                            if 'BA' in {x[0] for x in productive(a, b)}: flips += 1; break
                else:
                    dis += 1; nonconf += len(T) > 1
        out.append(f'{worldname}: {len(fam)**2} ordered pairs; sharing a case {agree}, of which one forced end {conf}, refusals {refuse_agree}, '
                   f'two or more productive first sends {multi}, only-A-can-give then B can give back {flips}; no common case {dis}, of which the order changes the end {nonconf}')
    # a smallest witness of order changing the end: no common case
    best = None
    for A in S:
        for B in S:
            if A & B: continue
            T = terminals(A, B)
            if len(T) > 1:
                k = (len(A) + len(B), sorted(A), sorted(B))
                if best is None or k < best[0]: best = (k, A, B, T)
    _, A, B, T = best
    out.append(f'smallest order-dependent pair: A = {sorted(A)}, B = {sorted(B)} (cases as 3-bit numbers cba); ends: ' +
               '; '.join(f'A {sorted(a)} B {sorted(b)}' for a, b in sorted(T, key=lambda t: (sorted(t[0]), sorted(t[1])))))
    # is a link needed for order dependence? count order-dependent pairs where both supports are product supports
    prodset = set(prod)
    nd_prod = sum(1 for A in prod for B in prod if not (A & B) and len(terminals(A, B)) > 1)
    nd_link = sum(1 for A in S for B in S if not (A & B) and len(terminals(A, B)) > 1 and not (A in prodset and B in prodset))
    out.append(f'order-dependent pairs with both supports product: {nd_prod}; with a link in at least one support: {nd_link}')
    return out
if __name__ == '__main__':
    print('\n'.join(main()))
