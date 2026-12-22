import Decode
open Finset
namespace QB.Space
open scoped Classical
variable {V : Type} [Fintype V] (A : Space V)
theorem uniqueBall (q R : ℤ) (large : 4*R < (Fintype.card V : ℤ)) (h g f : V → ℤ)
    (bg : A.Base g q) (bf : A.Base f q) (dg : dist h g ≤ R) (df : dist h f ≤ R) :
    g = f := by
  let u := fun x => g x * f x
  have unit (x : V) : u x = 1 ∨ u x = -1 := by
    rcases bg.2.1 x with i|i <;> rcases bf.2.1 x with j|j <;> simp [u,i,j]
  have l (x : V) : 1 ≤ u x + 2*(if h x = g x then (0:ℤ) else 1) +
      2*(if h x = f x then 0 else 1) := by
    rcases bg.2.1 x with i|i <;> rcases bf.2.1 x with j|j <;>
      unfold u <;> split_ifs <;> grind
  have m := sum_le_sum (s := univ) (fun x _ => l x)
  rw [sum_const,card_univ,nsmul_eq_mul,mul_one,sum_add_distrib,sum_add_distrib,
    ←mul_sum,←mul_sum] at m
  unfold dist at dg df
  funext x
  obtain ⟨y,i,j⟩ := A.positivePair u (by omega) unit x
  unfold u at i j
  rw [bg.2.2.1 x y,bf.2.2.1 x y] at j
  have t : g x*f x = 1 := by
    have b : A.b x y ^ 2 = 1 := by rcases A.unit x y with e|e <;> rw [e] <;> decide
    calc
      _ = (g x*f x)*(g y*f y)*A.b x y^2 := by rw [b,i]; ring
      _ = _ := by convert j using 1; ring
  rcases bg.2.1 x with a|a <;> rcases bf.2.1 x with b|b <;> simp [a,b] at t ⊢

variable (h : V → ℤ)
theorem editLaw (q : ℤ) (k : ℕ) (size : (Fintype.card V : ℤ) = q^2)
    (hz : h A.z = 1) (hu : UnitS h) (mass : ∑ x, h x = q+2) (g : V → ℤ)
    (bg : A.Base g q) (d : dist h g = 2*(k:ℤ)-1) :
    (∑ x, A.ins h g x) = k ∧ (∑ x, del h g x) = (k:ℤ)-1 ∧
    threshold q k ≤ 8*triples (A.Full h) ∧
    (8*triples (A.Full h) = threshold q k ↔ A.ExactEdits h g) := by
  obtain ⟨i,j,_⟩ := A.counts h g hu bg.2.1 hz
  rw [bg.2.2.2] at i
  have z : bits g A.z = 1 := by simp [bits,bg.1]
  have p : ∑ x, A.ins h g x = k := by omega
  have r : ∑ x, del h g x = (k:ℤ)-1 := by omega
  have l := A.simpleBound h g q bg hu
  simp only [p,r,size] at l
  exact ⟨p,r,l.1,eq_comm.trans l.2⟩

theorem separated (q : ℤ) (k : ℕ) (pos : 1 ≤ k) (big : 4*(k:ℤ) ≤ q)
    (size : (Fintype.card V : ℤ) = q^2) : 4*(2*(k:ℤ)-1) < (Fintype.card V : ℤ) := by
  have a := (radiusSize q k pos big).1
  unfold radius at a
  omega

theorem sharpLaw (q : ℤ) (k : ℕ) (pos : 1 ≤ k) (big : 4*(k:ℤ) ≤ q)
    (size : (Fintype.card V : ℤ) = q^2) (hz : h A.z = 1)
    (hu : UnitS h) (mass : ∑ x, h x = q+2) (opt : A.Optimal h q k) :
    A.Beyond h q k ∧ 8*triples (A.Full h) = threshold q k ∧
      ∃! g, A.Base g q ∧ dist h g ≤ 2*(k:ℤ)-1 := by
  obtain ⟨g,b,d,t⟩ := opt
  have l := separated (V := V) q k pos big size
  have u (f : V → ℤ) (bf : A.Base f q) (r : dist h f ≤ 2*(k:ℤ)-1) : f = g :=
    A.uniqueBall q _ l h f g bf b r d.le
  refine ⟨?_,(A.editLaw h q k size hz hu mass g b d).2.2.2.mpr t,
    ⟨g,⟨b,d.le⟩,fun f v => u f v.1 v.2⟩⟩
  intro f bf
  by_contra! no
  rw [u f bf (by omega)] at no
  omega

theorem minimumLaw (q : ℤ) (k : ℕ) (pos : 1 ≤ k) (big : 4*(k:ℤ) ≤ q)
    (size : (Fintype.card V : ℤ) = q^2) (even : ∃ w : ℤ, q^2 = 2*w)
    (hz : h A.z = 1) (hu : UnitS h) (mass : ∑ x, h x = q+2)
    (out : A.Beyond h q k) :
    threshold q k ≤ 8*triples (A.Full h) ∧
      (8*triples (A.Full h) = threshold q k ↔ A.Optimal h q k) := by
  have v (f : A.Optimal h q k) := (A.sharpLaw h q k pos big size hz hu mass f).2.1
  by_cases few : 8*triples (A.Full h) ≤ threshold q k
  · obtain ⟨g,b,d⟩ := A.radiusClose h q k pos big size even hz hu mass few
    obtain ⟨i,j,_⟩ := A.counts h g hu b.2.1 hz
    rw [b.2.2.2] at i
    have z : bits g A.z = 1 := by simp [bits,b.1]
    have u := out g b
    have r : dist h g = 2*(k:ℤ)-1 := by omega
    obtain ⟨_,_,a,t⟩ := A.editLaw h q k size hz hu mass g b r
    exact ⟨a,fun e => ⟨g,b,r,t.mp e⟩,v⟩
  exact ⟨by omega,fun e => by omega,v⟩
end QB.Space
