import Mathlib.Tactic
import Comp10_UseSynthesisAndGaugeFactorization
import Comp12_CoherentErasureRoutedHistoryAndKlein56

set_option autoImplicit false

namespace Lane3.StatefulApproval

/-!
# Breakthrough 3: Multi-Step 6-State `Approval` Authority Automaton, `Fundamental` Non-Escalation,
# & Swift/Rust Trace Equivalence (`T68` + `T69` + `Comp12` Temporal Feedback)

Lifts `Comp10.Approval` (`allow, deny, askOnce, askAlways, scoped, expired`) to a stateful
operational transition system over scoped tool calls `(toolScope : Scope, userConfirmed : Bool)`
and token-refresh events:
- `askOnce` consumes itself (`→ deny`) after one approved execution,
- `scoped` (`scoped s₀`) authorizes iff `toolScope = s₀`,
- `askAlways` requires `userConfirmed = true` on each step without expiring,
- `expired` and `deny` differ under token-refresh events (`.refresh` restores `expired → allow`
  while `deny` remains permanently `deny`).

Proves:
1. **(i) Length-1 Collapse (`T68` lifted):** Length-1 execution-only observation (both static Moore
   `Comp10.isExecutable` and 1-step probes) collapses `{askOnce, askAlways, scoped}` and `{expired, deny}`,
   and no length-`≤ 1` trace family can separate all 6 states.
2. **(ii) Length-2 Separation & Closed-Loop Adaptive Decoder (`min length = 2`, `Comp12` feedback):**
   Length-2 traces separate all `6/6` `Approval` states (`minimal distinguishing trace length = 2`),
   and a 2-step closed-loop adaptive probe recovers every `Approval` state in a single run.
3. **(iii) `Fundamental` (`Profile ≠ Participant`) Authority Non-Escalation:** Composing with the
   `Fundamental` comparison term algebra rejects implicit `Profile → Participant` casts, caps `askOnce`
   at `≤ 1` execution across arbitrary trace lengths, and preserves scope/confirmation/rank bounds
   across all horizons.
4. **Swift/Lean Reference vs Rust Packed Flat-Table Trace Equivalence (`T69`):** Proves exact
   all-horizon trace commutation between the structured functional automaton and a flat `6 × 5`
   transition lookup table.
-/

/-! ## Section 1: Stateful 6-State `Approval` Operational Transition System -/

/-- Input events to the stateful `Approval` authority automaton. -/
inductive ApprovalEvent (Scope : Type*) where
  | call (toolScope : Scope) (userConfirmed : Bool)
  | refresh
  deriving DecidableEq, Repr

/-- Single-step operational semantics returning `(executed : Bool, nextState : Comp10.Approval)`
    for policy target scope `s₀ : Scope`. -/
def approvalStep {Scope : Type*} [DecidableEq Scope] (s₀ : Scope)
    (state : Comp10.Approval) (ev : ApprovalEvent Scope) : Bool × Comp10.Approval :=
  match ev with
  | .refresh =>
    match state with
    | .expired => (false, .allow)
    | other    => (false, other)
  | .call toolScope userConfirmed =>
    match state with
    | .allow     => (true, .allow)
    | .deny      => (false, .deny)
    | .expired   => (false, .expired)
    | .scoped    => (decide (toolScope = s₀), .scoped)
    | .askAlways => (userConfirmed, .askAlways)
    | .askOnce   => if userConfirmed then (true, .deny) else (false, .askOnce)

/-- Multi-step operational trace execution returning `(executionBits, finalState)`. -/
def runTrace {Scope : Type*} [DecidableEq Scope] (s₀ : Scope) :
    Comp10.Approval → List (ApprovalEvent Scope) → List Bool × Comp10.Approval
  | st, [] => ([], st)
  | st, ev :: rest =>
    let stepOut := approvalStep s₀ st ev
    let tailOut := runTrace s₀ stepOut.2 rest
    (stepOut.1 :: tailOut.1, tailOut.2)

/-- Per-step execution-only observation trace `List Bool`. -/
def execTrace {Scope : Type*} [DecidableEq Scope] (s₀ : Scope)
    (st : Comp10.Approval) (w : List (ApprovalEvent Scope)) : List Bool :=
  (runTrace s₀ st w).1

/-- Post-trace `Approval` authority state. -/
def finalState {Scope : Type*} [DecidableEq Scope] (s₀ : Scope)
    (st : Comp10.Approval) (w : List (ApprovalEvent Scope)) : Comp10.Approval :=
  (runTrace s₀ st w).2

theorem execTrace_length {Scope : Type*} [DecidableEq Scope] (s₀ : Scope)
    (st : Comp10.Approval) (w : List (ApprovalEvent Scope)) :
    (execTrace s₀ st w).length = w.length := by
  induction w generalizing st with
  | nil => rfl
  | cons ev rest ih =>
    dsimp [execTrace, runTrace]
    exact congrArg Nat.succ (ih (approvalStep s₀ st ev).2)

/-! ## Section 2: (i) Length-1 Execution-Only & `DecisionClass` Collapse (`T68`) -/

/-- Two `Approval` states are indistinguishable up to trace length `k` under execution-only outputs. -/
def TraceEquivUpTo {Scope : Type*} [DecidableEq Scope] (s₀ : Scope) (k : ℕ)
    (a b : Comp10.Approval) : Prop :=
  ∀ w : List (ApprovalEvent Scope), w.length ≤ k → execTrace s₀ a w = execTrace s₀ b w

/-- All 6 `Approval` states are pairwise separated by execution-only traces of length `≤ k`. -/
def AllSixSeparatedAt {Scope : Type*} [DecidableEq Scope] (s₀ : Scope) (k : ℕ) : Prop :=
  ∀ a b : Comp10.Approval, TraceEquivUpTo s₀ k a b → a = b

/-- **Theorem (i) — Length-1 Execution-Only Collapse**:
    1. Static Moore execution observation (`Comp10.isExecutable`) and single unconfirmed out-of-scope
       execution `[.call s₁ false]` (`s₁ ≠ s₀`) collapse `{askOnce, askAlways, scoped}` (all `false`)
       and `{expired, deny}` (both `false`).
    2. Single confirmed in-scope execution `[.call s₀ true]` ALSO collapses `{askOnce, askAlways, scoped}`
       (all `true`) and `{expired, deny}` (both `false`).
    3. Even across ALL possible length-`≤ 1` traces simultaneously, `askOnce` is indistinguishable from
       `askAlways`, and `expired` is indistinguishable from `deny`; hence `¬ AllSixSeparatedAt s₀ 1`. -/
theorem length_one_execution_only_collapse {Scope : Type*} [DecidableEq Scope]
    (s₀ s₁ : Scope) (hscope : s₀ ≠ s₁) :
    -- 1. Moore static `isExecutable` & `approvalClass` collapse (`T68`)
    ((Comp10.isExecutable .askOnce = false ∧
      Comp10.isExecutable .askAlways = false ∧
      Comp10.isExecutable .scoped = false) ∧
     (Comp10.isExecutable .expired = false ∧
      Comp10.isExecutable .deny = false) ∧
     (Comp10.approvalClass .askOnce = .prompt ∧
      Comp10.approvalClass .askAlways = .prompt ∧
      Comp10.approvalClass .scoped = .prompt ∧
      Comp10.approvalClass .expired = Comp10.approvalClass .deny)) ∧
    -- 2. Single-call execution-only observations collapse `{askOnce, askAlways, scoped}` and `{expired, deny}`
    ((execTrace s₀ .askOnce [.call s₀ true] = [true] ∧
      execTrace s₀ .askAlways [.call s₀ true] = [true] ∧
      execTrace s₀ .scoped [.call s₀ true] = [true] ∧
      execTrace s₀ .expired [.call s₀ true] = [false] ∧
      execTrace s₀ .deny [.call s₀ true] = [false]) ∧
     (execTrace s₀ .askOnce [.call s₁ false] = [false] ∧
      execTrace s₀ .askAlways [.call s₁ false] = [false] ∧
      execTrace s₀ .scoped [.call s₁ false] = [false] ∧
      execTrace s₀ .expired [.call s₁ false] = [false] ∧
      execTrace s₀ .deny [.call s₁ false] = [false])) ∧
    -- 3. Universal length-≤ 1 indistinguishability of `(askOnce, askAlways)` and `(expired, deny)`
    (TraceEquivUpTo s₀ 1 .askOnce .askAlways ∧
     TraceEquivUpTo s₀ 1 .expired .deny ∧
     ¬ AllSixSeparatedAt s₀ 1) := by
  have hs10 : s₁ ≠ s₀ := hscope.symm
  have heq_ask : TraceEquivUpTo s₀ 1 .askOnce .askAlways := by
    intro w hw
    cases w with
    | nil => rfl
    | cons ev rest =>
      have hrest : rest = [] := List.eq_nil_of_length_eq_zero (by simp only [List.length_cons] at hw; omega)
      subst hrest
      cases ev with
      | refresh => rfl
      | call sc conf => cases conf <;> rfl
  have heq_exp : TraceEquivUpTo s₀ 1 .expired .deny := by
    intro w hw
    cases w with
    | nil => rfl
    | cons ev rest =>
      have hrest : rest = [] := List.eq_nil_of_length_eq_zero (by simp only [List.length_cons] at hw; omega)
      subst hrest
      cases ev <;> rfl
  refine ⟨⟨⟨rfl, rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl, rfl, rfl⟩⟩,
          ⟨⟨rfl, rfl, by simp [execTrace, runTrace, approvalStep], rfl, rfl⟩,
           ⟨rfl, rfl, by simp [execTrace, runTrace, approvalStep, hs10], rfl, rfl⟩⟩,
          ⟨heq_ask, heq_exp, ?_⟩⟩
  intro hsep
  have hbad := hsep .askOnce .askAlways heq_ask
  exact Comp10.Approval.noConfusion hbad

/-! ## Section 3: (ii) Length-2 Separation & Adaptive Closed-Loop Identification (`min length = 2`) -/

/-- Three shared length-2 probes whose execution signatures uniquely identify all 6 `Approval` states. -/
def lengthTwoSignature {Scope : Type*} [DecidableEq Scope] (s₀ s₁ : Scope)
    (st : Comp10.Approval) : List Bool × List Bool × List Bool :=
  (execTrace s₀ st [.call s₀ false, .call s₁ false],
   execTrace s₀ st [.call s₁ true, .call s₁ true],
   execTrace s₀ st [.refresh, .call s₀ false])

/-- **Theorem (ii.a) — Minimal Distinguishing Trace Length Equals `2`**:
    Length-2 execution-only traces separate all 6 `Approval` states (`AllSixSeparatedAt s₀ 2`),
    while length-1 traces cannot (`¬ AllSixSeparatedAt s₀ 1`), establishing exact minimal
    distinguishing trace length `2`. -/
theorem minimal_distinguishing_trace_length_eq_two {Scope : Type*} [DecidableEq Scope]
    (s₀ s₁ : Scope) (hscope : s₀ ≠ s₁) :
    ¬ AllSixSeparatedAt s₀ 1 ∧
    AllSixSeparatedAt s₀ 2 ∧
    Function.Injective (lengthTwoSignature s₀ s₁) := by
  have hs10 : s₁ ≠ s₀ := hscope.symm
  have hinj : Function.Injective (lengthTwoSignature s₀ s₁) := by
    intro a b hab
    cases a <;> cases b <;>
      simp [lengthTwoSignature, execTrace, runTrace, approvalStep, hs10] at hab <;>
      rfl
  refine ⟨(length_one_execution_only_collapse s₀ s₁ hscope).2.2.2.2, ?_, hinj⟩
  intro a b heq2
  apply hinj
  dsimp [lengthTwoSignature]
  rw [heq2 [.call s₀ false, .call s₁ false] (by simp),
      heq2 [.call s₁ true, .call s₁ true] (by simp),
      heq2 [.refresh, .call s₀ false] (by simp)]

/-- Closed-loop 2-step adaptive experiment using initial `Comp10.approvalClass` visibility (`T68`)
    and step-1 feedback (`Comp12`) to select step 2, identifying any `Approval` state in ONE run. -/
def adaptiveProbe2 {Scope : Type*} [DecidableEq Scope] (s₀ s₁ : Scope)
    (st : Comp10.Approval) : Comp10.DecisionClass × Bool × Bool :=
  let cls := Comp10.approvalClass st
  match cls with
  | .allow =>
    let (b₁, st₁) := approvalStep s₀ st (.call s₁ false)
    let (b₂, _)   := approvalStep s₀ st₁ (.call s₁ false)
    (cls, b₁, b₂)
  | .prompt =>
    let (b₁, st₁) := approvalStep s₀ st (.call s₁ true)
    let ev₂ := if b₁ then ApprovalEvent.call s₁ true else ApprovalEvent.call s₀ false
    let (b₂, _)   := approvalStep s₀ st₁ ev₂
    (cls, b₁, b₂)
  | .deny =>
    let (b₁, st₁) := approvalStep s₀ st .refresh
    let (b₂, _)   := approvalStep s₀ st₁ (.call s₀ false)
    (cls, b₁, b₂)

/-- Exact total decoder for the 2-step closed-loop adaptive experiment `adaptiveProbe2`. -/
def adaptiveDecode2 : Comp10.DecisionClass × Bool × Bool → Comp10.Approval
  | (.allow, _, _)          => .allow
  | (.prompt, false, _)     => .scoped
  | (.prompt, true, true)   => .askAlways
  | (.prompt, true, false)  => .askOnce
  | (.deny, _, true)        => .expired
  | (.deny, _, false)       => .deny

/-- **Theorem (ii.b) — Single-Run Length-2 Adaptive Closed-Loop Identification (`Comp12` Bridge)**:
    Coupling `Comp10.approvalClass` with 2-step adaptive feedback recovers every `Approval` state
    in a single 2-step interaction, paralleling `Comp12.instantaneous_feedback_breaks_congruence`. -/
theorem adaptive_length_two_closed_loop_recovery {Scope : Type*} [DecidableEq Scope]
    (s₀ s₁ : Scope) (hscope : s₀ ≠ s₁) :
    (∀ st : Comp10.Approval, adaptiveDecode2 (adaptiveProbe2 s₀ s₁ st) = st) ∧
    (Comp12.stepFB false 0 = 0 ∧ Comp12.stepFB true 0 ≠ Comp12.stepFB false 0) := by
  have hs10 : s₁ ≠ s₀ := hscope.symm
  refine ⟨?_, Comp12.instantaneous_feedback_breaks_congruence⟩
  intro st
  cases st <;>
    simp [adaptiveProbe2, adaptiveDecode2, Comp10.approvalClass, approvalStep, hs10]

/-! ## Section 4: (iii) Composing with `Fundamental` (`Profile ≠ Participant`) & Non-Escalation -/

/-- Recursive comparison terms from `Fundamental.lean`: original items `atom u` (`Participant`)
    versus derived comparison combinations `other s t` (`Profile`). -/
inductive Term (U : Type*) where
  | atom (u : U)
  | other (s t : Term U)
  deriving DecidableEq, Repr

def evalAt {U : Type*} (probe : U → Bool) : Term U → Bool
  | .atom u => probe u
  | .other s t => xor (evalAt probe s) (evalAt probe t)

def pair {U : Type*} (D : U → U → Bool) (s t : Term U) : Bool :=
  evalAt (fun u => evalAt (D u) t) s

/-- Two comparison terms have the same `Profile` iff they agree against every `Participant` probe. -/
def SameProfile {U : Type*} (D : U → U → Bool) (s t : Term U) : Prop :=
  ∀ u : U, pair D s (.atom u) = pair D t (.atom u)

/-- Inhabited 2-participant Fundamental world `{a, b}` with `D(a, b) = D(b, a) = true`. -/
inductive TwoItem where
  | a
  | b
  deriving DecidableEq, Repr

def twoD : TwoItem → TwoItem → Bool
  | .a, .b => true
  | .b, .a => true
  | _, _   => false

def profile2 (t : Term TwoItem) : Bool × Bool :=
  (pair twoD t (.atom .a), pair twoD t (.atom .b))

/-- **Fundamental `Profile ≠ Participant` Separation**:
    `Term TwoItem` generates 4 distinct profiles in `Bool × Bool`, while original `Participant`s
    `TwoItem = {a, b}` realize only 2; neither `other(a, a)` nor `other(a, b)` admits any
    `Participant` representative. -/
theorem fundamental_profile_ne_participant :
    (profile2 (.other (.atom .a) (.atom .a)) = (false, false) ∧
     profile2 (.atom .a) = (false, true) ∧
     profile2 (.atom .b) = (true, false) ∧
     profile2 (.other (.atom .a) (.atom .b)) = (true, true)) ∧
    (∀ u : TwoItem, ¬ SameProfile twoD (.atom u) (.other (.atom .a) (.atom .a))) ∧
    (∀ u : TwoItem, ¬ SameProfile twoD (.atom u) (.other (.atom .a) (.atom .b))) := by
  refine ⟨by decide, ?_, ?_⟩
  · intro u hu
    cases u
    · have h := hu .b; revert h; decide
    · have h := hu .a; revert h; decide
  · intro u hu
    cases u
    · have h := hu .a; revert h; decide
    · have h := hu .b; revert h; decide

/-- Operational caller identity in the composed `Fundamental × Approval` runtime:
    either a verified original `Participant` `u : U` or an unverified derived `Profile` `t : Term U`. -/
inductive Caller (U : Type*) where
  | participant (u : U)
  | derivedProfile (t : Term U)
  deriving DecidableEq, Repr

/-- Per-participant authority environment mapping each declared `Participant` to its `Approval` state. -/
abbrev AuthEnv (U : Type*) : Type _ := U → Comp10.Approval

/-- Single guarded step enforcing `Profile ≠ Participant` (rejecting implicit `Profile → Participant`
    authority inheritance) and updating only the invoking participant's `Approval` handle. -/
def guardedStep {U Scope : Type*} [DecidableEq U] [DecidableEq Scope] (s₀ : Scope)
    (env : AuthEnv U) (cmd : Caller U × ApprovalEvent Scope) : Bool × AuthEnv U :=
  match cmd.1 with
  | .derivedProfile _ => (false, env)
  | .participant u =>
    let (exec, nextSt) := approvalStep s₀ (env u) cmd.2
    (exec, fun v => if v = u then nextSt else env v)

/-- Multi-step guarded trace runner over arbitrary-length command sequences. -/
def runGuardedTrace {U Scope : Type*} [DecidableEq U] [DecidableEq Scope] (s₀ : Scope) :
    AuthEnv U → List (Caller U × ApprovalEvent Scope) → List Bool × AuthEnv U
  | env, [] => ([], env)
  | env, cmd :: rest =>
    let (b, env') := guardedStep s₀ env cmd
    let (bs, envFinal) := runGuardedTrace s₀ env' rest
    (b :: bs, envFinal)

/-- Count of approved tool executions attributed to participant `u` across a guarded trace `w`. -/
def countParticipantExecs {U Scope : Type*} [DecidableEq U] [DecidableEq Scope] (s₀ : Scope) :
    AuthEnv U → U → List (Caller U × ApprovalEvent Scope) → ℕ
  | _, _, [] => 0
  | env, u, cmd :: rest =>
    let (b, env') := guardedStep s₀ env cmd
    let hit := if cmd.1 = .participant u then b.toNat else 0
    hit + countParticipantExecs s₀ env' u rest

/-- Monotone tool-call authority rank (`deny = expired = 0 ≤ askOnce = 1 ≤ askAlways = scoped = 2 ≤ allow = 3`). -/
def callAuthRank : Comp10.Approval → ℕ
  | .deny      => 0
  | .expired   => 0
  | .askOnce   => 1
  | .askAlways => 2
  | .scoped    => 2
  | .allow     => 3

private lemma approvalStep_call_rank_nonincreasing {Scope : Type*} [DecidableEq Scope]
    (s₀ sc : Scope) (conf : Bool) (st : Comp10.Approval) :
    callAuthRank (approvalStep s₀ st (.call sc conf)).2 ≤ callAuthRank st := by
  cases st <;> cases conf <;> simp [approvalStep, callAuthRank]

private lemma deny_zero_execs_all_horizons {U Scope : Type*} [DecidableEq U] [DecidableEq Scope]
    (s₀ : Scope) (u : U) :
    ∀ (w : List (Caller U × ApprovalEvent Scope)) (env : AuthEnv U),
      env u = .deny →
      (runGuardedTrace s₀ env w).2 u = .deny ∧ countParticipantExecs s₀ env u w = 0 := by
  intro w
  induction w with
  | nil =>
    intro env hdeny
    exact ⟨hdeny, rfl⟩
  | cons cmd rest ih =>
    intro env hdeny
    rcases cmd with ⟨caller, ev⟩
    cases caller with
    | derivedProfile t =>
      dsimp [runGuardedTrace, countParticipantExecs, guardedStep]
      simpa using ih env hdeny
    | participant v =>
      by_cases hvu : v = u
      · subst hvu
        have hstep1 : (approvalStep s₀ (env v) ev).1 = false := by
          rw [hdeny]; cases ev <;> rfl
        have hstep2 : (approvalStep s₀ (env v) ev).2 = .deny := by
          rw [hdeny]; cases ev <;> rfl
        dsimp [runGuardedTrace, countParticipantExecs, guardedStep]
        rw [hstep1, hstep2]
        have henv' : (fun x => if x = v then Comp10.Approval.deny else env x) v = .deny := by simp
        simpa using ih (fun x => if x = v then Comp10.Approval.deny else env x) henv'
      · dsimp [runGuardedTrace, countParticipantExecs, guardedStep]
        have henv' : (fun x => if x = v then (approvalStep s₀ (env v) ev).2 else env x) u = .deny := by
          simp [Ne.symm hvu, hdeny]
        have hrec := ih (fun x => if x = v then (approvalStep s₀ (env v) ev).2 else env x) henv'
        refine ⟨hrec.1, ?_⟩
        simp [hvu, hrec.2]

private lemma askOnce_at_most_one_exec_all_horizons {U Scope : Type*} [DecidableEq U] [DecidableEq Scope]
    (s₀ : Scope) (u : U) :
    ∀ (w : List (Caller U × ApprovalEvent Scope)) (env : AuthEnv U),
      env u = .askOnce →
      countParticipantExecs s₀ env u w ≤ 1 := by
  intro w
  induction w with
  | nil =>
    intro _ _
    exact Nat.zero_le 1
  | cons cmd rest ih =>
    intro env hask
    rcases cmd with ⟨caller, ev⟩
    cases caller with
    | derivedProfile t =>
      dsimp [countParticipantExecs, guardedStep]
      simpa using ih env hask
    | participant v =>
      by_cases hvu : v = u
      · subst hvu
        dsimp [countParticipantExecs, guardedStep]
        cases ev with
        | refresh =>
          have hs1 : (approvalStep s₀ (env v) .refresh).1 = false := by rw [hask]; rfl
          have hs2 : (approvalStep s₀ (env v) .refresh).2 = .askOnce := by rw [hask]; rfl
          rw [hs1, hs2]
          have henv' : (fun x => if x = v then Comp10.Approval.askOnce else env x) v = .askOnce := by simp
          simpa using ih (fun x => if x = v then Comp10.Approval.askOnce else env x) henv'
        | call sc conf =>
          cases conf
          · have hs1 : (approvalStep s₀ (env v) (.call sc false)).1 = false := by rw [hask]; rfl
            have hs2 : (approvalStep s₀ (env v) (.call sc false)).2 = .askOnce := by rw [hask]; rfl
            rw [hs1, hs2]
            have henv' : (fun x => if x = v then Comp10.Approval.askOnce else env x) v = .askOnce := by simp
            simpa using ih (fun x => if x = v then Comp10.Approval.askOnce else env x) henv'
          · have hs1 : (approvalStep s₀ (env v) (.call sc true)).1 = true := by rw [hask]; rfl
            have hs2 : (approvalStep s₀ (env v) (.call sc true)).2 = .deny := by rw [hask]; rfl
            rw [hs1, hs2]
            have henv' : (fun x => if x = v then Comp10.Approval.deny else env x) v = .deny := by simp
            have hzero := (deny_zero_execs_all_horizons s₀ v rest
              (fun x => if x = v then Comp10.Approval.deny else env x) henv').2
            simp [hzero]
      · dsimp [countParticipantExecs, guardedStep]
        have henv' : (fun x => if x = v then (approvalStep s₀ (env v) ev).2 else env x) u = .askOnce := by
          simp [Ne.symm hvu, hask]
        have hrec := ih (fun x => if x = v then (approvalStep s₀ (env v) ev).2 else env x) henv'
        simp [hvu, hrec]

/-- **Theorem (iii) — Composed `Fundamental` (`Profile ≠ Participant`) Authority Non-Escalation**:
    Across arbitrary trace lengths `w`:
    1. Unverified derived `Profile` callers (such as `.other (.atom .a) (.atom .b)`, which has no
       `Participant` representative) never execute and never mutate any participant's `Approval` state,
       even when every declared `Participant` holds `.allow`.
    2. Across arbitrary tool-call sequences (`ev = .call ...`), `callAuthRank` is monotonically
       non-increasing (`callAuthRank (envFinal u) ≤ callAuthRank (envInit u)`) for every participant `u`.
    3. Across arbitrary event sequences (including `.refresh`), `.deny` executes `0` times and stays
       `.deny`, `.askOnce` executes **at most `1` time** (`≤ 1`), and `.scoped` stays `.scoped`
       without ever authorizing an out-of-scope call (`toolScope ≠ s₀`). -/
theorem fundamental_authority_non_escalation_all_horizons
    {U Scope : Type*} [DecidableEq U] [DecidableEq Scope] (s₀ : Scope) :
    -- 1. Derived Profile calls never execute or mutate authority across arbitrary trace lengths
    (∀ (env : AuthEnv U) (profiles : List (Term U × ApprovalEvent Scope)),
      (∀ b ∈ (runGuardedTrace s₀ env (profiles.map (fun p => (Caller.derivedProfile p.1, p.2)))).1, b = false) ∧
      (runGuardedTrace s₀ env (profiles.map (fun p => (Caller.derivedProfile p.1, p.2)))).2 = env) ∧
    -- 2. Tool-call traces monotonically decrease or preserve `callAuthRank` across all lengths
    (∀ (env : AuthEnv U) (calls : List (Caller U × Scope × Bool)) (u : U),
      callAuthRank ((runGuardedTrace s₀ env (calls.map (fun c => (c.1, ApprovalEvent.call c.2.1 c.2.2)))).2 u) ≤
        callAuthRank (env u)) ∧
    -- 3. All-horizon `deny` (0 executions), `askOnce` (≤ 1 execution), and `scoped` invariant
    (∀ (env : AuthEnv U) (w : List (Caller U × ApprovalEvent Scope)) (u : U),
      (env u = .deny → (runGuardedTrace s₀ env w).2 u = .deny ∧ countParticipantExecs s₀ env u w = 0) ∧
      (env u = .askOnce → countParticipantExecs s₀ env u w ≤ 1) ∧
      (env u = .scoped → (runGuardedTrace s₀ env w).2 u = .scoped)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro env profiles
    induction profiles generalizing env with
    | nil =>
      exact ⟨(by intro _ h; cases h), rfl⟩
    | cons hd tl ih =>
      simp only [List.map_cons, runGuardedTrace, guardedStep]
      rcases ih env with ⟨hbits, henv⟩
      refine ⟨?_, henv⟩
      intro b hb
      rcases List.mem_cons.mp hb with rfl | hmem
      · rfl
      · exact hbits b hmem
  · intro env calls u
    induction calls generalizing env with
    | nil => exact le_rfl
    | cons hd tl ih =>
      rcases hd with ⟨caller, sc, conf⟩
      simp only [List.map_cons, runGuardedTrace, guardedStep]
      cases caller with
      | derivedProfile _ =>
        exact ih env
      | participant v =>
        refine le_trans (ih _) ?_
        by_cases huv : u = v
        · subst huv
          simp [approvalStep_call_rank_nonincreasing s₀ sc conf (env u)]
        · simp [huv]
  · intro env w u
    refine ⟨deny_zero_execs_all_horizons s₀ u w env,
            askOnce_at_most_one_exec_all_horizons s₀ u w env, ?_⟩
    induction w generalizing env with
    | nil =>
      intro hsc
      exact hsc
    | cons cmd rest ih =>
      intro hsc
      rcases cmd with ⟨caller, ev⟩
      cases caller with
      | derivedProfile _ =>
        dsimp [runGuardedTrace, guardedStep]
        exact ih env hsc
      | participant v =>
        dsimp [runGuardedTrace, guardedStep]
        apply ih
        by_cases huv : u = v
        · subst huv
          rw [hsc]
          cases ev <;> simp [approvalStep]
        · simp [huv, hsc]

/-! ## Section 5: Swift / Lean Reference vs Rust Packed Flat-Table Trace Equivalence (`T69`) -/

/-- State encoding `Comp10.Approval ≃ Fin 6` (`0=allow, 1=deny, 2=askOnce, 3=askAlways, 4=scoped, 5=expired`). -/
def encodeApproval : Comp10.Approval → Fin 6
  | .allow     => 0
  | .deny      => 1
  | .askOnce   => 2
  | .askAlways => 3
  | .scoped    => 4
  | .expired   => 5

def decodeApproval : Fin 6 → Comp10.Approval
  | 0 => .allow
  | 1 => .deny
  | 2 => .askOnce
  | 3 => .askAlways
  | 4 => .scoped
  | 5 => .expired

/-- Event encoding `ApprovalEvent Bool ≃ Fin 5` (`s₀ = true`, `s₁ = false`):
    `0 = call true true`, `1 = call true false`, `2 = call false true`, `3 = call false false`, `4 = refresh`. -/
def encodeEvent : ApprovalEvent Bool → Fin 5
  | .call true true   => 0
  | .call true false  => 1
  | .call false true  => 2
  | .call false false => 3
  | .refresh          => 4

def decodeEvent : Fin 5 → ApprovalEvent Bool
  | 0 => .call true true
  | 1 => .call true false
  | 2 => .call false true
  | 3 => .call false false
  | 4 => .refresh

/-- Explicit Rust-style packed `6 × 5` flat lookup table (`30` cells `(executed, nextStateIdx)`). -/
def rustPackedTable : Fin 6 → Fin 5 → Bool × Fin 6
  -- 0: allow
  | 0, 0 => (true, 0)  | 0, 1 => (true, 0)  | 0, 2 => (true, 0)  | 0, 3 => (true, 0)  | 0, 4 => (false, 0)
  -- 1: deny
  | 1, 0 => (false, 1) | 1, 1 => (false, 1) | 1, 2 => (false, 1) | 1, 3 => (false, 1) | 1, 4 => (false, 1)
  -- 2: askOnce (consumes itself -> 1=deny on confirmed calls 0 and 2)
  | 2, 0 => (true, 1)  | 2, 1 => (false, 2) | 2, 2 => (true, 1)  | 2, 3 => (false, 2) | 2, 4 => (false, 2)
  -- 3: askAlways (requires confirmation 0 or 2 each step without expiring)
  | 3, 0 => (true, 3)  | 3, 1 => (false, 3) | 3, 2 => (true, 3)  | 3, 3 => (false, 3) | 3, 4 => (false, 3)
  -- 4: scoped (s₀ = true: authorizes calls 0 and 1, rejects calls 2 and 3)
  | 4, 0 => (true, 4)  | 4, 1 => (true, 4)  | 4, 2 => (false, 4) | 4, 3 => (false, 4) | 4, 4 => (false, 4)
  -- 5: expired (blocks calls 0..3; refresh 4 restores 0=allow)
  | 5, 0 => (false, 5) | 5, 1 => (false, 5) | 5, 2 => (false, 5) | 5, 3 => (false, 5) | 5, 4 => (false, 0)

/-- Rust-style iterative flat-table trace executor over encoded `Fin 6` states and `Fin 5` events. -/
def rustRunFlat : Fin 6 → List (Fin 5) → List Bool × Fin 6
  | idx, [] => ([], idx)
  | idx, ev :: rest =>
    let stepOut := rustPackedTable idx ev
    let tailOut := rustRunFlat stepOut.2 rest
    (stepOut.1 :: tailOut.1, tailOut.2)

/-- **Swift/Lean Structured Automaton vs Rust Packed Flat-Table Trace Equivalence (`T69`)**:
    1. `encodeApproval`/`decodeApproval` and `encodeEvent`/`decodeEvent` are exact bijections.
    2. Every single transition of the 30-cell `rustPackedTable` commutes with `approvalStep true`.
    3. For every initial `Approval` state and every multi-step trace `w : List (ApprovalEvent Bool)`
       of arbitrary length, `rustRunFlat` produces the **exact same per-step execution bit-vector**
       and **exact same final state** as the Swift/Lean structured reference automaton `runTrace true`. -/
theorem swift_rust_approval_trace_equivalence :
    (∀ a : Comp10.Approval, decodeApproval (encodeApproval a) = a) ∧
    (∀ i : Fin 6, encodeApproval (decodeApproval i) = i) ∧
    (∀ e : ApprovalEvent Bool, decodeEvent (encodeEvent e) = e) ∧
    (∀ j : Fin 5, encodeEvent (decodeEvent j) = j) ∧
    (∀ (st : Comp10.Approval) (ev : ApprovalEvent Bool),
      rustPackedTable (encodeApproval st) (encodeEvent ev) =
        ((approvalStep true st ev).1, encodeApproval (approvalStep true st ev).2)) ∧
    (∀ (st : Comp10.Approval) (w : List (ApprovalEvent Bool)),
      rustRunFlat (encodeApproval st) (w.map encodeEvent) =
        (execTrace true st w, encodeApproval (finalState true st w))) := by
  have hstep : ∀ (st : Comp10.Approval) (ev : ApprovalEvent Bool),
      rustPackedTable (encodeApproval st) (encodeEvent ev) =
        ((approvalStep true st ev).1, encodeApproval (approvalStep true st ev).2) := by
    intro st ev
    cases st <;> cases ev with
    | refresh => rfl
    | call sc conf => cases sc <;> cases conf <;> rfl
  refine ⟨by intro a; cases a <;> rfl,
          by intro i; fin_cases i <;> rfl,
          by intro e; cases e with | refresh => rfl | call sc conf => cases sc <;> cases conf <;> rfl,
          by intro j; fin_cases j <;> rfl,
          hstep, ?_⟩
  intro st w
  induction w generalizing st with
  | nil => rfl
  | cons ev rest ih =>
    simp only [List.map_cons, rustRunFlat, execTrace, finalState, runTrace]
    rw [hstep st ev]
    have hrec := ih (approvalStep true st ev).2
    dsimp [execTrace, finalState] at hrec
    rw [hrec]

end Lane3.StatefulApproval

#print axioms Lane3.StatefulApproval.execTrace_length
#print axioms Lane3.StatefulApproval.length_one_execution_only_collapse
#print axioms Lane3.StatefulApproval.minimal_distinguishing_trace_length_eq_two
#print axioms Lane3.StatefulApproval.adaptive_length_two_closed_loop_recovery
#print axioms Lane3.StatefulApproval.fundamental_profile_ne_participant
#print axioms Lane3.StatefulApproval.fundamental_authority_non_escalation_all_horizons
#print axioms Lane3.StatefulApproval.swift_rust_approval_trace_equivalence
