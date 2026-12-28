"""Build a minimum basis of actual crossings, readable with one sign sensor."""
from collections import Counter
from contextlib import redirect_stdout
from itertools import combinations
import io
from pathlib import Path
from runpy import run_path
import sys

root = Path(__file__).resolve().parent
with redirect_stdout(io.StringIO()):
    src = run_path(root / "incidence.py")
p, signature = src["p"], src["signature"]
edge, E = p.edge, p.E
watch = [edge(0, 1)] + [edge(1, i) for i in (2, 3, 4)]
actors = [edge(0, i) for i in (2, 3, 4)]
forms = {z: [] for z in E}
triples = {z: [] for z in E}
for x, y in p.pairs:
    for a in E:
        z = p.move(x ^ y, a)
        forms[z].append(p.test(x, y, a))
        triples[z].append((x, y, a))


def label(x):
    return "".join(str(i) for i in p.V if x >> i & 1)


def rank(seq):
    return 60 - p.dim([row for z in seq for row in forms[z]])


def touches(x, y):
    return (x & y).bit_count() == 1


def visited(word):
    z = watch[0]
    for a in reversed(word):
        z = p.move(z, a)
    return z


def digest(path, text):
    if sys.argv[1:] == ["--record"]:
        path.write_text(text)
    assert path.read_text() == text


assert [visited(actors[:k]) for k in range(4)] == watch
assert [visited([a]) for a in actors] == watch[1:]
assert rank(E) == 50
for k in range(1, 4):
    counts = Counter(rank(w) for w in combinations(E, k)
                     if sum(touches(x, y) for x, y in combinations(w, 2)) >= k - 1)
    print("Connected output sets", k, "rank:frequency", sorted(counts.items()))
    assert max(counts) == rank(watch[:k]) == [22, 38, 46][k-1]

pivots = {}
chosen = []
for k, z in enumerate(watch):
    for x, y, a in triples[z]:
        candidate = signature(x, y, a)
        while candidate:
            top = candidate.bit_length()
            if top not in pivots:
                pivots[top] = candidate
                chosen.append((x, y, a, z, k))
                break
            candidate ^= pivots[top]
    assert len(chosen) == rank(watch[:k+1])
assert len(chosen) == 50
rows = [p.test(x, y, a) for x, y, a, z, k in chosen]
assert p.dim(rows) == 10
assert all(p.dim(rows[:i] + rows[i+1:]) == 11 for i in range(50))
assert sum(k for *_, k in chosen) == 44
assert sum(k > 0 for *_, k in chosen) == 28

tsv = ["x\ty\ta\toutput\tprefix_turns\tdirect_actor"]
for x, y, a, z, k in chosen:
    tsv.append("\t".join([label(x), label(y), label(a), label(z), str(k),
                           label(actors[k-1]) if k else "-"]))
digest(root / "suite.tsv", "\n".join(tsv) + "\n")
lean = ["import Signature", "", "-- Generated from suite.tsv by suite.py.",
        "namespace SuiteData", "open Turns Signs", "set_option autoImplicit false",
        "structure Test where", "  x : G", "  y : G", "  a : G", "  depth : Nat", "",
        "def checks : List Test := ["]
for x, y, a, z, k in chosen:
    names = ["edge " + " ".join(label(q)) for q in (x, y, a)]
    lean.append("  ⟨" + ", ".join(names) + f", {k}⟩,")
lean[-1] = lean[-1][:-1] + "]"
lean += ["", "theorem size : checks.length = 50 := by decide +kernel",
         "#print axioms size", "end SuiteData"]
digest(root / "SuiteData.lean", "\n".join(lean) + "\n")

print("50 tests grouped by final gap", [(label(z),sum(q[3]==z for q in chosen)) for z in watch])
print("Full dimension 10. Removing any one test leaves dimension 11.")
print("Total suffix turns per side, fixed prefixes 44, direct actors 28.")
print("PASS")
