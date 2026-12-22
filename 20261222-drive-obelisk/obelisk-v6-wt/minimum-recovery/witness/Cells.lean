import Family

/-! One explicit reading of "can these exist separately?".
Consider subfamilies closed under comparison with their own probes
separating all members. We do not postulate that each is physically realized. -/
set_option autoImplicit false
namespace Response.Algebra
variable {W : Type} (B : Algebra W) {d x y : W}

def Internal (P : W → Prop) :=
  (∀ a b, P a → P b → P (B.join a b)) ∧
  (∀ a b, P a → P b → (∀ t, P t → B.test a t = B.test b t) → a = b)

def Cell (d x t : W) :=
  t = B.join d d ∨ t = d ∨ t = x ∨ t = B.join x d

def Requires (d x : W) :=
  ∀ P : W → Prop, B.Internal P → P d → P x

private theorem from_two (a b : W) (i j : Bool) :
    ∃ t, B.Cell a b t ∧ ∀ z, B.test t z =
      xor (i && B.test a z) (j && B.test b z) := by
  cases i <;> cases j
  · exact ⟨_,.inl rfl,fun _ => by simp [B.law]⟩
  · exact ⟨_,.inr (.inr (.inl rfl)),fun _ => by simp⟩
  · exact ⟨_,.inr (.inl rfl),fun _ => by simp⟩
  · exact ⟨_,.inr (.inr (.inr rfl)),fun _ => by simp [B.law,Bool.xor_comm]⟩

private theorem cell_test (hx : B.Sees d x) {t : W} (m : B.Cell d x t) (z : W) :
    B.test t z = xor (B.test t x && B.test d z) (B.test t d && B.test x z) := by
  unfold Sees at hx
  rcases m with e | e | e | e <;> rw [e] <;>
    simp [B.law,B.sym x d,hx,B.diag x,B.diag d,Bool.xor_comm]

theorem cell_internal (hx : B.Sees d x) : B.Internal (B.Cell d x) := by
  constructor
  · intro a b ma mb
    obtain ⟨t,mt,e⟩ := B.from_two d x (B.test (B.join a b) x) (B.test (B.join a b) d)
    have eq : B.join a b = t := by
      apply B.sep
      intro z
      rw [e,B.law,B.law,B.law,B.cell_test hx ma z,B.cell_test hx mb z]
      generalize B.test a x = i
      generalize B.test a d = j
      generalize B.test b x = k
      generalize B.test b d = l
      generalize B.test d z = u
      generalize B.test x z = v
      revert i j k l u v
      decide +kernel
    exact eq.symm ▸ mt
  · intro a b ma mb e
    apply B.sep
    intro z
    have ex := e x (.inr (.inr (.inl rfl)))
    have ed := e d (.inr (.inl rfl))
    rw [B.cell_test hx ma z,B.cell_test hx mb z,ex,ed]

theorem internal_witness (h : B.Active d) {P : W → Prop}
    (inside : B.Internal P) (m : P d) : ∃ y, P y ∧ B.Sees d y := by
  apply Classical.byContradiction
  intro no
  have eq : d = B.join d d := by
    apply inside.2 _ _ m (inside.1 d d m m)
    intro t mt
    have off : B.test d t = false := Bool.eq_false_iff.mpr (fun e => no ⟨t,mt,e⟩)
    simp [B.law,off]
  obtain ⟨w,hit⟩ := h
  have he := congrArg (fun z => B.test z w) eq
  change B.test d w = B.test (B.join d d) w at he
  simp [B.law,hit] at he

/-- Every internal world containing d contains an entire positive cell. -/
theorem contains_cell (h : B.Active d) {P : W → Prop}
    (inside : B.Internal P) (m : P d) :
    ∃ y, B.Sees d y ∧ ∀ t, B.Cell d y t → P t := by
  obtain ⟨y,my,hy⟩ := B.internal_witness h inside m
  refine ⟨y,hy,?_⟩
  rintro t (rfl|rfl|rfl|rfl)
  · exact inside.1 d d m m
  · exact m
  · exact my
  · exact inside.1 y d my m

theorem cell_sees (hx : B.Sees d x) (t : W) :
    B.Cell d x t ∧ B.Sees d t ↔ t = x ∨ t = B.join x d := by
  constructor
  · rintro ⟨m,hit⟩
    unfold Sees at hit
    rcases m with rfl | rfl | rfl | rfl
    · simp [B.second] at hit
    · rw [B.diag] at hit; contradiction
    · exact .inl rfl
    · exact .inr rfl
  · rintro (rfl | rfl)
    · exact ⟨.inr (.inr (.inl rfl)),hx⟩
    · exact ⟨.inr (.inr (.inr rfl)),(B.mate hx).1⟩

/-- If even one profile lies outside the four, we can make a different
cell around d, excluding BOTH of the old witnesses. -/
theorem alternative_cell (hx : B.Sees d x) {t : W} (outside : ¬B.Cell d x t) :
    ∃ y, B.Sees d y ∧ B.Internal (B.Cell d y) ∧
      ¬B.Cell d y x ∧ ¬B.Cell d y (B.join x d) := by
  have alt : ∃ y, B.Sees d y ∧ ¬B.Cell d x y := by
    cases e : B.test d t with
    | true => exact ⟨t,e,outside⟩
    | false =>
      refine ⟨B.join t x,?_,?_⟩
      · unfold Sees at hx ⊢
        rw [B.second,e,hx]; rfl
      · intro m
        have p := (B.cell_internal hx).1 _ _ m (.inr (.inr (.inl rfl)))
        exact outside ((B.cancel t x) ▸ p)
  obtain ⟨y,hy,miss⟩ := alt
  have inner := B.cell_internal hy
  have no : ¬B.Cell d y x := by
    intro m
    rcases (B.cell_sees hy x).mp ⟨m,hx⟩ with e|e
    · exact miss (.inr (.inr (.inl e.symm)))
    · have eq : y = B.join x d := by rw [e,B.cancel]
      exact miss (.inr (.inr (.inr eq)))
  refine ⟨y,hy,inner,no,?_⟩
  intro m
  have p := inner.1 _ _ m (.inr (.inl rfl))
  exact no ((B.cancel x d) ▸ p)

/-- Necessity of a particular witness in every internal subalgebra is
equivalent to the entire algebra being one cell. -/
theorem requires_iff (hx : B.Sees d x) :
    B.Requires d x ↔ ∀ t, B.Cell d x t := by
  constructor
  · intro req t
    apply Classical.byContradiction
    intro out
    obtain ⟨y,_,inside,no,_⟩ := B.alternative_cell hx out
    exact no (req _ inside (.inr (.inl rfl)))
  · intro all P inside md
    obtain ⟨y,my,hy⟩ := B.internal_witness ⟨x,hx⟩ inside md
    rcases (B.cell_sees hx y).mp ⟨all y,hy⟩ with e|e
    · exact e ▸ my
    · have h : B.join y d = x := by rw [e,B.cancel]
      exact h ▸ inside.1 y d my md

/-- The intersection of the internally separating subalgebras containing d
in the larger case has only d and silence. It no longer separates them. -/
theorem common_core (hx : B.Sees d x) {v : W} (out : ¬B.Cell d x v) (t : W) :
    B.Requires d t ↔ t = B.join d d ∨ t = d := by
  constructor
  · intro req
    have m := req _ (B.cell_internal hx) (.inr (.inl rfl))
    obtain ⟨y,_,ok,nx,nz⟩ := B.alternative_cell hx out
    have n := req _ ok (.inr (.inl rfl))
    rcases m with e|e|e|e
    · exact .inl e
    · exact .inr e
    · exact False.elim (nx (e ▸ n))
    · exact False.elim (nz (e ▸ n))
  · rintro (e|e) P ok md
    · rw [e]; exact ok.1 d d md md
    · rw [e]; exact md

end Response.Algebra
#print axioms Response.Algebra.cell_internal
#print axioms Response.Algebra.internal_witness
#print axioms Response.Algebra.contains_cell
#print axioms Response.Algebra.alternative_cell
#print axioms Response.Algebra.requires_iff
#print axioms Response.Algebra.common_core
