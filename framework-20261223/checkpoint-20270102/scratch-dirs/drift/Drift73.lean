/-! # Step 73: the run forgets its direction (framework session, Dec 26). Lean 4.15.0 core.
One pair, signed words, the run of `Motion.lean` (every positive ordered pair once per round, target keeps).
* `total_kept` (as in `Motion.lean`): the signed total of every meaning never changes.
* `run_grows`: from a start with two other items, the number of items grows by at least two each round:
  every item is other to one of the two start items, so it receives at least one trace.
So each signed share (signed total of a meaning, divided by the number of items) is at most
|start total| / (2n + 2) after n rounds: it goes to zero. The run tends to the uniform mixture of step 46,
whatever the start, even though the unsigned counts never settle (step 58). -/
namespace Drift73
abbrev W := Fin 8
def mean (p : W) : Nat := p.val / 2
def sgn (l : Bool) (u v : Nat) : Nat :=
  if l then (if u = 0 ∨ v = 0 then 0 else if u = v ∨ (u, v) = (2, 1) ∨ (u, v) = (3, 2) ∨ (u, v) = (1, 3) then 1 else 0)
  else (u / 2) * (v % 2)
def mul (l : Bool) (p q : W) : W :=
  ⟨(2 * ((p.val / 2) ^^^ (q.val / 2)) + (p.val % 2 + q.val % 2 + sgn l (p.val / 2) (q.val / 2)) % 2) % 8, Nat.mod_lt _ (by decide)⟩
def other (p q : W) : Bool := ((p.val / 4) * (q.val / 2 % 2) + (p.val / 2 % 2) * (q.val / 4)) % 2 == 1

/-- if p and q are other, every item that means something is other to one of them -/
theorem one_of_two : ∀ p q j : W, other p q = true → mean j ≠ 0 → other p j = true ∨ other q j = true := by decide
/-- the trace of two other items means something -/
theorem trace_nonzero : ∀ (l : Bool) (p q : W), other p q = true → mean (mul l p q) ≠ 0 := by decide

variable {N : Type}
def row (l : Bool) (i : N × W) : List (N × W) → List (N × W)
  | [] => []
  | j :: js => if other i.2 j.2 then (j.1, mul l i.2 j.2) :: row l i js else row l i js
def traces (l : Bool) : List (N × W) → List (N × W) → List (N × W)
  | [], _ => []
  | i :: is, L => row l i L ++ traces l is L
def run (l : Bool) (start : List (N × W)) : Nat → List (N × W)
  | 0 => start
  | n + 1 => start ++ traces l (run l start n) (run l start n)
def Nonzero (L : List (N × W)) : Prop := ∀ x ∈ L, mean x.2 ≠ 0

theorem row_nonzero (l : Bool) (i : N × W) : ∀ L, Nonzero (row l i L)
  | [] => by intro x hx; simp [row] at hx
  | j :: js => by
      intro x hx
      unfold row at hx
      split at hx
      · rcases List.mem_cons.1 hx with h | h
        · subst h; exact trace_nonzero l _ _ (by assumption)
        · exact row_nonzero l i js x h
      · exact row_nonzero l i js x hx
theorem traces_nonzero (l : Bool) (L : List (N × W)) : ∀ K, Nonzero (traces l K L)
  | [] => by intro x hx; simp [traces] at hx
  | i :: is => by
      intro x hx
      rcases List.mem_append.1 hx with h | h
      · exact row_nonzero l i L x h
      · exact traces_nonzero l L is x h
theorem run_nonzero (l : Bool) (start : List (N × W)) (hs : Nonzero start) : ∀ n, Nonzero (run l start n)
  | 0 => hs
  | n + 1 => by
      intro x hx
      rcases List.mem_append.1 hx with h | h
      · exact hs x h
      · exact traces_nonzero l _ _ x h

/-- two other actors between them leave at least one trace on every item that means something -/
theorem two_rows (l : Bool) (p q : N × W) (hpq : other p.2 q.2 = true) :
    ∀ L, Nonzero L → L.length ≤ (row l p L).length + (row l q L).length
  | [] => fun _ => by simp
  | j :: js => by
      intro hz
      have ih := two_rows l p q hpq js (fun x hx => hz x (List.mem_cons_of_mem _ hx))
      have hj := one_of_two p.2 q.2 j.2 hpq (hz j (List.mem_cons_self _ _))
      simp only [row, List.length_cons]
      rcases hj with h | h
      · by_cases h2 : other q.2 j.2 = true <;> simp [h, h2] <;> omega
      · by_cases h2 : other p.2 j.2 = true <;> simp [h, h2] <;> omega
theorem traces_length_ge (l : Bool) (p q : N × W) (rest L : List (N × W)) :
    (row l p L).length + (row l q L).length ≤ (traces l (p :: q :: rest) L).length := by
  simp only [traces, List.length_append]; omega

/-- **The run grows.** From a start whose first two items are other, the number of items after round
n + 1 is at least the start's size plus the number after round n. So it grows by at least two a round. -/
theorem run_grows (l : Bool) (p q : N × W) (rest : List (N × W)) (hpq : other p.2 q.2 = true)
    (hz : Nonzero (p :: q :: rest)) (n : Nat) :
    (run l (p :: q :: rest) n).length + (p :: q :: rest).length ≤ (run l (p :: q :: rest) (n + 1)).length := by
  have hn := run_nonzero l _ hz n
  have h1 := two_rows l p q hpq _ hn
  -- run n starts with the start, so p and q are its first two items
  have hstart : ∀ m, ∃ t, run l (p :: q :: rest) m = p :: q :: t := by
    intro m; cases m with
    | zero => exact ⟨rest, rfl⟩
    | succ m => exact ⟨rest ++ traces l (run l (p :: q :: rest) m) (run l (p :: q :: rest) m), rfl⟩
  obtain ⟨t, ht⟩ := hstart n
  have h2 := traces_length_ge l p q t (run l (p :: q :: rest) n)
  rw [← ht] at h2
  rw [show run l (p :: q :: rest) (n + 1) = (p :: q :: rest) ++ traces l (run l (p :: q :: rest) n) (run l (p :: q :: rest) n) from rfl,
    List.length_append]; omega
theorem run_length_linear (l : Bool) (p q : N × W) (rest : List (N × W)) (hpq : other p.2 q.2 = true)
    (hz : Nonzero (p :: q :: rest)) : ∀ n, 2 * n + 2 ≤ (run l (p :: q :: rest) n).length
  | 0 => by simp [run]
  | n + 1 => by
      have := run_grows l p q rest hpq hz n
      have := run_length_linear l p q rest hpq hz n
      simp only [List.length_cons] at *; omega
end Drift73
#print axioms Drift73.run_grows
#print axioms Drift73.run_length_linear
