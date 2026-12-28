import Loss
open Absence Pattern
namespace Loss
variable {I Y : Type}

def side (v : I → Bool) (b : Bool) := {i | v i = b}
def endless (v : I → Bool) := ∀ b, (side v b).Infinite

theorem inexhaustible (v : I → Bool) :
    endless v ↔ ∀ E : Set I, E.Finite → ∃ i j, i ∉ E ∧ j ∉ E ∧ v i ≠ v j := by
  constructor
  · intro h E fin
    obtain ⟨i,a,b⟩ := ((h false).sdiff fin).nonempty
    obtain ⟨j,c,d⟩ := ((h true).sdiff fin).nonempty
    change v i = false at a
    change v j = true at c
    exact ⟨i,j,b,d,by rw [a,c];decide⟩
  · intro h b fin
    obtain ⟨i,j,a,c,n⟩ := h _ fin
    change v i ≠ b at a
    change v j ≠ b at c
    revert a c n
    cases v i <;> cases v j <;> cases b <;> decide

theorem survives (E : Set I) (fin : E.Finite) :
    Rec (read E) (@endless I) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  have fwd (v w : I → Bool) (eq : read E v = read E w) (h : endless v) : endless w := by
    apply (inexhaustible w).mpr
    intro F hf
    obtain ⟨i,j,a,b,n⟩ := (inexhaustible v).mp h _ (fin.union hf)
    have g := congrFun (congrFun eq ⟨i,fun g => a (.inl g)⟩) ⟨j,fun g => b (.inl g)⟩
    refine ⟨i,j,fun g => a (.inr g),fun g => b (.inr g),?_⟩
    change decide (v i ≠ v j) = decide (w i ≠ w j) at g
    simpa [n] using g
  exact fun v w eq => propext ⟨fwd v w eq,fwd w v eq.symm⟩

theorem unmarked : anonymous (@endless I) := by
  have fwd (v w : I → Bool) (f : I ≃ I)
      (g : ∀ i j, rel v i j = rel w (f i) (f j)) (h : endless v) : endless w := by
    apply (inexhaustible w).mpr
    intro E fin
    obtain ⟨i,j,a,b,n⟩ := (inexhaustible v).mp h _ (fin.preimage f.injective.injOn)
    exact ⟨f i,f j,a,b,by simpa [rel,n] using g i j⟩
  rintro v w ⟨f,h⟩
  exact propext ⟨fwd v w f h,fwd w v f.symm (by
    intro i j
    simpa using (h (f.symm i) (f.symm j)).symm)⟩

-- The countable case needs no enumeration in the recovered statistic.
theorem match_sides [Countable I] (v w : I → Bool) (a : endless v) (b : endless w) :
    ∃ f : I ≃ I, ∀ i j, rel v i j = rel w (f i) (f j) := by
  classical
  have pos (u : I → Bool) (h : endless u) : Infinite {i // u i = true} :=
    (Set.infinite_coe_iff (s := side u true)).mpr (h true)
  have neg (u : I → Bool) (h : endless u) : Infinite {i // ¬u i = true} := by
    apply (Set.infinite_coe_iff (s := {i | ¬ u i = true})).mpr
    apply (h false).mono
    intro i hi
    change u i = false at hi
    change ¬ u i = true
    simp [hi]
  have := pos v a
  have := pos w b
  have := neg v a
  have := neg w b
  obtain ⟨p⟩ : Nonempty ({i // v i = true} ≃ {i // w i = true}) := nonempty_equiv_of_countable
  obtain ⟨q⟩ : Nonempty ({i // ¬v i = true} ≃ {i // ¬w i = true}) := nonempty_equiv_of_countable
  let f := (Equiv.sumCompl (fun i => v i = true)).symm.trans
    ((Equiv.sumCongr p q).trans (Equiv.sumCompl (fun i => w i = true)))
  have same (i : I) : v i = w (f i) := by
    by_cases g : v i = true
    · simpa [f,Equiv.sumCompl_symm_apply_of_pos g,g] using (p ⟨i,g⟩).property
    · simpa [f,Equiv.sumCompl_symm_apply_of_neg g,g] using (q ⟨i,g⟩).property
  exact ⟨f,fun i j => by simp only [rel,same]⟩

theorem finite_side {T : (I → Bool) → Y} (a : anonymous T) (r : robust T)
    (v : I → Bool) (n : ¬ endless v) : T v = T (fun _ => false) := by
  obtain ⟨b,h⟩ := not_forall.mp n
  have fin : (side v b).Finite := Classical.byContradiction h
  refine (finite_edit r _ fin v (fun _ => !b) ?_).trans ?_
  · intro i k
    change v i ≠ b at k
    revert k
    cases v i <;> cases b <;> decide
  · exact a _ _ ⟨Equiv.refl _,fun _ _ => by simp [rel]⟩

theorem classification [Countable I] (T : (I → Bool) → Y) :
    (anonymous T ∧ robust T) ↔ Rec endless T := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · rintro ⟨a,r⟩ v w eq
    by_cases h : endless v
    · exact a v w (match_sides v w h (eq.mp h))
    · exact (finite_side a r v h).trans (finite_side a r w (fun e => h (eq.mpr e))).symm
  · intro k
    refine ⟨fun v w e => k v w (unmarked v w e),fun i => ?_⟩
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro v w e
    exact k v w ((Obelisk.recovery_iff_constant_on_fibres _ _).mp
      (survives {i} (Set.finite_singleton i)) v w e)
end Loss
#print axioms Loss.inexhaustible
#print axioms Loss.survives
#print axioms Loss.unmarked
#print axioms Loss.classification
