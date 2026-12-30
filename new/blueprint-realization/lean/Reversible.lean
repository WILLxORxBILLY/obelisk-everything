import Init

/-!
A deterministic partial step returns a control value and the next concrete
state. The public code must reproduce the present observation, legality,
control and next code. Undo gets the action and target code alone.

No enumerator is needed for necessity. For sufficiency, a finite covering
list (possibly with duplicates) and decidable equality on codes suffice.
No equality test on states, observations, actions or controls is used.
-/

namespace Reversible

variable {X A C O Q : Type}

def projected (step : A → X → Option (C × X)) (q : X → Q) (a : A) (x : X) :=
  (step a x).map (fun e => (e.1, q e.2))

def Forward (obs : X → O) (step : A → X → Option (C × X)) (q : X → Q) : Prop :=
  ∀ x y, q x = q y → obs x = obs y ∧
    ∀ a, projected step q a x = projected step q a y

def UniqueSource (step : A → X → Option (C × X)) (q : X → Q) : Prop :=
  ∀ a x y c d s t, step a x = some (c, s) → step a y = some (d, t) →
    q s = q t → q x = q y

structure Machine (A C O Q : Type) where
  read : Q → Option O
  run : A → Q → Option (C × Q)
  undo : A → Q → Option Q

/-- Outside the action's target image undo must return none. -/
structure Exact (obs : X → O) (step : A → X → Option (C × X)) (q : X → Q)
    (m : Machine A C O Q) : Prop where
  read : ∀ x, m.read (q x) = some (obs x)
  run : ∀ a x, m.run a (q x) = projected step q a x
  recover : ∀ a x c y, step a x = some (c, y) → m.undo a (q y) = some (q x)
  witness : ∀ a v u, m.undo a v = some u →
    ∃ x c y, step a x = some (c, y) ∧ q x = u ∧ q y = v

variable {obs : X → O} {step : A → X → Option (C × X)} {q : X → Q}

theorem necessary {m : Machine A C O Q} (h : Exact obs step q m) :
    Forward obs step q ∧ UniqueSource step q := by
  constructor
  · intro x y e
    constructor
    · exact Option.some.inj ((h.read x).symm.trans
        ((congrArg m.read e).trans (h.read y)))
    · intro a
      exact (h.run a x).symm.trans ((congrArg (m.run a) e).trans (h.run a y))
  · intro a x y c d s t hx hy e
    exact Option.some.inj ((h.recover a x c s hx).symm.trans
      ((congrArg (m.undo a) e).trans (h.recover a y d t hy)))

section Compile

variable [DecidableEq Q]

def scan (key : X → Option Q) (v : Q) : List X → Option X
  | [] => none
  | x :: xs => if key x = some v then some x else scan key v xs

private theorem scan_sound (key : X → Option Q) (v : Q) (xs : List X) (x : X)
    (h : scan key v xs = some x) : key x = some v := by
  induction xs with
  | nil => cases h
  | cons y ys ih =>
    unfold scan at h
    split at h
    · rename_i hit
      cases Option.some.inj h
      exact hit
    · exact ih h

private theorem scan_hit (key : X → Option Q) (v : Q) (xs : List X) (x : X)
    (mem : x ∈ xs) (h : key x = some v) :
    ∃ y, scan key v xs = some y ∧ key y = some v := by
  induction mem with
  | head =>
    exact ⟨x, by unfold scan; exact ite_eq_left h, h⟩
  | tail y _ ih =>
    by_cases hit : key y = some v
    · exact ⟨y, by unfold scan; exact ite_eq_left hit, hit⟩
    · obtain ⟨z, hz, ez⟩ := ih
      exact ⟨z, by unfold scan; exact (ite_eq_right hit).trans hz, ez⟩

def target (step : A → X → Option (C × X)) (q : X → Q) (a : A) (x : X) :=
  (step a x).map (fun e => q e.2)

def compile (xs : List X) (obs : X → O) (step : A → X → Option (C × X))
    (q : X → Q) : Machine A C O Q where
  read v := (scan (fun x => some (q x)) v xs).map obs
  run a v := (scan (fun x => some (q x)) v xs).bind (projected step q a)
  undo a v := (scan (target step q a) v xs).map q

omit [DecidableEq Q] in
private theorem target_hit (a : A) (x : X) (v : Q)
    (h : target step q a x = some v) :
    ∃ c y, step a x = some (c, y) ∧ q y = v := by
  unfold target at h
  cases e : step a x with
  | none => rw [e] at h; cases h
  | some p =>
    cases p with
    | mk c y =>
      rw [e] at h
      exact ⟨c, y, rfl, Option.some.inj h⟩

theorem sufficient (xs : List X) (cover : ∀ x, x ∈ xs)
    (f : Forward obs step q) (u : UniqueSource step q) :
    Exact obs step q (compile xs obs step q) := by
  constructor
  · intro x
    obtain ⟨y, hy, ey⟩ := scan_hit (fun z => some (q z)) (q x) xs x (cover x) rfl
    change (scan (fun z => some (q z)) (q x) xs).map obs = _
    rw [hy]
    exact congrArg some (f y x (Option.some.inj ey)).1
  · intro a x
    obtain ⟨y, hy, ey⟩ := scan_hit (fun z => some (q z)) (q x) xs x (cover x) rfl
    change (scan (fun z => some (q z)) (q x) xs).bind (projected step q a) = _
    rw [hy]
    exact (f y x (Option.some.inj ey)).2 a
  · intro a x c y hx
    have hit : target step q a x = some (q y) := by unfold target; rw [hx]; rfl
    obtain ⟨z, hz, ez⟩ := scan_hit (target step q a) (q y) xs x (cover x) hit
    obtain ⟨d, w, hw, ew⟩ := target_hit a z (q y) ez
    change (scan (target step q a) (q y) xs).map q = _
    rw [hz]
    exact congrArg some (u a z x d c w y hw hx ew)
  · intro a v w h
    change (scan (target step q a) v xs).map q = some w at h
    cases e : scan (target step q a) v xs with
    | none => rw [e] at h; cases h
    | some x =>
      rw [e] at h
      obtain ⟨c, y, hx, ey⟩ := target_hit a x v (scan_sound _ _ _ _ e)
      exact ⟨x, c, y, hx, Option.some.inj h, ey⟩

theorem realization_iff (xs : List X) (cover : ∀ x, x ∈ xs) :
    (∃ m, Exact obs step q m) ↔ Forward obs step q ∧ UniqueSource step q := by
  constructor
  · rintro ⟨m, hm⟩
    exact necessary hm
  · rintro ⟨f, u⟩
    exact ⟨_, sufficient xs cover f u⟩

end Compile

/-- Every four elements contain a repetition. -/
def AtMostThree (X : Type) : Prop :=
  ∀ x y s t : X, x = y ∨ x = s ∨ x = t ∨ y = s ∨ y = t ∨ s = t

theorem three_small : AtMostThree (Fin 3) := by unfold AtMostThree; decide

/-- Below four concrete states, an injective partial action admits no
forward-compatible code with conflicting predecessor classes. -/
private theorem collision_small [DecidableEq X] (small : AtMostThree X)
    (inj : UniqueSource step id) (f : Forward obs step q)
    (a : A) (x y : X) (c d : C) (s t : X)
    (hx : step a x = some (c, s)) (hy : step a y = some (d, t))
    (e : q s = q t) (diff : q x ≠ q s) : q x = q y := by
  have other (r : X) (er : q r = q s) (yr : y ≠ r) (ey : q y = q s) : q x = q y := by
    have eq := (f y r (ey.trans er.symm)).2 a
    unfold projected at eq
    rw [hy] at eq
    cases h : step a r with
    | none => rw [h] at eq; cases eq
    | some pair =>
      obtain ⟨k, w⟩ := pair
      rw [h] at eq
      have ew : q s = q w := e.trans (Prod.mk.inj (Option.some.inj eq)).2
      rcases small x s t w with xs | xt | xw | st | sw | tw
      · exact (diff (congrArg q xs)).elim
      · exact (diff ((congrArg q xt).trans e.symm)).elim
      · exact (diff ((congrArg q xw).trans ew.symm)).elim
      · exact congrArg q (inj a x y c d s t hx hy st)
      · exact (diff ((congrArg q (show x = r from inj a x r c k s w hx h sw)).trans er)).elim
      · exact (yr (inj a y r d k t w hy h tw)).elim
  rcases small x y s t with xy | xs | xt | ys | yt | st
  · exact congrArg q xy
  · exact (diff (congrArg q xs)).elim
  · exact (diff ((congrArg q xt).trans e.symm)).elim
  · by_cases yt : y = t
    · exact congrArg q (inj a x y c d s t hx hy (ys.symm.trans yt))
    · exact other t e.symm yt (congrArg q ys)
  · by_cases ys : y = s
    · exact congrArg q (inj a x y c d s t hx hy (ys.symm.trans yt))
    · exact other s rfl ys ((congrArg q yt).trans e.symm)
  · exact congrArg q (inj a x y c d s t hx hy st)

theorem small_unique [DecidableEq X] [DecidableEq Q] (small : AtMostThree X)
    (inj : UniqueSource step id) (f : Forward obs step q) : UniqueSource step q := by
  intro a x y c d s t hx hy e
  by_cases xs : q x = q s
  · by_cases yt : q y = q t
    · exact xs.trans (e.trans yt.symm)
    · exact (collision_small small inj f a y x d c t s hy hx e.symm yt).symm
  · exact collision_small small inj f a x y c d s t hx hy e xs

namespace Fork

inductive State where | a | b | c | d deriving DecidableEq
open State

def label : State → Bool
  | c => true
  | a => false
  | b => false
  | d => false

def move (_ : Unit) : State → Option (Unit × State)
  | a => some ((), b)
  | c => some ((), d)
  | b => none
  | d => none

def predict : State → Fin 3
  | a => ⟨0, by decide⟩
  | c => ⟨1, by decide⟩
  | b => ⟨2, by decide⟩
  | d => ⟨2, by decide⟩

theorem forward : Forward label move predict := by
  intro x y
  cases x <;> cases y <;> intro e <;> first
    | exact ⟨rfl, fun _ => rfl⟩
    | exact ((by decide : _ ≠ _) e).elim

theorem injective_move : UniqueSource move id := by
  intro act x y k l s t hx hy e
  cases x <;> cases y <;> cases hx <;> cases hy <;> cases e <;> rfl

theorem no_undo : ¬ UniqueSource move predict := by
  intro u
  have bad := u () a c () () b d rfl rfl rfl
  exact (by decide : predict a ≠ predict c) bad

/-- Every forward code refines the displayed three-block partition. -/
theorem forward_coarsest (p : State → Q) (f : Forward label move p) :
    ∀ x y, p x = p y → predict x = predict y := by
  have ac : p a ≠ p c := fun h => Bool.noConfusion (f a c h).1
  have ab : p a ≠ p b := by intro h; cases (f a b h).2 ()
  have ad : p a ≠ p d := by intro h; cases (f a d h).2 ()
  have cb : p c ≠ p b := by intro h; cases (f c b h).2 ()
  have cd : p c ≠ p d := by intro h; cases (f c d h).2 ()
  intro x y h
  cases x <;> cases y <;> first
    | rfl
    | exact (ab h).elim | exact (ab h.symm).elim
    | exact (ac h).elim | exact (ac h.symm).elim
    | exact (ad h).elim | exact (ad h.symm).elim
    | exact (cb h).elim | exact (cb h.symm).elim
    | exact (cd h).elim | exact (cd h.symm).elim

/-- The sole extra separation needed for undo is between b and d. -/
theorem lower (p : State → Q) (f : Forward label move p) (u : UniqueSource move p) :
    Function.Injective p := by
  have ac : p a ≠ p c := fun h => Bool.noConfusion (f a c h).1
  have bd : p b ≠ p d := fun h => ac (u () a c () () b d rfl rfl h)
  intro x y h
  have e := forward_coarsest p f x y h
  cases x <;> cases y <;> first
    | rfl
    | exact (bd h).elim | exact (bd h.symm).elim
    | exact ((by decide : _ ≠ _) e).elim

theorem no_three (p : State → Fin 3) (m : Machine Unit Unit Bool (Fin 3)) :
    ¬ Exact label move p m := by
  intro h
  have i := lower p (necessary h).1 (necessary h).2
  rcases three_small (p a) (p b) (p c) (p d) with e | e | e | e | e | e <;> cases i e

def states := [a, b, c, d]

theorem four_suffice : Exact label move id (compile states label move id) := by
  apply sufficient states _ _ injective_move
  · intro x; cases x <;> unfold states <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
  · intro x y e
    change x = y at e
    cases e
    exact ⟨rfl, fun _ => rfl⟩

end Fork

#print axioms compile
#print axioms necessary
#print axioms sufficient
#print axioms realization_iff
#print axioms three_small
#print axioms small_unique
#print axioms Fork.forward
#print axioms Fork.injective_move
#print axioms Fork.no_undo
#print axioms Fork.forward_coarsest
#print axioms Fork.lower
#print axioms Fork.no_three
#print axioms Fork.four_suffice
end Reversible
