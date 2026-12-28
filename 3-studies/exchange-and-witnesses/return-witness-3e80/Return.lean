import Std
import Obelisk.Recovery
namespace ReturnWitness
def Rec {X Y Z : Type} (f : X → Y) (g : X → Z) :=
  ∃ d : {y // ∃ x, f x = y} → Z, ∀ x, d ⟨f x, x, rfl⟩ = g x
theorem invisible : ¬ Rec (fun _ : Bool => ()) id := by
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have a := h false true rfl
  contradiction
theorem repair (r : Bool → Bool) : Rec (fun x => ((), r x)) id ↔ r false ≠ r true := by
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    have a := h false true (by simp [e])
    contradiction
  · intro h x y
    cases x <;> cases y <;> simp [h, Ne.symm h]
def volume (m : Nat) (ds : List Nat) := (ds.map (min m)).sum
theorem spectrum (m : Nat) (ds : List Nat) :
    volume (m+1) ds = volume m ds + (ds.filter (fun d => m < d)).length := by
  induction ds with
  | nil => rfl
  | cons d ds ih =>
    unfold volume at *
    by_cases h : m < d <;> simp [h] <;> omega
-- a,b are scaled sector weights, t is the transmission ratio and l the threshold.
theorem cap (a b t l : Nat) :
    min (a*t) (b*t) + a * min t l ≤ a*t + b*l := by
  rcases Nat.le_total t l with h|h
  · rw [Nat.min_eq_left h]
    have := Nat.mul_le_mul_left b h
    omega
  · rw [Nat.min_eq_right h]
    rcases Nat.le_total a b with g|g
    · have := Nat.mul_le_mul_right l g
      omega
    · have H := Nat.mul_le_mul_left (a-b) h
      rw [Nat.sub_mul, Nat.sub_mul] at H
      have := Nat.mul_le_mul_right l g
      have := Nat.mul_le_mul_right t g
      omega
def sw (c : Bool) (p : Bool × Bool) := if c then p.swap else p
theorem decode : ∀ x : Bool, let h := sw x (false,true)
    (h.1, sw h.1 h) = (x,(false,true)) := by decide
#print axioms invisible
#print axioms repair
#print axioms spectrum
#print axioms cap
#print axioms decode
end ReturnWitness
