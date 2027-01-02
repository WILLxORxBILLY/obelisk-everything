import Order

/-! Only the original comparison rows can be asked. A state symmetry
must relabel the question by the very same symmetry. An arrow p → r
under question q is possible precisely when the answer stays fixed and
every symmetry fixing q and p also fixes r. -/
namespace ChangeQuestion.Rows
open Return Order
set_option autoImplicit false

variable {S : Type} {D : S → S → Bool} {F : S → S → S} {q p r : S}

def machine (D : S → S → Bool) (F : S → S → S) : Machine S S :=
  { answer := D, step := F }

def Law (D : S → S → Bool) (F : S → S → S) : Prop :=
  (∀ i s, D i (F i s) = D i s) ∧
  ∀ (g : Symmetry D) i s, F (g.act i) (g.act s) = g.act (F i s)

def Universal (D : S → S → Bool) : Prop :=
  ∀ F, Law D F → ∀ s, Returns (machine D F) s

def Possible (D : S → S → Bool) (q p r : S) : Prop :=
  D q r = D q p ∧ ∀ g : Symmetry D, g.act q = q → g.act p = p → g.act r = r

theorem possible (law : Law D F) (i s : S) : Possible D i s (F i s) := by
  refine ⟨law.1 i s,?_⟩
  intro g hi hs
  have e := law.2 g i s
  rw [hi,hs] at e
  exact e.symm

/-- Extend the one proposed arrow to its whole orbit. Everywhere
else the state stays put. The choice of transporter is immaterial. -/
private noncomputable def extend (D : S → S → Bool) (q p r i s : S) : S := by
  classical
  exact if h : Orbital D q p i s then (Classical.choose h).act r else s

private theorem mapped (ok : Possible D q p r) (g : Symmetry D) :
    extend D q p r (g.act q) (g.act p) = g.act r := by
  have h : Orbital D q p (g.act q) (g.act p) := ⟨g,rfl,rfl⟩
  unfold extend
  rw [dite_eq_left h]
  let k := Classical.choose h
  have e : k.act q = g.act q ∧ k.act p = g.act p := Classical.choose_spec h
  have fixed : g.undo (k.act r) = r :=
    ok.2 (g.inverse.comp k)
      (show g.undo (k.act q) = q by rw [e.1,g.left])
      (show g.undo (k.act p) = p by rw [e.2,g.left])
  exact (g.right (k.act r)).symm.trans (congrArg g.act fixed)

private theorem idle (r : S) {i s : S} (h : ¬ Orbital D q p i s) :
    extend D q p r i s = s := by
  unfold extend
  exact dite_eq_right h

private theorem extend_law (ok : Possible D q p r) : Law D (extend D q p r) := by
  constructor
  · intro i s
    by_cases h : Orbital D q p i s
    · obtain ⟨g,rfl,rfl⟩ := h
      rw [mapped ok,g.keep,g.keep,ok.1]
    rw [idle r h]
  · intro g i s
    by_cases h : Orbital D q p i s
    · obtain ⟨k,rfl,rfl⟩ := h
      rw [mapped ok k]
      exact mapped ok (g.comp k)
    have away : ¬ Orbital D q p (g.act i) (g.act s) := by
      rintro ⟨k,hi,hs⟩
      exact h ⟨g.inverse.comp k,
        show g.undo (k.act q) = i by rw [hi,g.left],
        show g.undo (k.act p) = s by rw [hs,g.left]⟩
    rw [idle r away,idle r h]

theorem realizable : Possible D q p r ↔ ∃ F, Law D F ∧ F q p = r := by
  constructor
  · intro h
    exact ⟨_,extend_law h,mapped h (Symmetry.id D)⟩
  · rintro ⟨_,law,rfl⟩
    exact possible law _ _

private theorem only_orbit (ok : Possible D q p r) (s : S) (w : List S) :
    Path (Orbital D p r) s (go (machine D (extend D q p r)) s w) := by
  induction w generalizing s with
  | nil => exact .stay _
  | cons i w ih =>
    have next := ih (extend D q p r i s)
    by_cases h : Orbital D q p i s
    · obtain ⟨g,rfl,rfl⟩ := h
      exact .step ⟨g,rfl,(mapped ok g).symm⟩ next
    change Path (Orbital D p r) s (go _ (extend D q p r i s) w)
    rw [idle r h]
    exact ih s

/-- For each possible move it suffices to find a path back using
copies of that very move under symmetries of the table. -/
theorem orbital_iff (D : S → S → Bool) :
    Universal D ↔ ∀ q p r, Possible D q p r → Path (Orbital D p r) r p := by
  constructor
  · intro all i s t ok
    obtain ⟨w,hw⟩ := all _ (extend_law ok) s [i]
    change go (machine D (extend D i s t)) (extend D i s t i s) w = s at hw
    have step : extend D i s t i s = t := mapped ok (Symmetry.id D)
    rw [step] at hw
    have back := only_orbit ok t w
    rw [hw] at back
    exact back
  · intro cycles f law start w
    let M := machine D f
    have back (u : List S) (s : S) : Path (Arrow M) (go M s u) s := by
      induction u generalizing s with
      | nil => exact .stay _
      | cons i u ih =>
        apply (ih (f i s)).join
        apply Path.lift _ (cycles i s _ (possible law i s))
        rintro _ _ ⟨g,rfl,rfl⟩
        exact ⟨g.act i,law.2 g i s⟩
    obtain ⟨v,hv⟩ := (path_iff M _ _).mp (back w start)
    exact ⟨v,by rw [Return.append]; exact hv⟩

/-- The restricted obstruction is a strict comparison that some
original question can realize as one repeatable, equivariant move. -/
theorem order_iff (D : S → S → Bool) :
    Universal D ↔ ∀ R, Invariant D R → Strict R → ∀ q p r, Possible D q p r → ¬ R p r := by
  rw [orbital_iff]
  constructor
  · intro cycles R inv st i s t ok edge
    have back : Path R t s := by
      apply Path.lift _ (cycles i s t ok)
      rintro _ _ ⟨g,rfl,rfl⟩
      exact inv g s t edge
    rcases back.strict st with rfl | rev
    · exact st.1 _ edge
    exact st.1 _ (st.2 _ _ _ edge rev)
  · intro clear i s t ok
    have inv : Invariant D (Orbital D s t) := by
      rintro g _ _ ⟨k,rfl,rfl⟩
      exact ⟨g.comp k,rfl,rfl⟩
    have o := obstruction inv
    apply Classical.byContradiction
    intro bad
    exact clear _ o.1 o.2 i s t ok ⟨.step ⟨Symmetry.id D,rfl,rfl⟩ (.stay t),bad⟩

end ChangeQuestion.Rows
#print axioms ChangeQuestion.Rows.realizable
#print axioms ChangeQuestion.Rows.orbital_iff
#print axioms ChangeQuestion.Rows.order_iff
