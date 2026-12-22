import Std
namespace Witness
variable {X Y : Type}
theorem uniqueOffer (light : X → Prop) (p : X)
    (on : ∀ x, light x ↔ x = p)
    (words : (X → X) → Prop)
    (reach : ∀ x, ∃ w, words w ∧ w x = p)
    (inj : ∀ w, words w → ∀ x y, w x = w y → x = y)
    (x y : X) (agree : ∀ w, words w → (light (w x) ↔ light (w y))) :
    x = y := by
  obtain ⟨w,hw,e⟩ := reach x
  have g := (on _).mp ((agree w hw).mp ((on _).mpr e))
  exact inj w hw x y (e.trans g.symm)
def run (f : X → X) : Nat → X → X
  | 0, x => x
  | n+1, x => f (run f n x)
theorem odd (g : X → Bool) (f : X → X) (h : ∀ x, g (f x) = !(g x))
    (x : X) (n : Nat) : g (run f (2*n+1) x) = !(g x) := by
  induction n with
  | zero => exact h x
  | succ n ih =>
    rw [show 2*(n+1)+1 = (2*n+1)+1+1 by omega,run,h,run,h,ih]
    simp
theorem common (proj : X → Y) (g : X → Bool) (A B : X → X)
    (ha : ∀ x, g (A x) = !(g x)) (hb : ∀ x, g (B x) = !(g x))
    (x : X) (i j : Nat)
    (p : proj (run A (2*i+1) x) = proj x)
    (q : proj (run B (2*j+1) x) = proj x)
    (sep : ∀ s t, proj s = proj t → g s = g t → s = t) :
    run A (2*i+1) x = run B (2*j+1) x ∧ run A (2*i+1) x ≠ x := by
  constructor
  · exact sep _ _ (p.trans q.symm) ((odd g A ha x i).trans (odd g B hb x j).symm)
  · intro e
    have t := odd g A ha x i
    rw [e] at t
    cases h : g x <;> simp [h] at t
theorem parityStep (i : Fin 3) (b : Bool) :
    xor (xor b (decide (i.val = 0))) (decide ((i.val+1)%3 = 2)) =
    !(xor b (decide (i.val = 2))) := by
  revert i b
  decide
end Witness
