import NineEditBoundary
open Finset
namespace QB.Space
variable {V : Type} [Fintype V] (A : Space V) (g h : V → ℤ)
theorem twistedMass (q : ℤ) (pos : 2 ≤ q) (size : (Fintype.card V : ℤ) = q^2)
    (gz : g A.z = 1) (gu : UnitS g) (cl : A.Clean g) (a : V) (neg : g a = -1) (hi : 2 < A.W g a) : (∑ x, g x) = -q := by
  let f := fun x => g x * A.b a x
  have u : UnitS f := by
    intro x
    rcases gu x with i|i <;> rcases A.unit a x with j|j <;> simp [f,i,j]
  have z : f A.z = 1 := by simp [f,gz,A.bz]
  have c : A.Clean f := by
    intro x y
    by_cases b : A.b x y = -1
    · have l : f (A.add x y) = -(f x * f y) := by
        unfold f
        rw [A.mul,A.law g gu cl _ _ b]
        ring
      rcases u x with i|i <;> rcases u y with j|j <;> simp [Bad,line,oddBit,b,l,i,j]
    · simp [Bad,line,oddBit,b]
  obtain ⟨p,m⟩ := A.cleanMass f z u c hi q (by omega) size
  have fa : f a = -1 := by simp [f,neg,A.alt]
  have l := (A.twist f p q m a fa).2.1
  have e : (fun x => f x * A.b a x) = g := by
    funext x
    rcases A.unit a x with i|i <;> simp [f,i]
  rwa [e] at l

theorem nextCost (q : ℤ) (hq : 16 ≤ q) (size : (Fintype.card V : ℤ) = q^2)
    (gz : g A.z = 1) (gu : UnitS g) (cl : A.Clean g)
    (hz : h A.z = 1) (hu : UnitS h) (mass : ∑ x, h x = q+2)
    (near : dist h g ≤ q+5) (low : ∑ x, g x ≤ 2) :
    q^3 ≤ 16*triples (A.Full h) := by
  obtain ⟨c,d,nn⟩ := A.counts h g hu gu hz
  have z : bits g A.z = 1 := by simp [bits,gz]
  let a := ∑ x, A.ins h g x
  let b := ∑ x, del h g x
  have i : q ≤ 2*a := by unfold a; omega
  have j : 2*b ≤ 2*a-q := by unfold a b; omega
  have l : a ≤ q+5 := by unfold a; omega
  have v := binarySum g gu

  have w (x : V) (nx : x ≠ A.z) (ng : g x = -1) :
      2 * A.W (bits g) x ≤ 2 + (2*a-q) := by
    have t := A.cleanWalshCap g q (by omega) size gz gu cl x
    have l' : A.W g x ≤ 2 + (2*a-q) := by
      by_cases u : 2 < A.W g x
      · have := A.twistedMass g q (by omega) size gz gu cl x ng u
        unfold a; omega
      omega
    have e (y : V) : 2 * (bits g y * A.b x y) = A.b x y + g y * A.b x y := by
      rcases gu y with s|s <;> simp [bits,s]; ring
    unfold W at *
    have r := sum_congr (s₁ := univ) rfl (fun y _ => e y)
    rw [←mul_sum,sum_add_distrib,A.orth x nx] at r
    omega
  have s (x : V) : -b ≤ A.W (del h g) x := by
    unfold b
    rw [←sum_neg_distrib]
    apply sum_le_sum
    intro y _
    rcases A.unit x y with e|e <;> unfold del <;> split <;> rw [e] <;> decide
  let L := q^2+5*q-10*a
  have p (x : V) : L * A.ins h g x ≤ 2 * (A.ins h g x *
      ((∑ y, bits g y) - A.W (bits g) x - 2*(∑ y, del h g y) + 2*A.W (del h g) x)) := by
    unfold ins
    split
    · rename_i e
      have wx := w x e.1 e.2.2
      have sx := s x
      unfold L a
      unfold a b at j
      unfold a at wx
      unfold b at sx
      omega
    · simp
  have t := sum_le_sum (s := univ) (fun x _ => p x)
  rw [←mul_sum,←mul_sum,←A.scoreSum h g] at t
  have u := (A.balanceEdits h g hu gu cl).1

  have step : 0 ≤ q^2-10*a := by nlinarith
  have t' : L*a ≤ 8*triples (A.Full h) := by unfold a; omega
  unfold L at t'
  nlinarith only [t',mul_nonneg (sub_nonneg.mpr i) step]

theorem nextLocate (q : ℤ) (hq : 16 ≤ q) (size : (Fintype.card V : ℤ) = q^2)
    (even : ∃ w : ℤ, q^2 = 2*w) (hz : h A.z = 1) (hu : UnitS h)
    (mass : ∑ x, h x = q+2) (few : 16*triples (A.Full h) ≤ q^3-4*q) :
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

theorem nextClose (q : ℤ) (k : ℕ) (hq : 16 ≤ q) (big : 2*(k:ℤ) = q+2)
    (size : (Fintype.card V : ℤ) = q^2) (even : ∃ w : ℤ, q^2 = 2*w)
    (hz : h A.z = 1) (hu : UnitS h) (mass : ∑ x, h x = q+2)
    (few : 8*triples (A.Full h) ≤ threshold q k) :
    ∃ g, A.Base g q ∧ dist h g ≤ 2*(k:ℤ)-1 := by
  unfold threshold at few

  have top : 16*triples (A.Full h) ≤ q^3-4*q := by
    have e : 2*((k:ℤ)*(q^2+2*q-8*((k:ℤ)-1))) = q^3-4*q := by
      rw [←mul_assoc,big]
      have : 8*((k:ℤ)-1) = 4*q := by omega
      rw [this]; ring
    omega
  obtain ⟨g,b,d⟩ := A.nextLocate h q hq size even hz hu mass top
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
  have s : 0 < q^2+2*q+8-8*(a+k) := by nlinarith
  have y : a ≤ k := by
    by_contra! no
    change a * _ ≤ _ at l
    nlinarith only [mul_pos (sub_pos.mpr no) s,l,few]
  unfold a at *
  omega
end QB.Space
