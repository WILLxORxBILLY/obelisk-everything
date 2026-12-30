"""Emit the fixed checkpoint transducer and check all exposed wires."""
import json
from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[1] / "blueprint-width/native"))
from population import Circuit

ROWS = json.loads((HERE.parent / "evidence/rows.json").read_bytes())
if len(ROWS) != 72:
    raise ValueError("expected 72 tests")


def program():
    c = Circuit()
    c.lines = ["# Checkpoint after an earlier filter. Each case starts from an empty word.",
               "model Memory { case [" + ",".join(f"r{i}" for i in range(72)) + "] }"]
    c.column("unit", [1]*72)
    c.read("zero", "other(unit,unit)")
    tests = []

    def require(wire):
        tests.append(f"prove force(unit,1,{wire},1)")

    def inp(name, f):
        return c.column(name, (f(r) for r in ROWS))

    def integer(name, f):
        return [inp(f"{name}{i}", lambda r: (f(r) >> i) & 1) for i in range(4)]

    def gate(wire, value):
        return [c.change(wire, x) for x in value]

    def same(left, right):
        return c.all_of(c.inv(c.other(a, b)) for a, b in zip(left, right, strict=True))

    def anybit(value):
        return c.inv(c.all_of(c.inv(x) for x in value))

    even = inp("requireEven", lambda r: r[1] & 1)
    odd = inp("requireOdd", lambda r: r[1] >> 1)
    low = inp("requireLow", lambda r: r[2] == 1)
    high = inp("requireHigh", lambda r: r[2] == 2)
    askb = inp("askB", lambda r: r[3])
    c.lines.append("# Length j flips site 6 at origin l exactly when j > 6-l.")
    classes = []
    for k in range(4):
        # Each class contains the adjacent lengths 2k and 2k+1.
        w = [integer(f"weight{j}B", lambda r: r[0][j]) for j in (2*k, 2*k+1)]
        a, b = (k in (1, 2)), (k >= 2)
        past = "odd" if a != b else "even"
        keep = c.inv(even if past == "odd" else odd)
        count = gate(keep, ["zero","unit","zero","zero"])
        mass = gate(keep, c.add(*w))
        c.expose(f"n{k}B", count)
        c.expose(f"w{k}B", mass)
        # Retain the previous guard after reuse has restored the old word.
        accepted = c.inv(low if a else high)
        hit = c.other(c.change(c.inv(askb), "unit" if a else "zero"),
                      c.change(askb, "unit" if b else "zero"))
        classes.append((count, mass, accepted, hit))

    c.lines.append("# Project the four response classes through the current guard and query.")
    support = []
    for side, tag in enumerate(["yes", "no"]):
        for track, name in enumerate(["Count","Mass"]):
            result = c.sum_tree([gate(c.change(keep, hit if side == 0 else c.inv(hit)), row[track])
                                 for row in classes for keep, hit in [row[2:]]])
            c.expose(tag+name, result)
            oracle = integer(tag+name+"Wide", lambda r: r[5][side][track])
            require(same(result, oracle))
            if track == 0:
                c.read(tag+"Odd", result[0])
                support.append(c.read(tag+"Supported", anybit(result)))
    yes, no = support
    force = []
    for pos, neg, name in [(1,0,"Is"), (0,1,"Isnt"), (1,1,"Both"), (0,0,"Neither")]:
        flag = c.read("is"+name, c.change(yes if pos else c.inv(yes), no if neg else c.inv(no)))
        force.append(flag)
        tests.append(f'prove force(unit,1,{flag},"free")')
    tests.extend(["refute covers([yesMass0,yesMass1,yesMass2,yesMass3],yesSupported)",
                  "refute covers([yesOdd,noOdd],isBoth)",
                  "prove covers([yesSupported,noSupported],["+",".join(force)+"])",
                  "prove covers(["+",".join(force)+"],[yesSupported,noSupported])"])
    return "\n".join(c.lines+tests)+"\n"

def check(binary):
    f = HERE / "Memory.obl"
    if f.read_bytes() != program().encode():
        raise ValueError("source differs")
    r = json.loads(subprocess.check_output([binary, "run", f]))["payload"]["result"]
    if not r["all_satisfied"] or len(r["judgments"]) != 12:
        raise ValueError("judgments")
    v = r["values"]
    verdicts = {"Is": 0, "Isnt": 0, "Both": 0, "Neither": 0}
    for i, (weights, past, guard, probe, bins, expected) in enumerate(ROWS):
        def read(prefix):
            return sum(v[f"{prefix}{b}"][i] << b for b in range(4))

        def use(j, origins):
            return sum(l <= 6 < l+j for l in origins) % 2

        alive = [j for j in range(8) if past == 0 or past == 1+use(j, [1,3,5])]
        signatures = {}
        for j in range(8):
            key = use(j, [1,5]), use(j, [3])
            cell = signatures.setdefault(key, [0,0])
            if j in alive:
                cell[0] += 1
                cell[1] += weights[j]
        if bins != sum(n > 0 for n, _ in signatures.values()):
            raise ValueError("bins")
        for k, cell in enumerate(signatures.values()):
            if cell != [read(f"n{k}B"),read(f"w{k}B")]:
                raise ValueError((i,k))
        kept = [j for j in alive if guard == 0 or use(j,[1,5]) == guard-1]
        for side, tag in enumerate(["yes","no"]):
            hits = [j for j in kept if use(j, [[1,5],[3]][probe]) == 1-side]
            pair = [len(hits), sum(weights[j] for j in hits)]
            if pair != expected[side] or pair != [read(tag+"Count"),read(tag+"Mass")]:
                raise ValueError((i,tag))
            if v[tag+"Odd"][i] != len(hits)%2 or v[tag+"Supported"][i] != bool(hits):
                raise ValueError("count projections")
        label = ["Neither","Is","Isnt","Both"][int(expected[0][0]>0)+2*int(expected[1][0]>0)]
        if [name for name in verdicts if v["is"+name][i]] != [label]:
            raise ValueError("Force")
        verdicts[label] += 1
    print("72 cases, 288 class pairs, 144 answer pairs, 12 native judgments")
    print("Force totals", verdicts)


if __name__ == "__main__":
    if len(sys.argv)==1:
        sys.stdout.write(program())
    else:
        check(Path(sys.argv[1]).resolve())
