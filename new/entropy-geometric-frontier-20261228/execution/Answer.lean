import Force
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Ring.Finset

/-! Count the actual terminal bit, by the two-lap enumeration.
    The algebraic shape of a recoverable terminal read is the only
    hypothesis on the read. No inequality on frequencies is assumed. -/
set_option autoImplicit false
namespace ObeliskReturn.Policy
open Finset Function
variable {I K A : Type} [AddCommGroup A] [Fintype I] [Fintype K] [Fintype A]
    [DecidableEq I] [DecidableEq A] (p : Policy I K A)

omit [Fintype I] [Fintype K] [Fintype A] [DecidableEq A] in
theorem restrict (x : I × K) (v : I) (w : p.Day x → ℕ) :
    (∑ d : p.Day x, if (p.point d).1 = v then w d else 0) =
     ∑ j : p.At v x, w j.val := by
  rw [← sum_filter]
  exact sum_subtype _ (fun d => by simp) _

omit [DecidableEq A] in
theorem visible {v : I} (rev : Injective p.step) (target : p.Live v)
    (min : Fintype.card K * 2 = Fintype.card A) (x : I × K) (i : I) :
    (∑ d : p.Day x, if (p.point d).1 = i then 1 else 0 : ℕ) = Fintype.card A := by
  rw [p.restrict x i (fun _ => 1)]
  have h := Fintype.card_congr (Equiv.ofBijective _ (p.each rev target min x i))
  simpa [Fintype.card_prod, min] using h

theorem one {v : I} (rev : Injective p.step) (target : p.Live v)
    (min : Fintype.card K * 2 = Fintype.card A) (x : I × K) (a b : A) :
    (∑ d : p.Day x, if (p.point d).1 = v then
      (if (p.value a d).2 = b then 1 else 0) else 0 : ℕ) = 1 := by
  rw [p.restrict x v (fun d => if (p.value a d).2 = b then 1 else 0)]
  let e := Equiv.ofBijective _ (p.tight rev target min x a).1
  calc
    _ = ∑ r : A, if r = b then 1 else 0 :=
      Fintype.sum_equiv e _ _ (fun _ => rfl)
    _ = 1 := by simp

theorem terminal {V : Type} [Fintype V] {v : I}
    (rev : Injective p.step) (target : p.Live v)
    (min : Fintype.card K * 2 = Fintype.card A) (x : I × K) (a b : A)
    (q : I → A → ℕ) (records : V → I)
    (shape : ∀ i r, q i r + (if i = v then (if r=b then 1 else 0) else 0) =
          ∑ j : V, if i = records j then 1 else 0) :
    (∑ d : p.Day x, q (p.value a d).1.1 (p.value a d).2) + 1 =
      Fintype.card V * Fintype.card A := by
  calc
    _ = ∑ d : p.Day x, ∑ j : V, if (p.point d).1 = records j then 1 else 0 := by
      have t := p.one rev target min x a b
      refine (congrArg (fun n => (∑ d : p.Day x, q (p.value a d).1.1
        (p.value a d).2) + n) t.symm).trans ?_
      rw [← sum_add_distrib]
      refine sum_congr rfl fun d _ => ?_
      rw [p.visit, shape]
    _ = _ := by rw [sum_comm]; simp [p.visible rev target min x]

#print axioms restrict
#print axioms visible
#print axioms one
#print axioms terminal
end ObeliskReturn.Policy
