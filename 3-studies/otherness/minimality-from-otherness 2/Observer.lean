import Record

/-! The Canonical Future Theorem. Work with all changes wholly inside
a continuation. The resulting predictor reads the next *pair* of
questions. It need not be an instrument emitting individual answers. -/
namespace ChangeQuestion.Observer
open Return Record
set_option autoImplicit false
variable {Q S T C : Type}

def signature (M : Machine Q S) (p : S) : List Q → Q → Q → Bool :=
  fun u i j => diff M (go M p u) i j

theorem all_records (M : Machine Q S) (N : Machine Q T) (s : S) (t : T) :
    signature M s = signature N t ↔ ∀ w, Agrees M N s t w := by
  constructor
  · intro e _ u i j _ _
    exact congrFun (congrFun (congrFun e u) i) j
  · intro h
    funext u i j
    exact h (u ++ [i,j]) u i j [] rfl

theorem same (M : Machine Q S) (p t : S) :
    signature M p = signature M t ↔ Same M p t :=
  all_records M M p t

def Future (M : Machine Q S) (s : S) :=
  { f : List Q → Q → Q → Bool // ∃ u, signature M (go M s u) = f }

def observed (M : Machine Q S) (s : S) (u : List Q) : Future M s :=
  ⟨signature M (go M s u),u,rfl⟩

theorem observed_iff (M : Machine Q S) (s : S) (u v : List Q) :
    observed M s u = observed M s v ↔ Same M (go M s u) (go M s v) :=
  ⟨fun h => (same M _ _).mp (congrArg Subtype.val h),
   fun h => Subtype.ext ((same M _ _).mpr h)⟩

def next {M : Machine Q S} {s : S} (i : Q) (f : Future M s) : Future M s :=
  ⟨fun w => f.val (i::w),by
    obtain ⟨u,h⟩ := f.property
    exact ⟨u ++ [i],by rw [← h,Return.append]; rfl⟩⟩

structure Predictor (Q C : Type) where
  root : C
  advance : Q → C → C
  output : C → Q → Q → Bool

def canonical (M : Machine Q S) (s : S) : Predictor Q (Future M s) where
  root := observed M s []
  advance := next
  output := fun f => f.val []

def walk (P : Predictor Q C) (c : C) : List Q → C
  | [] => c
  | i::w => walk P (P.advance i c) w

def forecast (P : Predictor Q C) (c : C) : List Q → Q → Q → Bool :=
  fun w => P.output (walk P c w)

theorem reads {M : Machine Q S} {s : S} (f : Future M s) :
    forecast (canonical M s) f = f.val := by
  funext w
  induction w generalizing f with
  | nil => rfl
  | cons i w ih => exact ih (next i f)

/-- Exactness only assesses individual predicted changes. -/
def Exact (M : Machine Q S) (s : S) (P : Predictor Q C) :=
  ∀ u i j, P.output (walk P P.root u) i j = diff M (go M s u) i j

theorem realizes (M : Machine Q S) (s : S) : Exact M s (canonical M s) := by
  intro u i j
  exact congrFun (congrFun (congrFun (reads (observed M s [])) u) i) j

def At (P : Predictor Q C) := {c : C // ∃ u, walk P P.root u = c}

def code (P : Predictor Q C) (u : List Q) : At P :=
  ⟨walk P P.root u,u,rfl⟩

theorem join (P : Predictor Q C) (c : C) (u v : List Q) :
    walk P c (u ++ v) = walk P (walk P c u) v := by
  induction u generalizing c with
  | nil => rfl
  | cons i u ih => exact ih (P.advance i c)

def move {P : Predictor Q C} (i : Q) (c : At P) : At P :=
  ⟨P.advance i c.val,by
    obtain ⟨u,h⟩ := c.property
    exact ⟨u ++ [i],by rw [join,h]; rfl⟩⟩

variable {M : Machine Q S} {s : S} {P : Predictor Q C} (ok : Exact M s P)

include ok in
theorem residual (u : List Q) :
    forecast P (walk P P.root u) = signature M (go M s u) := by
  funext w i j
  have h := ok (u ++ w) i j
  rw [join,Return.append] at h
  exact h

def factor (c : At P) : Future M s :=
  ⟨forecast P c.val,by
    obtain ⟨u,h⟩ := c.property
    exact ⟨u,by rw [← h,residual ok]⟩⟩

theorem at_history (u : List Q) : factor ok (code P u) = observed M s u :=
  Subtype.ext (residual ok u)

theorem update (c : At P) (i : Q) :
    factor ok (move i c) = next i (factor ok c) := rfl

theorem output (c : At P) :
    (canonical M s).output (factor ok c) = P.output c.val := rfl

theorem onto : Function.Surjective (factor ok) := by
  intro f
  obtain ⟨u,h⟩ := f.property
  exact ⟨code P u,(at_history ok u).trans (Subtype.ext h)⟩

theorem unique (f : At P → Future M s) (h : ∀ u, f (code P u) = observed M s u) :
    f = factor ok := by
  funext c
  obtain ⟨u,e⟩ := c.property
  rw [← show code P u = c from Subtype.ext e,h,at_history ok]

/-- Precisely the possible identifications in any faithful predictor. -/
theorem fiber (a b : At P) :
    factor ok a = factor ok b ↔ forecast P a.val = forecast P b.val :=
  ⟨fun h => congrArg Subtype.val h,fun h => Subtype.ext h⟩

theorem bijective_iff :
    (Function.Injective (factor ok) ∧ Function.Surjective (factor ok)) ↔
    ∀ a b : At P, forecast P a.val = forecast P b.val → a = b :=
  ⟨fun h a b e => h.1 ((fiber ok a b).mpr e),
   fun h => ⟨fun a b e => h a b ((fiber ok a b).mp e),onto ok⟩⟩

include ok in
theorem lower : ∃ g : Future M s → At P, Function.Injective g := by
  let g (f : Future M s) := Classical.choose (onto ok f)
  have section_eq (f) : factor ok (g f) = f := Classical.choose_spec (onto ok f)
  exact ⟨g,fun a b e => (section_eq a).symm.trans
    ((congrArg (factor ok) e).trans (section_eq b))⟩

/-- A second machine may implement the same complete records with an
entirely different number of physical states. -/
def asPredictor (N : Machine Q T) (t : T) : Predictor Q T :=
  ⟨t,N.step,fun p => diff N p⟩

theorem raw_walk (N : Machine Q T) (t p : T) (w : List Q) :
    walk (asPredictor N t) p w = go N p w := by
  induction w generalizing p with
  | nil => rfl
  | cons i w ih => exact ih _

theorem implementation {N : Machine Q T} {t : T} (agree : ∀ w, Agrees M N s t w) :
    Exact M s (asPredictor N t) := by
  intro u i j
  rw [raw_walk]
  exact (agree (u ++ [i,j]) u i j [] rfl).symm


def counted (M : Machine Q S) : Machine Q (S × Nat) where
  step i p := (M.step i p.1,p.2 + 1)
  answer i p := M.answer i p.1

theorem clock (M : Machine Q S) (p : S) (n : Nat) (w : List Q) :
    go (counted M) (p,n) w = (go M p w,n+w.length) := by
  induction w generalizing p n with
  | nil => rfl
  | cons i w ih =>
    change go (counted M) (M.step i p,n+1) w = _
    rw [ih,go,List.length_cons,show n+1+w.length=n+(w.length+1) by omega]

theorem invisible (M : Machine Q S) (p : S) (n : Nat) :
    signature (counted M) (p,n) = signature M p := by
  funext w i j
  rw [signature,clock]
  rfl

/-- Each positive-length loop produces infinitely many reachable raw
states with a single observable future. A one-state instrument with a
nonempty menu already has such a loop. -/
theorem copies (M : Machine Q S) (p : S) (u : List Q) (long : 0 < u.length)
    (loop : go M p u = p) :
    (∀ w, Agrees M (counted M) p (p,0) w) ∧
    ∃ f : Nat → S × Nat, Function.Injective f ∧
      (∀ n, ∃ w, go (counted M) (p,0) w = f n) ∧
      (∀ n m, Same (counted M) (f n) (f m)) := by
  refine ⟨(all_records _ _ _ _).mp (invisible M p 0).symm,
    fun n => (p,u.length * n),?_,?_,?_⟩
  · intro n m h
    exact Nat.eq_of_mul_eq_mul_left long (congrArg Prod.snd h)
  · intro n
    induction n with
    | zero => exact ⟨[],by simp [go]⟩
    | succ n ih =>
      obtain ⟨v,h⟩ := ih
      exact ⟨v ++ u,by rw [Return.append,h,clock,loop,← Nat.mul_succ]⟩
  · intro n m
    exact (same _ _ _).mp ((invisible _ _ _).trans (invisible _ _ _).symm)

/-- The constructed predictor has no extra states, even on infinite
menus. Reading a history starting at its root yields its signature. -/
theorem arrives (M : Machine Q S) (s : S) (u : List Q) :
    walk (canonical M s) (canonical M s).root u = observed M s u := by
  have h := residual (realizes M s) u
  rw [reads] at h
  exact Subtype.ext h

theorem all_reached (M : Machine Q S) (s : S) (f : Future M s) :
    ∃ u, walk (canonical M s) (canonical M s).root u = f := by
  obtain ⟨u,h⟩ := f.property
  exact ⟨u,(arrives M s u).trans (Subtype.ext h)⟩

/-- On a predictor with no duplicates, the inverse of the factor map
also transports the root, each one-question move and the output. -/
theorem inverse (nodup : ∀ a b : At P, forecast P a.val = forecast P b.val → a = b) :
    ∃ g : Future M s → At P,
      Function.LeftInverse g (factor ok) ∧ Function.RightInverse g (factor ok) ∧
      g (canonical M s).root = code P [] ∧
      (∀ i f, g (next i f) = move i (g f)) ∧
      ∀ f, P.output (g f).val = (canonical M s).output f := by
  let g (f : Future M s) := Classical.choose (onto ok f)
  have right (f) : factor ok (g f) = f := Classical.choose_spec (onto ok f)
  have inj := ((bijective_iff ok).mpr nodup).1
  have left (c) : g (factor ok c) = c := inj (right _)
  refine ⟨g,left,right,inj ((right _).trans (at_history ok []).symm),?_,?_⟩
  · intro i f
    apply inj
    rw [right,update,right]
  · intro f
    rw [← output ok,right]

end ChangeQuestion.Observer
#print axioms ChangeQuestion.Observer.all_records
#print axioms ChangeQuestion.Observer.same
#print axioms ChangeQuestion.Observer.observed_iff
#print axioms ChangeQuestion.Observer.reads
#print axioms ChangeQuestion.Observer.realizes
#print axioms ChangeQuestion.Observer.join
#print axioms ChangeQuestion.Observer.residual
#print axioms ChangeQuestion.Observer.at_history
#print axioms ChangeQuestion.Observer.update
#print axioms ChangeQuestion.Observer.output
#print axioms ChangeQuestion.Observer.onto
#print axioms ChangeQuestion.Observer.unique
#print axioms ChangeQuestion.Observer.fiber
#print axioms ChangeQuestion.Observer.bijective_iff
#print axioms ChangeQuestion.Observer.lower
#print axioms ChangeQuestion.Observer.raw_walk
#print axioms ChangeQuestion.Observer.implementation
#print axioms ChangeQuestion.Observer.clock
#print axioms ChangeQuestion.Observer.invisible
#print axioms ChangeQuestion.Observer.copies
#print axioms ChangeQuestion.Observer.arrives
#print axioms ChangeQuestion.Observer.all_reached
#print axioms ChangeQuestion.Observer.inverse
