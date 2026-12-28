import Active
open Finset
open scoped InnerProductSpace ComplexConjugate
noncomputable section
namespace Cube.Both
variable {D B : Type} [Fintype D] [DecidableEq D] [DecidableEq B]

lemma zSplit (v : Ket D) (hv : ‖v‖ = 1) (f : X D → B) (state : blockState v f)
    (i j : X D) (d : f i ≠ f j) :
    ⟪P (false,i) v,P (false,j) v⟫_ℂ =
    ⟪P (false,i) v,v⟫_ℂ * ⟪v,P (false,j) v⟫_ℂ := by
  have unit : ⟪v,v⟫_ℂ = 1 := by rw [inner_self_eq_norm_sq_to_K,hv]; simp
  conv_lhs => rw [← mul_one ⟪_,_⟫_ℂ,← unit]
  simp only [dot,sum_mul,mul_sum,← Fintype.sum_prod_type']
  apply Fintype.sum_equiv (exchangeBits f (f j))
  rintro ⟨w,z⟩
  have a : splice f (f j) z w i = z i := ite_eq_right d
  have b : splice f (f j) w z j = z j := ite_eq_left rfl
  have h := state (f j) z w
  have k := congrArg (fun x : ℂ => conj x) h
  simp only [map_mul] at k
  simp only [exchangeBits,Equiv.coe_fn_mk,P,PiLp.toLp_apply,Bool.false_eq_true,ite_false,a,b,map_mul]
  linear_combination (signZ (z j)*conj (signZ (z i))*conj (v z)*conj (v w)) * h.symm +
    (signZ (z j)*conj (signZ (z i))*v (splice f (f j) z w)*v (splice f (f j) w z)) * k.symm

def reads (u v : Ket D) (side : Bool) : Prop :=
  (∀ i, ⟪v,P (false,i) v⟫_ℂ = ⟪u,P (side,i) u⟫_ℂ) ∧
  ∀ i j, corr v (false,i) (false,j) = corr u (side,i) (side,j)

theorem depth (u : Ket D) (h : active u) (v : Ket D) (hv : ‖v‖ = 1)
    (side : Bool) (ch : reads u v side) (f : X D → B) (state : blockState v f) :
    ∀ i j, f i = f j := by
  intro i j
  by_contra ne
  have p := h.2 (side,i) (side,j) rfl
  rw [← ch.2,corr,zSplit v hv f state i j ne,ch.1,h.1,mul_zero,norm_zero] at p
  exact lt_irrefl _ p

theorem primal (u : Ket D) (hu : ‖u‖ = 1) (h : active u) (f : X D → B)
    (state : blockState u f) : ∀ i j, f i = f j :=
  depth u h u hu false ⟨fun _ => rfl,fun _ _ => rfl⟩ f state
end Cube.Both
