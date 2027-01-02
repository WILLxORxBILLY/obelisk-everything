import Arrow
open Obelisk Arrow
namespace Observe
variable {X Y M : Type}
theorem codeCriterion (ok : X → Y → Prop) (order : X → Y → Bool)
    (c : X → M) :
    Rec (fun p : {p : X × Y // ok p.1 p.2} => (c p.val.1,p.val.2))
        (fun p => order p.val.1 p.val.2) ↔
    ∀ x z y, ok x y → ok z y → c x = c z → order x y = order z y := by
  rw [show ∀ {A B C : Type} (r : A → B) (t : A → C), Rec r t ↔
      ∀ x y, r x = r y → t x = t y from fun r t => recovery_iff_constant_on_fibres r t]
  constructor
  · intro h x z y a b e
    exact h ⟨(x,y),a⟩ ⟨(z,y),b⟩ (congrArg (fun u => (u,y)) e)
  · rintro h ⟨⟨x,y⟩,a⟩ ⟨⟨z,w⟩,b⟩ e
    have g : y = w := congrArg Prod.snd e
    subst w
    exact h x z y a b (congrArg Prod.fst e)

def tap (b : Bool) : Option Bool → Option Bool
  | none => some b
  | some c => if c = b then none else some c
theorem twice (b : Bool) (m : Option Bool) : tap b (tap b m) = m := by
  cases m with
  | none => simp [tap]
  | some c => cases b <;> cases c <;> rfl
theorem read : Rec (fun b => tap b none) id := by
  apply (recovery_iff_constant_on_fibres _ _).mpr
  intro x y e
  exact Option.some.inj e
theorem silent : ¬ Rec (fun _ : Bool => (none : Option Bool)) id := by
  intro h
  have e : true = false := (recovery_iff_constant_on_fibres _ _).mp h true false rfl
  cases e
theorem alternating (b : Bool) (seq : Nat → Option Bool)
    (a : seq 0 = none) (step : ∀ n, seq (n+1) = tap b (seq n)) (n : Nat) :
    seq (2*n) = none ∧ seq (2*n+1) = some b := by
  induction n with
  | zero => simp [step,a,tap]
  | succ n ih =>
    rw [Nat.mul_succ, step (2*n+2), step (2*n+1), ih.2]
    simp [tap]
theorem costs (s : Nat) (f : 6826 ≤ 523*s) : 14 ≤ s := by omega
theorem back (s : Nat) (f : 3018 ≤ 349*s) : 9 ≤ s := by omega
#print axioms codeCriterion
#print axioms twice
#print axioms read
#print axioms silent
#print axioms alternating
#print axioms costs
#print axioms back
end Observe
