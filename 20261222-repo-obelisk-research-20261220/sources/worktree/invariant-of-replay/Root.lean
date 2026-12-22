import Factor

/-! Replay is assumed only at one start. No assumption on individual
increments or replay at other states. The observable pair invariants
are described by a two-sided congruence. Testing whether two words
concatenated return to the start detects that congruence exactly. -/
namespace ChangeQuestion.Root
open Return Record Factor
set_option autoImplicit false
variable {Q S V : Type} (M : Machine Q S) (s : S)

def Loop (w : List Q) := Same M (go M s w) s
def Replay := ∀ w, Loop M s (w ++ w)

/-- Close equality of futures under prefixes and equivalence.
Right extension follows from deterministic continuation. -/
inductive R : List Q → List Q → Prop where
  | agree {u v} : Same M (go M s u) (go M s v) → R u v
  | symm {u v} : R u v → R v u
  | trans {u v w} : R u v → R v w → R u w
  | left (a) {u v} : R u v → R (a ++ u) (a ++ v)

def Respects (g : List Q → V) := ∀ ⦃u v⦄, R M s u v → g u = g v

variable {M s} {u v w : List Q}

theorem R.refl (u : List Q) : R M s u u := .agree (same_refl _ _)

theorem R.right (h : R M s u v) (a : List Q) : R M s (u ++ a) (v ++ a) := by
  induction h with
  | agree h =>
    apply R.agree
    rw [Return.append,Return.append]
    exact stable M h a
  | symm _ ih => exact ih.symm
  | trans _ _ ih jh => exact ih.trans jh
  | left b _ ih =>
    rw [List.append_assoc,List.append_assoc]
    exact .left b ih

theorem R.both {x y : List Q} (h : R M s u v) (k : R M s x y) :
    R M s (u ++ x) (v ++ y) := (h.right _).trans (.left _ k)

theorem respects_iff (g : List Q → V) :
    Respects M s g ↔ ∀ a u v, Same M (go M s u) (go M s v) → g (a ++ u) = g (a ++ v) := by
  constructor
  · exact fun good a _ _ h => good (.left a (.agree h))
  · intro good u v h
    suffices all : ∀ a, g (a ++ u) = g (a ++ v) by simpa using all []
    induction h with
    | agree h => exact fun a => good a _ _ h
    | symm _ ih => exact fun a => (ih a).symm
    | trans _ _ ih jh => exact fun a => (ih a).trans (jh a)
    | left b _ ih =>
      intro a
      rw [← List.append_assoc,← List.append_assoc]
      exact ih _

variable (rp : Replay M s)
include rp

theorem square (u : List Q) : R M s (u ++ u) [] := .agree (rp u)

theorem left_cancel (u v : List Q) : R M s (u ++ (u ++ v)) v := by
  rw [← List.append_assoc]
  exact (square rp u).right v

theorem right_cancel (u v : List Q) : R M s (u ++ v ++ v) u := by
  rw [List.append_assoc]
  simpa using R.left u (square rp v)

theorem commute (u v : List Q) : R M s (u ++ v) (v ++ u) := by
  have erase : R M s ((u ++ v) ++ (v ++ u)) [] := by
    rw [← List.append_assoc]
    exact ((right_cancel rp u v).right u).trans (square rp u)
  apply (right_cancel rp (u ++ v) (v ++ u)).symm.trans
  exact erase.right _

theorem conserve (u v a b : List Q) :
    R M s ((u ++ a) ++ (v ++ b)) (u ++ v) ↔ R M s a b := by
  have shuffle : R M s ((u ++ a) ++ (v ++ b)) ((u ++ v) ++ (a ++ b)) := by
    simpa only [List.append_assoc] using R.left u ((commute rp a v).right b)
  constructor
  · intro h
    have erase := (R.left (u ++ v) (shuffle.symm.trans h))
    have e := ((left_cancel rp (u ++ v) (a ++ b)).symm.trans erase).trans (square rp _)
    exact (right_cancel rp a b).symm.trans (e.right b)
  · intro eq
    have e : R M s (a ++ b) [] := (eq.right b).trans (square rp b)
    exact shuffle.trans (by simpa using R.left (u ++ v) e)

/-- To rotate a returning word uv, replay the word vvu. First erase
the initial vv. Then erase the initial uv. This leaves vu. -/
theorem rotate (h : Loop M s (u ++ v)) : Loop M s (v ++ u) := by
  have peel (a b : List Q) (cycle : Loop M s a) (both : Loop M s (a ++ b)) :
      Loop M s b := by
    unfold Loop at *
    rw [Return.append] at both
    exact same_trans M (same_symm M (stable M cycle b)) both
  apply peel _ _ h
  apply peel _ _ (rp v)
  simpa only [List.append_assoc] using rp ((v ++ v) ++ u)

theorem cycle_iff (u v : List Q) : Loop M s (u ++ v) ↔ Loop M s (v ++ u) :=
  ⟨rotate rp,rotate rp⟩

theorem loop_respects : Respects M s (Loop M s) := by
  apply (respects_iff _).mpr
  intro a u v same
  apply propext
  rw [cycle_iff rp a u,cycle_iff rp a v]
  unfold Loop
  rw [Return.append,Return.append]
  have h := stable M same a
  exact ⟨fun old => same_trans M (same_symm M h) old,fun new => same_trans M h new⟩

theorem test (u v : List Q) : R M s u v ↔ Loop M s (u ++ v) := by
  constructor
  · intro e
    rw [loop_respects rp (e.right v)]
    exact rp v
  · intro h
    have e : R M s (u ++ v) [] := .agree h
    exact (right_cancel rp u v).symm.trans (e.right v)

theorem universal (f : List Q → List Q → V) :
    (Observable M s f ∧ ∀ u v a, f (u ++ a) (v ++ a) = f u v) ↔
    ∃ g : List Q → V, Respects M s g ∧ ∀ u v, f u v = g (u ++ v) := by
  constructor
  · rintro ⟨obs,move⟩
    have first (u v : List Q) : f u v = f [] (v ++ u) :=
      (move u v u).symm.trans (obs _ _ _ _ (rp u) (same_refl _ _))
    have quot : Respects M s (f []) := by
      apply (respects_iff _).mpr
      intro a u v h
      rw [← first u a,← first v a]
      exact obs _ _ _ _ h (same_refl _ _)
    exact ⟨f [],quot,fun u v => (first u v).trans (quot (commute rp v u))⟩
  · rintro ⟨g,quot,formula⟩
    constructor
    · intro u v a b same1 same2
      rw [formula,formula]
      exact quot (R.both (.agree same1) (.agree same2))
    · intro u v a
      rw [formula,formula]
      exact quot ((conserve rp _ _ _ _).mpr (.refl _))

theorem complete (u v a b : List Q) :
    Loop M s ((u ++ v) ++ (a ++ b)) ↔
      ∀ f : List Q → List Q → Prop, Observable M s f →
        (∀ x y z, f (x ++ z) (y ++ z) = f x y) → (f u v ↔ f a b) := by
  constructor
  · intro h f obs keep
    obtain ⟨g,quot,formula⟩ := (universal rp f).mp ⟨obs,keep⟩
    rw [formula,formula,quot ((test rp _ _).mpr h)]
  · intro indist
    let g := fun x => Loop M s (x ++ (a ++ b))
    let f := fun (x y : List Q) => g (x ++ y)
    have good : Respects M s g := fun _ _ e => loop_respects rp (e.right _)
    obtain ⟨obs,keep⟩ := (universal rp f).mpr ⟨g,good,fun _ _ => rfl⟩
    exact (indist f obs keep).mpr (rp (a ++ b))

/-- Under replay at the start there is no information loss in the pair
classification precisely when replay also holds from every reachable
state. Equivalently, no continuation merges two different futures. -/
def Exact (M : Machine Q S) (s : S) :=
  ∀ x y, R M s x y → Same M (go M s x) (go M s y)

def NoMerge (M : Machine Q S) (s : S) :=
  ∀ x y z, Same M (go M s (x ++ z)) (go M s (y ++ z)) → Same M (go M s x) (go M s y)

def Everywhere (M : Machine Q S) (s : S) :=
  ∀ x y, Same M (go M s (x ++ y ++ y)) (go M s x)

theorem exact_iff :
    (Exact M s ↔ NoMerge M s) ∧ (Exact M s ↔ Everywhere M s) := by
  have full (exactly : Exact M s) : Everywhere M s :=
    fun x y => exactly _ _ (right_cancel rp x y)
  have cancel (every : Everywhere M s) : NoMerge M s := by
    intro x y z merge
    have more := stable M merge z
    rw [← Return.append,← Return.append] at more
    exact same_trans M (same_symm M (every x z)) (same_trans M more (every y z))
  have recover (inj : NoMerge M s) : Exact M s := by
    intro x y e
    exact inj x y y (same_trans M ((test rp _ _).mp e) (same_symm M (rp y)))
  exact ⟨⟨fun h => cancel (full h),recover⟩,⟨full,fun h => recover (cancel h)⟩⟩

omit rp

theorem least (T : List Q → List Q → Prop)
    (base : ∀ x y, Same M (go M s x) (go M s y) → T x y)
    (symm : ∀ x y, T x y → T y x) (trans : ∀ x y z, T x y → T y z → T x z)
    (left : ∀ a x y, T x y → T (a ++ x) (a ++ y)) (e : R M s u v) : T u v := by
  induction e with
  | agree h => exact base _ _ h
  | symm _ ih => exact symm _ _ ih
  | trans _ _ ih jh => exact trans _ _ _ ih jh
  | left _ _ ih => exact left _ _ _ ih

theorem recover_effect (st : Triangle.Stable M s) (co : Triangle.Coherent M s) (x y : List Q) :
    R M s x y ↔ effect (Triangle.outer M s) x = effect (Triangle.outer M s) y := by
  have every : Everywhere M s := by
    intro u v
    apply (future st co _ _).mpr
    funext a b
    rw [plus,plus,Bool.xor_assoc]
    simp
  have start : Replay M s := Triangle.replay st co
  rw [← future st co]
  exact ⟨(exact_iff start).2.mpr every x y,R.agree⟩

/-- The empty state goes to the asked name. Either nonempty state
always goes back to empty. The answer is true only at some true. -/
def fork : Machine Bool (Option Bool) where
  step i p := if p.isSome then none else some i
  answer _ p := p.getD false

theorem track (p : Option Bool) (w : List Bool) :
    (go fork p w).isSome = xor p.isSome (Triangle.parity (fun _ => true) w) := by
  induction w generalizing p with
  | nil => simp [go,Triangle.parity]
  | cons i w ih =>
    rw [go,ih,Triangle.parity]
    cases p <;> simp [fork]

theorem fork_replays : Replay fork none := by
  intro w
  have e := track none (w ++ w)
  simp [Triangle.parity_append] at e
  rw [Loop,e]
  exact same_refl _ _

theorem strict :
    R fork none [false] [true] ∧
    ¬ Same fork (go fork none [false]) (go fork none [true]) ∧
    ¬ Same fork (go fork none ([false] ++ ([true] ++ [true]))) (go fork none [false]) := by
  refine ⟨(test fork_replays _ _).mpr (same_refl _ _),?_,?_⟩
  · intro h
    exact Bool.noConfusion (h [false,false] [] false false [] rfl)
  · intro h
    exact Bool.noConfusion (h [false,false] [] false false [] rfl)

theorem fork_only_empty (p : Option Bool) (h : Same fork p none) : p = none := by
  cases p with
  | none => rfl
  | some i =>
    cases i
    · exact Bool.noConfusion (h [true,false] [] true false [] rfl)
    · exact Bool.noConfusion (h [false,false] [] false false [] rfl)

theorem fork_parity (u v : List Bool) :
    R fork none u v ↔
    Triangle.parity (fun _ => true) u = Triangle.parity (fun _ => true) v := by
  rw [test fork_replays]
  have bits := track none (u ++ v)
  simp only [Triangle.parity_append,Option.isSome_none,Bool.false_xor] at bits
  constructor
  · intro eq
    rw [fork_only_empty _ eq] at bits
    revert bits
    cases Triangle.parity (fun _ => true) u <;> cases Triangle.parity (fun _ => true) v <;> decide
  · intro eq
    rw [eq] at bits
    simp at bits
    rw [Loop,bits]
    exact same_refl _ _

end ChangeQuestion.Root
#print axioms ChangeQuestion.Root.R.refl
#print axioms ChangeQuestion.Root.R.right
#print axioms ChangeQuestion.Root.R.both
#print axioms ChangeQuestion.Root.respects_iff
#print axioms ChangeQuestion.Root.square
#print axioms ChangeQuestion.Root.left_cancel
#print axioms ChangeQuestion.Root.right_cancel
#print axioms ChangeQuestion.Root.commute
#print axioms ChangeQuestion.Root.conserve
#print axioms ChangeQuestion.Root.rotate
#print axioms ChangeQuestion.Root.cycle_iff
#print axioms ChangeQuestion.Root.loop_respects
#print axioms ChangeQuestion.Root.test
#print axioms ChangeQuestion.Root.universal
#print axioms ChangeQuestion.Root.complete
#print axioms ChangeQuestion.Root.exact_iff
#print axioms ChangeQuestion.Root.least
#print axioms ChangeQuestion.Root.recover_effect
#print axioms ChangeQuestion.Root.track
#print axioms ChangeQuestion.Root.fork_replays
#print axioms ChangeQuestion.Root.strict
#print axioms ChangeQuestion.Root.fork_only_empty
#print axioms ChangeQuestion.Root.fork_parity
