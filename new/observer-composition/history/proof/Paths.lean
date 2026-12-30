import Std
/- Words and stacks are stored newest first.
   Failure is absorbing. Successful moves undo themselves on the whole state. -/
namespace Paths
set_option autoImplicit false
variable {A X : Type} [DecidableEq A]

def step (a : A) : List A → List A
  | [] => [a]
  | b::s => if a = b then s else a::b::s
def topNew (a : A) : List A → Prop
  | [] => True
  | b::_ => a ≠ b
def good : List A → Prop
  | [] => True
  | a::w => topNew a w ∧ good w
def red : List A → List A
  | [] => []
  | a::w => step a (red w)
def seen : List A → List A → Prop
  | [], s => [] = s
  | a::w,s => seen w s ∨ red (a::w) = s

theorem regular (a : A) (s : List A) (h : good s) :
    good (step a s) ∧ step a (step a s) = s := by
  cases s with
  | nil => simp [good,topNew,step]
  | cons b t =>
    by_cases e : a = b
    · subst b
      obtain ⟨ne,k⟩ := h
      cases t <;> simp_all [good,topNew,step]
    · simp [step,e,good,topNew] at h ⊢
      exact h

theorem clean (w : List A) : good (red w) := by
  induction w with
  | nil => trivial
  | cons a w ih => exact (regular a _ ih).1

theorem last (w : List A) : seen w (red w) := by
  cases w with
  | nil => rfl
  | cons => exact Or.inr rfl

def run (f : A → X → X) (x : X) : List A → X
  | [] => x
  | a::w => f a (run f x w)

structure Partial (f : A → X → X) (z : X) : Prop where
  dead : ∀ a, f a z = z
  undo : ∀ a x, f a x ≠ z → f a (f a x) = x

variable {f : A → X → X} {z : X}

theorem trace (h : Partial f z) (x : X) (w : List A) :
    (run f x w ≠ z ↔ ∀ s, seen w s → run f x s ≠ z) ∧
    (run f x w ≠ z → run f x w = run f x (red w)) := by
  induction w with
  | nil => simp [run,seen,red]
  | cons a w ih =>
    have e (k : run f x w ≠ z) : run f x (a::w) = run f x (red (a::w)) := by
      rw [run,ih.2 k,red]
      rw [ih.2 k] at k
      cases u : red w with
      | nil => rfl
      | cons b s =>
        by_cases d : a = b
        · subst b
          rw [u, run] at k
          simp [step,run,h.undo a _ k]
        · simp [step,d,run]
    have prev (k : run f x (a::w) ≠ z) : run f x w ≠ z := by
      intro eq
      exact k (by rw [run,eq,h.dead])
    refine ⟨⟨?_,?_⟩,fun k => e (prev k)⟩
    · intro k s m
      rcases m with p | rfl
      · exact ih.1.mp (prev k) _ p
      · rwa [← e (prev k)]
    · intro k
      rw [e (ih.1.mpr (fun s u => k s (Or.inl u)))]
      exact k _ (Or.inr rfl)

open Classical in
noncomputable def trial (D : List A → Prop) (a : A) :
    Option (List A) → Option (List A)
  | none => none
  | some s => if good s ∧ D s ∧ D (step a s) then some (step a s) else none

theorem valid (D : List A → Prop) : Partial (trial D) none := by
  refine ⟨fun _ => rfl,?_⟩
  intro a s k
  cases s with
  | none => exact False.elim (k rfl)
  | some s =>
    rw [trial] at k ⊢
    split
    · next v =>
      obtain ⟨hs,u,p⟩ := v
      obtain ⟨g,e⟩ := regular a s hs
      simp [trial,g,e,u,p]
    · next h => exact False.elim (k (ite_eq_right h))

theorem test (D : List A → Prop) (d : D []) (w : List A) :
    ∀ s, run (trial D) (some []) w = some s ↔ (∀ t, seen w t → D t) ∧ s = red w := by
  induction w with
  | nil => simp [seen,run,red,d]
  | cons a w ih =>
    intro s
    rw [run]
    cases e : run (trial D) (some []) w with
    | none =>
      have h : ¬ (∀ t, seen w t → D t) := fun k =>
        by have := (ih _).mpr ⟨k,rfl⟩; rw [e] at this; contradiction
      exact ⟨fun f => by contradiction,fun f =>
        False.elim (h (fun t m => f.1 t (Or.inl m)))⟩
    | some r =>
      obtain ⟨hw,rfl⟩ := (ih r).mp e
      have k := hw _ (last w)
      have m : (∀ t, seen (a::w) t → D t) ↔ D (step a (red w)) := by
        refine ⟨fun v => v _ (last _),?_⟩
        intro g t z'
        rcases z' with z'|rfl
        · exact hw t z'
        · exact g
      rw [m,trial]
      have reg : good (red w) := clean w
      simp only [reg,k,true_and,red]
      split <;> simp_all [eq_comm]

theorem exact_retest (u v : List A) :
    (∀ (Y : Type) (F : A → Y → Y) (dead x : Y), Partial F dead → run F x u = run F x v) ↔
      red u = red v ∧ (∀ s, seen u s ↔ seen v s) := by
  constructor
  · intro eq
    have cut (w t : List A)
        (e : ∀ (Y : Type) (F : A → Y → Y) (dead x : Y), Partial F dead → run F x w = run F x t) :
        (∀ s, seen t s → seen w s) ∧ red w = red t := by
      have start : seen w [] := by
        clear e
        induction w with
        | nil => rfl
        | cons a w ih => exact Or.inl ih
      apply (test (seen w) start t (red w)).mp
      rw [←e _ _ _ _ (valid (seen w))]
      exact (test (seen w) start w _).mpr ⟨fun _ h => h,rfl⟩
    exact ⟨(cut u v eq).2,fun s =>
      ⟨(cut v u (fun Y F d x h => (eq Y F d x h).symm)).1 s,(cut u v eq).1 s⟩⟩
  · rintro ⟨r,d⟩ Y F dead x h
    obtain ⟨i,j⟩ := trace h x u
    obtain ⟨k,l⟩ := trace h x v
    have e : run F x u ≠ dead ↔ run F x v ≠ dead := by simp only [i,k,d]
    by_cases p : run F x u ≠ dead
    · rw [j p,l (e.mp p),r]
    · rw [Classical.byContradiction p, Classical.byContradiction (mt e.mpr p)]

end Paths
#print axioms Paths.regular
#print axioms Paths.clean
#print axioms Paths.last
#print axioms Paths.trace
#print axioms Paths.valid
#print axioms Paths.test
#print axioms Paths.exact_retest
