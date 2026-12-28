import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Tactic.Ring

/-! Count the incoming command phases in visible boundary cycles.
    No frequency or crossing equation appears in the lower bound. -/
open Finset Function
set_option autoImplicit false
namespace SweepCost
variable {J V C A : Type} [Fintype J] [Fintype C] [Fintype V] [Fintype A]
    [DecidableEq C] [AddCommGroup A]

/-- One XOR shift enters twice, once in each direction of the swap.
    Its two boundary-cycle indices may coincide. -/
def delta (incoming outgoing : J → C) (shift : J → A) (o : C) :=
    ∑ j, ((if incoming j = o then shift j else 0) + (if outgoing j = o then shift j else 0))

omit [Fintype A] in
theorem cancel (binary : ∀ z : A, z+z=0) (i o : J → C) (s : J → A) :
    ∑ c, delta i o s c = 0 := by
  unfold delta
  rw [sum_comm]
  apply sum_eq_zero
  intro j _
  rw [sum_add_distrib]
  simp [binary]

/-- j indexes command positions within the period. First arrival ranks can
    use arbitrary reference starts independently for different cycles. -/
def arrive (i : J → C) (v : J → V) (a : J → A) (d : C → A) (p : J × Bool) :=
  (i p.1,v p.1,if p.2 then a p.1 + d (i p.1) else a p.1)

omit [DecidableEq C] in
theorem twice_bound {i : J → C} {v : J → V} {a : J → A} {d : C → A}
    (full : Surjective (arrive i v a d)) :
    Fintype.card C * (Fintype.card V * Fintype.card A) ≤ Fintype.card J * 2 := by
  simpa [Fintype.card_prod] using Fintype.card_le_of_surjective _ full

theorem lower [Nonempty C] (binary : ∀ z : A, z+z=0)
    (i o : J → C) (s : J → A) (v : J → V) (a : J → A)
    (full : Surjective (arrive i v a (delta i o s))) :
    Fintype.card V * Fintype.card A ≤ Fintype.card J := by
  by_cases h : 2 ≤ Fintype.card C
  · have e := twice_bound full
    have bound := Nat.mul_le_mul_right (Fintype.card V * Fintype.card A) h
    omega
  have hc := Fintype.card_pos (α := C)
  have ss : Subsingleton C := Fintype.card_le_one_iff_subsingleton.mp (by omega)
  let c := Classical.arbitrary C
  have zero (u : C) : delta i o s u = 0 := by
    have all := cancel binary i o s
    rw [sum_eq_single_of_mem u (mem_univ u)
      (fun b _ ne => False.elim (ne (ss.elim b u)))] at all
    exact all
  have onto : Surjective (fun j => (v j,a j)) := by
    rintro ⟨x,y⟩
    obtain ⟨⟨j,b⟩,e⟩ := full (c,x,y)
    refine ⟨j, ?_⟩
    simpa [arrive,zero] using congrArg Prod.snd e
  simpa [Fintype.card_prod] using Fintype.card_le_of_surjective _ onto

omit [DecidableEq C] in
theorem tight {i : J → C} {v : J → V} {a : J → A} {d : C → A}
    (two : Fintype.card C = 2) (card : Fintype.card V * Fintype.card A = Fintype.card J)
    (full : Surjective (arrive i v a d)) : Bijective (arrive i v a d) := by
  rw [Fintype.bijective_iff_surjective_and_card]
  exact ⟨full,by simp [Fintype.card_prod,card,two,Nat.mul_comm]⟩

#print axioms cancel
#print axioms twice_bound
#print axioms lower
#print axioms tight
end SweepCost
