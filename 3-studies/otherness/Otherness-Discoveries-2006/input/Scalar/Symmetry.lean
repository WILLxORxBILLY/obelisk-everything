import Root

/-!
Reversing the two inputs of a step takes one comparison symmetry.
Every square root fails to commute with the gates of some comparison
plane, even at a single prescribed witness.
-/
set_option autoImplicit false
namespace Response.Algebra
variable {W : Type} (B : Algebra W) {d a b : W}

/-- A change of names carries a step to the step with the renamed inputs. -/
theorem step_covariant {L : W → W} (auto : B.IsAuto L) (d a b t : W) :
    L (B.step d a b t) = B.step (L d) (L a) (L b) (L t) := by
  cases h : B.test t b <;> simp [step,auto.2,h,B.respects auto]

/-- The transvection L at a+b fixes d and exchanges a,b.
The step is X_a Z_b, adding d conditionally and a unconditionally. -/
theorem flip_step_reverse (ha : B.test d a = false) (hb : B.test d b = false)
    (ab : B.test a b = true) (t : W) :
    let L := B.flipAt (B.join a b)
    L d = d ∧ L a = b ∧ L b = a ∧ L (B.step d a b (L t)) = B.step d b a t := by
  intro L
  have hd : L d = d := by simp [L,flipAt,B.second,ha,hb]
  have ea : L a = b := B.edge_exchange ab
  have eb : L b = a := (congrArg L ea).symm.trans (B.twice _ _)
  have ht : L (L t) = t := B.twice _ _
  refine ⟨hd,ea,eb,?_⟩
  rw [B.step_covariant (L := L) (B.flip_auto _),hd,ea,eb,ht]

/-- Two witnesses outside a common partner pair can be separated by
a probe silent on both d and the first witness. -/
private theorem silent_separator (t u : B.Witnesses d)
    (ne : u ≠ t) (other : u ≠ B.partner d t) :
    ∃ p, B.test d p = false ∧ B.test t.val p = false ∧ B.test u.val p = true := by
  have td : B.test t.val d = true := (B.sym _ _).trans t.property
  have ud : B.test u.val d = true := (B.sym _ _).trans u.property
  have hd : B.Active d := ⟨t.val,t.property⟩
  apply Classical.byContradiction
  intro no
  have agree (s : W) (off : B.test d s = false) : B.test t.val s = B.test u.val s := by
    cases i : B.test t.val s <;> cases j : B.test u.val s
    · rfl
    · exact False.elim (no ⟨s,off,i,j⟩)
    · apply False.elim
      apply no
      exact ⟨B.join s d,by rw [B.second,off,B.diag]; rfl,
        by rw [B.second,i,td]; rfl,by rw [B.second,j,ud]; rfl⟩
    · rfl
  have rel (s : W) (hs : B.Sees d s) :
      B.test t.val s = xor (B.test u.val s) (B.test u.val t.val) := by
    have h := agree (B.join s t.val) (by rw [B.second,hs,t.property]; rfl)
    simpa only [B.second,B.diag t.val,Bool.xor_false] using h
  cases e : B.test u.val t.val
  · apply ne
    apply Subtype.ext
    apply B.family_separates hd
    intro s hs
    simpa only [e,Bool.xor_false] using (rel s hs).symm
  · apply other
    apply Subtype.ext
    apply (B.mate_iff hd t.val u.val).mp
    intro s hs
    rw [rel s hs,e,Bool.xor_true]
    cases B.test u.val s <;> decide

/-- At each t some admissible X_a exchanges t with f(t). Hence X_a
fails to commute with f there. The corresponding Z_b fixes t and moves
f(t), and so does the comparison symmetry at b that fixes d. -/
theorem root_breaks_plane (f : B.Witnesses d → B.Witnesses d)
    (sq : ∀ t, f (f t) = B.partner d t) (t : B.Witnesses d) :
    ∃ a b, B.test d a = false ∧ B.test d b = false ∧ B.test a b = true ∧
      (f t).val = B.join t.val a ∧ (f (f t)).val ≠ B.join (f t).val a ∧
      B.test t.val b = false ∧ B.test (f t).val b = true ∧
      B.flipAt b d = d ∧ B.flipAt b t.val = t.val ∧ B.flipAt b (f t).val ≠ (f t).val := by
  have moved (u) (fix : f u = u) : False := by
    apply B.partner_free u
    rw [← sq,fix,fix]
  obtain ⟨p,hp,pt,pu⟩ := B.silent_separator t (f t) (moved t)
    (fun eq => moved (f t) ((sq t).trans eq.symm))
  let c := B.join t.val (f t).val
  have forward : (f t).val = B.join t.val c := by
    apply B.sep
    intro s
    unfold c
    rw [B.law,B.law]
    cases B.test t.val s <;> cases B.test (f t).val s <;> rfl
  refine ⟨c,p,?_,hp,?_,forward,?_,pt,pu,?_,?_,?_⟩
  · unfold c
    rw [B.second,t.property,(f t).property]
    rfl
  · unfold c
    rw [B.law,pt,pu]
    rfl
  · rw [sq,forward,B.cancel]
    exact (B.mate t.property).2.2.1
  · simp [flipAt,hp]
  · simp [flipAt,pt]
  · simp only [flipAt,pu,ite_true]
    exact (B.mate (x := (f t).val) (d := p) ((B.sym _ _).trans pu)).2.2.1

/-- Even translations alone rule out a common scalar. The second
obstruction only asks to preserve each control's set of fixed witnesses. -/
theorem no_universal_scalar (hd : B.Active d) (f : B.Witnesses d → B.Witnesses d)
    (sq : ∀ t, f (f t) = B.partner d t) :
    (¬ ∀ a b, B.test d a = false → B.test d b = false → B.test a b = true →
      ∀ t u : B.Witnesses d, u.val = B.join t.val a → (f u).val = B.join (f t).val a) ∧
    (¬ ∀ a b, B.test d a = false → B.test d b = false → B.test a b = true →
      ∀ t : B.Witnesses d, B.test t.val b = false → B.test (f t).val b = false) := by
  obtain ⟨x,hx⟩ := hd
  let t : B.Witnesses d := ⟨x,hx⟩
  obtain ⟨a,b,ha,hb,ab,forward,fail,off,onHit,_⟩ := B.root_breaks_plane f sq t
  constructor
  · intro all
    exact fail (all a b ha hb ab t (f t) forward)
  · intro all
    have bad := all a b ha hb ab t off
    rw [onHit] at bad
    contradiction

end Response.Algebra
#print axioms Response.Algebra.step_covariant
#print axioms Response.Algebra.flip_step_reverse
#print axioms Response.Algebra.root_breaks_plane
#print axioms Response.Algebra.no_universal_scalar
