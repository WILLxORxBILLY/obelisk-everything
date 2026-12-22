import Records
namespace Removal
open NeutralRecords
variable {I : Type} [Fintype I]

def sign (b : Bool) : ℤ := if b then -1 else 1
def charge (s : I → Bool) : ℤ := ∑ i, sign (s i)
def report (r : I) (s : I → Bool) := (charge s, relation r s)

theorem opposite (s : I → Bool) : charge (NeutralRecords.flip s) = - charge s := by
  unfold charge
  rw [← Finset.sum_neg_distrib]
  apply Finset.sum_congr rfl
  intro i _
  unfold NeutralRecords.flip
  cases s i <;> decide

theorem collision (r : I) (s t : I → Bool) :
    report r s = report r t ↔ t = s ∨ (t = NeutralRecords.flip s ∧ charge s = 0) := by
  simp only [report,Prod.mk.injEq,relativeIff]
  constructor
  · rintro ⟨h, h'|h'⟩
    · exact .inl h'
    · right
      rw [h',opposite] at h
      exact ⟨h',by omega⟩
  · rintro (rfl|⟨rfl,h⟩)
    · exact ⟨rfl,.inl rfl⟩
    · exact ⟨by rw [opposite,h,neg_zero],.inr rfl⟩

theorem oddCharge (s : I → Bool) (odd : Odd (Fintype.card I)) : charge s ≠ 0 := by
  have h : charge s = (Fintype.card I : ℤ) - 2 * ∑ i, (if s i then (1 : ℤ) else 0) := by
    have c : (Fintype.card I : ℤ) = ∑ _ : I, (1 : ℤ) := by simp
    rw [c,Finset.mul_sum,← Finset.sum_sub_distrib]
    unfold charge
    apply Finset.sum_congr rfl
    intro i _
    cases s i <;> decide
  obtain ⟨n,e⟩ := odd
  omega

theorem oddReport (r : I) (odd : Odd (Fintype.card I)) : Function.Injective (report r) := by
  intro s t h
  rcases (collision r s t).mp h with e|e
  · exact e.symm
  · exact (oddCharge s odd e.2).elim

def anchor (S : Finset I) (s : I → Bool) : ℤ := ∑ i ∈ S, sign (s i)

omit [Fintype I] in
theorem oddAnchor (r : I) (S : Finset I) (odd : Odd S.card) :
    Function.Injective (fun s => (anchor S s, relation r s)) := by
  intro s t h
  have a := congrArg Prod.fst h
  have b := congrArg Prod.snd h
  rcases (relativeIff r s t).mp b with e|e
  · exact e.symm
  · change anchor S s = anchor S t at a
    have z (u : I → Bool) : anchor S u = charge (fun i : S => u i) := by
      exact (Finset.sum_attach S (fun i => sign (u i))).symm
    rw [e,z,z] at a
    change charge (fun i : S => s i) = charge (NeutralRecords.flip (fun i : S => s i)) at a
    rw [opposite] at a
    exact (oddCharge (fun i : S => s i) (by simpa) (by omega)).elim

theorem minimalFailure :
    ∃ s t : Bool → Bool, s ≠ t ∧ report false s = report false t := by
  refine ⟨id,NeutralRecords.flip id,fun e => ?_,(collision false _ _).mpr (.inr ⟨rfl,?_⟩)⟩
  · have h := congrFun e true
    simp [NeutralRecords.flip] at h
  · simp [charge,sign]

#print axioms collision
#print axioms oddReport
#print axioms oddAnchor
#print axioms minimalFailure
end Removal
