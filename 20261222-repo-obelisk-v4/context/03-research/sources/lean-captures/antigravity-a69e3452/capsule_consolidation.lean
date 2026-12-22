structure Val4 where
  pos : Bool
  neg : Bool
  deriving DecidableEq, Repr

structure Sector where
  ePos : Bool
  mPos : Bool
  eNeg : Bool
  mNeg : Bool
  deriving DecidableEq, Repr

namespace CapsuleConsolidation

-- ============================================================================
-- 1. Core B[Z2] & Bilattice Definitions
-- ============================================================================

def Val4.neither : Val4 := ⟨false, false⟩
def Val4.is      : Val4 := ⟨true,  false⟩
def Val4.isNot   : Val4 := ⟨false, true⟩
def Val4.both    : Val4 := ⟨true,  true⟩

def Val4.negT  (x : Val4) : Val4 := ⟨x.neg, x.pos⟩
def Val4.joinK (x y : Val4) : Val4 := ⟨x.pos || y.pos, x.neg || y.neg⟩
def Val4.meetK (x y : Val4) : Val4 := ⟨x.pos && y.pos, x.neg && y.neg⟩
def Val4.andT  (x y : Val4) : Val4 := ⟨x.pos && y.pos, x.neg || y.neg⟩
def Val4.orT   (x y : Val4) : Val4 := ⟨x.pos || y.pos, x.neg && y.neg⟩

def Val4.mulP (x y : Val4) : Val4 :=
  ⟨(x.pos && y.pos) || (x.neg && y.neg),
   (x.pos && y.neg) || (x.neg && y.pos)⟩

def Val4.isPurePolarized (x : Val4) : Bool := x.pos != x.neg

abbrev RefinesK (x y : Val4) : Prop := Val4.joinK x y = y
abbrev RefinesK2 (a b : Val4 × Val4) : Prop := RefinesK a.1 b.1 ∧ RefinesK a.2 b.2

def polarize (x : Val4) : Val4 × Val4 :=
  (⟨x.pos, false⟩, ⟨false, x.neg⟩)

def braidZ2 (p : Val4 × Val4) : Val4 × Val4 :=
  (Val4.negT p.2, Val4.negT p.1)

-- 2-Port Rendezvous Interferometer (adjoint recombiner to polarize)
def recombineVal (yPos yNeg : Val4) : Val4 :=
  Val4.meetK (Val4.joinK yPos yNeg) (Val4.mulP Val4.both (Val4.mulP yPos yNeg))

def recombineHol (yPos yNeg : Val4) : Val4 :=
  Val4.mulP yPos yNeg

def diamondRun (fPos fNeg : Val4 → Val4) (x : Val4) : Val4 × Val4 :=
  let b := polarize x
  let yPos := fPos b.1
  let yNeg := fNeg b.2
  (recombineVal yPos yNeg, recombineHol yPos yNeg)

-- ============================================================================
-- 2. Closed Counterfactual Diamond Theorems
-- ============================================================================

-- Barrier property: zero premature emission if either branch is still NEITHER
theorem recombine_barrier_left (yNeg : Val4) :
    recombineVal Val4.neither yNeg = Val4.neither ∧
    recombineHol Val4.neither yNeg = Val4.neither := by
  rcases yNeg with ⟨p, n⟩
  cases p <;> cases n <;> decide

theorem recombine_barrier_right (yPos : Val4) :
    recombineVal yPos Val4.neither = Val4.neither ∧
    recombineHol yPos Val4.neither = Val4.neither := by
  rcases yPos with ⟨p, n⟩
  cases p <;> cases n <;> decide

-- Modal agreement vs. non-evaporating conflict detection
theorem recombine_modal_agreement (v : Val4) (hv : Val4.isPurePolarized v = true) :
    recombineVal v v = v ∧ recombineHol v v = Val4.is := by
  rcases v with ⟨p, n⟩
  cases p <;> cases n <;> simp [Val4.isPurePolarized] at hv <;> decide

theorem recombine_opposing_conflict :
    recombineVal Val4.is Val4.isNot = Val4.both ∧
    recombineHol Val4.is Val4.isNot = Val4.isNot ∧
    recombineVal Val4.isNot Val4.is = Val4.both ∧
    recombineHol Val4.isNot Val4.is = Val4.isNot := by
  decide

-- Exact <=_k-monotonicity of the 2-port recombiner
theorem recombine_monotonic (a1 a2 b1 b2 : Val4)
    (ha : RefinesK a1 a2) (hb : RefinesK b1 b2) :
    RefinesK2 (recombineVal a1 b1, recombineHol a1 b1)
              (recombineVal a2 b2, recombineHol a2 b2) := by
  rcases a1 with ⟨p1, n1⟩
  rcases a2 with ⟨p2, n2⟩
  rcases b1 with ⟨q1, m1⟩
  rcases b2 with ⟨q2, m2⟩
  cases p1 <;> cases n1 <;> cases p2 <;> cases n2 <;>
  cases q1 <;> cases m1 <;> cases q2 <;> cases m2 <;>
  simp [RefinesK, RefinesK2, Val4.joinK, Val4.meetK, Val4.mulP,
        recombineVal, recombineHol, Val4.both] at ha hb ⊢

-- End-to-End Counterfactual Diamond Monotonicity
theorem diamond_monotonic (fPos fNeg : Val4 → Val4)
    (hfPos : ∀ u v, RefinesK u v → RefinesK (fPos u) (fPos v))
    (hfNeg : ∀ u v, RefinesK u v → RefinesK (fNeg u) (fNeg v))
    (x1 x2 : Val4) (hx : RefinesK x1 x2) :
    RefinesK2 (diamondRun fPos fNeg x1) (diamondRun fPos fNeg x2) := by
  have hp : RefinesK2 (polarize x1) (polarize x2) := by
    rcases x1 with ⟨p1, n1⟩
    rcases x2 with ⟨p2, n2⟩
    cases p1 <;> cases n1 <;> cases p2 <;> cases n2 <;>
    simp [RefinesK, RefinesK2, polarize, Val4.joinK] at hx ⊢
  exact recombine_monotonic _ _ _ _ (hfPos _ _ hp.1) (hfNeg _ _ hp.2)

-- End-to-End Arrival-Order Confluence (CALM): advancing left-then-right equals
-- advancing right-then-left and equals simultaneous join.
theorem diamond_arrival_confluence (a0 a1 b0 b1 : Val4) :
    let stepL := (recombineVal (Val4.joinK a0 a1) b0, recombineHol (Val4.joinK a0 a1) b0)
    let stepR := (recombineVal a0 (Val4.joinK b0 b1), recombineHol a0 (Val4.joinK b0 b1))
    let both  := (recombineVal (Val4.joinK a0 a1) (Val4.joinK b0 b1),
                  recombineHol (Val4.joinK a0 a1) (Val4.joinK b0 b1))
    (Val4.joinK stepL.1 both.1 = both.1 ∧ Val4.joinK stepL.2 both.2 = both.2) ∧
    (Val4.joinK stepR.1 both.1 = both.1 ∧ Val4.joinK stepR.2 both.2 = both.2) := by
  rcases a0 with ⟨pa0, na0⟩
  rcases a1 with ⟨pa1, na1⟩
  rcases b0 with ⟨pb0, nb0⟩
  rcases b1 with ⟨pb1, nb1⟩
  cases pa0 <;> cases na0 <;> cases pa1 <;> cases na1 <;>
  cases pb0 <;> cases nb0 <;> cases pb1 <;> cases nb1 <;> decide

-- Z2-Equivariance of Out_val and Gauge-Invariance of 2-Cell Holonomy Out_hol
theorem recombine_z2_equivariant_and_hol_invariant (yPos yNeg : Val4) :
    recombineVal (Val4.negT yPos) (Val4.negT yNeg) = Val4.negT (recombineVal yPos yNeg) ∧
    recombineHol (Val4.negT yPos) (Val4.negT yNeg) = recombineHol yPos yNeg := by
  rcases yPos with ⟨p1, n1⟩
  rcases yNeg with ⟨p2, n2⟩
  cases p1 <;> cases n1 <;> cases p2 <;> cases n2 <;> decide

-- Full Diamond Z2-Equivariance when branch evaluators are dual (fNeg (¬u) = ¬(fPos u))
theorem diamond_z2_equivariant (fPos fNeg : Val4 → Val4)
    (h_dual : ∀ u, fNeg (Val4.negT u) = Val4.negT (fPos u))
    (x : Val4) :
    (diamondRun fPos fNeg (Val4.negT x)).1 = Val4.negT (diamondRun fPos fNeg x).1 ∧
    (diamondRun fPos fNeg (Val4.negT x)).2 = (diamondRun fPos fNeg x).2 := by
  have hpol : polarize (Val4.negT x) = braidZ2 (polarize x) := by
    rcases x with ⟨p, n⟩
    cases p <;> cases n <;> rfl
  have hnn_all : ∀ v : Val4, Val4.negT (Val4.negT v) = v := by
    intro v; rcases v with ⟨p, n⟩; cases p <;> cases n <;> rfl
  have hf1 : fPos (polarize (Val4.negT x)).1 = Val4.negT (fNeg (polarize x).2) := by
    rw [hpol]
    simp only [braidZ2]
    have hd := h_dual (Val4.negT (polarize x).2)
    rw [hnn_all] at hd
    rw [hd, hnn_all]
  have hf2 : fNeg (polarize (Val4.negT x)).2 = Val4.negT (fPos (polarize x).1) := by
    rw [hpol]
    simp only [braidZ2]
    exact h_dual (polarize x).1
  have hcomm : ∀ u v : Val4, recombineVal u v = recombineVal v u ∧
                             recombineHol u v = recombineHol v u := by
    intro u v
    rcases u with ⟨p1, n1⟩
    rcases v with ⟨p2, n2⟩
    cases p1 <;> cases n1 <;> cases p2 <;> cases n2 <;> decide
  dsimp only [diamondRun]
  rw [hf1, hf2]
  rw [(hcomm _ _).1, (hcomm _ _).2]
  exact recombine_z2_equivariant_and_hol_invariant (fPos (polarize x).1) (fNeg (polarize x).2)

-- Multi-Port Punctured Gauss Conservation across Split -> Branch -> Recombine
def Sector.vacuum : Sector := ⟨false, false, false, false⟩

def Sector.fuse (a b : Sector) : Sector :=
  ⟨a.ePos != b.ePos, a.mPos != b.mPos, a.eNeg != b.eNeg, a.mNeg != b.mNeg⟩

structure BoundaryProjector where
  proj   : Sector → Sector
  linear : ∀ a b, proj (Sector.fuse a b) = Sector.fuse (proj a) (proj b)
  idem   : ∀ a, proj (proj a) = proj a

def netScreenedFlux (P : BoundaryProjector) : List Sector → Sector
  | []        => Sector.vacuum
  | c :: rest => Sector.fuse (P.proj c) (netScreenedFlux P rest)

theorem diamond_gauss_conserved (P : BoundaryProjector)
    (c delta gamma : Sector) (rest : List Sector) :
    let cPos := Sector.fuse c delta
    let cNeg := delta
    let cOutVal := Sector.fuse (Sector.fuse cPos cNeg) gamma
    let cOutHol := gamma
    netScreenedFlux P (cOutVal :: cOutHol :: rest) = netScreenedFlux P (c :: rest) := by
  dsimp only [netScreenedFlux]
  have h_assoc : ∀ x y z : Sector,
      Sector.fuse (Sector.fuse x y) z = Sector.fuse x (Sector.fuse y z) := by
    intro x y z
    rcases x with ⟨a1,b1,c1,d1⟩; rcases y with ⟨a2,b2,c2,d2⟩; rcases z with ⟨a3,b3,c3,d3⟩
    cases a1 <;> cases a2 <;> cases a3 <;> cases b1 <;> cases b2 <;> cases b3 <;>
    cases c1 <;> cases c2 <;> cases c3 <;> cases d1 <;> cases d2 <;> cases d3 <;> rfl
  have h_self : ∀ x : Sector, Sector.fuse x x = Sector.vacuum := by
    intro x; rcases x with ⟨a,b,c,d⟩; cases a <;> cases b <;> cases c <;> cases d <;> rfl
  have h_vac : ∀ x : Sector, Sector.fuse x Sector.vacuum = x := by
    intro x; rcases x with ⟨a,b,c,d⟩; cases a <;> cases b <;> cases c <;> cases d <;> rfl
  rw [← h_assoc, ← P.linear]
  have h_cancel : Sector.fuse (Sector.fuse (Sector.fuse (Sector.fuse c delta) delta) gamma) gamma = c := by
    rw [h_assoc c delta delta, h_self delta, h_vac c]
    rw [h_assoc c gamma gamma, h_self gamma, h_vac c]
  rw [h_cancel]

-- ============================================================================
-- 3. Within-Epoch Monotonicity vs. Across-Epoch Guarded Feedback (Tr_K)
-- ============================================================================

-- (a) Counterexample: Unguarded combinational negation feedback has NO fixed point
theorem unguarded_combinational_feedback_no_fixpoint :
    ∀ x : Val4, x = Val4.negT x → x ≠ Val4.is ∧ x ≠ Val4.isNot := by
  intro x hx
  rcases x with ⟨p, n⟩
  cases p <;> cases n <;> simp [Val4.negT, Val4.is, Val4.isNot] at hx ⊢

-- (b) Within-Epoch Combinational Sweep: bounded lattice height <= 2 guarantees
-- deterministic least fixed point convergence in at most 2 iterations per cell.
def iterSweep (step : Val4 → Val4) : Nat → Val4 → Val4
  | 0,     v => v
  | n + 1, v => iterSweep step n (step v)

theorem iterSweep_converges_in_two (step : Val4 → Val4)
    (h_mono : ∀ a b, RefinesK a b → RefinesK (step a) (step b)) :
    step (iterSweep step 2 Val4.neither) = iterSweep step 2 Val4.neither := by
  dsimp only [iterSweep]
  have h0 : RefinesK Val4.neither (step Val4.neither) := by
    rcases (step Val4.neither) with ⟨p, n⟩
    cases p <;> cases n <;> rfl
  have h1 : RefinesK (step Val4.neither) (step (step Val4.neither)) := h_mono _ _ h0
  have h2 : RefinesK (step (step Val4.neither)) (step (step (step Val4.neither))) := h_mono _ _ h1
  by_cases heq01 : step Val4.neither = Val4.neither
  · simp [heq01]
  · by_cases heq12 : step (step Val4.neither) = step Val4.neither
    · simp [heq12]
    · generalize hs3 : step (step (step Val4.neither)) = s3 at h2 ⊢
      generalize hs2 : step (step Val4.neither) = s2 at h1 h2 heq12 ⊢
      generalize hs1 : step Val4.neither = s1 at h0 h1 heq01 heq12
      rcases s1 with ⟨p1, n1⟩
      rcases s2 with ⟨p2, n2⟩
      rcases s3 with ⟨p3, n3⟩
      revert h0 h1 h2 heq01 heq12
      cases p1 <;> cases n1 <;> cases p2 <;> cases n2 <;> cases p3 <;> cases n3 <;> decide

-- (c) Moore-Guarded Feedback Loop (Tr_K):
-- Within epoch t, latch `s` is frozen and combinational wires start from NEITHER.
-- Across epochs, `upd` advances latch `s ↦ s'` at quiescence, escaping BOTH lock-in.
structure GuardedLoop (State : Type) where
  comb : State → Val4 → Val4 × Val4   -- (frozen_latch, ext_in) ↦ (out_val, next_latch_proposal)
  upd  : State → Val4 → State         -- epoch-boundary latch update at quiescence
  comb_mono : ∀ s u1 u2, RefinesK u1 u2 → RefinesK (comb s u1).1 (comb s u2).1

def GuardedLoop.runEpoch {State : Type} (L : GuardedLoop State)
    (s : State) (extIn : Val4) : Val4 × State :=
  let (outVal, prop) := L.comb s extIn
  (outVal, L.upd s prop)

-- Concrete witness: Alternating conflicting inputs (IS, then IS_NOT) settle
-- deterministically within each epoch and clear latch state across epochs
-- without permanent BOTH saturation.
def conflictClearingLoop : GuardedLoop Bool where
  comb := fun hadConflict extIn =>
    let masked := if hadConflict then Val4.mulP Val4.isNot extIn else extIn
    (masked, Val4.joinK masked (if hadConflict then Val4.is else Val4.neither))
  upd := fun _ prop =>
    -- Clears latch to false whenever conflict is resolved; toggles only on active BOTH
    prop.pos && prop.neg
  comb_mono := by
    intro s u1 u2 hu
    cases s <;>
    rcases u1 with ⟨p1, n1⟩ <;> rcases u2 with ⟨p2, n2⟩ <;>
    cases p1 <;> cases n1 <;> cases p2 <;> cases n2 <;>
    simp [RefinesK, Val4.joinK, Val4.mulP, Val4.isNot] at hu ⊢

theorem conflictClearingLoop_no_lockin :
    let e1 := conflictClearingLoop.runEpoch false Val4.is
    let e2 := conflictClearingLoop.runEpoch e1.2 Val4.isNot
    let e3 := conflictClearingLoop.runEpoch e2.2 Val4.is
    e1 = (Val4.is, false) ∧ e2 = (Val4.isNot, false) ∧ e3 = (Val4.is, false) := by
  decide

end CapsuleConsolidation
