"""Emit a proof of the active table from right carrying. The search is untrusted."""
import itertools
from suite import representatives, cells, fire


reps = representatives(14)
states = list(reps)
ids = range(14)
trees, proofs, initial = [".x", ".y"], [".x", ".y"], {}
for a, b in cells(states):
    i, j = states.index(a), states.index(b)
    k = states.index(fire(14, a, b))
    if reps[states[k]] == "[" + reps[a] + "," + reps[b] + "]":
        initial[i, j] = k
for (i, j), k in sorted(initial.items(), key=lambda item: item[1]):
    assert k == len(trees)
    trees.append(f"(.made {trees[i]} {trees[j]})")
    proofs.append(f"(.fire _ _ {proofs[i]} {proofs[j]} (by decide))")
assert len(trees) == 14

print("""import TwoIsForced

/-! Produced by make_rows.py. The three steps use only the original right
carrying identity. The twelve defining cells reduce by computation. -/
namespace RightTable
open TwoIsForced TwoIsForced.Reading
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 5000

inductive Tag where""")
print("  | " + " | ".join(f"t{i}" for i in ids))
print("  deriving DecidableEq\nopen Tag")
for name, ty, values in (
        ("color", "M", ["." + "xyz"[s[0]] for s in states]),
        ("phase", "Bool", [str(bool(s[1])).lower() for s in states]),
        ("head", "Bool", [str(bool(s[2])).lower() for s in states]),
        ("rep", "Th", trees)):
    print(f"\ndef {name} : Tag → {ty}")
    for i in ids:
        print(f"  | t{i} => {values[i]}")
print("\ndef pack : M → Bool → Bool → Tag")
for i, (m, b, a, made) in enumerate(states):
    if made:
        print(f"  | .{'xyz'[m]}, {str(bool(b)).lower()}, {str(bool(a)).lower()} => t{i}")
print("""
def mul (i j : Tag) : Tag :=
  pack (third (color i) (color j)) ((phase i ^^ phase j) ^^ sign (color i) (color j)) (head i)

theorem legal (i : Tag) : Made (rep i) := by
  cases i""")
for p in proofs:
    print("  · exact " + p)
print("""
def point (R : Reading) (i : Tag) := R.say (rep i)

theorem type_of (R : Reading) (i : Tag) : R.m (point R i) = color i :=
  (R.say_mean _ (legal i)).trans (by cases i <;> rfl)

def Cell (R : Reading) (i j k : Tag) :=
  R.op (point R i) (point R j) = point R k

variable {R : Reading}

theorem stepA (h : R.Carries) (i j c : Tag) {k q : Tag}
    (o : color i ≠ color j) (e : color i = color c) (ij : Cell R i j k) (jc : Cell R j c q) :
    R.op (point R i) (point R q) = R.op (point R k) (point R c) := by
  have z := lawA h (s := point R i) (t := point R j) (c := point R c)
    (by rw [type_of,type_of]; exact o) (by rw [type_of,type_of]; exact e)
  unfold Cell at ij jc
  rw [ij,jc] at z
  exact z

theorem stepB (h : R.Carries) (i j c : Tag) {k p : Tag}
    (o : color i ≠ color j) (e : color j = color c) (ij : Cell R i j k) (ic : Cell R i c p) :
    R.op (point R p) (point R j) = R.op (point R k) (point R c) := by
  have z := lawB h (s := point R i) (t := point R j) (c := point R c)
    (by rw [type_of,type_of]; exact o) (by rw [type_of,type_of]; exact e)
  unfold Cell at ij ic
  rw [ij,ic] at z
  exact z

theorem stepC (h : R.Carries) (i j c : Tag) {p q : Tag}
    (o : color i ≠ color j) (a : color i ≠ color c) (b : color j ≠ color c)
    (ic : Cell R i c p) (jc : Cell R j c q) :
    R.op (point R p) (point R q) = R.op (point R i) (point R j) := by
  have z := lawC h (s := point R i) (t := point R j) (c := point R c)
    (by rw [type_of,type_of]; exact o) (by rw [type_of,type_of]; exact a)
    (by rw [type_of,type_of]; exact b)
  unfold Cell at ic jc
  rw [ic,jc] at z
  exact z

def Closed (R : Reading) :=
  ∀ i j, color i ≠ color j → Cell R i j (mul i j)

theorem complete (h : R.Carries) : Closed R := by""")
known = {}


def active(i, j):
    return states[i][0] != states[j][0]


def record(i, j, k, proof):
    assert (i, j) not in known and fire(14, states[i], states[j]) == states[k]
    known[i, j] = k
    print(f"  have r{i}_{j} : Cell R t{i} t{j} t{k} := {proof}")


def turn(i, c):
    return known.get((i, c)) if active(i, c) else i


for (i, j), k in initial.items():
    record(i, j, k, "rfl")
while len(known) < 130:
    size = len(known)
    for (i, j), k in list(known.items()):
        for c in ids:
            p, q = turn(i, c), turn(j, c)
            if p is None or q is None:
                continue
            l, r = known.get((p, q)), turn(k, c)
            if (l is None) == (r is None):
                continue
            args = f"h t{i} t{j} t{c} (by decide)"
            if not active(i, c):
                eq = f"stepA {args} rfl r{i}_{j} r{j}_{c}"
            elif not active(j, c):
                eq = f"stepB {args} rfl r{i}_{j} r{i}_{c}"
            else:
                eq = f"stepC {args} (by decide) (by decide) r{i}_{c} r{j}_{c}"
            if l is None:
                rhs = f"r{k}_{c}" if active(k, c) else f"r{i}_{j}"
                record(p, q, r, f"({eq}).trans {rhs}")
            else:
                record(k, c, l, f"({eq}).symm.trans r{p}_{q}")
    assert len(known) > size
print("  intro i j\n  cases i <;> cases j")
for i, j in itertools.product(ids, repeat=2):
    print(f"  · exact fun _ => r{i}_{j}" if active(i, j) else "  · exact fun o => (o rfl).elim")
print("""
#print axioms legal
#print axioms type_of
#print axioms stepA
#print axioms stepB
#print axioms stepC
#print axioms complete
end RightTable""")
