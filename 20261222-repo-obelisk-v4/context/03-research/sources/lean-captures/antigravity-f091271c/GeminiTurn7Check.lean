-- ============================================================================
-- 1. Four-Valued Dual-Rail Ontology & Spin-1/2 Obstruction
-- ============================================================================

structure Val4 where
  pos : Bool  -- Φ₊ witness ("is")
  neg : Bool  -- Φ₋ witness ("is not")
  deriving DecidableEq, Repr

namespace Val4

def neither : Val4 := ⟨false, false⟩
def is      : Val4 := ⟨true,  false⟩
def isNot   : Val4 := ⟨false, true⟩
def both    : Val4 := ⟨true,  true⟩

def swapFields (x : Val4) : Val4 := ⟨x.neg, x.pos⟩
def merge      (x y : Val4) : Val4 := ⟨x.pos || y.pos, x.neg || y.neg⟩
def Refines    (x y : Val4) : Prop := merge x y = y

-- Single-copy quadratic form parity q(p, n) = p·n / 2 (mod 1): true = spin 1/2
def spinHalf (x : Val4) : Bool := x.pos && x.neg

theorem both_is_fermionic : spinHalf both = true := rfl

-- Any extensive (intra-unit merge) update forbids ⟨1, 1⟩ → ⟨0, 0⟩ evaporation
theorem no_both_evaporation (f : Val4 → Val4)
    (hext : ∀ x, Refines x (f x)) :
    f both ≠ neither := by
  intro hcontra
  have h : Refines both (f both) := hext both
  rw [hcontra] at h
  dsimp [Refines, merge, both, neither] at h
  cases h

end Val4

-- ============================================================================
-- 2. Doubled SymTFT Sector (F₂⁴) & Φ₊ ↔ Φ₋ Equivariant Capsule Seals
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

-- Doubled bulk spin-0 check: single-rail (1,1,0,0) has spin 1/2 and fails this
def isBoson (s : Sector) : Bool :=
  !((s.ePos && s.mPos) != (s.eNeg && s.mNeg))

def braidsTrivially (a b : Sector) : Bool :=
  let pPos := (a.ePos && b.mPos) != (a.mPos && b.ePos)
  let pNeg := (a.eNeg && b.mNeg) != (a.mNeg && b.eNeg)
  !(pPos != pNeg)

end Sector

theorem bne_self_cancel (a : Bool) : (a != a) = false := by
  cases a <;> rfl

theorem bne_false_right (a : Bool) : (a != false) = a := by
  cases a <;> rfl

theorem bne_assoc (a b c : Bool) : ((a != b) != c) = (a != (b != c)) := by
  cases a <;> cases b <;> cases c <;> rfl

theorem bne_comm (a b : Bool) : (a != b) = (b != a) := by
  cases a <;> cases b <;> rfl

theorem bne_comm_mid (a b c d : Bool) :
    ((a != b) != (c != d)) = ((a != c) != (b != d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

theorem Sector.fuse_assoc (a b c : Sector) :
    Sector.fuse (Sector.fuse a b) c = Sector.fuse a (Sector.fuse b c) := by
  cases a with | mk ep1 mp1 en1 mn1 =>
  cases b with | mk ep2 mp2 en2 mn2 =>
  cases c with | mk ep3 mp3 en3 mn3 =>
  dsimp [Sector.fuse]
  rw [bne_assoc ep1 ep2 ep3, bne_assoc mp1 mp2 mp3,
      bne_assoc en1 en2 en3, bne_assoc mn1 mn2 mn3]

theorem Sector.fuse_comm (a b : Sector) :
    Sector.fuse a b = Sector.fuse b a := by
  cases a with | mk ep1 mp1 en1 mn1 =>
  cases b with | mk ep2 mp2 en2 mn2 =>
  dsimp [Sector.fuse]
  rw [bne_comm ep1 ep2, bne_comm mp1 mp2, bne_comm en1 en2, bne_comm mn1 mn2]

theorem Sector.fuse_self (a : Sector) :
    Sector.fuse a a = Sector.vacuum := by
  cases a with | mk ep mp en mn =>
  dsimp [Sector.fuse, Sector.vacuum]
  rw [bne_self_cancel ep, bne_self_cancel mp, bne_self_cancel en, bne_self_cancel mn]

theorem Sector.fuse_vacuum (a : Sector) :
    Sector.fuse a Sector.vacuum = a := by
  cases a with | mk ep mp en mn =>
  dsimp [Sector.fuse, Sector.vacuum]
  rw [bne_false_right ep, bne_false_right mp, bne_false_right en, bne_false_right mn]

-- Splitting raw sector into seal-projected charge ⊕ seam-trapped residual
theorem Sector.proj_split (p : Sector → Sector) (s : Sector) :
    Sector.fuse (p s) (Sector.fuse s (p s)) = s := by
  rw [Sector.fuse_comm s (p s), ← Sector.fuse_assoc (p s) (p s) s,
      Sector.fuse_self (p s), Sector.fuse_comm Sector.vacuum s, Sector.fuse_vacuum s]

theorem Sector.fuse_four_swap (a b c d : Sector) :
    Sector.fuse (Sector.fuse a b) (Sector.fuse c d) =
    Sector.fuse (Sector.fuse a c) (Sector.fuse b d) := by
  cases a with | mk a1 b1 c1 d1 =>
  cases b with | mk a2 b2 c2 d2 =>
  cases c with | mk a3 b3 c3 d3 =>
  cases d with | mk a4 b4 c4 d4 =>
  dsimp [Sector.fuse]
  rw [bne_comm_mid a1 a2 a3 a4, bne_comm_mid b1 b2 b3 b4,
      bne_comm_mid c1 c2 c3 c4, bne_comm_mid d1 d2 d3 d4]

theorem Sector.dipole_cancel (c1 c2 δ : Sector) :
    Sector.fuse (Sector.fuse c1 δ) (Sector.fuse c2 δ) = Sector.fuse c1 c2 := by
  cases c1 with | mk a1 b1 c1' d1 =>
  cases c2 with | mk a2 b2 c2' d2 =>
  cases δ  with | mk x  y  z   w  =>
  dsimp [Sector.fuse]
  rw [bne_comm_mid a1 x a2 x, bne_self_cancel x, bne_false_right (a1 != a2),
      bne_comm_mid b1 y b2 y, bne_self_cancel y, bne_false_right (b1 != b2),
      bne_comm_mid c1' z c2' z, bne_self_cancel z, bne_false_right (c1' != c2'),
      bne_comm_mid d1 w d2 w, bne_self_cancel w, bne_false_right (d1 != d2)]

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

-- Kramers-Wannier symmetric Markovian seal (compiles to SealMatrix 0x0609)
def dualityMarkovSeal : CapsuleSeal where
  proj := dualityProj
  linear := by
    intro ⟨ep1, mp1, en1, mn1⟩ ⟨ep2, mp2, en2, mn2⟩
    show Sector.mk ((ep1 != ep2) != (mn1 != mn2)) false ((en1 != en2) != (mp1 != mp2)) false =
         Sector.mk ((ep1 != mn1) != (ep2 != mn2)) false ((en1 != mp1) != (en2 != mp2)) false
    rw [bne_comm_mid ep1 ep2 mn1 mn2, bne_comm_mid en1 en2 mp1 mp2]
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

-- ============================================================================
-- 3. Non-Destructive Operadic Seam Merges & Mediator Fission Gauss Laws
-- ============================================================================

structure UnitCapsule where
  seal          : CapsuleSeal
  outerWitness  : Val4
  interiorState : Val4
  outerSector   : Sector

def modifyUnit (xs : List UnitCapsule) (idx : Nat) (f : UnitCapsule → UnitCapsule) :
    List UnitCapsule :=
  match xs, idx with
  | [], _ => []
  | u :: rest, 0 => f u :: rest
  | u :: rest, n + 1 => u :: modifyUnit rest n f

-- Invariant 1 ("Two Stay Two"): internal merges never delete or coalesce units
theorem modifyUnit_length (xs : List UnitCapsule) (idx : Nat) (f : UnitCapsule → UnitCapsule) :
    (modifyUnit xs idx f).length = xs.length := by
  induction xs generalizing idx with
  | nil => rfl
  | cons _ rest ih =>
    cases idx with
    | zero => rfl
    | succ n => exact congrArg Nat.succ (ih n)

-- Total sector of (U₁, U₂, seam) after non-destructive dipole exchange δ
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
      Sector.proj_split S1 (Sector.fuse c1 δ),
      Sector.proj_split S2 (Sector.fuse c2 δ),
      Sector.dipole_cancel c1 c2 δ]

-- Gauss's Law for non-destructive seam merges (holds for ANY heterogeneous S1, S2, SW)
theorem non_destructive_seam_gauss
    (SW S1 S2 : CapsuleSeal) (c1 c2 se δ rest : Sector) :
    SW.proj (Sector.fuse (stepSeamCharge S1 S2 c1 c2 se δ) rest) =
    SW.proj (Sector.fuse (Sector.fuse (Sector.fuse c1 c2) se) rest) := by
  rw [stepSeamCharge_conserved]

-- Gauss's Law for generative fission: spawning sibling mediator M from seam defect `se`
-- leaves U₁ (c1), U₂ (c2), and enclosing vessel seal SW strictly invariant.
theorem mediator_fission_gauss
    (SW SM : CapsuleSeal) (c1 c2 se rest : Sector) :
    let cM  := SM.proj se
    let res := Sector.fuse se cM
    SW.proj (Sector.fuse (Sector.fuse (Sector.fuse c1 c2) (Sector.fuse cM res)) rest) =
    SW.proj (Sector.fuse (Sector.fuse (Sector.fuse c1 c2) se) rest) := by
  dsimp only
  rw [Sector.proj_split SM se]
