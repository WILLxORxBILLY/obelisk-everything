import Obelisk
import ObeliskV6.Analysis.Substrate.RadicalFlags

namespace Joint48
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.crossing_eq_and
abbrev K := ZMod 2

theorem oneBit : (¬ ∃ d : Unit → Bool, ∀ x : Bool, d () = x) ∧
    (∃ d : Bool → Bool, ∀ x : Bool, d x = x) := by
  constructor
  · rintro ⟨d,h⟩
    have e := (Obelisk.recovery_iff_constant_on_fibres (fun _ : Bool => ()) id).mp
      ⟨fun y => d y.val, h⟩
    exact Bool.false_ne_true (e false true rfl)
  · exact ⟨id, fun _ => rfl⟩
#print axioms oneBit

theorem product (a b : Bool) : Obelisk.BinarySign.crossing a b = (a && b) :=
  Obelisk.BinarySign.crossing_eq_and a b
#print axioms product

theorem flip (a b x : Bool) :
    (a && (b ^^ a ^^ true)) = (a && b) ∧
    (a = true → (x ^^ a ^^ true) = x) := by
  cases a <;> cases b <;> cases x <;> decide
#print axioms flip

theorem transport {V W : Type} (f : V → W) (R : W → Bool)
    (t : V → Bool) (shift : W → W) (i : V) :
    R (if t i then shift (f i) else f i) =
      (R (f i) ^^ (t i && (R (f i) ^^ R (shift (f i))))) := by
  cases h : t i <;> cases a : R (f i) <;> simp [a]
#print axioms transport

theorem collision {X Y : Type} [Fintype X] [Fintype Y] (f : X → Y)
    (lt : Fintype.card Y < Fintype.card X) : ∃ i j, i ≠ j ∧ f i = f j := by
  by_contra! h
  have hi : Function.Injective f := fun x y e => by
    by_contra n
    exact h x y n e
  exact (not_le_of_gt lt) (Fintype.card_le_of_injective f hi)
#print axioms collision

-- The row code has a first component for the subspace coset and
-- a second component for the row restricted to a fixed complement.
theorem planeCut {X Y D : Type} [Fintype X] [Fintype Y] [Fintype D]
    (big : Fintype.card D < Fintype.card X)
    (wide : Fintype.card (D × D) < Fintype.card Y)
    (row : X → X → Y → Y → Bool)
    (separate : ∀ i j, i ≠ j → Function.Injective (row i j))
    (tag : X → D) (code : X → X → Y → D × D)
    (kill : ∀ i j, tag i = tag j → ∀ u v, code i j u = code i j v →
      ∀ w, row i j u w = row i j v w) : False := by
  obtain ⟨i,j,n,h⟩ := collision tag big
  obtain ⟨u,v,m,e⟩ := collision (code i j) wide
  exact m (separate i j n (funext (kill i j h u v e)))
#print axioms planeCut

theorem samplePlane : ∃ r : Fin 2 → Fin 2 → Fin 2 → Fin 2 → Bool,
    ∀ i j, i ≠ j → Function.Injective (r i j) := by
  refine ⟨fun _ _ a b => decide (a = b), ?_⟩
  intro i j _ x y e
  have h := congrFun e y
  simpa using h
#print axioms samplePlane

theorem evalDual {I J : Type} [Fintype I] [Fintype J]
    (c : I → J → K) (z : J → K) (h : ∀ i, ∑ j, c i j * z j = 0)
    [DecidableEq J] (b : J) (one : z b = 1) (dual : ∀ j, ∑ i, c i j = if j = b then 1 else 0)
    : False := by
  classical
  have e : ∑ i, ∑ j, c i j * z j = 0 := by simp [h]
  rw [Finset.sum_comm] at e
  simp_rw [← Finset.sum_mul, dual] at e
  simp [ite_mul, one] at e
#print axioms evalDual
end Joint48
