import Atlas
/-! Four additional two-by-two tests are necessary and sufficient in the
normalized 16-table family, with the common vector-sum zero decoder. -/
namespace Otherness.Sharp
set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem agreed (c : Choice) (t : Test) : c ∈ survivors t ↔ dark c t = dark target t := by
  simp [survivors, all, List.mem_finRange]

def overlap (a b d : List Choice) : Bool :=
  all.any fun c => c != target && a.contains c && b.contains c && d.contains c

theorem intersection :
    (patterns.all fun a => patterns.all fun b => patterns.all fun d => overlap a b d) = true := by
  decide +kernel

/-- Even three arbitrary signed rectangles with repeated letters allowed
always admit a choice different from the prescribed table. -/
theorem three_fail (u v w : Test) :
    ∃ c : Choice, c ≠ target ∧ dark c u = dark target u ∧
      dark c v = dark target v ∧ dark c w = dark target w := by
  have h := intersection
  simp only [List.all_eq_true] at h
  have q := h _ (classify u) _ (classify v) _ (classify w)
  simp [overlap,all,Bool.and_eq_true,List.mem_finRange,agreed] at q
  obtain ⟨c,⟨⟨ne,x⟩,y⟩,z⟩ := q
  exact ⟨c,ne,x,y,z⟩

def ab_ab : Test := ⟨0,1,0,1⟩
def as_as : Test := ⟨0,2,0,2⟩
def st_st : Test := ⟨2,3,2,3⟩
def as_bt : Test := ⟨0,2,1,3⟩

theorem four_suffice : ∀ c : Choice,
    (dark c ab_ab = true ∧ dark c as_as = true ∧
     dark c st_st = true ∧ dark c as_bt = false) ↔ c = target := by decide +kernel

theorem target_answers :
    dark target ab_ab = true ∧ dark target as_as = true ∧
    dark target st_st = true ∧ dark target as_bt = false :=
  (four_suffice target).mpr rfl

/-- The three-test obstruction also applies to adaptive binary queries by
following the tested path on the target. -/
theorem adaptive_three_fail (u : Test) (v : Bool → Test) (w : Bool → Bool → Test) :
    let trace := fun c : Choice =>
      let x := dark c u
      let y := dark c (v x)
      (x,y,dark c (w x y))
    ∃ c : Choice, c ≠ target ∧ trace c = trace target := by
  obtain ⟨c,hc,h₁,h₂,h₃⟩ := three_fail u (v (dark target u))
    (w (dark target u) (dark target (v (dark target u))))
  exact ⟨c,hc,by dsimp only; rw [h₁,h₂,h₃]⟩

end Otherness.Sharp
#print axioms Otherness.Sharp.agreed
#print axioms Otherness.Sharp.intersection
#print axioms Otherness.Sharp.three_fail
#print axioms Otherness.Sharp.four_suffice
#print axioms Otherness.Sharp.adaptive_three_fail
