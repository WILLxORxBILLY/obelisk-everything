import Joint

/- Sufficient and observable information after a complete reading.
   Joint is the unchanged December 21 continuation semantics. -/
namespace Blueprint.Pinned
open Blueprint.Dec21

variable {J W : Type} [DecidableEq J] [DecidableEq W]

def keepWord (t : Table (J × W)) (w : W) : Table (J × W) :=
  advance t (requireAt fun x => decide (x.2 = w))

def bins (t : Table (J × W)) (w : W) : Table J :=
  project (keepWord t w) Prod.fst

def restore (u : Table J) (w : W) : Table (J × W) :=
  project u (fun j => (j,w))

theorem collapse (t : Table (J × W)) (w : W) :
    Same (restore (bins t w) w) (keepWord t w) := by
  intro q
  unfold restore bins keepWord
  rw [score_project, score_project, score_advance, score_advance]
  apply congrArg (score t)
  funext k
  rcases k with ⟨j,x⟩
  by_cases h : x = w
  · subst x
    simp [kernel, requireAt, score]
  · simp [kernel, requireAt, score, h]

theorem resume (t : Table (J × W)) (w : W) (plan : List (Step (J × W))) :
    Same (run (restore (bins t w) w) plan) (run (keepWord t w) plan) :=
  substitute (collapse t w) plan

/-- Reuse at origin zero flips site i exactly when j > i.
    The unconditioned total is tail 0. Tail (i+1) is the measured
    count and mass of the single-site disagreement, with the old word known. -/
def tail (t : Table Nat) (k : Nat) : Total :=
  readout t fun j => decide (k ≤ j)

theorem split_tail (t : Table Nat) (i : Nat) :
    tail t i = (bin t i).add (tail t (i+1)) := by
  unfold tail bin readout
  induction t with
  | nil => rfl
  | cons p t ih =>
    rcases p with ⟨j,v⟩
    rw [score_cons, score_cons, score_cons, ih]
    by_cases e : j = i
    · subst j
      simp [select, Total.add_assoc, Nat.not_succ_le_self]
    · have h : i ≤ j ↔ i+1 ≤ j := by omega
      simp only [select, e, decide_false, Bool.false_eq_true, ↓reduceIte, Total.mul_zero,
        Total.zero_add, propext h]
      exact Total.add_swap _ _ _

theorem read_bin (t : Table Nat) (i : Nat) :
    bin t i = ⟨(tail t i).count - (tail t (i+1)).count,
               (tail t i).mass - (tail t (i+1)).mass⟩ := by
  rw [split_tail t i]
  simp [Total.add]

theorem visible_iff_bins (t u : Table Nat) :
    (∀ i, tail t i = tail u i) ↔ (∀ i, bin t i = bin u i) := by
  constructor
  · intro h i
    rw [read_bin t i, read_bin u i, h, h]
  · intro h i
    exact (same_iff_bins t u).mpr h _

def probe (t : Table Nat) (old : Bool) (i : Nat) : Total :=
  readout t fun j => decide ((old ^^ decide (i < j)) ≠ old)

theorem probe_eq (t : Table Nat) (old : Bool) (i : Nat) :
    probe t old i = tail t (i+1) := by
  unfold probe tail
  apply congrArg (readout t)
  funext j
  change decide ((old ^^ decide (i+1 ≤ j)) ≠ old) = decide (i+1 ≤ j)
  cases old <;> cases h : decide (i+1 ≤ j) <;> decide

theorem recover_from_sites (t u : Table Nat) (word : Nat → Bool)
    (total : tail t 0 = tail u 0)
    (sites : ∀ i, probe t (word i) i = probe u (word i) i) :
    Same t u := by
  apply (same_iff_bins t u).mpr
  apply (visible_iff_bins t u).mp
  intro i
  cases i with
  | zero => exact total
  | succ i => simpa only [probe_eq] using sites i

#print axioms probe_eq
#print axioms recover_from_sites
#print axioms collapse
#print axioms resume
#print axioms split_tail
#print axioms read_bin
#print axioms visible_iff_bins
end Blueprint.Pinned
