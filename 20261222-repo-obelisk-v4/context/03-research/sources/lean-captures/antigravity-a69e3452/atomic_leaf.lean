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

namespace AtomicLeaf

def Val4.neither : Val4 := ⟨false, false⟩
def Val4.is      : Val4 := ⟨true,  false⟩
def Val4.isNot   : Val4 := ⟨false, true⟩
def Val4.both    : Val4 := ⟨true,  true⟩

def Val4.negT  (x : Val4) : Val4 := ⟨x.neg, x.pos⟩
def Val4.joinK (x y : Val4) : Val4 := ⟨x.pos || y.pos, x.neg || y.neg⟩
def Val4.meetK (x y : Val4) : Val4 := ⟨x.pos && y.pos, x.neg && y.neg⟩
def Val4.andT  (x y : Val4) : Val4 := ⟨x.pos && y.pos, x.neg || y.neg⟩
def Val4.orT   (x y : Val4) : Val4 := ⟨x.pos || y.pos, x.neg && y.neg⟩

-- B[Z2] polarity product (⊗_p): IS = 1, IS_NOT = u (u^2 = 1), BOTH = 1 + u
def Val4.mulP (x y : Val4) : Val4 :=
  ⟨(x.pos && y.pos) || (x.neg && y.neg),
   (x.pos && y.neg) || (x.neg && y.pos)⟩

-- True iff witness is pure IS ⟨1,0⟩ or pure IS_NOT ⟨0,1⟩ (conflict-free & non-vacuum)
def Val4.isPurePolarized (x : Val4) : Bool := x.pos != x.neg
def Val4.isConflictFree  (x : Val4) : Bool := !(x.pos && x.neg)

abbrev RefinesK (x y : Val4) : Prop := Val4.joinK x y = y
abbrev RefinesK2 (a b : Val4 × Val4) : Prop := RefinesK a.1 b.1 ∧ RefinesK a.2 b.2

-- ============================================================================
-- 1. B[Z2] Idempotent Commutative Group-Semiring Laws
-- ============================================================================

theorem mulP_assoc (a b c : Val4) :
    Val4.mulP (Val4.mulP a b) c = Val4.mulP a (Val4.mulP b c) := by
  cases a with | mk pa na =>
  cases b with | mk pb nb =>
  cases c with | mk pc nc =>
  cases pa <;> cases na <;> cases pb <;> cases nb <;> cases pc <;> cases nc <;> rfl

theorem mulP_comm (a b : Val4) : Val4.mulP a b = Val4.mulP b a := by
  cases a with | mk pa na =>
  cases b with | mk pb nb =>
  cases pa <;> cases na <;> cases pb <;> cases nb <;> rfl

theorem mulP_is (a : Val4) : Val4.mulP a Val4.is = a := by
  cases a with | mk p n => cases p <;> cases n <;> rfl

theorem mulP_neither (a : Val4) : Val4.mulP a Val4.neither = Val4.neither := by
  cases a with | mk p n => cases p <;> cases n <;> rfl

theorem mulP_isNot_eq_negT (a : Val4) : Val4.mulP Val4.isNot a = Val4.negT a := by
  cases a with | mk p n => cases p <;> cases n <;> rfl

theorem isNot_sq : Val4.mulP Val4.isNot Val4.isNot = Val4.is := rfl

theorem mulP_distrib_joinK (a b c : Val4) :
    Val4.mulP a (Val4.joinK b c) = Val4.joinK (Val4.mulP a b) (Val4.mulP a c) := by
  cases a with | mk pa na =>
  cases b with | mk pb nb =>
  cases c with | mk pc nc =>
  cases pa <;> cases na <;> cases pb <;> cases nb <;> cases pc <;> cases nc <;> rfl

-- ============================================================================
-- 2. 1-Output Scalar Ops & Arbitrary-Arity Trapping Theorem on BOTH (𝒩)
-- ============================================================================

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

theorem ScalarOp.eval_both_trapped (op : ScalarOp) :
    op.eval Val4.both Val4.both = Val4.both := by
  cases op <;> rfl

theorem refinesK_trans (a b c : Val4) :
    RefinesK a b → RefinesK b c → RefinesK a c := by
  cases a with | mk p1 n1 =>
  cases b with | mk p2 n2 =>
  cases c with | mk p3 n3 =>
  cases p1 <;> cases n1 <;> cases p2 <;> cases n2 <;> cases p3 <;> cases n3 <;> decide

theorem ScalarOp.mono_left (op : ScalarOp) (x1 x2 y : Val4) :
    RefinesK x1 x2 → RefinesK (op.eval x1 y) (op.eval x2 y) := by
  cases x1 with | mk p1 n1 =>
  cases x2 with | mk p2 n2 =>
  cases y  with | mk q  m  =>
  cases op <;>
  cases p1 <;> cases n1 <;> cases p2 <;> cases n2 <;> cases q <;> cases m <;> decide

theorem ScalarOp.mono_right (op : ScalarOp) (x y1 y2 : Val4) :
    RefinesK y1 y2 → RefinesK (op.eval x y1) (op.eval x y2) := by
  cases x  with | mk p  n  =>
  cases y1 with | mk q1 m1 =>
  cases y2 with | mk q2 m2 =>
  cases op <;>
  cases p <;> cases n <;> cases q1 <;> cases m1 <;> cases q2 <;> cases m2 <;> decide

theorem ScalarOp.monotonic (op : ScalarOp) (x1 x2 y1 y2 : Val4)
    (hx : RefinesK x1 x2) (hy : RefinesK y1 y2) :
    RefinesK (op.eval x1 y1) (op.eval x2 y2) :=
  refinesK_trans _ _ _ (op.mono_left x1 x2 y1 hx) (op.mono_right x2 y1 y2 hy)

theorem negT_fixed_iff (v : Val4) :
    Val4.negT v = v ↔ (v = Val4.neither ∨ v = Val4.both) := by
  cases v with | mk p n => cases p <;> cases n <;> decide

theorem refinesK_both (v : Val4) : RefinesK v Val4.both := by
  cases v with | mk p n => cases p <;> cases n <;> rfl

theorem eq_neither_of_refinesK_neither (v : Val4) (h : RefinesK v Val4.neither) :
    v = Val4.neither := by
  cases v with | mk p n => cases p <;> cases n <;> exact h

-- General 1-Output Trapping Theorem: ANY ¬_t-equivariant 1-output gate/circuit
-- of arbitrary arity ι lands in {NEITHER, BOTH} on all-BOTH inputs (never IS or IS_NOT).
theorem one_output_equivariant_trapped {ι : Type}
    (f : (ι → Val4) → Val4)
    (h_equiv : ∀ xs : ι → Val4, f (fun i => Val4.negT (xs i)) = Val4.negT (f xs)) :
    f (fun _ => Val4.both) = Val4.neither ∨ f (fun _ => Val4.both) = Val4.both := by
  have h_in : (fun _ : ι => Val4.negT Val4.both) = (fun _ : ι => Val4.both) := rfl
  have h_fix : Val4.negT (f (fun _ => Val4.both)) = f (fun _ => Val4.both) := by
    rw [← h_equiv (fun _ => Val4.both), h_in]
  exact (negT_fixed_iff (f (fun _ => Val4.both))).mp h_fix

-- Monotone Strengthening: ANY non-trivial ≤_k-monotone ¬_t-equivariant 1-output
-- gate/circuit is strictly stuck at BOTH on all-BOTH inputs.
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

-- ============================================================================
-- 3. 2-Port Non-Invertible Direct-Sum Branching (1 ⊕ η) & Z2-Braided Escape
-- ============================================================================

def braidZ2 (p : Val4 × Val4) : Val4 × Val4 :=
  (Val4.negT p.2, Val4.negT p.1)

theorem braidZ2_fixed_iff (p : Val4 × Val4) :
    braidZ2 p = p ↔ p.1 = Val4.negT p.2 := by
  cases p with | mk a b =>
  cases a with | mk pa na =>
  cases b with | mk pb nb =>
  cases pa <;> cases na <;> cases pb <;> cases nb <;> decide

def polarize (x : Val4) : Val4 × Val4 :=
  (⟨x.pos, false⟩, ⟨false, x.neg⟩)

theorem polarize_reconstruct (x : Val4) :
    Val4.joinK (polarize x).1 (polarize x).2 = x ∧
    Val4.meetK (polarize x).1 (polarize x).2 = Val4.neither ∧
    Val4.isConflictFree (polarize x).1 = true ∧
    Val4.isConflictFree (polarize x).2 = true := by
  cases x with | mk p n => cases p <;> cases n <;> decide

theorem polarize_monotonic (x1 x2 : Val4) :
    RefinesK x1 x2 → RefinesK2 (polarize x1) (polarize x2) := by
  cases x1 with | mk p1 n1 =>
  cases x2 with | mk p2 n2 =>
  cases p1 <;> cases n1 <;> cases p2 <;> cases n2 <;> decide

inductive BranchOp where
  | polarizeLeft : BranchOp  -- ⟨p, n⟩ ↦ (⟨p, 0⟩_{Out0}, ⟨0, n⟩_{Out1})
  | mergeSplit   : BranchOp  -- polarize (x ⊔_k y)
  | kwCollide    : BranchOp  -- polarize (x ⊓_k y)
  | kwFusion     : BranchOp  -- polarize (x ⊗_p y): Kramers-Wannier 𝒩 ⊗ 𝒩 → 1 ⊕ η
  deriving DecidableEq, Repr

def BranchOp.eval (op : BranchOp) (x y : Val4) : Val4 × Val4 :=
  match op with
  | .polarizeLeft => polarize x
  | .mergeSplit   => polarize (Val4.joinK x y)
  | .kwCollide    => polarize (Val4.meetK x y)
  | .kwFusion     => polarize (Val4.mulP x y)

-- 2-Output Escape Theorem: Every BranchOp unpacks BOTH into pure (IS, IS_NOT) = 1 ⊕ η
theorem BranchOp.escapes_both (op : BranchOp) :
    op.eval Val4.both Val4.both = (Val4.is, Val4.isNot) ∧
    Val4.isPurePolarized (op.eval Val4.both Val4.both).1 = true ∧
    Val4.isPurePolarized (op.eval Val4.both Val4.both).2 = true := by
  cases op <;> decide

-- 100% CALM ≤_k-monotonicity across both outbound ports
theorem BranchOp.monotonic (op : BranchOp) (x1 x2 y1 y2 : Val4)
    (hx : RefinesK x1 x2) (hy : RefinesK y1 y2) :
    RefinesK2 (op.eval x1 y1) (op.eval x2 y2) := by
  cases op with
  | polarizeLeft => exact polarize_monotonic x1 x2 hx
  | mergeSplit   => exact polarize_monotonic _ _ (ScalarOp.monotonic .joinK x1 x2 y1 y2 hx hy)
  | kwCollide    => exact polarize_monotonic _ _ (ScalarOp.monotonic .meetK x1 x2 y1 y2 hx hy)
  | kwFusion     => exact polarize_monotonic _ _ (ScalarOp.monotonic .mulP  x1 x2 y1 y2 hx hy)

-- Diagonal & Chiral Z2-braided equivariance (swapping Φ+ <-> Φ- braids Out0 <-> Out1)
theorem polarize_diag_braid (x : Val4) :
    polarize (Val4.negT x) = braidZ2 (polarize x) := by
  cases x with | mk p n => cases p <;> cases n <;> rfl

theorem mergeSplit_diag_braid (x y : Val4) :
    BranchOp.eval .mergeSplit (Val4.negT x) (Val4.negT y) =
    braidZ2 (BranchOp.eval .mergeSplit x y) := by
  cases x with | mk p1 n1 =>
  cases y with | mk p2 n2 =>
  cases p1 <;> cases n1 <;> cases p2 <;> cases n2 <;> rfl

theorem kwCollide_diag_braid (x y : Val4) :
    BranchOp.eval .kwCollide (Val4.negT x) (Val4.negT y) =
    braidZ2 (BranchOp.eval .kwCollide x y) := by
  cases x with | mk p1 n1 =>
  cases y with | mk p2 n2 =>
  cases p1 <;> cases n1 <;> cases p2 <;> cases n2 <;> rfl

theorem kwFusion_chiral_braid (x y : Val4) :
    BranchOp.eval .kwFusion (Val4.negT x) y = braidZ2 (BranchOp.eval .kwFusion x y) ∧
    BranchOp.eval .kwFusion x (Val4.negT y) = braidZ2 (BranchOp.eval .kwFusion x y) := by
  constructor
  · cases x with | mk p1 n1 =>
    cases y with | mk p2 n2 =>
    cases p1 <;> cases n1 <;> cases p2 <;> cases n2 <;> rfl
  · cases x with | mk p1 n1 =>
    cases y with | mk p2 n2 =>
    cases p1 <;> cases n1 <;> cases p2 <;> cases n2 <;> rfl

theorem kwFusion_table :
    BranchOp.eval .kwFusion Val4.is    Val4.is    = (Val4.is,      Val4.neither) ∧
    BranchOp.eval .kwFusion Val4.is    Val4.isNot = (Val4.neither, Val4.isNot)   ∧
    BranchOp.eval .kwFusion Val4.isNot Val4.isNot = (Val4.is,      Val4.neither) ∧
    BranchOp.eval .kwFusion Val4.isNot Val4.both  = (Val4.is,      Val4.isNot)   ∧
    BranchOp.eval .kwFusion Val4.both  Val4.both  = (Val4.is,      Val4.isNot) := by
  decide

-- ============================================================================
-- 4. Gauss-Conserving 2-Port Defect Steering on ∂U
-- ============================================================================

def Sector.vacuum : Sector := ⟨false, false, false, false⟩

def Sector.fuse (a b : Sector) : Sector :=
  ⟨a.ePos != b.ePos, a.mPos != b.mPos, a.eNeg != b.eNeg, a.mNeg != b.mNeg⟩

def Sector.swapFields (s : Sector) : Sector :=
  ⟨s.eNeg, s.mNeg, s.ePos, s.mPos⟩

theorem bne_assoc (a b c : Bool) : ((a != b) != c) = (a != (b != c)) := by
  cases a <;> cases b <;> cases c <;> rfl

theorem bne_four (a b c d : Bool) : ((a != b) != (c != d)) = ((a != c) != (b != d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

theorem bne_self  (a : Bool) : (a != a) = false := by cases a <;> rfl
theorem bne_false (a : Bool) : (a != false) = a := by cases a <;> rfl

theorem bne_cancel_right (a d : Bool) : ((a != d) != (false != d)) = a := by
  cases a <;> cases d <;> rfl

theorem bne_cancel_left (a d : Bool) : ((false != d) != (a != d)) = a := by
  cases a <;> cases d <;> rfl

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

def braidsTrivially (a b : Sector) : Bool :=
  let pPos := (a.ePos && b.mPos) != (a.mPos && b.ePos)
  let pNeg := (a.eNeg && b.mNeg) != (a.mNeg && b.eNeg)
  !(pPos != pNeg)

structure CapsuleSeal where
  proj    : Sector → Sector
  linear  : ∀ a b, proj (Sector.fuse a b) = Sector.fuse (proj a) (proj b)
  idem    : ∀ a, proj (proj a) = proj a
  bosonic : ∀ a b, proj a = Sector.vacuum → proj b = Sector.vacuum →
              braidsTrivially a b = true

def netScreenedFlux (S : CapsuleSeal) : List Sector → Sector
  | []        => Sector.vacuum
  | c :: rest => Sector.fuse (S.proj c) (netScreenedFlux S rest)

-- General dipole steering: c ↦ (c ⊕ δ, δ)
def steerDipole (c delta : Sector) : Sector × Sector :=
  (Sector.fuse c delta, delta)

-- Symmetric field-rail steering: c ↦ ((e+, m+, 0, 0) ⊕ δ, (0, 0, e-, m-) ⊕ δ)
def steerRailSplit (c delta : Sector) : Sector × Sector :=
  (Sector.fuse ⟨c.ePos, c.mPos, false, false⟩ delta,
   Sector.fuse ⟨false, false, c.eNeg, c.mNeg⟩ delta)

theorem steerDipole_raw_sum (c delta : Sector) :
    Sector.fuse (steerDipole c delta).1 (steerDipole c delta).2 = c := by
  simp only [steerDipole]
  rw [Sector.fuse_assoc, Sector.fuse_self, Sector.fuse_vacuum]

theorem steerRailSplit_raw_sum (c delta : Sector) :
    Sector.fuse (steerRailSplit c delta).1 (steerRailSplit c delta).2 = c := by
  rcases c with ⟨e1, m1, n1, k1⟩; rcases delta with ⟨e2, m2, n2, k2⟩
  cases e1 <;> cases m1 <;> cases n1 <;> cases k1 <;>
  cases e2 <;> cases m2 <;> cases n2 <;> cases k2 <;> rfl

theorem steerRailSplit_braid_equivariant (c delta : Sector)
    (h_sym : Sector.swapFields delta = delta) :
    steerRailSplit (Sector.swapFields c) delta =
    (Sector.swapFields (steerRailSplit c delta).2,
     Sector.swapFields (steerRailSplit c delta).1) := by
  rcases c with ⟨e1, m1, n1, k1⟩; rcases delta with ⟨e2, m2, n2, k2⟩
  revert h_sym
  cases e1 <;> cases m1 <;> cases n1 <;> cases k1 <;>
  cases e2 <;> cases m2 <;> cases n2 <;> cases k2 <;> decide

theorem steerDipole_gauss_invariant (S : CapsuleSeal) (c delta : Sector) (rest : List Sector) :
    netScreenedFlux S ((steerDipole c delta).1 :: (steerDipole c delta).2 :: rest) =
    netScreenedFlux S (c :: rest) := by
  simp only [netScreenedFlux]
  rw [← Sector.fuse_assoc, ← S.linear, steerDipole_raw_sum]

-- Full scale-coarsening Gauss invariance under 2-port rail-split defect steering
theorem steerRailSplit_gauss_invariant
    (S_in S_out : CapsuleSeal)
    (h_scale : ∀ k, S_in.proj k = Sector.vacuum → S_out.proj k = Sector.vacuum)
    (c delta c_in c_out : Sector)
    (h_in : S_in.proj c_in = Sector.vacuum)
    (h_out : S_out.proj c_out = Sector.vacuum)
    (rest : List Sector) :
    netScreenedFlux S_out
      (Sector.fuse (steerRailSplit c delta).1 c_in ::
       Sector.fuse (steerRailSplit c delta).2 c_out :: rest) =
    netScreenedFlux S_out (c :: rest) := by
  simp only [netScreenedFlux]
  rw [← Sector.fuse_assoc, ← S_out.linear]
  rw [Sector.fuse_four, steerRailSplit_raw_sum]
  rw [S_out.linear, S_out.linear, h_scale c_in h_in, h_out]
  rw [Sector.fuse_vacuum, Sector.fuse_vacuum]

-- ============================================================================
-- 5. Counterfactual Rendezvous Interferometer (Adjoint of 2-Port BranchOp)
-- ============================================================================

-- Trap 1: Raw joinK (⊔_k) leaks premature half-evaluated branches before rendezvous
theorem joinK_premature_leak :
    Val4.joinK Val4.is Val4.neither = Val4.is := rfl

-- Trap 2: Raw meetK (⊓_k) erases genuine opposing pure branches into fake vacuum
theorem meetK_fake_vacuum_on_conflict :
    Val4.meetK Val4.is Val4.isNot = Val4.neither := rfl

-- Multiplicative B[Z2] Rendezvous Gate: NEITHER if either branch is NEITHER, else BOTH
def rendezvousGate (yPos yNeg : Val4) : Val4 :=
  Val4.mulP Val4.both (Val4.mulP yPos yNeg)

-- Out_val: Synchronized Counterfactual Value (waits for both; modal □ on agreement; BOTH on conflict)
def syncJoin (yPos yNeg : Val4) : Val4 :=
  Val4.meetK (Val4.joinK yPos yNeg) (rendezvousGate yPos yNeg)

-- Out_hol: 2-Cell Plaquette Holonomy / Interference (0 while in flight; 1 = IS if equal; u = IS_NOT if opposed)
def holonomyJoin (yPos yNeg : Val4) : Val4 :=
  Val4.mulP yPos yNeg

def interferometerJoin (yPos yNeg : Val4) : Val4 × Val4 :=
  (syncJoin yPos yNeg, holonomyJoin yPos yNeg)

theorem interferometer_waits_left (y : Val4) :
    interferometerJoin Val4.neither y = (Val4.neither, Val4.neither) := by
  rcases y with ⟨p, n⟩; cases p <;> cases n <;> rfl

theorem interferometer_waits_right (y : Val4) :
    interferometerJoin y Val4.neither = (Val4.neither, Val4.neither) := by
  rcases y with ⟨p, n⟩; cases p <;> cases n <;> rfl

theorem interferometer_pure_table :
    interferometerJoin Val4.is    Val4.is    = (Val4.is,    Val4.is)    ∧
    interferometerJoin Val4.isNot Val4.isNot = (Val4.isNot, Val4.is)    ∧
    interferometerJoin Val4.is    Val4.isNot = (Val4.both,  Val4.isNot) ∧
    interferometerJoin Val4.isNot Val4.is    = (Val4.both,  Val4.isNot) := by
  decide

theorem interferometer_monotonic (a1 a2 b1 b2 : Val4)
    (ha : RefinesK a1 a2) (hb : RefinesK b1 b2) :
    RefinesK2 (interferometerJoin a1 b1) (interferometerJoin a2 b2) := by
  rcases a1 with ⟨p1, n1⟩; rcases a2 with ⟨p2, n2⟩
  rcases b1 with ⟨q1, m1⟩; rcases b2 with ⟨q2, m2⟩
  revert ha hb
  cases p1 <;> cases n1 <;> cases p2 <;> cases n2 <;>
  cases q1 <;> cases m1 <;> cases q2 <;> cases m2 <;> decide

theorem interferometer_z2_gauge (yPos yNeg : Val4) :
    syncJoin (Val4.negT yPos) (Val4.negT yNeg) = Val4.negT (syncJoin yPos yNeg) ∧
    holonomyJoin (Val4.negT yPos) (Val4.negT yNeg) = holonomyJoin yPos yNeg := by
  rcases yPos with ⟨p1, n1⟩; rcases yNeg with ⟨p2, n2⟩
  cases p1 <;> cases n1 <;> cases p2 <;> cases n2 <;> decide

end AtomicLeaf
