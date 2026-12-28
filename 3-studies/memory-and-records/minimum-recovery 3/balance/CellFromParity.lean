import Criterion
import Cells

/-! Construct the existing Obelisk algebra on the original index set
and prove the minimal four-profile subalgebra at a positive pair. -/
set_option autoImplicit false
namespace Parity.Table
variable {W : Type} [Fintype W] (B : Parity.Table W)

theorem separated : Response.Separates B.D := by
  intro a b same
  by_contra ne
  have z : (∑ t, B.h a t * B.h b t) = 0 := B.orth a b ne
  have eq (t : W) : B.h a t = B.h b t := by simp [h,same]
  have r : (Fintype.card W : ℤ) = 0 := by simpa [eq,B.prod_self] using z
  have n : 0 < (Fintype.card W : ℤ) := by
    exact_mod_cast Fintype.card_pos_iff.mpr ⟨a⟩
  exact (ne_of_gt n) r

noncomputable def recover (hv : B.Votes) : Response.Algebra W where
  test := B.D
  join := fun a b => (B.unique_composition hv a b).exists.choose
  sym := B.sym
  diag := B.diag
  sep := B.separated
  law := fun a b => (B.unique_composition hv a b).exists.choose_spec

theorem unavoidable (hv : B.Votes) (a b : W) (edge : B.D a b = true) :
    let A := B.recover hv
    A.Internal (A.Cell a b) ∧
    ∀ P, A.Internal P → P a → P b → ∀ t, A.Cell a b t → P t := by
  let A := B.recover hv
  refine ⟨A.cell_internal edge,?_⟩
  intro P inside ma mb t m
  change A.Cell a b t at m
  rcases m with e|e|e|e
  · exact e.symm ▸ inside.1 a a ma ma
  · exact e.symm ▸ ma
  · exact e.symm ▸ mb
  · exact e.symm ▸ inside.1 b a mb ma

theorem four (hv : B.Votes) (a b : W) (edge : B.D a b = true) :
    let A := B.recover hv
    let o := A.join a a
    let c := A.join b a
    [o,a,b,c].Nodup ∧ (∀ t, B.D o t = false) ∧
    B.D a c = true ∧ B.D b c = true ∧ A.join a b = c := by
  let A := B.recover hv
  let o := A.join a a
  let c := A.join b a
  have z (t : W) : B.D o t = false := by
    change A.test (A.join a a) t = false
    rw [A.law, Bool.xor_self]
  have ac : B.D a c = true := (A.mate (d := a) (x := b) edge).1
  have bc : B.D b c = true := (A.mate (d := a) (x := b) edge).2.1
  have oa : o ≠ a := fun eq => by rw [← eq,z] at edge; contradiction
  have ob : o ≠ b := fun eq => by rw [B.sym,← eq,z] at edge; contradiction
  have oc : o ≠ c := fun eq => by rw [B.sym,← eq,z] at ac; contradiction
  refine ⟨?_,z,ac,bc,?_⟩
  · change [o,a,b,c].Nodup
    simp [oa,ob,oc,B.edge_ne edge,B.edge_ne ac,B.edge_ne bc]
  · apply A.sep
    intro t
    change A.test (A.join a b) t = A.test (A.join b a) t
    rw [A.law,A.law,Bool.xor_comm]

/-- A represented active difference and a fourth distinct active row
force each of the eight bit patterns on three rows equally often. -/
theorem eight_divides {o a b c d : W}
    (silent : ∀ t, B.D o t = false)
    (ao : a ≠ o) (bo : b ≠ o) (do' : d ≠ o)
    (ab : a ≠ b) (ad : a ≠ d) (bd : b ≠ d) (cd : c ≠ d)
    (rep : Spread.Represents B.D a b c) :
    (8 : ℤ) ∣ (Fintype.card W : ℤ) := by
  have e := Cube.pattern (B.h a) (B.h b) (B.h d) (B.pm a) (B.pm b) (B.pm d)
    (B.silent_test silent ao) (B.silent_test silent bo) (B.silent_test silent do')
    (B.orth a b ab) (B.orth a d ad) (B.orth b d bd) 1 1 1
    (Or.inl rfl) (Or.inl rfl) (Or.inl rfl)
  have z : (∑ t, B.h a t * B.h b t * B.h d t) = 0 := by
    simp_rw [B.exact_signs.mp rep]
    exact B.orth c d cd
  rw [z,mul_zero,add_zero] at e
  exact ⟨_,e.symm⟩

end Parity.Table
#print axioms Parity.Table.separated
#print axioms Parity.Table.unavoidable
#print axioms Parity.Table.four
#print axioms Parity.Table.eight_divides
