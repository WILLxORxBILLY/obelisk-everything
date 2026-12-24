"""Derive connectedness.  The fibre-wise requirement (every current reading leaves the next
Undetermined) creates a collision: two moments with the same reading and different next
readings.  Algorithm step 5: the least additional distinction that separates them.  Measured
in readings: the least window k such that the last k readings force the next (k = 1 is the
current reading alone, which by the requirement does not).
Part 1: for every three-turn word type with a reading that meets the requirement: window,
        F22 state count (distinct futures), U and angle, against connectedness.
Part 2: over ALL periodic binary readings (any word, any cost): which meet the requirement
        and are resolved by one additional reading (window 2)?
"""
from functools import reduce
from itertools import product, combinations
from fractions import Fraction as Fr
from math import acos, degrees
import importlib.util
spec = importlib.util.spec_from_file_location("lab", "least_and_balance.py"); lab = importlib.util.module_from_spec(spec)
import io, contextlib
src = open("least_and_balance.py").read().split('print("\\n== Part 1')[0]
exec(compile(src, "least_and_balance_defs", "exec"), lab.__dict__)

def window(p):
    s = [int(c) for c in p]; n = len(s)
    for k in range(1, n + 1):
        nxt = {}
        ok = True
        for j in range(n):
            key = tuple(s[(j - i) % n] for i in range(k))
            if nxt.setdefault(key, s[(j + 1) % n]) != s[(j + 1) % n]: ok = False; break
        if ok: return k
def states(p):                                     # distinct futures (F21/F22) of the periodic reading
    s = [int(c) for c in p]; n = len(s)
    return len({tuple(s[(j + i) % n] for i in range(n)) for j in range(n)})
def angle(p):
    s = [1 - 2 * int(c) for c in p]; n = len(s); fib = {1: [], -1: []}
    for j in range(n): fib[s[j]].append(s[(j + 1) % n])
    U = sum(Fr(len(v), n) * (1 - Fr(sum(v), len(v)) ** 2) for v in fib.values() if v)
    return U, sorted({round(degrees(acos(float(Fr(sum(v), len(v))))), 2) for v in fib.values() if v})

print("== Part 1: three-turn words that meet the fibre-wise requirement")
N, Bf = lab.make(3)
for gram in product((0, 1), repeat=3):
    if sum(gram) == 0: continue
    acts = []
    G = dict(zip(combinations(range(3), 2), gram))
    for i in range(3):
        a = 1 << (2 * i)
        for j in range(i):
            if G[(j, i)]: a |= 1 << (2 * j + 1)
        acts.append(a)
    pats = [p for p in lab.readings(acts, N, Bf) if lab.judge(p)[0]]
    con = lab.connected(gram, 3)
    for p in pats:
        U, ang = angle(p)
        print(f" comparisons {list(gram)} ({'connected' if con else 'not connected'}): reading {p}: window {window(p)} "
              f"(least added readings {window(p) - 1}), states {states(p)}, U = {U}, angle {ang}")

print("\n== Part 2: every periodic binary reading with period up to 16")
seen = set(); hits = []
for n in range(2, 17):
    for bits in product((0, 1), repeat=n):
        p = lab.canon(list(bits))
        if p in seen or len(p) != n: continue
        seen.add(p)
        if 0 < p.count("1") < n and lab.judge(p)[0] and window(p) == 2: hits.append(p)
print(f" {len(seen)} primitive readings; meeting the requirement and resolved by one added reading: {hits}")
by_w = {}
for p in seen:
    if 0 < p.count("1") < len(p) and lab.judge(p)[0]:
        by_w.setdefault(window(p), []).append(p)
print(" readings that meet the requirement, by least window:", {w: (len(v), sorted(v, key=lambda q: (len(q), q))[:4]) for w, v in sorted(by_w.items())[:4]})
