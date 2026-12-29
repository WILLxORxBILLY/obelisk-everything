import SeedClose

/-! Sharp state counts for the two original seed comparisons. -/
namespace Minimum
open TwoIsForced TwoIsForced.Reading BareReturn SeedActors
set_option autoImplicit false
set_option maxHeartbeats 3000000
variable {R : Reading}

def Test (R : Reading) (s t : R.S) :=
  R.op s t = R.op s (R.op s (R.op t s))

def Single (R : Reading) (i : M) :=
  ∀ s t, R.m s = i → R.m t = i → s = t

private theorem last {i j k : M} (a : i ≠ j) (b : i ≠ k) (c : j ≠ k) :
    third i j = k := by
  revert a b c
  cases i <;> cases j <;> cases k <;> decide

/-- If one fibre is a singleton and an outside actor carries, a row
cannot distinguish two second inputs of the same active meaning. -/
theorem rows {c : R.S} {i : M} (one : Single R i) (outside : R.m c ≠ i)
    (carry : By R c) (s t u : R.S) (active : R.m s ≠ R.m t) (same : R.m t = R.m u) :
    R.op s t = R.op s u := by
  have active' : R.m s ≠ R.m u := same ▸ active
  by_cases ht : R.m t = i
  · rw [one t u ht (same.symm.trans ht)]
  by_cases hs : R.m s = i
  · have sc : R.m s ≠ R.m c := fun e => outside (e.symm.trans hs)
    have move (x y : R.S) (h : R.m x ≠ R.m y) :
        R.turn c (R.op x y) = R.op (R.turn c x) (R.turn c y) := carry _ _ h
    by_cases tc : R.m t = R.m c
    · -- The turn fixes t and u. Pull s back through the other outside fibre.
      let b := R.op s c
      have mb : R.m b = third (R.m s) (R.m c) := R.m_op _ _ sc
      have bc : R.m b ≠ R.m c := by rw [mb]; exact (third_ne sc).2.1
      have bt : R.m b ≠ R.m t := by rw [tc]; exact bc
      have bu : R.m b ≠ R.m u := by rw [← same]; exact bt
      have at_s (v : R.S) (hv : R.m v = R.m c) : R.op b v = s := by
        refine one _ _ ?_ hs
        rw [R.m_op b v (by rw [hv]; exact bc),mb,hv,(third_ne sc).2.2.2.2.2,hs]
      have e := congrArg (R.turn c) ((at_s t tc).trans (at_s u (same.symm.trans tc)).symm)
      rw [move b t bt,move b u bu,show R.turn c b = s from
        (show R.turn c b = R.op b c from if_neg bc).trans (at_s c rfl),
        show R.turn c t = t from if_pos tc,
        show R.turn c u = u from if_pos (same.symm.trans tc)] at e
      exact e
    · -- Both answers are held. The turn sends t and u to the singleton.
      have uc : R.m u ≠ R.m c := by rw [← same]; exact tc
      have eq : R.turn c t = R.turn c u := by
        apply one
        · rw [turn,if_neg tc,R.m_op _ _ tc,last tc ht outside]
        · rw [turn,if_neg uc,R.m_op _ _ uc,← same,last tc ht outside]
      have a := move s t active
      have b := move s u active'
      rw [show R.turn c (R.op s t) = R.op s t from
        if_pos ((R.m_op _ _ active).trans (last active sc tc)),eq] at a
      rw [show R.turn c (R.op s u) = R.op s u from
        if_pos ((R.m_op _ _ active').trans (last active' sc uc))] at b
      exact a.trans b.symm
  · apply one
    · rw [R.m_op _ _ active,last active hs ht]
    · rw [R.m_op _ _ active',← same,last active hs ht]

private theorem inner {s t : R.S} (a : R.m s ≠ R.m t) :
    R.m (R.op s (R.op t s)) = R.m t := by
  have n : R.m s ≠ R.m (R.op t s) := by
    rw [R.m_op _ _ a.symm]; exact (third_ne a.symm).2.2.1
  rw [R.m_op _ _ n,R.m_op _ _ a.symm,(third_ne a.symm).2.2.2.2.1]

private theorem xy (R : Reading) : R.m R.X ≠ R.m R.Y := by
  rw [R.mX,R.mY]; decide

theorem singleton {c : R.S} {i : M} (one : Single R i) (outside : R.m c ≠ i)
    (carry : By R c) : SeedSteps.Two R :=
  ⟨rows one outside carry _ _ _ (xy R) (inner (xy R)).symm,
   rows one outside carry _ _ _ (xy R).symm (inner (xy R).symm).symm⟩

/-- A size lower bound witnessed by an injection. The examples below
use exactly these same types as their entire generated carriers. -/
def Fits (R : Reading) (D : Type) := ∃ f : D → R.S, ∀ x y, f x = f y → x = y

inductive Five where
  | pivot
  | side (b : Bool)
  | top (b : Bool)
deriving DecidableEq

abbrev Six := M × Bool

/-- A failed test distinguishes two second inputs and two answers. -/
theorem five {s t : R.S} (a : R.m s ≠ R.m t) (fail : ¬ Test R s t) : Fits R Five := by
  let u := R.op s (R.op t s)
  have e : R.m u = R.m t := inner a
  have au : R.m s ≠ R.m u := by rw [e]; exact a
  have nu : t ≠ u := fun h => fail (congrArg (R.op s) h)
  let f : Five → R.S
    | .pivot => s
    | .side false => t
    | .side true => u
    | .top false => R.op s t
    | .top true => R.op s u
  have b : R.m (R.op s t) = third (R.m s) (R.m t) := R.m_op _ _ a
  have d : R.m (R.op s u) = third (R.m s) (R.m t) := by rw [R.m_op _ _ au,e]
  have n := (third_ne a).1
  have m := (third_ne a).2.1
  refine ⟨f,?_⟩
  intro i j h
  have k := congrArg R.m h
  change R.op s t ≠ R.op s u at fail
  cases i <;> cases j <;> first | rfl | skip
  all_goals
    repeat' (rename_i p; cases p)
    all_goals first | rfl | exact (nu h).elim | exact (nu h.symm).elim |
      exact (fail h).elim | exact (fail h.symm).elim |
      (simp only [f,b,d,e] at k; have l := k.symm; contradiction)

theorem either_five (h : ¬ SeedSteps.Two R) : Fits R Five := by
  by_cases f : Test R R.X R.Y
  · exact five (xy R).symm (fun e => h ⟨f,e⟩)
  · exact five (xy R) f

private theorem six (many : ∀ i, ¬ Single R i) : Fits R Six := by
  have two (i : M) : ∃ f : Bool → R.S, (∀ b, R.m (f b) = i) ∧ f false ≠ f true := by
    apply Classical.byContradiction
    intro no
    apply many i
    intro s t hs ht
    apply Classical.byContradiction
    intro ne
    exact no ⟨fun b => if b then t else s,by intro b; cases b <;> assumption,ne⟩
  let g := fun i => Classical.choose (two i)
  have mg (i : M) (b : Bool) : R.m (g i b) = i := (Classical.choose_spec (two i)).1 b
  refine ⟨fun p => g p.1 p.2,?_⟩
  rintro ⟨i,p⟩ ⟨j,q⟩ (h : g i p = g j q)
  have e := congrArg R.m h
  rw [mg,mg] at e
  subst j
  have n : g i false ≠ g i true := (Classical.choose_spec (two i)).2
  cases p <;> cases q <;> first | rfl | exact (n h).elim | exact (n h.symm).elim

/-- Carrying by just the other seed suffices for the stronger lower bound. -/
theorem outside_six {s t c : R.S} (a : R.m s ≠ R.m t) (outside : R.m c ≠ R.m s)
    (carry : By R c) (fail : ¬ Test R s t) : Fits R Six := by
  apply six
  intro i one
  apply fail
  by_cases hs : R.m s = i
  · exact rows one (by rw [← hs]; exact outside) carry _ _ _ a (inner a).symm
  by_cases ht : R.m t = i
  · exact congrArg (R.op s) (one _ _ ht ((inner a).trans ht))
  · apply one
    · rw [R.m_op _ _ a,last a hs ht]
    · rw [R.m_op _ _ (by rw [inner a]; exact a),inner a,last a hs ht]

theorem both_six (a : ¬ Test R R.X R.Y) (b : ¬ Test R R.Y R.X) : Fits R Six := by
  apply six
  intro i one
  cases i with
  | x => exact b (congrArg (R.op R.Y) (one _ _ R.mX ((inner (xy R).symm).trans R.mX)))
  | y => exact a (congrArg (R.op R.X) (one _ _ R.mY ((inner (xy R)).trans R.mY)))
  | z =>
    apply a
    apply one
    · rw [R.m_op _ _ (xy R),R.mX,R.mY]; rfl
    · rw [R.m_op _ _ (by rw [inner (xy R)]; exact xy R),inner (xy R),R.mX,R.mY]; rfl

theorem seeds_six (x : By R R.X) (y : By R R.Y) (h : ¬ SeedSteps.Two R) :
    Fits R Six := by
  apply six
  intro i one
  by_cases e : R.m R.X = i
  · exact h (singleton one (by rw [← e]; exact (xy R).symm) y)
  · exact h (singleton one e x)

namespace Five

def meaning (swap : Bool) : Five → M
  | pivot => if swap then .y else .x
  | side _ => if swap then .x else .y
  | top _ => .z

/-- The pivot preserves the bit on the left and complements it on the right. -/
def prod : Five → Five → Five
  | pivot, side b => top b
  | pivot, top b => side b
  | side b, pivot => top (!b)
  | top b, pivot => side (!b)
  | _, _ => pivot

def read (swap : Bool) : Reading where
  S := Five
  m := meaning swap
  op := prod
  m_op := by
    intro s t
    cases swap <;> cases s <;> cases t <;> intro e <;> first | rfl | exact (e rfl).elim
  X := if swap then side false else pivot
  Y := if swap then pivot else side false
  mX := by cases swap <;> rfl
  mY := by cases swap <;> rfl

theorem generated (swap : Bool) : Generated (read swap) := by
  have xy' : Made (.made .x .y) := .fire _ _ .x .y (by decide)
  have yx' : Made (.made .y .x) := .fire _ _ .y .x (by decide)
  intro s
  change Five at s
  cases swap <;> cases s
  · exact ⟨_,.x,rfl⟩
  · rename_i b; cases b
    · exact ⟨_,.y,rfl⟩
    · exact ⟨_,.fire _ _ .x yx' (by decide),rfl⟩
  · rename_i b; cases b
    · exact ⟨_,xy',rfl⟩
    · exact ⟨_,yx',rfl⟩
  · exact ⟨_,.y,rfl⟩
  · rename_i b; cases b
    · exact ⟨_,.x,rfl⟩
    · exact ⟨_,.fire _ _ .y xy' (by decide),rfl⟩
  · rename_i b; cases b
    · exact ⟨_,yx',rfl⟩
    · exact ⟨_,xy',rfl⟩

theorem carries (swap : Bool) : By (read swap) pivot := by
  intro s t e
  change Five at s t
  cases swap <;> cases s <;> cases t <;> first | exact (e rfl).elim | rfl

theorem forward :
    let R := read false
    By R R.X ∧ ¬ Test R R.X R.Y ∧ Test R R.Y R.X :=
  ⟨carries false,show top false ≠ top true by decide,rfl⟩

theorem reverse :
    let R := read true
    By R R.Y ∧ Test R R.X R.Y ∧ ¬ Test R R.Y R.X :=
  ⟨carries true,rfl,show top false ≠ top true by decide⟩
end Five

namespace Marks

def mark (p q : Bool) : M → M → Bool
  | .x, .y => p
  | .y, .x => q
  | _, _ => false

def read (p q : Bool) : Reading where
  S := Six
  m := Prod.fst
  op a b := (third a.1 b.1, a.2 && b.2 && mark p q a.1 b.1)
  m_op _ _ _ := rfl
  X := (.x,true)
  Y := (.y,true)
  mX := rfl
  mY := rfl

theorem generated (p q : Bool) (someMark : p = true ∨ q = true) :
    Generated (read p q) := by
  have e : Made (.made .x .y) := .fire _ _ .x .y (by decide)
  have f : Made (.made (.made .x .y) .x) := .fire _ _ e .x (by decide)
  intro s
  change Six at s
  obtain ⟨i,b⟩ := s
  cases i <;> cases b
  · exact ⟨_,.fire _ _ e .y (by decide),by cases p <;> rfl⟩
  · exact ⟨_,.x,rfl⟩
  · exact ⟨_,f,by cases p <;> rfl⟩
  · exact ⟨_,.y,rfl⟩
  · exact ⟨_,.fire _ _ .x f (by decide),by cases p <;> rfl⟩
  · rcases someMark with rfl|rfl
    · exact ⟨_,e,rfl⟩
    · exact ⟨_,.fire _ _ .y .x (by decide),rfl⟩

theorem seeds (p q : Bool) :
    let R := read p q
    By R R.X ∧ By R R.Y := by
  have both (s t : Six) (e : s.1 ≠ t.1) :
      let R := read p q
      Origin.second R R.X s t ∧ Origin.second R R.Y s t := by
    obtain ⟨i,a⟩ := s
    obtain ⟨j,b⟩ := t
    cases i <;> cases j <;> first | exact (e rfl).elim |
      (cases p <;> cases q <;> cases a <;> cases b <;> exact ⟨rfl,rfl⟩)
  exact ⟨fun s t e => (both s t e).1,fun s t e => (both s t e).2⟩

theorem tests (p q : Bool) :
    let R := read p q
    (Test R R.X R.Y ↔ p = false) ∧ (Test R R.Y R.X ↔ q = false) := by
  simp [Test,read,mark,third]

end Marks

#print axioms rows
#print axioms singleton
#print axioms five
#print axioms either_five
#print axioms outside_six
#print axioms both_six
#print axioms seeds_six
#print axioms Five.generated
#print axioms Five.carries
#print axioms Five.forward
#print axioms Five.reverse
#print axioms Marks.generated
#print axioms Marks.seeds
#print axioms Marks.tests
end Minimum
