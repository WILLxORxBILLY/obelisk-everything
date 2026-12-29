import Std
set_option autoImplicit false

/- A reduced three-command model. Products in order are c, b, a.
   A vote for product x lowers margin x and raises both others.
   Only the signs (strict majority) are observed. -/
namespace Crossing
abbrev I := Fin 3
abbrev M := I → Int
abbrev State := I × M
inductive Act | cross | current | original
  deriving DecidableEq
open Act

def vote (x y : I) : Int := if x = y then -1 else 1
def bump (x : I) (s : State) : State := (s.1, fun y => s.2 y + vote x y)
def step (s : State) : Act → State
  | cross => (s.1+1,s.2)
  | current => bump s.1 s
  | original => bump 0 s

def run (s : State) : List Act → State
  | [] => s
  | a :: t => run (step s a) t

def Q (s : State) (t : List Act) (y : I) : Bool := decide (0 < (run s t).2 y)
def retains (s : State) (a : Act) : Prop :=
  ∀ u v, Q (run (step s a) u) = Q (run (step s a) v) →
         Q (run s u) = Q (run s v)

theorem app (s : State) (w t : List Act) :
    run s (w ++ t) = run (run s w) t := by
  induction w generalizing s with
  | nil => rfl
  | cons a w ih => exact ih (step s a)

theorem later {s t : State} (e : Q s = Q t) (w : List Act) :
    Q (run s w) = Q (run t w) := by
  funext u y
  have h := congrFun (congrFun e (w ++ u)) y
  simpa only [Q,app] using h

def align (i j : I) : List Act :=
  if i=j then [] else if i+1=j then [cross] else [cross,cross]

theorem aligned (i j : I) (m : M) : run (i,m) (align i j) = (j,m) := by
  have aux : ∀ a b : I, a ≠ b → a+1 ≠ b → a+1+1=b := by decide
  unfold align
  split
  next h => rw [h]; rfl
  next h =>
    split
    next g => simp [run,step,g]
    next g => simp [run,step,aux i j h g]

theorem tune (i x : I) (n : Nat) :
    ∃ w, ∀ m : M, run (i,m) w = (i,fun y => m y + (n:Int)*vote x y) := by
  induction n with
  | zero => exact ⟨[],fun m => by simp [run]⟩
  | succ n ih =>
    obtain ⟨w,hw⟩ := ih
    refine ⟨w ++ (align i x ++ (current :: align x i)),?_⟩
    intro m
    rw [app,hw,app,aligned,run,step]
    unfold bump
    simp only [aligned,Int.natCast_succ,Int.add_mul,Int.one_mul,Int.add_assoc]

theorem shift (i y : I) (d : Int) :
    ∃ w, ∀ m : M, (run (i,m) w).2 y = m y + d := by
  by_cases pos : 0 ≤ d
  · obtain ⟨w,h⟩ := tune i (y+1) d.toNat
    have ne : ∀ z : I, z+1 ≠ z := by decide
    exact ⟨w,fun m => by simp [h,vote,ne y]; omega⟩
  · obtain ⟨w,h⟩ := tune i y (-d).toNat
    exact ⟨w,fun m => by simp [h,vote]; omega⟩

theorem same (i : I) (m n : M) (e : Q (i,m) = Q (i,n)) : m=n := by
  funext y
  obtain ⟨w,h⟩ := shift i y (-min (m y) (n y))
  have d := congrFun (congrFun e w) y
  rw [Bool.eq_iff_iff] at d
  simp only [Q,h,decide_eq_true_eq] at d
  omega

theorem alias (i : I) (m : M) :
    Q (step (i,m) current) = Q (step (i,m) original) ↔ i=0 := by
  constructor
  · intro e
    have g := congrFun (same i _ _ e) i
    by_cases h : i=0
    · exact h
    · have ne : (0:I) ≠ i := Ne.symm h
      simp [vote,ne] at g
      <;> omega
  · intro h; subst i; rfl

theorem phase (i j : I) (m : M) :
    (run (i,m) (align j 0)).1=0 ↔ i=j := by
  have aux : ∀ a b : I, (run (a,fun _ => 0) (align b 0)).1=0 ↔ a=b := by decide
  have h := aux i j
  by_cases z : j = 0
  · simp [align,z,run]
  by_cases o : j+1 = 0 <;> simpa [align,z,o,run,step] using h

theorem complete (s t : State) : Q s = Q t ↔ s=t := by
  rcases s with ⟨i,m⟩
  rcases t with ⟨j,n⟩
  refine ⟨fun e => ?_,congrArg Q⟩
  have r := later e (align j 0)
  rw [aligned] at r
  have q := later r [current]
  rw [show Q (run (0,n) [current]) = Q (run (0,n) [original]) from rfl,
      ← later r [original]] at q
  have eq := (phase i j m).mp ((alias _ _).mp q)
  subst j
  rw [same i m n e]

theorem commute (x : I) (s : State) (w : List Act) :
    run (bump x s) w = bump x (run s w) := by
  induction w generalizing s with
  | nil => rfl
  | cons a w ih =>
    have c : step (bump x s) a = bump x (step s a) := by
      cases a <;> simp [step,bump] <;> funext y <;> omega
    rw [run,c,ih,run]

theorem add_safe (x : I) (s : State) (u v : List Act)
    (h : Q (run (bump x s) u) = Q (run (bump x s) v)) :
    Q (run s u) = Q (run s v) := by
  rw [complete,commute,commute] at h
  rw [complete]
  have fst := congrArg Prod.fst h
  refine Prod.ext fst ?_
  funext y
  have snd := congrFun (congrArg Prod.snd h) y
  simp [bump] at snd
  exact snd

theorem safe_iff (s : State) (a : Act) : retains s a ↔ a ≠ cross := by
  rcases s with ⟨i,m⟩
  cases a with
  | current => exact ⟨fun _ => by decide, fun _ => add_safe i (i,m)⟩
  | original => exact ⟨fun _ => by decide, fun _ => add_safe 0 (i,m)⟩
  | cross =>
    refine ⟨fun h => ?_,fun n => (n rfl).elim⟩
    let w := align (i+1) 0
    have q := h (w ++ [current]) (w ++ [original]) (by
      rw [step,app,app,aligned]
      rfl)
    rw [app,app] at q
    have z := (phase i (i+1) m).mp ((alias _ _).mp q)
    exact ((show ∀ k : I, k ≠ k+1 by decide) i z).elim

def height (s : State) : Int := s.2 0 + s.2 1 + s.2 2

theorem up (s : State) (x : I) : height (bump x s) = height s + 1 := by
  have v : ∀ i : I, vote i 0 + vote i 1 + vote i 2 = 1 := by decide
  have h := v x
  unfold height bump
  dsimp
  omega

theorem monotone (s : State) (w : List Act) : height s ≤ height (run s w) := by
  induction w generalizing s with
  | nil => exact Int.le_refl _
  | cons a w ih =>
    apply Int.le_trans _ (ih (step s a))
    cases a <;> simp only [step,up] <;> first | exact Int.le_refl _ | omega

theorem progress (s : State) (a : Act) :
    retains s a ↔ ∀ w, Q (run (step s a) w) ≠ Q s := by
  rw [safe_iff]
  constructor
  · intro h w e
    have b := monotone (step s a) w
    rw [(complete _ _).mp e] at b
    cases a <;> simp [step,up] at * <;> omega
  · intro h e
    subst a
    have cyc : ∀ i : I, i+1+1+1=i := by decide
    apply h [cross,cross]
    simp [run,step,cyc]

#print axioms complete
#print axioms safe_iff
#print axioms progress
end Crossing
