import Decode10
open Finset
namespace QB.Space
variable {V : Type} [Fintype V] (A : Space V) (g : V → ℤ)

/-- A positive Walsh coefficient above two forces the full quadratic mass after twisting. -/
theorem cleanWalshCap (q : ℤ) (pos : 2 ≤ q) (size : (Fintype.card V : ℤ) = q^2)
    (gz : g A.z = 1) (gu : UnitS g) (cl : A.Clean g) (a : V) : A.W g a ≤ q := by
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
  change (∑ x, f x) ≤ q
  by_cases m : 2 < ∑ x, f x
  · exact (A.cleanMass f z u c m q (by omega) size).2.le
  omega

theorem smallMassCost (size : (Fintype.card V : ℤ) = 256)
    (gz : g A.z = 1) (gu : UnitS g) (cl : A.Clean g)
    (h : V → ℤ) (hz : h A.z = 1) (hu : UnitS h) (mass : ∑ x, h x = 18)
    (near : dist h g ≤ 10) (low : ∑ x, g x ≤ 2) : 230 ≤ triples (A.Full h) := by
  obtain ⟨c,d,_⟩ := A.counts h g hu gu hz
  have z : bits g A.z = 1 := by simp [bits,gz]
  have i : 8 ≤ ∑ x, A.ins h g x := by omega
  have j : (∑ x, del h g x) ≤ 1 := by omega
  have v := binarySum g gu
  have b : 127 ≤ ∑ x, bits g x := by omega
  have w (x : V) (nx : x ≠ A.z) : A.W (bits g) x ≤ 8 := by
    have t := A.cleanWalshCap g 16 (by decide) (by norm_num;exact size) gz gu cl x
    have l (y : V) : 2 * (bits g y * A.b x y) = A.b x y + g y * A.b x y := by
      rcases gu y with e|e <;> simp [bits,e]; ring
    unfold W at *
    have e := sum_congr (s₁ := univ) rfl (fun y _ => l y)
    rw [←mul_sum,sum_add_distrib,A.orth x nx] at e
    omega
  have s (x : V) : -(∑ y, del h g y) ≤ A.W (del h g) x := by
    rw [←sum_neg_distrib]
    apply sum_le_sum
    intro y _
    rcases A.unit x y with e|e <;> unfold del <;> split <;> rw [e] <;> decide
  have p (x : V) : 115 * A.ins h g x ≤ A.ins h g x *
      ((∑ y, bits g y) - A.W (bits g) x - 2*(∑ y, del h g y) + 2*A.W (del h g) x) := by
    unfold ins
    split
    · rename_i e
      have := w x e.1
      have := s x
      omega
    · simp
  have t := sum_le_sum (s := univ) (fun x _ => p x)
  rw [←mul_sum,←A.scoreSum h g] at t
  have u := (A.balanceEdits h g hu gu cl).1
  omega
end QB.Space
#print axioms QB.Space.cleanWalshCap
#print axioms QB.Space.smallMassCost
