import Obelisk.Recovery
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Dimension.StrongRankCondition
import Mathlib.LinearAlgebra.Dimension.Finite
namespace Erasure
variable {X H : Type} [AddCommGroup H]
def twist (b : Bool) (x : H) := if b then -x else x
def trace (K : X → H →+ H) (bits : List Bool) (v : H) : List X → H
  | [] => v
  | x::xs => trace K bits.tail (K x (twist (bits.headD false) v)) xs
theorem agree (K : X → H →+ H) (w : List X) (v : H) (bits : List Bool) :
    trace K bits v w = trace K [] v w ∨ trace K bits v w = -trace K [] v w := by
  suffices ∀ b : Bool, trace K bits (twist b v) w = trace K [] v w ∨
      trace K bits (twist b v) w = -trace K [] v w from this false
  induction w generalizing bits v with
  | nil => intro b; cases b <;> simp [trace,twist]
  | cons x xs ih =>
    intro b
    have t := ih (K x v) bits.tail (xor b (bits.headD false))
    simp only [trace, List.headD_nil, twist] at t ⊢
    generalize bits.headD false = c at t ⊢
    cases b <;> cases c <;> simp at t ⊢ <;> exact t
theorem signed (a b c d : Bool) (h : xor (xor a b) (xor c d) = false)
    (r : b=d) : a=c := by
  subst d; cases a <;> cases b <;> cases c <;> simp_all
theorem repair (f : Bool → Bool) :
    (∃ d : {y // ∃ x, ((), f x) = y} → Bool, ∀ x, d ⟨((),f x),x,rfl⟩ = x) ↔
      f false ≠ f true := by
  rw [Obelisk.recovery_iff_constant_on_fibres (fun x => ((),f x)) (fun x => x)]
  constructor
  · intro h e
    exact Bool.false_ne_true (h false true (by simp [e]))
  · intro h x y
    cases x <;> cases y <;> simp [h,Ne.symm h]
open Module
theorem horizon {F A B : Type} [Field F] [AddCommGroup A] [Module F A]
    [AddCommGroup B] [Module F B] [Module.Finite F A] [Module.Finite F B] [Module.Free F B]
    (hA : finrank F A = 620) (hB : finrank F B = 60)
    (n : ℕ) (T : A →ₗ[F] (Fin n → B)) (inj : Function.Injective T) : 11 ≤ n := by
  have h := LinearMap.finrank_le_finrank_of_injective inj
  rw [hA, Module.finrank_pi_fintype, Finset.sum_const, Finset.card_univ,
    Fintype.card_fin, smul_eq_mul, hB] at h
  omega
#print axioms agree
#print axioms signed
#print axioms repair
#print axioms horizon
end Erasure
