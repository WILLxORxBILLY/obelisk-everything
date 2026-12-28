import Charge

/-! Exact access threshold for joint histograms on arbitrary multisets.
For a missing diagonal setting k, compare the eight ordered pairs agreeing
on k with the eight disagreeing on k. All other histograms agree. -/
set_option autoImplicit false
namespace SharedProbe.Charge
open ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable
abbrev Table := List (G × G)
def histogram (w : Table) (x y : G) (r s : Bool) : Nat :=
  (w.filter fun z => decide ((chiB x z.1,chiB y z.2) = (r,s))).length

def available (M : G → G → Prop) (a b : Table) :=
  ∀ x y, M x y → ∀ r s, histogram a x y r s = histogram b x y r s

def pairs (k : G) (different : Bool) : Table :=
  (allG.flatMap fun p => allG.map fun q => (p,q)).filter
    fun z => read z.1 z.2 k k == different

def matched (w : Table) := (w.filter fun z => decide (z.1 = z.2)).length

theorem counts (k : G) (ne : k ≠ zero) :
    (pairs k false).length = 8 ∧ (pairs k true).length = 8 ∧
      matched (pairs k false) = 4 ∧ matched (pairs k true) = 0 := by
  revert k
  decide +kernel

set_option maxRecDepth 8192 in
set_option maxHeartbeats 4000000 in
theorem one_missing (k x y : G) (ne : k ≠ zero) (other : x ≠ k ∨ y ≠ k)
    (r s : Bool) :
    histogram (pairs k false) x y r s = histogram (pairs k true) x y r s := by
  revert k x y r s
  decide +kernel

def mismatch (w : Table) (x : G) :=
  histogram w x x true false + histogram w x x false true

theorem sum_hit (w : Table) (x : G) :
    mismatch w x = (w.map fun z => hit z.1 z.2 x).sum := by
  induction w with
  | nil => rfl
  | cons z w ih =>
    rw [List.map_cons,List.sum_cons,← ih]
    unfold mismatch histogram hit read cross
    cases a : chiB x z.1 <;> cases b : chiB x z.2 <;>
      simp [List.filter,a,b] <;> omega

theorem total (w : Table) :
    mismatch w gX + mismatch w gZ + mismatch w gXZ + 2 * matched w = 2 * w.length := by
  simp only [sum_hit]
  induction w with
  | nil => rfl
  | cons z w ih =>
    simp only [List.map_cons,List.sum_cons,List.length_cons]
    have e := count z.1 z.2
    unfold tests at e
    unfold matched at ih ⊢
    rw [List.filter_cons]
    by_cases eq : z.1 = z.2
    · rw [ite_eq_left (show decide (z.1 = z.2) = true by simp [eq])] -- filter
      rw [List.length_cons]
      have h : (decide (z.1 ≠ z.2)).toNat = 0 := by simp [eq]
      rw [h] at e
      omega
    · rw [ite_eq_right (show ¬decide (z.1 = z.2) = true by simp [eq])] -- filter
      have h : (decide (z.1 ≠ z.2)).toNat = 1 := by simp [eq]
      rw [h] at e
      omega

/-- A menu determines how many matched profiles occurred, for every
pair of equal-size tables, iff it includes all three active diagonals. -/
theorem menu_iff (M : G → G → Prop) :
    (∀ a b : Table, a.length = b.length → available M a b → matched a = matched b) ↔
      ∀ k, k ≠ zero → M k k := by
  constructor
  · intro h k ne
    apply Classical.byContradiction
    intro off
    obtain ⟨u,v,m,n⟩ := counts k ne
    have same : available M (pairs k false) (pairs k true) := by
      intro x y e r s
      apply one_missing k x y ne _ r s
      by_cases hx : x = k
      · exact Or.inr (fun hy => off (by simpa only [hx,hy] using e))
      · exact Or.inl hx
    have impossible := h _ _ (u.trans v.symm) same
    rw [m,n] at impossible
    contradiction
  · intro h a b len e
    have eq (k : G) (ne : k ≠ zero) : mismatch a k = mismatch b k := by
      unfold mismatch
      rw [e _ _ (h k ne),e _ _ (h k ne)]
    have u := total a
    rw [eq gX (by decide),eq gZ (by decide),eq gXZ (by decide),len] at u
    have v := total b
    omega
end SharedProbe.Charge
#print axioms SharedProbe.Charge.counts
#print axioms SharedProbe.Charge.one_missing
#print axioms SharedProbe.Charge.total
#print axioms SharedProbe.Charge.menu_iff
