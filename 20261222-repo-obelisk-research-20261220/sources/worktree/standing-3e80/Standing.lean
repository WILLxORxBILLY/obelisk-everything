import Std
import Obelisk.Recovery
namespace Standing
def recovers {X Y Z : Type} (f : X → Y) (g : X → Z) :=
  ∃ d : {y // ∃ x, f x = y} → Z, ∀ x, d ⟨f x, x, rfl⟩ = g x
theorem repair (r : Bool → Bool) :
    recovers (fun x => ((255 : Nat), r x)) (fun x => if x then 127 else 254) ↔
    r false ≠ r true := by
  unfold recovers
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    have c := h false true (by simp [e])
    contradiction
  · intro e x y
    cases x <;> cases y <;> simp [e,Ne.symm e]
theorem mirror_half (n k : Nat) (hne : 0 < k) (hk : k < n) (h : (2*k)%n=0) :
    2*k=n := by
  by_cases e : 2*k < n
  · rw [Nat.mod_eq_of_lt e] at h
    omega
  · rw [Nat.mod_eq_sub_mod (by omega),Nat.mod_eq_of_lt (by omega)] at h
    omega
theorem periods (length even odd : Nat) (cover : 71+3 ≤ even)
    (alt : even = odd) (half : length = 2*(even+odd)) : 296 ≤ length := by omega
theorem affine_obstruction {V : Type} (R : V → V) (a : V → Bool)
    (p q t : V) (flip : ∀ x, a (R x) = !(a x))
    (cancel : xor (xor (a p) (a q)) (a t) = xor (xor (a (R p)) (a (R q))) (a (R t))) : False := by
  simp only [flip] at cancel
  cases h : a p <;> cases i : a q <;> cases j : a t <;> simp [h,i,j] at cancel
theorem forced_exit {X : Type} (mark : X → Bool) (step : X → X)
    (h : ∀ x, mark (step x) = mark x) (x : X) (n : Nat) :
    mark (Nat.rec x (fun _ y => step y) n) = mark x := by
  induction n with
  | zero => rfl
  | succ n ih => exact (h _).trans ih
#print axioms repair
#print axioms mirror_half
#print axioms periods
#print axioms affine_obstruction
#print axioms forced_exit
end Standing
