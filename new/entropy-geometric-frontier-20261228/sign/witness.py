"""Optimal labelled responses on the six-position star and their native tests."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import lcm
from pathlib import Path
import runpy
import sys

if not __debug__:
    raise RuntimeError("Enable assertions.")
root = Path(__file__).resolve().parent
star = runpy.run_path(str(root.parent / "reduction" / "star.py"))
half = F(1, 2)
examples = {"Flank": ("B", F(2,3)), "Lower": ("A", F(9,19)),
            "Centre": ("A", half), "Upper": ("A", F(10,19))}


def dot(x, y):
    return (x & y).bit_count() % 2


def law(branch, beta, ell=0, c=0):
    # Positive signs with exponent ell.x + c.
    t = beta/2
    q = half-t
    raw = Counter()
    for s in range(8):
        x, z = s % 4, s//4
        k = 1
        m = (0,3,2,1)[x]
        def put(w, y, v):
            assert v >= 0
            if v:
                raw[s, (y ^ (z*ell)) + 4*(w ^ dot(x,ell) ^ c)] += v
        if branch == "B":
            h = 2*((x >> 1) ^ z)
            put(1-z,h,q)
            put(z,h,t)
            put(z,h ^ k,half)
        else:
            # Interpolate from the same midpoint towards the appropriate end.
            a = 2*min(beta, 1-beta)
            put(1-z,m,a/4)
            if z == 0:
                put(z,m,3*a/4)
            else:
                for d in (1,2,3):
                    put(z,m ^ d,a/4)
            if beta < half:
                for w in range(2):
                    put(w,m ^ (w*k),(1-a)/2)
            else:
                for d in (0,1):
                    put(z,m ^ (2*z+d),(1-a)/2)
    return raw


def pack(s, t):
    # K12, K13, K14, K23, K24, K34
    return s + 8*(t >> 2) + 16*((t >> 1) & 1) + 32*(t & 1)


def audit(branch, beta, ell=0, c=0):
    table = law(branch, beta, ell, c)
    for s in range(8):
        assert sum(table[s,t] for t in range(8)) == 1
        assert sum((-1)**(t>>2)*table[s,t] for t in range(8)) == \
            beta*(-1)**((s >> 2) ^ dot(ell,s) ^ c)
    for a,b in product(range(8), repeat=2):
        if dot(a,b) == 0:
            assert sum((-1)**(dot(a,s)^dot(b,t))*w for (s,t),w in table.items()) \
                == 8*int(a == b == 0)
    # Return to the actual probe coordinates for all independent pairs.
    labels = {pack(s,t): w for (s,t),w in table.items()}
    assert len(labels) == len(table)
    for f in range(1,16):
        for g in range(1,f):
            assert sum(w for tag,w in labels.items() if star["reply"](tag,f,g)) == 4
    return labels


def build(name):
    branch, beta = examples[name]
    labels = audit(branch, beta)
    # One case per SUPPORT POINT. Integer multiples are external counts.
    n = lcm(*(x.denominator for x in labels.values()))
    numbers = [int(n*w) for w in labels.values()]
    assert sum(numbers) == 8*n
    # Reuse exactly the six four-turn generators and probe expressions.
    template = star["build"]()
    code = template[:template.index("case t1")]
    for i,probe in enumerate("pqr",1):
        turns = star["encode"](star["run"](s,probe) for s in labels)
        code += f"case t{i} = {turns}\n"
    code += template[template.index("read b12"):template.index("prove perp")]
    code += """prove perp([b12,b13,b14,b23,b24,b34])
refute perp([b12,b13,b14])
refute derive([b12,b13,b14],b23)
refute covers(b14,b23)
prove force(b14,0,b23,"free")
prove force(b14,1,b23,"free")
prove derive([b14,b23],joint)
"""
    description = "# One row per response. Conditional bias magnitude " + str(beta)
    return (description + "\n# Multiplicities for this example " +
            " ".join(map(str,numbers)) + "\n" + code), labels


def verify(name, values):
    code, labels = build(name)
    assert (root/(name+".obl")).read_text() == code
    for k, (i,j) in enumerate(star["edges"]):
        assert values["b%d%d"%(i+1,j+1)] == [(s>>k)&1 for s in labels]
    assert values["joint"] == [((s>>2)^(s>>3))&1 for s in labels]
    print("Individual six-entry readbacks", 6*len(labels), "joint", len(labels))


if __name__ == "__main__":
    for name in examples:
        code, data = build(name)
        path = root/(name+".obl")
        if sys.argv[1:] == ["--write"]:
            path.write_text(code)
        assert path.read_text() == code
        print(name, len(data), "responses, counts", code.splitlines()[1].split("example ")[1])
    for branch in ["A","B"]:
        for beta in (F(0),F(1,4),half,F(3,4),F(1)):
            for ell,c in product(range(4),range(2)):
                audit(branch,beta,ell,c)
    print("Both constructions, all eight sign choices at endpoints and midpoints")
    print("All 35 low-rank characters and all 105 independent pairs checked per law")
