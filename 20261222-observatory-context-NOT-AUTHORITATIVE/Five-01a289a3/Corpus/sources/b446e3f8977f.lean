import Law
open Finset
namespace QB.Space
open scoped Classical
variable {V : Type} [Fintype V] (A : Space V)
theorem constructLaw (g : V → ℤ) (q : ℤ) (bg : A.Base g q)
    (k : ℕ) (P R : Finset V) (pc : P.card = k) (rc : R.card + 1 = k)
    (pg : ∀ x ∈ P, g x = -1) (rg : ∀ y ∈ R, y ≠ A.z ∧ g y = 1)
    (pp : ∀ x ∈ P, ∀ y ∈ P, A.b x y = 1)
    (pr : ∀ x ∈ P, ∀ y ∈ R, A.b x y = -1)
    (rr : ∀ x ∈ R, ∀ y ∈ R, A.b x y = 1) :
    ∃ h, UnitS h ∧ h A.z = 1 ∧ (∑ x, h x) = q+2 ∧ A.Optimal h q k := by
  let h := fun x => g x + (if x ∈ P then 2 else 0) - (if x ∈ R then 2 else 0)
  have z := bg.1
  have u := bg.2.1
  have hu : UnitS h := by
    intro x; specialize pg x; specialize rg x; specialize u x
    unfold h; split_ifs <;> grind
  have hz : h A.z = 1 := by
    specialize pg A.z; specialize rg A.z; unfold h; split_ifs <;> grind
  have hm : ∑ x, h x = q+2 := by
    simp [h,sum_sub_distrib,sum_add_distrib,bg.2.2.2,pc]; omega
  have i (x : V) : A.ins h g x = 1 ↔ x ∈ P := by
    specialize pg x; specialize rg x; specialize u x
    simp only [ins,h]; split_ifs <;> grind
  have j (x : V) : del h g x = 1 ↔ x ∈ R := by
    specialize pg x; specialize rg x; specialize u x
    simp only [del,h]; split_ifs <;> grind
  have d : dist h g = 2*(k:ℤ)-1 := by
    have l (x : V) : (if h x = g x then (0:ℤ) else 1) =
        (if x ∈ P then 1 else 0) + (if x ∈ R then 1 else 0) := by
      specialize pg x; specialize rg x
      unfold h; split_ifs <;> grind
    simp [dist,l,sum_add_distrib,pc]; omega
  refine ⟨h,hu,hz,hm,g,bg,d,fun x y a b => pr x ((i x).mp a) y ((j y).mp b),?_,?_⟩
  · rintro x y _ e ⟨a,b⟩
    have l := rr _ ((j _).mp a) _ ((j _).mp b)
    rw [A.comm,A.radd,A.sym,e] at l; contradiction
  · rintro x y t e ⟨a,_⟩
    have l := pp _ ((i _).mp t) _ ((i _).mp a)
    omega
end QB.Space

namespace QB.Sample
open Space
variable {V : Type} [Fintype V] {m : ℕ} (M : Sample V m)
theorem preservesBeyond (k : ℕ) (out : M.A.Beyond M.h ((2:ℤ)^m) k) :
    M.table.space.Beyond M.table.H ((2:ℤ)^m) k := by
  intro g bg
  let f := fun x => g (M.embed x)
  have e : M.embed M.A.z = M.table.space.z := by
    apply Subtype.ext
    change M.code M.A.z = fun _ => false
    funext i; unfold code; rw [M.A.sym,M.A.bz]; decide
  have b : M.A.Base f ((2:ℤ)^m) := by
    refine ⟨by unfold f;rw [e,bg.1],fun x => bg.2.1 _,?_,?_⟩
    · intro x y
      have t : M.embed (M.A.add x y) = M.table.space.add (M.embed x) (M.embed y) :=
        Subtype.ext (M.addCode x y)
      unfold f; rw [t,bg.2.2.1 _ _,M.pairing]
    · exact (Equiv.sum_comp M.equiv g).trans bg.2.2.2
  specialize out f b
  unfold dist at *
  rw [← Equiv.sum_comp M.equiv]
  change 2*(k:ℤ)-3 < ∑ x, if M.table.H (M.embed x) = g (M.embed x) then (0:ℤ) else 1
  simp only [M.label]; exact out
end QB.Sample
