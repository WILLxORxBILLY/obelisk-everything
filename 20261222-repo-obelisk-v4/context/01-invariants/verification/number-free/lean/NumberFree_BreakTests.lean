/-!
# Break tests for the number-free reduction (Lean 4.36.0, `Init` only)

Each section tests one claim of the proposed reduction:
Cuts + Polarized Boundaries + Diagram Composition + Pointed Poset with Mirror
+ Directed One-Way Partition Transitions.

HOLDS  = the claim is proved here with no number in the statement.
BREAKS = a counterexample, or a theorem showing what the claim loses.
-/
namespace BreakTests

/-! ## 1. The ledger as a status on obligations -/

inductive Status where
  | M | J | C | S
  deriving DecidableEq

/-- The quiet moves of one obligation: M → J → S and C → S. -/
inductive Quiet : Status → Status → Prop where
  | engage : Quiet .M .J
  | burn   : Quiet .J .S
  | relax  : Quiet .C .S

/-- HOLDS. One obligation cannot move forever. No arithmetic is used. -/
theorem quiet_wellFounded : WellFounded (fun b a : Status => Quiet a b) := by
  have hS : Acc (fun b a : Status => Quiet a b) .S := ⟨_, fun y h => by cases h⟩
  have hJ : Acc (fun b a : Status => Quiet a b) .J := ⟨_, fun y h => by cases h; exact hS⟩
  have hC : Acc (fun b a : Status => Quiet a b) .C := ⟨_, fun y h => by cases h; exact hS⟩
  have hM : Acc (fun b a : Status => Quiet a b) .M := ⟨_, fun y h => by cases h; exact hJ⟩
  exact ⟨fun a => by cases a <;> assumption⟩

/-- A finite ledger: a list of statuses. One entry moves at a time. -/
inductive LStep : List Status → List Status → Prop where
  | here {a b : Status} (l : List Status) : Quiet a b → LStep (a :: l) (b :: l)
  | there (a : Status) {l l' : List Status} : LStep l l' → LStep (a :: l) (a :: l')

theorem acc_cons {a : Status} (ha : Acc (fun b a : Status => Quiet a b) a) :
    ∀ {l : List Status}, Acc (fun l' l => LStep l l') l →
      Acc (fun l' l => LStep l l') (a :: l) := by
  induction ha with
  | intro a _ iha =>
    intro l hl
    induction hl with
    | intro l hl' ihl =>
      constructor
      intro y hy
      cases hy with
      | here _ hq => exact iha _ hq (Acc.intro l hl')
      | there _ hs => exact ihl _ hs

/-- HOLDS, given finiteness. A finite ledger with no fresh arrival cannot move forever. -/
theorem finite_ledger_wellFounded : WellFounded (fun l' l => LStep l l') := by
  constructor
  intro l
  induction l with
  | nil => exact ⟨_, fun y h => by cases h⟩
  | cons a l ih => exact acc_cons (quiet_wellFounded.apply a) ih

/-- Arrival and movement of one obligation. `none` = not yet arrived. -/
inductive OStep : Option Status → Option Status → Prop where
  | pass : OStep none (some .C)
  | fail : OStep none (some .M)
  | quiet {a b : Status} : Quiet a b → OStep (some a) (some b)

/-- One move of a ledger over any type of obligations: one obligation steps, the rest stay. -/
def Move {O : Type} (cfg : O → Option Status) (o : O) (cfg' : O → Option Status) : Prop :=
  OStep (cfg o) (cfg' o) ∧ ∀ o', cfg' o' = cfg o' ∨ o' = o

theorem ostep_inv {x y : Option Status} (h : OStep x y) :
    (x = none ∧ (y = some .C ∨ y = some .M)) ∨
    (∃ a b, x = some a ∧ y = some b ∧ Quiet a b) := by
  cases h with
  | pass => exact .inl ⟨rfl, .inl rfl⟩
  | fail => exact .inl ⟨rfl, .inr rfl⟩
  | quiet q => exact .inr ⟨_, _, rfl, rfl, q⟩

/-- HOLDS. Second Law as a trap: what is in slack stays in slack. -/
theorem slack_is_a_trap {O : Type} {cfg cfg' : O → Option Status} {o o₁ : O}
    (h : Move cfg o cfg') (hs : cfg o₁ = some .S) : cfg' o₁ = some .S := by
  cases h.2 o₁ with
  | inl same => rw [same]; exact hs
  | inr eq =>
    subst eq
    cases ostep_inv h.1 with
    | inl h1 => rw [hs] at h1; cases h1.1
    | inr h1 =>
      obtain ⟨a, b, ha, _, q⟩ := h1
      have e : some a = some Status.S := ha.symm.trans hs
      cases e
      cases q

/-- HOLDS. First Law as conservation: an arrived obligation never disappears. -/
theorem arrived_stays_arrived {O : Type} {cfg cfg' : O → Option Status} {o o₁ : O}
    (h : Move cfg o cfg') (ha : cfg o₁ ≠ none) : cfg' o₁ ≠ none := by
  cases h.2 o₁ with
  | inl same => rw [same]; exact ha
  | inr eq =>
    subst eq
    intro hn
    cases ostep_inv h.1 with
    | inl h1 => exact ha h1.1
    | inr h1 =>
      obtain ⟨a, b, _, hb, _⟩ := h1
      rw [hn] at hb
      cases hb

/-- HOLDS. Exogenous necessity, number-free: a constraint is either old or freshly arrived. -/
theorem constraint_only_from_fresh {O : Type} {cfg cfg' : O → Option Status} {o o₁ : O}
    (h : Move cfg o cfg') (hc : cfg' o₁ = some .C) : cfg o₁ = some .C ∨ cfg o₁ = none := by
  cases h.2 o₁ with
  | inl same => left; rw [← same]; exact hc
  | inr eq =>
    subst eq
    cases ostep_inv h.1 with
    | inl h1 => exact .inr h1.1
    | inr h1 =>
      obtain ⟨a, b, _, hb, q⟩ := h1
      have e : some b = some Status.C := hb.symm.trans hc
      cases e
      cases q

/-- BREAKS (v1 transducer). In this graph mismatch and flux can never become constraint,
    with or without a coupling. The v1 theorem "mismatch in one sector can pay for
    constraint in another" has no counterpart. -/
theorem mismatch_buys_nothing {O : Type} {cfg cfg' : O → Option Status} {o o₁ : O}
    (h : Move cfg o cfg') (hm : cfg o₁ = some .M ∨ cfg o₁ = some .J) : cfg' o₁ ≠ some .C := by
  intro hc
  cases constraint_only_from_fresh h hc with
  | inl h1 => cases hm with
    | inl h2 => rw [h1] at h2; cases h2
    | inr h2 => rw [h1] at h2; cases h2
  | inr h1 => cases hm with
    | inl h2 => rw [h1] at h2; cases h2
    | inr h2 => rw [h1] at h2; cases h2

/-- BREAKS (termination without finiteness). With infinitely many open obligations,
    a run with no fresh arrival goes on forever. `Nat` is used here only as an
    infinite index set for the counterexample. -/
def chain (n : Nat) : Nat → Option Status :=
  fun o => if o < n then some .J else some .M

theorem perpetual_quiet_run (n : Nat) :
    chain n n = some .M ∧ chain (n + 1) n = some .J ∧
    ∀ o', chain (n + 1) o' = chain n o' ∨ o' = n := by
  refine ⟨by simp [chain], by simp [chain], ?_⟩
  intro o'
  by_cases h1 : o' < n
  · left
    have h2 : o' < n + 1 := by omega
    simp [chain, h1, h2]
  · by_cases h3 : o' = n
    · right; exact h3
    · left
      have h2 : ¬ o' < n + 1 := by omega
      simp [chain, h1, h2]

/-! ## 2. `Next`, reachability and the three motions (deterministic step, no score) -/

inductive Reach {St : Type} (T : St → St) : St → St → Prop where
  | refl (s : St) : Reach T s s
  | step {s t : St} : Reach T (T s) t → Reach T s t

theorem reach_trans {St : Type} {T : St → St} {a b c : St}
    (h₁ : Reach T a b) (h₂ : Reach T b c) : Reach T a c := by
  induction h₁ with
  | refl _ => exact h₂
  | step _ ih => exact .step (ih h₂)

theorem reach_tail {St : Type} {T : St → St} {a b : St} (h : Reach T a b) :
    Reach T a (T b) := by
  induction h with
  | refl s => exact .step (.refl _)
  | step _ ih => exact .step ih

theorem reach_cases {St : Type} {T : St → St} {a b : St} (h : Reach T a b) :
    a = b ∨ Reach T (T a) b := by
  cases h with
  | refl => left; rfl
  | step h' => right; exact h'

/-- The orbit comes back to `s`. -/
def Returns {St : Type} (T : St → St) (s : St) : Prop := Reach T (T s) s

def Circulates {St : Type} (T : St → St) (s : St) : Prop := T s ≠ s ∧ Returns T s

/-- Reaches a state from which agreement holds for ever. -/
def Settles {St : Type} (T : St → St) (agree : St → Prop) (s : St) : Prop :=
  ∃ t, Reach T s t ∧ ∀ u, Reach T t u → agree u

/-- Never agrees and never comes back. -/
def Escapes {St : Type} (T : St → St) (agree : St → Prop) (s : St) : Prop :=
  ∀ t, Reach T s t → ¬ agree t ∧ ¬ Returns T t

theorem returns_next {St : Type} {T : St → St} {s : St} (h : Returns T s) :
    Returns T (T s) := by
  cases reach_cases h with
  | inl e =>
    show Reach T (T (T s)) (T s)
    have e2 : T (T s) = T s := congrArg T e
    rw [e2]; exact .refl _
  | inr h2 => exact reach_tail h2

theorem reach_back {St : Type} {T : St → St} {s t : St} (h : Reach T s t) :
    Returns T s → Reach T t s := by
  induction h with
  | refl s => intro _; exact .refl s
  | step _ ih =>
    intro hret
    exact reach_trans (ih (returns_next hret)) hret

/-- HOLDS. An orbit that returns and also settles agrees already at its start.
    So from a disagreeing start, Circulate and Settle exclude each other. -/
theorem circulate_and_settle_force_agreement {St : Type} {T : St → St} {agree : St → Prop}
    {s : St} (hc : Returns T s) (hs : Settles T agree s) : agree s := by
  obtain ⟨t, hst, hall⟩ := hs
  exact hall s (reach_back hst hc)

/-- HOLDS. Settle and Escape exclude each other. -/
theorem settle_not_escape {St : Type} {T : St → St} {agree : St → Prop} {s : St}
    (hs : Settles T agree s) : ¬ Escapes T agree s := by
  intro he
  obtain ⟨t, hst, hall⟩ := hs
  exact (he t hst).1 (hall t (.refl t))

/-- HOLDS. Circulate and Escape exclude each other. -/
theorem circulate_not_escape {St : Type} {T : St → St} {agree : St → Prop} {s : St}
    (hc : Circulates T s) : ¬ Escapes T agree s :=
  fun he => (he s (.refl s)).2 hc.2

theorem agree_spreads {St : Type} {T : St → St} {agree : St → Prop}
    (stable : ∀ s, agree s → agree (T s)) {s u : St} (h : Reach T s u) :
    agree s → agree u := by
  induction h with
  | refl _ => exact id
  | step _ ih => exact fun ha => ih (stable _ ha)

/-- HOLDS. "Contractive" without a score: if disagreeing steps cannot go on for ever,
    every start settles. Needs agreement to be decidable. -/
theorem descent_settles {St : Type} {T : St → St} {agree : St → Prop}
    [DecidablePred agree] (stable : ∀ s, agree s → agree (T s))
    (wf : WellFounded (fun b a : St => ¬ agree a ∧ b = T a)) (s : St) :
    Settles T agree s := by
  induction s using wf.induction with
  | _ s ih =>
    by_cases h : agree s
    · exact ⟨s, .refl s, fun u hu => agree_spreads stable hu h⟩
    · obtain ⟨t, hr, hall⟩ := ih (T s) ⟨h, rfl⟩
      exact ⟨t, .step hr, hall⟩

/-- BREAKS (claim "transitions have no way back"). A unit's inner state CAN return.
    Only the ledger statuses are one-way. -/
theorem unit_states_can_return : Circulates (fun b : Bool => !b) true :=
  ⟨by decide, .step (.refl true)⟩

/-! ## 3a. Cone and apex on a pointed order, no grid -/

structure Levels where
  P : Type
  le : P → P → Prop
  refl : ∀ x, le x x
  trans : ∀ {x y z}, le x y → le y z → le x z
  antisymm : ∀ {x y}, le x y → le y x → x = y
  pt : P

def Ext (Λ : Levels) (p : Λ.P × Λ.P) : Prop := p.1 ≠ Λ.pt ∧ Λ.le p.1 p.2
def Interior (Λ : Levels) (p : Λ.P × Λ.P) : Prop := Λ.le p.2 p.1 ∧ p.2 ≠ p.1
def Cone (Λ : Levels) (p : Λ.P × Λ.P) : Prop := Λ.le p.2 p.1

/-- HOLDS, given decidable sameness of levels. On the cone, the apex is the only point
    in neither field. The marked level does not have to be the least one. -/
theorem apex_unique (Λ : Levels) [DecidableEq Λ.P] (p : Λ.P × Λ.P) :
    (Cone Λ p ∧ ¬ Interior Λ p ∧ ¬ Ext Λ p) ↔ p = (Λ.pt, Λ.pt) := by
  obtain ⟨x, y⟩ := p
  constructor
  · intro ⟨hc, hni, hne⟩
    have hyx : y = x := by
      by_cases h : y = x
      · exact h
      · exact (hni ⟨hc, h⟩).elim
    subst hyx
    have hx : y = Λ.pt := by
      by_cases h : y = Λ.pt
      · exact h
      · exact (hne ⟨h, Λ.refl y⟩).elim
    subst hx
    rfl
  · intro h
    have hx : x = Λ.pt := congrArg Prod.fst h
    have hy : y = Λ.pt := congrArg Prod.snd h
    subst hx; subst hy
    exact ⟨Λ.refl _, fun hi => hi.2 rfl, fun he => he.1 rfl⟩

/-- HOLDS. Closing a strict step lands in the interior. Pure order. -/
theorem return_is_interior (Λ : Levels) (x y : Λ.P) (h : Ext Λ (x, y)) (hne : x ≠ y) :
    Interior Λ (y, x) ∧ ¬ Ext Λ (y, x) :=
  ⟨⟨h.2, hne⟩, fun hb => hne (Λ.antisymm h.2 hb.2)⟩

/-- A three-level order with a fork: `l` and `r` cannot be compared. -/
inductive Fork where
  | bot | l | r
  deriving DecidableEq

def Fork.le : Fork → Fork → Prop
  | .bot, _ => True
  | .l, .l => True
  | .r, .r => True
  | _, _ => False

def forkLevels : Levels where
  P := Fork
  le := Fork.le
  refl := by intro x; cases x <;> simp [Fork.le]
  trans := by intro x y z h1 h2; cases x <;> cases y <;> cases z <;> simp [Fork.le] at *
  antisymm := by intro x y h1 h2; cases x <;> cases y <;> simp [Fork.le] at *
  pt := .bot

/-- BREAKS (two-field cover). If levels fork, a pair can lie in neither field and still
    not be the apex. The two fields cover everything off the apex only for a chain. -/
theorem forked_pair_in_neither_field :
    ¬ Ext forkLevels (.l, .r) ∧ ¬ Interior forkLevels (.l, .r) ∧
    ((Fork.l, Fork.r) : Fork × Fork) ≠ (.bot, .bot) := by
  refine ⟨?_, ?_, by decide⟩
  · intro h; exact h.2
  · intro h; exact h.1

/-! ## 3c. Loop defects and potentials in a group, no integers -/

structure Grp where
  G : Type
  mul : G → G → G
  one : G
  inv : G → G
  assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  one_mul : ∀ a, mul one a = a
  inv_mul : ∀ a, mul (inv a) a = one
  mul_inv : ∀ a, mul a (inv a) = one

/-- HOLDS in every group. If every one-stop detour agrees with the direct step,
    a potential exists. -/
theorem flat_implies_potential (Γ : Grp) {V : Type} (α : V → V → Γ.G) (v₀ : V)
    (flat : ∀ x k y, Γ.mul (α x k) (α k y) = α x y) :
    ∃ φ : V → Γ.G, ∀ x y, α x y = Γ.mul (Γ.inv (φ x)) (φ y) := by
  refine ⟨fun v => α v₀ v, fun x y => ?_⟩
  show α x y = Γ.mul (Γ.inv (α v₀ x)) (α v₀ y)
  rw [← flat v₀ x y, ← Γ.assoc, Γ.inv_mul, Γ.one_mul]

/-- HOLDS in every group. A potential makes every detour agree. -/
theorem potential_implies_flat (Γ : Grp) {V : Type} (φ : V → Γ.G) (x k y : V) :
    Γ.mul (Γ.mul (Γ.inv (φ x)) (φ k)) (Γ.mul (Γ.inv (φ k)) (φ y)) =
      Γ.mul (Γ.inv (φ x)) (φ y) := by
  rw [Γ.assoc, ← Γ.assoc (φ k), Γ.mul_inv, Γ.one_mul]

/-- HOLDS in every group. Defects paste: (p over q) then (q over r) is (p over r). -/
theorem defect_pasting (Γ : Grp) (p q r : Γ.G) :
    Γ.mul (Γ.mul p (Γ.inv q)) (Γ.mul q (Γ.inv r)) = Γ.mul p (Γ.inv r) := by
  rw [Γ.assoc, ← Γ.assoc (Γ.inv q), Γ.inv_mul, Γ.one_mul]

/-- BREAKS (the 2×2 charge). In the two-element group, the alternating 2×2 table with a
    non-trivial entry has trivial row and column totals AND trivial charge.
    The v1 theorem "the charge is not zero" needs a group with no element of order 2 or 4. -/
theorem two_by_two_charge_dies_with_torsion :
    let m := true
    let t : Bool → Bool → Bool := fun _ _ => m      -- in this group, minus m is m
    m ≠ false ∧
    (Bool.xor (t false false) (t false true) = false) ∧
    (Bool.xor (t true false) (t true true) = false) ∧
    (Bool.xor (t false false) (t true false) = false) ∧
    (Bool.xor (t false true) (t true true) = false) ∧
    (Bool.xor (Bool.xor (t false false) (t false true))
              (Bool.xor (t true false) (t true true)) = false) := by
  decide

end BreakTests

#print axioms BreakTests.quiet_wellFounded
#print axioms BreakTests.finite_ledger_wellFounded
#print axioms BreakTests.slack_is_a_trap
#print axioms BreakTests.arrived_stays_arrived
#print axioms BreakTests.constraint_only_from_fresh
#print axioms BreakTests.mismatch_buys_nothing
#print axioms BreakTests.perpetual_quiet_run
#print axioms BreakTests.circulate_and_settle_force_agreement
#print axioms BreakTests.settle_not_escape
#print axioms BreakTests.circulate_not_escape
#print axioms BreakTests.descent_settles
#print axioms BreakTests.unit_states_can_return
#print axioms BreakTests.apex_unique
#print axioms BreakTests.return_is_interior
#print axioms BreakTests.forked_pair_in_neither_field
#print axioms BreakTests.flat_implies_potential
#print axioms BreakTests.potential_implies_flat
#print axioms BreakTests.defect_pasting
#print axioms BreakTests.two_by_two_charge_dies_with_torsion
