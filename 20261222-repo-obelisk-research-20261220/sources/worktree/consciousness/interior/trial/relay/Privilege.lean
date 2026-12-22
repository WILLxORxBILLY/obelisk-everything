import Roles
import Local
namespace Privilege
open Persistent Arbitrary Reuse LocalTest
set_option maxHeartbeats 30000000
set_option synthInstance.maxSize 4096

section General
variable {X : Type}
def Can (p q r : X) :=
  ∃ d : {y // ∃ i, read p q r i = y} → Bool,
    ∀ i, d ⟨read p q r i,i,rfl⟩ = i.1

-- Two failed tests cannot put the common label on the same side twice.
-- The only cancellation needed is cancellation of b in the equation aab=b.
theorem path (m : X → X → X) (a b c : X)
    (assoc : ∀ x y z, m (m x y) z = m x (m y z))
    (left : m (m a a) b ≠ b) (right : m b (m a a) ≠ b)
    (ob : m a b ≠ m b a)
    (failB : ¬ Can (m a b) (m b a) c) (failC : ¬ Can (m a c) (m c a) b) :
    (m b a = c ∧ m a c = b ∧ m a b ≠ c ∧ m c a ≠ b) ∨
    (m c a = b ∧ m a b = c ∧ m a c ≠ b ∧ m b a ≠ c) := by
  unfold Can at failB failC
  rw [criterion] at failB failC
  by_cases x : m a b = c
  · have y : m a c ≠ b := fun h =>
      left ((assoc a a b).trans ((congrArg (m a) x).trans h))
    exact Or.inr ⟨Classical.byContradiction (fun h => failC ⟨y,h⟩),
      x,y,fun h => ob (x.trans h.symm)⟩
  · have y : m b a = c := Classical.byContradiction (fun h => failB ⟨x,h⟩)
    have z : m c a ≠ b := fun h =>
      right ((assoc b a a).symm.trans ((congrArg (fun t => m t a) y).trans h))
    exact Or.inl ⟨y,Classical.byContradiction (fun h => failC ⟨h,z⟩),x,z⟩

-- A surviving distinction in a reusable record does not appear or disappear
-- merely by changing the preparation. No label permutation is postulated.
theorem preparation (M : Memory X) (o : X)
    (h : recovers (record M o) (action M)) (p : X)
    (onto : ∀ a y, ∃ x, M.write x a = y) (front : ∃ w, record M o w = p)
    (u v : W) :
    record M o u = record M o v ↔ record M p u = record M p v := by
  constructor
  · exact fun e => congrFun (separates M (record M o) h u v e) p
  · obtain ⟨w,hw⟩ := front
    intro e
    have j : record M o (w ++ u) = record M o (w ++ v) := by
      simp only [record,List.foldl_append] at *
      rw [hw,e]
    have surj (l : W) (y : X) : ∃ x, record M x l = y := by
      induction l with
      | nil => exact ⟨y,rfl⟩
      | cons a l ih =>
        obtain ⟨x,hx⟩ := ih
        obtain ⟨t,ht⟩ := onto a x
        exact ⟨t,show record M (M.write t a) l = y from ht.symm ▸ hx⟩
    obtain ⟨x,hx⟩ := surj w o
    have z := congrFun (separates M (record M o) h _ _ j) x
    simp only [action,record,List.foldl_append] at z
    unfold record at hx
    rw [hx] at z
    exact z
end General

-- An explicit language using only the given visible data.
inductive Term where
  | var (i : Nat)
  | idle
  | mix (a b : Term)
  | sum (a b : Term)
inductive Query where
  | eq (a b : Term)
  | neg (q : Query)
  | both (q r : Query)
  | someVal (i : Nat) (q : Query)
abbrev Env := Nat → V
def val (s : Env) : Term → V
  | .var i => s i
  | .idle => 0
  | .mix a b => F (val s a) (val s b)
  | .sum a b => xor (val s a) (val s b)
def setAt (s : Env) (i : Nat) (x : V) : Env := fun j => if i = j then x else s j
def holds (s : Env) : Query → Prop
  | .eq a b => val s a = val s b
  | .neg q => ¬ holds s q
  | .both q r => holds s q ∧ holds s r
  | .someVal i q => ∃ x, holds (setAt s i x) q

theorem tables : (∀ t x : V, route t (route t x) = x) ∧
    (∀ t x y : V, route t (F x y) = F (route t x) (route t y)) ∧
    (∀ t x y : V, route t (xor x y) = xor (route t x) (route t y)) ∧
    (∀ t : V, route t 0 = 0) := by decide +kernel

theorem term (t : V) (s : Env) (a : Term) :
    val (route t ∘ s) a = route t (val s a) := by
  induction a with
  | var => rfl
  | idle => exact (tables.2.2.2 t).symm
  | mix a b i j => simp only [val,i,j,tables.2.1]
  | sum a b i j => simp only [val,i,j,tables.2.2.1]

theorem structural (q : Query) (s : Env) (t : V) :
    holds (route t ∘ s) q ↔ holds s q := by
  induction q generalizing s with
  | eq a b =>
    simp only [holds,term]
    exact ⟨fun h => by simpa only [tables.1] using congrArg (route t) h,
      congrArg (route t)⟩
  | neg q i => exact not_congr (i s)
  | both q r i j => exact and_congr (i s) (j s)
  | someVal i q ih =>
    have e (x : V) : setAt (route t ∘ s) i (route t x) = route t ∘ setAt s i x := by
      funext j
      by_cases h : i = j <;> simp [setAt,h]
    constructor
    · rintro ⟨x,h⟩
      refine ⟨route t x,(ih _).mp ?_⟩
      rw [← e,tables.1]
      exact h
    · rintro ⟨x,h⟩
      refine ⟨route t x,?_⟩
      rw [e]
      exact (ih _).mpr h

-- Each pair is supplied as its two active members and their common result.
def triple (x y z : V) : Env := fun i => if i=0 then x else if i=1 then y else z
theorem rename (q : Query) (x y z t : V) :
    holds (triple (route t x) (route t y) (route t z)) q ↔ holds (triple x y z) q := by
  have e : triple (route t x) (route t y) (route t z) = route t ∘ triple x y z := by
    funext i
    by_cases a : i=0 <;> by_cases b : i=1 <;> simp [triple,a,b]
  rw [e]
  exact structural _ _ _

theorem samePairs (q : Query) :
    (holds (triple 1 2 3) q ↔ holds (triple 1 3 2) q) ∧
    (holds (triple 1 2 3) q ↔ holds (triple 2 3 1) q) ∧
    (holds (triple 1 2 3) q ↔ holds (triple 2 1 3) q) :=
  ⟨(rename q 1 2 3 1).symm,
   (rename q 1 2 3 2).symm.trans (rename q 3 2 1 1).symm,
   (rename q 1 2 3 3).symm⟩

-- An unordered encounter still cannot specify which of the two directions
-- of the exceptional path occurs.
theorem oneAnchor (q : Query) :
    holds (triple 2 1 3) q ↔ holds (triple 3 1 2) q :=
  (rename q 2 1 3 1).symm

#print axioms path
#print axioms preparation
#print axioms samePairs
#print axioms oneAnchor
end Privilege
