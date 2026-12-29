import Bridge
open WhatIsCounted Past Bridge Preservation

namespace Sync
variable {S : Nat → Prop} {ok : Act → Prop} {h k w : List Act}

-- Read w in its given order, keeping only the first occurrence of each
-- act missing from h. This constructs a proof witness, with no tie-break rule.
def missing (h w : List Act) : List Act :=
  match w with
  | [] => []
  | p :: t => if p ∈ h then missing h t else p :: missing (h ++ [p]) t

theorem mem_missing (p : Act) :
    p ∈ missing h w ↔ p ∈ w ∧ p ∉ h := by
  induction w generalizing h with
  | nil => simp [missing]
  | cons x t ih =>
    by_cases e : x ∈ h
    · rw [missing, ite_eq_left e, ih, List.mem_cons]
      by_cases u : p = x
      · subst p; simp [e]
      · simp [u]
    · rw [missing, ite_eq_right e, List.mem_cons, ih, List.mem_cons, List.mem_append,
        List.mem_singleton]
      by_cases u : p = x
      · subst p; simp [e]
      · simp [u]

theorem distinct (h w : List Act) : (missing h w).Nodup := by
  induction w generalizing h with
  | nil => exact List.nodup_nil
  | cons p t ih =>
    rw [missing]
    split
    · exact ih h
    · rw [List.nodup_cons, mem_missing]
      exact ⟨by simp, ih _⟩

theorem omit_old (r : Runs S ok h w) : Runs S ok h (missing h w) := by
  induction w generalizing h with
  | nil => exact nilRuns h
  | cons p t ih =>
    obtain ⟨f,g⟩ := (runs_cons _ _ _).mp r
    rw [missing]
    split
    next e =>
      apply ih
      exact runs_mono (fun x a => by
        rcases List.mem_append.mp a with xh|xp
        · exact xh
        · rw [List.mem_singleton.mp xp]; exact e) g
    next => exact (runs_cons _ _ _).mpr ⟨f,ih g⟩

theorem old_word (r : Allowed S ok h) (e : w ⊆ h) : Runs S ok h w := by
  intro a p b eq
  apply ready_mono (fun _ m => List.mem_append.mpr (.inl m))
    (old_ready r (show p ∈ h from e (by rw [eq]; simp)))

theorem add_missing (s : Allowed S ok k) (h : List Act) :
    Runs S ok h (missing h k) := by
  exact omit_old (runs_mono (fun _ e => by simp at e) s)

-- This word lists each member of the symmetric difference exactly once.
def delta (h k : List Act) := missing k h ++ missing h k

theorem mem_delta (p : Act) :
    p ∈ delta h k ↔ (p ∈ h ∧ p ∉ k) ∨ (p ∈ k ∧ p ∉ h) := by
  rw [delta,List.mem_append,mem_missing,mem_missing]

theorem unique_delta (h k : List Act) : (delta h k).Nodup := by
  rw [delta,List.nodup_append]
  refine ⟨distinct _ _,distinct _ _,?_⟩
  intro a ea b eb e
  subst b
  exact ((mem_missing _).mp ea).2 ((mem_missing _).mp eb).1

theorem both_run (r : Allowed S ok h) (s : Allowed S ok k) :
    Runs S ok h (delta h k) ∧ Runs S ok k (delta h k) := by
  have l : Runs S ok h (missing k h) := old_word r (fun _ e => ((mem_missing _).mp e).1)
  have m : Runs S ok k (missing h k) := old_word s (fun _ e => ((mem_missing _).mp e).1)
  rw [delta,runs_append,runs_append]
  exact ⟨⟨l,runs_mono (fun _ e => List.mem_append.mpr (.inl e)) (add_missing s h)⟩,
         ⟨add_missing r k,runs_mono (fun _ e => List.mem_append.mpr (.inl e)) m⟩⟩

-- Returns makes the retained act set exactly the permission-aware F22 class.
-- The positive-pair formulation supplies this via Bridge.available.
theorem sync_iff (ret : Returns ok) (r : Allowed S ok h) (s : Allowed S ok k)
    (x : Runs S ok h w) (y : Runs S ok k w) :
    SameFuture S ok (h ++ w) (k ++ w) ↔ delta h k ⊆ w := by
  rw [same_iff ret ((suffix_iff r w).mpr x) ((suffix_iff s w).mpr y)]
  simp only [List.mem_append]
  constructor
  · intro e p m
    rcases (mem_delta _).mp m with ⟨a,b⟩|⟨a,b⟩
    · exact ((e p).mp (.inl a)).resolve_left b
    · exact ((e p).mpr (.inl a)).resolve_left b
  · intro cover p
    constructor
    · rintro (a|a)
      · by_cases b : p ∈ k
        · exact .inl b
        · exact .inr (cover ((mem_delta _).mpr (.inl ⟨a,b⟩)))
      · exact .inr a
    · rintro (a|a)
      · by_cases b : p ∈ h
        · exact .inl b
        · exact .inr (cover ((mem_delta _).mpr (.inr ⟨a,b⟩)))
      · exact .inr a

def Joins (S : Nat → Prop) (ok : Act → Prop) (h k w : List Act) :=
  Runs S ok h w ∧ Runs S ok k w ∧ SameFuture S ok (h ++ w) (k ++ w)

theorem shortest (ret : Returns ok) (r : Allowed S ok h) (s : Allowed S ok k) :
    Joins S ok h k (delta h k) ∧
    ∀ w, Joins S ok h k w → (delta h k).length ≤ w.length := by
  obtain ⟨x,y⟩ := both_run r s
  refine ⟨⟨x,y,(sync_iff ret r s x y).mpr (List.Subset.refl _)⟩,?_⟩
  rintro w ⟨u,v,e⟩
  exact (unique_delta h k).length_le_of_subset ((sync_iff ret r s u v).mp e)

theorem reach_iff (ret : Returns ok) (r : Allowed S ok h) (s : Allowed S ok k) :
    (∃ t, Runs S ok h t ∧ SameFuture S ok (h ++ t) k) ↔ h ⊆ k := by
  constructor
  · rintro ⟨t,x,e⟩ p m
    exact ((same_iff ret ((suffix_iff r t).mpr x) s).mp e p).mp (List.mem_append.mpr (.inl m))
  · intro incl
    have x := add_missing s h
    refine ⟨_, x, (same_iff ret ((suffix_iff r _).mpr x) s).mpr ?_⟩
    intro p
    rw [List.mem_append,mem_missing]
    refine ⟨fun e => e.elim (fun m => incl m) And.left, fun m => ?_⟩
    by_cases a : p ∈ h
    · exact .inl a
    · exact .inr ⟨m,a⟩

-- Conditional F15: if a past question must still be recoverable from the
-- final class after *every* common legal word, even when the word is known,
-- its answers have to agree on all allowed histories.
theorem stable_iff_constant (ret : Returns ok) {Y : Type} (q : List Act → Y) :
    (∀ h k w, Allowed S ok h → Allowed S ok k → Joins S ok h k w → q h = q k) ↔
    (∀ h k, Allowed S ok h → Allowed S ok k → q h = q k) := by
  constructor
  · exact fun e h k r s => e h k _ r s (shortest ret r s).1
  · exact fun e h k _ r s _ => e h k r s

-- After the first occurrence of p, the unique one-letter common eraser is p.
theorem first_iff (ret : Returns ok) (r : Allowed S ok h) {p : Act}
    (s : Allowed S ok (h ++ [p])) (fresh : p ∉ h) (q : Act) :
    Joins S ok h (h ++ [p]) [q] ↔ q = p := by
  have d : ∀ x, x ∈ delta h (h ++ [p]) ↔ x = p := by
    intro x
    rw [mem_delta,List.mem_append,List.mem_singleton]
    by_cases m : x = p
    · subst x; simp [fresh]
    · simp [m]
  constructor
  · rintro ⟨u,v,e⟩
    exact (List.mem_singleton.mp ((sync_iff ret r s u v).mp e ((d p).mpr rfl))).symm
  · rintro rfl
    have u := (suffix_iff r _).mp s
    have v : Runs S ok (h ++ [q]) [q] := runs_mono (fun _ e => List.mem_append.mpr (.inl e)) u
    exact ⟨u,v,(sync_iff ret r s u v).mpr (fun x m => List.mem_singleton.mpr ((d x).mp m))⟩

variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable (seed : Nat → P n)
include sym diag in
theorem positive_result (r : Allowed S (positive D seed) h)
    (s : Allowed S (positive D seed) k) :
    Joins S (positive D seed) h k (delta h k) ∧
      ∀ w, Joins S (positive D seed) h k w → (delta h k).length ≤ w.length :=
  shortest (available D sym diag seed) r s
end Sync

#print axioms Sync.mem_missing
#print axioms Sync.distinct
#print axioms Sync.omit_old
#print axioms Sync.old_word
#print axioms Sync.add_missing
#print axioms Sync.mem_delta
#print axioms Sync.unique_delta
#print axioms Sync.both_run
#print axioms Sync.sync_iff
#print axioms Sync.shortest
#print axioms Sync.reach_iff
#print axioms Sync.stable_iff_constant
#print axioms Sync.first_iff
#print axioms Sync.positive_result
