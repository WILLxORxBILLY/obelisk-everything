"""Emit an untrusted derivation of the 170 active cells. Lean checks it."""
import re
import suite


# Use the fourteen representatives first (2 and 3 denote direct products).
# 14 and 15 belong to the same tags but are made by other products.
reps = suite.representatives(14)
tags = list(reps)
tags += tags[2:4]
names = [f"(ordinary t{i})" for i in range(14)]
names[2:4] = ["xy", "yx"]
names.extend(["(ordinary t2)", "(ordinary t3)"])


def active(i, j):
    return tags[i][0] != tags[j][0]


def result(i, j):
    k = tags.index(suite.fire(14, tags[i], tags[j]))
    return k+12 if k in (2, 3) and max(i, j) > 1 else k


# Reserve symbols for both leaves and every product of two representatives.
values = list(range(16))
initial = {}
for i in range(14):
    for j in range(14):
        if active(i, j):
            k = result(i, j)
            if f"[{reps[tags[i]]},{reps[tags[j]]}]" == reps[tags[k]]:
                initial[i, j] = k
initial[0, 13] = 14
initial[1, 12] = 15
assert len(initial) == 14
for i in range(16):
    for j in range(16):
        if active(i, j) and (i, j) not in initial:
            initial[i, j] = len(values)
            values.append(result(i, j))
assert len(values) == 172


defs = {}
uses = set()


def have(name, statement, proof):
    assert name not in defs
    defs[name] = f"  have {name} : {statement} := {proof}"
    return name


def retain(expr):
    for key in re.findall(r"\b[evmr]\d+\b", expr):
        if key not in uses:
            uses.add(key)
            retain(defs[key])


def mo(i):
    return "M." + "xyz"[tags[values[i]][0]]


for i, name in enumerate(names):
    defs[f"v{i}"] = f"  let v{i} := value R {name}"
    have(f"m{i}", f"R.m v{i} = {mo(i)}", f"meaning R {name}")
for (i, j), k in initial.items():
    if k >= 16:
        defs[f"v{k}"] = f"  let v{k} := R.op v{i} v{j}"
        have(f"m{k}", f"R.m v{k} = {mo(k)}", f"output m{i} m{j} (by decide)")


# Each edge points to a smaller index. Record the equality on every edge.
parent = list(range(len(values)))
products = {}


def root(i):
    return i if parent[i] == i else root(parent[i])


def path(i):
    j = parent[i]
    if j == i:
        return "rfl"
    if parent[j] == j:
        return f"e{i}"
    return f"(e{i}.trans {path(j)})"


def add(i, j, k, proof):
    assert result(values[i], values[j]) == values[k]
    if (i, j) not in products:
        eq = have(f"r{len(products)}", f"R.op v{i} v{j} = v{k}", proof)
        products[i, j] = k, eq
    else:
        b, eq = products[i, j]
        u, v = root(b), root(k)
        if u == v:
            return
        term = f"(({eq}.trans {path(b)}).symm.trans (Eq.trans ({proof}) {path(k)}))"
        if u < v:
            u, v = v, u
            term += ".symm"
        have(f"e{u}", f"v{u} = v{v}", term)
        parent[u] = v


def cell(i, j):
    if (i, j) not in products:
        return None, None
    k, eq = products[i, j]
    return root(k), eq if root(k) == k else f"({eq}.trans {path(k)})"


def turn(i, c):
    if not active(values[i], c):
        return i, f"(hold m{i} m{c})"
    k, eq = cell(i, c)
    if eq is None:
        return None, None
    return k, f"(act m{i} m{c} (by decide) {eq})"


for (i, j), k in initial.items():
    add(i, j, k, "rfl")

# Congruence, then just the two seed turns, in both equality directions.
for _ in range(10):
    if all(root(i) == values[i] for i in parent):
        break
    for (i, j), (k, eq) in list(products.items()):
        add(root(i), root(j), root(k), f"adjust R.op {eq} {path(i)} {path(j)} {path(k)}")
    for (i, j), (k, eq) in list(products.items()):
        d = f"(adjust R.op {eq} {path(i)} {path(j)} {path(k)})"
        i, j, k = root(i), root(j), root(k)
        for c in (0, 1):
            p, s = turn(i, c)
            q, t = turn(j, c)
            u, w = turn(k, c)
            if s is None or t is None:
                continue
            move = f"(exchange h{c} m{i} m{j} (by decide) {d} {s} {t})"
            if w is not None:
                add(p, q, u, f"{move}.trans {w}")
            else:
                v, r = cell(p, q)
                if r is not None:
                    add(k, c, v, f"(act m{k} m{c} (by decide) (Eq.refl (R.op v{k} v{c}))).symm.trans ({move}.symm.trans {r})")
assert all(root(i) == values[i] for i in parent)

# Each step is its own small declaration. Include just the hypotheses it uses.
print("""import SeedSteps

/-! Produced by make_seed.py. The only actors used are R.X and R.Y. -/
namespace SeedSteps
open Bonus Bonus.S TwoIsForced RightTable.Tag SeedActors
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 5000""")
answers = []
order = [names.index(f"(ordinary t{i})") for i in range(14)] + [2, 3]
for i in order:
    for j in order:
        if active(i, j):
            eq = cell(i, j)[1]
            retain(eq)
            answers.append(f"  · exact fun _ => {eq}")
        else:
            answers.append("  · exact fun o => (o rfl).elim")

refs = {}


def expand(s):
    return re.sub(r"\b[evmr]\d+\b", lambda m: refs[m[0]], s)


for key, line in defs.items():
    if key not in uses:
        continue
    rest = expand(line.split(key, 1)[1])
    if key[0] == "v":
        print(f"private abbrev {key} (R : Reading){rest}")
        refs[key] = f"({key} R)"
    else:
        actors = "".join(f" (h{i} : By R R.{c})" for i,c in enumerate("XY") if f"h{i}" in rest)
        args = "".join(f" h{i}" for i in range(2) if f"h{i}" in rest)
        print(f"private theorem {key} (R : Reading){actors}{rest}")
        refs[key] = f"({key} R{args})"

print("""
theorem table {R : Reading} (h0 : By R R.X) (h1 : By R R.Y) :
    ∀ a b : S, read.m a ≠ read.m b →
      R.op (value R a) (value R b) = value R (read.op a b) := by
  intro a b
  cases a <;> (try rename_i i; cases i) <;> cases b <;> (try rename_i j; cases j)""")
print(expand("\n".join(answers)))
print("""
#print axioms table
end SeedSteps""")
