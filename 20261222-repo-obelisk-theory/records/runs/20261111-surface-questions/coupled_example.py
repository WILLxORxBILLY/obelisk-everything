#!/usr/bin/env python3
"""A worked example for FINDINGS.md (agent-written; tracker: pending). Pure arithmetic,
standard library only, no data.

One place, one patch. The patch hardens with loss, exactly as C-045 item 1:
    d(rho)/dt = kappa * I * (1 - rho) - lam * rho          (rho = share sent back)
C-045 proves: for FIXED light I this has one rest state, reached from every start.
Here the light is not fixed. The place sends in response to what comes back, as in
C-044 (e = g(T e), no drive from inside), with a saturating response of slope gamma at 0:
    e = g(b) = gamma * b / (1 + b),   b = rho * e  (what the patch sends back),   I = e.
Nothing softens: rho only ever rises with what is taken in and decays at rate lam.

Exact rest states (by hand): rho = 0 with e = 0; and, when gamma > 1 and
(gamma - 1)^2 > 4 * lam / kappa, two more with
    e = ((gamma - 1) +/- sqrt((gamma - 1)^2 - 4 * lam / kappa)) / 2,  rho = kappa e / (kappa e + lam).
The script integrates the pair from many starts and reports where each run ends.
"""
from fractions import Fraction as F
import math

gamma, kappa, lam = 3.0, 1.0, 0.75

def g(b):
    return gamma * b / (1.0 + b)

def run(rho0, e0, steps=400000, dt=0.001, fast=20.0):
    rho, e = rho0, e0
    for _ in range(steps):
        de = fast * (g(rho * e) - e)          # the loop settles fast
        drho = kappa * e * (1.0 - rho) - lam * rho   # the patch hardens slowly, with loss
        e += dt * de
        rho += dt * drho
        e = max(e, 0.0)
        rho = min(max(rho, 0.0), 1.0)
    return rho, e

# exact rest states
disc = (gamma - 1) ** 2 - 4 * lam / kappa
print("gamma=%.2f kappa=%.2f lam=%.2f  discriminant=%.4f" % (gamma, kappa, lam, disc))
for sign in (-1, 1):
    e = ((gamma - 1) + sign * math.sqrt(disc)) / 2
    rho = kappa * e / (kappa * e + lam)
    print("exact rest: e=%.6f rho=%.6f  check e-g(rho e)=%.2e  check rate=%.2e"
          % (e, rho, e - g(rho * e), kappa * e * (1 - rho) - lam * rho))
# the same in exact rationals for the upper and middle states
for e in (F(3, 2), F(1, 2)):
    rho = e / (e + F(3, 4))
    assert e == 3 * rho * e / (1 + rho * e) and e * (1 - rho) - F(3, 4) * rho == 0
    print("exact (rational): e=%s rho=%s satisfies both equations" % (e, rho))

print("\nruns (start rho, start e) -> (end rho, end e)")
for rho0 in (0.05, 0.2, 0.35, 0.39, 0.41, 0.5, 0.8, 0.99):
    for e0 in (0.3, 2.0):
        rho, e = run(rho0, e0)
        print("  (%.2f, %.1f) -> (%.4f, %.4f)" % (rho0, e0, rho, e))

print("\ncontrol: the same patch under FIXED light I (C-045 item 1): one rest from every start")
for I in (0.5, 1.5):
    ends = []
    for rho0 in (0.0, 0.3, 0.6, 0.99):
        rho = rho0
        for _ in range(400000):
            rho += 0.001 * (kappa * I * (1 - rho) - lam * rho)
        ends.append(round(rho, 4))
    print("  I=%.1f: ends %s  (formula kappa I/(kappa I + lam) = %.4f)" % (I, ends, kappa * I / (kappa * I + lam)))
