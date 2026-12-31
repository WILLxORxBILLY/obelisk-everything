import Std
set_option autoImplicit false
namespace Typed
variable {T U A Y M : Type}
-- The receiver is total and returns none on refusal. Every supplied row counts.
theorem calibrated (sig : T → U) (need : T → Y) :
    (∃ f : U → Y, ∀ x, f (sig x) = need x) ↔
      (∀ x y, sig x = sig y → need x = need y) ∧ Nonempty (U → Y) := by
  classical
  constructor
  · rintro ⟨f,h⟩
    exact ⟨fun x y e => (h x).symm.trans ((congrArg f e).trans (h y)),⟨f⟩⟩
  · rintro ⟨h,⟨d⟩⟩
    refine ⟨fun u => if e : ∃ x, sig x = u then need e.choose else d u, ?_⟩
    intro x
    have p : ∃ y, sig y = sig x := ⟨x,rfl⟩
    simp only [dite_eq_left p]
    exact h _ _ p.choose_spec

-- Collisions between heterogeneous collectors are tested before a decoder exists.
theorem charts (C : T → U → A) (mark : T → M) (goal : T → U → Y) [Inhabited Y] :
   (∃ f : M × A → Y, ∀ t x, f (mark t,C t x) = goal t x) ↔
    ∀ t s x y, mark t = mark s → C t x = C s y → goal t x = goal s y := by
  constructor
  · rintro ⟨f,h⟩ t s x y e g
    rw [← h t x, ← h s y, e,g]
  · intro h
    obtain ⟨f,p⟩ := (calibrated (fun z : T × U => (mark z.1, C z.1 z.2))
      (fun z => goal z.1 z.2)).2
      ⟨fun z w e => h _ _ _ _ (congrArg Prod.fst e) (congrArg Prod.snd e),inferInstance⟩
    exact ⟨f,fun t x => p (t,x)⟩

def run (f : M → A → M) (x : M) (w : List A) := w.foldl f x
theorem residual (f : M → A → M) (out : M → Y) (x : M) (u v r : List A)
    (e : run f x u = run f x v) :
    out (run f x (u++r)) = out (run f x (v++r)) := by
  unfold run at *
  simp only [List.foldl_append,e]

theorem incoming (f g : M → M) (undo : ∀ x, g (f x) = x)
    (i : T → M) (distinct : Function.Injective i) :
    Function.Injective (fun t => f (i t)) := by
  intro x y e
  apply distinct
  exact (undo _).symm.trans ((congrArg g e).trans (undo _))

-- Closing a partial injective letter by downward edges cannot cause early acceptance.
def Climb (step : M → A → M) (rise : M → Nat) (s : M) (w : List A) : Prop :=
  match w with
  | [] => True
  | a :: v => rise (step s a) = rise s + 1 ∧ Climb step rise (step s a) v

theorem ceiling (f : M → A → M) (d : M → Nat)
    (bound : ∀ s a, d (f s a) ≤ d s + 1) (x : M) (w : List A) :
    d (run f x w) ≤ d x + w.length ∧
    (d x + w.length ≤ d (run f x w) → Climb f d x w) := by
  induction w generalizing x with
  | nil => simp [run,Climb]
  | cons a w ih =>
    obtain ⟨h,p⟩ := ih (f x a)
    have b := bound x a
    change d (run f (f x a) w) ≤ _ ∧ (_ ≤ d (run f (f x a) w) → _)
    rw [List.length_cons]
    exact ⟨by omega,fun q => by rw [Climb];exact ⟨by omega,p (by omega)⟩⟩

theorem shadow (f : M → A → M) (out : M → Bool) (x : M) (s : List A)
    (paid : out (run f x s) = true) (unpaid : out (run f x s) = false) : False := by
  simp [paid] at unpaid

#print axioms calibrated
#print axioms charts
#print axioms residual
#print axioms incoming
#print axioms ceiling
#print axioms shadow
end Typed
