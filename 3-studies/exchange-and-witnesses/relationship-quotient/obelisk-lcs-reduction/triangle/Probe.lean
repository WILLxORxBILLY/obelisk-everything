import Mathlib.Algebra.Group.Defs
import Obelisk
import Obelisk.Readings.BinarySign
namespace Triangle
set_option maxHeartbeats 5000000
set_option maxRecDepth 10000
def span : List Nat → List Nat
  | [] => [0]
  | b :: t => let w := span t; w ++ w.map (fun x => x ^^^ b)
def generators : List Nat := [3,5,12,17,48,80,192]
theorem orbit_size : (span generators).length = 128 ∧ (span generators).Nodup := by
  decide +kernel
theorem reachable (p : Nat → Prop) (zero : p 0) (L : List Nat)
    (step : ∀ b ∈ L, ∀ x, p x → p (x ^^^ b)) :
    ∀ x ∈ span L, p x := by
  induction L with
  | nil => simpa [span] using zero
  | cons b t ih =>
    have h := ih (fun a ha => step a (List.mem_cons_of_mem _ ha))
    intro x hx
    simp only [span,List.mem_append,List.mem_map] at hx
    rcases hx with hx | ⟨y, hy, rfl⟩
    · exact h x hx
    · exact step b (by simp) y (h y hy)
theorem star {G : Type} [Monoid G] (a b c : G)
    (aa : a*a=1) (bb : b*b=1) (cc : c*c=1) (ac : a*c=c*a) :
    (a*b)*(b*c)*(a*c)=1 := by
  calc
    _ = a * (b*b) * c * (a*c) := by simp only [mul_assoc]
    _ = 1 := by rw [bb,mul_one,← mul_assoc, mul_assoc a c a,← ac,← mul_assoc,aa,one_mul,cc]
theorem cost :
    (¬ ∃ f : {y : Unit // ∃ _ : Bool, () = y} → Bool, ∀ b : Bool, f ⟨(),b,rfl⟩ = b) ∧
    (∃ f : Bool → Bool, ∀ b, f b = b) := by
  refine ⟨fun h => ?_,id,fun _ => rfl⟩
  exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres (fun _ : Bool => ()) id).mp h false true rfl)
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.compiled_action
#print axioms orbit_size
#print axioms reachable
#print axioms star
#print axioms cost
end Triangle

namespace Triangle
open Obelisk.BinarySign
theorem exchange_action (a b : Word 7) (input : Mask 7) (p : Fin 4)
    (same : a.mul b = b.mul a) :
    a.act (b.act input p).1 (b.act input p).2 =
    b.act (a.act input p).1 (a.act input p).2 := by
  rw [← compiled_action, ← compiled_action, same]
#print axioms exchange_action
end Triangle
