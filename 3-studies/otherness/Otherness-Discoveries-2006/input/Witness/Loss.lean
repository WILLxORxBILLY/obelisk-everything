import Family
import Span

/-! Forget some probes of the completed algebra. A minimal loss of
separation is exactly one whole witness family. -/
set_option autoImplicit false
namespace Response.Algebra
variable {W : Type} (B : Algebra W) {d : W}

def Blinds (lost : W → Prop) : Prop :=
  ∃ a b, a ≠ b ∧ ∀ t, ¬lost t → B.test a t = B.test b t

def MinimalLoss (lost : W → Prop) : Prop :=
  B.Blinds lost ∧ ∀ smaller, B.Blinds smaller →
    (∀ t, smaller t → lost t) → ∀ t, lost t → smaller t

theorem loss_iff (lost : W → Prop) :
    B.Blinds lost ↔ ∃ a, B.Active a ∧ ∀ t, B.Sees a t → lost t := by
  constructor
  · rintro ⟨a,b,ne,agree⟩
    have pos : B.Active (B.join a b) := by
      apply Classical.byContradiction
      intro no
      apply ne
      apply B.sep
      intro t
      apply Classical.byContradiction
      intro diff
      exact no ⟨t,by rw [B.law]; exact (Recursive.xor_iff _ _).mpr diff⟩
    refine ⟨B.join a b,pos,?_⟩
    intro t hit
    apply Classical.byContradiction
    intro kept
    unfold Sees at hit
    rw [B.law,agree t kept] at hit
    simp at hit
  · rintro ⟨a,⟨w,hw⟩,sub⟩
    refine ⟨a,B.join a a,?_,?_⟩
    · intro eq
      have p := congrArg (fun z => B.test z w) eq
      change B.test a w = B.test (B.join a a) w at p
      simp [B.law,hw] at p
    · intro t kept
      have e := Bool.eq_false_iff.mpr (fun hit => kept (sub t hit))
      simp [B.law,e]

theorem unique_loss (a : W) (ha : B.Active a)
    (sub : ∀ t, B.Sees a t → B.Sees d t) : a = d := by
  exact ((B.common_iff ha d).mp sub).symm

theorem minimal_iff (lost : W → Prop) :
    B.MinimalLoss lost ↔ ∃ d, B.Active d ∧ ∀ t, lost t ↔ B.Sees d t := by
  have full (d : W) (hd : B.Active d) : B.Blinds (B.Sees d) :=
    (B.loss_iff _).mpr ⟨d,hd,fun _ e => e⟩
  constructor
  · rintro ⟨blind,minimal⟩
    obtain ⟨a,ha,sub⟩ := (B.loss_iff lost).mp blind
    exact ⟨a,ha,fun t => ⟨minimal _ (full a ha) sub t,sub t⟩⟩
  · rintro ⟨d,h,e⟩
    refine ⟨(B.loss_iff lost).mpr ⟨d,h,fun t => (e t).mpr⟩,?_⟩
    intro smaller blind sub t ht
    obtain ⟨a,ha,takes⟩ := (B.loss_iff _).mp blind
    have eq := B.unique_loss (d := d) a ha (fun z hz => (e z).mp (sub z (takes z hz)))
    exact takes t (eq.symm ▸ (e t).mp ht)

/-- Link to generation for any explicit finite list of survivors. -/
theorem blind_list (s : List W) :
    B.Blinds (fun t => t ∉ s) ↔ ¬(∀ t, B.InSpan s t) := by
  rw [B.loss_iff]
  constructor
  · rintro ⟨a,⟨y,hit⟩,sub⟩ all
    have silent : B.Silent s a := by
      intro t m
      rw [B.sym]
      exact Bool.eq_false_iff.mpr fun h => sub t h m
    have e := (B.double_perp s y).mpr (all y) a silent
    rw [B.sym,hit] at e
    contradiction
  · intro bad
    obtain ⟨t,out⟩ := Classical.not_forall.mp bad
    obtain ⟨a,silent,hit⟩ := B.witness_outside out
    refine ⟨a,⟨t,(B.sym _ _).trans hit⟩,?_⟩
    intro z hz m
    unfold Sees at hz
    rw [B.sym,silent z m] at hz
    contradiction

/-- Keep all nonwitnesses and just one witness. Every missing profile
then has an expression using at most two surviving inputs. -/
theorem restore_one {w : W} (hit : B.Sees d w) (t : W) :
    ¬B.Sees d t ∨ (¬B.Sees d (B.join t w) ∧ B.join (B.join t w) w = t) := by
  by_cases e : B.Sees d t
  · unfold Sees at *
    exact .inr ⟨by rw [B.second,e,hit]; decide,B.cancel t w⟩
  · exact .inl e

end Response.Algebra
#print axioms Response.Algebra.loss_iff
#print axioms Response.Algebra.unique_loss
#print axioms Response.Algebra.minimal_iff
#print axioms Response.Algebra.blind_list
#print axioms Response.Algebra.restore_one
