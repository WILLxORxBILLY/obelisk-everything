import Range

namespace Obelisk.RecProbe
open Obelisk.Grouping.CountFromContrast Obelisk.Frontier Obelisk.Continuation
open Obelisk.Grouping.Orbit (H)
open Recursive Recursive.Term Word

def ref (n : ℤ) : Bag := ![0,n,1,1]

theorem fixed (n k : ℤ) : turn k (ref n) = ref n := by
  apply ite_eq_right
  rintro ⟨x,⟨a,t⟩,nz,h⟩
  have p := (dark_iff (ref n) x).mp h
  simp [ref,dot_raw,flipPair,H,a,t] at p
  have s : x 2 = 0 := by omega
  rw [s] at p
  simp at p
  apply nz
  funext i
  fin_cases i <;> simp [a,t,s]; omega

theorem endpoint (k : ℤ) : next k S T = ref k := by
  apply (chart k).injective
  rw [plus_chart]
  change turn k (V 0) + turn k T = turn k (ref k)
  rw [turn_V,turn_T,fixed]
  funext i
  fin_cases i <;> simp [ref,V,T]

theorem match_ref (n k : ℤ) : dark (next k S T) (ref n) ↔ k = n := by
  rw [endpoint,dark_iff]
  simp [ref,dot_raw,flipPair,H]
  constructor <;> intro h <;> omega

noncomputable def fromJoin (u : Term Bag) (k : ℤ) := ask (atom (next k S T)) u
theorem allOn (k : ℤ) : fromJoin (atom S) k = true := by
  apply Bool.eq_true_of_not_eq_false
  change live (next k S T) S ≠ false
  rw [ne_eq,off,endpoint,dark_iff]
  simp [ref,S,V,dot_raw,flipPair,H]

def query (i : ℤ) := diff (atom (ref i)) (atom S)

theorem lookup (i k : ℤ) : fromJoin (query i) k = decide (k = i) := by
  have h : live (next k S T) (ref i) = false ↔ k = i :=
    (off _ _).trans (match_ref i k)
  change (live (next k S T) (ref i) ^^ fromJoin (atom S) k) = _
  rw [allOn]
  by_cases e : k = i
  · rw [h.mpr e,decide_eq_true e]; rfl
  · rw [Bool.eq_true_of_not_eq_false (mt h.mp e),decide_eq_false e]; rfl

theorem one_join (s : Finset ℤ) :
    ∃ u : Term Bag, ∀ k, fromJoin u k = decide (k ∈ s) := by
  induction s using Finset.induction_on with
  | empty =>
    refine ⟨atom 0, fun k => ?_⟩
    simp only [Finset.notMem_empty,decide_false]
    exact (off _ _).mpr (dark_law.zero _)
  | @insert n s ns ih =>
    obtain ⟨q,h⟩ := ih
    refine ⟨diff (query n) q, fun k => ?_⟩
    change (fromJoin (query n) k ^^ fromJoin q k) = _
    rw [lookup,h]
    by_cases e : k = n
    · simp [e,ns]
    · simp [e]

/-- All static probes at once still leave this true join unresolved. -/
theorem split :
    (∀ p : Term Bag, ask question p = (ask (atom S) p ^^ ask (atom T) p)) ∧
    fromJoin (query 0) 0 ≠ fromJoin (query 0) 2 := by
  exact ⟨fun _ => rfl,by rw [lookup,lookup]; decide⟩
end Obelisk.RecProbe
#print axioms Obelisk.RecProbe.endpoint
#print axioms Obelisk.RecProbe.one_join
#print axioms Obelisk.RecProbe.split
