import Atomic

namespace Obelisk.RecProbe
open Obelisk.Grouping.CountFromContrast Obelisk.Frontier Obelisk.Continuation
open Recursive Recursive.Term Word

noncomputable def observation (x y : Term Word) (k : ℤ) :=
  pair (fun u v => live (eval k u) (eval k v)) x y

def AlmostConstant (f : ℤ → Bool) :=
  ∃ (b : Bool) (s : Finset ℤ), ∀ k, k ∉ s → f k = b

theorem combine {f g : ℤ → Bool} (p : AlmostConstant f) (q : AlmostConstant g) :
    AlmostConstant (fun k => f k ^^ g k) := by
  obtain ⟨a,s,h⟩ := p
  obtain ⟨b,t,j⟩ := q
  refine ⟨a ^^ b,s ∪ t,fun k e => ?_⟩
  simp only [Finset.mem_union,not_or] at e
  change (f k ^^ g k) = _
  rw [h k e.1,j k e.2]

theorem base_range (x y : Word) : AlmostConstant (observation (atom x) (atom y)) := by
  have h (k : ℤ) : observation (atom x) (atom y) k = false ↔ test x y k := off _ _
  rcases pointwise x y with all|none|⟨n,e⟩
  · exact ⟨false,∅,fun k _ => (h k).mpr (all k)⟩
  · exact ⟨true,∅,fun k _ => Bool.eq_true_of_not_eq_false (mt (h k).mp (none k))⟩
  · refine ⟨true,{n}, fun k a => Bool.eq_true_of_not_eq_false ?_⟩
    rw [h,e]
    simpa using a

theorem upper (x y : Term Word) : AlmostConstant (observation x y) := by
  induction x with
  | diff p q ih jh => exact combine ih jh
  | atom a =>
    induction y with
    | atom b => exact base_range a b
    | diff p q ih jh => exact combine ih jh

def pivot := atom (point A)
def onBit := atom (point B)
def single (n : ℤ) := diff (atom (trial n)) onBit

theorem always (k : ℤ) : observation pivot onBit k = true := by
  change live A B = true
  decide

theorem exact_hit (n k : ℤ) : observation pivot (single n) k = decide (k = n) := by
  have h : observation pivot (atom (trial n)) k = false ↔ k = n :=
    (off _ _).trans (calibrate n k)
  change (observation pivot (atom (trial n)) k ^^ observation pivot onBit k) = _
  rw [always]
  by_cases e : k = n
  · rw [h.mpr e,decide_eq_true e]; rfl
  · rw [Bool.eq_true_of_not_eq_false (mt h.mp e),decide_eq_false e]; rfl

theorem finite_menu (s : Finset ℤ) :
    ∃ q, ∀ k, observation pivot q k = decide (k ∈ s) := by
  induction s using Finset.induction_on with
  | empty =>
    refine ⟨pivot, fun k => ?_⟩
    simp only [Finset.notMem_empty,decide_false]
    change live A A = false
    decide
  | @insert n s ns ih =>
    obtain ⟨q,h⟩ := ih
    refine ⟨diff (single n) q, fun k => ?_⟩
    change (observation pivot (single n) k ^^ observation pivot q k) = _
    rw [exact_hit,h]
    by_cases e : k = n
    · simp [e,ns]
    · simp [e]

theorem exact_range (f : ℤ → Bool) :
    (∃ x y, observation x y = f) ↔ AlmostConstant f := by
  constructor
  · rintro ⟨x,y,rfl⟩
    exact upper x y
  rintro ⟨b,s,h⟩
  obtain ⟨q,p⟩ := finite_menu (s.filter fun k => f k ≠ b)
  let flag := if b then onBit else pivot
  have r (k : ℤ) : observation pivot flag k = b := by
    cases b
    · change live A A = false; decide
    · exact always k
  refine ⟨pivot,diff q flag,?_⟩
  funext k
  change (observation pivot q k ^^ observation pivot flag k) = _
  rw [p,r]
  by_cases e : k ∈ s
  · simp only [Finset.mem_filter,e,true_and]
    cases f k <;> cases b <;> decide
  · simp [e,h k e]

end Obelisk.RecProbe
#print axioms Obelisk.RecProbe.exact_range
#print axioms Obelisk.RecProbe.finite_menu
