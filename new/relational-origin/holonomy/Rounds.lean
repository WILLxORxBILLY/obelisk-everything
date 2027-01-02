import Std
namespace Rounds
-- Any protocol preserving a partition in each round preserves it forever.
def Respects {X C A : Type} (c : X → C) (s : X → A) : Prop :=
  ∀ i j, c i = c j → s i = s j

theorem blockade {X C A : Type} (c : X → C) (s : Nat → X → A)
    (start : Respects c (s 0))
    (step : ∀ n, Respects c (s n) → Respects c (s (n+1)))
    (i j u v : X) (hs : c i = c u) (ht : c j = c v)
    (n : Nat) (test : A → A → Bool) :
    test (s n i) (s n j) = test (s n u) (s n v) := by
  have all : ∀ k, Respects c (s k) := by
    intro k
    induction k with
    | zero => exact start
    | succ k ih => exact step k ih
  rw [all n i u hs, all n j v ht]

-- Compute directly from the unsigned nine rows.
def edge (h : List Nat) (i j : Nat) := (h[i]!).testBit j
def inside (h : List Nat) : List Nat → Nat
  | [] => 0
  | a::l => (l.filter (edge h a)).length + inside h l
def reply (g : Nat) (h c : List Nat) (i mask : Nat) : Bool :=
  let l := (List.range 9).filter fun j => edge h i j && mask.testBit (c[j]!)
  let p := l.length % 2
  g.testBit (p + 2 * ((p + inside h l) % 2))
def cert (g : Nat) (h c : List Nat) (r a b u v : Nat) : Bool :=
  let nodes := List.range 9
  (nodes.all fun i => c[i]! < r) &&
  edge h a b && edge h u v && (a != u || b != v) &&
  c[a]! == c[u]! && c[b]! == c[v]! &&
  (nodes.all fun i => nodes.all fun j =>
    i >= j || c[i]! != c[j]! ||
    (List.range (2^r)).all fun m => reply g h c i m == reply g h c j m)

theorem chargeGuard (p q : Bool) : (q && p) = true ↔ q = true ∧ p = true := by
  cases p <;> cases q <;> decide
#print axioms blockade
#print axioms chargeGuard
set_option maxRecDepth 8000
set_option maxHeartbeats 40000000


-- E cut 22, known to the tester if desired.
theorem case0001 : cert 8 [130, 5, 330, 404, 232, 272, 148, 345, 172] [0, 0, 0, 0, 0, 0, 0, 0, 0] 1 3 7 8 7 = true := by decide +kernel
#print axioms case0001

-- E cut 18, known to the tester if desired.
theorem case0010 : cert 4 [2, 133, 458, 276, 104, 400, 20, 38, 44] [0, 0, 0, 0, 0, 0, 0, 0, 0] 1 1 7 8 5 = true := by decide +kernel
#print axioms case0010

-- E cut 41, known to the tester if desired.
theorem case0011 : cert 12 [386, 261, 202, 212, 360, 336, 188, 333, 179] [0, 1, 2, 3, 4, 4, 3, 5, 6] 7 3 7 6 7 = true := by decide +kernel
#print axioms case0011

-- E cut 18, known to the tester if desired.
theorem case0100 : cert 2 [2, 133, 458, 276, 104, 400, 20, 38, 44] [0, 1, 0, 1, 0, 0, 0, 1, 1] 2 1 7 8 3 = true := by decide +kernel
#print axioms case0100

-- E cut 18, known to the tester if desired.
theorem case0101 : cert 10 [2, 133, 458, 276, 104, 400, 20, 38, 44] [0, 1, 2, 0, 2, 3, 4, 3, 1] 5 1 7 8 5 = true := by decide +kernel
#print axioms case0101

-- E cut 18, known to the tester if desired.
theorem case0110 : cert 6 [2, 133, 458, 276, 104, 400, 20, 38, 44] [0, 1, 0, 1, 0, 0, 0, 1, 1] 2 1 7 8 3 = true := by decide +kernel
#print axioms case0110

-- E cut 42, known to the tester if desired.
theorem case0111 : cert 14 [386, 261, 74, 212, 488, 336, 60, 281, 179] [0, 0, 0, 0, 0, 0, 0, 0, 0] 1 0 7 8 7 = true := by decide +kernel
#print axioms case0111
end Rounds
