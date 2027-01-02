import Return

/-! A static criterion for universal return. All symmetries are taken
from the comparison table alone. The dynamic input is that the available
arrows are closed under those symmetries. No finiteness or invertibility
of the arrows is imposed. -/
namespace ChangeQuestion.Order
open Return
set_option autoImplicit false

variable {S V Q : Type} {D : S → S → V} {R T : S → S → Prop}

structure Symmetry (D : S → S → V) where
  act : S → S
  undo : S → S
  left : ∀ p, undo (act p) = p
  right : ∀ p, act (undo p) = p
  keep : ∀ p t, D (act p) (act t) = D p t

def Symmetry.id (D : S → S → V) : Symmetry D :=
  ⟨fun x => x,fun x => x,fun _ => rfl,fun _ => rfl,fun _ _ => rfl⟩

def Symmetry.inverse (g : Symmetry D) : Symmetry D where
  act := g.undo
  undo := g.act
  left := g.right
  right := g.left
  keep p t := by
    have k := g.keep (g.undo p) (g.undo t)
    rw [g.right,g.right] at k
    exact k.symm

def Symmetry.comp (g h : Symmetry D) : Symmetry D where
  act x := g.act (h.act x)
  undo x := h.undo (g.undo x)
  left _ := by rw [g.left,h.left]
  right _ := by rw [h.right,g.right]
  keep _ _ := by rw [g.keep,h.keep]

def Invariant (D : S → S → V) (R : S → S → Prop) : Prop :=
  ∀ g : Symmetry D, ∀ x y, R x y → R (g.act x) (g.act y)

def Strict (R : S → S → Prop) : Prop :=
  (∀ x, ¬ R x x) ∧ ∀ x y z, R x y → R y z → R x z

def NoOrder (D : S → S → V) : Prop :=
  ∀ R : S → S → Prop, Invariant D R → Strict R → ∀ x y, ¬ R x y

inductive Path (R : S → S → Prop) : S → S → Prop
  | stay (x : S) : Path R x x
  | step {x y z : S} : R x y → Path R y z → Path R x z

variable {x y z : S}

theorem Path.join (l : Path R x y) (r : Path R y z) : Path R x z := by
  induction l with
  | stay => exact r
  | step e _ ih => exact .step e (ih r)

theorem Path.lift (h : ∀ a b, R a b → T a b) (p : Path R x y) : Path T x y := by
  induction p with
  | stay => exact .stay _
  | step e _ ih => exact .step (h _ _ e) ih

theorem Path.invariant (inv : Invariant D R) : Invariant D (Path R) := by
  intro g s t h
  induction h with
  | stay => exact .stay _
  | step e _ ih => exact .step (inv g _ _ e) ih

theorem Path.strict (st : Strict R) (h : Path R x y) : x = y ∨ R x y := by
  induction h with
  | stay => exact .inl rfl
  | step e _ ih =>
    right
    rcases ih with rfl | r
    · exact e
    exact st.2 _ _ _ e r

/-- A one-way path supplies a strict comparison between its endpoints.
Cycles need no quotient construction. -/
def OneWay (R : S → S → Prop) (x y : S) := Path R x y ∧ ¬ Path R y x

theorem obstruction (inv : Invariant D R) : Invariant D (OneWay R) ∧ Strict (OneWay R) := by
  refine ⟨?_,fun _ e => e.2 e.1,?_⟩
  · intro g a b p
    refine ⟨Path.invariant inv g a b p.1,fun r => p.2 ?_⟩
    have rev := Path.invariant inv g.inverse _ _ r
    change Path R (g.undo (g.act b)) (g.undo (g.act a)) at rev
    rw [g.left,g.left] at rev
    exact rev
  · intro a b c p q
    exact ⟨p.1.join q.1,fun r => p.2 (q.1.join r)⟩

theorem criterion (D : S → S → V) :
    NoOrder D ↔ ∀ R, Invariant D R → ∀ x y, Path R x y → Path R y x := by
  constructor
  · intro free rel inv a b forward
    obtain ⟨cov,st⟩ := obstruction inv
    exact Classical.byContradiction fun bad => free _ cov st a b ⟨forward,bad⟩
  · intro back rel inv st a b e
    have p := back rel inv a b (.step e (.stay b))
    rcases p.strict st with rfl | r
    · exact st.1 _ e
    exact st.1 _ (st.2 a b a e r)

/-- An orbital is the smallest invariant relation containing one arrow. -/
def Orbital (D : S → S → V) (a b s t : S) :=
  ∃ g : Symmetry D, g.act a = s ∧ g.act b = t

theorem orbital_iff (D : S → S → V) :
    NoOrder D ↔ ∀ a b, Path (Orbital D a b) b a := by
  constructor
  · intro free a b
    have cov : Invariant D (Orbital D a b) := by
      rintro g _ _ ⟨h,rfl,rfl⟩
      exact ⟨g.comp h,rfl,rfl⟩
    exact (criterion D).mp free _ cov a b (.step ⟨Symmetry.id D,rfl,rfl⟩ (.stay b))
  · intro back
    apply (criterion D).mpr
    intro rel inv a b h
    induction h with
    | stay => exact .stay _
    | @step u v _ e _ ih =>
      apply ih.join
      apply Path.lift _ (back u v)
      rintro _ _ ⟨g,rfl,rfl⟩
      exact inv g u v e

/-! For deterministic machines the invariant relation forgets which
question triggered each step. The converse uses a separate question for
each ordered pair. Even requiring repeatability and at most one changed
state per question leaves the same obstruction. -/

def Arrow (M : Machine Q S) (s t : S) := ∃ q, M.step q s = t

theorem path_iff (M : Machine Q S) (s t : S) :
    Path (Arrow M) s t ↔ ∃ w, go M s w = t := by
  constructor
  · intro p
    induction p with
    | stay => exact ⟨[],rfl⟩
    | step e _ ih =>
      obtain ⟨q,hq⟩ := e
      obtain ⟨w,hw⟩ := ih
      exact ⟨q::w,by rw [go,hq,hw]⟩
  · rintro ⟨w,rfl⟩
    induction w generalizing s with
    | nil => exact .stay _
    | cons q w ih => exact .step ⟨q,rfl⟩ (ih (M.step q s))

theorem returns (free : NoOrder D) (M : Machine Q S)
    (inv : Invariant D (Arrow M)) (s : S) : Returns M s := by
  intro w
  have forth := (path_iff M s _).mpr ⟨w,rfl⟩
  have back := (criterion D).mp free _ inv _ _ forth
  obtain ⟨r,hr⟩ := (path_iff M _ _).mp back
  exact ⟨r,by rw [Return.append,hr]⟩

/-- The transformed question works uniformly over all states. -/
def Covariant (D : S → S → V) (M : Machine Q S) : Prop :=
  ∀ g : Symmetry D, ∀ q, ∃ r, ∀ p,
    M.step r (g.act p) = g.act (M.step q p) ∧ M.answer r (g.act p) = M.answer q p

theorem invariant_arrows {M : Machine Q S} (h : Covariant D M) : Invariant D (Arrow M) := by
  rintro g s _ ⟨q,rfl⟩
  obtain ⟨r,hr⟩ := h g q
  exact ⟨r,(hr s).1⟩

def Local (M : Machine Q S) : Prop :=
  (∀ q p, M.answer q (M.step q p) = M.answer q p) ∧
  (∀ q p t, M.step q p ≠ p → M.step q t ≠ t → p = t)

/-- The question (i,j) marks states whose i-comparison differs from
both endpoints. It moves only i to j when the arrow exists. Diagonal
questions recover every row of a Boolean irreflexive table verbatim. -/
noncomputable def witness (D : S → S → V) (R : S → S → Prop) : Machine (S × S) S := by
  classical
  exact {
    answer := fun (i,j) p => decide (D i p ≠ D i i ∧ D i p ≠ D i j)
    step := fun (i,j) p => if R i j ∧ p = i then j else p
  }

theorem diagonal (d : S → S → Bool) (irr : ∀ i, d i i = false) (R : S → S → Prop)
    (i p : S) : (witness d R).answer (i,i) p = d i p ∧ (witness d R).step (i,i) p = p := by
  constructor
  · simp [witness,irr]
  · by_cases e : p = i <;> simp [witness,e]

theorem witness_local (D : S → S → V) (R : S → S → Prop) : Local (witness D R) := by
  constructor
  · rintro ⟨i,j⟩ p
    by_cases e : R i j ∧ p = i
    · obtain ⟨r,rfl⟩ := e
      simp [witness,r]
    simp [witness,e]
  · rintro ⟨i,j⟩ p t hp ht
    have moved (u : S) (h : (witness D R).step (i,j) u ≠ u) : u = i := by
      by_cases eq : u = i
      · exact eq
      simp [witness,eq] at h
    exact (moved p hp).trans (moved t ht).symm

theorem witness_covariant (inv : Invariant D R) : Covariant D (witness D R) := by
  rintro g ⟨i,j⟩
  refine ⟨(g.act i,g.act j),?_⟩
  intro p
  have rel : R (g.act i) (g.act j) ↔ R i j := by
    refine ⟨fun e => ?_,inv g i j⟩
    have back := inv g.inverse _ _ e
    change R (g.undo (g.act i)) (g.undo (g.act j)) at back
    rw [g.left,g.left] at back
    exact back
  have eq : g.act p = g.act i ↔ p = i := by
    refine ⟨fun e => ?_,congrArg g.act⟩
    exact (g.left p).symm.trans ((congrArg g.undo e).trans (g.left i))
  by_cases active : R i j ∧ p = i <;> simp [witness,g.keep,rel,eq,active]

private theorem realize (D : S → S → V) (R : S → S → Prop) (s t : S) :
    Path R s t ↔ Path (Arrow (witness D R)) s t := by
  constructor
  · apply Path.lift
    intro i j h
    exact ⟨(i,j),by simp [witness,h]⟩
  · intro h
    induction h with
    | stay => exact .stay _
    | @step p u _ e _ ih =>
      obtain ⟨⟨i,j⟩,hij⟩ := e
      by_cases active : R i j ∧ p = i
      · obtain ⟨edge,rfl⟩ := active
        simp [witness,edge] at hij
        subst u
        exact .step edge ih
      simp [witness,active] at hij
      subst u
      exact ih

/-- Testing only local repeatable covariant machines already suffices.
The question set may vary and may include ordered pairs of states. -/
theorem machine_iff (D : S → S → V) :
    NoOrder D ↔ ∀ (Q : Type) (M : Machine Q S), Covariant D M → Local M → ∀ s, Returns M s := by
  constructor
  · exact fun free _ M h _ => returns free M (invariant_arrows h)
  · intro h
    apply (criterion D).mpr
    intro rel inv s t p
    have back := h _ _ (witness_covariant inv) (witness_local D rel) s
    obtain ⟨w,hw⟩ := (path_iff _ _ _).mp ((realize D rel s t).mp p)
    obtain ⟨r,hr⟩ := back w
    rw [Return.append,hw] at hr
    exact (realize D rel t s).mpr ((path_iff _ _ _).mpr ⟨r,hr⟩)

theorem universal_iff (D : S → S → V) :
    NoOrder D ↔ ∀ (Q : Type) (M : Machine Q S), Covariant D M → ∀ s, Returns M s :=
  ⟨fun free _ M h => returns free M (invariant_arrows h),
    fun h => (machine_iff D).mpr (fun _ M cov _ => h _ M cov)⟩

end ChangeQuestion.Order
#print axioms ChangeQuestion.Order.obstruction
#print axioms ChangeQuestion.Order.criterion
#print axioms ChangeQuestion.Order.orbital_iff
#print axioms ChangeQuestion.Order.returns
#print axioms ChangeQuestion.Order.invariant_arrows
#print axioms ChangeQuestion.Order.diagonal
#print axioms ChangeQuestion.Order.witness_local
#print axioms ChangeQuestion.Order.witness_covariant
#print axioms ChangeQuestion.Order.machine_iff
#print axioms ChangeQuestion.Order.universal_iff
