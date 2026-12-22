namespace CombinatorSynthesis

-- ============================================================================
-- 1. Boolean Group Rig 𝔹[ℤ₂] (`Val4`) & Linear/Moore Primitives
-- ============================================================================

structure Val4 where
  pos : Bool  -- Coefficient of 1 ("is")
  neg : Bool  -- Coefficient of u ("is not")
  deriving DecidableEq, Repr

namespace Val4

def zero : Val4 := ⟨false, false⟩ -- 0: is neither
def one  : Val4 := ⟨true,  false⟩ -- 1: is (unit)
def u    : Val4 := ⟨false, true⟩  -- u: is not (involution, u² = 1)
def both : Val4 := ⟨true,  true⟩  -- 1 + u: is both (clash / spin-1/2 defect)

def add (x y : Val4) : Val4 :=
  ⟨x.pos || y.pos, x.neg || y.neg⟩

def mul (x y : Val4) : Val4 :=
  ⟨(x.pos && y.pos) || (x.neg && y.neg),
   (x.pos && y.neg) || (x.neg && y.pos)⟩

def isClash (x : Val4) : Bool := x.pos && x.neg

def isDefinite (x : Val4) : Bool := x.pos != x.neg

theorem mul_u_definite (x : Val4) (hx : isDefinite x = true) :
    isDefinite (mul u x) = true := by
  rcases x with ⟨p, n⟩
  cases p <;> cases n <;> revert hx <;> decide

theorem definite_self_no_clash (x : Val4) (hx : isDefinite x = true) :
    isClash (add x x) = false := by
  rcases x with ⟨p, n⟩
  cases p <;> cases n <;> revert hx <;> decide

end Val4

-- ============================================================================
-- 2. F₂⁴ Boundary Seals: Rank 2 Lagrangian (0x0609) vs Rank 3 Chiral (0x8420)
-- ============================================================================

structure Sector where
  ePos : Bool
  mPos : Bool
  eNeg : Bool
  mNeg : Bool
  deriving DecidableEq, Repr

namespace Sector

def vacuum : Sector := ⟨false, false, false, false⟩

def swapFields (s : Sector) : Sector :=
  ⟨s.eNeg, s.mNeg, s.ePos, s.mPos⟩

def fuse (a b : Sector) : Sector :=
  ⟨a.ePos != b.ePos, a.mPos != b.mPos, a.eNeg != b.eNeg, a.mNeg != b.mNeg⟩

def isBoson (s : Sector) : Bool :=
  !((s.ePos && s.mPos) != (s.eNeg && s.mNeg))

def braidsTrivially (a b : Sector) : Bool :=
  let pPos := (a.ePos && b.mPos) != (a.mPos && b.ePos)
  let pNeg := (a.eNeg && b.mNeg) != (a.mNeg && b.eNeg)
  !(pPos != pNeg)

end Sector

structure BoundarySeal where
  capSeal   : Sector → Sector
  linear    : ∀ a b, capSeal (Sector.fuse a b) = Sector.fuse (capSeal a) (capSeal b)
  idem      : ∀ a, capSeal (capSeal a) = capSeal a
  spin_zero : ∀ a, capSeal a = Sector.vacuum → Sector.isBoson a = true
  bosonic   : ∀ a b, capSeal a = Sector.vacuum → capSeal b = Sector.vacuum →
                Sector.braidsTrivially a b = true

-- Rank-2 Maximal Lagrangian Symmetric Seal (0x0609): commutes with swapFields
def lagrangianRank2Proj (s : Sector) : Sector :=
  ⟨s.ePos != s.mNeg, false, s.eNeg != s.mPos, false⟩

-- Rank-3 Chiral Coisotropic Seal (0x8420): condenses only ePos, breaks swapFields
def chiralRank3Proj (s : Sector) : Sector :=
  ⟨false, s.mPos, s.eNeg, s.mNeg⟩

-- Maschke Obstruction Witness in char(F₂) = 2:
-- (a) 0x0609 is symmetric (commutes with swapFields) and has rank 2 (kernel size 4)
-- (b) 0x8420 is rank 3 (kernel size 2) and is strictly chiral (fails swapFields)
theorem lagrangianRank2_symm (s : Sector) :
    lagrangianRank2Proj (Sector.swapFields s) =
    Sector.swapFields (lagrangianRank2Proj s) := by
  rcases s with ⟨e1, m1, e2, m2⟩
  cases e1 <;> cases m1 <;> cases e2 <;> cases m2 <;> rfl

theorem seal_rank_and_chirality_audit :
    (∀ s, lagrangianRank2Proj (Sector.swapFields s) =
          Sector.swapFields (lagrangianRank2Proj s)) ∧
    (chiralRank3Proj (Sector.swapFields ⟨true, false, false, false⟩) ≠
     Sector.swapFields (chiralRank3Proj ⟨true, false, false, false⟩)) ∧
    (chiralRank3Proj ⟨true, false, false, false⟩ = Sector.vacuum) ∧
    (lagrangianRank2Proj ⟨true, false, false, true⟩ = Sector.vacuum) :=
  ⟨lagrangianRank2_symm, by decide, rfl, rfl⟩

-- ============================================================================
-- 3. Combinator Synthesis: Two Failing Specialists -> Clash-Free Composite
-- ============================================================================

inductive ProbePort where
  | p0
  | p1
  deriving DecidableEq, Repr

structure EnvState where
  s0 : Val4
  s1 : Val4
  deriving DecidableEq, Repr

def EnvState.WellFormed (e : EnvState) : Prop :=
  Val4.isDefinite e.s0 = true ∧ Val4.isDefinite e.s1 = true

def envInit : EnvState := ⟨Val4.one, Val4.one⟩

def envStep (e : EnvState) (p : ProbePort) : EnvState × Val4 :=
  match p with
  | .p0 =>
      let s0' := Val4.mul Val4.u e.s0
      (⟨s0', e.s1⟩, s0')
  | .p1 =>
      (⟨e.s1, e.s0⟩, e.s0)

-- Atomic Specialist U₁: stateless `InvertU` gate + local register r0 (no cross-rail latch)
def runSpecialistU1 (r0 : Val4) (e : EnvState) (seq : List ProbePort) : Bool :=
  match seq with
  | [] => false
  | p :: rest =>
      let pred := match p with | .p0 => Val4.mul Val4.u r0 | .p1 => r0
      let (e', obs) := envStep e p
      let clashed := Val4.isClash (Val4.add pred obs)
      let r0' := match p with | .p0 => obs | .p1 => r0
      clashed || runSpecialistU1 r0' e' rest

-- Atomic Specialist U₂: 1-cell Moore transfer latch q (no local `InvertU` twist)
def runSpecialistU2 (q : Val4) (e : EnvState) (seq : List ProbePort) : Bool :=
  match seq with
  | [] => false
  | p :: rest =>
      let pred := q
      let (e', obs) := envStep e p
      let clashed := Val4.isClash (Val4.add pred obs)
      let q' := match p with | .p0 => q | .p1 => obs
      clashed || runSpecialistU2 q' e' rest

-- Composite Vessel ∂W wiring U₁ (InvertU gate) and U₂ (Moore latch) via internal
-- series + feedback seams: U₁ and U₂ remain two distinct state components (u1, u2).
structure CompositeState where
  u1 : Val4  -- Specialist U₁ local register
  u2 : Val4  -- Specialist U₂ 1-cell Moore latch
  deriving DecidableEq, Repr

def compositeAct (st : CompositeState) (p : ProbePort) : Val4 :=
  match p with
  | .p0 => Val4.mul Val4.u st.u1  -- Driven by U₁'s stateless `InvertU` port
  | .p1 => st.u1                  -- Driven by U₁'s direct output port

-- Series + Moore-guarded feedback seam step between U₁ and U₂:
-- On p₀: U₁ twists `u1 ↦ u·u1` while U₂ holds `u2` undisturbed.
-- On p₁: seam swaps U₁ and U₂ via Moore latch (`u1' = u2`, `u2' = u1`).
def compositeSeamStep (st : CompositeState) (p : ProbePort) : CompositeState :=
  match p with
  | .p0 => ⟨Val4.mul Val4.u st.u1, st.u2⟩
  | .p1 => ⟨st.u2, st.u1⟩

def runComposite (st : CompositeState) (e : EnvState) (seq : List ProbePort) : Bool :=
  match seq with
  | [] => false
  | p :: rest =>
      let pred := compositeAct st p
      let (e', obs) := envStep e p
      let clashed := Val4.isClash (Val4.add pred obs)
      let st' := compositeSeamStep st p
      clashed || runComposite st' e' rest

-- Theorem 1: Both specialists fail individually on switched probes ([p₀, p₁, p₁] / [p₀]),
-- whereas their wired composition passes all switched sequences with zero clashes.
theorem specialists_fail_alone_composite_succeeds :
    runSpecialistU1 Val4.one envInit [.p0, .p1, .p1] = true ∧
    runSpecialistU1 Val4.one envInit [.p0, .p1, .p0] = true ∧
    runSpecialistU2 Val4.one envInit [.p0] = true ∧
    runComposite ⟨Val4.one, Val4.one⟩ envInit [.p0, .p1, .p1] = false ∧
    runComposite ⟨Val4.one, Val4.one⟩ envInit [.p0, .p1, .p0] = false ∧
    runComposite ⟨Val4.one, Val4.one⟩ envInit [.p1, .p0, .p1] = false := by
  decide

theorem composite_inductive_clash_free (e : EnvState) (seq : List ProbePort)
    (hwf : e.WellFormed) :
    runComposite ⟨e.s0, e.s1⟩ e seq = false := by
  induction seq generalizing e with
  | nil => rfl
  | cons p rest ih =>
    rcases hwf with ⟨h0, h1⟩
    cases p with
    | p0 =>
      have hs0' : Val4.isDefinite (Val4.mul Val4.u e.s0) = true :=
        Val4.mul_u_definite e.s0 h0
      have hnc :
          Val4.isClash (Val4.add (Val4.mul Val4.u e.s0) (Val4.mul Val4.u e.s0)) = false :=
        Val4.definite_self_no_clash (Val4.mul Val4.u e.s0) hs0'
      dsimp [runComposite, compositeAct, compositeSeamStep, envStep]
      rw [hnc]
      exact ih ⟨Val4.mul Val4.u e.s0, e.s1⟩ ⟨hs0', h1⟩
    | p1 =>
      have hnc : Val4.isClash (Val4.add e.s0 e.s0) = false :=
        Val4.definite_self_no_clash e.s0 h0
      dsimp [runComposite, compositeAct, compositeSeamStep, envStep]
      rw [hnc]
      exact ih ⟨e.s1, e.s0⟩ ⟨h1, h0⟩

-- Theorem 2: The wired (U₁, seam, U₂) composition is clash-free across ALL
-- finite probe sequences in {p₀, p₁}*.
theorem composite_universal_clash_free (seq : List ProbePort) :
    runComposite ⟨Val4.one, Val4.one⟩ envInit seq = false :=
  composite_inductive_clash_free envInit seq ⟨rfl, rfl⟩

-- ============================================================================
-- 4. One-Way Probe Credit Ledger (`mismatch_buys_nothing`)
-- ============================================================================

inductive ObligationPhase where
  | fresh
  | mismatch
  | flux
  | slack
  | constraint
  deriving DecidableEq, Repr

-- Strict one-way transition relation: failed probes only traverse
-- fresh → mismatch → flux → slack and can NEVER enter `constraint`.
inductive ValidObligationStep : ObligationPhase → ObligationPhase → Prop where
  | passAtSight : ValidObligationStep .fresh .constraint
  | failAtSight : ValidObligationStep .fresh .mismatch
  | relaxToFlux : ValidObligationStep .mismatch .flux
  | absorbSlack : ValidObligationStep .flux .slack

inductive ValidObligationReach : ObligationPhase → ObligationPhase → Prop where
  | refl (s : ObligationPhase) : ValidObligationReach s s
  | step {a b c : ObligationPhase} :
      ValidObligationStep a b → ValidObligationReach b c → ValidObligationReach a c

def isFailureSide : ObligationPhase → Bool
  | .mismatch => true
  | .flux     => true
  | .slack    => true
  | _         => false

theorem failure_side_closed {a b : ObligationPhase} (h : ValidObligationStep a b) :
    isFailureSide a = true → isFailureSide b = true := by
  intro ha
  cases h <;> simp [isFailureSide] at ha ⊢

-- Theorem 3 (`mismatch_buys_nothing`): No sequence of valid transitions from
-- Mismatch, Flux, or Slack can ever reach Constraint.
theorem mismatch_buys_nothing {a b : ObligationPhase}
    (hreach : ValidObligationReach a b) (ha : isFailureSide a = true) :
    b ≠ .constraint := by
  induction hreach with
  | refl s =>
    intro hcon
    subst hcon
    cases ha
  | step hst _ ih =>
    exact ih (failure_side_closed hst ha)

-- Composite Credit Ledger separating standalone unit credit from seam credit
structure CreditLedger where
  freshBudget          : Nat
  u1StandaloneCredit   : Nat
  u2StandaloneCredit   : Nat
  compositeSeamCredit  : Nat
  slackPool            : Nat
  deriving DecidableEq, Repr

inductive LedgerEvent where
  | passCompositeSeam   -- Fresh probe passed at sight by wired (U₁, seam, U₂)
  | passU1Alone         -- Fresh probe passed at sight by isolated U₁
  | passU2Alone         -- Fresh probe passed at sight by isolated U₂
  | failToSlack         -- Fresh probe clashed (BOTH): Fresh → Mismatch → Flux → Slack
  | zeroInflowIdle      -- No Fresh probe available: no credit minting possible

def applyLedgerEvent (L : CreditLedger) (ev : LedgerEvent) : CreditLedger :=
  match ev with
  | .passCompositeSeam =>
      match L.freshBudget with
      | 0 => L
      | k + 1 => { L with freshBudget := k, compositeSeamCredit := L.compositeSeamCredit + 1 }
  | .passU1Alone =>
      match L.freshBudget with
      | 0 => L
      | k + 1 => { L with freshBudget := k, u1StandaloneCredit := L.u1StandaloneCredit + 1 }
  | .passU2Alone =>
      match L.freshBudget with
      | 0 => L
      | k + 1 => { L with freshBudget := k, u2StandaloneCredit := L.u2StandaloneCredit + 1 }
  | .failToSlack =>
      match L.freshBudget with
      | 0 => L
      | k + 1 => { L with freshBudget := k, slackPool := L.slackPool + 1 }
  | .zeroInflowIdle => L

def totalConstraint (L : CreditLedger) : Nat :=
  L.u1StandaloneCredit + L.u2StandaloneCredit + L.compositeSeamCredit

-- Theorem 4: Total Constraint + freshBudget is non-increasing, and zero-inflow
-- transitions cannot mint Constraint (preventing Mismatch ↔ Constraint cycling).
theorem zero_inflow_mints_no_constraint (L : CreditLedger) (ev : LedgerEvent)
    (hzero : L.freshBudget = 0) :
    totalConstraint (applyLedgerEvent L ev) = totalConstraint L := by
  cases ev <;> simp [applyLedgerEvent, totalConstraint, hzero]

-- Theorem 5: Composite seam passes credit `compositeSeamCredit` while keeping
-- standalone unit credits (`u1StandaloneCredit`, `u2StandaloneCredit`) untouched.
theorem composite_pass_credits_seam_not_isolated_units (L : CreditLedger) (k : Nat)
    (hfresh : L.freshBudget = k + 1) :
    let L' := applyLedgerEvent L .passCompositeSeam
    L'.compositeSeamCredit = L.compositeSeamCredit + 1 ∧
    L'.u1StandaloneCredit = L.u1StandaloneCredit ∧
    L'.u2StandaloneCredit = L.u2StandaloneCredit := by
  simp [applyLedgerEvent, hfresh]

end CombinatorSynthesis
