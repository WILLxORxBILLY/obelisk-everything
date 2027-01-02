import Cost
open Finset
namespace QB.Space
variable {V : Type} [Fintype V] (A : Space V) (h : V → ℤ)

theorem halfLocate (q : ℤ) (hq : 16 ≤ q) (size : (Fintype.card V : ℤ) = q^2)
    (even : ∃ w : ℤ, q^2 = 2*w) (hz : h A.z = 1) (hu : UnitS h)
    (mass : ∑ x, h x = q+2) (few : 16*triples (A.Full h) ≤ q*(q^2-2*q+8)) :
    ∃ g, A.Base g q ∧ dist h g ≤ q+3 := by
  let r := (q+3).toNat
  have er : (r:ℤ) = q+3 := by unfold r; omega
  have u := A.upper h hu hz q (by omega) size mass
  rw [A.six _ (A.reg h).1,A.six _ (A.reg h).2] at u
  have cost : reserve r r (Fintype.card V) (triples (A.Bad h)) := by
    unfold reserve
    rw [size,er]
    nlinarith only [u,few,hq,sq_nonneg (q-16)]
  have sz : 12*(r:ℤ)+4 ≤ (Fintype.card V : ℤ) := by rw [size,er]; nlinarith
  rw [←size] at even
  obtain ⟨g,z,w,c,d⟩ := A.decodeRadius h r r le_rfl sz even hz hu cost
  rw [er] at d
  have high : 2 < ∑ x, g x := by
    by_contra! low
    exact (not_lt.mpr few) (A.lowCost g h q hq size z w c hz hu mass d low)
  obtain ⟨p,m⟩ := A.cleanMass g z w c high q (by omega) size
  exact ⟨g,⟨z,w,p,m⟩,d⟩

theorem halfClose (q : ℤ) (k : ℕ) (hq : 16 ≤ q) (big : 2*(k:ℤ) ≤ q)
    (size : (Fintype.card V : ℤ) = q^2) (even : ∃ w : ℤ, q^2 = 2*w)
    (hz : h A.z = 1) (hu : UnitS h) (mass : ∑ x, h x = q+2)
    (few : 8*triples (A.Full h) ≤ threshold q k) :
    ∃ g, A.Base g q ∧ dist h g ≤ 2*(k:ℤ)-1 := by
  unfold threshold at few
  have top : 16*triples (A.Full h) ≤ q*(q^2-2*q+8) := by
    have t : 0 ≤ q^2-2*q+8-8*(k:ℤ) := by nlinarith
    nlinarith only [few,mul_nonneg (sub_nonneg.mpr big) t]
  obtain ⟨g,b,d⟩ := A.halfLocate h q hq size even hz hu mass top
  refine ⟨g,b,?_⟩
  obtain ⟨i,j,_⟩ := A.counts h g hu b.2.1 hz
  rw [b.2.2.2] at i
  have z : bits g A.z = 1 := by simp [bits,b.1]
  have l := (A.simpleBound h g q b hu).1
  rw [size] at l
  let a := ∑ x, A.ins h g x
  have e : (∑ x, del h g x) = a-1 := by unfold a; omega
  rw [e] at l
  have r : 2*a ≤ q+4 := by unfold a at *; omega
  have s : 0 < q^2+2*q+8-8*(a+k) := by nlinarith
  have y : a ≤ k := by
    by_contra! no
    change a * _ ≤ _ at l
    nlinarith only [mul_pos (sub_pos.mpr no) s,l,few]
  unfold a at *
  omega
end QB.Space
#print axioms QB.Space.halfLocate
#print axioms QB.Space.halfClose
