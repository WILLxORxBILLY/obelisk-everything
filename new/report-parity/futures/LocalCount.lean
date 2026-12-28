import Std

/-!
Count failed tests involving exactly four given sites. Row i is the
face omitting i. Column j in that row records the sign correction on
the edge opposite j. The diagonal is unused.

In each row, separate the majority bit from the exceptional column.
Encode a constant row i by i, and an exceptional column j by j.
Each test below uses one entry from each face, so four majority bits
contribute only their common parity p.
-/
namespace LocalCount
set_option autoImplicit false
set_option maxHeartbeats 40000000
set_option maxRecDepth 50000
set_option synthInstance.maxSize 4096

def majority (x y z : Bool) := (x && y) || (y && z) || (x && z)

theorem normalizeRow : ∀ x y z : Bool,
    let m := majority x y z
    ((x ^^ m), (y ^^ m), (z ^^ m)) = (false,false,false) ∧ x = y ∧ y = z ∨
    ((x ^^ m), (y ^^ m), (z ^^ m)) = (true,false,false) ∨
    ((x ^^ m), (y ^^ m), (z ^^ m)) = (false,true,false) ∨
    ((x ^^ m), (y ^^ m), (z ^^ m)) = (false,false,true) := by decide +kernel

theorem removeMajorities : ∀ a b c d x y z w : Bool,
    ((a ^^ x) ^^ (b ^^ y) ^^ (c ^^ z) ^^ (d ^^ w)) =
      ((a ^^ b ^^ c ^^ d) ^^ x ^^ y ^^ z ^^ w) := by decide +kernel

abbrev I := Fin 4

/-- Four row codes, in order of omitted vertex. -/
def codes (a b c d : I) (i : Nat) : Nat :=
  match i with
  | 0 => a.val
  | 1 => b.val
  | 2 => c.val
  | _ => d.val

def r (a b c d : I) : Nat :=
  (a.val != 0).toNat + (b.val != 1).toNat + (c.val != 2).toNat + (d.val != 3).toNat

/-- For an unordered pair i,j, take the first expression in both
directions with weight two. Take the second expression with both
orders of the complementary pair u,v with weight four. -/
def pair (s : Nat → Nat) (p : Bool) (i j u v : Nat) : Nat :=
  let t := p ^^ (s i == j) ^^ (s j == i)
  2 * (t ^^ (s u == i) ^^ (s v == i)).toNat +
  2 * (t ^^ (s u == j) ^^ (s v == j)).toNat +
  4 * (t ^^ (s u == i) ^^ (s v == j)).toNat +
  4 * (t ^^ (s u == j) ^^ (s v == i)).toNat

def f (a b c d : I) (p : Bool) : Nat :=
  let cost := pair (codes a b c d) p
  cost 0 1 2 3 + cost 0 2 1 3 + cost 0 3 1 2 +
  cost 1 2 0 3 + cost 1 3 0 2 + cost 2 3 0 1

def chooseTwo (n : Nat) := n * (n - 1) / 2

/-- All 4^4 × 2 reduced cases, evaluated by the kernel. -/
theorem bounds : ∀ (a b c d : I) (p : Bool),
    let n := r a b c d
    let count := f a b c d p
    4 * n ≤ count ∧
    24 * n ≤ count + 28 * chooseTwo n ∧
    (n = 0 → count = 72 * p.toNat) ∧
    (n = 1 → count = 24 + 24 * p.toNat) ∧
    (1 ≤ n → 30 ≤ count + 6 * n) := by decide +kernel

#print axioms normalizeRow
#print axioms removeMajorities
#print axioms bounds
end LocalCount
