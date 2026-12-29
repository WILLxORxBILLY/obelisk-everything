import Std
set_option autoImplicit false
namespace Local
-- Rows are 1,t,e,u,y,0. Set avoid=true for t*t=1, false for t*t=e.
abbrev X := Fin 6
def mul (avoid : Bool) (a b : X) : X :=
  if a=0 then b else if b=0 then a else
  if a=5 ∨ b=5 then 5 else
  if a=4 ∧ b=4 then 5 else if a=4 ∨ b=4 then 4 else
  if avoid ∧ a=1 ∧ b=1 then 0 else
  if (a=3) != (b=3) then 3 else 2
def view (x : X) := decide (x=1 ∨ x=3 ∨ x=4)
def bit (x : X) := decide (x.val<4)
def Q (m : Bool) (x t : X) := view (mul m x t)

theorem same : ∀ x t, Q false x t = Q true x t := by decide
theorem absent : ∀ m, ¬∃ s, ∀ t, Q m s t = (view t ^^ bit t) := by decide

def Realizes (m : Bool) (x z : X) :=
  bit x = true ∧ ∀ t, Q m z t = (Q m x t ^^ bit t)
def Changes (m : Bool) (x z : X) := x ≠ z ∧ ∃ a, mul m x a=z
instance (m : Bool) (x z : X) : Decidable (Realizes m x z) := by
  unfold Realizes; infer_instance
instance (m : Bool) (x z : X) : Decidable (Changes m x z) := by
  unfold Changes; infer_instance
def Run (m : Bool) (r : Nat → X) := r 0=0 ∧ ∀ n, Changes m (r n) (r (n+1))

theorem localAction : ∀ m x, x.val ≥ 2 →
    (∀ t, Q m (mul m x 3) t = (Q m x t ^^ (bit x && bit t))) ∧
    mul m (mul m x 3) 3 = x := by decide

theorem forced {r : Nat → X} (h : Run false r) (n : Nat) (hn : 2 ≤ n) :
    (r n = 2 ∨ r n = 3) ∧ Realizes false (r n) (r (n+1)) := by
  have live : ∀ x y z, Changes false x y → Changes false y z → x.val < 4 := by decide
  have low : ∀ x y z, Changes false x y → Changes false y z → z.val ≥ 2 := by decide
  have step : ∀ x y, x.val ≥ 2 → x.val < 4 → y.val < 4 → Changes false x y →
      (x=2 ∨ x=3) ∧ Realizes false x y := by decide
  obtain ⟨k,rfl⟩ : ∃ k, n=k+2 := ⟨n-2,by omega⟩
  exact step _ _ (low _ _ _ (h.2 k) (h.2 (k+1)))
    (live _ _ _ (h.2 (k+2)) (h.2 (k+3))) (live _ _ _ (h.2 (k+3)) (h.2 (k+4)))
    (h.2 (k+2))

def avoider (n : Nat) : X := ⟨n%2,by omega⟩
theorem avoids : Run true avoider ∧
    ∀ n, ¬Realizes true (avoider n) (avoider (n+1)) := by
  have next (n : Nat) : (avoider n=0 ∧ avoider (n+1)=1) ∨
      (avoider n=1 ∧ avoider (n+1)=0) := by
    unfold avoider
    simp only [Fin.ext_iff, Fin.val_zero, Fin.val_one]
    omega
  refine ⟨⟨rfl,fun n => ?_⟩,fun n => ?_⟩ <;>
    rcases next n with ⟨a,b⟩|⟨a,b⟩ <;> rw [a,b] <;> decide

#print axioms same
#print axioms absent
#print axioms localAction
#print axioms forced
#print axioms avoids
end Local
