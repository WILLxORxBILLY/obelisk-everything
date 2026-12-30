"""Compile the two Rust 1101 decision diagrams from stdin to native .obl.

The 65-case domain includes every combination of the six half-sites on
which a return can differ from home and one impossible off-span bit.
The oracle independently enumerates the two surviving starts and returns.
"""
import json
import sys
from itertools import product

data = json.load(sys.stdin)
sites = (4, 5, 12, 13, 20, 21)
words = [sum(v << i for i, v in zip(sites, row)) for row in product([0, 1], repeat=6)] + [1]
print("# Generated from Rust checkpoints by consumer.py")
print("model Bridge { case [" + ",".join(f"w{i}" for i in range(len(words))) + "] }")

def column(name, values):
    print("read", name, "= [" + ",".join(str(int(b)) for b in values) + "]")

column("unit", [1]*len(words))
print("read zero = other(unit,unit)")
for i in range(24):
    column(f"x{i}", ((w >> i) & 1 for w in words))
column("home", (w == 0 for w in words))

# Build all output bits from the checkpoint DAG via Boolean multiplexers.
# No query values or enumeration answers are used to wire these circuits.
gates = {}
def mux(i, lo, hi):
    if lo == hi:
        return lo
    key = i, lo, hi
    if key not in gates:
        name = f"g{len(gates)}"
        print(f"read {name} = other({lo},change(x{i},other({lo},{hi})))")
        gates[key] = name
    return gates[key]

def outputs(branch):
    v, schema, width, roots, nodes = json.loads(data[branch])
    if (v, schema, width) != ("obl-joint-v1", "1101/ABC", 24) or len(roots)!=1 or roots[0][0]!=0:
        raise ValueError("wrong interface")
    values = []
    for n in nodes:
        if len(n)==2:
            c, w = map(int, n)
            if not 0 <= c < 4 or not 0 <= w < 16:
                raise ValueError("fixture exceeds bit capacity")
            values.append(["unit" if (q >> i)&1 else "zero"
                           for q, bits in [(c,2),(w,4)] for i in range(bits)])
        else:
            i, a, b = n
            values.append([mux(i, lo, hi) for lo,hi in zip(values[a], values[b])])
    for j, gate in enumerate(values[roots[0][1]]):
        print(f"read {branch}{j} = {gate}")
    print(f"read {branch}Live = other(other({branch}0,{branch}1),change({branch}0,{branch}1))")

for branch in ("reuse", "renew"):
    outputs(branch)

# Independent four-letter oracle. The unchanged owner occupies the single
# neighboring letter. Moving left by 2-j half-sites gives the suffix masks.
def joint(j):
    a = [0b11110000, 0b11100000, 0b11000000]
    return a[j] | a[2-j]<<8 | a[j]<<16

weights = [2, 0, 3]
checks = []
for branch in ("reuse", "renew"):
    hits = {word:[0,0] for word in words}
    for j in range(3):
        if joint(j) & (1<<4):
            continue
        for k in ([j] if branch=="reuse" else range(3)):
            entry = hits[joint(j) ^ joint(k)]
            entry[0] += 1
            entry[1] += weights[j] * (1 if branch=="reuse" else weights[k])
    for j in range(6):
        at, shift = (0,j) if j<2 else (1,j-2)
        column(f"expect{branch}{j}", ((hits[w][at] >> shift)&1 for w in words))
        checks.append(f"prove force(unit,1,other({branch}{j},expect{branch}{j}),0)")

print("\n".join(checks))
print("prove force(reuseLive,1,home,1)")
print('prove force(renewLive,1,home,"free")')
print("prove force(home,1,renew0,0)")
print("prove force(home,1,renew1,1)")
print("prove force(home,1,renew2,1)")
print("prove force(home,1,renew5,1)")
print("refute covers(renew0,renewLive)")
