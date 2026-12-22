import Leg
open Module LinearMap Filter Topology ConfinementClock ConfinementClock.Device
open scoped InnerProductSpace ComplexConjugate
noncomputable section
namespace Motion
variable {E F H : Type} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [FiniteDimensional ℂ E]
  [NormedAddCommGroup F] [InnerProductSpace ℂ F] [FiniteDimensional ℂ F]
  [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable (a : Leg E F H) (b : Leg F E H)
def far (z w : Phase) := gram ((b.C w).comp (a.A z))
lemma transport (z w : Phase) (x : E) :
    b.grad w (a.A z x) = (round a b z w).A (far a b z w x) := by
  apply congrArg (b.A w)
  change gram (b.C w) (a.A z x) = a.A z (far a b z w x)
  apply sub_eq_zero.mp
  suffices ∀ v, ⟪v,gram (b.C w) (a.A z x) - a.A z (far a b z w x)⟫_ℂ = 0 from
    (inner_self_eq_zero (𝕜 := ℂ)).mp (this _)
  intro v
  obtain ⟨y,rfl⟩ := a.onto b z w v
  rw [inner_sub_right,a.iso,far,gram,gram,comp_apply,comp_apply,adjoint_inner_right,
    adjoint_inner_right,comp_apply,comp_apply,sub_self]
def score (z w : Phase) := finrank ℂ (range (TP.br (round a b z w).A))
theorem best : ∃ z w : Phase, (round a b z w).Smooth (gram (a.C z)) ∧
    (round a b z w).Smooth (far a b z w) := by
  let e : Phase := ⟨1,by simp⟩
  let s := Set.range (fun p : Phase × Phase => score a b p.1 p.2)
  have bound : s ⊆ Set.Iic (finrank ℂ (Op E)) := by
    rintro _ ⟨p,rfl⟩;exact LinearMap.finrank_range_le _
  obtain ⟨m,⟨⟨z,w⟩,rfl⟩,mx⟩ := Set.exists_max_image s id
    ((Set.finite_Iic _).subset bound) ⟨_,(Set.mem_range_self (e,e))⟩
  have h (i j) : score a b i j ≤ score a b z w := mx _ ⟨(i,j),rfl⟩
  refine ⟨z,w,?_,?_⟩
  · obtain ⟨v,c,l,t⟩ := a.move b z
    apply Lim.smooth (a := fun n => (round a b (v n) w).A) (c := c)
    · exact l.post (b.A w)
    · have j := t.post (b.A w)
      simp only [LinearMap.comp_smul,LinearMap.comp_sub] at j
      exact j
    · exact fun n => h _ _
  · obtain ⟨v,c,l,t⟩ := b.move a w
    apply Lim.smooth (a := fun n => (round a b z (v n)).A) (c := c)
    · exact l.pre (a.A z)
    · have j := t.pre (a.A z)
      have eq : (b.grad w).comp (a.A z) = (round a b z w).A * far a b z w :=
        LinearMap.ext (transport a b z w)
      simp only [LinearMap.smul_comp,LinearMap.sub_comp,eq] at j
      exact j
    · exact fun n => h _ _
#print axioms best
