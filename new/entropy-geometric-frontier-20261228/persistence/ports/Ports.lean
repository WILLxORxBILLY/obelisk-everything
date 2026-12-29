import Mathlib.GroupTheory.Perm.Cycle.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod

/-! Local port permutations and one requested address.
   The relative-to-physical conversion is a fixed offset permutation. -/
set_option autoImplicit false
namespace LocalPorts
open Equiv Function
variable {X L : Type}

def step (turn : L → Perm X) (choose : X → Perm L) : Perm (X × L) where
  toFun z := let b := choose z.1 z.2; (turn b z.1,b)
  invFun z := let x := (turn z.2).symm z.1; (x,(choose x).symm z.2)
  left_inv := by rintro ⟨x,b⟩; simp
  right_inv := by rintro ⟨x,b⟩; simp

theorem one {W : Type} (P : Perm W) (target : W)
    (live : ∀ z, ∃ n : ℕ, (P^n) z = target) : P.IsCycleOn Set.univ := by
  have reach (z : W) : P.SameCycle z target := by
    obtain ⟨n,e⟩ := live z
    exact ⟨n,by rw [zpow_natCast]; exact e⟩
  exact ⟨Set.bijOn_univ.mpr P.bijective, fun x _ y _ => (reach x).trans (reach y).symm⟩

variable [Fintype X] [Fintype L] (P : Perm (X × L))
def count (q : X → ℕ) (z : X × L) :=
  ∑ n : Fin (Fintype.card (X × L)), q (((P^n.val) z).1)

theorem total (target : X × L) (live : ∀ z, ∃ n : ℕ, (P^n) z = target)
    (q : X → ℕ) (z : X × L) :
    count P q z = Fintype.card L * ∑ x, q x := by
  have h : P.IsCycleOn ↑(Finset.univ : Finset (X × L)) := by
    rw [Finset.coe_univ]
    exact one P target live
  have all : Bijective (fun n : Fin (Fintype.card (X × L)) => (P^n.val) z) := by
    refine (Fintype.bijective_iff_injective_and_card _).mpr ⟨?_,Fintype.card_fin _⟩
    intro i j e
    exact Fin.ext (h.injOn_pow_apply (Finset.mem_univ z)
      (by change i.val < _; simpa using i.isLt) (by change j.val < _; simpa using j.isLt) e)
  calc
    _ = ∑ x : X × L, q x.1 :=
      Fintype.sum_equiv (Equiv.ofBijective _ all) _ _ (fun _ => rfl)
    _ = _ := by rw [Fintype.sum_prod_type_right]; simp

variable {I B : Type} [Fintype I] [Fintype B] [DecidableEq I] [DecidableEq B]
theorem ratio (turn : L → Perm (I × B)) (choose : (I × B) → Perm L)
    (target : (I × B) × L)
    (live : ∀ z, ∃ n : ℕ, (step turn choose ^ n) z = target)
    (flat : I) (word : I × B) (z : (I × B) × L) :
    count (step turn choose) (fun x => if x.1=flat then 1 else 0) z =
    Fintype.card B * count (step turn choose) (fun x => if x=word then 1 else 0) z := by
  rw [total _ target live, total _ target live]
  have h : (∑ x : I × B, if x.1=flat then 1 else 0 : ℕ) = Fintype.card B := by
    rw [Fintype.sum_prod_type_right]
    simp
  rw [h]
  simp [mul_comm]

#print axioms one
#print axioms total
#print axioms ratio
end LocalPorts
