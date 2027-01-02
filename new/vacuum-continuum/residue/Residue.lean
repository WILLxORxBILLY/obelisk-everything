import Std
namespace Residue

-- Disagreement attributed to the same pin under the two serial orders.
theorem timing (a b c d : Bool) :
    ((((a && b) ^^ (c && b)) ^^ ((a && d) ^^ (c && d)))) =
    ((a ^^ c) && (b ^^ d)) := by decide +revert

theorem endpoint (a b c d : Bool) :
    (((a && b) ^^ (c && b)) ^^ ((c && b) ^^ (c && d))) =
      ((a && b) ^^ (c && d)) := by decide +revert

def inc (x y i _j : Bool) := ((x && y) ^^ ((x ^^ i) && y))

theorem exchange (x y i j k l : Bool) :
    ((inc x y i j ^^ inc (x ^^ i) (y ^^ j) k l) ^^
     (inc x y k l ^^ inc (x ^^ k) (y ^^ l) i j)) =
      ((i && l) ^^ (k && j)) := by decide +revert

theorem firstSquare (x y i j : Bool) :
    (inc x y i j ^^ inc (x ^^ i) (y ^^ j) i j) = (i && j) := by decide +revert

-- Last fresh coefficient, by toggling u at v=0.
theorem fresh (p r f : Bool) :
    (((false ^^ p) && r) ^^ f) ^^ (((true ^^ p) && r) ^^ f) = r := by
  decide +revert

-- A certificate is a relation between keys and sets of possible walker pairs.
def advance {A X : Type} (step : X → A → X → Prop) (U : X → Prop) (a : A) :
    X → Prop := fun y => ∃ x, U x ∧ step x a y

theorem preserve {A X K : Type} (step : X → A → X → Prop) (next : K → A → K)
    (cert : K → (X → Prop) → Prop)
    (closed : ∀ k U, cert k U → ∀ a, ∃ V, cert (next k a) V ∧
      ∀ y, V y → advance step U a y)
    (w : List A) (k : K) (U R : X → Prop)
    (ok : cert k U) (inside : ∀ x, U x → R x) :
    ∃ W, cert (w.foldl next k) W ∧ ∀ y, W y → w.foldl (advance step) R y := by
  induction w generalizing k U R with
  | nil => exact ⟨U, ok, inside⟩
  | cons a t ih =>
    obtain ⟨V, good, sub⟩ := closed k U ok a
    apply ih (next k a) V (advance step R a) good
    intro y h
    obtain ⟨x, hx, hy⟩ := sub y h
    exact ⟨x, inside x hx, hy⟩

theorem returns {A X K : Type} (step : X → A → X → Prop) (next : K → A → K)
    (cert : K → (X → Prop) → Prop)
    (closed : ∀ k U, cert k U → ∀ a, ∃ V, cert (next k a) V ∧
      ∀ y, V y → advance step U a y)
    (root : X) (zero : K) (start : cert zero (fun x => x = root))
    (finish : ∀ U, cert zero U → U root)
    (w : List A) (sum : w.foldl next zero = zero) :
    w.foldl (advance step) (fun x => x = root) root := by
  obtain ⟨W, ok, sub⟩ := preserve step next cert closed w zero _ _ start
    (fun x h => show x = root from h)
  rw [sum] at ok
  exact sub root (finish W ok)

#print axioms timing
#print axioms endpoint
#print axioms exchange
#print axioms firstSquare
#print axioms fresh
#print axioms preserve
#print axioms returns
end Residue
