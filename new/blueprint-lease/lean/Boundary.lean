import Capture
namespace Blueprint20
set_option autoImplicit false
variable {ι : Type} [DecidableEq ι]

/-- The root readout has already been compared with the commissioned request.
    A miss, decoy or wrong destination supplies none. No END is in this list. -/
def consume : Option (List ι) → Option ι → Option (List ι)
  | some due, some i => if i ∈ due then some (due.erase i) else none
  | _, _ => none

def monitor (s : Option (List ι)) (ticks : List (Option ι)) := ticks.foldl consume s

theorem dead (xs : List (Option ι)) : monitor none xs = none := by
  induction xs with
  | nil => rfl
  | cons _ _ ih => exact ih

theorem sticky (s : Option (List ι)) (xs ys : List (Option ι))
    (bad : monitor s xs = none) : monitor s (xs ++ ys) = none := by
  unfold monitor at *
  rw [List.foldl_append,bad]
  exact dead ys

/-- Exact width follows at authenticated END. No bound on the arriving stream. -/
theorem terminal (due : List ι) (xs : List (Option ι)) :
    monitor (some due) xs = some [] ↔ xs.Perm (due.map some) := by
  induction xs generalizing due with
  | nil =>
    change some due = some [] ↔ List.Perm [] _
    cases due <;> simp
  | cons a tail ih =>
    change monitor (consume (some due) a) tail = some [] ↔ _
    cases a with
    | none =>
      change monitor (none : Option (List ι)) tail = some [] ↔ _
      rw [dead]
      constructor
      · intro h; contradiction
      · intro h
        have m := h.mem_iff.mp (List.mem_cons_self)
        simp at m
    | some i =>
      by_cases u : i ∈ due
      · rw [consume,ite_eq_left u,ih]
        have p := (List.perm_cons_erase u).map some
        rw [List.map_cons] at p
        constructor
        · intro h; exact (h.cons _).trans p.symm
        · intro h; exact (h.trans p).cons_inv
      · rw [consume,ite_eq_right u,dead]
        constructor
        · intro h; contradiction
        · intro h
          have m := h.mem_iff.mp (List.mem_cons_self)
          simp [u] at m

theorem noAssumedWidth (due : List ι) (xs : List (Option ι)) (required : due.Nodup)
    (ok : monitor (some due) xs = some []) :
    xs.length = due.length ∧ xs.Nodup ∧ none ∉ xs := by
  have h := (terminal due xs).mp ok
  have n : (due.map some).Nodup := List.Pairwise.map _ (by
    intro a b x y; exact x (Option.some.inj y)) required
  exact ⟨by simpa using h.length_eq,h.symm.nodup n,by simp [h.mem_iff]⟩

/-- Different unfinished subsets or permanent failure have different accepted
    suffix languages. Any memory implementing all completions separates them. -/
theorem completionLaw {σ : Type} (code : Option (List ι) → σ)
    (endOK : σ → List (Option ι) → Prop)
    (exactCode : ∀ s xs, endOK (code s) xs ↔ monitor s xs = some [])
    (a b : List ι) :
    code (some a) ≠ code none ∧ (code (some a) = code (some b) → a.Perm b) := by
  have p : endOK (code (some a)) (a.map some) :=
    (exactCode _ _).mpr ((terminal _ _).mpr (.refl _))
  constructor
  · intro h; rw [h] at p
    have t := (exactCode _ _).mp p
    rw [dead] at t
    contradiction
  · intro h; rw [h] at p
    have t := (terminal _ _).mp ((exactCode _ _).mp p)
    simpa using (t.filterMap id)

section
omit [DecidableEq ι]
variable {α β : Type}

theorem reorder (g : α → β → Bool) (x y z : β) (words : ι → α)
    (xs ys : List ι) (h : xs.Perm ys) :
    triple g x y z (xs.map words) = triple g x y z (ys.map words) := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp only [List.map_cons,triple,ih]
  | swap p q vs =>
    simp only [List.map_cons,triple]
    rw [← Bool.xor_assoc,Bool.xor_comm _ (g (words p) x && _ && _),Bool.xor_assoc]
  | trans _ _ a b => exact a.trans b
end

/-- Once END has been accepted, exclusively using the operands from a stable
    attached bank yields the declared scalar regardless of arrival order. -/
theorem endReply {r : Nat} {B : Pairing r} {α β : Type}
    (h : Form B) (due : List ι) (xs : List (Option ι)) (words : Option ι → α)
    (ok : monitor (some due) xs = some [])
    (g : α → β → Bool) (embed : α → W r) (D R : β → W r) (x y z : β)
    (calibrated : ∀ v a, B (embed v) (D a) = g v a)
    (orthogonal : ∀ v a, B (embed v) (R a) = false) :
    B (D z ^^^ R z)
      (product B (D x ^^^ R x) (D y ^^^ R y) ((xs.map words).map embed)) =
    triple g x y z ((due.map some).map words) := by
  rw [scalarCompiler h g embed D R x y z calibrated orthogonal]
  exact reorder g x y z words xs _ ((terminal _ _).mp ok)

#print axioms sticky
#print axioms terminal
#print axioms noAssumedWidth
#print axioms completionLaw
#print axioms reorder
#print axioms endReply
end Blueprint20
