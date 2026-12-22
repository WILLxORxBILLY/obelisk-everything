import Optimal
import Limit
import Reading

/-! Two descriptions of the least extension. A comparison insensitive to
uniform copying, and comparison by all local port readings, have the same
kernel. The port interpretation is used only in the second statement. -/
namespace Forcing.Reconstruction.Copies.Cover
open Forcing.Reconstruction.Copies.Repeat
noncomputable section


/-- There is no need to postulate repetition cancellation here.
Reflecting proofs from uniform subdivisions suffices. -/
theorem least_reflecting (P : Bag → Words → Prop)
    (moves : ∀ z d, d ∈ rel z → P z d)
    (back : ∀ (n : ℤ), 0 < n → ∀ z d, P (n • z) (lift n d) → P z d) (z : Bag) (d : Words) :
    Stable z d → P z d := by
  rintro ⟨n,hn,mem⟩
  exact back n hn z d (moves _ _ mem)

/-- Even the one sequence of cardinalities of permutation sets suffices. -/
theorem permutations (z : Bag) (d : Words) :
    Stable z d ↔ ∃ i : ℕ, lift (i.factorial : ℤ) d ∈ rel ((i.factorial : ℤ) • z) := by
  constructor
  · intro h
    let F (n : ℤ) := ∃ i : ℕ, n = (i.factorial : ℤ)
    have cofinal (k : ℤ) (hk : 0 < k) : ∃ n : ℤ, 0 < n ∧ F n ∧ k ∣ n := by
      refine ⟨(k.toNat.factorial:ℤ),by exact_mod_cast Nat.factorial_pos _,⟨k.toNat,rfl⟩,?_⟩
      have e := Nat.dvd_factorial (by omega : 0 < k.toNat) (le_refl _)
      simpa only [Int.toNat_of_nonneg hk.le] using Int.natCast_dvd_natCast.mpr e
    obtain ⟨_,_,⟨i,rfl⟩,m⟩ := (families F).mpr cofinal z d h
    exact ⟨i,m⟩
  · rintro ⟨i,m⟩
    exact ⟨_,by exact_mod_cast Nat.factorial_pos i,m⟩

/-- Every product of a fixed finite list of permitted factors divides a
power of their product B. The witness at B+1 escapes all these products. -/
theorem bounded_factors_fail (B : ℤ) (hb : 0 < B) :
    ∃ z d, Stable z d ∧ ∀ n : ℤ, 0 < n → (∃ j : ℕ, n ∣ B^j) →
      lift n d ∉ rel (n • z) := by
  have h : 0 < B+1 := by omega
  refine ⟨label (B+1),(2:ℤ) • mixed,
    (integral_iff _ _).mpr ⟨B+1,h,base_witness _⟩,?_⟩
  rintro n hn ⟨j,dv⟩ mem
  have c : IsCoprime (B+1) B := ⟨1,-1,by ring⟩
  have u := (c.pow_right (n := j)).isUnit_of_dvd
    (dvd_trans ((witness _ _ hn).mp mem) dv)
  have one : B+1 ∣ 1 := u.dvd
  have b := Int.le_of_dvd (by decide : (0:ℤ) < 1) one
  omega

open Forcing.PortProbe Obelisk.One
variable {A : Type} [Zero A] {S : Op (Option A)} (h : Axiom S) {e : A} (he : e ≠ 0)

theorem same_comparisons {z : Bag} (nz : z ≠ 0) (x y : Words) :
    Stable z (x-y) ↔ ∀ f, LocalProbe h he z f → f x = f y := by
  unfold Stable
  rw [stable_iff nz,map_sub,map_sub,sub_eq_zero,sub_eq_zero]
  exact local_equivalence h he nz x y

/-- A single token difference has the same equality in all three tests. -/
theorem same_brackets {z : Bag} (nz : z ≠ 0) (a b : Bag) :
    (Stable z (atom a - atom b) ↔ count z a = count z b) ∧
    (Stable z (atom a - atom b) ↔ ∀ f, LocalProbe h he z f → f (atom a) = f (atom b)) :=
  ⟨distinguish_stable nz a b,same_comparisons h he nz _ _⟩

end
end Forcing.Reconstruction.Copies.Cover
#print axioms Forcing.Reconstruction.Copies.Cover.least_reflecting
#print axioms Forcing.Reconstruction.Copies.Cover.permutations
#print axioms Forcing.Reconstruction.Copies.Cover.bounded_factors_fail
#print axioms Forcing.Reconstruction.Copies.Cover.same_comparisons
#print axioms Forcing.Reconstruction.Copies.Cover.same_brackets
