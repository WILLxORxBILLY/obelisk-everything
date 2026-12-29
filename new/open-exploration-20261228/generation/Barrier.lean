import Std
set_option autoImplicit false
namespace Barrier

-- A terminating strategy can choose arbitrary next actions on the two
-- display branches, with the whole previous transcript encoded in the tree.
inductive Plan (A : Type) where
  | stop : Bool → Plan A
  | observe : Plan A → Plan A → Plan A
  | act : A → Plan A → Plan A

variable {A X : Type} (step : X → A → X) (v : X → Bool)
def run : Plan A → X → X × Bool
  | .stop b,x => (x,b)
  | .observe l r,x => if v x then run r x else run l x
  | .act a p,x => run p (step x a)

theorem invariant (P : X → Prop) (stable : ∀ x, P x → ∀ a, P (step x a))
    (p : Plan A) (x : X) (h : P x) : P (run step v p x).1 := by
  induction p generalizing x with
  | stop => exact h
  | observe _ _ l r =>
    simp only [run]
    split
    · exact r x h
    · exact l x h
  | act a _ ih => exact ih _ (stable x h a)

-- The first state can never return after leaving C. While it stays
-- in C the two observations agree and the pair remains related.
theorem no_read (C : X → Prop) (R : X → X → Prop)
    (trap : ∀ x, ¬ C x → ∀ a, ¬ C (step x a))
    (eq : ∀ x y, R x y → v x = v y)
    (keep : ∀ x y, R x y → ∀ a, C (step x a) → R (step x a) (step y a))
    (p : Plan A) (x y : X) (r : R x y) (back : C (run step v p x).1) :
    (run step v p x).2 = (run step v p y).2 := by
  induction p generalizing x y with
  | stop => rfl
  | observe _ _ l f =>
    simp only [run,eq x y r] at *
    split at back
    · rename_i h
      rw [ite_eq_left h,ite_eq_left h]
      exact f x y r back
    · rename_i h
      rw [ite_eq_right h,ite_eq_right h]
      exact l x y r back
  | act a p ih =>
    have h : C (step x a) := by
      apply Classical.byContradiction
      intro n
      exact invariant step v (fun z => ¬ C z) trap p _ n back
    exact ih _ _ (keep x y r a h) back

-- The seven rows 1,g,t,tg,e,eg,zero.
abbrev State := Fin 7
def mul (x a : State) : State :=
  if x=6 ∨ a=6 then 6
  else ⟨2 * min 2 (x.val/2+a.val/2) + ((x.val+a.val)%2),by omega⟩

def display (x : State) : Bool := decide (x=1 ∨ x=2 ∨ x=5)
def upper (x : State) : Prop := x.val < 2
def sync (x y : State) : Prop := (x=1 ∧ y=2) ∨ (x=0 ∧ y=3)
instance (x : State) : Decidable (upper x) := by unfold upper; infer_instance
instance (x y : State) : Decidable (sync x y) := by unfold sync; infer_instance

theorem seven (p : Plan State) (restore : (run mul display p 1).1=1) :
    (run mul display p 1).2 = (run mul display p 2).2 := by
  apply no_read mul display upper sync (by decide) (by decide) (by decide) p 1 2 (by decide)
  rw [restore]
  decide

theorem visible : ∀ x : State, x ≠ 6 → mul (mul x 1) 1=x ∧
    display (mul x 1) ≠ display x ∧ mul x 2 ≠ 6 := by decide

theorem missing : ¬ ∃ s : State, ∀ t, display (mul s t) =
    (display t ^^ decide (upper t)) := by decide

#print axioms seven
#print axioms visible
#print axioms missing
end Barrier
