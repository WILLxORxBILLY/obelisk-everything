import FirstBreak
open Finset
namespace QB.Space
variable {V : Type} [Fintype V] (A : Space V) (h : V → ℤ)
theorem windowLocate (q : ℤ) (hq : 16 ≤ q) (size : (Fintype.card V : ℤ) = q^2)
    (even : ∃ w : ℤ, q^2 = 2*w) (hz : h A.z = 1) (hu : UnitS h)
    (mass : ∑ x, h x = q+2) (few : 16*triples (A.Full h) ≤ q^3-2*q) :
    ∃ g, A.Base g q ∧ dist h g ≤ q+5 := by
  let r := (q+5).toNat
  have er : (r:ℤ) = q+5 := by unfold r; omega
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
    have := A.nextCost g h q hq size z w c hz hu mass d low
    omega
  obtain ⟨p,m⟩ := A.cleanMass g z w c high q (by omega) size
  exact ⟨g,⟨z,w,p,m⟩,d⟩

theorem windowClose (q : ℤ) (k : ℕ) (hq : 16 ≤ q) (big : 2*(k:ℤ) = q+2)
    (size : (Fintype.card V : ℤ) = q^2) (even : ∃ w : ℤ, q^2 = 2*w)
    (hz : h A.z = 1) (hu : UnitS h) (mass : ∑ x, h x = q+2)
    (few : 16*triples (A.Full h) ≤ q^3-2*q) :
    ∃ g, A.Base g q ∧ dist h g ≤ 2*(k:ℤ)-1 := by
  have poly : 2*((k:ℤ)*(q^2+2*q-8*((k:ℤ)-1))) = q^3-4*q := by
    rw [←mul_assoc,big]
    have : 8*((k:ℤ)-1) = 4*q := by omega
    rw [this]; ring
  obtain ⟨g,b,d⟩ := A.windowLocate h q hq size even hz hu mass few
  refine ⟨g,b,?_⟩
  obtain ⟨i,j,_⟩ := A.counts h g hu b.2.1 hz
  rw [b.2.2.2] at i
  have z : bits g A.z = 1 := by simp [bits,b.1]
  have l := (A.simpleBound h g q b hu).1
  rw [size] at l
  let a := ∑ x, A.ins h g x
  have e : (∑ x, del h g x) = a-1 := by unfold a; omega
  rw [e] at l
  have r : 2*a ≤ q+6 := by unfold a at *; omega
  have s : q < q^2+2*q+8-8*(a+k) := by nlinarith
  have y : a ≤ k := by
    by_contra! no
    change a * _ ≤ _ at l
    have one : 1 ≤ a-(k:ℤ) := by omega
    nlinarith only [mul_nonneg (sub_nonneg.mpr one) (show 0 ≤ q^2+2*q+8-8*(a+k) by omega),s,poly,l,few]
  unfold a at *
  omega
end QB.Space

namespace QB.Table
open QB.Space
variable {I : Type} [Fintype I] (T : Table I)
theorem breakWindow (m k : ℕ) (hq : 16 ≤ (2:ℤ)^m) (big : 2*(k:ℤ) = 2^m+2)
    (rank : T.Rank (2*m)) (c : T.profiles.card = limit m + 1)
    (out : T.space.Beyond T.H ((2:ℤ)^m) k)
    (few : 16*triples (T.space.Full T.H) ≤ ((2:ℤ)^m)^3-2*2^m) :
    ∃ g, T.space.Base g ((2:ℤ)^m) ∧ dist T.H g = 2*(k:ℤ)-1 ∧
      (∑ x, T.space.ins T.H g x) = k ∧ (∑ x, del T.H g x) = (k:ℤ)-1 := by
  have even : ∃ w : ℤ, ((2:ℤ)^m)^2 = 2*w := by
    cases m with
    | zero => norm_num at hq
    | succ n => exact ⟨2*((2:ℤ)^n)^2,by rw [pow_succ]; ring⟩
  have mass := T.onePastMass m rank c
  obtain ⟨g,b,d⟩ := T.space.windowClose T.H _ k hq big (T.size rank) even T.h0 T.hu mass few
  obtain ⟨i,j,_⟩ := T.space.counts T.H g T.hu b.2.1 T.h0
  rw [b.2.2.2] at i
  have z : bits g T.space.z = 1 := by simp [bits,b.1]
  have u := out g b
  exact ⟨g,b,by omega,by omega,by omega⟩
end QB.Table
#print axioms QB.Space.windowLocate
#print axioms QB.Space.windowClose
#print axioms QB.Table.breakWindow
#print axioms Obelisk.recovery_iff_constant_on_fibres
