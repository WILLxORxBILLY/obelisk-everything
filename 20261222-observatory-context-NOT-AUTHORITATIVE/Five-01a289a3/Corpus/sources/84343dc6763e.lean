import Actual
namespace Actual
set_option maxHeartbeats 3000000
theorem core (f : V → V) (p : Keeps f) : Function.Injective f := by
  have ir : ∀ x, edge x x = false := by decide
  have r (x : V) (u : hub x = false) : hub (f x) = false := by
    have k : ∀ a b c, hub a = true → hub b = true → edge a b = true →
        edge a c = true → edge b c = true → hub c = false := by decide
    have e : ∀ x, hub x = false → edge 0 x = true ∧ edge 1 x = true := by decide
    exact k (f 0) (f 1) (f x)
      ((exact_mark _).mp (transport f p 0 ((exact_mark _).mpr (by decide))))
      ((exact_mark _).mp (transport f p 1 ((exact_mark _).mpr (by decide))))
      (p _ _ (by decide)) (p _ _ (e x u).1) (p _ _ (e x u).2)
  intro x y eq
  by_cases h : x = y
  · exact h
  have non : edge x y = false := by
    cases u : edge x y
    · rfl
    · have v := p _ _ u
      rw [eq,ir] at v
      contradiction
  have path : ∀ a b, a ≠ b → edge a b = false → hub a = false ∧
      ∃ i j, hub i = false ∧ hub j = false ∧ edge a i = true ∧ edge i j = true ∧
      edge j b = true := by decide +kernel
  obtain ⟨a,i,j,b,c,d,e,g⟩ := path x y h non
  have tri : ∀ a b c, hub a = false → hub b = false → hub c = false →
      edge a b = true → edge b c = true → edge c a = false := by decide
  have z := tri _ _ _ (r x a) (r i b) (r j c) (p _ _ d) (p _ _ e)
  rw [eq,p _ _ g] at z
  contradiction

theorem core_recover (f : V → V) (p : Keeps f) : Recover f id := by
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun _ _ e => core f p e
#print axioms core
#print axioms core_recover
end Actual

namespace Actual
theorem no_total_positive {X : Type} (R : X → X → Prop)
    (loopless : ∀ x, ¬ R x x) (a b : X) (link : R a b) :
    ¬ ∃ z, ∀ x, R z x ↔ ∃ y, R x y := by
  rintro ⟨z,h⟩
  have q := (h a).mpr ⟨b,link⟩
  exact loopless z ((h z).mpr ⟨a,q⟩)
#print axioms no_total_positive
end Actual
