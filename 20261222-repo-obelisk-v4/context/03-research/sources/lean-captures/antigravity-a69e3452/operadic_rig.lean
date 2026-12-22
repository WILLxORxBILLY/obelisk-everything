namespace OperadicRig

-- ============================================================================
-- 0. Standalone Bool Algebra Helpers (No Init Collisions)
-- ============================================================================

theorem bool_false_or (b : Bool) : (false || b) = b := rfl

theorem bool_bne_self (a : Bool) : (a != a) = false := by
  cases a <;> rfl

theorem bool_bne_false (a : Bool) : (a != false) = a := by
  cases a <;> rfl

theorem bool_bne_assoc (a b c : Bool) : ((a != b) != c) = (a != (b != c)) := by
  cases a <;> cases b <;> cases c <;> rfl

theorem bool_bne_comm (a b : Bool) : (a != b) = (b != a) := by
  cases a <;> cases b <;> rfl

theorem bool_bne_four (a b c d : Bool) :
    ((a != b) != (c != d)) = ((a != c) != (b != d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

-- ============================================================================
-- 1. Boolean Group Rig 𝔹[ℤ₂] (`Val4`) & H⁰ Blindness
-- ============================================================================

structure Val4 where
  pos : Bool  -- Coefficient of 1 (Φ₊, "is")
  neg : Bool  -- Coefficient of u (Φ₋, "is not")
  deriving DecidableEq, Repr

namespace Val4

def zero : Val4 := ⟨false, false⟩ -- 0 = is neither
def one  : Val4 := ⟨true,  false⟩ -- 1 = is (multiplicative identity)
def u    : Val4 := ⟨false, true⟩  -- u = is not (field-swap involution, u² = 1)
def both : Val4 := ⟨true,  true⟩  -- 1 + u = is both (spin-1/2 absorber)

-- Rig addition (+): Markovian merge (⊔_k)
def add (x y : Val4) : Val4 :=
  ⟨x.pos || y.pos, x.neg || y.neg⟩

-- Rig multiplication (·): ℤ₂ convolution over 𝔹
def mul (x y : Val4) : Val4 :=
  ⟨(x.pos && y.pos) || (x.neg && y.neg),
   (x.pos && y.neg) || (x.neg && y.pos)⟩

def swapFields (x : Val4) : Val4 := ⟨x.neg, x.pos⟩

def Refines (x y : Val4) : Prop := add x y = y

-- Single-copy quadratic form q(p, n) = p·n / 2 (mod 1): true iff spin 1/2
def spinHalf (x : Val4) : Bool := x.pos && x.neg

-- Exact single-rail excitation check: true iff x ∈ {1, u}
def isDefinite (x : Val4) : Bool := x.pos != x.neg

theorem add_assoc (a b c : Val4) : add (add a b) c = add a (add b c) := by
  cases a with | mk p1 n1 =>
  cases b with | mk p2 n2 =>
  cases c with | mk p3 n3 =>
  cases p1 <;> cases n1 <;> cases p2 <;> cases n2 <;> cases p3 <;> cases n3 <;> rfl

theorem add_comm (a b : Val4) : add a b = add b a := by
  cases a with | mk p1 n1 =>
  cases b with | mk p2 n2 =>
  cases p1 <;> cases n1 <;> cases p2 <;> cases n2 <;> rfl

theorem add_idem (a : Val4) : add a a = a := by
  cases a with | mk p n =>
  cases p <;> cases n <;> rfl

theorem mul_assoc (a b c : Val4) : mul (mul a b) c = mul a (mul b c) := by
  cases a with | mk p1 n1 =>
  cases b with | mk p2 n2 =>
  cases c with | mk p3 n3 =>
  cases p1 <;> cases n1 <;> cases p2 <;> cases n2 <;> cases p3 <;> cases n3 <;> rfl

theorem mul_comm (a b : Val4) : mul a b = mul b a := by
  cases a with | mk p1 n1 =>
  cases b with | mk p2 n2 =>
  cases p1 <;> cases n1 <;> cases p2 <;> cases n2 <;> rfl

theorem mul_one (a : Val4) : mul a one = a := by
  cases a with | mk p n =>
  cases p <;> cases n <;> rfl

theorem u_sq : mul u u = one := rfl

theorem u_mul_eq_swap (x : Val4) : mul u x = swapFields x := by
  cases x with | mk p n =>
  cases p <;> cases n <;> rfl

-- Kramers-Wannier non-invertible defect absorption inside 𝔹[ℤ₂]
theorem kw_absorb : mul u both = both ∧ mul both both = both := ⟨rfl, rfl⟩

theorem mul_add (a x y : Val4) : mul a (add x y) = add (mul a x) (mul a y) := by
  cases a with | mk pa na =>
  cases x with | mk px nx =>
  cases y with | mk py ny =>
  cases pa <;> cases na <;> cases px <;> cases nx <;> cases py <;> cases ny <;> rfl

-- Every 𝔹[ℤ₂] multiplier is CALM-monotonic along ≤_k
theorem mul_monotonic_right (a x y : Val4) (h : Refines x y) :
    Refines (mul a x) (mul a y) := by
  unfold Refines at *
  rw [← mul_add a x y, h]

theorem no_both_evaporation (f : Val4 → Val4) (hext : ∀ x, Refines x (f x)) :
    f both ≠ zero := by
  intro hcontra
  have h : Refines both (f both) := hext both
  rw [hcontra] at h
  dsimp [Refines, add, both, zero] at h
  cases h

-- H⁰ Cohomological Blindness: shared polarity error (u·x + u·x = u·x) has spin 0
-- internally even though u·x clashes (spin 1/2) against ground truth x.
theorem h0_shared_bias_blind (x : Val4) (hx : isDefinite x = true) :
    spinHalf (add (mul u x) (mul u x)) = false ∧
    spinHalf (add (mul u x) x) = true := by
  cases x with | mk p n =>
  cases p <;> cases n <;> revert hx <;> decide

theorem definite_no_self_clash (x : Val4) (hx : isDefinite x = true) :
    spinHalf (add x x) = false := by
  cases x with | mk p n =>
  cases p <;> cases n <;> revert hx <;> decide

theorem definite_mul_u (x : Val4) (hx : isDefinite x = true) :
    isDefinite (mul u x) = true := by
  cases x with | mk p n =>
  cases p <;> cases n <;> revert hx <;> decide

end Val4

-- ============================================================================
-- 2. Punctured 2-Port 𝔹[ℤ₂] Transducers & Active Mediator Resolution
-- ============================================================================

structure Port2State where
  p0 : Val4
  p1 : Val4
  deriving DecidableEq, Repr

structure Transducer2x2 where
  g00 : Val4
  g01 : Val4
  g10 : Val4
  g11 : Val4
  deriving DecidableEq, Repr

def Transducer2x2.act (T : Transducer2x2) (inp : Port2State) : Port2State :=
  ⟨Val4.add (Val4.mul T.g00 inp.p0) (Val4.mul T.g01 inp.p1),
   Val4.add (Val4.mul T.g10 inp.p0) (Val4.mul T.g11 inp.p1)⟩

def wireTransducer : Transducer2x2 :=
  ⟨Val4.zero, Val4.one, Val4.one, Val4.zero⟩

def dualityTransducer : Transducer2x2 :=
  ⟨Val4.zero, Val4.u, Val4.u, Val4.zero⟩

-- Reconfiguring a mediator M from `wireTransducer` to `dualityTransducer` on
-- U₁(x) ↔ M ↔ U₂(u·x) eliminates spin-1/2 clash AND keeps both ports live (≠ 0).
theorem duality_mediator_resolves_clash (x : Val4) (hx : Val4.isDefinite x = true) :
    Val4.spinHalf (Val4.add x (wireTransducer.act ⟨x, Val4.mul Val4.u x⟩).p0) = true ∧
    Val4.spinHalf (Val4.add (wireTransducer.act ⟨x, Val4.mul Val4.u x⟩).p1 (Val4.mul Val4.u x)) = true ∧
    Val4.spinHalf (Val4.add x (dualityTransducer.act ⟨x, Val4.mul Val4.u x⟩).p0) = false ∧
    Val4.spinHalf (Val4.add (dualityTransducer.act ⟨x, Val4.mul Val4.u x⟩).p1 (Val4.mul Val4.u x)) = false ∧
    (dualityTransducer.act ⟨x, Val4.mul Val4.u x⟩).p0 ≠ Val4.zero ∧
    (dualityTransducer.act ⟨x, Val4.mul Val4.u x⟩).p1 ≠ Val4.zero := by
  cases x with | mk p n =>
  cases p <;> cases n <;> revert hx <;> decide

-- ============================================================================
-- 3. Non-Commutative Boundary Babbling & Contention Separation
-- ============================================================================

inductive PortId where
  | p0  -- Twist port: flips s0 ↦ u · s0, emits u · s0
  | p1  -- Exchange port: swaps (s0, s1) ↦ (s1, s0), emits transferred s0
  deriving DecidableEq, Repr

structure MediumState where
  s0 : Val4
  s1 : Val4
  deriving DecidableEq, Repr

def MediumState.WellFormed (m : MediumState) : Prop :=
  Val4.isDefinite m.s0 = true ∧ Val4.isDefinite m.s1 = true

def mediumInit : MediumState := ⟨Val4.one, Val4.one⟩

def mediumStep (m : MediumState) (p : PortId) : MediumState × Val4 :=
  match p with
  | .p0 =>
      let next0 := Val4.mul Val4.u m.s0
      (⟨next0, m.s1⟩, next0)
  | .p1 =>
      (⟨m.s1, m.s0⟩, m.s0)

def runMediumTrace (m : MediumState) (seq : List PortId) : List Val4 :=
  match seq with
  | [] => []
  | p :: rest =>
      let (m', obs) := mediumStep m p
      obs :: runMediumTrace m' rest

-- Sequential port probes do not commute (p₀ → p₁ ≠ p₁ → p₀)
theorem babble_noncommutative :
    runMediumTrace mediumInit [.p0, .p1] ≠ runMediumTrace mediumInit [.p1, .p0] ∧
    runMediumTrace mediumInit [.p0, .p1, .p0] ≠ runMediumTrace mediumInit [.p1, .p0, .p0] := by
  decide

structure PortCapsuleModel (σ : Type) where
  initState : σ
  portAct   : σ → PortId → Val4
  portUpd   : σ → PortId → Val4 → σ

def stepBabble {σ : Type} (C : PortCapsuleModel σ) (st : σ) (m : MediumState) (p : PortId) :
    σ × MediumState × Bool :=
  let pred := C.portAct st p
  let (m', obs) := mediumStep m p
  let clashed := Val4.spinHalf (Val4.add pred obs)
  let st' := C.portUpd st p obs
  (st', m', clashed)

def hasBabbleClash {σ : Type} (C : PortCapsuleModel σ) (st : σ) (m : MediumState)
    (seq : List PortId) : Bool :=
  match seq with
  | [] => false
  | p :: rest =>
      let (st', m', clashed) := stepBabble C st m p
      clashed || hasBabbleClash C st' m' rest

-- Decoupled / commutative hack: tracks p₀ locally, treats p₁ as uncoupled constant 1
def maskedHackModel : PortCapsuleModel Val4 where
  initState := Val4.one
  portAct q0 p :=
    match p with
    | .p0 => Val4.mul Val4.u q0
    | .p1 => Val4.one
  portUpd q0 p obs :=
    match p with
    | .p0 => obs
    | .p1 => q0

-- True stateful punctured-port transducer coupling its internal (s0, s1) rails
def trueCapsuleModel : PortCapsuleModel MediumState where
  initState := mediumInit
  portAct st p :=
    match p with
    | .p0 => Val4.mul Val4.u st.s0
    | .p1 => st.s0
  portUpd st p obs :=
    match p with
    | .p0 => ⟨obs, st.s1⟩
    | .p1 => ⟨st.s1, st.s0⟩

-- Masked hack passes single-port marginals and [p₁, p₀], but hits spin-1/2 BOTH on [p₀, p₁]
theorem maskedHack_passes_marginals_fails_switch :
    hasBabbleClash maskedHackModel maskedHackModel.initState mediumInit [.p0, .p0] = false ∧
    hasBabbleClash maskedHackModel maskedHackModel.initState mediumInit [.p1, .p1] = false ∧
    hasBabbleClash maskedHackModel maskedHackModel.initState mediumInit [.p1, .p0] = false ∧
    hasBabbleClash maskedHackModel maskedHackModel.initState mediumInit [.p0, .p1] = true := by
  decide

theorem trueCapsule_invariant (m : MediumState) (seq : List PortId)
    (hwf : m.WellFormed) :
    hasBabbleClash trueCapsuleModel m m seq = false := by
  induction seq generalizing m with
  | nil => rfl
  | cons p rest ih =>
    cases hwf with
    | intro h0 h1 =>
      cases p with
      | p0 =>
        have hnext0 : Val4.isDefinite (Val4.mul Val4.u m.s0) = true :=
          Val4.definite_mul_u m.s0 h0
        have hclash :
            Val4.spinHalf (Val4.add (Val4.mul Val4.u m.s0) (Val4.mul Val4.u m.s0)) = false :=
          Val4.definite_no_self_clash (Val4.mul Val4.u m.s0) hnext0
        dsimp [hasBabbleClash, stepBabble, trueCapsuleModel, mediumStep]
        rw [hclash, bool_false_or]
        exact ih ⟨Val4.mul Val4.u m.s0, m.s1⟩ ⟨hnext0, h1⟩
      | p1 =>
        have hclash : Val4.spinHalf (Val4.add m.s0 m.s0) = false :=
          Val4.definite_no_self_clash m.s0 h0
        dsimp [hasBabbleClash, stepBabble, trueCapsuleModel, mediumStep]
        rw [hclash, bool_false_or]
        exact ih ⟨m.s1, m.s0⟩ ⟨h1, h0⟩

-- True transducer stays tension-free (zero BOTH) on ALL babbling sequences of any length
theorem trueCapsule_clash_free (seq : List PortId) :
    hasBabbleClash trueCapsuleModel trueCapsuleModel.initState mediumInit seq = false :=
  trueCapsule_invariant mediumInit seq ⟨rfl, rfl⟩

-- ============================================================================
-- 4. SymTFT Seals (`capSeal`), Plasticity Invariance & Operadic Gauss Laws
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

theorem fuse_assoc (a b c : Sector) :
    fuse (fuse a b) c = fuse a (fuse b c) := by
  cases a with | mk ep1 mp1 en1 mn1 =>
  cases b with | mk ep2 mp2 en2 mn2 =>
  cases c with | mk ep3 mp3 en3 mn3 =>
  dsimp [fuse]
  rw [bool_bne_assoc ep1 ep2 ep3, bool_bne_assoc mp1 mp2 mp3,
      bool_bne_assoc en1 en2 en3, bool_bne_assoc mn1 mn2 mn3]

theorem fuse_comm (a b : Sector) : fuse a b = fuse b a := by
  cases a with | mk ep1 mp1 en1 mn1 =>
  cases b with | mk ep2 mp2 en2 mn2 =>
  dsimp [fuse]
  rw [bool_bne_comm ep1 ep2, bool_bne_comm mp1 mp2,
      bool_bne_comm en1 en2, bool_bne_comm mn1 mn2]

theorem fuse_self (a : Sector) : fuse a a = vacuum := by
  cases a with | mk ep mp en mn =>
  dsimp [fuse, vacuum]
  rw [bool_bne_self ep, bool_bne_self mp, bool_bne_self en, bool_bne_self mn]

theorem fuse_vacuum (a : Sector) : fuse a vacuum = a := by
  cases a with | mk ep mp en mn =>
  dsimp [fuse, vacuum]
  rw [bool_bne_false ep, bool_bne_false mp, bool_bne_false en, bool_bne_false mn]

theorem proj_split (p : Sector → Sector) (s : Sector) :
    fuse (p s) (fuse s (p s)) = s := by
  rw [fuse_comm s (p s), ← fuse_assoc (p s) (p s) s,
      fuse_self (p s), fuse_comm vacuum s, fuse_vacuum s]

theorem fuse_four_swap (a b c d : Sector) :
    fuse (fuse a b) (fuse c d) = fuse (fuse a c) (fuse b d) := by
  cases a with | mk a1 b1 c1 d1 =>
  cases b with | mk a2 b2 c2 d2 =>
  cases c with | mk a3 b3 c3 d3 =>
  cases d with | mk a4 b4 c4 d4 =>
  dsimp [fuse]
  rw [bool_bne_four a1 a2 a3 a4, bool_bne_four b1 b2 b3 b4,
      bool_bne_four c1 c2 c3 c4, bool_bne_four d1 d2 d3 d4]

theorem dipole_cancel (c1 c2 δ : Sector) :
    fuse (fuse c1 δ) (fuse c2 δ) = fuse c1 c2 := by
  cases c1 with | mk a1 b1 c1' d1 =>
  cases c2 with | mk a2 b2 c2' d2 =>
  cases δ  with | mk x  y  z   w  =>
  dsimp [fuse]
  rw [bool_bne_four a1 x a2 x, bool_bne_self x, bool_bne_false (a1 != a2),
      bool_bne_four b1 y b2 y, bool_bne_self y, bool_bne_false (b1 != b2),
      bool_bne_four c1' z c2' z, bool_bne_self z, bool_bne_false (c1' != c2'),
      bool_bne_four d1 w d2 w, bool_bne_self w, bool_bne_false (d1 != d2)]

end Sector

structure CapsuleSeal where
  proj      : Sector → Sector
  linear    : ∀ a b, proj (Sector.fuse a b) = Sector.fuse (proj a) (proj b)
  idem      : ∀ a, proj (proj a) = proj a
  symm      : ∀ a, proj (Sector.swapFields a) = Sector.swapFields (proj a)
  spin_zero : ∀ a, proj a = Sector.vacuum → Sector.isBoson a = true
  bosonic   : ∀ a b, proj a = Sector.vacuum → proj b = Sector.vacuum →
                Sector.braidsTrivially a b = true

def dualityProj (s : Sector) : Sector :=
  ⟨s.ePos != s.mNeg, false, s.eNeg != s.mPos, false⟩

theorem dualityProj_eq_vacuum (ep mp en mn : Bool) :
    dualityProj ⟨ep, mp, en, mn⟩ = Sector.vacuum → ep = mn ∧ en = mp := by
  cases ep <;> cases mp <;> cases en <;> cases mn <;> decide

theorem braids_cross_eq (mp1 mn1 mp2 mn2 : Bool) :
    Sector.braidsTrivially ⟨mn1, mp1, mp1, mn1⟩ ⟨mn2, mp2, mp2, mn2⟩ = true := by
  cases mp1 <;> cases mn1 <;> cases mp2 <;> cases mn2 <;> rfl

def dualityMarkovSeal : CapsuleSeal where
  proj := dualityProj
  linear := by
    intro ⟨ep1, mp1, en1, mn1⟩ ⟨ep2, mp2, en2, mn2⟩
    show Sector.mk ((ep1 != ep2) != (mn1 != mn2)) false ((en1 != en2) != (mp1 != mp2)) false =
         Sector.mk ((ep1 != mn1) != (ep2 != mn2)) false ((en1 != mp1) != (en2 != mp2)) false
    rw [bool_bne_four ep1 ep2 mn1 mn2, bool_bne_four en1 en2 mp1 mp2]
  idem := by
    intro ⟨ep, mp, en, mn⟩
    cases ep <;> cases mp <;> cases en <;> cases mn <;> rfl
  symm := by
    intro ⟨ep, mp, en, mn⟩
    rfl
  spin_zero := by
    intro ⟨ep, mp, en, mn⟩
    cases ep <;> cases mp <;> cases en <;> cases mn <;> decide
  bosonic := by
    intro ⟨ep1, mp1, en1, mn1⟩ ⟨ep2, mp2, en2, mn2⟩ ha hb
    cases dualityProj_eq_vacuum ep1 mp1 en1 mn1 ha with
    | intro h1 h2 =>
      cases dualityProj_eq_vacuum ep2 mp2 en2 mn2 hb with
      | intro h3 h4 =>
        rw [h1, h2, h3, h4]
        exact braids_cross_eq mp1 mn1 mp2 mn2

structure PuncturedCapsule where
  capSeal     : CapsuleSeal
  transducer  : Transducer2x2
  portInMail  : Port2State
  outerSector : Sector

def reconfigureTransducer (u : PuncturedCapsule) (nextT : Transducer2x2) :
    PuncturedCapsule :=
  { u with transducer := nextT }

def modifyCapsule (xs : List PuncturedCapsule) (idx : Nat)
    (f : PuncturedCapsule → PuncturedCapsule) : List PuncturedCapsule :=
  match xs, idx with
  | [], _ => []
  | u :: rest, 0 => f u :: rest
  | u :: rest, n + 1 => u :: modifyCapsule rest n f

-- Invariant 1 ("Two Stay Two"): neither plasticity nor contention deletes siblings
theorem modifyCapsule_length (xs : List PuncturedCapsule) (idx : Nat)
    (f : PuncturedCapsule → PuncturedCapsule) :
    (modifyCapsule xs idx f).length = xs.length := by
  induction xs generalizing idx with
  | nil => rfl
  | cons _ rest ih =>
    cases idx with
    | zero => rfl
    | succ n => exact congrArg Nat.succ (ih n)

-- Internal transducer plasticity preserves ∂U and ∂W SymTFT Gauss charges identically
theorem plasticity_gauss_invariant (SW : CapsuleSeal) (u : PuncturedCapsule)
    (nextT : Transducer2x2) (rest : Sector) :
    SW.proj (Sector.fuse (reconfigureTransducer u nextT).outerSector rest) =
    SW.proj (Sector.fuse u.outerSector rest) := rfl

def stepSeamCharge (S1 S2 : CapsuleSeal) (c1 c2 se δ : Sector) : Sector :=
  let raw1 := Sector.fuse c1 δ
  let c1'  := S1.proj raw1
  let res1 := Sector.fuse raw1 c1'
  let raw2 := Sector.fuse c2 δ
  let c2'  := S2.proj raw2
  let res2 := Sector.fuse raw2 c2'
  let se'  := Sector.fuse se (Sector.fuse res1 res2)
  Sector.fuse (Sector.fuse c1' c2') se'

theorem rearrange_seam (c1' c2' res1 res2 se : Sector) :
    Sector.fuse (Sector.fuse c1' c2') (Sector.fuse se (Sector.fuse res1 res2)) =
    Sector.fuse (Sector.fuse (Sector.fuse c1' res1) (Sector.fuse c2' res2)) se := by
  rw [Sector.fuse_comm se (Sector.fuse res1 res2),
      ← Sector.fuse_assoc (Sector.fuse c1' c2') (Sector.fuse res1 res2) se,
      Sector.fuse_four_swap c1' c2' res1 res2]

theorem stepSeamCharge_conserved (S1 S2 : CapsuleSeal) (c1 c2 se δ : Sector) :
    stepSeamCharge S1 S2 c1 c2 se δ = Sector.fuse (Sector.fuse c1 c2) se := by
  unfold stepSeamCharge
  dsimp only
  rw [rearrange_seam,
      Sector.proj_split S1.proj (Sector.fuse c1 δ),
      Sector.proj_split S2.proj (Sector.fuse c2 δ),
      Sector.dipole_cancel c1 c2 δ]

theorem non_destructive_seam_gauss
    (SW S1 S2 : CapsuleSeal) (c1 c2 se δ rest : Sector) :
    SW.proj (Sector.fuse (stepSeamCharge S1 S2 c1 c2 se δ) rest) =
    SW.proj (Sector.fuse (Sector.fuse (Sector.fuse c1 c2) se) rest) := by
  rw [stepSeamCharge_conserved]

theorem mediator_fission_gauss
    (SW SM : CapsuleSeal) (c1 c2 se rest : Sector) :
    let cM  := SM.proj se
    let res := Sector.fuse se cM
    SW.proj (Sector.fuse (Sector.fuse (Sector.fuse c1 c2) (Sector.fuse cM res)) rest) =
    SW.proj (Sector.fuse (Sector.fuse (Sector.fuse c1 c2) se) rest) := by
  dsimp only
  rw [Sector.proj_split SM.proj se]

end OperadicRig
