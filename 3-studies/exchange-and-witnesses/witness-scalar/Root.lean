import Sign

/-! Exactly when the witness family can realize a square root of its
partner map, and what that square root necessarily changes. -/
set_option autoImplicit false
namespace Response.Algebra
variable {W : Type} (B : Algebra W) {d x a b : W}

theorem extra_pair (h : B.Sees d x) (miss : ¬ B.Requires d x) :
    ∃ p q, B.test d p = false ∧ B.test d q = false ∧ B.test p q = true := by
  have out : ∃ t, ¬ B.Cell d x t := by
    apply Classical.byContradiction
    intro no
    exact miss ((B.requires_iff h).mpr (fun t => Classical.byContradiction fun m => no ⟨t,m⟩))
  obtain ⟨_,outside⟩ := out
  obtain ⟨y,hy,_,no,_⟩ := B.alternative_cell h outside
  unfold Sees at h hy
  have zero : B.test d (B.join x y) = false := by rw [B.second,h,hy]; rfl
  apply Classical.byContradiction
  intro none
  have agree (t) (off : B.test d t = false) : B.test x t = B.test y t := by
    have hz : B.test (B.join x y) t = false :=
      Bool.eq_false_iff.mpr (fun e => none ⟨_,_,zero,off,e⟩)
    rw [B.law] at hz
    cases u : B.test x t <;> cases v : B.test y t <;> rw [u,v] at hz <;> first | rfl | contradiction
  have eq (t) (yes : B.test d t = true) :
      B.test x t = xor (B.test y t) (B.test y x) := by
    have e := agree (B.join t x) (by rw [B.second,yes,h]; rfl)
    simpa only [B.second,B.diag x,Bool.xor_false] using e
  apply no
  cases k : B.test y x
  · right; right; left
    apply B.sep
    intro t
    cases hit : B.test d t
    · exact agree t hit
    · simpa only [k,Bool.xor_false] using eq t hit
  · right; right; right
    apply B.sep
    intro t
    rw [B.law]
    cases hit : B.test d t
    · simpa only [Bool.xor_false] using agree t hit
    · rw [eq t hit,k]

def step (d a b t : W) :=
  if B.test t b then B.join (B.join t a) d else B.join t a

theorem step_closed (ha : B.test d a = false) (b : W) {u : W} (hu : B.Sees d u) :
    B.Sees d (B.step d a b u) := by
  unfold Sees at *
  cases e : B.test u b <;> simp [step,e,B.second,hu,ha,B.diag d]

theorem step_squared (hb : B.test d b = false) (ab : B.test a b = true) (t : W) :
    B.step d a b (B.step d a b t) = B.join t d := by
  apply B.sep
  intro s
  cases h : B.test t b <;> simp only [step,h,B.law,hb,ab,Bool.false_eq_true,
    ite_false,ite_true,Bool.xor_false,Bool.xor_true,Bool.not_false,Bool.not_true]
  all_goals cases B.test t s <;> cases B.test a s <;> cases B.test d s <;> rfl

def RootOn (d : W) : Prop :=
  ∃ f : B.Witnesses d → B.Witnesses d, ∀ t, f (f t) = B.partner d t

/-- Works on the original witnesses with no additional register. -/
theorem root_iff (h : B.Sees d x) : B.RootOn d ↔ ¬ B.Requires d x := by
  constructor
  · rintro ⟨f,sq⟩ req
    have ne (t) (fixed : f t = t) : False := by
      apply B.partner_free t
      rw [← sq,fixed,fixed]
    let u : B.Witnesses d := ⟨x,h⟩
    have cell := (B.requires_iff h).mp req (f u).val
    rcases (B.cell_sees h _).mp ⟨cell,(f u).property⟩ with left | right
    · exact ne u (Subtype.ext left)
    · have eq : f u = B.partner d u := Subtype.ext right
      exact ne (f u) ((sq u).trans eq.symm)
  · intro miss
    obtain ⟨p,q,hp,hq,pq⟩ := B.extra_pair h miss
    exact ⟨fun t => ⟨_,B.step_closed hp q t.property⟩,fun t =>
      Subtype.ext (B.step_squared hq pq t.val)⟩

theorem fourth_return (f : B.Witnesses d → B.Witnesses d)
    (sq : ∀ t, f (f t) = B.partner d t) (t : B.Witnesses d) :
    f (f (f (f t))) = t ∧ f (f t) ≠ t :=
  ⟨by rw [sq,sq,B.partner_twice],(sq t).symm ▸ B.partner_free t⟩

/-- Every such root toggles the comparison of consecutive witnesses. -/
theorem root_contrast (f : B.Witnesses d → B.Witnesses d)
    (sq : ∀ t, f (f t) = B.partner d t) (t : B.Witnesses d) :
    B.test (f t).val (f (f t)).val = !(B.test t.val (f t).val) := by
  have h : B.test (f t).val d = true := (B.sym _ _).trans (f t).property
  rw [sq]
  change B.test (f t).val (B.join t.val d) = _
  rw [B.second,h,B.sym (f t).val t.val,Bool.xor_true]

end Response.Algebra
#print axioms Response.Algebra.extra_pair
#print axioms Response.Algebra.step_squared
#print axioms Response.Algebra.root_iff
#print axioms Response.Algebra.fourth_return
#print axioms Response.Algebra.root_contrast

namespace Response.Algebra
variable {W : Type} (B : Algebra W) {d : W}

/-- All possible consecutive two-bit answers on a cycle of length four. -/
def AllWindows (a b c e : Bool) : Prop :=
  ∀ i j : Bool, (i = a ∧ j = b) ∨ (i = b ∧ j = c) ∨
    (i = c ∧ j = e) ∨ (i = e ∧ j = a)

/-- A single probe resolves the four positions by consecutive readings
exactly when it witnesses the original distinction. -/
theorem windows_iff (f : B.Witnesses d → B.Witnesses d)
    (sq : ∀ t, f (f t) = B.partner d t) (t : B.Witnesses d) (p : W) :
    AllWindows (B.test t.val p) (B.test (f t).val p)
      (B.test (f (f t)).val p) (B.test (f (f (f t))).val p) ↔ B.Sees d p := by
  have e (s : B.Witnesses d) :
      B.test (f (f s)).val p = xor (B.test s.val p) (B.test d p) := by
    rw [sq]
    exact B.law _ _ _
  rw [e (f t),e t]
  unfold Sees
  generalize B.test t.val p = x
  generalize B.test (f t).val p = y
  generalize B.test d p = h
  revert x y h
  unfold AllWindows
  decide +kernel

/-- Two equivalent ways of detecting the transition past one cell. -/
theorem root_iff_no_sign {x : W} (hx : B.Sees d x) :
    B.RootOn d ↔ ¬ ∃ q, B.RefinesComparison q ∧ B.WitnessStable d q := by
  rw [B.root_iff hx,← B.sign_iff_required hx]
  simp only [B.witness_iff_all (show B.Active d from ⟨x,hx⟩)]

end Response.Algebra
#print axioms Response.Algebra.windows_iff
#print axioms Response.Algebra.root_iff_no_sign

namespace Response.Algebra
variable {W : Type} (B : Algebra W) {d : W}

/-- Pull-back on odd readings preserves the same space and squares to negation.
Any type with negation suffices for these identities. -/
theorem odd_operator {A : Type} [Neg A] (f : B.Witnesses d → B.Witnesses d)
    (sq : ∀ t, f (f t) = B.partner d t) (g : B.Witnesses d → A)
    (odd : ∀ t, g (B.partner d t) = -g t) (t : B.Witnesses d) :
    g (f (B.partner d t)) = -g (f t) ∧ g (f (f t)) = -g t := by
  have comm : f (B.partner d t) = B.partner d (f t) :=
    (congrArg f (sq t)).symm.trans (sq (f t))
  exact ⟨by rw [comm,odd],by rw [sq,odd]⟩

/-- Ordinary differences of answers to any witnessing probe give nonzero
odd readings, already over the integers. -/
def contrast (p : W) (t : B.Witnesses d) : Int :=
  (if B.test t.val p then 1 else 0) - (if B.test (B.partner d t).val p then 1 else 0)

theorem witness_contrast {p : W} (hp : B.Sees d p) (t : B.Witnesses d) :
    B.contrast p (B.partner d t) = -B.contrast p t ∧ B.contrast p t ≠ 0 := by
  unfold Sees at hp
  unfold contrast
  rw [B.partner_twice]
  have eq : B.test (B.partner d t).val p = !(B.test t.val p) := by
    change B.test (B.join t.val d) p = _
    rw [B.law,hp,Bool.xor_true]
  rw [eq]
  cases B.test t.val p <;> decide

end Response.Algebra
#print axioms Response.Algebra.odd_operator
#print axioms Response.Algebra.witness_contrast

namespace Response.Algebra
variable {W : Type} (B : Algebra W) {d a b p : W}

/-- A fixed probe preserved by any root misses both d and the displacement
to the next position. -/
theorem fixed_bound (f : B.Witnesses d → B.Witnesses d)
    (sq : ∀ t, f (f t) = B.partner d t)
    (keep : ∀ u, B.test (f u).val p = B.test u.val p) (t : B.Witnesses d) :
    B.test d p = false ∧ B.test (B.join t.val (f t).val) p = false := by
  have e := (keep (f t)).trans (keep t)
  rw [sq] at e
  change B.test (B.join t.val d) p = _ at e
  rw [B.law] at e
  rw [B.law,keep]
  cases i : B.test t.val p <;> cases j : B.test d p <;>
    rw [i,j] at e <;> first | exact ⟨rfl,rfl⟩ | contradiction

theorem fixed_exact (ha : B.test d a = false) (hb : B.test d b = false)
    (ab : B.test a b = true) (hd : B.Active d) (p : W) :
    (∀ t, B.Sees d t → B.test (B.step d a b t) p = B.test t p) ↔
      B.test d p = false ∧ B.test a p = false := by
  constructor
  · intro keep
    let f : B.Witnesses d → B.Witnesses d := fun t => ⟨_,B.step_closed ha b t.property⟩
    have sq : ∀ t, f (f t) = B.partner d t :=
      fun t => Subtype.ext (B.step_squared hb ab t.val)
    obtain ⟨t,ht⟩ := hd
    have dp := (B.fixed_bound f sq (p := p) (fun u => keep u.val u.property) ⟨t,ht⟩).1
    refine ⟨dp,?_⟩
    have e := keep t ht
    have v : xor (B.test t p) (B.test a p) = B.test t p := by
      cases bit : B.test t b <;> simpa only [step,bit,B.law,dp,Bool.xor_false,
        Bool.false_eq_true,ite_false,ite_true] using e
    cases i : B.test t p <;> cases j : B.test a p <;>
      rw [i,j] at v <;> first | rfl | contradiction
  · rintro ⟨dp,ap⟩ t _
    cases e : B.test t b <;> simp [step,e,B.law,dp,ap]

end Response.Algebra
#print axioms Response.Algebra.fixed_bound
#print axioms Response.Algebra.fixed_exact
