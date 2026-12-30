"""Four-site replay. Give each interval only its two measured tails."""
import json
import subprocess
import sys
from itertools import product
from pathlib import Path
from two import Circuit

HERE = Path(__file__).resolve().parent
READINGS = HERE.parents[1] / "blueprint-width/evidence/readings.json"
TRACKS = [("count", 7), ("mass", 8)]  # totals over all 64 histories are 64,216


def cases():
    saved = json.loads(READINGS.read_bytes())
    weights = [2, 0, 1, 3]
    histories = []
    for a, b, j in product(range(4), repeat=3):
        # At origins 0 and 1 a nonempty length leaves only its two endpoints.
        word = 0
        for length in (a, b, j):
            word ^= 1 ^ (1 << length)
        histories.append((word, j, weights[a] * weights[b] * weights[j]))
    for word, tails in enumerate(saved):
        for subset in range(8):
            cuts = [0] + [x+1 for x in range(3) if (subset >> x) & 1] + [4]
            for a, b in zip(cuts, cuts[1:]):
                matches = [w for y, j, w in histories if y == word and a <= j < b]
                yield (f"w{word}s{subset}a{a}b{b}", tails[a],
                       tails[b] if b < 4 else [0, 0], [len(matches), sum(matches)])


def program(rows):
    c = Circuit()
    c.lines = ["# Each case is word w, site subset s, stop interval [a,b).",
               "model Blocks { case [" + ",".join(r[0] for r in rows) + "] }"]
    c.column("unit", [1] * len(rows))
    c.read("zero", "other(unit,unit)")
    checks = []
    for col, (name, bits) in enumerate(TRACKS):
        def wires(tag, idx):
            return [c.column(f"{name}{tag}{i}", ((r[idx][col] >> i) & 1 for r in rows))
                    for i in range(bits)]
        left, right = wires("Left", 1), wires("Right", 2)
        borrow, result = "zero", []
        for x, y in zip(left, right, strict=True):
            diff = c.other(x, y)
            result.append(c.other(diff, borrow))
            borrow = c.other(c.change(c.inv(x), y), c.change(c.inv(diff), borrow))
        c.expose(name, result)
        c.read(name + "Zero", c.all_of(c.inv(z) for z in result))
        ok = c.all_of(c.inv(c.other(x, y)) for x, y in zip(result, wires("Ref", 3), strict=True))
        checks.append(f"prove force(unit,1,{c.change(ok, c.inv(borrow))},1)")
    checks.extend(["prove force(countZero,1,massZero,1)",
                   'prove force(massZero,1,countZero,"free")'])
    return "\n".join(c.lines + checks) + "\n"


def verify(binary, rows):
    if len(rows) != 320 or (HERE / "Blocks.obl").read_bytes() != program(rows).encode():
        raise ValueError("generated blocks differ")
    out = subprocess.check_output([binary, "run", HERE / "Blocks.obl"])
    r = json.loads(out)["payload"]["result"]
    if not r["all_satisfied"] or len(r["judgments"]) != 4:
        raise ValueError("judgments")
    values = r["values"]
    for i, (name, _, _, expected) in enumerate(rows):
        actual = [sum(values[f"{k}{b}"][i] << b for b in range(n)) for k, n in TRACKS]
        if actual != expected:
            raise ValueError((name, actual, expected))
    print("320 blocks recovered, 4 judgments satisfied")
    print("Reachable blocks with mass zero:", sum(n > 0 and m == 0 for *_, (n, m) in rows))
    print("Unreachable blocks:", sum(n == 0 for *_, (n, m) in rows))


if __name__ == "__main__":
    rows = list(cases())
    if len(sys.argv) == 1:
        sys.stdout.write(program(rows))
    else:
        verify(Path(sys.argv[1]).resolve(), rows)
