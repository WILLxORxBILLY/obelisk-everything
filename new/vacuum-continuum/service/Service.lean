import Std

namespace Service

-- d and l indicate erasure rather than survival. Only order matters.
def Consistent (n : Nat) (d l : Nat → Bool) : Prop :=
  ∀ a b c : Nat, a < n → b < n → c < n →
    a ≠ b → a ≠ c → b ≠ c →
    (d c && decide (a > b)) = (l a && decide (b > c))

theorem rightInterior (n : Nat) (size : n ≥ 4)
    (d l : Nat → Bool) (ok : Consistent n d l)
    (c : Nat) (pos : 0 < c) (hc : c < n) : d c = false := by
  by_cases h : c = 1
  · have step := ok 2 0 c (by omega) (by omega) hc (by omega) (by omega) (by omega)
    simpa [h] using step
  · have step := ok 1 0 c (by omega) (by omega) hc (by omega) (by omega) (by omega)
    simpa using step

theorem leftInterior (n : Nat) (size : n ≥ 4)
    (d l : Nat → Bool) (ok : Consistent n d l)
    (a : Nat) (ha : a+1 < n) : l a = false := by
  let c := if a = 0 then 1 else 0
  have hc : c < n-1 := by unfold c; split <;> omega
  have h : a ≠ c := by unfold c; split <;> omega
  have step := ok a (n-1) c (by omega) (by omega) (by omega) (by omega) h (by omega)
  have A : ¬ a > n-1 := by omega
  have B : n-1 > c := by omega
  simpa [A,B] using step.symm

theorem noErasure (n : Nat) (size : n ≥ 4)
    (d l : Nat → Bool) (ok : Consistent n d l)
    (i : Nat) (hi : i < n) : d i = false ∧ l i = false := by
  constructor
  · by_cases h : i = 0
    · subst i
      have step := ok 2 1 0 (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
      simpa [leftInterior n size d l ok 2 (by omega)] using step
    · exact rightInterior n size d l ok i (by omega) hi
  · by_cases h : i+1 < n
    · exact leftInterior n size d l ok i h
    · have step := ok i 2 1 hi (by omega) (by omega) (by omega) (by omega) (by omega)
      have he : i > 2 := by omega
      simpa [he,rightInterior n size d l ok 1 (by omega) (by omega)] using step.symm

theorem insertionIdentity (x y z d l : Bool) :
    (((d && x) ^^ y ^^ z) = ((l && y) ^^ x ^^ z)) ↔
       ((!d && x) = (!l && y)) := by
  decide +revert

theorem simultaneousPrice (C : Nat → Nat → Nat)
    (mono : ∀ w g u v, w ≤ u → g ≤ v → C w g ≤ C u v)
    (storage : C 1 0 < C 2 0) (gate : C 1 0 < C 1 1)
    (w g : Nat) (must : 1 ≤ w) (best : C w g ≤ C 1 0) :
    w = 1 ∧ g = 0 := by
  by_cases h : 2 ≤ w
  · have := mono 2 0 w g h (by omega)
    omega
  · by_cases k : 1 ≤ g
    · have := mono 1 1 w g must k
      omega
    · omega

-- At fixed length, a local predecessor operation recovers all earlier views.
def history {R V : Type} (back : R → R) (view : R → V) : Nat → R → List V
 | 0, r => [view r]
 | m+1, r => view r :: history back view m (back r)

theorem recover {R V : Type} (back : R → R) (view : R → V) (r : Nat → R)
    (undo : ∀ i, back (r (i+1)) = r i)
    (m j : Nat) (hj : j ≤ m) :
    (history back view m (r m))[j]? = some (view (r (m-j))) := by
  induction m generalizing j with
  | zero =>
    have : j = 0 := by omega
    simp [history,this]
  | succ m ih =>
    cases j with
    | zero => simp [history]
    | succ k =>
      simp [history,undo,ih k (by omega)]

-- One destination's rank map has no collisions.
theorem slotInjective (x y q : Nat) (block : x / q = y / q) (res : x % q = y % q) :
    x = y := by
  calc
    x = x % q + q * (x / q) := (Nat.mod_add_div x q).symm
    _ = y % q + q * (y / q) := by rw [block,res]
    _ = y := Nat.mod_add_div y q

theorem rounding (a b p q scale : Int) (u : 0 ≤ p-a) (v : p-a < scale)
    (s : 0 ≤ q-b) (t : q-b < scale) :
    -scale < p-q-(a-b) ∧ p-q-(a-b) < scale := by omega

#print axioms noErasure
#print axioms insertionIdentity
#print axioms simultaneousPrice
#print axioms recover
#print axioms slotInjective
#print axioms rounding
end Service
