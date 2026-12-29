import Upgrade

/-! Four observations determine the entire equality relation of any right
carrying reading on the pair. No size or recovery hypothesis is required. -/
namespace RightTable
open TwoIsForced TwoIsForced.Reading Tag
set_option autoImplicit false
variable {R : Reading}

private theorem move_phase (h : Closed R) (a b : Tag) (e : point R a = point R b)
    (n : phase a ≠ phase b) (j : M) (o : j ≠ color a) (f : Bool) :
    point R (pack j false f) = point R (pack j true f) := by
  have eq := (type_of R a).symm.trans ((congrArg R.m e).trans (type_of R b))
  let m := third j (color a)
  let c := pack m false f
  have cm : color c = m := (unpack _ _ _).1
  have d : color c ≠ color a := by rw [cm]; exact (third_ne o).2.1
  have x := h c a d
  have y := h c b (by rw [← eq]; exact d)
  unfold Cell mul at x y
  rw [e] at x
  have k := x.symm.trans y
  have out : third m (color a) = j := (third_ne o).2.2.2.2.2
  rw [← eq,cm,out,show head c = f from (unpack _ _ _).2.2,
    show phase c = false from (unpack _ _ _).2.1] at k
  revert n k
  cases phase a <;> cases phase b <;> cases sign m (color a) <;>
    first | exact fun p _ => (p rfl).elim | exact fun _ i => i | exact fun _ i => i.symm

theorem forget_phase (h : R.Carries) (a b : Tag) (e : point R a = point R b)
    (n : phase a ≠ phase b) (j : M) (f : Bool) :
    point R (pack j false f) = point R (pack j true f) := by
  have c := complete h
  by_cases o : j = color a
  · have d : nx j ≠ j := by cases j <;> decide
    have p := move_phase c a b e n (nx j) (by rw [← o]; exact d) f
    apply move_phase c _ _ p
    · rw [(unpack _ _ _).2.1,(unpack _ _ _).2.1]; decide
    · rw [(unpack _ _ _).1]; exact Ne.symm d
  · exact move_phase c a b e n j o f

def twin (a : Tag) := pack (color a) (phase a) (head a)

theorem ordinary (a : Tag) (x : a ≠ t0) (y : a ≠ t1) : twin a = a := by
  cases a <;> first | rfl | contradiction

def FieldsAgree (R : Reading) (a b : Tag) :=
  color a = color b ∧
  (phase a ≠ phase b → point R t2 = point R t10) ∧
  (head a ≠ head b → point R t2 = point R t11)

theorem field_test (h : R.Carries) (a b : Tag) (e : point R a = point R b) :
    FieldsAgree R a b :=
  ⟨(type_of R a).symm.trans ((congrArg R.m e).trans (type_of R b)),
   fun n => forget_phase h a b e n .z false,fun n => forget_head h a b e n .z false⟩

theorem twins_agree (h : R.Carries) (a b : Tag) (f : FieldsAgree R a b) :
    point R (twin a) = point R (twin b) := by
  obtain ⟨m,p,q⟩ := f
  unfold twin
  rw [m]
  apply Eq.trans (b := point R (pack (color b) (phase b) (head a)))
  · by_cases n : phase a = phase b
    · rw [n]
    have k := forget_phase h t2 t10 (p n) (by decide) (color b) (head a)
    revert n
    cases phase a <;> cases phase b <;>
      first | exact fun z => (z rfl).elim | exact fun _ => k | exact fun _ => k.symm
  · by_cases n : head a = head b
    · rw [n]
    have k := forget_head h t2 t11 (q n) (by decide) (color b) (phase b)
    revert n
    cases head a <;> cases head b <;>
      first | exact fun z => (z rfl).elim | exact fun _ => k | exact fun _ => k.symm

/-- A seed can merge only by merging with its own made twin. -/
theorem seed_test (h : R.Carries) (a b : Tag) (e : point R a = point R b)
    (n : a ≠ b) : point R a = point R (twin a) := by
  have f := field_test h a b e
  have d := twins_agree h a b f
  have m := f.1
  by_cases x : a = t0
  · subst a
    rw [ordinary b (Ne.symm n) (by intro k; subst b; contradiction)] at d
    exact e.trans d.symm
  by_cases y : a = t1
  · subst a
    rw [ordinary b (by intro k; subst b; contradiction) (Ne.symm n)] at d
    exact e.trans d.symm
  rw [ordinary a x y]

def SeedTest (R : Reading) (a : Tag) :=
  (a = t0 → point R t0 = point R t12) ∧ (a = t1 → point R t1 = point R t13)

theorem seed_iff (R : Reading) (a : Tag) : SeedTest R a ↔ point R a = point R (twin a) := by
  constructor
  · intro q
    by_cases x : a = t0
    · rw [x]; exact q.1 x
    by_cases y : a = t1
    · rw [y]; exact q.2 y
    rw [ordinary a x y]
  · intro q
    exact ⟨fun x => by subst a; exact q,fun y => by subst a; exact q⟩

def Compare (R : Reading) (a b : Tag) :=
  FieldsAgree R a b ∧ (a ≠ b → SeedTest R a ∧ SeedTest R b)

theorem four_flags (h : R.Carries) (a b : Tag) :
    point R a = point R b ↔ Compare R a b := by
  constructor
  · intro e
    exact ⟨field_test h a b e,fun n =>
      ⟨(seed_iff R a).mpr (seed_test h a b e n),
       (seed_iff R b).mpr (seed_test h b a e.symm n.symm)⟩⟩
  · intro f
    by_cases n : a = b
    · rw [n]
    obtain ⟨u,v⟩ := f.2 n
    exact ((seed_iff R a).mp u).trans ((twins_agree h a b f.1).trans ((seed_iff R b).mp v).symm)

theorem all_trees (h : R.Carries) (u v : Th) (s : Made u) (t : Made v) :
    R.say u = R.say v ↔ Compare R (tag u) (tag v) := by
  rw [normal_form (complete h) _ s, normal_form (complete h) _ t]
  exact four_flags h _ _

#print axioms forget_phase
#print axioms ordinary
#print axioms field_test
#print axioms twins_agree
#print axioms seed_test
#print axioms seed_iff
#print axioms four_flags
#print axioms all_trees
end RightTable
