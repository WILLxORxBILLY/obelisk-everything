import OrientedPast
import Trap
open WhatIsCounted Past OrientedPast Projection Bridge Preservation

namespace OrientedChoice

-- A witness family testing whether stated observations determine policy.
-- Fixed finite tables are parameters of different functions. Each call
-- receives only the current named set, with no index or clock.
def table (h : List Act) : List Act → List Act → Option Act
  | [], _ => none
  | q::t, k =>
      if h ⊆ k ∧ k ⊆ h then some q else table (h ++ [q]) t k

variable {S : Nat → Prop} {ok : Act → Prop} {h t k l : List Act} {q : Act}

theorem reads (h t : List Act) (e : ∀ p, p ∈ k ↔ p ∈ l) :
    table h t k = table h t l := by
  induction t generalizing h with
  | nil => rfl
  | cons q t ih =>
    have eq : (h ⊆ k ∧ k ⊆ h) ↔ (h ⊆ l ∧ l ⊆ h) :=
      ⟨fun ⟨a,b⟩ => ⟨fun p x => (e p).mp (a x), fun p x => b ((e p).mpr x)⟩,
       fun ⟨a,b⟩ => ⟨fun p x => (e p).mpr (a x), fun p x => b ((e p).mp x)⟩⟩
    simp only [table,eq,ih]

theorem sound (r : Runs S ok h t) (e : table h t k = some q) : ready S ok k q := by
  induction t generalizing h with
  | nil => contradiction
  | cons a t ih =>
    obtain ⟨u,v⟩ := (runs_cons _ _ _).mp r
    rw [table] at e
    split at e
    · rename_i same
      cases e
      exact ready_mono (fun _ m => same.1 m) u
    · exact ih v e

-- Fresh steps strictly increase the named set. The table's current row
-- is therefore unambiguous along each such supplied script.
theorem follows (nodup : t.Nodup) (new : ∀ q ∈ t, q ∉ h) :
    Trap.Follows id (table h t) h t ∧ table h t (h ++ t) = none := by
  induction t generalizing h with
  | nil => exact ⟨fun a p b eq => by simp at eq,rfl⟩
  | cons q t ih =>
    obtain ⟨absent,d⟩ := List.nodup_cons.mp nodup
    have fresh := new q List.mem_cons_self
    have rest : ∀ p ∈ t, p ∉ h ++ [q] := by
      intro p m x
      rcases List.mem_append.mp x with u|u
      · exact new p (List.mem_cons_of_mem _ m) u
      · exact absent ((List.mem_singleton.mp u) ▸ m)
    obtain ⟨guide,stop⟩ := ih d rest
    have step (a : List Act) : table h (q::t) (h ++ q::a) =
        table (h ++ [q]) t ((h ++ [q]) ++ a) := by
      have no : ¬ (h ⊆ h ++ q::a ∧ h ++ q::a ⊆ h) := by
        intro sub
        exact fresh (sub.2 (List.mem_append.mpr (.inr List.mem_cons_self)))
      rw [table,ite_eq_right no,List.append_assoc,List.singleton_append]
    refine ⟨?_,(step t).trans stop⟩
    intro a p b eq
    cases a with
    | nil =>
      cases eq
      simp [table,id]
    | cons x a =>
      obtain ⟨rfl,e⟩ := List.cons.inj eq
      exact (step a).trans (guide a p b e)

theorem fresh_trail (p : Act) (t : List Bool) : (trail p t).Nodup := by
  induction t generalizing p with
  | nil => exact List.nodup_nil
  | cons i t ih =>
    refine List.nodup_cons.mpr ⟨?_,ih (child p i)⟩
    intro m
    exact Nat.lt_irrefl _ (lower (child p i) t m)

variable {p : Act} {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable (seed : Nat → P n)
local notation "pos" => positive D seed

include sym diag
theorem any_script (r : Allowed S pos (h ++ [p])) (first : p ∉ h) (w : List Bool) :
    let base := h ++ [p]
    let t := trail p w
    Runs S pos base t ∧
    ∃ f : List Act → Option Act,
      (∀ k l, Allowed S pos k → Allowed S pos l → SameFuture S pos k l → f k = f l) ∧
      (∀ k q, f k = some q → ready S pos k q) ∧
      Trap.Follows id f base t ∧ f (base ++ t) = none := by
  have legal := (paths D sym diag seed r (p:=p) (by simp) w).1
  have runs := (suffix_iff r _).mp legal
  refine ⟨runs,table (h ++ [p]) (trail p w),?_,fun _ _ e => sound runs e,?_⟩
  · intro k l a b e
    exact reads _ _ ((future D sym diag seed a b).mp e)
  · exact follows (fresh_trail p w) (fun _ m => outside r first w m)


variable {C : Type}

-- Even the decision "another call versus none" cannot change on a
-- constant observation. The label of the requested act is arbitrary.
omit sym diag in
theorem no_stop {name : Act → C} {f : List Act → Option C}
    (steps : Trap.Follows name f h t) (nonempty : t ≠ [])
    (same : f h = f (h ++ t)) : f (h ++ t) ≠ none := by
  cases t with
  | nil => contradiction
  | cons x t =>
    have initial : f h = some (name x) := by simpa using steps [] x t rfl
    rw [← same,initial]
    intro e; contradiction

theorem current (r : Allowed S pos h) (past : p ∈ h) (w : List Bool) :
    last p w ∈ h ++ trail p w ∧
    operator D seed p = operator D seed (last p w) := by
  induction w generalizing p h with
  | nil => exact ⟨by simpa [trail,last],rfl⟩
  | cons i w ih =>
    have legal := (advance D sym diag seed r past i).1
    obtain ⟨m,e⟩ := ih legal (p:=child p i) (by simp)
    exact ⟨by simpa [last,trail] using m,
      (phase_step D sym diag seed (Past.old_ready r past).2.2 i).trans e⟩

-- This observation includes all available profiles, their whole projected
-- continuation language and the current ordered two-turn operator.
def view (S : Nat → Prop) (h : List Act) (p : Act) :=
  (holds D seed S h, domain D seed S h, operator D seed p)

theorem fixed_view (r : Allowed S pos h) (past : p ∈ h) (w : List Bool) :
    view D seed S h p = view D seed S (h ++ trail p w) (last p w) := by
  obtain ⟨_,a,b⟩ := paths D sym diag seed r past w
  rw [view,view,a,b,(current D sym diag seed r past w).2]

theorem projected {name : Act → C} {f : List Act → Option C}
    (r : Allowed S pos h) (past : p ∈ h) (w : List Bool) (nonempty : w ≠ [])
    (steps : Trap.Follows name f h (trail p w))
    (readsView : ∀ t, view D seed S h p = view D seed S (h ++ trail p t) (last p t) →
      f h = f (h ++ trail p t)) :
    f (h ++ trail p w) ≠ none := by
  have active : trail p w ≠ [] := by cases w <;> simp_all [trail]
  exact no_stop steps active (readsView w (fixed_view D sym diag seed r past w))

-- Even adding the current ordered pair fails on any nonempty sequence
-- of the two-call return blocks, where the phase itself is restored.
theorem projected_phase {name : Act → C} {f : List Act → Option C}
    (r : Allowed S pos h) (past : p ∈ h) (w : List Bool) (nonempty : w ≠ [])
    (steps : Trap.Follows name f h (trail p (encode w)))
    (readsView : ∀ t, view D seed S h p = view D seed S (h ++ trail p t) (last p t) →
      label D seed p = label D seed (last p t) → f h = f (h ++ trail p t)) :
    f (h ++ trail p (encode w)) ≠ none := by
  have active : trail p (encode w) ≠ [] := by cases w <;> simp_all [trail,encode]
  exact no_stop steps active (readsView _ (fixed_view D sym diag seed r past _)
    (fixed_phase D sym diag seed r past w).symm)

end OrientedChoice
#print axioms OrientedChoice.reads
#print axioms OrientedChoice.sound
#print axioms OrientedChoice.follows
#print axioms OrientedChoice.fresh_trail
#print axioms OrientedChoice.any_script
#print axioms OrientedChoice.no_stop
#print axioms OrientedChoice.current
#print axioms OrientedChoice.fixed_view
#print axioms OrientedChoice.projected
#print axioms OrientedChoice.projected_phase
