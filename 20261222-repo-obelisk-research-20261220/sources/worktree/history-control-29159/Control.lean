-- A word is executed from the head. A machine can have several memories above a world.
def runWord {A X : Type} (T : A → X → X) (x : X) : List A → X
  | [] => x
  | a :: w => runWord T (T a x) w

theorem reachCover {X A M O : Type} (T : A → X → X) (ok : X → O → Prop)
    (init : X → M) (step : A → M → M) (out : M → O) :
    (∀ x w, ok (runWord T x w) (out (runWord step (init x) w))) ↔
    (∃ C : M → X → Prop, (∀ x, C (init x) x) ∧
      (∀ m x, C m x → ok x (out m)) ∧
      (∀ a m x, C m x → C (step a m) (T a x))) := by
  constructor
  · intro h
    have app {Y : Type} (F : A → Y → Y) (y : Y) (a : A) (w : List A) :
        runWord F y (w ++ [a]) = F a (runWord F y w) := by
      induction w generalizing y with
      | nil => rfl
      | cons b w ih => exact ih (F b y)
    refine ⟨fun m x => ∃ y w, runWord T y w = x ∧ runWord step (init y) w = m,
      fun x => ⟨x,[],rfl,rfl⟩, ?_, ?_⟩
    · rintro _ _ ⟨y,w,rfl,rfl⟩
      exact h y w
    · rintro a _ _ ⟨y,w,rfl,rfl⟩
      exact ⟨y,w ++ [a],app T y a w,app step (init y) a w⟩
  · rintro ⟨C,hi,ho,hs⟩ x w
    have inv (y : X) (m : M) (hc : C m y) :
        C (runWord step m w) (runWord T y w) := by
      induction w generalizing y m with
      | nil => exact hc
      | cons a w ih => exact ih (T a y) (step a m) (hs a m y hc)
    exact ho _ _ (inv x (init x) (hi x))
#print axioms reachCover

abbrev Pair := Bool × Bool
def startMem (p : Pair) : Pair :=
  let t := p.1 && p.2
  (xor p.1 t,t)
def tick (s : Bool) (m : Pair) : Pair :=
  let (u,v) := m
  (xor v (s && xor u v), xor u (s && (!v)))
def world (s : Bool) (p : Pair) : Pair :=
  if s then (xor p.1 p.2,p.2) else (p.1,xor p.1 p.2)
def emitB (m : Pair) := !(xor m.1 m.2)
def allowed (p : Pair) (b : Bool) : Prop :=
  if b then p ≠ (true,false) else p ≠ (false,true)
def live (m p : Pair) : Prop :=
  m ≠ (true,true) ∧ (p = (false,false) ∨ m = startMem p)
instance (m p : Pair) : Decidable (live m p) := by unfold live; infer_instance
instance (p : Pair) (b : Bool) : Decidable (allowed p b) := by unfold allowed; split <;> infer_instance

theorem legalForever : ∀ p w, allowed (runWord world p w)
    (emitB (runWord tick (startMem p) w)) := by
  apply (reachCover world allowed startMem tick emitB).mpr
  refine ⟨live, ?_, ?_, ?_⟩
  · intro (x,y); cases x <;> cases y <;> decide
  · intro (u,v) (x,y); cases x <;> cases y <;> cases u <;> cases v <;> decide
  · intro s (u,v) (x,y); cases s <;> cases x <;> cases y <;> cases u <;> cases v <;> decide
#print axioms legalForever

def profileStep (s : Bool) (p : Pair) : Pair :=
  (xor p.1 (s && p.2), xor (xor p.2 p.1) (s && p.1))
def output (p : Pair) := !p.1
theorem profileStepSafe : ∀ p w, allowed (runWord world p w)
    (output (runWord profileStep p w)) := by
  apply (reachCover world allowed id profileStep output).mpr
  refine ⟨fun m p => m = p, fun _ => rfl, ?_, ?_⟩
  · intro m p h
    subst m
    rcases p with ⟨x,y⟩
    cases x <;> cases y <;> decide
  · intro s m p h
    subst m
    rcases p with ⟨x,y⟩
    cases s <;> cases x <;> cases y <;> decide
theorem lastRead (s : Bool) (m : Pair) :
    emitB (tick s m) = xor (emitB m) (s && (!m.1)) := by
  rcases m with ⟨u,v⟩
  cases s <;> cases u <;> cases v <;> decide
#print axioms profileStepSafe
#print axioms lastRead
