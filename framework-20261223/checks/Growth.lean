/-! # The bare run grows by inclusion, as an evolving block universe does; and it has one future
Agent-written, Dec 26, 2026, for the Ellis comparison. Lean 4.15.0 core, no Mathlib.
Ellis and Drossel (arXiv:1911.04772, section 3.1): the evolving block universe is a family M(t) with a fixed past
boundary in which "a manifold M(t2, 0) at a later time t2 than the earlier time t1 < t2 contains the corresponding
manifold M(t1, 0) as a subset", and the direction of time is this inclusion order.
`run` has the shape of `Drift73.run`: start, then the traces of all ordered pairs present. `trace i j` is the item
left by `i` acting on `j`, or none if the pair is silent. It is any function, so this covers every sign rule and frame. -/
set_option autoImplicit false
namespace Growth
variable {I : Type} (trace : I → I → Option I)
def row (i : I) : List I → List I
  | [] => []
  | j :: js => match trace i j with
    | some k => k :: row i js
    | none => row i js
def traces : List I → List I → List I
  | [], _ => []
  | i :: is, L => row trace i L ++ traces is L
def run (start : List I) : Nat → List I
  | 0 => start
  | n + 1 => start ++ traces trace (run start n) (run start n)

theorem row_mono (i : I) {L M : List I} (h : L.Sublist M) : (row trace i L).Sublist (row trace i M) := by
  induction h with
  | slnil => exact List.Sublist.slnil
  | @cons L M a _ ih =>
      show (row trace i L).Sublist (match trace i a with | some k => k :: row trace i M | none => row trace i M)
      cases trace i a with
      | none => exact ih
      | some k => exact ih.cons k
  | @cons₂ L M a _ ih =>
      show (match trace i a with | some k => k :: row trace i L | none => row trace i L).Sublist
        (match trace i a with | some k => k :: row trace i M | none => row trace i M)
      cases trace i a with
      | none => exact ih
      | some k => exact ih.cons₂ k
theorem traces_mono {K K' L M : List I} (hk : K.Sublist K') (h : L.Sublist M) :
    (traces trace K L).Sublist (traces trace K' M) := by
  induction hk with
  | slnil => exact List.Sublist.slnil
  | cons a _ ih => exact ih.trans (List.sublist_append_right _ _)
  | cons₂ a _ ih => exact (row_mono trace a h).append ih
/-- **1. Each round contains the one before:** every item, with its repeats, is still there, in the same order. -/
theorem grows_by_inclusion (start : List I) : ∀ n, (run trace start n).Sublist (run trace start (n + 1))
  | 0 => List.sublist_append_left _ _
  | n + 1 => (List.Sublist.refl start).append
      (traces_mono trace (grows_by_inclusion start n) (grows_by_inclusion start n))
theorem earlier_in_later (start : List I) (m : Nat) : ∀ k, (run trace start m).Sublist (run trace start (m + k))
  | 0 => List.Sublist.refl _
  | k + 1 => (earlier_in_later start m k).trans (grows_by_inclusion trace start (m + k))
/-- **2. One future.** Any history that starts the same and obeys the rule is this run. Nothing is left open. -/
theorem one_future (start : List I) (h : Nat → List I) (h0 : h 0 = start)
    (hs : ∀ n, h (n + 1) = start ++ traces trace (h n) (h n)) : ∀ n, h n = run trace start n
  | 0 => h0
  | n + 1 => by rw [hs, one_future start h h0 hs n]; rfl
/-! ## 3. The chain's own run (step 73) is a case of this. The definitions below are copied from `checks/Drift73.lean`. -/
namespace Copy73
abbrev W := Fin 8
def sgn (l : Bool) (u v : Nat) : Nat :=
  if l then (if u = 0 ∨ v = 0 then 0 else if u = v ∨ (u, v) = (2, 1) ∨ (u, v) = (3, 2) ∨ (u, v) = (1, 3) then 1 else 0)
  else (u / 2) * (v % 2)
def mul (l : Bool) (p q : W) : W :=
  ⟨(2 * ((p.val / 2) ^^^ (q.val / 2)) + (p.val % 2 + q.val % 2 + sgn l (p.val / 2) (q.val / 2)) % 2) % 8, Nat.mod_lt _ (by decide)⟩
def other (p q : W) : Bool := ((p.val / 4) * (q.val / 2 % 2) + (p.val / 2 % 2) * (q.val / 4)) % 2 == 1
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
def tr (l : Bool) (i j : N × W) : Option (N × W) := if other i.2 j.2 then some (j.1, mul l i.2 j.2) else none
theorem row_eq (l : Bool) (i : N × W) : ∀ L, row l i L = Growth.row (tr l) i L
  | [] => rfl
  | j :: js => by
      unfold row Growth.row tr
      rw [row_eq l i js]
      cases other i.2 j.2 <;> rfl
theorem traces_eq (l : Bool) (L : List (N × W)) : ∀ K, traces l K L = Growth.traces (tr l) K L
  | [] => rfl
  | i :: is => by show row l i L ++ traces l is L = _; rw [row_eq, traces_eq l L is]; rfl
theorem run_eq (l : Bool) (start : List (N × W)) : ∀ n, run l start n = Growth.run (tr l) start n
  | 0 => rfl
  | n + 1 => by show start ++ traces l (run l start n) (run l start n) = _; rw [traces_eq, run_eq l start n]; rfl
/-- the step-73 run grows by inclusion, for both sign rules and every start -/
theorem step73_grows_by_inclusion (l : Bool) (start : List (N × W)) (m k : Nat) :
    (run l start m).Sublist (run l start (m + k)) := by
  rw [run_eq, run_eq]; exact Growth.earlier_in_later (tr l) start m k
end Copy73
end Growth
#print axioms Growth.grows_by_inclusion
#print axioms Growth.earlier_in_later
#print axioms Growth.one_future
#print axioms Growth.Copy73.step73_grows_by_inclusion
