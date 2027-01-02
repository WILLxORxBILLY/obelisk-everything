import Inside

/-! A coarse exchange evaluated at a finer label has only one possible
error after multiplication by n. It is independent of both inputs. -/
namespace Forcing.Reconstruction.Copies.Cover
open Forcing.Reconstruction.Copies.Repeat
noncomputable section

def defect (n : ℤ) (z : Bag) := n • val (n • z) z

theorem defect_n (n : ℤ) (z : Bag) : n • defect n z = 0 := by
  rw [defect,← mul_smul,← pow_two,← hom,dark]

theorem cross (n : ℤ) (z x : Bag) : n • residue (val (n • z)) z (H x) = 0 := by
  rw [← linear,residue,shifted,dark,sub_zero,sub_self]

theorem defect_four (n : ℤ) (z : Bag) : (4:ℤ) • defect n z = 0 := by
  have a := cross n z (H z)
  have b : H (H z) = (-2:ℤ) • z := by rw [square]; simp [two_smul]
  have c : z + (-2:ℤ) • z = (-1:ℤ) • z := by simp [two_smul]
  rw [residue,b,c,hom,hom,show (-1:ℤ)^2=1 by decide,show (-2:ℤ)^2=4 by decide,
    one_smul,sub_self,zero_sub,smul_neg,neg_eq_zero] at a
  rw [defect,smul_comm]
  exact a

theorem defect_two (n : ℤ) {z : Bag} (h : ∃ v, z = H v) : (2:ℤ) • defect n z = 0 := by
  obtain ⟨v,rfl⟩ := h
  have a := cross n (H v) v
  rw [residue,← two_smul ℤ,hom,show (2:ℤ)^2=4 by decide,
    show (4:ℤ) = 2+1+1 by decide,add_smul,add_smul,one_smul,add_sub_cancel_right,
    add_sub_cancel_right,smul_comm] at a
  exact a

theorem defect_one (n : ℤ) {z : Bag} (h : ∃ v, z = (2:ℤ) • H v) : defect n z = 0 := by
  obtain ⟨v,rfl⟩ := h
  have a := cross n ((2:ℤ) • H v) v
  have e : (2:ℤ) • H v + H v = (3:ℤ) • H v := by rw [show (3:ℤ)=2+1 by decide,add_smul,one_smul]
  have aux (g : Read (n • ((2:ℤ) • H v))) :
      ((3:ℤ)^2) • g - ((2:ℤ)^2) • g - g = ((2:ℤ)^2) • g := by
    norm_num
    abel
  rw [residue,e,hom _ _ 3,hom _ _ 2,aux,← hom] at a
  exact a

def moveAt (z x y : Bag) :=
  atom (x+y) + atom (x-y) - (atom (z + H x) + atom (H y))

theorem on_move (n : ℤ) (z x y : Bag) :
    n • proj (n • z) (moveAt z x y) = -defect n z := by
  let Z := n • z
  have e := rule Z x y
  rw [shifted] at e
  have t : proj Z (moveAt z x y) = val Z (H x) - val Z (z+H x) := by
    rw [moveAt,map_sub,map_add,map_add]
    unfold val at *
    rw [sub_add_sub_comm, sub_add_sub_comm (proj Z (atom (H x)))] at e
    have a := sub_left_inj.mp e
    rw [a]; abel
  rw [t]
  have c : n • (val Z (z+H x) - val Z z - val Z (H x)) = 0 := cross n z x
  rw [smul_sub,smul_sub,sub_eq_zero] at c
  rw [smul_sub,← c]
  unfold defect Z
  abel

/-- Track the signed number of moves in any one derivation. No unique
choice of derivation or normal form is required. -/
def Tally (z : Bag) (d : Words) (a : ℤ) : Prop :=
  ∀ (r : Words →ₗ[ℤ] ℤ) (m b : ℤ), (∀ x y, m ∣ r (moveAt z x y) + b) →
    m ∣ r d + a*b

theorem certificate (n : ℤ) {d : Words} {z : Bag} (mem : d ∈ rel z) :
    ∃ a : ℤ, n • proj (n • z) d = -(a • defect n z) ∧ Tally z d a := by
  unfold rel at mem
  induction mem using Submodule.span_induction with
  | mem d h =>
    obtain ⟨x,y,rfl⟩ := h
    refine ⟨1,by rw [one_smul]; exact on_move n z x y,?_⟩
    intro r m b hr
    rw [one_mul]
    exact hr x y
  | zero =>
    refine ⟨0,by simp,?_⟩
    intro r m b _
    simp
  | add u v _ _ hu hv =>
    obtain ⟨a,ua,ta⟩ := hu
    obtain ⟨b,vb,tb⟩ := hv
    refine ⟨a+b,by rw [map_add,smul_add,ua,vb,add_smul]; abel,?_⟩
    intro r m c hr
    rw [map_add,add_mul,add_add_add_comm]
    exact dvd_add (ta r m c hr) (tb r m c hr)
  | smul k u _ hu =>
    obtain ⟨a,ua,ta⟩ := hu
    refine ⟨k*a,by rw [map_smul,smul_comm n k,ua,mul_smul,smul_neg],?_⟩
    intro r m c hr
    rw [map_smul,smul_eq_mul,mul_assoc,← mul_add]
    exact dvd_mul_of_dvd_right (ta r m c hr) k

end
end Forcing.Reconstruction.Copies.Cover

#print axioms Forcing.Reconstruction.Copies.Cover.certificate
