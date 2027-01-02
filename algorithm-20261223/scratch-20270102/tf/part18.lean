
/-! ## 61. `produce` costs exactly one extra register (Billy's ruling of Dec 30: treat `produce` as cost 1). On the
    record's two-port space no step on two registers that erases nothing can output `produce` in either register,
    and in every comparison space one extra register suffices. -/
namespace ProducePrice
open PriceCheck2
/-- Five values in a four-element set: two coincide. -/
theorem pigeon : ∀ a1 b1 a2 b2 a3 b3 a4 b4 a5 b5 : Bool,
    (a1, b1) = (a2, b2) ∨ (a1, b1) = (a3, b3) ∨ (a1, b1) = (a4, b4) ∨ (a1, b1) = (a5, b5) ∨
    (a2, b2) = (a3, b3) ∨ (a2, b2) = (a4, b4) ∨ (a2, b2) = (a5, b5) ∨
    (a3, b3) = (a4, b4) ∨ (a3, b3) = (a5, b5) ∨ (a4, b4) = (a5, b5) := by decide
/-- Five different inputs on which `produce` is 0. -/
def pts : Fin 5 → (Bool × Bool) × (Bool × Bool)
  | 0 => ((false, false), (false, false)) | 1 => ((false, false), (true, false))
  | 2 => ((false, false), (false, true)) | 3 => ((false, false), (true, true))
  | 4 => ((true, false), (false, false))
theorem pts_zero : ∀ i, prod2 (pts i).1 (pts i).2 = (false, false) := by decide
theorem pts_dist : ∀ i j : Fin 5, i ≠ j → ¬ ((pts i).1 = (pts j).1 ∧ (pts i).2 = (pts j).2) := by decide
theorem no_register (t u : Bool × Bool → Bool × Bool → Bool × Bool) (ht : ∀ x y, t x y = prod2 x y)
    (inj : ∀ x y x' y', (t x y, u x y) = (t x' y', u x' y') → x = x' ∧ y = y') : False := by
  let p := pts
  have zero : ∀ i, t (p i).1 (p i).2 = (false, false) := fun i => by rw [ht]; exact pts_zero i
  have clash : ∀ i j : Fin 5, i ≠ j → u (p i).1 (p i).2 ≠ u (p j).1 (p j).2 := by
    intro i j hij e
    exact pts_dist i j hij (inj (p i).1 (p i).2 (p j).1 (p j).2 (by rw [zero i, zero j, e]))
  have pg := pigeon (u (p 0).1 (p 0).2).1 (u (p 0).1 (p 0).2).2 (u (p 1).1 (p 1).2).1 (u (p 1).1 (p 1).2).2
    (u (p 2).1 (p 2).2).1 (u (p 2).1 (p 2).2).2 (u (p 3).1 (p 3).2).1 (u (p 3).1 (p 3).2).2
    (u (p 4).1 (p 4).2).1 (u (p 4).1 (p 4).2).2
  have cl : ∀ i j : Fin 5, i ≠ j → ((u (p i).1 (p i).2).1, (u (p i).1 (p i).2).2) ≠
      ((u (p j).1 (p j).2).1, (u (p j).1 (p j).2).2) := fun i j h e =>
    clash i j h (Prod.ext (congrArg Prod.fst e) (congrArg Prod.snd e))
  rcases pg with e | e | e | e | e | e | e | e | e | e
  · exact cl 0 1 (by decide) e
  · exact cl 0 2 (by decide) e
  · exact cl 0 3 (by decide) e
  · exact cl 0 4 (by decide) e
  · exact cl 1 2 (by decide) e
  · exact cl 1 3 (by decide) e
  · exact cl 1 4 (by decide) e
  · exact cl 2 3 (by decide) e
  · exact cl 2 4 (by decide) e
  · exact cl 3 4 (by decide) e
/-- No step on two registers that erases nothing outputs `produce` in either register. -/
theorem produce_needs_register (s : Bool × Bool → Bool × Bool → (Bool × Bool) × (Bool × Bool))
    (inj : ∀ x y x' y', s x y = s x' y' → x = x' ∧ y = y') :
    ¬ (∀ x y, (s x y).1 = prod2 x y) ∧ ¬ (∀ x y, (s x y).2 = prod2 x y) := by
  refine ⟨fun h => no_register (fun x y => (s x y).1) (fun x y => (s x y).2) h fun x y x' y' e => inj x y x' y' e,
    fun h => no_register (fun x y => (s x y).2) (fun x y => (s x y).1) h fun x y x' y' e => inj x y x' y' ?_⟩
  simp only [Prod.mk.injEq] at e
  exact Prod.ext e.2 e.1
end ProducePrice
namespace Comparison
variable {V : Type} (C : Comparison V)
/-- One extra register suffices in every comparison space: (x, y, z) ↦ (x, y, z + produce(x, y)) erases nothing,
    and with z = 0 its third register is produce(x, y). -/
theorem produce_one_register (x y z z' : V) (h : C.add z (C.prod x y) = C.add z' (C.prod x y)) : z = z' := by
  have e := congrArg (fun w => C.add w (C.prod x y)) h
  simp only at e
  rwa [C.add_assoc, C.add_self, C.add_zero, C.add_assoc, C.add_self, C.add_zero] at e
theorem produce_one_register_out (x y : V) : C.add C.zero (C.prod x y) = C.prod x y := C.zero_add' _
end Comparison
