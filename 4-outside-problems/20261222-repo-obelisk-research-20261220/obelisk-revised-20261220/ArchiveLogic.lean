import Init
namespace Audit
variable {X Y : Type} (op : X → X → X) (cost : X → Y)
def agrees (x y : X) : Prop := ∀ t, cost (op x t) = cost (op y t)
def free (x a : X) : Prop := agrees op cost x (op x a)
theorem extend (assoc : ∀ x a t, op (op x a) t = op x (op a t))
    (x y a : X) (h : agrees op cost x y) :
    agrees op cost (op x a) (op y a) := by
  intro t
  rw [assoc, assoc]
  exact h _
theorem closure (assoc : ∀ x a t, op (op x a) t = op x (op a t))
    (comm : ∀ x y, op x y = op y x) (idem : ∀ x, op x x = x)
    (x y : X) : agrees op cost x y ↔ ∀ a, free op cost x a ↔ free op cost y a := by
  constructor
  · intro h a
    have e := extend op cost assoc x y a h
    constructor
    · intro f t
      exact (h t).symm.trans ((f t).trans (e t))
    · intro f t
      exact (h t).trans ((f t).trans (e t).symm)
  · intro h t
    have fx : free op cost x x := by unfold free; rw [idem]; exact fun _ => rfl
    have fy : free op cost y y := by unfold free; rw [idem]; exact fun _ => rfl
    have l := (h y).mpr fy t
    have r := (h x).mp fx t
    rw [comm y x] at r
    exact l.trans r.symm
theorem decode (f : X → Y) (g : X → Bool) :
    (∃ d : Y → Bool, ∀ x, d (f x) = g x) ↔ ∀ x y, f x = f y → g x = g y := by
  constructor
  · rintro ⟨d,h⟩ x y e
    rw [← h x, ← h y, e]
  · intro h
    classical
    refine ⟨fun y => decide (∃ x, f x = y ∧ g x = true), ?_⟩
    intro x
    by_cases e : g x = true
    · simpa only [e, decide_eq_true_eq] using (show ∃ z, f z = f x ∧ g z = true from ⟨x,rfl,e⟩)
    · have ne : ¬∃ z, f z = f x ∧ g z = true := by
        rintro ⟨z,eq,gz⟩
        exact e ((h x z eq.symm).trans gz)
      simp [ne,e]
#print axioms closure
#print axioms decode
end Audit
