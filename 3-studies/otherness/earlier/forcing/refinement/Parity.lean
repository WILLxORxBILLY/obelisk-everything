import Conserved

/-!
Congruence tests for the number of single-shift moves in a certificate.
Two integer functions suffice. Each doubles under H, and testing a move
against it leaves just the label value modulo four. A label in the image
of H twice improves the congruence to modulus eight.
-/
namespace Forcing.Reconstruction.Copies.Cover
open Forcing.Reconstruction.Copies.Repeat
noncomputable section

def Detect (z : Bag) (p m : ℤ) :=
  ∃ (r : Words →ₗ[ℤ] ℤ) (b : ℤ),
    (∀ x y : Bag, m ∣ (r (atom (x+y) + atom (x-y) - (atom (z+H x) + atom (H y))) + b)) ∧
    (∀ a : ℤ, m ∣ a*b → p ∣ a)

private theorem odd_coprime {b : ℤ} (hb : _root_.Odd b) : IsCoprime (2 : ℤ) b := by
  obtain ⟨j,rfl⟩ := hb
  exact ⟨-j,1,by ring⟩

theorem detect_odd (z : Bag) (h : Detect z 4 4) : Detect z 2 2 := by
  obtain ⟨r,b,e,d⟩ := h
  have hb : _root_.Odd b := by
    by_contra he
    obtain ⟨j,hj⟩ := Int.not_odd_iff_even.mp he
    have w := d 2 ⟨j,by rw [hj]; ring⟩
    exact (by decide : ¬ (4 : ℤ) ∣ 2) w
  exact ⟨r,b,fun x y => dvd_trans (by decide : (2 : ℤ) ∣ 4) (e x y),
    fun _ h => (odd_coprime hb).dvd_of_dvd_mul_right h⟩

private structure TestForm (q : Bag → ℤ) (b : Bag → Bag → ℤ) : Prop where
  double : ∀ v, q (H v) = 2 * q v
  move : ∀ z x y, q (x+y) + q (x-y) - (q (z+H x) + q (H y)) + q z = 4 * b z x
  twice : ∀ z x, b (H (H z)) x = -2 * b z x

private def firstQ (v : Bag) : ℤ := (v 0 - v 1)^2 + 2*(v 3)^2
private def secondQ (v : Bag) : ℤ := (v 2 - v 3)^2 + 2*(v 1)^2

private theorem firstForm :
    TestForm firstQ (fun z x => (z 0 - z 1)*x 3 - z 3*(x 0 - x 1)) := by
  constructor <;> intros <;> simp [firstQ,H] <;> ring

private theorem secondForm :
    TestForm secondQ (fun z x => z 1*(x 2 - x 3) - (z 2 - z 3)*x 1) := by
  constructor <;> intros <;> simp [secondQ,H] <;> ring

private theorem test_or_image (z : Bag) :
    (∃ q b, TestForm q b ∧ _root_.Odd (q z)) ∨ ∃ v, z = H v := by
  by_cases h : _root_.Odd (z 0 - z 1)
  · left
    refine ⟨_,_,firstForm,?_⟩
    obtain ⟨j,hj⟩ := h
    exact ⟨2*j^2+2*j+(z 3)^2,by rw [firstQ,hj]; ring⟩
  by_cases g : _root_.Odd (z 2 - z 3)
  · left
    refine ⟨_,_,secondForm,?_⟩
    obtain ⟨j,hj⟩ := g
    exact ⟨2*j^2+2*j+(z 1)^2,by rw [secondQ,hj]; ring⟩
  obtain ⟨i,hi⟩ := Int.not_odd_iff_even.mp h
  obtain ⟨j,hj⟩ := Int.not_odd_iff_even.mp g
  right
  refine ⟨![z 2 - j,j,i-z 0,-i],?_⟩
  funext k
  fin_cases k <;> simp [H] <;> omega

private theorem to_detect {q : Bag → ℤ} {b : Bag → Bag → ℤ} (form : TestForm q b)
    {z : Bag} {p m : ℤ} (mov : ∀ x, m ∣ 4 * b z x)
    (dvd : ∀ a : ℤ, m ∣ a*q z → p ∣ a) : Detect z p m := by
  let r := Finsupp.linearCombination ℤ q
  have atom_q (x : Bag) : r (atom x) = q x := by
    simp [r,atom,Finsupp.linearCombination_single]
  refine ⟨r,q z,fun x y => ?_,dvd⟩
  rw [map_sub,map_add,map_add,atom_q,atom_q,atom_q,atom_q,form.move]
  exact mov x

theorem cases_z (z : Bag) :
    Detect z 4 4 ∨ ((∃ v, z = H v) ∧ (Detect z 2 4 ∨ Detect z 2 8)) ∨
      (∃ v, z = (2:ℤ) • H v) := by
  rcases test_or_image z with ⟨q,b,f,h⟩ | ⟨u,rfl⟩
  · left
    have c : IsCoprime (4 : ℤ) (q z) := by
      rw [show (4 : ℤ) = 2^2 by decide]
      exact (odd_coprime h).pow_left
    exact to_detect f (fun _ => dvd_mul_right _ _) (fun _ ha => c.dvd_of_dvd_mul_right ha)
  right
  rcases test_or_image u with ⟨q,b,f,h⟩ | ⟨v,rfl⟩
  · refine .inl ⟨⟨u,rfl⟩,.inl (to_detect f (fun _ => dvd_mul_right _ _) ?_)⟩
    intro a ha
    apply (odd_coprime h).dvd_of_dvd_mul_right
    rw [f.double,show (4 : ℤ) = 2*2 by decide,mul_left_comm a] at ha
    exact (mul_dvd_mul_iff_left (by decide : (2 : ℤ) ≠ 0)).mp ha
  rcases test_or_image v with ⟨q,b,f,h⟩ | ⟨w,rfl⟩
  · refine .inl ⟨⟨H v,rfl⟩,.inr (to_detect f ?_ ?_)⟩
    · intro x
      exact ⟨-b v x,by rw [f.twice]; ring⟩
    · intro a ha
      apply (odd_coprime h).dvd_of_dvd_mul_right
      have t : q (H (H v)) = 4 * q v := by rw [f.double,f.double]; ring
      rw [t,show (8 : ℤ) = 4*2 by decide,mul_left_comm a] at ha
      exact (mul_dvd_mul_iff_left (by decide : (4 : ℤ) ≠ 0)).mp ha
  · exact .inr ⟨-w,by rw [square,reversed,two_smul]; abel⟩

end
end Forcing.Reconstruction.Copies.Cover
#print axioms Forcing.Reconstruction.Copies.Cover.cases_z
#print axioms Forcing.Reconstruction.Copies.Cover.detect_odd
