import Init

/-!
# Reusing a joint record

This file gives a new finite-list semantics. Each occurrence in a menu is a
distinct alternative, even if labels or effects coincide. A path contributes
one witness and the product of its supplied natural weights. A zero weight
therefore affects mass only. There is no implicit normalization or selection.

The crucial restriction is the type of a step. The complete menu, including
all future weights and tests, can depend on the current key but cannot inspect
a discarded history. If a later operation reuses a choice, its relevant
information must persist in the key. The last section instantiates this law
with a finite mode and fixed-width XOR register. No small bound on the number
of modes or reachable words is assumed.
-/

namespace Blueprint.Dec21

structure Total where
  count : Nat
  mass : Nat
  deriving DecidableEq, Repr

namespace Total
def zero : Total := ⟨0, 0⟩
def unit : Total := ⟨1, 1⟩
def add (a b : Total) : Total := ⟨a.count + b.count, a.mass + b.mass⟩
def mul (a b : Total) : Total := ⟨a.count * b.count, a.mass * b.mass⟩

@[simp] theorem add_zero (a : Total) : a.add zero = a := rfl
@[simp] theorem zero_add (a : Total) : zero.add a = a := by simp [add, zero]
@[simp] theorem mul_zero (a : Total) : a.mul zero = zero := rfl
@[simp] theorem mul_unit (a : Total) : a.mul unit = a := by simp [mul, unit]
@[simp] theorem unit_mul (a : Total) : unit.mul a = a := by simp [mul, unit]

theorem add_assoc (a b c : Total) : (a.add b).add c = a.add (b.add c) := by
  simp [add, Nat.add_assoc]
theorem add_swap (a b c : Total) : a.add (b.add c) = b.add (a.add c) := by
  simp [add, Nat.add_left_comm]
theorem add_mul (a b c : Total) : (a.add b).mul c = (a.mul c).add (b.mul c) := by
  simp [mul, add, Nat.add_mul]
theorem mul_add (a b c : Total) : a.mul (b.add c) = (a.mul b).add (a.mul c) := by
  simp [mul, add, Nat.mul_add]
theorem mul_assoc (a b c : Total) : (a.mul b).mul c = a.mul (b.mul c) := by
  simp [mul, Nat.mul_assoc]
end Total

variable {K J : Type}

abbrev Table (K : Type) := List (K × Total)

/-- Each coordinate is a sum against a supplied continuation value. -/
def score (t : Table K) (q : K → Total) : Total :=
  t.foldr (fun r z => (r.2.mul (q r.1)).add z) Total.zero

theorem score_cons (k : K) (a : Total) (t : Table K) (q : K → Total) :
    score ((k, a) :: t) q = (a.mul (q k)).add (score t q) := rfl

theorem score_append (t u : Table K) (q : K → Total) :
    score (t ++ u) q = (score t q).add (score u q) := by
  induction t with
  | nil => exact (Total.zero_add _).symm
  | cons r t ih =>
    rcases r with ⟨k, a⟩
    rw [List.cons_append, score_cons, ih, score_cons, Total.add_assoc]

def Same (t u : Table K) : Prop := ∀ q, score t q = score u q

def select (c : K → Bool) (k : K) : Total := if c k then Total.unit else Total.zero
def readout (t : Table K) (c : K → Bool) : Total := score t (select c)

section Merge
variable [DecidableEq K]

/-- Add both columns at the same key. Order in the resulting list is immaterial. -/
def deposit (k : K) (a : Total) : Table K → Table K
  | [] => [(k, a)]
  | (j, b) :: t =>
    if k = j then (j, a.add b) :: t else (j, b) :: deposit k a t

def merge (t : Table K) : Table K :=
  t.foldr (fun r u => deposit r.1 r.2 u) []

theorem score_deposit (k : K) (a : Total) (t : Table K) (q : K → Total) :
    score (deposit k a t) q = (a.mul (q k)).add (score t q) := by
  induction t with
  | nil => rfl
  | cons r t ih =>
    rcases r with ⟨j, b⟩
    by_cases h : k = j
    · subst j
      rw [deposit, ite_eq_left rfl, score_cons, score_cons, Total.add_mul, Total.add_assoc]
    · rw [deposit, ite_eq_right h, score_cons, ih, score_cons, Total.add_swap]

theorem score_merge (t : Table K) : Same (merge t) t := by
  intro q
  induction t with
  | nil => rfl
  | cons r t ih =>
    rcases r with ⟨k, a⟩
    change score (deposit k a (merge t)) q = _
    rw [score_deposit, ih, score_cons]

theorem key_deposit (x k : K) (a : Total) (t : Table K) :
    x ∈ (deposit k a t).map Prod.fst ↔ x = k ∨ x ∈ t.map Prod.fst := by
  induction t with
  | nil => simp [deposit]
  | cons r t ih =>
    rcases r with ⟨j, b⟩
    by_cases h : k = j
    · subst j
      simp [deposit]
    · simp only [deposit, ite_eq_right h, List.map_cons, List.mem_cons, ih]
      exact or_left_comm

theorem nodup_deposit (k : K) (a : Total) (t : Table K)
    (h : (t.map Prod.fst).Nodup) : ((deposit k a t).map Prod.fst).Nodup := by
  induction t with
  | nil => simp [deposit]
  | cons r t ih =>
    rcases r with ⟨j, b⟩
    by_cases e : k = j
    · rw [deposit, ite_eq_left e]
      exact h
    · rw [deposit, ite_eq_right e, List.map_cons, List.nodup_cons]
      rw [List.map_cons, List.nodup_cons] at h
      exact ⟨fun hmem => ((key_deposit j k a t).mp hmem).elim (Ne.symm e) h.1, ih h.2⟩

theorem nodup_merge (t : Table K) : ((merge t).map Prod.fst).Nodup := by
  induction t with
  | nil => constructor
  | cons r t ih => exact nodup_deposit r.1 r.2 (merge t) ih

end Merge

/-- Expanding one row by a continuation table multiplies the two columns separately. -/
def spread (a : Total) (t : Table J) : Table J := t.map fun r => (r.1, a.mul r.2)
def extend (t : Table K) (f : K → Table J) : Table J :=
  t.flatMap fun r => spread r.2 (f r.1)

theorem score_spread (a : Total) (t : Table J) (q : J → Total) :
    score (spread a t) q = a.mul (score t q) := by
  induction t with
  | nil => rfl
  | cons r t ih =>
    rcases r with ⟨j, b⟩
    change score ((j, a.mul b) :: spread a t) q = _
    rw [score_cons, ih, score_cons, Total.mul_assoc, Total.mul_add]

theorem score_extend (t : Table K) (f : K → Table J) (q : J → Total) :
    score (extend t f) q = score t (fun k => score (f k) q) := by
  induction t with
  | nil => rfl
  | cons r t ih =>
    rcases r with ⟨k, a⟩
    change score (spread a (f k) ++ extend t f) q = _
    rw [score_append, score_spread, ih, score_cons]

def project [DecidableEq J] (t : Table K) (p : K → J) : Table J :=
  merge (extend t fun k => [(p k, Total.unit)])

theorem score_project [DecidableEq J] (t : Table K) (p : K → J) (q : J → Total) :
    score (project t p) q = score t (q ∘ p) := by
  unfold project
  rw [score_merge _ q, score_extend]
  simp [score]

/-- The reference computation retains labels in reverse chronological order. -/
structure History (K : Type) where
  key : K
  labels : List Nat
  weight : Nat

structure Edge (K : Type) where
  target : K
  label : Option Nat
  weight : Nat

abbrev Step (K : Type) := K → List (Edge K)

def follow (h : History K) (e : Edge K) : History K :=
  ⟨e.target, e.label.toList ++ h.labels, h.weight * e.weight⟩

def branch (hs : List (History K)) (s : Step K) : List (History K) :=
  hs.flatMap fun h => (s h.key).map (follow h)

def enumerate (hs : List (History K)) (plan : List (Step K)) : List (History K) :=
  plan.foldl branch hs

def rows (hs : List (History K)) : Table K :=
  hs.map fun h => (h.key, ⟨1, h.weight⟩)

/-- An edge copies the count, and multiplies the mass by the supplied weight. -/
def kernel (s : Step K) (k : K) : Table K :=
  (s k).map fun e => (e.target, ⟨1, e.weight⟩)

theorem rows_branch (hs : List (History K)) (s : Step K) :
    rows (branch hs s) = extend (rows hs) (kernel s) := by
  simp only [rows, branch, extend, List.map_flatMap, List.flatMap_map,
    spread, kernel, List.map_map]
  rfl

def requireAt (c : K → Bool) : Step K :=
  fun k => if c k then [⟨k, none, 1⟩] else []

theorem branch_requireAt (hs : List (History K)) (c : K → Bool) :
    branch hs (requireAt c) = hs.filter (fun h => c h.key) := by
  induction hs with
  | nil => rfl
  | cons h hs ih =>
    change ((requireAt c h.key).map (follow h)) ++ branch hs (requireAt c) = _
    rw [ih, List.filter_cons]
    cases e : c h.key <;> simp [requireAt, e, follow]

section Run
variable [DecidableEq K]

def advance (t : Table K) (s : Step K) : Table K := merge (extend t (kernel s))
def run (t : Table K) (plan : List (Step K)) : Table K := plan.foldl advance t
def record (hs : List (History K)) : Table K := merge (rows hs)

theorem score_advance (t : Table K) (s : Step K) (q : K → Total) :
    score (advance t s) q = score t (fun k => score (kernel s k) q) := by
  unfold advance
  rw [score_merge _ q, score_extend]

/-- Replacing the table by any equivalent one works for all future programs. -/
theorem substitute {t u : Table K} (h : Same t u) (plan : List (Step K)) :
    Same (run t plan) (run u plan) := by
  induction plan generalizing t u with
  | nil => exact h
  | cons s rest ih =>
    apply ih (t := advance t s) (u := advance u s)
    intro q
    rw [score_advance, score_advance, h]

theorem simulate {t : Table K} {hs : List (History K)} (h : Same t (rows hs))
    (plan : List (Step K)) : Same (run t plan) (rows (enumerate hs plan)) := by
  induction plan generalizing t hs with
  | nil => exact h
  | cons s rest ih =>
    apply ih (t := advance t s) (hs := branch hs s)
    intro q
    rw [score_advance, h, rows_branch, score_extend]

theorem resume (t : Table K) (past future : List (Step K)) :
    run (run t past) future = run t (past ++ future) :=
  List.foldl_append.symm

theorem checkpoint (hs : List (History K)) (past future : List (Step K)) :
    Same (run (run (record hs) past) future) (rows (enumerate hs (past ++ future))) := by
  rw [resume]
  exact simulate (score_merge (rows hs)) _

theorem condition (hs : List (History K)) (past future : List (Step K)) (c : K → Bool) :
    Same (run (advance (run (record hs) past) (requireAt c)) future)
      (rows (enumerate ((enumerate hs past).filter (fun h => c h.key)) future)) := by
  rw [← branch_requireAt]
  exact simulate (simulate (score_merge (rows hs)) past) (requireAt c :: future)

end Run

/-! ## Using a projection as a record

A terminal read can use any projection. A projection reused for future steps
needs a compatibility condition. At each key, pushing the outgoing rows
through the projection must give the proposed reduced step's totals. This
compares aggregated effects, so different labels and menu orders are allowed.
-/

section Projection
variable [DecidableEq J]

def Compatible (p : K → J) (s : Step K) (reduced : Step J) : Prop :=
  ∀ k, Same (project (kernel s k) p) (kernel reduced (p k))

variable [DecidableEq K]

theorem project_advance (p : K → J) (s : Step K) (reduced : Step J)
    (h : Compatible p s reduced) (t : Table K) :
    Same (project (advance t s) p) (advance (project t p) reduced) := by
  intro q
  rw [score_project, score_advance, score_advance, score_project]
  apply congrArg (score t)
  funext k
  exact (score_project _ p q).symm.trans (h k q)

theorem compatible_iff (p : K → J) (s : Step K) (reduced : Step J) :
    Compatible p s reduced ↔
      ∀ t, Same (project (advance t s) p) (advance (project t p) reduced) := by
  refine ⟨fun h => project_advance p s reduced h, ?_⟩
  intro h k q
  have e := h [(k, Total.unit)] q
  rw [score_project, score_advance, score_advance, score_project] at e
  rw [score_project]
  simpa [score] using e

theorem project_run (p : K → J) (plan : List (Step K × Step J))
    (h : ∀ pair ∈ plan, Compatible p pair.1 pair.2) (t : Table K) :
    Same (project (run t (plan.map Prod.fst)) p) (run (project t p) (plan.map Prod.snd)) := by
  induction plan generalizing t with
  | nil => exact fun _ => rfl
  | cons pair rest ih =>
    have first := project_advance p pair.1 pair.2 (h pair (by simp)) t
    have later := ih (fun a ha => h a (List.mem_cons_of_mem _ ha)) (advance t pair.1)
    exact fun q => (later q).trans (substitute first (rest.map Prod.snd) q)

end Projection

/-- Exact count and unnormalized mass for one read of the reference list. -/
def census (hs : List (History K)) (c : K → Bool) : Total :=
  let hits := hs.filter (fun h => c h.key)
  ⟨hits.length, (hits.map History.weight).sum⟩

theorem readout_rows (hs : List (History K)) (c : K → Bool) :
    readout (rows hs) c = census hs c := by
  induction hs with
  | nil => rfl
  | cons h hs ih =>
    change score ((h.key, ⟨1, h.weight⟩) :: rows hs) (select c) = _
    unfold readout at ih
    rw [score_cons, ih]
    cases e : c h.key <;> simp [select, e, census, Total.add, Total.mul, Total.zero, Total.unit, Nat.add_comm]

theorem exact_readout [DecidableEq K] (hs : List (History K)) (plan : List (Step K))
    (c : K → Bool) :
    readout (run (record hs) plan) c = census (enumerate hs plan) c :=
  (simulate (score_merge (rows hs)) plan (select c)).trans (readout_rows _ _)

theorem exact_projection [DecidableEq K] [DecidableEq J] (hs : List (History K))
    (plan : List (Step K)) (p : K → J) (c : J → Bool) :
    readout (project (run (record hs) plan) p) c = census (enumerate hs plan) (c ∘ p) :=
  (score_project _ p (select c)).trans (exact_readout hs plan (c ∘ p))

def side (c q : K → Bool) (b : Bool) (k : K) : Bool := c k && (q k == b)

theorem possible_iff [DecidableEq K] (hs : List (History K)) (plan : List (Step K))
    (c q : K → Bool) (b : Bool) :
    0 < (readout (run (record hs) plan) (side c q b)).count ↔
      ∃ h ∈ enumerate hs plan, c h.key = true ∧ q h.key = b := by
  rw [exact_readout]
  simp [census, List.length_filter_pos_iff, side]

inductive Verdict where
  | infeasible
  | forced (answer : Bool)
  | free
  deriving DecidableEq, Repr

def classify (neg pos : Nat) : Verdict :=
  match neg, pos with
  | 0, 0 => .infeasible
  | 0, _ + 1 => .forced true
  | _ + 1, 0 => .forced false
  | _ + 1, _ + 1 => .free

/-- The condition applies on *both* sides. Support is read from count alone. -/
def force (t : Table K) (c q : K → Bool) : Verdict :=
  classify (readout t (side c q false)).count (readout t (side c q true)).count

theorem classify_forced (n p : Nat) (b : Bool) :
    classify n p = .forced b ↔
      (0 < (if b then p else n)) ∧ ¬ (0 < (if b then n else p)) := by
  cases b <;> cases n <;> cases p <;> simp [classify]

theorem forced_iff [DecidableEq K] (hs : List (History K)) (plan : List (Step K))
    (c q : K → Bool) (b : Bool) :
    force (run (record hs) plan) c q = .forced b ↔
      (∃ h ∈ enumerate hs plan, c h.key = true) ∧
      (∀ h ∈ enumerate hs plan, c h.key = true → q h.key = b) := by
  have claim : force (run (record hs) plan) c q = .forced b ↔
      (∃ h ∈ enumerate hs plan, c h.key = true ∧ q h.key = b) ∧
      ¬ (∃ h ∈ enumerate hs plan, c h.key = true ∧ q h.key = !b) := by
    rw [force, classify_forced, ← possible_iff, ← possible_iff]
    cases b <;> rfl
  rw [claim]
  constructor
  · rintro ⟨⟨h, hh, hc, _⟩, no⟩
    refine ⟨⟨h, hh, hc⟩, ?_⟩
    intro j hj jc
    apply Decidable.byContradiction
    intro e
    exact no ⟨j, hj, jc, by cases b <;> cases hq : q j.key <;> simp [hq] at e ⊢⟩
  · rintro ⟨⟨h, hh, hc⟩, all⟩
    refine ⟨⟨h, hh, hc, all h hh hc⟩, ?_⟩
    rintro ⟨j, hj, jc, opp⟩
    rw [all j hj jc] at opp
    cases b <;> contradiction

theorem free_iff [DecidableEq K] (hs : List (History K)) (plan : List (Step K))
    (c q : K → Bool) :
    force (run (record hs) plan) c q = .free ↔
      (∃ h ∈ enumerate hs plan, c h.key = true ∧ q h.key = false) ∧
      (∃ h ∈ enumerate hs plan, c h.key = true ∧ q h.key = true) := by
  have rule (n p : Nat) : classify n p = .free ↔ 0 < n ∧ 0 < p := by
    cases n <;> cases p <;> simp [classify]
  rw [force, rule, possible_iff, possible_iff]

theorem infeasible_iff [DecidableEq K] (hs : List (History K)) (plan : List (Step K))
    (c q : K → Bool) :
    force (run (record hs) plan) c q = .infeasible ↔
      ¬ ∃ h ∈ enumerate hs plan, c h.key = true := by
  have rule (n p : Nat) :
      classify n p = .infeasible ↔ ¬ (0 < n ∨ 0 < p) := by
    cases n <;> cases p <;> simp [classify]
  rw [force, rule, possible_iff, possible_iff]
  apply not_congr
  constructor
  · rintro (⟨h, hh, hc, _⟩ | ⟨h, hh, hc, _⟩) <;> exact ⟨h, hh, hc⟩
  · rintro ⟨h, hh, hc⟩
    cases e : q h.key
    · exact .inl ⟨h, hh, hc, e⟩
    · exact .inr ⟨h, hh, hc, e⟩

/-! ## Finite modes and XOR words -/

abbrev Node (m n : Nat) := Fin m × BitVec n

structure Choice (m n : Nat) where
  mode : Fin m
  mask : BitVec n
  label : Nat
  weight : Nat

variable {m n : Nat}

def emit (menu : Fin m → List (Choice m n)) : Step (Node m n) :=
  fun k => (menu k.1).map fun e =>
    ⟨(e.mode, k.2 ^^^ e.mask), some e.label, e.weight⟩

/-- Half-open interval [lo, stop), including the empty prefix at stop = lo.
Sites are numbered from the low bit. Truncation is unnecessary for valid endpoints. -/
def prefixMask (n : Nat) (lo stop : Fin (n + 1)) : BitVec n :=
  BitVec.ofNat n (2 ^ stop.val - 2 ^ lo.val)

abbrev Reading (n : Nat) := List (Fin n × Bool)
def agrees (r : Reading n) (k : Node m n) : Bool :=
  r.all fun p => k.2.getLsbD p.1.val == p.2

/-- Condition on a prefix of the run, resume from the filtered record, then
read any visible event. The reference expands all compatible labelled paths. -/
theorem xor_checkpoint (hs : List (History (Node m n))) (before after : List (Step (Node m n)))
    (menu : Fin m → List (Choice m n)) (r event : Reading n) :
    readout (run (advance (run (record hs) before) (requireAt (agrees r)))
      (emit menu :: after)) (agrees event) =
    census (enumerate ((enumerate hs before).filter fun h => agrees r h.key)
      (emit menu :: after)) (agrees event) :=
  (condition hs before (emit menu :: after) (agrees r) (select (agrees event))).trans
    (readout_rows _ _)

/-! ## When is the joint table necessary?

Equality of the columns at each key suffices. The converse below applies when
any mode may be isolated by giving the other modes empty menus, and exact
totals at a visible word may be queried. It makes no minimality claim for a
smaller vocabulary of future operations.
-/

section Bins
variable [DecidableEq K]

def bin (t : Table K) (x : K) := readout t fun k => decide (k = x)

theorem score_split (t : Table K) (x : K) (q : K → Total) :
    score t q = ((bin t x).mul (q x)).add
      (score t (fun k => if k = x then Total.zero else q k)) := by
  unfold bin readout
  induction t with
  | nil => simp [score, Total.zero, Total.mul, Total.add]
  | cons r t ih =>
    rcases r with ⟨j, a⟩
    rw [score_cons, score_cons, score_cons, ih]
    by_cases e : j = x
    · subst j
      simp [select, Total.add_mul, Total.add_assoc]
    · simp [select, e, Total.add_swap]

omit [DecidableEq K] in
theorem score_vanishes (t : Table K) (q : K → Total)
    (h : ∀ k ∈ t.map Prod.fst, q k = Total.zero) : score t q = Total.zero := by
  induction t with
  | nil => rfl
  | cons r t ih =>
    rcases r with ⟨j, a⟩
    rw [score_cons, h j (by simp), Total.mul_zero, Total.zero_add]
    exact ih fun k hk => h k (List.mem_cons_of_mem _ hk)

theorem same_iff_bins (t u : Table K) : Same t u ↔ ∀ x, bin t x = bin u x := by
  constructor
  · exact fun h x => h (select (fun k => decide (k = x)))
  intro eq
  let keys := t.map Prod.fst ++ u.map Prod.fst
  have restricted (ks : List K) (q : K → Total)
      (cover : ∀ k ∈ keys, k ∉ ks → q k = Total.zero) : score t q = score u q := by
    induction ks generalizing q with
    | nil =>
      rw [score_vanishes t q (fun k hk => cover k (List.mem_append_left _ hk) (by simp)),
        score_vanishes u q (fun k hk => cover k (List.mem_append_right _ hk) (by simp))]
    | cons x ks ih =>
      rw [score_split t x, score_split u x, eq x]
      apply congrArg (Total.add _)
      apply ih
      intro j hj absent
      by_cases e : j = x
      · exact ite_eq_left e
      · rw [ite_eq_right e]
        exact cover j hj (by simpa [e] using absent)
  exact fun q => restricted keys q (fun _ hk absent => False.elim (absent hk))

end Bins

def isolate (i : Fin m) : Fin m → List (Choice m n) :=
  fun j => if j = i then [⟨i, 0, 0, 1⟩] else []

def wordIs (w : BitVec n) (k : Node m n) : Bool := decide (k.2 = w)

theorem isolate_bin (t : Table (Node m n)) (i : Fin m) (w : BitVec n) :
    readout (advance t (emit (isolate i))) (wordIs w) = bin t (i, w) := by
  unfold bin readout
  rw [score_advance]
  apply congrArg (score t)
  funext k
  rcases k with ⟨j, v⟩
  by_cases h : j = i
  · subst j
    simp [kernel, emit, isolate, score, select, wordIs]
    split <;> rfl
  · simp [kernel, emit, isolate, score, select, h]

theorem joint_iff_visible (t u : Table (Node m n)) :
    (∀ k, bin t k = bin u k) ↔
    ∀ (menus : List (Fin m → List (Choice m n))) (w : BitVec n),
      readout (run t (menus.map emit)) (wordIs w) =
      readout (run u (menus.map emit)) (wordIs w) := by
  constructor
  · intro h menus w
    exact substitute ((same_iff_bins t u).mpr h) (menus.map emit) (select (wordIs w))
  · intro h k
    rcases k with ⟨i, w⟩
    rw [← isolate_bin, ← isolate_bin]
    exact h [isolate i] w

namespace Examples

abbrev Key := Node 3 2
def start : Table Key := record [⟨(0, 0), [], 1⟩]

/-- Stops 0, 1 and 2 have weights 2, 0 and 3. The mode remembers the stop. -/
def draw : Step Key := emit fun _ =>
  [⟨0, prefixMask 2 0 0, 0, 2⟩,
   ⟨1, prefixMask 2 0 1, 1, 0⟩,
   ⟨2, prefixMask 2 0 2, 2, 3⟩]

def reuse : Step Key := emit fun i => [⟨0, prefixMask 2 0 i, i.val, 1⟩]
def low : Key → Bool := agrees [(0, true)]
def high : Key → Bool := agrees [(1, true)]
def restored : Key → Bool := agrees [(0, false), (1, false)]

/-- A zero-mass negative side still supplies a counterexample to necessity.
The stop 0 path outside the condition contributes to neither side. -/
theorem free_with_zero_mass :
    readout (advance start draw) (side low high false) = ⟨1, 0⟩ ∧
    readout (advance start draw) (side low high true) = ⟨1, 3⟩ ∧
    force (advance start draw) low high = .free := by decide

/-- A failed condition makes the record empty. A failed query alone does not. -/
theorem both_sides_conditioned :
    force (advance start draw) high low = .forced true ∧
    force (advance start draw) (fun k => !low k) high = .forced false ∧
    force (advance start draw) (agrees [(0, false), (1, true)]) low = .infeasible := by
  decide

/-- Two retained paths coalesce when replaying the remembered stop. Drawing
again produces six paths, only two of which return to the original word. -/
theorem reuse_vs_fresh :
    run start [draw, requireAt low, reuse] = [((0, 0), ⟨2, 3⟩)] ∧
    readout (run start [draw, requireAt low, draw]) (fun _ => true) = ⟨6, 15⟩ ∧
    readout (run start [draw, requireAt low, draw]) restored = ⟨2, 9⟩ := by decide

/-- Even the complete present histogram of visible words can lose a future answer. -/
theorem mode_matters :
    let t : Table Key := [((0, 0), ⟨1, 1⟩)]
    let u : Table Key := [((1, 0), ⟨1, 1⟩)]
    project t Prod.snd = project u Prod.snd ∧
    readout (advance t reuse) low ≠ readout (advance u reuse) low := by decide

end Examples

#print axioms score_merge
#print axioms nodup_merge
#print axioms score_advance
#print axioms substitute
#print axioms simulate
#print axioms checkpoint
#print axioms condition
#print axioms compatible_iff
#print axioms project_run
#print axioms exact_readout
#print axioms exact_projection
#print axioms possible_iff
#print axioms forced_iff
#print axioms free_iff
#print axioms infeasible_iff
#print axioms xor_checkpoint
#print axioms same_iff_bins
#print axioms joint_iff_visible
#print axioms Examples.free_with_zero_mass
#print axioms Examples.both_sides_conditioned
#print axioms Examples.reuse_vs_fresh
#print axioms Examples.mode_matters

end Blueprint.Dec21
