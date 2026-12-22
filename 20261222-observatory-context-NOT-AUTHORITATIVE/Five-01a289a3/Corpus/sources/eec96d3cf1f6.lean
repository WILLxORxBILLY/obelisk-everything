import Twist
open Finset
namespace QB.Space
variable {V : Type} [Fintype V] (A : Space V) (g h : V → ℤ)

theorem lowCost (q : ℤ) (hq : 16 ≤ q) (size : (Fintype.card V : ℤ) = q^2)
    (gz : g A.z = 1) (gu : UnitS g) (cl : A.Clean g)
    (hz : h A.z = 1) (hu : UnitS h) (mass : ∑ x, h x = q+2)
    (near : dist h g ≤ q+3) (low : ∑ x, g x ≤ 2) :
    q*(q^2-2*q+8) < 16*triples (A.Full h) := by
  obtain ⟨c,d,nn⟩ := A.counts h g hu gu hz
  have z : bits g A.z = 1 := by simp [bits,gz]
  let a := ∑ x, A.ins h g x
  let b := ∑ x, del h g x
  have i : q ≤ 2*a := by unfold a; omega
  have j : 2*b ≤ 2*a-q := by unfold a b; omega
  have l : a ≤ q+3 := by unfold a; omega
  have v := binarySum g gu
  have w (x : V) (nx : x ≠ A.z) : 2 * A.W (bits g) x ≤ q := by
    have t := A.cleanWalshCap g q (by omega) size gz gu cl x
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
  let L := q^2+2+3*q-8*a
  have p (x : V) : L * A.ins h g x ≤ 2 * (A.ins h g x *
      ((∑ y, bits g y) - A.W (bits g) x - 2*(∑ y, del h g y) + 2*A.W (del h g) x)) := by
    unfold ins
    split
    · rename_i e
      have wx := w x e.1
      have sx := s x
      unfold L a
      unfold a b at j
      unfold b at sx
      omega
    · simp
  have t := sum_le_sum (s := univ) (fun x _ => p x)
  rw [←mul_sum,←mul_sum,←A.scoreSum h g] at t
  have u := (A.balanceEdits h g hu gu cl).1
  have step : 0 ≤ q^2+2-q-8*a := by nlinarith
  have t' : L*a ≤ 8*triples (A.Full h) := by unfold a; omega
  unfold L at t'
  nlinarith only [t',mul_nonneg (sub_nonneg.mpr i) step,
    mul_pos (show 0 < q by omega) (show 0 < q-6 by omega)]
end QB.Space
#print axioms QB.Space.lowCost
