import Std
namespace Frontier
set_option autoImplicit false

-- Finite list of fibre sizes, including zeros. A role question can split each
-- row arbitrarily. A polar question routes the whole row to a single child.
def heavy (r n : Nat) : Nat := if 2*n > 2^r then 1 else 0

def load (r : Nat) (x : List Nat) : Nat := (x.map (heavy r)).sum

inductive Split (polar : Bool) : List Nat → List Nat → List Nat → Prop
  | empty : Split polar [] [] []
  | row {a b l r s} : (polar = true → a = 0 ∨ b = 0) →
      Split polar l r s → Split polar (a::l) (b::r) ((a+b)::s)

-- Superset of all actual strategies costing at most r on each branch.
inductive Possible : Nat → List Nat → Prop
  | leaf {r x} : x.sum ≤ 1 → Possible r x
  | role {r l h x} : Split false l h x →
      Possible r l → Possible r h → Possible (r+1) x
  | polar {r l h x} : Split true l h x →
      Possible r l → Possible (r+1) h → Possible (r+1) x

theorem sumBound {n : Nat} {x : List Nat} (h : n ∈ x) : n ≤ x.sum := by
  induction x with
  | nil => simp at h
  | cons a xs ih =>
    simp only [List.mem_cons] at h
    simp only [List.sum_cons]
    rcases h with rfl|h
    · omega
    · have := ih h
      omega

theorem total {r x} (p : Possible r x) : ∀ n ∈ x, n ≤ 2^r := by
  induction p with
  | @leaf r x h =>
    intro n hn
    have k := sumBound hn
    have f : 0 < 2^r := by exact Nat.two_pow_pos _
    omega
  | @role r l h x s pl ph al ah =>
    clear pl ph
    induction s with
    | empty => simp
    | @row a b l h x _ _ ih =>
      intro n hn
      simp only [List.mem_cons] at hn
      rcases hn with rfl|mem
      · have u := al a (by simp)
        have v := ah b (by simp)
        rw [Nat.pow_succ];omega
      · exact ih (fun m k => al m (by simp [k])) (fun m k => ah m (by simp [k])) n mem
  | @polar r l h x s pl ph al ah =>
    clear pl ph
    induction s with
    | empty => simp
    | @row a b l h x dis _ ih =>
      intro n hn
      simp only [List.mem_cons] at hn
      rcases hn with rfl|mem
      · have u := al a (by simp)
        have v := ah b (by simp)
        rw [Nat.pow_succ] at v ⊢
        rcases dis rfl with u|v <;> omega
      · exact ih (fun m k => al m (by simp [k])) (fun m k => ah m (by simp [k])) n mem

theorem leafBound (r : Nat) (x : List Nat) : load r x ≤ x.sum := by
  induction x with
  | nil => simp [load]
  | cons a x ih =>
    simp only [load, List.map_cons, List.sum_cons] at *
    have h : heavy r a ≤ a := by
      have pos : 0 < 2^r := Nat.two_pow_pos _
      unfold heavy; split <;> omega
    omega

theorem roleStep (r : Nat) {l h x} (s : Split false l h x) :
    load (r+1) x ≤ load r l + load r h := by
  induction s with
  | empty => simp [load]
  | @row a b l h x _ _ ih =>
    have k : heavy (r+1) (a+b) ≤ heavy r a + heavy r b := by
      unfold heavy; rw [Nat.pow_succ];split <;> split <;> split <;> omega
    simp only [load, List.map_cons, List.sum_cons] at *
    omega

theorem polarStep (r : Nat) {l h x} (s : Split true l h x) (k : ∀ n ∈ l, n ≤ 2^r) :
    load (r+1) x ≤ load (r+1) h := by
  induction s with
  | empty => simp [load]
  | @row a b l h x dis _ ih =>
    have c := k a (by simp)
    have t := ih (fun m p => k m (by simp [p]))
    have m : heavy (r+1) (a+b) ≤ heavy (r+1) b := by
      rcases dis rfl with d|d
      · simp [d]
      · unfold heavy;rw [Nat.pow_succ];split <;> split <;> omega
    simp only [load, List.map_cons, List.sum_cons] at *
    omega

theorem capacity {r x} (p : Possible r x) : load r x ≤ 2^r := by
  induction p with
  | @leaf r x h =>
    have := leafBound r x
    have pos : 0 < 2^r := Nat.two_pow_pos _
    omega
  | @role r l h x s _ _ il ih =>
    have := roleStep r s
    rw [Nat.pow_succ]
    omega
  | @polar r l h x s pl _ _ ih =>
    exact Nat.le_trans (polarStep r s (total pl)) ih

theorem remaining (j : Nat) (n : 32 < j) : ¬ Possible 5 (List.replicate j 20) := by
  intro h
  have u := capacity h
  simp [load,heavy] at u
  omega

#print axioms total
#print axioms capacity
#print axioms remaining
end Frontier
