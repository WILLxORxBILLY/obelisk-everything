/-
Back.lean -- everything is kept, but acts reach only so far back. Lean 4.15.0 core only. No `sorry`.
-/
import Tie
namespace Back
open Finite
/-- a run: one thing after another. Each is a start thing, or is made of two things, each of which is a start thing or one of the last k. -/
def Near (k : Nat) (s : Nat → Item) (n : Nat) (u : Item) : Prop := (∃ i, i < 2 ∧ u = .start i) ∨ ∃ i, i < n ∧ n ≤ i + k ∧ u = s i
def Run (k : Nat) (s : Nat → Item) : Prop := ∀ n, (∃ i, i < 2 ∧ s n = .start i) ∨ ∃ u v, Near k s n u ∧ Near k s n v ∧ s n = .made u v
def last (k : Nat) (s : Nat → Item) (n : Nat) : List Item := (List.range k).map (fun d => if d < n then s (n-1-d) else .start 0)
def hand (k : Nat) (s : Nat → Item) (n : Nat) : List Item := .start 0 :: .start 1 :: last k s n
theorem near_held {k : Nat} {s : Nat → Item} {n : Nat} {u : Item} (h : Near k s n u) : u ∈ hand k s n := by
  rcases h with ⟨i, hi, e⟩ | ⟨i, a, b, e⟩
  · rcases (by omega : i = 0 ∨ i = 1) with q | q <;> subst q <;> subst e <;> simp [hand]
  · refine List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (List.mem_map.mpr ⟨n-1-i, List.mem_range.mpr (by omega), ?_⟩))
    rw [if_pos (by omega), e]; congr 1; omega
theorem held (k : Nat) (s : Nat → Item) (r : Run k s) : ∀ n, Tie.Rounds (k+2) (hand k s n) := by
  have len : ∀ n, (hand k s n).length ≤ k+2 := by intro n; simp [hand, last]
  intro n; induction n with
  | zero =>
    refine .round _ .none (len 0) (fun x hx => .inr (.inl ?_))
    rcases List.mem_cons.mp hx with e | hx
    · exact ⟨0, by decide, e⟩
    · rcases List.mem_cons.mp hx with e | hx
      · exact ⟨1, by decide, e⟩
      · obtain ⟨d, _, e⟩ := List.mem_map.mp hx; rw [if_neg (by omega)] at e; exact ⟨0, by decide, e.symm⟩
  | succ n ih =>
    refine .round _ ih (len _) (fun x hx => ?_)
    rcases List.mem_cons.mp hx with e | hx
    · exact .inr (.inl ⟨0, by decide, e⟩)
    · rcases List.mem_cons.mp hx with e | hx
      · exact .inr (.inl ⟨1, by decide, e⟩)
      · obtain ⟨d, hd, e⟩ := List.mem_map.mp hx
        have hd := List.mem_range.mp hd
        by_cases c : d < n+1
        · rw [if_pos c] at e
          by_cases z : d = 0
          · subst z; have e : s n = x := e
            rcases r n with ⟨i, hi, q⟩ | ⟨u, v, hu, hv, q⟩
            · exact .inr (.inl ⟨i, hi, by rw [← e, q]⟩)
            · exact .inr (.inr ⟨u, v, near_held hu, near_held hv, by rw [← e, q]⟩)
          · refine .inl (near_held (.inr ⟨n - d, by omega, by omega, ?_⟩)); rw [← e]; congr 1 <;> omega
        · rw [if_neg c] at e; exact .inr (.inl ⟨0, by decide, e.symm⟩)
/-- **If no act reaches further back than the last k things, something the law allows is never made,** by any such run, whatever steers it. One thing serves for all runs. -/
theorem must_reach_back (k : Nat) : ∃ x : Item, Allowed Tie.mean2 Tie.B2 x ∧ ∀ s, Run k s → ∀ n, s n ≠ x := by
  obtain ⟨x, a, h⟩ := Tie.every_finite_hand_misses_at_once (k+3)
  refine ⟨x, a, fun s r n e => ?_⟩
  have r' : Run (k+1) s := fun n => (r n).imp id (fun ⟨u, v, hu, hv, q⟩ => ⟨u, v, hu.imp id (fun ⟨i, a, b, c⟩ => ⟨i, a, by omega, c⟩), hv.imp id (fun ⟨i, a, b, c⟩ => ⟨i, a, by omega, c⟩), q⟩)
  exact h _ (held (k+1) s r' (n+1)) (near_held (.inr ⟨n, by omega, by omega, e.symm⟩))
/-- **So a run that leaves nothing out has, for every k, an act that reaches further back than k.** -/
theorem no_bound (s : Nat → Item) (all : ∀ x, Allowed Tie.mean2 Tie.B2 x → ∃ n, s n = x) (k : Nat) :
    ∃ n, (∀ i, i < 2 → s n ≠ .start i) ∧ ∀ u v, s n = .made u v → ¬ (Near k s n u ∧ Near k s n v) := by
  apply Classical.byContradiction; intro c
  obtain ⟨x, a, h⟩ := must_reach_back k; obtain ⟨n, e⟩ := all x a
  refine h s (fun n => Classical.byContradiction (fun q => c ⟨n, fun i hi e => q (.inl ⟨i, hi, e⟩), fun u v e ⟨hu, hv⟩ => q (.inr ⟨u, v, hu, hv, e⟩)⟩)) n e
#print axioms must_reach_back
#print axioms no_bound
end Back
