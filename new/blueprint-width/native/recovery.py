"""Emit the native continuation test from examples/readings.rs output."""
from itertools import product
from pathlib import Path
import json
from population import Circuit

weights = [2, 0, 1, 3]
data = json.loads((Path(__file__).resolve().parents[1]/"evidence/readings.json").read_bytes())
if len(data) != 16 or any(len(row) != 4 for row in data):
    raise ValueError("expected 16 words with 4 tail pairs each")
c = Circuit()
c.lines = ["# Overlapping origins 0,1 and the retained last stop. Site zero first.",
           "model Recovery { case [" + ",".join(f"x{i}" for i in range(16)) + "] }"]
c.column("unit", [1]*16)
c.read("zero", "other(unit,unit)")
for i in range(4):
    c.column(f"y{i}", ((w >> i)&1 for w in range(16)))
c.read("p0", "y0")
c.read("p1", "other(y1,p0)")
c.read("p2", "other(y2,p1)")
c.read("consistent", "other(unit,other(y3,p2))")

# Reference bins from labelled triples; the native subtraction gets only the
# unconditional total and three single-site disagreement totals, never j.
bins = [[[0,0] for _ in weights] for _ in range(16)]
for a,b,j in product(range(4),repeat=3):
    word = 0
    for k in (a,b,j):
        for origin in (0,1):
            for i in range(k):
                word ^= 1 << (i+origin)
    bins[word][j][0] += 1
    bins[word][j][1] += weights[a]*weights[b]*weights[j]

checks = []
for col, name, bits in [(0,"n",7),(1,"mass",8)]:
    def wires(tag, vals):
        if any(v < 0 or v >= 2**bits for v in vals):
            raise ValueError(tag)
        return [c.column(f"{tag}b{i}", ((v >> i)&1 for v in vals)) for i in range(bits)]
    tails = [wires(f"{name}t{j}", [row[j][col] for row in data]) for j in range(4)]
    tails.append(["zero"]*bits)
    if col == 0:
        c.read("anyPath",c.inv(c.all_of(c.inv(bit) for bit in tails[0])))
    for j in range(4):
        z = []
        borrow = "zero"
        for x,y in zip(tails[j], tails[j+1], strict=True):
            d = c.other(x,y)
            z.append(c.other(d,borrow))
            # Borrow on 0-1, or equal inputs with an incoming borrow.
            borrow = c.other(c.change(c.inv(x),y),c.change(c.inv(d),borrow))
        c.expose(f"{name}stop{j}b",z)
        expected = wires(f"{name}oracle{j}", [row[j][col] for row in bins])
        eq = c.all_of(c.inv(c.other(a,b)) for a,b in zip(z,expected,strict=True))
        checks.append(f"prove force(unit,1,{c.change(eq,c.inv(borrow))},1)")
checks += ["prove force(unit,1,other(consistent,anyPath),0)",
           "prove covers([p0,p1,p2],[y0,y1,y2])",
           "refute covers([y0,y1,y2],consistent)",
           "prove force(consistent,1,other(y3,p2),0)"]
print("\n".join(c.lines+checks))
