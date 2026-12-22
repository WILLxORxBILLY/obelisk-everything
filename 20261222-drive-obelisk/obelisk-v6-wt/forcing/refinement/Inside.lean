import Conserved

/-! Scaling inside a bracket. All equalities take place in the integer
quotient of the one-occurrence moves, including its possible torsion. -/
namespace Forcing.Reconstruction.Copies.Cover
open Forcing.Reconstruction.Copies.Repeat
noncomputable section

abbrev Read (z : Bag) := Words ⧸ rel z
def proj (z : Bag) : Words →ₗ[ℤ] Read z := (rel z).mkQ
def val (z v : Bag) : Read z := proj z (atom v) - proj z (atom 0)

theorem gone {z : Bag} {d : Words} : proj z d = 0 ↔ d ∈ rel z :=
  Submodule.Quotient.mk_eq_zero _

@[simp] theorem nil_val (z : Bag) : val z 0 = 0 := sub_self _

theorem rule (z x y : Bag) : val z (x+y) + val z (x-y) = val z (z+H x) + val z (H y) := by
  have h : atom (x+y) + atom (x-y) - (atom (z + H x) + atom (H y)) ∈ rel z :=
    Submodule.subset_span ⟨x,y,rfl⟩
  rw [← gone,map_sub,map_add,map_add,sub_eq_zero] at h
  unfold val
  rw [sub_add_sub_comm,h,sub_add_sub_comm]

theorem shifted (z x : Bag) : val z (z+H x) = val z (H x) :=
  right_shift (rule z) x

theorem dark (z : Bag) : val z z = 0 := by simpa [hz] using shifted z 0

theorem common_rule (z x y : Bag) :
    val z (x+y) + val z (x-y) = val z (z+H x) + val z (z+H y) := by
  rw [shifted z y,rule]

theorem pool (z x y : Bag) :
    val z (x+y) + val z (x-y) = (val z x + val z x) + (val z y + val z y) :=
  (residue_zero (nil_val z) (common_rule z) x).2 x y

private theorem affine {G : Type*} [AddCommGroup G] (u : ℤ → G) (u0 : u 0 = 0)
    (rec : ∀ j, u (j+1) + u (j-1) = u j + u j) (n : ℤ) : u n = n • u 1 := by
  have step (j : ℤ) : u (j+1) - u j = u j - u (j-1) := by
    rw [sub_eq_sub_iff_add_eq_add,rec]
  have aux (i : ℤ) : u (i+1) - u i = u 1 := by
    induction i using Int.induction_on with
    | zero => simp [u0]
    | succ j ih => rw [step,add_sub_cancel_right,ih]
    | pred j ih => rw [sub_add_cancel,← step,ih]
  induction n using Int.induction_on with
  | zero => simp [u0]
  | succ j ih => rw [add_smul,one_smul,← ih,add_comm (u _),← sub_eq_iff_eq_add,aux]
  | pred j ih =>
    have a := aux (-(j:ℤ)-1)
    rw [sub_add_cancel] at a
    rw [sub_smul,one_smul,← ih,← a]; abel

theorem hom (z x : Bag) (n : ℤ) : val z (n • x) = (n^2) • val z x := by
  let u (m : ℤ) := val z (m • x) - (m^2) • val z x
  have step (m : ℤ) : u (m+1) + u (m-1) = u m + u m := by
    unfold u
    rw [sub_add_sub_comm,add_smul,sub_smul,one_smul,pool,← add_smul,
      show (m+1)^2 + (m-1)^2 = m^2 + m^2 + (1+1) by ring,add_smul,add_smul,add_smul,one_smul]
    abel
  have e := affine u (by simp [u]) step n
  have o : u 1 = 0 := by simp [u]
  rw [o,smul_zero] at e
  exact sub_eq_zero.mp e

theorem linear (z x y : Bag) (n : ℤ) :
    residue (val z) (n • x) y = n • residue (val z) x y := by
  let u (m : ℤ) := residue (val z) (m • x) y
  have step (m : ℤ) : u (m+1) + u (m-1) = u m + u m := by
    unfold u residue
    rw [add_smul,sub_smul,one_smul]
    have p := pool z (m • x + y) x
    rw [add_right_comm _ y x,show m • x+y-x=m • x-x+y by abel] at p
    calc
      _ = (val z (m • x+x+y) + val z (m • x-x+y)) -
          (val z (m • x+x) + val z (m • x-x)) - (val z y + val z y) := by abel
      _ = _ := by rw [p,pool]; abel
  have e := affine u (by simp [u,residue]) step n
  simpa only [u,one_smul] using e

theorem lifted (n : ℤ) (z : Bag) (d : Words) :
    proj z (lift n d) - total d • proj z (atom 0) =
      (n^2) • (proj z d - total d • proj z (atom 0)) := by
  induction d using Finsupp.induction_linear with
  | zero => simp
  | add u v hu hv =>
    simp only [map_add,add_smul,add_sub_add_comm,smul_add,hu,hv]
  | single v a =>
    rw [show Finsupp.single v a = a • atom v by simp [atom]]
    simp only [map_smul,lift_atom,total_atom,smul_eq_mul,mul_one,← smul_sub]
    change a • val z (n • v) = (n^2) • a • val z v
    rw [hom,smul_comm]

end
end Forcing.Reconstruction.Copies.Cover
