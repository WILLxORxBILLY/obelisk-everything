import Joint

/-!
# What a supplied checkpoint must preserve

A legal experiment consists of a finite plan of the existing weighted steps
followed by a declared test. The language need not contain every plan, its
prefixes as terminal experiments, or arbitrary conjunctions. The residual
language remembers exactly what is still permitted after one step.
-/
namespace Blueprint.Memory
open Blueprint.Dec21

variable {K R A V : Type}

abbrev Language (K R : Type) := List (Step K) → R → Prop
abbrev Relation (K R : Type) := Language K R → Table K → Table K → Prop

def afterStep (L : Language K R) (s : Step K) : Language K R :=
  fun tail r => L (s :: tail) r

def allowed (L : Language K R) (s : Step K) : Prop :=
  ∃ tail r, L (s :: tail) r

section Protocol
variable [DecidableEq K] (obs : Table K → R → A)

/-- Compare the entire record, with the same permissions at both inputs. -/
def agreesOn (L : Language K R) (t u : Table K) : Prop :=
  ∀ plan r, L plan r → obs (run t plan) r = obs (run u plan) r

def Adequate (rel : Relation K R) : Prop :=
  ∀ L t u, rel L t u → ∀ r, L [] r → obs t r = obs u r

def Stable (rel : Relation K R) : Prop :=
  ∀ L t u, rel L t u → ∀ s, allowed L s →
    rel (afterStep L s) (advance t s) (advance u s)

theorem equivalence (L : Language K R) : Equivalence (agreesOn obs L) :=
  ⟨fun _ _ _ _ => rfl, fun h p r hp => (h p r hp).symm,
    fun h g p r hp => (h p r hp).trans (g p r hp)⟩

theorem adequate : Adequate obs (agreesOn obs) :=
  fun _ _ _ h r hr => h [] r hr

theorem stable : Stable (agreesOn obs) :=
  fun _ _ _ h s _ tail r hr => h (s :: tail) r hr

/-- Any adequate relation preserved by allowed steps refines future
agreement. In particular, this applies to equality of any proposed memory. -/
theorem coarsest (rel : Relation K R) (read : Adequate obs rel) (next : Stable rel)
    (L : Language K R) (t u : Table K) (eq : rel L t u) : agreesOn obs L t u := by
  intro plan
  induction plan generalizing L t u with
  | nil => exact read L t u eq
  | cons s tail ih =>
    intro r hr
    exact ih (afterStep L s) _ _ (next L t u eq s ⟨tail, r, hr⟩) r hr

def memory (L : Language K R) : Setoid (Table K) :=
  ⟨agreesOn obs L, equivalence obs L⟩

/-- A step descends to the quotient and changes the permissions. -/
def resumeClass (L : Language K R) (s : Step K) (h : allowed L s) :
    Quotient (memory obs L) → Quotient (memory obs (afterStep L s)) :=
  Quotient.lift (fun t => Quotient.mk _ (advance t s))
    (fun t u eq => Quotient.sound (stable obs L t u eq s h))

def readClass (L : Language K R) (r : R) (h : L [] r) :
    Quotient (memory obs L) → A :=
  Quotient.lift (fun t => obs t r) (fun t u eq => adequate obs L t u eq r h)

/-- Explicit finite experiments admit a computable signature. Repeated
experiments and their order in a common list do not affect agreement. -/
def signature (tests : List (List (Step K) × R)) (t : Table K) : List A :=
  tests.map fun e => obs (run t e.1) e.2

theorem signature_iff (tests : List (List (Step K) × R)) (t u : Table K) :
    signature obs tests t = signature obs tests u ↔
      agreesOn obs (fun p r => (p, r) ∈ tests) t u := by
  induction tests with
  | nil => simp [signature, agreesOn]
  | cons e es ih =>
    rcases e with ⟨p, r⟩
    change _ :: signature obs es t = _ :: signature obs es u ↔ _
    rw [List.cons.injEq, ih]
    constructor
    · rintro ⟨first, rest⟩ q v h
      rcases List.mem_cons.mp h with h | h
      · cases h
        exact first
      · exact rest q v h
    · intro h
      exact ⟨h p r (by simp), fun q v hv => h q v (List.mem_cons_of_mem _ hv)⟩
end Protocol

/-! ## Tracks and the two conditioned sides -/

inductive Track where
  | count | mass | parity | support
  deriving DecidableEq

namespace Track

def value : Track → Total → Nat
  | .count, a => a.count
  | .mass, a => a.mass
  | .parity, a => a.count % 2
  | .support, a => if 0 < a.count then 1 else 0

/-- How to combine two already reduced entries from the same class. -/
def combine : Track → Nat → Nat → Nat
  | .count, x, y | .mass, x, y => x + y
  | .parity, x, y => (x + y) % 2
  | .support, x, y => if 0 < x ∨ 0 < y then 1 else 0

theorem value_add (d : Track) (a b : Total) :
    d.value (a.add b) = d.combine (d.value a) (d.value b) := by
  cases d
  · rfl
  · rfl
  · exact Nat.add_mod _ _ _
  · change (if 0 < a.count + b.count then 1 else 0 : Nat) =
      if 0 < (if 0 < a.count then 1 else 0 : Nat) ∨
         0 < (if 0 < b.count then 1 else 0 : Nat) then 1 else 0
    cases a.count <;> cases b.count <;> simp

theorem add_eq (d : Track) {a b c e : Total}
    (h : d.value a = d.value b) (g : d.value c = d.value e) :
    d.value (a.add c) = d.value (b.add e) := by
  rw [value_add, value_add, h, g]

theorem mul_eq (d : Track) {a b c e : Total}
    (h : d.value a = d.value b) (g : d.value c = d.value e) :
    d.value (a.mul c) = d.value (b.mul e) := by
  cases d <;> simp only [value, Total.mul] at h g ⊢
  · rw [h, g]
  · rw [h, g]
  · rw [Nat.mul_mod, Nat.mul_mod b.count e.count, h, g]
  · change (if 0 < a.count * c.count then 1 else 0 : Nat) =
      (if 0 < b.count * e.count then 1 else 0)
    have pos (m n : Nat) (eq : (if 0 < m then 1 else 0 : Nat) =
        (if 0 < n then 1 else 0)) : m = 0 ↔ n = 0 := by
      cases m <;> cases n <;> simp_all
    simp only [Nat.pos_iff_ne_zero, ne_eq, Nat.mul_eq_zero, pos _ _ h, pos _ _ g]
end Track

structure Test (K : Type) where
  condition : K → Bool
  query : K → Bool

def Test.event (r : Test K) (b : Bool) := side r.condition r.query b

inductive Observer where
  | single (d : Track) (b : Bool)
  | both (d : Track)
  | force
  deriving DecidableEq

def Observer.track : Observer → Track
  | .single d _ | .both d => d
  | .force => .support

def Observer.sees : Observer → Bool → Prop
  | .single _ s, b => b = s
  | .both _, _ | .force, _ => True

inductive Answer where
  | one (x : Nat)
  | two (neg pos : Nat)
  | verdict (v : Verdict)
  deriving DecidableEq

def observe (o : Observer) (t : Table K) (r : Test K) : Answer :=
  match o with
  | .single d b => .one (d.value (readout t (r.event b)))
  | .both d => .two (d.value (readout t (r.event false)))
                    (d.value (readout t (r.event true)))
  | .force => .verdict (force t r.condition r.query)

/-- The four verdicts encode exactly the two support bits, even when
the condition admits no witnesses or some weights are zero. -/
theorem force_iff (t u : Table K) (r : Test K) :
    force t r.condition r.query = force u r.condition r.query ↔
    ∀ b, Track.support.value (readout t (r.event b)) =
      Track.support.value (readout u (r.event b)) := by
  have f (a b c d : Nat) : classify a b = classify c d ↔
      (if 0 < a then 1 else 0 : Nat) = (if 0 < c then 1 else 0) ∧
      (if 0 < b then 1 else 0 : Nat) = (if 0 < d then 1 else 0) := by
    cases a <;> cases b <;> cases c <;> cases d <;> simp [classify]
  rw [force, force, f, Bool.forall_bool]
  rfl

theorem observe_iff (o : Observer) (t u : Table K) (r : Test K) :
    observe o t r = observe o u r ↔ ∀ b, o.sees b →
      o.track.value (readout t (r.event b)) = o.track.value (readout u (r.event b)) := by
  cases o with
  | single d b => simp [observe, Observer.track, Observer.sees]
  | both d => simp [observe, Observer.track, Observer.sees, Bool.forall_bool]
  | force => simp [observe, Observer.track, Observer.sees, force_iff]

theorem force_agreement [DecidableEq K] (L : Language K (Test K)) (t u : Table K) :
    agreesOn (observe .force) L t u ↔ agreesOn (observe (.both .support)) L t u := by
  simp only [agreesOn, observe_iff, Observer.track, Observer.sees]

/-! ## Legal weighted responses and merging by a joint key -/

/-- Backward evaluation gives the two coefficients contributed by one unit
at each starting key. It includes all menu branching and future weights. -/
def response (r : Test K) (b : Bool) : List (Step K) → K → Total
  | [] => select (r.event b)
  | s :: plan => fun k => score (kernel s k) (response r b plan)

theorem read_response [DecidableEq K] (t : Table K) (r : Test K) (b : Bool)
    (plan : List (Step K)) :
    readout (run t plan) (r.event b) = score t (response r b plan) := by
  induction plan generalizing t with
  | nil => rfl
  | cons s plan ih =>
    change readout (run (advance t s) plan) _ = _
    rw [ih, score_advance, response]

theorem score_eq (d : Track) (t : Table K) (f g : K → Total)
    (h : ∀ k, d.value (f k) = d.value (g k)) :
    d.value (score t f) = d.value (score t g) := by
  induction t with
  | nil => rfl
  | cons row t ih =>
    rcases row with ⟨k, a⟩
    rw [score_cons, score_cons]
    exact d.add_eq (d.mul_eq rfl (h k)) ih

variable [DecidableEq V]

def joint (p : K → V) (t : Table K) (v : V) : Total :=
  readout t (fun k => decide (p k = v))

def Merged (d : Track) (p : K → V) (t u : Table K) : Prop :=
  ∀ v, d.value (joint p t v) = d.value (joint p u v)

def Respects (d : Track) (p : K → V) (f : K → Total) : Prop :=
  ∀ j k, p j = p k → d.value (f j) = d.value (f k)

/-- Split off a whole fiber. Its members can have different exact responses
when these agree on the requested track. -/
theorem split_joint (d : Track) (p : K → V) (f : K → Total) (h : Respects d p f)
    (x : K) (t : Table K) :
    d.value (score t f) =
    d.value (((joint p t (p x)).mul (f x)).add
      (score t (fun j => if p j = p x then Total.zero else f j))) := by
  unfold joint readout
  induction t with
  | nil => simp [score, Total.zero, Total.mul, Total.add]
  | cons row t ih =>
    rcases row with ⟨j, a⟩
    rw [score_cons, score_cons, score_cons]
    by_cases e : p j = p x
    · simp only [select, e, decide_true, ite_true, Total.mul_unit, Total.mul_zero,
        Total.zero_add, Total.add_mul, Total.add_assoc]
      exact d.add_eq (d.mul_eq rfl (h j x e)) ih
    · simp only [select, e, decide_false, Bool.false_eq_true, ite_false, Total.mul_zero,
        Total.zero_add]
      rw [Total.add_swap _ (a.mul (f j))]
      exact d.add_eq rfl ih

/-- Equality on all joint classes propagates to every response respecting
the classes. Only keys occurring in the two input lists need be eliminated. -/
theorem merged_score (d : Track) (p : K → V) (t u : Table K) (eq : Merged d p t u)
    (f : K → Total) (h : Respects d p f) :
    d.value (score t f) = d.value (score u f) := by
  let keys := t.map Prod.fst ++ u.map Prod.fst
  have restricted (ks : List K) (g : K → Total) (hg : Respects d p g)
      (cover : ∀ k ∈ keys, k ∉ ks → g k = Total.zero) :
      d.value (score t g) = d.value (score u g) := by
    induction ks generalizing g with
    | nil =>
      rw [score_vanishes t g (fun k hk => cover k (List.mem_append_left _ hk) (by simp)),
          score_vanishes u g (fun k hk => cover k (List.mem_append_right _ hk) (by simp))]
    | cons x ks ih =>
      rw [split_joint d p g hg x t, split_joint d p g hg x u]
      apply d.add_eq (d.mul_eq (eq (p x)) rfl)
      apply ih
      · intro i j e
        simp only [e]
        split
        · rfl
        · exact hg i j e
      · intro k hk absent
        split
        · rfl
        · next ne => exact cover k hk (by
            intro mem
            exact (List.mem_cons.mp mem).elim (fun e => ne (congrArg p e)) absent)
  exact restricted keys f h (fun _ hk absent => False.elim (absent hk))

/-- Every legal side depends on the starting key only through the
projection, at the precision of this observer. -/
def Factors (o : Observer) (L : Language K (Test K)) (p : K → V) : Prop :=
  ∀ plan r, L plan r → ∀ b, o.sees b → Respects o.track p (response r b plan)

/-- For each class some legal response on an observed side is its indicator
at the requested precision. This is a separate hypothesis. -/
def Isolates (o : Observer) (L : Language K (Test K)) (p : K → V) : Prop :=
  ∀ v, ∃ plan r b, L plan r ∧ o.sees b ∧ ∀ k,
    o.track.value (response r b plan k) =
      o.track.value (select (fun j => decide (p j = v)) k)

variable [DecidableEq K]

omit [DecidableEq V] in
/-- Only a unit table per starting key is needed to test whether a proposed
key map respects all weighted continuations. -/
theorem factors_units (o : Observer) (L : Language K (Test K)) (p : K → V) :
    Factors o L p ↔ ∀ i j, p i = p j →
      agreesOn (observe o) L [(i, Total.unit)] [(j, Total.unit)] := by
  constructor
  · intro h i j e plan r hr
    apply (observe_iff o _ _ r).mpr
    intro b hb
    rw [read_response, read_response]
    simpa [score] using h plan r hr b hb i j e
  · intro h plan r hr b hb i j e
    have sides := (observe_iff o _ _ r).mp (h i j e plan r hr) b hb
    rw [read_response, read_response] at sides
    simpa [score] using sides

/-- The necessity direction uses only supplied singleton tables. -/
theorem factors_iff (o : Observer) (L : Language K (Test K)) (p : K → V) :
    Factors o L p ↔ ∀ t u : Table K, Merged o.track p t u →
      agreesOn (observe o) L t u := by
  constructor
  · intro h t u eq plan r hr
    apply (observe_iff o _ _ r).mpr
    intro b hb
    rw [read_response, read_response]
    exact merged_score o.track p t u eq _ (h plan r hr b hb)
  · intro h
    apply (factors_units o L p).mpr
    intro i j e
    apply h
    intro v
    simp [joint, readout, score, select, e]

theorem joint_iff (o : Observer) (L : Language K (Test K)) (p : K → V)
    (fac : Factors o L p) (iso : Isolates o L p) (t u : Table K) :
    agreesOn (observe o) L t u ↔ Merged o.track p t u := by
  refine ⟨?_, (factors_iff o L p).mp fac t u⟩
  intro eq v
  obtain ⟨plan, r, b, hr, hb, h⟩ := iso v
  have sides := (observe_iff o _ _ r).mp (eq plan r hr) b hb
  rw [read_response, read_response] at sides
  exact (score_eq _ t _ _ h).symm.trans (sides.trans (score_eq _ u _ _ h))

abbrev Experiments (K : Type) := List (List (Step K) × Test K)

def declared (tests : Experiments K) : Language K (Test K) :=
  fun p r => (p, r) ∈ tests

def unitKey (o : Observer) (tests : Experiments K) (k : K) : List Answer :=
  signature (observe o) tests [(k, Total.unit)]

/-- For an explicit list, equality of unit signatures is the coarsest key
partition permitting these additive summaries over all supplied tables. -/
theorem unit_key_iff (o : Observer) (tests : Experiments K) (p : K → V) :
    (∀ t u : Table K, Merged o.track p t u →
      agreesOn (observe o) (declared tests) t u) ↔
    (∀ i j, p i = p j → unitKey o tests i = unitKey o tests j) := by
  rw [← factors_iff, factors_units]
  simp only [unitKey, signature_iff]
  rfl

theorem unit_key_sound (o : Observer) (tests : Experiments K) (t u : Table K) :
    Merged o.track (unitKey o tests) t u →
      agreesOn (observe o) (declared tests) t u :=
  (unit_key_iff o tests (unitKey o tests)).mpr (fun _ _ e => e) t u

/-- A way to discharge the response premise using the December 21
compatibility law. Each legal plan may have its own reduced steps and
terminal event. Exact pair compatibility suffices for every track. -/
theorem factors_of_compatible (o : Observer) (L : Language K (Test K)) (p : K → V)
    (h : ∀ plan r, L plan r → ∀ b, o.sees b →
      ∃ (steps : List (Step K × Step V)) (q : V → Bool),
        plan = steps.map Prod.fst ∧ r.event b = q ∘ p ∧
        ∀ pair ∈ steps, Compatible p pair.1 pair.2) :
    Factors o L p := by
  apply (factors_units o L p).mpr
  intro i j e plan r hr
  apply (observe_iff o _ _ r).mpr
  intro b hb
  obtain ⟨steps, q, hp, hq, hc⟩ := h plan r hr b hb
  rw [hp, hq]
  have reduced (k : K) :
      readout (run [(k, Total.unit)] (steps.map Prod.fst)) (q ∘ p) =
      readout (run [(p k, Total.unit)] (steps.map Prod.snd)) q := by
    exact (score_project _ p (select q)).symm.trans
      (project_run p steps hc [(k, Total.unit)] (select q))
  rw [reduced, reduced, e]

/-- Count agreement for both conditioned sides also determines parity,
support and Force on the same language. -/
theorem count_refines (L : Language K (Test K)) (t u : Table K)
    (eq : agreesOn (observe (.both .count)) L t u) :
    agreesOn (observe (.both .parity)) L t u ∧
    agreesOn (observe (.both .support)) L t u ∧ agreesOn (observe .force) L t u := by
  have support : agreesOn (observe (.both .support)) L t u := by
    intro plan r hr
    apply (observe_iff _ _ _ r).mpr
    intro b _
    have sides := (observe_iff _ _ _ r).mp (eq plan r hr) b trivial
    exact congrArg (fun n : Nat => if 0 < n then (1 : Nat) else 0) sides
  refine ⟨?_, support, (force_agreement L t u).mpr support⟩
  intro plan r hr
  apply (observe_iff _ _ _ r).mpr
  intro b _
  exact congrArg (fun n : Nat => n % 2) ((observe_iff _ _ _ r).mp (eq plan r hr) b trivial)

namespace Examples
/-- Two crossing marginal tests identify each unit, yet their joint
association in an aggregate record is invisible to this language. -/
abbrev Key := Bool × Bool
def margins : Experiments Key := [([], ⟨fun _ => true, Prod.fst⟩),
                                  ([], ⟨fun _ => true, Prod.snd⟩)]
def diagonal : Table Key := [((false, false), Total.unit), ((true, true), Total.unit)]
def offDiagonal : Table Key := [((false, true), Total.unit), ((true, false), Total.unit)]

theorem margins_gap :
    agreesOn (observe (.both .count)) (declared margins) diagonal offDiagonal ∧
      ¬ Merged .count (unitKey (.both .count) margins) diagonal offDiagonal := by
  constructor
  · apply (signature_iff _ _ _ _).mp
    decide +kernel
  · intro h
    have bad := h (unitKey (.both .count) margins (false, false))
    exact (by decide +kernel : Track.count.value (joint (unitKey (.both .count) margins)
      diagonal (unitKey (.both .count) margins (false, false))) ≠
      Track.count.value (joint (unitKey (.both .count) margins)
      offDiagonal (unitKey (.both .count) margins (false, false)))) bad

def allTrue : Test Bool := ⟨fun _ => true, id⟩
def measured (o : Observer) (n w : Nat) :=
  observe o [(true, ⟨n, w⟩)] allTrue

theorem distinctions :
    measured (.both .mass) 1 0 = measured (.both .mass) 0 0 ∧
    measured .force 1 0 ≠ measured .force 0 0 ∧
    measured (.both .parity) 2 0 = measured (.both .parity) 0 0 ∧
    measured (.both .support) 2 0 ≠ measured (.both .support) 0 0 ∧
    measured .force 2 0 = measured .force 1 0 ∧
    measured (.both .parity) 2 0 ≠ measured (.both .parity) 1 0 ∧
    measured (.both .parity) 3 0 = measured (.both .parity) 1 0 ∧
    measured (.both .count) 3 0 ≠ measured (.both .count) 1 0 ∧
    measured (.both .count) 1 0 = measured (.both .count) 1 1 ∧
    measured (.both .mass) 1 0 ≠ measured (.both .mass) 1 1 := by decide +kernel

theorem one_side :
    observe (.single .support true) [(true, ⟨1, 1⟩)] allTrue =
      observe (.single .support true) [(true, ⟨1, 1⟩), (false, ⟨1, 0⟩)] allTrue ∧
    observe .force [(true, ⟨1, 1⟩)] allTrue = .verdict (.forced true) ∧
    observe .force [(true, ⟨1, 1⟩), (false, ⟨1, 0⟩)] allTrue = .verdict .free := by
  decide +kernel
end Examples

#print axioms equivalence
#print axioms adequate
#print axioms stable
#print axioms coarsest
#print axioms resumeClass
#print axioms readClass
#print axioms signature_iff
#print axioms Track.value_add
#print axioms Track.add_eq
#print axioms Track.mul_eq
#print axioms force_iff
#print axioms observe_iff
#print axioms force_agreement
#print axioms read_response
#print axioms score_eq
#print axioms split_joint
#print axioms merged_score
#print axioms factors_units
#print axioms factors_iff
#print axioms joint_iff
#print axioms unit_key_iff
#print axioms unit_key_sound
#print axioms factors_of_compatible
#print axioms count_refines
#print axioms Examples.margins_gap
#print axioms Examples.distinctions
#print axioms Examples.one_side

end Blueprint.Memory
