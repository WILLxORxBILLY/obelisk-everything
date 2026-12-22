import Obelisk
import Obelisk.Readings.Continuations

namespace Products

/-- A representative in a deleted class can always be displaced inside its fibre. -/
theorem deletion {X C Y Z : Type} [Zero Z] (read : C → X → Y) (label : X → Z)
    (step : C → X → X) (onto : ∀ c y, ∃ x, read c x = y)
    (preserve : ∀ c x, read c (step c x) = read c x)
    (move : ∀ c x, label x = 0 → label (step c x) ≠ 0) :
    ∀ c y, ∃ x, label x ≠ 0 ∧ read c x = y := by
  classical
  intro c y
  obtain ⟨x,hx⟩ := onto c y
  by_cases h : label x = 0
  · exact ⟨step c x,move c x h,(preserve c x).trans hx⟩
  · exact ⟨x,h,hx⟩

/-- If every pair of different labels in a block conflicts, at most one may be deleted. -/
theorem one_per_block {Q : Type} (conflict : Q → Q → Prop) (deleted : Q → Prop)
    (safe : ∀ a b, conflict a b → deleted a → ¬ deleted b)
    (block : Bool × Bool → Q)
    (clique : ∀ i j, i ≠ j → conflict (block i) (block j))
    (i j : Bool × Bool) (hi : deleted (block i)) (hj : deleted (block j)) : i = j := by
  apply Classical.byContradiction
  intro h
  exact safe _ _ (clique i j h) hi hj

/-- Any true assignment survives the multiplication filter at every depth. -/
def refine {X U : Type} (join : U → U → U → Prop)
    (K : U → (X → Int) → Prop) : Nat → U → (X → Int) → Prop
  | 0 => K
  | n+1 => fun i f => refine join K n i f ∧
      ∀ j k, join i j k → ∃ g, refine join K n j g ∧ refine join K n k (fun x => f x * g x)

theorem survives {X U : Type} (join : U → U → U → Prop)
    (K : U → (X → Int) → Prop) (f : U → X → Int)
    (start : ∀ i, K i (f i))
    (mul : ∀ i j k, join i j k → ∀ x, f i x * f j x = f k x) :
    ∀ n i, refine join K n i (f i) := by
  intro n
  induction n with
  | zero => exact start
  | succ n ih =>
    intro i
    refine ⟨ih i, ?_⟩
    intro j k h
    refine ⟨f j,ih j,?_⟩
    rw [show (fun x => f i x * f j x) = f k from funext (mul i j k h)]
    exact ih k

theorem collision {X Y E : Type} (v : X → Y) (f : E → X → Int)
    (x y : X) (different : x ≠ y) (same : v x = v y)
    (blind : ∀ e, f e x = f e y) :
    ¬ Function.Injective (fun z => (v z,fun e => f e z)) := by
  intro h
  exact different (h (Prod.ext same (funext blind)))

theorem recovery_failure {X Y : Type} (v : X → Y)
    (x y : X) (hx : x ≠ y) (he : v x = v y) :
    ¬ ∃ d : {z // ∃ w, v w = z} → X, ∀ w, d ⟨v w,w,rfl⟩ = w := by
  intro h
  exact hx ((Obelisk.recovery_iff_constant_on_fibres v id).mp h x y he)

open ObeliskSearch
theorem reusable {I P : Type} (E : I → P → Prop) (h : Irredundant E)
    (s t : P → Prop) (same : ∀ i, Hit (E i) s ↔ Hit (E i) t) :
    SameFuture E s t := (memory_iff h s t).mpr same

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms deletion
#print axioms one_per_block
#print axioms survives
#print axioms collision
#print axioms recovery_failure
#print axioms reusable
end Products
