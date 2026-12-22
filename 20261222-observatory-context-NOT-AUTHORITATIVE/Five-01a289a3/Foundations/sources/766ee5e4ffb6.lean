import Obelisk
import ConstraintPrior

open Constraint ProfileExistence
namespace UnmarkedTurn
variable {X R : Type}

def Apart (D : Table X) (x u v : X) : Prop :=
  x ≠ u ∧ x ≠ v ∧ Rectangle.changes D.d x u v

def Opp (D E : Table X) := ∀ x y, x ≠ y → D.d x y ≠ E.d x y

theorem row (D E : Table X) (h : Apart D = Apart E) {x u v : X}
    (xu : x ≠ u) (xv : x ≠ v) : D.d x u = E.d x u ↔ D.d x v = E.d x v := by
  have b := congrFun (congrFun (congrFun h x) u) v
  simp only [Apart, Rectangle.changes] at b
  cases a : D.d x u <;> cases c : D.d x v <;> cases e : E.d x u <;>
    cases f : E.d x v <;> simp_all

theorem anchor (D E : Table X) (h : Apart D = Apart E) {a b : X}
    (ab : a ≠ b) (k : D.d a b = E.d a b) : D.d = E.d := by
  funext x y
  by_cases xy : x = y
  · rw [xy,D.diag,E.diag]
  by_cases ax : a = x
  · subst x
    exact (row D E h ab xy).mp k
  apply (row D E h (Ne.symm ax) xy).mp
  rw [D.sym x a,E.sym x a]
  exact (row D E h ab ax).mp k

theorem dichotomy (D E : Table X) (h : Apart D = Apart E) : D.d = E.d ∨ Opp D E := by
  by_cases he : D.d = E.d
  · exact .inl he
  exact .inr fun _ _ ab k => he (anchor D E h ab k)

def invert [DecidableEq X] (D : Table X) : Table X where
  d x y := if x = y then false else !(D.d x y)
  sym x y := by simp only [D.sym x y, eq_comm (a := x) (b := y)]
  diag x := by simp

theorem invisible [DecidableEq X] (D : Table X) :
    Apart D = Apart (invert D) ∧ Opp D (invert D) := by
  constructor
  · funext x u v
    by_cases a : x = u <;> by_cases b : x = v <;>
      simp [Apart,Rectangle.changes,invert,a,b]
  · intro x y xy
    simp [invert,xy]

theorem collision {a b : X} (ab : a ≠ b) (D : Table X) :
    ¬ recover (@Apart X) (@Table.d X) := by
  classical
  unfold recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro ok
  obtain ⟨h,k⟩ := invisible D
  exact k a b ab (congrFun (congrFun (ok D _ h) a) b)

theorem minimum {a b : X} (ab : a ≠ b) :
    recover (fun D : Table X => (Apart D,D.d a b)) (@Table.d X) := by
  unfold recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro D E h
  exact anchor D E (congrArg Prod.fst h) ab (congrArg Prod.snd h)

-- Every ordered pair is permitted. The caller a and recipient b are hidden.
def Turn (D P : Table X) (a b : X) : Prop :=
  a ≠ b ∧ ∀ x y, x ≠ y → (D.d x y ≠ P.d x y ↔
    (x = b ∧ D.d a y = true) ∨ (y = b ∧ D.d a x = true))

def Touch (D P : Table X) (x : X) := ∃ y, D.d x y ≠ P.d x y
def Room (X : Type) := ∀ a b c : X, ∃ z, z ≠ a ∧ z ≠ b ∧ z ≠ c

theorem quiet {D P : Table X} {a b : X} (t : Turn D P a b) : ¬ Touch D P a := by
  rintro ⟨y,k⟩
  by_cases ay : a = y
  · rw [ay,D.diag,P.diag] at k
    exact k rfl
  have f := (t.2 a y ay).mp k
  simp [t.1,D.diag a] at f

theorem hit {D P : Table X} {a b x : X} (t : Turn D P a b) (xb : x ≠ b) :
    Touch D P x ↔ D.d a x = true := by
  constructor
  · rintro ⟨y,k⟩
    by_cases xy : x = y
    · rw [xy,D.diag,P.diag] at k
      exact (k rfl).elim
    exact ((t.2 x y xy).mp k).resolve_left (fun p => xb p.1) |>.2
  · exact fun k => ⟨b,(t.2 x b xb).mpr (.inr ⟨rfl,k⟩)⟩

theorem recipient {D P : Table X} {a b : X} (t : Turn D P a b)
    (m : D.d ≠ P.d) : Touch D P b := by
  by_contra no
  apply m
  funext x y
  by_cases eq : x = y
  · rw [eq,D.diag,P.diag]
  by_contra bad
  rcases (t.2 x y eq).mp bad with f|f
  · exact no ⟨y,f.1 ▸ bad⟩
  · have s : D.d y x ≠ P.d y x := by rwa [D.sym y x,P.sym y x]
    exact no ⟨x,f.1 ▸ s⟩

theorem orientation (room : Room X) {D E P Q : Table X} {a b c d : X}
    (t : Turn D P a b) (u : Turn E Q c d) (m : D.d ≠ P.d)
    (pre : D.d = E.d ∨ Opp D E) (post : P.d = Q.d ∨ Opp P Q) :
    D.d = E.d ∧ P.d = Q.d := by
  obtain ⟨x,xb,xd,_⟩ := room b d b
  obtain ⟨y,yb,yd,yx⟩ := room b d x
  have g : D.d y x = P.d y x := by
    by_contra k
    simpa [yb,xb] using (t.2 y x yx).mp k
  have j : E.d y x = Q.d y x := by
    by_contra k
    simpa [yd,xd] using (u.2 y x yx).mp k
  rcases pre with e|e
  · rcases post with f|f
    · exact ⟨e,f⟩
    · exact (f y x yx (by rw [← g,← j,e])).elim
  rcases post with f|f
  · exact (e y x yx (by rw [g,j,f])).elim
  exfalso
  have touched (z : X) : Touch D P z ↔ Touch E Q z := by
    apply exists_congr
    intro w
    by_cases h : z = w
    · rw [h,D.diag,P.diag,E.diag,Q.diag]
    have eg := e z w h
    have fg := f z w h
    revert eg fg
    cases D.d z w <;> cases E.d z w <;> cases P.d z w <;> cases Q.d z w <;> decide
  have ac : a ≠ c := by
    intro same
    subst c
    obtain ⟨z,za,zb,zd⟩ := room a b d
    have h := touched z
    rw [hit t zb,hit u zd] at h
    exact e a z za.symm (Bool.eq_iff_iff.mpr h)
  have bc : b ≠ c := by
    rintro rfl
    exact quiet u ((touched b).mp (recipient t m))
  have ad : a ≠ d := by
    rintro rfl
    have n : E.d ≠ Q.d := by
      intro same
      obtain ⟨z,k⟩ := (touched b).mp (recipient t m)
      exact k (by rw [same])
    exact quiet t ((touched a).mpr (recipient u n))
  have noC : ¬ D.d a c = true := fun k => quiet u ((touched c).mp ((hit t bc.symm).mpr k))
  have noA : ¬ E.d c a = true := fun k => quiet t ((touched a).mpr ((hit u ad).mpr k))
  rw [E.sym c a] at noA
  exact e a c ac (Bool.eq_iff_iff.mpr (iff_of_false noC noA))

structure Event (X : Type) where
  d : Table X
  p : Table X
  step : ∃ a b, Turn d p a b
  changed : d.d ≠ p.d

theorem decode (room : Room X) (r : Table X → R)
    (pair : ∀ D E, r D = r E → D.d = E.d ∨ Opp D E) :
    recover (fun e : Event X => (r e.d,r e.p)) (fun e => (e.d.d,e.p.d)) := by
  unfold recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro i j h
  obtain ⟨a,b,t⟩ := i.step
  obtain ⟨c,d,u⟩ := j.step
  have k := orientation room t u i.changed (pair _ _ (congrArg Prod.fst h))
    (pair _ _ (congrArg Prod.snd h))
  exact Prod.ext k.1 k.2

theorem two (room : Room X) :
    recover (fun e : Event X => (Apart e.d,Apart e.p)) (fun e => (e.d.d,e.p.d)) :=
  decode room Apart dichotomy

theorem future (room : Room X) {i j : Event X}
    (h : (Apart i.d,Apart i.p) = (Apart j.d,Apart j.p)) :
    ObeliskSearch.SameFuture Further.single (Further.yes (flat i.p)) (Further.yes (flat j.p)) := by
  rw [ObeliskSearch.memory_iff Further.separate]
  have k := (Obelisk.recovery_iff_constant_on_fibres _ _).mp (two room) i j h
  have eq : i.p.d = j.p.d := congrArg Prod.snd k
  have f : flat i.p = flat j.p := by funext z; unfold flat; rw [eq]
  intro s
  rw [f]

end UnmarkedTurn
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms UnmarkedTurn.row
#print axioms UnmarkedTurn.anchor
#print axioms UnmarkedTurn.dichotomy
#print axioms UnmarkedTurn.invisible
#print axioms UnmarkedTurn.collision
#print axioms UnmarkedTurn.minimum
#print axioms UnmarkedTurn.quiet
#print axioms UnmarkedTurn.hit
#print axioms UnmarkedTurn.recipient
#print axioms UnmarkedTurn.orientation
#print axioms UnmarkedTurn.decode
#print axioms UnmarkedTurn.two
#print axioms UnmarkedTurn.future

namespace UnmarkedTurn
-- Two distinct labelled histories. The upper path moves the centre of a star.
-- In the lower path Z acts twice. All four calls use existing edges.
abbrev V := Fin 5
def rows (a b c d z : Nat) (i j : V) :=
  ([a,b,c,d,z][i.val]?.getD 0).testBit j.val

def start : Table V := ⟨rows 14 1 1 1 0, by unfold Recursive.Sym; decide, by unfold Recursive.Diag; decide⟩
def upper : Table V := ⟨rows 14 13 3 3 0, by unfold Recursive.Sym; decide, by unfold Recursive.Diag; decide⟩
def lower : Table V := ⟨rows 18 17 24 20 15, by unfold Recursive.Sym; decide, by unfold Recursive.Diag; decide⟩
def finish : Table V := ⟨rows 2 13 2 2 0, by unfold Recursive.Sym; decide, by unfold Recursive.Diag; decide⟩

set_option maxRecDepth 8000 in
set_option maxHeartbeats 2000000 in
theorem paths :
    Turn start upper 0 1 ∧ Turn upper finish 1 0 ∧
    Turn (invert start) lower 4 1 ∧ Turn lower (invert finish) 4 0 ∧
    start.d 0 1 = true ∧ upper.d 1 0 = true ∧
    (invert start).d 4 1 = true ∧ lower.d 4 0 = true := by
  unfold Turn
  repeat' apply And.intro
  all_goals decide

def endpoints (i : Bool) :=
  if i then (Apart (invert start),Apart (invert finish)) else (Apart start,Apart finish)
def outcome (i : Bool) := if i then (invert finish).d else finish.d
def middle (i : Bool) := if i then lower else upper
def clue (i : Bool) := joint (middle i) 1 3 0 2

theorem missed : ¬ recover endpoints outcome := by
  unfold recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have k := h false true (Prod.ext (invisible start).1 (invisible finish).1)
  exact (invisible finish).2 0 1 (by decide) (congrFun (congrFun k 0) 1)

theorem middle_minimum : recover (fun i => (endpoints i,clue i)) outcome := by
  unfold recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro i j h
  have k : clue i = clue j := congrArg Prod.snd h
  have p : ¬ clue false := by unfold clue joint Rectangle.changes; decide
  have q : clue true := by unfold clue joint Rectangle.changes; decide
  cases i <;> cases j
  · rfl
  · exact (p (k.mpr q)).elim
  · exact (p (k.mp q)).elim
  · rfl
end UnmarkedTurn
#print axioms UnmarkedTurn.paths
#print axioms UnmarkedTurn.missed
#print axioms UnmarkedTurn.middle_minimum
