/-
  Obelisk v4 — Discrete Capsule Runtime Consolidation Suite (Tier 3 Hypothesis Verification)
  Pinned toolchain: leanprover/lean4:v4.36.0 (Init core only; zero Mathlib, zero Nat/Int).
  Axiom standard: zero sorry, zero Classical.choice, zero Quot.sound, zero custom axioms.

  Scope note (Antirule & Tier 3 boundary):
  This file kernel-checks the physics-metaphor-free discrete algebra, order theory, and
  state-transition mechanics from the December 9, 2026 capsule consolidation pass
  (context/03-research/operadic-symtft-capsule-hypothesis.md), kept strictly separate
  from the Tier 1 invariants floor (context/01-invariants/):
    1. Arbitrary-arity 1-output `both` trap (`one_output_equivariant_trapped`,
       `one_output_monotone_nontrivial_stuck_at_both`) and 2-port Z₂-braided pure-rail
       escape (`BranchOp.escapes_both`, `BranchOp.monotonic`, `steerRailSplit_gauss_invariant`).
    2. Two-port Rendezvous Interferometer (`recombineVal`, `recombineHol`) and Closed
       Counterfactual Diamond (`joinK_premature_leak`, `meetK_fake_vacuum_on_conflict`,
       `recombine_barrier_left/right`, `recombine_modal_agreement`,
       `recombine_opposing_conflict`, `diamond_monotonic`, `diamond_arrival_confluence`,
       `diamond_z2_equivariant`, `diamond_gauss_conserved`).
    3. Within-epoch <=_K monotonicity vs. across-epoch Moore-guarded feedback (`Tr_K`):
       `unguarded_combinational_feedback_no_fixpoint`, number-free 2-step lattice stabilization
       `sweep2_converges`, and `conflictClearingLoop_no_lockin` (escaping permanent `both`
       saturation across epoch commits without within-epoch races).
    4. Combinator synthesis over non-abelian D₄ = Z₂ ≀ Z₂ switched probes and number-free
       seam-owned credit assignment under `mismatch_buys_nothing`:
       `specialists_fail_alone_composite_succeeds` (3-pulse switched witness on `InvertU`
       and 1-pulse witness on `MooreLatch`), `composite_universal_clash_free` across all
       finite probe sequences while preserving separate `(u1, u2)` component states,
       `mismatch_buys_nothing`, `zero_inflow_mints_no_constraint`, and
       `composite_pass_credits_seam_not_isolated_units`.
-/

namespace CapsuleRuntime

-- ============================================================================
-- §1. Arbitrary-Arity 1-Output `BOTH` Trap & 2-Port Braided Escape (`Val4 = B[Z₂]`)
-- ============================================================================

structure Val4 where
  pos : Bool
  neg : Bool
  deriving DecidableEq, Repr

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
def Val4.isConflictFree  (x : Val4) : Bool := !(x.pos && x.neg)
def Val4.isClash         (x : Val4) : Bool := x.pos && x.neg

abbrev RefinesK (x y : Val4) : Prop := Val4.joinK x y = y
abbrev RefinesK2 (a b : Val4 × Val4) : Prop := RefinesK a.1 b.1 ∧ RefinesK a.2 b.2

theorem refinesK_trans (a b c : Val4) :
    RefinesK a b → RefinesK b c → RefinesK a c := by
  rcases a with ⟨p1, n1⟩; rcases b with ⟨p2, n2⟩; rcases c with ⟨p3, n3⟩
  cases p1 <;> cases n1 <;> cases p2 <;> cases n2 <;> cases p3 <;> cases n3 <;> decide

theorem negT_fixed_iff (v : Val4) :
    Val4.negT v = v ↔ (v = Val4.neither ∨ v = Val4.both) := by
  rcases v with ⟨p, n⟩; cases p <;> cases n <;> decide

theorem refinesK_both (v : Val4) : RefinesK v Val4.both := by
  rcases v with ⟨p, n⟩; cases p <;> cases n <;> rfl

theorem eq_neither_of_refinesK_neither (v : Val4) (h : RefinesK v Val4.neither) :
    v = Val4.neither := by
  rcases v with ⟨p, n⟩; cases p <;> cases n <;> exact h

/-- Any `negT`-equivariant 1-output gate of arbitrary arity `ι` lands in `{neither, both}` on all-`both` inputs. -/
theorem one_output_equivariant_trapped {ι : Type}
    (f : (ι → Val4) → Val4)
    (h_equiv : ∀ xs : ι → Val4, f (fun i => Val4.negT (xs i)) = Val4.negT (f xs)) :
    f (fun _ => Val4.both) = Val4.neither ∨ f (fun _ => Val4.both) = Val4.both := by
  have h_in : (fun _ : ι => Val4.negT Val4.both) = (fun _ : ι => Val4.both) := rfl
  have h_fix : Val4.negT (f (fun _ => Val4.both)) = f (fun _ => Val4.both) := by
    rw [← h_equiv (fun _ => Val4.both), h_in]
  exact (negT_fixed_iff (f (fun _ => Val4.both))).mp h_fix

/-- Any non-trivial `RefinesK`-monotone `negT`-equivariant 1-output gate is stuck at `both` on all-`both` inputs. -/
theorem one_output_monotone_nontrivial_stuck_at_both {ι : Type}
    (f : (ι → Val4) → Val4)
    (h_equiv : ∀ xs : ι → Val4, f (fun i => Val4.negT (xs i)) = Val4.negT (f xs))
    (h_mono : ∀ xs ys : ι → Val4, (∀ i, RefinesK (xs i) (ys i)) → RefinesK (f xs) (f ys))
    (h_nontriv : ∃ xs : ι → Val4, f xs ≠ Val4.neither) :
    f (fun _ => Val4.both) = Val4.both := by
  cases one_output_equivariant_trapped f h_equiv with
  | inl h_neith =>
    cases h_nontriv with
    | intro xs hxs =>
      have h_le : RefinesK (f xs) (f (fun _ => Val4.both)) :=
        h_mono xs (fun _ => Val4.both) (fun i => refinesK_both (xs i))
      rw [h_neith] at h_le
      exact False.elim (hxs (eq_neither_of_refinesK_neither (f xs) h_le))
  | inr h_both => exact h_both

inductive ScalarOp where
  | joinK : ScalarOp
  | meetK : ScalarOp
  | andT  : ScalarOp
  | orT   : ScalarOp
  | mulP  : ScalarOp
  deriving DecidableEq, Repr

def ScalarOp.eval (op : ScalarOp) (x y : Val4) : Val4 :=
  match op with
  | .joinK => Val4.joinK x y
  | .meetK => Val4.meetK x y
  | .andT  => Val4.andT x y
  | .orT   => Val4.orT x y
  | .mulP  => Val4.mulP x y

theorem ScalarOp.mono_left (op : ScalarOp) (x1 x2 y : Val4) :
    RefinesK x1 x2 → RefinesK (op.eval x1 y) (op.eval x2 y) := by
  rcases x1 with ⟨p1, n1⟩; rcases x2 with ⟨p2, n2⟩; rcases y with ⟨q, m⟩
  cases op <;>
  cases p1 <;> cases n1 <;> cases p2 <;> cases n2 <;> cases q <;> cases m <;> decide

theorem ScalarOp.mono_right (op : ScalarOp) (x y1 y2 : Val4) :
    RefinesK y1 y2 → RefinesK (op.eval x y1) (op.eval x y2) := by
  rcases x with ⟨p, n⟩; rcases y1 with ⟨q1, m1⟩; rcases y2 with ⟨q2, m2⟩
  cases op <;>
  cases p <;> cases n <;> cases q1 <;> cases m1 <;> cases q2 <;> cases m2 <;> decide

theorem ScalarOp.monotonic (op : ScalarOp) (x1 x2 y1 y2 : Val4)
    (hx : RefinesK x1 x2) (hy : RefinesK y1 y2) :
    RefinesK (op.eval x1 y1) (op.eval x2 y2) :=
  refinesK_trans _ _ _ (op.mono_left x1 x2 y1 hx) (op.mono_right x2 y1 y2 hy)

def braidZ2 (p : Val4 × Val4) : Val4 × Val4 :=
  (Val4.negT p.2, Val4.negT p.1)

theorem braidZ2_fixed_iff (p : Val4 × Val4) :
    braidZ2 p = p ↔ p.1 = Val4.negT p.2 := by
  rcases p with ⟨⟨pa, na⟩, ⟨pb, nb⟩⟩
  cases pa <;> cases na <;> cases pb <;> cases nb <;> decide

def polarize (x : Val4) : Val4 × Val4 :=
  (⟨x.pos, false⟩, ⟨false, x.neg⟩)

theorem polarize_reconstruct (x : Val4) :
    Val4.joinK (polarize x).1 (polarize x).2 = x ∧
    Val4.meetK (polarize x).1 (polarize x).2 = Val4.neither ∧
    Val4.isConflictFree (polarize x).1 = true ∧
    Val4.isConflictFree (polarize x).2 = true := by
  rcases x with ⟨p, n⟩; cases p <;> cases n <;> decide

theorem polarize_monotonic (x1 x2 : Val4) :
    RefinesK x1 x2 → RefinesK2 (polarize x1) (polarize x2) := by
  rcases x1 with ⟨p1, n1⟩; rcases x2 with ⟨p2, n2⟩
  cases p1 <;> cases n1 <;> cases p2 <;> cases n2 <;> decide

inductive BranchOp where
  | polarizeLeft : BranchOp
  | mergeSplit   : BranchOp
  | meetSplit    : BranchOp
  | mulSplit     : BranchOp
  deriving DecidableEq, Repr

def BranchOp.eval (op : BranchOp) (x y : Val4) : Val4 × Val4 :=
  match op with
  | .polarizeLeft => polarize x
  | .mergeSplit   => polarize (Val4.joinK x y)
  | .meetSplit    => polarize (Val4.meetK x y)
  | .mulSplit     => polarize (Val4.mulP x y)

theorem BranchOp.escapes_both (op : BranchOp) :
    op.eval Val4.both Val4.both = (Val4.is, Val4.isNot) ∧
    Val4.isPurePolarized (op.eval Val4.both Val4.both).1 = true ∧
    Val4.isPurePolarized (op.eval Val4.both Val4.both).2 = true := by
  cases op <;> decide

theorem BranchOp.monotonic (op : BranchOp) (x1 x2 y1 y2 : Val4)
    (hx : RefinesK x1 x2) (hy : RefinesK y1 y2) :
    RefinesK2 (op.eval x1 y1) (op.eval x2 y2) := by
  cases op with
  | polarizeLeft => exact polarize_monotonic x1 x2 hx
  | mergeSplit   => exact polarize_monotonic _ _ (ScalarOp.monotonic .joinK x1 x2 y1 y2 hx hy)
  | meetSplit    => exact polarize_monotonic _ _ (ScalarOp.monotonic .meetK x1 x2 y1 y2 hx hy)
  | mulSplit     => exact polarize_monotonic _ _ (ScalarOp.monotonic .mulP  x1 x2 y1 y2 hx hy)

theorem mulSplit_chiral_braid (x y : Val4) :
    BranchOp.eval .mulSplit (Val4.negT x) y = braidZ2 (BranchOp.eval .mulSplit x y) ∧
    BranchOp.eval .mulSplit x (Val4.negT y) = braidZ2 (BranchOp.eval .mulSplit x y) := by
  rcases x with ⟨p1, n1⟩; rcases y with ⟨p2, n2⟩
  cases p1 <;> cases n1 <;> cases p2 <;> cases n2 <;> decide

-- ============================================================================
-- §2. Two-Port Rendezvous Interferometer & Closed Counterfactual Diamond
-- ============================================================================

/-- Raw `joinK` leaks premature single-branch output before rendezvous. -/
theorem joinK_premature_leak :
    Val4.joinK Val4.is Val4.neither = Val4.is := rfl

/-- Raw `meetK` collapses genuine opposing pure branches back into `neither`. -/
theorem meetK_fake_vacuum_on_conflict :
    Val4.meetK Val4.is Val4.isNot = Val4.neither := rfl

def recombineVal (yPos yNeg : Val4) : Val4 :=
  Val4.meetK (Val4.joinK yPos yNeg) (Val4.mulP Val4.both (Val4.mulP yPos yNeg))

def recombineHol (yPos yNeg : Val4) : Val4 :=
  Val4.mulP yPos yNeg

def diamondRun (fPos fNeg : Val4 → Val4) (x : Val4) : Val4 × Val4 :=
  let b := polarize x
  let yPos := fPos b.1
  let yNeg := fNeg b.2
  (recombineVal yPos yNeg, recombineHol yPos yNeg)

theorem recombine_barrier_left (yNeg : Val4) :
    recombineVal Val4.neither yNeg = Val4.neither ∧
    recombineHol Val4.neither yNeg = Val4.neither := by
  rcases yNeg with ⟨p, n⟩; cases p <;> cases n <;> decide

theorem recombine_barrier_right (yPos : Val4) :
    recombineVal yPos Val4.neither = Val4.neither ∧
    recombineHol yPos Val4.neither = Val4.neither := by
  rcases yPos with ⟨p, n⟩; cases p <;> cases n <;> decide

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

theorem recombine_monotonic (a1 a2 b1 b2 : Val4)
    (ha : RefinesK a1 a2) (hb : RefinesK b1 b2) :
    RefinesK2 (recombineVal a1 b1, recombineHol a1 b1)
              (recombineVal a2 b2, recombineHol a2 b2) := by
  rcases a1 with ⟨p1, n1⟩; rcases a2 with ⟨p2, n2⟩
  rcases b1 with ⟨q1, m1⟩; rcases b2 with ⟨q2, m2⟩
  cases p1 <;> cases n1 <;> cases p2 <;> cases n2 <;>
  cases q1 <;> cases m1 <;> cases q2 <;> cases m2 <;>
  simp [RefinesK, RefinesK2, Val4.joinK, Val4.meetK, Val4.mulP,
        recombineVal, recombineHol, Val4.both] at ha hb ⊢

theorem diamond_monotonic (fPos fNeg : Val4 → Val4)
    (hfPos : ∀ u v, RefinesK u v → RefinesK (fPos u) (fPos v))
    (hfNeg : ∀ u v, RefinesK u v → RefinesK (fNeg u) (fNeg v))
    (x1 x2 : Val4) (hx : RefinesK x1 x2) :
    RefinesK2 (diamondRun fPos fNeg x1) (diamondRun fPos fNeg x2) := by
  have hp := polarize_monotonic x1 x2 hx
  exact recombine_monotonic _ _ _ _ (hfPos _ _ hp.1) (hfNeg _ _ hp.2)

theorem diamond_arrival_confluence (a0 a1 b0 b1 : Val4) :
    let stepL := (recombineVal (Val4.joinK a0 a1) b0, recombineHol (Val4.joinK a0 a1) b0)
    let stepR := (recombineVal a0 (Val4.joinK b0 b1), recombineHol a0 (Val4.joinK b0 b1))
    let both  := (recombineVal (Val4.joinK a0 a1) (Val4.joinK b0 b1),
                  recombineHol (Val4.joinK a0 a1) (Val4.joinK b0 b1))
    (Val4.joinK stepL.1 both.1 = both.1 ∧ Val4.joinK stepL.2 both.2 = both.2) ∧
    (Val4.joinK stepR.1 both.1 = both.1 ∧ Val4.joinK stepR.2 both.2 = both.2) := by
  rcases a0 with ⟨pa0, na0⟩; rcases a1 with ⟨pa1, na1⟩
  rcases b0 with ⟨pb0, nb0⟩; rcases b1 with ⟨pb1, nb1⟩
  cases pa0 <;> cases na0 <;> cases pa1 <;> cases na1 <;>
  cases pb0 <;> cases nb0 <;> cases pb1 <;> cases nb1 <;> decide

theorem recombine_z2_equivariant_and_hol_invariant (yPos yNeg : Val4) :
    recombineVal (Val4.negT yPos) (Val4.negT yNeg) = Val4.negT (recombineVal yPos yNeg) ∧
    recombineHol (Val4.negT yPos) (Val4.negT yNeg) = recombineHol yPos yNeg := by
  rcases yPos with ⟨p1, n1⟩; rcases yNeg with ⟨p2, n2⟩
  cases p1 <;> cases n1 <;> cases p2 <;> cases n2 <;> decide

theorem diamond_z2_equivariant (fPos fNeg : Val4 → Val4)
    (h_dual : ∀ u, fNeg (Val4.negT u) = Val4.negT (fPos u))
    (x : Val4) :
    (diamondRun fPos fNeg (Val4.negT x)).1 = Val4.negT (diamondRun fPos fNeg x).1 ∧
    (diamondRun fPos fNeg (Val4.negT x)).2 = (diamondRun fPos fNeg x).2 := by
  have hpol : polarize (Val4.negT x) = braidZ2 (polarize x) := by
    rcases x with ⟨p, n⟩; cases p <;> cases n <;> rfl
  have hnn_all : ∀ v : Val4, Val4.negT (Val4.negT v) = v := by
    intro v; rcases v with ⟨p, n⟩; cases p <;> cases n <;> rfl
  have hf1 : fPos (polarize (Val4.negT x)).1 = Val4.negT (fNeg (polarize x).2) := by
    rw [hpol]; simp only [braidZ2]
    have hd := h_dual (Val4.negT (polarize x).2)
    rw [hnn_all] at hd
    rw [hd, hnn_all]
  have hf2 : fNeg (polarize (Val4.negT x)).2 = Val4.negT (fPos (polarize x).1) := by
    rw [hpol]; simp only [braidZ2]
    exact h_dual (polarize x).1
  have hcomm : ∀ u v : Val4, recombineVal u v = recombineVal v u ∧
                             recombineHol u v = recombineHol v u := by
    intro u v; rcases u with ⟨p1, n1⟩; rcases v with ⟨p2, n2⟩
    cases p1 <;> cases n1 <;> cases p2 <;> cases n2 <;> decide
  dsimp only [diamondRun]
  rw [hf1, hf2, (hcomm _ _).1, (hcomm _ _).2]
  exact recombine_z2_equivariant_and_hol_invariant (fPos (polarize x).1) (fNeg (polarize x).2)

structure Sector where
  ePos : Bool
  mPos : Bool
  eNeg : Bool
  mNeg : Bool
  deriving DecidableEq, Repr

def Sector.vacuum : Sector := ⟨false, false, false, false⟩

def Sector.fuse (a b : Sector) : Sector :=
  ⟨a.ePos != b.ePos, a.mPos != b.mPos, a.eNeg != b.eNeg, a.mNeg != b.mNeg⟩

def Sector.swapFields (s : Sector) : Sector :=
  ⟨s.eNeg, s.mNeg, s.ePos, s.mPos⟩

theorem bne_left_comm (a b c : Bool) : (a != (b != c)) = (b != (a != c)) := by
  cases a <;> cases b <;> cases c <;> rfl

theorem Sector.fuse_assoc (a b c : Sector) :
    fuse (fuse a b) c = fuse a (fuse b c) := by
  rcases a with ⟨_, _, _, _⟩; rcases b with ⟨_, _, _, _⟩; rcases c with ⟨_, _, _, _⟩
  simp [fuse]

theorem Sector.fuse_four (a b c d : Sector) :
    fuse (fuse a b) (fuse c d) = fuse (fuse a c) (fuse b d) := by
  rcases a with ⟨_, _, _, _⟩; rcases b with ⟨_, _, _, _⟩
  rcases c with ⟨_, _, _, _⟩; rcases d with ⟨_, _, _, _⟩
  simp [fuse, bne_left_comm]

theorem Sector.fuse_self (a : Sector) : fuse a a = vacuum := by
  rcases a with ⟨_, _, _, _⟩; simp [fuse, vacuum]

theorem Sector.fuse_vacuum (a : Sector) : fuse a vacuum = a := by
  rcases a with ⟨_, _, _, _⟩; simp [fuse, vacuum]

structure BoundaryProjector where
  proj   : Sector → Sector
  linear : ∀ a b, proj (Sector.fuse a b) = Sector.fuse (proj a) (proj b)
  idem   : ∀ a, proj (proj a) = proj a

def netScreenedFlux (P : BoundaryProjector) : List Sector → Sector
  | []        => Sector.vacuum
  | c :: rest => Sector.fuse (P.proj c) (netScreenedFlux P rest)

def steerRailSplit (c delta : Sector) : Sector × Sector :=
  (Sector.fuse ⟨c.ePos, c.mPos, false, false⟩ delta,
   Sector.fuse ⟨false, false, c.eNeg, c.mNeg⟩ delta)

theorem steerRailSplit_raw_sum (c delta : Sector) :
    Sector.fuse (steerRailSplit c delta).1 (steerRailSplit c delta).2 = c := by
  rcases c with ⟨e1, m1, n1, k1⟩; rcases delta with ⟨e2, m2, n2, k2⟩
  cases e1 <;> cases m1 <;> cases n1 <;> cases k1 <;>
  cases e2 <;> cases m2 <;> cases n2 <;> cases k2 <;> rfl

theorem steerRailSplit_gauss_invariant
    (P_in P_out : BoundaryProjector)
    (h_scale : ∀ k, P_in.proj k = Sector.vacuum → P_out.proj k = Sector.vacuum)
    (c delta c_in c_out : Sector)
    (h_in : P_in.proj c_in = Sector.vacuum)
    (h_out : P_out.proj c_out = Sector.vacuum)
    (rest : List Sector) :
    netScreenedFlux P_out
      (Sector.fuse (steerRailSplit c delta).1 c_in ::
       Sector.fuse (steerRailSplit c delta).2 c_out :: rest) =
    netScreenedFlux P_out (c :: rest) := by
  simp only [netScreenedFlux]
  rw [← Sector.fuse_assoc, ← P_out.linear]
  rw [Sector.fuse_four, steerRailSplit_raw_sum]
  rw [P_out.linear, P_out.linear, h_scale c_in h_in, h_out]
  rw [Sector.fuse_vacuum, Sector.fuse_vacuum]

theorem diamond_gauss_conserved (P : BoundaryProjector)
    (c delta gamma : Sector) (rest : List Sector) :
    let cPos := Sector.fuse c delta
    let cNeg := delta
    let cOutVal := Sector.fuse (Sector.fuse cPos cNeg) gamma
    let cOutHol := gamma
    netScreenedFlux P (cOutVal :: cOutHol :: rest) = netScreenedFlux P (c :: rest) := by
  dsimp only [netScreenedFlux]
  rw [← Sector.fuse_assoc, ← P.linear]
  have h_cancel : Sector.fuse (Sector.fuse (Sector.fuse (Sector.fuse c delta) delta) gamma) gamma = c := by
    rw [Sector.fuse_assoc c delta delta, Sector.fuse_self delta, Sector.fuse_vacuum c]
    rw [Sector.fuse_assoc c gamma gamma, Sector.fuse_self gamma, Sector.fuse_vacuum c]
  rw [h_cancel]

-- ============================================================================
-- §3. Within-Epoch Monotonicity vs. Across-Epoch Guarded Feedback (`Tr_K`)
-- ============================================================================

theorem unguarded_combinational_feedback_no_fixpoint :
    ∀ x : Val4, x = Val4.negT x → x ≠ Val4.is ∧ x ≠ Val4.isNot := by
  intro x hx
  rcases x with ⟨p, n⟩
  cases p <;> cases n <;> simp [Val4.negT, Val4.is, Val4.isNot] at hx ⊢

/-- Number-free 2-step combinational sweep on height-2 `Val4`. -/
def sweep2 (step : Val4 → Val4) (v : Val4) : Val4 :=
  step (step v)

theorem sweep2_converges (step : Val4 → Val4)
    (h_mono : ∀ a b, RefinesK a b → RefinesK (step a) (step b)) :
    step (sweep2 step Val4.neither) = sweep2 step Val4.neither := by
  dsimp only [sweep2]
  have h0 : RefinesK Val4.neither (step Val4.neither) := by
    rcases (step Val4.neither) with ⟨p, n⟩; cases p <;> cases n <;> rfl
  have h1 : RefinesK (step Val4.neither) (step (step Val4.neither)) := h_mono _ _ h0
  have h2 : RefinesK (step (step Val4.neither)) (step (step (step Val4.neither))) := h_mono _ _ h1
  by_cases heq01 : step Val4.neither = Val4.neither
  · simp [heq01]
  · by_cases heq12 : step (step Val4.neither) = step Val4.neither
    · simp [heq12]
    · generalize hs3 : step (step (step Val4.neither)) = s3 at h2 ⊢
      generalize hs2 : step (step Val4.neither) = s2 at h1 h2 heq12 ⊢
      generalize hs1 : step Val4.neither = s1 at h0 h1 heq01 heq12
      rcases s1 with ⟨p1, n1⟩; rcases s2 with ⟨p2, n2⟩; rcases s3 with ⟨p3, n3⟩
      revert h0 h1 h2 heq01 heq12
      cases p1 <;> cases n1 <;> cases p2 <;> cases n2 <;> cases p3 <;> cases n3 <;> decide

structure GuardedLoop (State : Type) where
  comb      : State → Val4 → Val4 × Val4
  upd       : State → Val4 → State
  comb_mono : ∀ s u1 u2, RefinesK u1 u2 → RefinesK (comb s u1).1 (comb s u2).1

def GuardedLoop.runEpoch {State : Type} (L : GuardedLoop State)
    (s : State) (extIn : Val4) : Val4 × State :=
  let (outVal, prop) := L.comb s extIn
  (outVal, L.upd s prop)

def conflictClearingLoop : GuardedLoop Bool where
  comb := fun hadConflict extIn =>
    let masked := if hadConflict then Val4.mulP Val4.isNot extIn else extIn
    (masked, Val4.joinK masked (if hadConflict then Val4.is else Val4.neither))
  upd := fun _ prop =>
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

-- ============================================================================
-- §4. Combinator Synthesis on Non-Abelian D₄ & Number-Free Seam Credit
-- ============================================================================

theorem mul_isNot_pure (x : Val4) (hx : Val4.isPurePolarized x = true) :
    Val4.isPurePolarized (Val4.mulP Val4.isNot x) = true := by
  rcases x with ⟨p, n⟩; cases p <;> cases n <;> revert hx <;> decide

theorem pure_self_no_clash (x : Val4) (hx : Val4.isPurePolarized x = true) :
    Val4.isClash (Val4.joinK x x) = false := by
  rcases x with ⟨p, n⟩; cases p <;> cases n <;> revert hx <;> decide

inductive ProbePort where
  | p0
  | p1
  deriving DecidableEq, Repr

structure EnvState where
  s0 : Val4
  s1 : Val4
  deriving DecidableEq, Repr

def EnvState.WellFormed (e : EnvState) : Prop :=
  Val4.isPurePolarized e.s0 = true ∧ Val4.isPurePolarized e.s1 = true

def envInit : EnvState := ⟨Val4.is, Val4.is⟩

def envStep (e : EnvState) (p : ProbePort) : EnvState × Val4 :=
  match p with
  | .p0 =>
      let s0' := Val4.mulP Val4.isNot e.s0
      (⟨s0', e.s1⟩, s0')
  | .p1 =>
      (⟨e.s1, e.s0⟩, e.s0)

def runSpecialistU1 (r0 : Val4) (e : EnvState) (seq : List ProbePort) : Bool :=
  match seq with
  | [] => false
  | p :: rest =>
      let pred := match p with | .p0 => Val4.mulP Val4.isNot r0 | .p1 => r0
      let (e', obs) := envStep e p
      let clashed := Val4.isClash (Val4.joinK pred obs)
      let r0' := match p with | .p0 => obs | .p1 => r0
      clashed || runSpecialistU1 r0' e' rest

def runSpecialistU2 (q : Val4) (e : EnvState) (seq : List ProbePort) : Bool :=
  match seq with
  | [] => false
  | p :: rest =>
      let pred := q
      let (e', obs) := envStep e p
      let clashed := Val4.isClash (Val4.joinK pred obs)
      let q' := match p with | .p0 => q | .p1 => obs
      clashed || runSpecialistU2 q' e' rest

structure CompositeState where
  u1 : Val4
  u2 : Val4
  deriving DecidableEq, Repr

def compositeAct (st : CompositeState) (p : ProbePort) : Val4 :=
  match p with
  | .p0 => Val4.mulP Val4.isNot st.u1
  | .p1 => st.u1

def compositeSeamStep (st : CompositeState) (p : ProbePort) : CompositeState :=
  match p with
  | .p0 => ⟨Val4.mulP Val4.isNot st.u1, st.u2⟩
  | .p1 => ⟨st.u2, st.u1⟩

def runComposite (st : CompositeState) (e : EnvState) (seq : List ProbePort) : Bool :=
  match seq with
  | [] => false
  | p :: rest =>
      let pred := compositeAct st p
      let (e', obs) := envStep e p
      let clashed := Val4.isClash (Val4.joinK pred obs)
      let st' := compositeSeamStep st p
      clashed || runComposite st' e' rest

/-- Isolated specialists clash on switched probes (`[p₀, p₁, p₁]`, `[p₀, p₁, p₀]`, `[p₀]`), while wired composition passes. -/
theorem specialists_fail_alone_composite_succeeds :
    runSpecialistU1 Val4.is envInit [.p0, .p1, .p1] = true ∧
    runSpecialistU1 Val4.is envInit [.p0, .p1, .p0] = true ∧
    runSpecialistU2 Val4.is envInit [.p0] = true ∧
    runComposite ⟨Val4.is, Val4.is⟩ envInit [.p0, .p1, .p1] = false ∧
    runComposite ⟨Val4.is, Val4.is⟩ envInit [.p0, .p1, .p0] = false ∧
    runComposite ⟨Val4.is, Val4.is⟩ envInit [.p1, .p0, .p1] = false := by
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
      have hs0' : Val4.isPurePolarized (Val4.mulP Val4.isNot e.s0) = true :=
        mul_isNot_pure e.s0 h0
      have hnc :
          Val4.isClash (Val4.joinK (Val4.mulP Val4.isNot e.s0) (Val4.mulP Val4.isNot e.s0)) = false :=
        pure_self_no_clash (Val4.mulP Val4.isNot e.s0) hs0'
      dsimp [runComposite, compositeAct, compositeSeamStep, envStep]
      rw [hnc]
      exact ih ⟨Val4.mulP Val4.isNot e.s0, e.s1⟩ ⟨hs0', h1⟩
    | p1 =>
      have hnc : Val4.isClash (Val4.joinK e.s0 e.s0) = false :=
        pure_self_no_clash e.s0 h0
      dsimp [runComposite, compositeAct, compositeSeamStep, envStep]
      rw [hnc]
      exact ih ⟨e.s1, e.s0⟩ ⟨h1, h0⟩

theorem composite_universal_clash_free (seq : List ProbePort) :
    runComposite ⟨Val4.is, Val4.is⟩ envInit seq = false :=
  composite_inductive_clash_free envInit seq ⟨rfl, rfl⟩

inductive ObligationPhase where
  | fresh
  | mismatch
  | flux
  | slack
  | constraint
  deriving DecidableEq, Repr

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

theorem mismatch_buys_nothing {a b : ObligationPhase}
    (hreach : ValidObligationReach a b) (ha : isFailureSide a = true) :
    b ≠ .constraint := by
  induction hreach with
  | refl s =>
    intro hcon; subst hcon; cases ha
  | step hst _ ih =>
    exact ih (failure_side_closed hst ha)

/-- Number-free credit ownership subject: isolated unit `u1`, isolated unit `u2`, or composite `seamW`. -/
inductive CreditSubject where
  | atomU1
  | atomU2
  | seamW
  deriving DecidableEq, Repr

structure TaggedObligation where
  subject : CreditSubject
  phase   : ObligationPhase
  deriving DecidableEq, Repr

def hasConstraintFor (subj : CreditSubject) : List TaggedObligation → Bool
  | []        => false
  | o :: rest => ((o.subject == subj) && (o.phase == .constraint)) || hasConstraintFor subj rest

def hasEffectiveCredit (unit : CreditSubject) (L : List TaggedObligation) : Bool :=
  hasConstraintFor unit L || hasConstraintFor .seamW L

def hasFresh : List TaggedObligation → Bool
  | []        => false
  | o :: rest => (o.phase == .fresh) || hasFresh rest

/-- Advance failure-side obligations (`mismatch -> flux`, `flux -> slack`) with zero fresh inflow. -/
def relaxFailureStep : List TaggedObligation → List TaggedObligation
  | []        => []
  | o :: rest =>
      let p' := match o.phase with
        | .mismatch => .flux
        | .flux     => .slack
        | other     => other
      ⟨o.subject, p'⟩ :: relaxFailureStep rest

/-- Without fresh inflow (`hasFresh L = false`), failure-side relaxation never mints `constraint` for any subject. -/
theorem zero_inflow_mints_no_constraint (subj : CreditSubject) (L : List TaggedObligation) :
    hasConstraintFor subj (relaxFailureStep L) = hasConstraintFor subj L := by
  induction L with
  | nil => rfl
  | cons o rest ih =>
    rcases o with ⟨s, p⟩
    cases s <;> cases subj <;> cases p <;>
    simp only [relaxFailureStep, hasConstraintFor, ih] <;> rfl

/-- Passing a fresh probe on the wired composite appends `(seamW, constraint)`: standalone unit constraints stay untouched while both units gain effective retention credit via `seamW`. -/
theorem composite_pass_credits_seam_not_isolated_units (L : List TaggedObligation) :
    let L' := ⟨.seamW, .constraint⟩ :: L
    hasConstraintFor .seamW L' = true ∧
    hasConstraintFor .atomU1 L' = hasConstraintFor .atomU1 L ∧
    hasConstraintFor .atomU2 L' = hasConstraintFor .atomU2 L ∧
    hasEffectiveCredit .atomU1 L' = true ∧
    hasEffectiveCredit .atomU2 L' = true := by
  dsimp only [hasEffectiveCredit, hasConstraintFor]
  have h2 : (CreditSubject.seamW == CreditSubject.atomU1) = false := rfl
  have h3 : (CreditSubject.seamW == CreditSubject.atomU2) = false := rfl
  simp [h2, h3]

-- Headline axiom-footprint checks (Init core; zero Classical.choice, zero Quot.sound)
#print axioms one_output_monotone_nontrivial_stuck_at_both
#print axioms BranchOp.escapes_both
#print axioms BranchOp.monotonic
#print axioms diamond_monotonic
#print axioms diamond_arrival_confluence
#print axioms diamond_z2_equivariant
#print axioms steerRailSplit_gauss_invariant
#print axioms diamond_gauss_conserved
#print axioms unguarded_combinational_feedback_no_fixpoint
#print axioms sweep2_converges
#print axioms conflictClearingLoop_no_lockin
#print axioms specialists_fail_alone_composite_succeeds
#print axioms composite_universal_clash_free
#print axioms mismatch_buys_nothing
#print axioms zero_inflow_mints_no_constraint
#print axioms composite_pass_credits_seam_not_isolated_units

end CapsuleRuntime
