import Std
namespace Relay35

-- The three nonzero grades of a positive F18 plane.
inductive Grade where
  | old | moved | mark
  deriving DecidableEq
open Grade

def bit : Bool → Grade
  | false => old
  | true => moved

def B (u v : Grade) : Bool := decide (u ≠ v)

-- The actor is fixed and the other two nonzero grades are exchanged.
def turn : Grade → Grade → Grade
  | old, moved | moved, old => mark
  | old, mark | mark, old => moved
  | moved, mark | mark, moved => old
  | x, _ => x

theorem involution (u v : Grade) : turn u (turn u v) = v := by
  cases u <;> cases v <;> rfl

theorem pulseBit (u : Bool) : turn mark (bit u) = bit (!u) := by
  cases u <;> rfl

theorem markerStable : turn mark mark = mark := rfl

theorem direct (u v : Bool) :
    turn (bit u) (bit v) = (if u = v then bit v else mark) := by
  cases u <;> cases v <;> rfl

theorem detector (u v : Bool) :
    B mark (turn (bit u) (bit v)) = !(u ^^ v) := by
  cases u <;> cases v <;> rfl

def passive (u v : Bool) := turn (bit v) (turn (bit u) mark)

theorem passiveResult (u v : Bool) :
    passive u v = (if u = v then mark else bit v) := by
  cases u <;> cases v <;> rfl

theorem passiveDetect (u v : Bool) : B mark (passive u v) = (u ^^ v) := by
  cases u <;> cases v <;> rfl

theorem passiveUndo (u v : Bool) :
    turn (bit u) (turn (bit v) (passive u v)) = mark := by
  simp [passive,involution]

inductive Event (I : Type) where
  | pulse (i : I)
  | contact (actor target : I)
open Event

section Schedules
variable {I : Type} [DecidableEq I]

def put {Z : Type} (s : I → Z) (i : I) (v : Z) : I → Z :=
  fun j => if j = i then v else s j

def step (s : I → Grade) : Event I → I → Grade
  | pulse i => put s i (turn mark (s i))
  | contact i j => put s j (turn (s i) (s j))

-- A mathematical comparison path in which only the issued pulses act.
def baseline (b : I → Bool) : Event I → I → Bool
  | pulse i => put b i (!(b i))
  | contact _ _ => b

def run (s : I → Grade) : List (Event I) → I → Grade
  | [] => s
  | e :: es => run (step s e) es

def plain (b : I → Bool) : List (Event I) → I → Bool
  | [] => b
  | e :: es => plain (baseline b e) es

def lift (b : I → Bool) := fun i => bit (b i)

def silent (b : I → Bool) : List (Event I) → Prop
  | [] => True
  | pulse i :: es => silent (baseline b (.pulse i)) es
  | contact i j :: es => b i = b j ∧ silent b es

def once : List (Event I) → Prop
  | [] => True
  | pulse _ :: es => once es
  | contact _ j :: es => (∀ i, contact i j ∉ es) ∧ once es

theorem pulseLift (b : I → Bool) (i : I) :
    step (lift b) (.pulse i) = lift (baseline b (.pulse i)) := by
  funext j
  by_cases h : j = i <;> simp [step,lift,baseline,put,pulseBit,h]

theorem quiet (b : I → Bool) {i j : I} (h : b i = b j) :
    step (lift b) (.contact i j) = lift b := by
  funext k
  by_cases e : k = j <;> simp [step,lift,put,direct,h,e]

theorem silentRun (b : I → Bool) (es : List (Event I)) (ok : silent b es) :
    run (lift b) es = lift (plain b es) := by
  induction es generalizing b with
  | nil => rfl
  | cons e es ih =>
    cases e with
    | pulse i =>
      rw [run, pulseLift, plain]
      exact ih _ ok
    | contact i j =>
      obtain ⟨h,t⟩ := ok
      rw [run, quiet b h, plain]
      exact ih _ t

theorem permanent (i : I) (s : I → Grade) (es : List (Event I))
    (marked : s i = mark) (guard : ∀ j, contact j i ∉ es) :
    run s es i = mark := by
  induction es generalizing s with
  | nil => exact marked
  | cons e es ih =>
    rw [run]
    apply ih
    · cases e with
      | pulse j =>
        by_cases h : i = j
        · subst j
          simp [step,put,marked,markerStable]
        · simp [step,put,h,marked]
      | contact j k =>
        have ne : i ≠ k := by
          rintro rfl
          exact guard j List.mem_cons_self
        simp [step,put,ne,marked]
    · intro j h
      exact guard j (List.mem_cons_of_mem _ h)

theorem discrepancy (b : I → Bool) (es : List (Event I))
    (guard : once es) (diff : ¬silent b es) :
    ∃ i, run (lift b) es i = mark := by
  induction es generalizing b with
  | nil => exact (diff trivial).elim
  | cons e es ih =>
    cases e with
    | pulse i =>
      rw [run,pulseLift]
      exact ih _ guard diff
    | contact i j =>
      obtain ⟨g,t⟩ := guard
      by_cases h : b i = b j
      · rw [run,quiet b h]
        exact ih _ t (fun k => diff ⟨h,k⟩)
      · refine ⟨j,?_⟩
        rw [run]
        apply permanent _ _ _ _ g
        simp [step,put,lift,direct,h]

theorem exactSchedule (b : I → Bool) (es : List (Event I)) (guard : once es) :
    (∃ i, run (lift b) es i = mark) ↔ ¬silent b es := by
  constructor
  · rintro ⟨i,z⟩ h
    rw [silentRun _ _ h] at z
    unfold lift at z
    cases e : plain b es i <;> simp [e,bit] at z
  · exact discrepancy _ _ guard

-- If a contact is to a different target, its reversed execution uses
-- an unchanged actor. A self-contact is the grade identity as well.
theorem sameGrade (x : Grade) : turn x x = x := by cases x <;> rfl

theorem reverseEvent (s : I → Grade) (e : Event I) :
    step (step s e) e = s := by
  funext k
  cases e with
  | pulse i =>
    by_cases h : k = i <;> simp [step,put,h,involution]
  | contact i j =>
    by_cases h : k = j
    · by_cases e : i = j <;> simp [step,put,h,e,involution,sameGrade]
    · simp [step,put,h]

theorem runAppend (s : I → Grade) (xs ys : List (Event I)) :
    run s (xs ++ ys) = run (run s xs) ys := by
  induction xs generalizing s with
  | nil => rfl
  | cons e xs ih => exact ih (step s e)

theorem runRestore (s : I → Grade) (xs : List (Event I)) :
    run (run s xs) xs.reverse = s := by
  induction xs generalizing s with
  | nil => rfl
  | cons e xs ih =>
    rw [run,List.reverse_cons,runAppend,ih,run,run,reverseEvent]

end Schedules

/- A monotone pulse bit is a conditional interface, not a consequence of
   involutory grade dynamics. Edges express the asserted implications.
   Silent contacts additionally require equality of their endpoints. -/
section Implications
variable {I : Type}

inductive Path (R : I → I → Prop) : I → I → Prop
  | base (x) : Path R x x
  | next {x y z} : Path R x y → R y z → Path R x z

def rules (R E : I → I → Prop) (i j : I) := R i j ∨ E i j ∨ E j i

def accepts (R E : I → I → Prop) (on off : I → Prop) (b : I → Bool) :=
  (∀ i, on i → b i = true) ∧ (∀ i, off i → b i = false) ∧
  (∀ i j, R i j → b i = true → b j = true) ∧
  (∀ i j, E i j → b i = b j)

theorem pass {R : I → I → Prop} {b : I → Bool}
    (h : ∀ i j, R i j → b i = true → b j = true)
    {i j} (p : Path R i j) (v : b i = true) : b j = true := by
  induction p with
  | base => exact v
  | next _ e ih => exact h _ _ e ih

theorem allEdges {R E : I → I → Prop} {on off : I → Prop} {b : I → Bool}
    (ok : accepts R E on off b) :
    ∀ i j, rules R E i j → b i = true → b j = true := by
  rintro i j (e|e|e) v
  · exact ok.2.2.1 i j e v
  · exact (ok.2.2.2 _ _ e).symm.trans v
  · exact (ok.2.2.2 _ _ e).trans v

def active (R : I → I → Prop) (on : I → Prop) (i : I) :=
  ∃ j, on j ∧ Path R j i

theorem least {R E : I → I → Prop} {on off : I → Prop} {b : I → Bool}
    (ok : accepts R E on off b) (i : I) (h : active (rules R E) on i) :
    b i = true := by
  obtain ⟨j,k,p⟩ := h
  exact pass (allEdges ok) p (ok.1 _ k)

theorem carry {R : I → I → Prop} {on : I → Prop} {i j : I}
    (e : R i j) (h : active R on i) : active R on j := by
  obtain ⟨u,hu,p⟩ := h
  exact ⟨u,hu,.next p e⟩

theorem reachableWitness (R E : I → I → Prop) (on off : I → Prop)
    (no : ¬∃ i j, on i ∧ off j ∧ Path (rules R E) i j) :
    ∃ b, accepts R E on off b ∧ ∀ i, b i = true ↔ active (rules R E) on i := by
  classical
  let b := fun i => decide (active (rules R E) on i)
  have spec (i : I) : b i = true ↔ active (rules R E) on i := by simp [b]
  refine ⟨b, ⟨?_,?_,?_,?_⟩,spec⟩
  · intro i hi
    exact (spec i).mpr ⟨i,hi,.base _⟩
  · intro i hi
    have zero : ¬active (rules R E) on i := by
      rintro ⟨j,hj,p⟩
      exact no ⟨j,i,hj,hi,p⟩
    simp [b,zero]
  · intro i j e h
    exact (spec j).mpr (carry (R:=rules R E) (.inl e) ((spec i).mp h))
  · intro i j e
    have exchange : active (rules R E) on i ↔ active (rules R E) on j :=
      ⟨carry (R:=rules R E) (.inr (.inl e)),carry (R:=rules R E) (.inr (.inr e))⟩
    simp [b,exchange]

theorem exactReach (R E : I → I → Prop) (on off : I → Prop) :
    (∃ b, accepts R E on off b) ↔
    ¬∃ i j, on i ∧ off j ∧ Path (rules R E) i j := by
  constructor
  · rintro ⟨b,ok⟩ ⟨i,j,hi,hj,p⟩
    have t := least ok j ⟨i,hi,p⟩
    rw [ok.2.1 j hj] at t
    contradiction
  · intro h
    obtain ⟨b,ok,_⟩ := reachableWitness R E on off h
    exact ⟨b,ok⟩

end Implications

#print axioms involution
#print axioms pulseBit
#print axioms markerStable
#print axioms direct
#print axioms detector
#print axioms passiveResult
#print axioms passiveDetect
#print axioms passiveUndo
#print axioms silentRun
#print axioms permanent
#print axioms discrepancy
#print axioms exactSchedule
#print axioms reverseEvent
#print axioms runRestore
#print axioms least
#print axioms reachableWitness
#print axioms exactReach
end Relay35
