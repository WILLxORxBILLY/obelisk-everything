import Root

/-!
Combine comparisons from two independent witness families by XOR.
The full combined table identifies exactly the two simultaneous
orientations of each pair of witnesses. The carriers can be different.
-/
set_option autoImplicit false
namespace Response.Algebra
variable {W V : Type} (B : Algebra W) (C : Algebra V) {d : W} {e : V}

def gluedAnswer (t : B.Witnesses d) (s : C.Witnesses e)
    (p : B.Witnesses d) (q : C.Witnesses e) : Bool :=
  B.test t.val p.val ^^ C.test s.val q.val

private theorem partner_toggle (t p : B.Witnesses d) :
    B.test (B.partner d t).val p.val = !(B.test t.val p.val) := by
  change B.test (B.join t.val d) p.val = _
  rw [B.law,p.property,Bool.xor_true]

/-- Reversing just one input complements every answer. Reversing
both preserves every answer. -/
theorem glued_flip (t : B.Witnesses d) (s : C.Witnesses e)
    (p : B.Witnesses d) (q : C.Witnesses e) :
    B.gluedAnswer C (B.partner d t) s p q = !(B.gluedAnswer C t s p q) ∧
    B.gluedAnswer C t (C.partner e s) p q = !(B.gluedAnswer C t s p q) ∧
    B.gluedAnswer C (B.partner d t) (C.partner e s) p q = B.gluedAnswer C t s p q := by
  simp only [gluedAnswer,B.partner_toggle,C.partner_toggle]
  cases B.test t.val p.val <;> cases C.test s.val q.val <;> exact ⟨rfl,rfl,rfl⟩

private theorem glued_profile (t u : B.Witnesses d) (k : Bool)
    (same : ∀ p : B.Witnesses d, B.test t.val p.val = (B.test u.val p.val ^^ k)) :
    (if k then B.partner d t else t) = u := by
  have hd : B.Active d := ⟨t.val,t.property⟩
  cases k
  · change t = u
    apply Subtype.ext
    apply B.family_separates hd
    intro p hp
    simpa only [Bool.xor_false] using same ⟨p,hp⟩
  · apply Eq.symm
    apply Subtype.ext
    apply (B.mate_iff hd t.val u.val).mp
    intro p hp
    have h : B.test t.val p = (B.test u.val p ^^ true) := same ⟨p,hp⟩
    rw [h]
    cases B.test u.val p <;> decide

/-- The combined answers recover both witnesses up to simultaneous
partner reversal. The input pair supplies all needed reference probes. -/
theorem glued_eq_iff (t u : B.Witnesses d) (s v : C.Witnesses e) :
    (∀ p q, B.gluedAnswer C t s p q = B.gluedAnswer C u v p q) ↔
      (t = u ∧ s = v) ∨ (B.partner d t = u ∧ C.partner e s = v) := by
  constructor
  · intro same
    have first (p : B.Witnesses d) :
        B.test t.val p.val = (B.test u.val p.val ^^ C.test v.val s.val) := by
      simpa only [gluedAnswer,C.diag s.val,Bool.xor_false] using same p s
    have bit : B.test u.val t.val = C.test v.val s.val := by
      have h := first t
      rw [B.diag] at h
      cases i : B.test u.val t.val <;> cases j : C.test v.val s.val <;>
        rw [i,j] at h <;> first | rfl | contradiction
    have second (q : C.Witnesses e) :
        C.test s.val q.val = (C.test v.val q.val ^^ C.test v.val s.val) := by
      rw [Bool.xor_comm]
      simpa only [gluedAnswer,B.diag t.val,Bool.false_xor,bit] using same t q
    have left := B.glued_profile t u _ first
    have right := C.glued_profile s v _ second
    cases k : C.test v.val s.val <;> rw [k] at left right
    · exact .inl ⟨left,right⟩
    · exact .inr ⟨left,right⟩
  · rintro (⟨rfl,rfl⟩ | ⟨rfl,rfl⟩) p q
    · rfl
    · exact (B.glued_flip C t s p q).2.2.symm

/-- The two alternatives above always describe distinct pairs. -/
theorem glued_distinct (t : B.Witnesses d) (s : C.Witnesses e) :
    (B.partner d t,C.partner e s) ≠ (t,s) :=
  fun h => B.partner_free t (congrArg Prod.fst h)

end Response.Algebra
#print axioms Response.Algebra.glued_flip
#print axioms Response.Algebra.glued_eq_iff
#print axioms Response.Algebra.glued_distinct
