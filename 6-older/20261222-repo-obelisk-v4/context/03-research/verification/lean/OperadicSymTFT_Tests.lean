/-
  Obelisk v4 — Operadic SymTFT Capsule & Punctured Boundary Algebra Tests
  Pinned toolchain: leanprover/lean4:v4.36.0 (Init core only; zero Mathlib, zero Nat/Int).
  Axiom standard: zero sorry, zero Classical.choice, zero Quot.sound, zero custom axioms.

  Scope note (Antirule & Tier 3 boundary):
  This file lives in `context/03-research/verification/lean/` cleanly separated from the
  Tier 1 invariants floor (`context/01-invariants/`). It kernel-checks the finite discrete
  algebra underlying the post-cutoff Operadic SymTFT Capsule hypothesis
  (`context/03-research/operadic-symtft-capsule-hypothesis.md`).
  What is kernel-checked here is strictly finite Boolean rig / Belnap bilattice algebra
  (Val4 = B[Z₂]) and 4-bit F₂⁴ symplectic linear algebra:
    1. Single-copy spin-1/2 parity of `both` (`both_is_fermionic`), extensive
       non-evaporation (`no_both_evaporation`), Belnap bilattice clone realization of
       the B[Z₂] polarity product (`mul_eq_bilattice_clone`), the single-output `both`
       fixpoint trap (`single_output_both_trap`), and multi-port pure-rail fission
       (`fission_recovers_merge`).
    2. F₂⁴ doubled symplectic sectors (`Sector`), general spin-zero bosonic projectors
       (`SymplecticSeal`) and Φ₊ ↔ Φ₋ equivariant seals (`CapsuleSeal`), including the
       four canonical equivariant seals (`transparentSeal` 0x8421, `electricSeal` 0x8020,
       `magneticSeal` 0x0401, `dualityMarkovSeal` 0x0609) and an explicit chiral rank-3
       sub-seal (`chiralElectricPlusSeal` 0x8420).
    3. Number-free capsule list spine preservation (`modifyAt_sameSpine`), non-destructive
       dipole seam Gauss conservation (`non_destructive_seam_gauss`), and generative
       mediator fission conservation (`mediator_fission_gauss`).
    4. Multi-port Punctured Gauss's Law (`scale_coarsening_iff`, `punctured_gauss_law`,
       `top_down_stokes_jump`), the constructive Symplectic Horizon Bound
       (`no_sub_lagrangian_seal`: no spin-zero bosonic projector annihilates a ≥ 3D
       subspace of F₂⁴, so rank(π_U) ≥ 2), and the characteristic-2 Maschke chirality
       obstruction (`no_rank_three_equivariant_seal`: no Φ-equivariant linear idempotent
       has a 1D kernel, so rank-3 Markovian coarsening necessarily breaks Φ-symmetry).

  Physical SymTFT, Swiss-Cheese operad, Kramers–Wannier defect, and spin-foam readings
  remain Tier 3 formal candidate bridges / analogies (`FCB` / `ANA`), not theorems here.
-/

namespace OperadicSymTFT

/-! ## §1. Four-Valued Dual-Rail Cell (`Val4 = B[Z₂]`) & Single-Output `BOTH` Trap -/

structure Val4 where
  pos : Bool  -- Φ₊ witness ("is")
  neg : Bool  -- Φ₋ witness ("is not")
  deriving DecidableEq, Repr

namespace Val4

def neither : Val4 := ⟨false, false⟩
def is      : Val4 := ⟨true,  false⟩
def isNot   : Val4 := ⟨false, true⟩
def both    : Val4 := ⟨true,  true⟩

/-- Mirror swap Φ₊ ↔ Φ₋ (truth-order negation `negT`). -/
def swapFields (x : Val4) : Val4 := ⟨x.neg, x.pos⟩

/-- Knowledge-order join (`⊕_K`, idempotent merge). -/
def merge (x y : Val4) : Val4 := ⟨x.pos || y.pos, x.neg || y.neg⟩

/-- Knowledge-order meet (`⊗_K`, consensus). -/
def meetK (x y : Val4) : Val4 := ⟨x.pos && y.pos, x.neg && y.neg⟩

/-- Truth-order disjunction (`∨_T`). -/
def orT (x y : Val4) : Val4 := ⟨x.pos || y.pos, x.neg && y.neg⟩

/-- Truth-order conjunction (`∧_T`). -/
def andT (x y : Val4) : Val4 := ⟨x.pos && y.pos, x.neg || y.neg⟩

/-- Boolean group-rig polarity product (`B[Z₂]`, where `is` = 1 and `isNot` = u with `u² = 1`). -/
def mul (x y : Val4) : Val4 :=
  ⟨(x.pos && y.pos) || (x.neg && y.neg),
   (x.pos && y.neg) || (x.neg && y.pos)⟩

def Refines (x y : Val4) : Prop := merge x y = y

/-- Single-copy quadratic form parity `q(p, n) = p·n / 2 (mod 1)`: `true` marks spin 1/2. -/
def spinHalf (x : Val4) : Bool := x.pos && x.neg

theorem both_is_fermionic : spinHalf both = true := rfl

/-- Any `Refines`-extensive single-cell update forbids `both → neither` evaporation. -/
theorem no_both_evaporation (f : Val4 → Val4)
    (hext : ∀ x, Refines x (f x)) :
    f both ≠ neither := by
  intro hcontra
  have h : Refines both (f both) := hext both
  rw [hcontra] at h
  dsimp [Refines, merge, both, neither] at h
  cases h

/-- `B[Z₂]` multiplication lies inside the Belnap bilattice clone `(negT, joinK, meetK)`
    with constants `is` and `isNot`. -/
theorem mul_eq_bilattice_clone (x y : Val4) :
    mul x y =
      merge
        (merge (meetK (meetK x y) is)
               (swapFields (meetK (meetK x y) isNot)))
        (merge (meetK (meetK x (swapFields y)) isNot)
               (swapFields (meetK (meetK x (swapFields y)) is))) := by
  cases x with | mk xp xn =>
  cases y with | mk yp yn =>
  cases xp <;> cases xn <;> cases yp <;> cases yn <;> rfl

/-- Single-Output `BOTH` Trap: every basic Belnap bilattice operation and `B[Z₂]` product
    maps `(both, both)` back to `both`. Unpacking `both` into pure counterfactual rails
    therefore cannot be achieved by a single-output `Val4` gate on `both`-saturated inputs. -/
theorem single_output_both_trap :
    swapFields both = both ∧
    merge both both = both ∧
    meetK both both = both ∧
    orT both both = both ∧
    andT both both = both ∧
    mul both both = both :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Two-port branching fission (`1 ⊕ η`) splits `both` into pure spin-0 rails `(is, isNot)`
    whose join recovers `both` without information loss. -/
def fissionRails (x : Val4) : Val4 × Val4 :=
  (meetK x is, meetK x isNot)

theorem fission_recovers_merge (x : Val4) :
    merge (fissionRails x).1 (fissionRails x).2 = x ∧
    spinHalf (fissionRails x).1 = false ∧
    spinHalf (fissionRails x).2 = false := by
  cases x with | mk xp xn =>
  cases xp <;> cases xn <;> decide

end Val4

/-! ## §2. Doubled Symplectic Sector (`F₂⁴`) & Equivariant vs. Chiral Seals -/

structure Sector where
  ePos : Bool
  mPos : Bool
  eNeg : Bool
  mNeg : Bool
  deriving DecidableEq, Repr

theorem bne_self_cancel (a : Bool) : (a != a) = false := by
  cases a <;> rfl

theorem bne_false_right (a : Bool) : (a != false) = a := by
  cases a <;> rfl

theorem false_bne_right (a : Bool) : (false != a) = a := by
  cases a <;> rfl

theorem bne_assoc_bool (a b c : Bool) : ((a != b) != c) = (a != (b != c)) := by
  cases a <;> cases b <;> cases c <;> rfl

theorem bne_comm_bool (a b : Bool) : (a != b) = (b != a) := by
  cases a <;> cases b <;> rfl

theorem bne_comm_mid (a b c d : Bool) :
    ((a != b) != (c != d)) = ((a != c) != (b != d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

namespace Sector

def vacuum : Sector := ⟨false, false, false, false⟩

def ep : Sector := ⟨true,  false, false, false⟩
def mp : Sector := ⟨false, true,  false, false⟩
def en : Sector := ⟨false, false, true,  false⟩
def mn : Sector := ⟨false, false, false, true⟩

def swapFields (s : Sector) : Sector :=
  ⟨s.eNeg, s.mNeg, s.ePos, s.mPos⟩

def fuse (a b : Sector) : Sector :=
  ⟨a.ePos != b.ePos, a.mPos != b.mPos, a.eNeg != b.eNeg, a.mNeg != b.mNeg⟩

/-- Doubled quadratic spin-0 check `(e₊·m₊) ⊕ (e₋·m₋) = 0`:
    single-rail `(1, 1, 0, 0)` has spin 1/2 (`isBoson = false`), whereas the doubled pair
    `(1, 1, 1, 1)` and cross-rail pairs `(1, 0, 0, 1)` have spin 0 (`isBoson = true`). -/
def isBoson (s : Sector) : Bool :=
  !((s.ePos && s.mPos) != (s.eNeg && s.mNeg))

/-- Symplectic pairing `(e₊·m₊' ⊕ m₊·e₊') ⊕ (e₋·m₋' ⊕ m₋·e₋') = 0`. -/
def braidsTrivially (a b : Sector) : Bool :=
  let pPos := (a.ePos && b.mPos) != (a.mPos && b.ePos)
  let pNeg := (a.eNeg && b.mNeg) != (a.mNeg && b.eNeg)
  !(pPos != pNeg)

theorem swapFields_involutive (a : Sector) :
    swapFields (swapFields a) = a := by
  cases a
  rfl

theorem swapFields_fuse (a b : Sector) :
    swapFields (fuse a b) = fuse (swapFields a) (swapFields b) := by
  cases a
  cases b
  rfl

theorem fuse_assoc (a b c : Sector) :
    fuse (fuse a b) c = fuse a (fuse b c) := by
  cases a with | mk ep1 mp1 en1 mn1 =>
  cases b with | mk ep2 mp2 en2 mn2 =>
  cases c with | mk ep3 mp3 en3 mn3 =>
  dsimp [fuse]
  rw [bne_assoc_bool ep1 ep2 ep3, bne_assoc_bool mp1 mp2 mp3,
      bne_assoc_bool en1 en2 en3, bne_assoc_bool mn1 mn2 mn3]

theorem fuse_comm (a b : Sector) :
    fuse a b = fuse b a := by
  cases a with | mk ep1 mp1 en1 mn1 =>
  cases b with | mk ep2 mp2 en2 mn2 =>
  dsimp [fuse]
  rw [bne_comm_bool ep1 ep2, bne_comm_bool mp1 mp2,
      bne_comm_bool en1 en2, bne_comm_bool mn1 mn2]

theorem fuse_self (a : Sector) :
    fuse a a = vacuum := by
  cases a with | mk ep1 mp1 en1 mn1 =>
  dsimp [fuse, vacuum]
  rw [bne_self_cancel ep1, bne_self_cancel mp1,
      bne_self_cancel en1, bne_self_cancel mn1]

theorem fuse_vacuum (a : Sector) :
    fuse a vacuum = a := by
  cases a with | mk ep1 mp1 en1 mn1 =>
  dsimp [fuse, vacuum]
  rw [bne_false_right ep1, bne_false_right mp1,
      bne_false_right en1, bne_false_right mn1]

theorem vacuum_fuse (a : Sector) :
    fuse vacuum a = a := by
  rw [fuse_comm, fuse_vacuum]

theorem eq_of_fuse_eq_vacuum (x y : Sector) (h : fuse x y = vacuum) : x = y := by
  have h2 := congrArg (fuse x) h
  rw [← fuse_assoc, fuse_self, vacuum_fuse, fuse_vacuum] at h2
  exact h2.symm

theorem proj_split (p : Sector → Sector) (s : Sector) :
    fuse (p s) (fuse s (p s)) = s := by
  rw [fuse_comm s (p s), ← fuse_assoc (p s) (p s) s,
      fuse_self (p s), vacuum_fuse s]

theorem fuse_four_swap (a b c d : Sector) :
    fuse (fuse a b) (fuse c d) = fuse (fuse a c) (fuse b d) := by
  cases a with | mk a1 b1 c1 d1 =>
  cases b with | mk a2 b2 c2 d2 =>
  cases c with | mk a3 b3 c3 d3 =>
  cases d with | mk a4 b4 c4 d4 =>
  dsimp [fuse]
  rw [bne_comm_mid a1 a2 a3 a4, bne_comm_mid b1 b2 b3 b4,
      bne_comm_mid c1 c2 c3 d4 |> fun _ => bne_comm_mid c1 c2 c3 c4,
      bne_comm_mid d1 d2 d3 d4]

theorem dipole_cancel (c1 c2 δ : Sector) :
    fuse (fuse c1 δ) (fuse c2 δ) = fuse c1 c2 := by
  rw [fuse_four_swap c1 δ c2 δ, fuse_self δ, fuse_vacuum]

end Sector

/-- General spin-zero mutually-bosonic idempotent linear projector on `F₂⁴`
    (need not commute with `Sector.swapFields`; covers both achiral and chiral seals). -/
structure SymplecticSeal where
  proj      : Sector → Sector
  linear    : ∀ a b, proj (Sector.fuse a b) = Sector.fuse (proj a) (proj b)
  idem      : ∀ a, proj (proj a) = proj a
  spin_zero : ∀ a, proj a = Sector.vacuum → Sector.isBoson a = true
  bosonic   : ∀ a b, proj a = Sector.vacuum → proj b = Sector.vacuum →
                Sector.braidsTrivially a b = true

/-- Φ₊ ↔ Φ₋ equivariant capsule seal (`proj ∘ swapFields = swapFields ∘ proj`). -/
structure CapsuleSeal extends SymplecticSeal where
  symm : ∀ a, proj (Sector.swapFields a) = Sector.swapFields (proj a)

theorem SymplecticSeal.proj_vacuum (S : SymplecticSeal) :
    S.proj Sector.vacuum = Sector.vacuum := by
  have h := S.linear Sector.vacuum Sector.vacuum
  rw [Sector.fuse_self Sector.vacuum, Sector.fuse_self (S.proj Sector.vacuum)] at h
  exact h

/-- `0x8421`: rank-4 transparent reversible micro-seal (`ker = {0}`). -/
def transparentSeal : CapsuleSeal where
  proj := fun s => s
  linear := fun _ _ => rfl
  idem := fun _ => rfl
  spin_zero := by intro ⟨ep, mp, en, mn⟩; cases ep <;> cases mp <;> cases en <;> cases mn <;> decide
  bosonic := by
    intro ⟨a1, b1, c1, d1⟩ ⟨a2, b2, c2, d2⟩ ha hb
    cases ha; cases hb; rfl
  symm := fun _ => rfl

/-- `0x8020`: rank-2 electric-condensing Lagrangian seal (`ker = span{e₊, e₋}`). -/
def electricSeal : CapsuleSeal where
  proj := fun s => ⟨false, s.mPos, false, s.mNeg⟩
  linear := fun _ _ => rfl
  idem := fun _ => rfl
  spin_zero := by intro ⟨ep, mp, en, mn⟩; cases ep <;> cases mp <;> cases en <;> cases mn <;> decide
  bosonic := by
    intro ⟨ep1, mp1, en1, mn1⟩ ⟨ep2, mp2, en2, mn2⟩ ha hb
    cases mp1 <;> cases mn1 <;> cases ha
    cases mp2 <;> cases mn2 <;> cases hb
    cases ep1 <;> cases en1 <;> cases ep2 <;> cases en2 <;> rfl
  symm := fun _ => rfl

/-- `0x0401`: rank-2 magnetic-condensing Lagrangian seal (`ker = span{m₊, m₋}`). -/
def magneticSeal : CapsuleSeal where
  proj := fun s => ⟨s.ePos, false, s.eNeg, false⟩
  linear := fun _ _ => rfl
  idem := fun _ => rfl
  spin_zero := by intro ⟨ep, mp, en, mn⟩; cases ep <;> cases mp <;> cases en <;> cases mn <;> decide
  bosonic := by
    intro ⟨ep1, mp1, en1, mn1⟩ ⟨ep2, mp2, en2, mn2⟩ ha hb
    cases ep1 <;> cases en1 <;> cases ha
    cases ep2 <;> cases en2 <;> cases hb
    cases mp1 <;> cases mn1 <;> cases mp2 <;> cases mn2 <;> rfl
  symm := fun _ => rfl

/-- `0x8420`: explicit chiral rank-3 Markovian sub-seal (`ker = span{e₊}`),
    intermediate between `transparentSeal` (rank 4) and `electricSeal` (rank 2). -/
def chiralElectricPlusSeal : SymplecticSeal where
  proj := fun s => ⟨false, s.mPos, s.eNeg, s.mNeg⟩
  linear := fun _ _ => rfl
  idem := fun _ => rfl
  spin_zero := by intro ⟨ep, mp, en, mn⟩; cases ep <;> cases mp <;> cases en <;> cases mn <;> decide
  bosonic := by
    intro ⟨ep1, mp1, en1, mn1⟩ ⟨ep2, mp2, en2, mn2⟩ ha hb
    cases mp1 <;> cases en1 <;> cases mn1 <;> cases ha
    cases mp2 <;> cases en2 <;> cases mn2 <;> cases hb
    cases ep1 <;> cases ep2 <;> rfl

theorem chiralElectricPlusSeal_breaks_symm :
    chiralElectricPlusSeal.proj (Sector.swapFields Sector.ep) ≠
    Sector.swapFields (chiralElectricPlusSeal.proj Sector.ep) := by
  decide

def dualityProj (s : Sector) : Sector :=
  ⟨s.ePos != s.mNeg, false, s.eNeg != s.mPos, false⟩

theorem dualityProj_eq_vacuum (ep mp en mn : Bool) :
    dualityProj ⟨ep, mp, en, mn⟩ = Sector.vacuum → ep = mn ∧ en = mp := by
  cases ep <;> cases mp <;> cases en <;> cases mn <;> decide

theorem braids_cross_eq (mp1 mn1 mp2 mn2 : Bool) :
    Sector.braidsTrivially ⟨mn1, mp1, mp1, mn1⟩ ⟨mn2, mp2, mp2, mn2⟩ = true := by
  cases mp1 <;> cases mn1 <;> cases mp2 <;> cases mn2 <;> rfl

/-- `0x0609`: rank-2 cross-rail electric-magnetic equivariant seal
    (`ker = {(m₋, m₊, m₊, m₋)}`, condensing `(e₊ ⊕ m₋)` and `(e₋ ⊕ m₊)`). -/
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
  symm := fun _ => rfl

/-! ## §3. Number-Free Capsule Spine Preservation & Seam / Fission Gauss Laws -/

structure UnitCapsule where
  capSeal       : SymplecticSeal
  outerWitness  : Val4
  interiorState : Val4
  outerSector   : Sector

/-- Number-free typed slot cursor into a list of capsules (no `Nat` index). -/
inductive Slot : List α → Type where
  | here  : Slot (x :: xs)
  | there : Slot xs → Slot (x :: xs)

/-- Number-free spine equivalence: two lists carry one entry per slot without counting. -/
inductive SameSpine : List α → List β → Prop where
  | nil  : SameSpine [] []
  | cons : SameSpine xs ys → SameSpine (x :: xs) (y :: ys)

theorem SameSpine.refl : (xs : List α) → SameSpine xs xs
  | [] => .nil
  | _ :: rs => .cons (SameSpine.refl rs)

def modifyAt : (xs : List α) → Slot xs → (α → α) → List α
  | x :: rs, .here, f => f x :: rs
  | x :: rs, .there idx, f => x :: modifyAt rs idx f

/-- Invariant 1 ("Two Stay Two"): in-place capsule updates preserve list spine slot-for-slot. -/
theorem modifyAt_sameSpine (xs : List UnitCapsule) (idx : Slot xs)
    (f : UnitCapsule → UnitCapsule) :
    SameSpine (modifyAt xs idx f) xs := by
  induction idx with
  | here => exact .cons (SameSpine.refl _)
  | there _ ih => exact .cons ih

/-- Total sector of `(U₁, U₂, seam)` after non-destructive dipole exchange `δ`. -/
def stepSeamCharge (S1 S2 : SymplecticSeal) (c1 c2 se δ : Sector) : Sector :=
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

theorem stepSeamCharge_conserved (S1 S2 : SymplecticSeal) (c1 c2 se δ : Sector) :
    stepSeamCharge S1 S2 c1 c2 se δ = Sector.fuse (Sector.fuse c1 c2) se := by
  unfold stepSeamCharge
  dsimp only
  rw [rearrange_seam,
      Sector.proj_split S1.proj (Sector.fuse c1 δ),
      Sector.proj_split S2.proj (Sector.fuse c2 δ),
      Sector.dipole_cancel c1 c2 δ]

/-- Gauss's Law for non-destructive seam merges (holds for any heterogeneous `SW, S1, S2`). -/
theorem non_destructive_seam_gauss
    (SW S1 S2 : SymplecticSeal) (c1 c2 se δ rest : Sector) :
    SW.proj (Sector.fuse (stepSeamCharge S1 S2 c1 c2 se δ) rest) =
    SW.proj (Sector.fuse (Sector.fuse (Sector.fuse c1 c2) se) rest) := by
  rw [stepSeamCharge_conserved]

/-- Gauss's Law for generative fission: spawning sibling mediator `M` from seam defect `se`
    leaves `U₁`, `U₂`, and the enclosing vessel flux strictly invariant. -/
theorem mediator_fission_gauss
    (SW SM : SymplecticSeal) (c1 c2 se rest : Sector) :
    let cM  := SM.proj se
    let res := Sector.fuse se cM
    SW.proj (Sector.fuse (Sector.fuse (Sector.fuse c1 c2) (Sector.fuse cM res)) rest) =
    SW.proj (Sector.fuse (Sector.fuse (Sector.fuse c1 c2) se) rest) := by
  dsimp only
  rw [Sector.proj_split SM.proj se]

/-! ## §4. Punctured Multi-Port Gauss's Law, Symplectic Horizon Bound & Maschke Chirality -/

/-- Scale coarsening order: `ker(S_in) ⊆ ker(S_out)` iff `S_out ∘ S_in = S_out`. -/
theorem scale_coarsening_iff (S_in S_out : SymplecticSeal) :
    (∀ k, S_in.proj k = Sector.vacuum → S_out.proj k = Sector.vacuum) ↔
    (∀ s, S_out.proj (S_in.proj s) = S_out.proj s) := by
  constructor
  · intro h_ker s
    have h_res : S_in.proj (Sector.fuse s (S_in.proj s)) = Sector.vacuum := by
      rw [S_in.linear, S_in.idem, Sector.fuse_self]
    have h_out := h_ker _ h_res
    rw [S_out.linear] at h_out
    exact (Sector.eq_of_fuse_eq_vacuum _ _ h_out).symm
  · intro h_comp k hk
    rw [← h_comp k, hk, S_out.proj_vacuum]

/-- Concrete 3-step coarsening chain `transparentSeal (rank 4) → chiralElectricPlusSeal (rank 3)
    → electricSeal (rank 2)`. -/
theorem electric_coarsening_chain (s : Sector) :
    chiralElectricPlusSeal.proj (transparentSeal.proj s) = chiralElectricPlusSeal.proj s ∧
    electricSeal.proj (chiralElectricPlusSeal.proj s) = electricSeal.proj s :=
  ⟨rfl, rfl⟩

def netScreenedFlux (S : SymplecticSeal) (ports : List Sector) : Sector :=
  ports.foldr (fun c acc => Sector.fuse (S.proj c) acc) Sector.vacuum

def netRawCharge (ports : List Sector) : Sector :=
  ports.foldr Sector.fuse Sector.vacuum

theorem netScreenedFlux_eq_proj_raw (S : SymplecticSeal) (ports : List Sector) :
    netScreenedFlux S ports = S.proj (netRawCharge ports) := by
  induction ports with
  | nil => exact S.proj_vacuum.symm
  | cons c rest ih =>
    show Sector.fuse (S.proj c) (netScreenedFlux S rest) =
         S.proj (Sector.fuse c (netRawCharge rest))
    rw [S.linear, ih]

/-- Punctured Multi-Port Gauss's Law: bordered cobordisms across multi-port capsules preserve
    enclosing screened flux whenever condensed excitations obey `ker(S_in) ⊆ ker(S_out)`. -/
theorem punctured_gauss_law
    (S_in S_out : SymplecticSeal)
    (h_scale : ∀ k, S_in.proj k = Sector.vacuum → S_out.proj k = Sector.vacuum)
    (ports ports' : List Sector)
    (c_in c_out : Sector)
    (h_in : S_in.proj c_in = Sector.vacuum)
    (h_out : S_out.proj c_out = Sector.vacuum)
    (h_cobord : netRawCharge ports' =
      Sector.fuse (netRawCharge ports) (Sector.fuse c_in c_out)) :
    netScreenedFlux S_out ports' = netScreenedFlux S_out ports := by
  rw [netScreenedFlux_eq_proj_raw, netScreenedFlux_eq_proj_raw, h_cobord]
  rw [S_out.linear, S_out.linear, h_scale c_in h_in, h_out]
  rw [Sector.fuse_vacuum, Sector.fuse_vacuum]

/-- Top-Down Exogenous Stokes Jump: injecting an outer-port excitation `δ` shifts net
    screened flux by `S.proj δ` (zero iff `δ ∈ ker(S)`). -/
theorem top_down_stokes_jump (S : SymplecticSeal) (p delta : Sector) (rest : List Sector) :
    netScreenedFlux S (Sector.fuse p delta :: rest) =
    Sector.fuse (S.proj delta) (netScreenedFlux S (p :: rest)) := by
  show Sector.fuse (S.proj (Sector.fuse p delta)) (netScreenedFlux S rest) =
       Sector.fuse (S.proj delta) (Sector.fuse (S.proj p) (netScreenedFlux S rest))
  rw [S.linear, Sector.fuse_comm (S.proj p) (S.proj delta), Sector.fuse_assoc]

def evalFunctional (b1 b2 b3 b4 : Bool) (s : Sector) : Bool :=
  (s.ePos && b1) != ((s.mPos && b2) != ((s.eNeg && b3) != (s.mNeg && b4)))

/-- Explicit witness pair inside `ker(evalFunctional b1 b2 b3 b4)` with nontrivial braiding. -/
def nonCommutingKerPair (b1 b2 b3 b4 : Bool) : Sector × Sector :=
  if !b1 && !b2 then (Sector.ep, Sector.mp)
  else if !b3 && !b4 then (Sector.en, Sector.mn)
  else
    let (uPos, wPos) :=
      if !b2 then (Sector.ep, Sector.mp)
      else if !b1 then (Sector.mp, Sector.ep)
      else (Sector.ep, Sector.fuse Sector.ep Sector.mp)
    let uNeg := if b3 then Sector.en else Sector.mn
    (wPos, Sector.fuse uPos uNeg)

theorem nonCommutingKerPair_spec (b1 b2 b3 b4 : Bool) :
    let p := nonCommutingKerPair b1 b2 b3 b4
    evalFunctional b1 b2 b3 b4 p.1 = false ∧
    evalFunctional b1 b2 b3 b4 p.2 = false ∧
    Sector.braidsTrivially p.1 p.2 = false := by
  cases b1 <;> cases b2 <;> cases b3 <;> cases b4 <;> decide

theorem linear_bool_characterization (f : Sector → Bool)
    (h_lin : ∀ a b, f (Sector.fuse a b) = (f a != f b)) (s : Sector) :
    f s = evalFunctional (f Sector.ep) (f Sector.mp) (f Sector.en) (f Sector.mn) s := by
  have h_vac : f Sector.vacuum = false := by
    have h0 := h_lin Sector.vacuum Sector.vacuum
    rw [Sector.fuse_self, bne_self_cancel] at h0
    exact h0
  have h_decomp : s = Sector.fuse (cond s.ePos Sector.ep Sector.vacuum)
    (Sector.fuse (cond s.mPos Sector.mp Sector.vacuum)
      (Sector.fuse (cond s.eNeg Sector.en Sector.vacuum)
                   (cond s.mNeg Sector.mn Sector.vacuum))) := by
    cases s with | mk a b c d =>
    cases a <;> cases b <;> cases c <;> cases d <;> rfl
  conv => lhs; rw [h_decomp]
  rw [h_lin, h_lin, h_lin]
  cases s with | mk a b c d =>
  have bit_eval (flag : Bool) (g : Sector) :
      f (cond flag g Sector.vacuum) = (flag && f g) := by
    cases flag
    · exact h_vac
    · show f g = (true && f g)
      cases f g <;> rfl
  dsimp only [evalFunctional]
  rw [bit_eval a Sector.ep, bit_eval b Sector.mp,
      bit_eval c Sector.en, bit_eval d Sector.mn]

/-- Symplectic Horizon Bound (`rank(π_U) ≥ 2`): no `SymplecticSeal` can annihilate the kernel
    of any single `F₂`-linear functional `f : F₂⁴ → F₂` (a ≥ 3D subspace), because every
    ≥ 3D subspace of `(F₂⁴, ω)` contains a non-commuting (mutually non-bosonic) pair. -/
theorem no_sub_lagrangian_seal (S : SymplecticSeal) (f : Sector → Bool)
    (h_lin : ∀ a b, f (Sector.fuse a b) = (f a != f b))
    (h_ker : ∀ s, f s = false → S.proj s = Sector.vacuum) : False := by
  have ⟨ha, hb, hbr⟩ :=
    nonCommutingKerPair_spec (f Sector.ep) (f Sector.mp) (f Sector.en) (f Sector.mn)
  let p := nonCommutingKerPair (f Sector.ep) (f Sector.mp) (f Sector.en) (f Sector.mn)
  have hfa : f p.1 = false := by rw [linear_bool_characterization f h_lin]; exact ha
  have hfb : f p.2 = false := by rw [linear_bool_characterization f h_lin]; exact hb
  have hbos := S.bosonic p.1 p.2 (h_ker p.1 hfa) (h_ker p.2 hfb)
  rw [hbr] at hbos
  cases hbos

/-- Characteristic-2 Maschke Chirality Obstruction: no Φ₊ ↔ Φ₋ equivariant linear idempotent
    on `F₂⁴` can have a 1-dimensional kernel `{vacuum, k}` (`k ≠ vacuum`). Consequently,
    achiral `CapsuleSeal`s exist only at `rank 4` and `rank 2`, while every `rank 3`
    Markovian sub-seal (such as `chiralElectricPlusSeal`) is necessarily chiral. -/
theorem no_rank_three_equivariant_seal (S : CapsuleSeal) (k : Sector)
    (hk_ne : k ≠ Sector.vacuum)
    (h_ker : ∀ x, S.proj x = Sector.vacuum ↔ x = Sector.vacuum ∨ x = k) : False := by
  have hk0 : S.proj k = Sector.vacuum := (h_ker k).2 (Or.inr rfl)
  have hswap_ker : S.proj (Sector.swapFields k) = Sector.vacuum := by
    rw [S.symm, hk0]
    rfl
  have hswap_cases : Sector.swapFields k = Sector.vacuum ∨ Sector.swapFields k = k :=
    (h_ker (Sector.swapFields k)).1 hswap_ker
  have hk_symm : Sector.swapFields k = k := by
    cases hswap_cases with
    | inl hvac =>
      have hcontra : k = Sector.vacuum := by
        rw [← Sector.swapFields_involutive k, hvac]
        rfl
      exact False.elim (hk_ne hcontra)
    | inr hfix => exact hfix
  let u : Sector := ⟨k.ePos, k.mPos, false, false⟩
  have hu_sum : Sector.fuse u (Sector.swapFields u) = k := by
    cases k with | mk ep0 mp0 en0 mn0 =>
    have he : en0 = ep0 := congrArg Sector.ePos hk_symm
    have hm : mn0 = mp0 := congrArg Sector.mPos hk_symm
    dsimp [u, Sector.swapFields, Sector.fuse]
    rw [bne_false_right ep0, bne_false_right mp0,
        false_bne_right ep0, false_bne_right mp0, he, hm]
  have hu_idem : S.proj (Sector.fuse u (S.proj u)) = Sector.vacuum := by
    rw [S.linear, S.idem, Sector.fuse_self]
  cases (h_ker (Sector.fuse u (S.proj u))).1 hu_idem with
  | inl hzero =>
    have hsu : S.proj u = u := (Sector.eq_of_fuse_eq_vacuum _ _ hzero).symm
    have hsk : S.proj k = k := by
      rw [← hu_sum, S.linear, S.symm, hsu, hu_sum]
    rw [hk0] at hsk
    exact hk_ne hsk.symm
  | inr hshift =>
    have hsu : S.proj u = Sector.fuse u k := by
      have h1 := congrArg (Sector.fuse u) hshift
      rw [← Sector.fuse_assoc, Sector.fuse_self, Sector.vacuum_fuse] at h1
      exact h1
    have hsk : S.proj k = k := by
      rw [← hu_sum, S.linear, S.symm, hsu, Sector.swapFields_fuse, hk_symm,
          Sector.dipole_cancel u (Sector.swapFields u) k, hu_sum]
    rw [hk0] at hsk
    exact hk_ne hsk.symm

/-! ## §5. Axiom Footprint Checks -/

#print axioms Val4.both_is_fermionic
#print axioms Val4.no_both_evaporation
#print axioms Val4.mul_eq_bilattice_clone
#print axioms Val4.single_output_both_trap
#print axioms Val4.fission_recovers_merge
#print axioms transparentSeal
#print axioms electricSeal
#print axioms magneticSeal
#print axioms chiralElectricPlusSeal
#print axioms chiralElectricPlusSeal_breaks_symm
#print axioms dualityMarkovSeal
#print axioms modifyAt_sameSpine
#print axioms non_destructive_seam_gauss
#print axioms mediator_fission_gauss
#print axioms scale_coarsening_iff
#print axioms punctured_gauss_law
#print axioms top_down_stokes_jump
#print axioms no_sub_lagrangian_seal
#print axioms no_rank_three_equivariant_seal

end OperadicSymTFT
