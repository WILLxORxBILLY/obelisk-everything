import Dependence
set_option autoImplicit false
namespace Occurrence
open Recursive
variable {A : Type}

/-- A conditional access model. A plan can read one original entry at a time. -/
inductive Plan (A : Type) where
  | out (v : Bool)
  | ask (x y : A) (zero one : Plan A)

def run (D : A → A → Bool) : Plan A → Bool
  | .out v => v
  | .ask x y l r => if D x y then run D r else run D l

section
variable [DecidableEq A]

def skips (D : A → A → Bool) (a b : A) : Plan A → Prop
  | .out _ => True
  | .ask x y l r => edge a b x y = false ∧
      (if D x y then skips D a b r else skips D a b l)

theorem invisible (D : A → A → Bool) (a b : A) (p : Plan A)
    (h : skips D a b p) : run (sumD D (edge a b)) p = run D p := by
  induction p with
  | out => rfl
  | ask x y l r il ir =>
    rw [skips] at h
    have e : sumD D (edge a b) x y = D x y := by simp [sumD,h.1]
    rw [run,run,e]
    split
    · apply ir; simp_all
    · apply il; simp_all

theorem unavoidable (a b : A) (s t : Term A) (p : Plan A)
    (correct : ∀ D, Sym D → Diag D → run D p = pair D s t)
    (essential : linked (color s t a) (color s t b) = true)
    (D : A → A → Bool) (sym : Sym D) (z : Diag D) : ¬ skips D a b p := by
  intro skip
  have h := invisible D a b p skip
  obtain ⟨s',z'⟩ := allowed sym z a b
  rw [correct _ s' z', correct _ sym z, threeColors, essential] at h
  cases q : pair D s t <;> rw [q] at h <;> contradiction

/-- Simulate a table on which the chosen entry is forced to zero. -/
def clear (a b : A) : Plan A → Plan A
  | .out v => .out v
  | .ask x y l r => if edge a b x y then clear a b l
      else .ask x y (clear a b l) (clear a b r)

theorem cleared (D : A → A → Bool) (a b : A) (p : Plan A) :
    skips D a b (clear a b p) ∧
    run D (clear a b p) = run (fun x y => D x y && !edge a b x y) p := by
  induction p with
  | out => exact ⟨trivial,rfl⟩
  | ask x y l r il ir =>
    cases e : edge a b x y <;>
      simp [clear,e,run,skips,il.1,ir.1,il.2,ir.2]

theorem avoidable (a b : A) (s t : Term A) (p : Plan A)
    (correct : ∀ D, Sym D → Diag D → run D p = pair D s t)
    (free : linked (color s t a) (color s t b) = false)
    (D : A → A → Bool) (sym : Sym D) (z : Diag D) :
    skips D a b (clear a b p) ∧ run D (clear a b p) = pair D s t := by
  obtain ⟨skip,h⟩ := cleared D a b p
  refine ⟨skip, h.trans ?_⟩
  have eq (x y : A) (e : edge a b x y = true) : D x y = D a b := by
    rw [undirected] at e
    rcases e.1 with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
    · rfl
    · exact sym _ _
  cases dab : D a b with
  | false =>
    have k : (fun x y => D x y && !edge a b x y) = D := by
      funext x y
      cases e : edge a b x y
      · simp
      · simp [eq x y e,dab]
    rw [k,correct _ sym z]
  | true =>
    have k : (fun x y => D x y && !edge a b x y) = sumD D (edge a b) := by
      funext x y
      unfold sumD
      cases e : edge a b x y
      · simp
      · simp [eq x y e,dab]
    obtain ⟨ss,zz⟩ := allowed sym z a b
    rw [k,correct _ ss zz,threeColors,free]
    simp

#print axioms avoidable
end

/-- The entire answer function, even including unrestricted input tables. -/
def answers (p : Plan A) := fun D => run D p

def askOnce (a b : A) : Plan A := .ask a b (.out false) (.out true)

def active (a b : A) (p : Plan A) :=
  Plan.ask a b p p

theorem erase (a b : A) (p : Plan A) : answers (active a b p) = answers p := by
  funext D
  simp [answers,active,run]

/-- The decoder may inspect D, all derived readings and the full input-output
    function. It cannot even decide whether any access took place. -/
def silent : Plan A → Bool
  | .out _ => true
  | .ask _ _ _ _ => false

theorem noOccurrence (a b : A) (D : A → A → Bool) :
    ¬ ∃ decode : (Term A → Term A → Bool) → ((A → A → Bool) → Bool) → Bool,
      ∀ p : Plan A, decode (pair D) (answers p) = silent p := by
  rintro ⟨decode, ok⟩
  have h := ok (active a b (.out false))
  rw [erase, ok] at h
  contradiction

/-- This model includes no idle tests. Both paths compute disagreement. -/
def askNegated (a b : A) : Plan A := .ask a b (.out true) (.out false)
def two (a b c d : A) : Plan A := .ask a b (askOnce c d) (askNegated c d)

theorem value (D : A → A → Bool) (a b c d : A) :
    run D (two a b c d) = xor (D a b) (D c d) := by
  simp only [two,askOnce,askNegated,run]
  cases D a b <;> cases D c d <;> rfl

def firstQuery : Plan A → Option (A × A)
  | .out _ => none
  | .ask x y _ _ => some (x,y)

theorem noOrder (a b c d : A) (ne : (a,b) ≠ (c,d)) :
    ¬ ∃ decode : ((A → A → Bool) → Bool) → Option (A × A),
      ∀ i j k l : A, decode (answers (two i j k l)) = firstQuery (two i j k l) := by
  rintro ⟨decode, ok⟩
  have e : answers (two a b c d) = answers (two c d a b) := by
    funext D
    unfold answers
    rw [value,value]
    cases D a b <;> cases D c d <;> rfl
  have h := ok a b c d
  rw [e,ok] at h
  exact ne (Option.some.inj h.symm)

#print axioms invisible
#print axioms unavoidable
#print axioms noOccurrence
#print axioms noOrder
end Occurrence
