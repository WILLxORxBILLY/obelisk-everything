#!/usr/bin/env python3
"""Adversarial checks on track5_verify.py. Scratch; adopts nothing."""
import math, os, random, sys
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from common_num import (angular_weights, twopoint_weights, apply_weights, matvec_ST,
                        norm, places, kernel_vector)

def part_sufficiency():
    n = 5; P = len(places(n)); rng = random.Random(5)
    e = [rng.random() for _ in range(P)]
    ker = kernel_vector(n, 4, 0, angular_weights)
    e2 = [a + 2.5 * b for a, b in zip(e, ker)]
    S = lambda v: apply_weights(v, n, angular_weights)
    print("ker in null(S):", norm(S(ker)))
    # (a) evolve PLACE states under the round-trip class, compare images each step
    g = 1.7; X, Y = e[:], e2[:]; worst = 0.0; worst_place0 = 0.0
    for t in range(12):
        hX = matvec_ST(S(X), n, angular_weights); hY = matvec_ST(S(Y), n, angular_weights)
        X = [g * x / (abs(x) + 1) for x in hX]; Y = [g * x / (abs(x) + 1) for x in hY]
        worst = max(worst, norm([a - b for a, b in zip(S(X), S(Y))]))
    print("round-trip class, place-state evolution, max image gap over 12 steps:", worst)
    # (b) negative control: update that is NOT a function of S e (pointwise on e)
    X, Y = e[:], e2[:]; gap = []
    for t in range(12):
        X = [g * x / (abs(x) + 1) for x in X]; Y = [g * x / (abs(x) + 1) for x in Y]
        gap.append(norm([a - b for a, b in zip(S(X), S(Y))]))
    print("negative control (pointwise update), image gap step1, step12:", gap[0], gap[-1])
    # (c) is ker in the kernel of the least-gain landing S diag(vol)?
    vol = []
    for i, j in places(n):
        vol.append((1.0 if j < i else 0.5) * ((i + 0.5) / n) / n ** 2)
    print("ker in null(S diag(vol)) [least-gain landing]:",
          norm(S([v * k for v, k in zip(vol, ker)])))

def part_D():
    sigma, dt, steps, burn = 0.35, 0.01, 6000, 2000
    for g in [-0.5, 0.0, 0.2, 0.4, 0.7]:
        Ds = []
        for seed in range(8):
            rng = random.Random(1000 + seed * 17 + int(g * 1000))
            x = 0.0; acc = 0.0; m = 0
            for t in range(steps):
                x += dt * ((g - 1) * x - x ** 3) + math.sqrt(dt) * sigma * rng.gauss(0, 1)
                if t < burn: continue
                ps = [1 / (1 + math.exp(-8 * (x + 0.02 * rng.gauss(0, 1)))) for _ in range(3)]
                mu = sum(ps) / 3; acc += sum((p - mu) ** 2 for p in ps) / 3; m += 1
            Ds.append(acc / m)
        # small-noise prediction: E[(sigmoid'(x))^2] * 0.02^2 * (2/3)
        print(f"gamma={g:5.2f} D_sigmoid={sum(Ds)/len(Ds):.6g}")
    print("D at x=0 by formula: (8*0.25)^2*0.02^2*(2/3) =", (8 * 0.25) ** 2 * 0.0004 * 2 / 3)
    sig2 = sigma ** 2
    for g in (0.4, 0.7, 0.85):
        print("OU var", g, sig2 / (2 * abs(g - 1)))

def scan(n, kind, gammas, maxit=60000, tol=1e-12):
    pls = places(n); P = len(pls)
    vol = [(1.0 if j < i else 0.5) * ((i + 0.5) / n) / n ** 2 for i, j in pls]
    W = (lambda i, j: angular_weights(i, j, n)) if kind == "shadow" else (lambda i, j: twopoint_weights(i, j, 0.5))
    cast = [list(W(i, j).items()) for i, j in pls]
    area = [((k + 0.5) / n) / n for k in range(n)]
    reach = [0.0] * n
    for x, c in enumerate(cast):
        for k, w in c: reach[k] += vol[x] * w
    out = {}
    for gamma in gammas:
        e = [gamma] * P; st = "undecided"
        for it in range(maxit):
            A = [0.0] * n
            for x in range(P):
                ex = vol[x] * e[x]
                for k, w in cast[x]: A[k] += ex * w
            s = [(A[k] / area[k]) / (A[k] / area[k] + 1) if A[k] > 0 else 0.0 for k in range(n)]
            r = [s[k] * A[k] / reach[k] for k in range(n)]
            dmax = emax = 0.0
            for x in range(P):
                h = sum(w * r[k] for k, w in cast[x]); v = gamma * h / (h + 1)
                dmax = max(dmax, abs(v - e[x])); emax = max(emax, v); e[x] = v
            if emax < 1e-9: st = "dark"; break
            if dmax < tol: st = "lit" if emax > 1e-6 else "dark"; break
        send = [sum(e[t] for t, (i, j) in enumerate(pls) if i == k) / (k + 1) for k in range(n)]
        out[gamma] = (st, it, max(range(n), key=lambda k: send[k]), max(range(n), key=lambda k: s[k]),
                      round(max(e), 3), round(min(e), 3))
        print(n, kind, gamma, out[gamma], flush=True)
    return out

if __name__ == "__main__":
    which = sys.argv[1]
    if which == "suff": part_sufficiency()
    elif which == "D": part_D()
    else:
        n = int(sys.argv[2]); kind = sys.argv[3]
        gs = [float(x) for x in sys.argv[4].split(",")]
        scan(n, kind, gs)
