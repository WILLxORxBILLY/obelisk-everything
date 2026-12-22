import Comp18_OpenProbsCycles3to5AndWave4Harper128
import ForceDictionary
import StandardComplexity
import Mathlib.Computability.DFA
import Obelisk
import ObeliskV6.Analysis.Gauging.C76GaugingSeparation
import ObeliskV6.Analysis.Substrate.OperationalAnomalyDetection
import ObeliskV6.Bridges.KramersWannierSeamsN
import Mathlib.Tactic
import Comp14_UnifiedDotsPortBorelAndSpecClosure
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8000


set_option autoImplicit false
namespace Concordance
variable {V : Type} (E : V → V → Prop) (A : V → Prop)

def record (s : V → Bool) :=
  ((fun e : {e : V × V // E e.1 e.2} => s e.val.1 ^^ s e.val.2),
   fun v : {v : V // A v} => s v.val)

def Invisible (b : V → Bool) : Prop :=
  (∀ i j, E i j → b i = b j) ∧ ∀ i, A i → b i = false

theorem fibre (s t : V → Bool) : record E A s = record E A t ↔
    Invisible E A (fun i => s i ^^ t i) := by
  constructor
  · intro h
    constructor
    · intro i j e
      change (s i ^^ t i) = (s j ^^ t j)
      have h' : (s i ^^ s j) = (t i ^^ t j) := congrFun (congrArg Prod.fst h) ⟨(i,j),e⟩
      revert h'; cases s i <;> cases s j <;> cases t i <;> cases t j <;> decide +kernel
    · intro i a
      have h' : s i = t i := congrFun (congrArg Prod.snd h) ⟨i,a⟩
      simp [h']
  · rintro ⟨edge,anchor⟩
    apply Prod.ext
    · funext e
      obtain ⟨⟨i,j⟩,he⟩ := e
      have h' : (s i ^^ t i) = (s j ^^ t j) := edge i j he
      change (s i ^^ s j) = (t i ^^ t j)
      revert h'; cases s i <;> cases s j <;> cases t i <;> cases t j <;> decide +kernel
    · funext v
      have h' : (s v.val ^^ t v.val) = false := anchor v.val v.property
      change s v.val = t v.val
      revert h'; cases s v.val <;> cases t v.val <;> decide +kernel

theorem exact_repair :
    (∃ d : {y // ∃ s, record E A s = y} → (V → Bool),
       ∀ s, d ⟨record E A s,s,rfl⟩ = s) ↔
    ∀ b, Invisible E A b → ∀ i, b i = false := by
  rw [show (∃ d : {y // ∃ s, record E A s = y} → (V → Bool),
       ∀ s, d ⟨record E A s,s,rfl⟩ = s) ↔ _ from
       Obelisk.recovery_iff_constant_on_fibres (record E A) id]
  constructor
  · intro h b hb i
    have eq : b = (fun _ => false) := h b (fun _ => false)
      ((fibre E A _ _).mpr (by simpa using hb))
    exact congrFun eq i
  · intro h s t same
    change s = t
    funext i
    have z : (s i ^^ t i) = false := h _ ((fibre E A s t).mp same) i
    revert z; cases s i <;> cases t i <;> decide +kernel

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskV6.Bridges.KramersWannierSeamsN.intertwine_all
#print axioms fibre
#print axioms exact_repair
end Concordance



set_option autoImplicit false
namespace Cert_Residue
open ObeliskFundamental

def r_0_list : List Nat := [0, 0, 0, 0, 0, 0]
def r_0 (i : Fin 6) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 1, 0, 0, 1, 0]
def q_0 (i : Fin 6) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨0, by decide +kernel⟩ : Fin 6)) (y := (⟨1, by decide +kernel⟩ : Fin 6)) rfl (by decide +kernel) ((fibre_iff r_0 q_0).mpr h)

def r_1_list : List Nat := [0, 1, 0, 0, 1, 0]
def r_1 (i : Fin 6) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [1, 1, 0, 1, 1, 0]
def q_1 (i : Fin 6) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨0, by decide +kernel⟩ : Fin 6)) (y := (⟨2, by decide +kernel⟩ : Fin 6)) rfl (by decide +kernel) ((fibre_iff r_1 q_1).mpr h)

def r_2_list : List Nat := [1, 1, 0, 1, 1, 0]
def r_2 (i : Fin 6) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 0, 0, 1, 1, 1]
def q_2 (i : Fin 6) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨0, by decide +kernel⟩ : Fin 6)) (y := (⟨3, by decide +kernel⟩ : Fin 6)) rfl (by decide +kernel) ((fibre_iff r_2 q_2).mpr h)

def dreads_mat_3 : List (List Bool) := [[false, false], [false, true], [false, false], [false, false], [false, true], [false, false]]
def dreads_3 (x : Fin 6) (r : Fin 2) : Bool := (dreads_mat_3.getD x.1 []).getD r.1 false
def dtgt_3_list : List Bool := [true, true, false, true, true, false]
def dtgt_3 (i : Fin 6) : Bool := dtgt_3_list.getD i.1 false
theorem j_3_derive_refuted : (∀ r : Fin 2, dreads_3 ⟨0, by decide +kernel⟩ r = dreads_3 ⟨2, by decide +kernel⟩ r) ∧ dtgt_3 ⟨0, by decide +kernel⟩ ≠ dtgt_3 ⟨2, by decide +kernel⟩ := by decide +kernel

def r_4_list : List Nat := [0, 1, 0, 0, 1, 0]
def r_4 (i : Fin 6) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [0, 1, 0, 0, 1, 0]
def q_4 (i : Fin 6) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_proved : ObeliskUnified.Covers r_4 q_4 := (fibre_iff r_4 q_4).mp (checkFibre_sound rfl)

#print axioms j_0_covers_refuted
#print axioms j_1_covers_refuted
#print axioms j_2_covers_refuted
#print axioms j_3_derive_refuted
#print axioms j_4_covers_proved
end Cert_Residue





/-!
# Stage 5: Grand Index–Radical–Anomaly Unification (`H³`) & `C76` Subgroup/Commutator-Blind Obstruction (`H⁴`)

Bridges our microscopic $(1+1)$D twisted / discrete-torsion lattice gauging operator
`D_{G, ρ → G} D_{G, ρ → G}ᴴ` (`arXiv:2501.12514`, `Probe.lean`, `Stage4DiscreteTorsion.lean`)
DIRECTLY to two deep Obelisk modules:
- `ObeliskV6.Analysis.Substrate.OperationalAnomalyDetection` (Clifford observable-algebra complete
  index `fluxCompleteIndex c g`, radical `rad c g`, 3-coboundary gauge invariance, sharp `1 → ≥ 4`
  anomaly threshold, Type-III `(ℤ/2)³` witness), and
- `ObeliskV6.Analysis.Gauging.C76GaugingSeparation` (18-proper-subgroup blindness, operational
  flux blindness, double-slant commutator blindness, and exact 1-bit `CosetLoops` / `CosetSquare` /
  `CosetTransport` repairs on `G₁₆ = Q₈ × ℤ/2`).

## Main Kernel-Verified Theorems
1. `stage5A_anomalous_gauging_eq_fluxCompleteIndex_proj`:
   For ANY `n ≥ 1`, ANY `c : NormalizedCocycle3 n`, ANY flux `g : ElemAb2 n`, ANY irreducible
   `ρ : ProjRep c g ι`, ANY ring length `L = m + 1 ≥ 1`, ANY local unitary matter rep `R`, and ANY
   traceless balanced Clifford realization `F`:
     `D_{G, ρ → G} Dᴴ = (fluxCompleteIndex c g : ℂ) • (radProj c g * P_Gauss)`
     `               = (completeIndex (wordAlgebra F ⊤) (condExp F (rad c g)) : ℂ) • (radProj c g * P_Gauss)`
     `               = ∑ χ ∈ radPerp c g, dualWilsonOp R χ`.
2. `stage5A_anomalous_gauging_gauge_invariant`:
   Shifting `c ↦ mulCoboundary c b` leaves `D_{G, ρ → G} Dᴴ` 100% identical for all `L ≥ 1` and `R`.
3. `stage5A_sharp_noninvertibility_gap`:
   Quantized gap on microscopic gauging: anomaly-free (`∀ x y, B c g x y = 1`) iff `fluxCompleteIndex = 1`
   (forcing invertible `D Dᴴ = P_Gauss`), versus anomalous (`∃ x y, B c g x y = -1`) iff
   `4 ≤ fluxCompleteIndex c g` (strictly non-invertible, annihilating all holonomies outside `rad c g`).
4. `stage5A_flux_fusion_gauging_homomorphism`:
   Exact multiplicative homomorphism from anomalous flux fusion `ρ_a ⊗ ρ_b` to matrix multiplication
   of microscopic gauging operators:
     `D_{ρ_a ⊗ ρ_b} Dᴴ = (D_{ρ_a} Dᴴ) * (D_{ρ_b} Dᴴ) = (fluxCompleteIndex c g * fluxCompleteIndex c h) • (radInterProj c g h * P_Gauss)`.
5. `stage5A_typeIII_z2_cubed_witness_and_recovery`:
   Explicit `(ℤ/2)³` Type-III witness (`fluxCompleteIndex = 4`, `rad = span {e₀}`, 4 dual Wilson loops)
   vs trivial control (`fluxCompleteIndex = 1`, `rad = ⊤`, 1 dual Wilson loop) with exact 1-bit recovery
   via `Obelisk.recovery_iff_constant_on_fibres`.
6. `stage5B_c76_total_blindness_and_irreducible_repair`:
   Complete Stage 5B unification on `G₁₆ = Q₈ × ℤ/2` (`zero` vs `C76`):
   all 18 proper-subgroup restrictions, all `(ℤ/2)^n` Stage-5A transgressed gauging operators
   (`D Dᴴ = P_Gauss`, `fluxCompleteIndex = 1`), and all Stage-4 double-slant projective commutators
   collide identically (`¬ ∃ decode` via `Obelisk.recovery_iff_constant_on_fibres`), whereas full-group
   maximal-subgroup coset holonomy (`CosetLoops` on the 4 `Q₈` graphs, `CosetSquare` on the 3 `ℤ₄ × ℤ₂`
   axes, `CosetTransport` `D` vs `H`) gives the exact 1-bit minimum repair, and `C76` is the unique
   nontrivial Abelian-blind class in `H⁴(G₁₆, ℚ/ℤ)`.
-/

namespace TwistedGaugingStage5

noncomputable section

open Matrix BigOperators
open scoped Classical
open Obelisk.Substrate.CliffordCarrier
open Obelisk.Substrate.CliffordSign
open Obelisk.Substrate.CliffordWordAlgebra
open Obelisk.Substrate.FiniteInclusionIndex
open Obelisk.Substrate.OperationalAnomalyDetection
open ObeliskV6.Analysis.Games.MixedFluxMultiplicity
open ObeliskV6.Analysis.Games.OperationalTransgression

/-! ## 1. Microscopic Lattice Gauging for Projective Representations of `ElemAb2 n = (ℤ/2)^n` -/

section ElemAb2LatticeGauging

/-- Normalized unitary 2-cocycle on the additive group `ElemAb2 n = Fin n → ZMod 2`. -/
structure AddUnitaryTwoCocycle (n : ℕ) where
  val : ElemAb2 n → ElemAb2 n → ℂ
  unit_mod : ∀ x y, val x y * star (val x y) = 1
  zero_left : ∀ y, val 0 y = 1
  zero_right : ∀ x, val x 0 = 1
  cocycle : ∀ x y z, val y z * val x (y + z) = val (x + y) z * val x y

lemma AddUnitaryTwoCocycle.ne_zero {n : ℕ} (ψ : AddUnitaryTwoCocycle n) (x y : ElemAb2 n) :
    ψ.val x y ≠ 0 := by
  intro hz; have h1 := ψ.unit_mod x y; rw [hz, zero_mul] at h1; exact zero_ne_one h1

lemma AddUnitaryTwoCocycle.star_eq_inv {n : ℕ} (ψ : AddUnitaryTwoCocycle n) (x y : ElemAb2 n) :
    star (ψ.val x y) = (ψ.val x y)⁻¹ :=
  (inv_eq_of_mul_eq_one_right (ψ.unit_mod x y)).symm

/-- Finite-dimensional unitary projective representation of `(ElemAb2 n, ψ)`. -/
structure AddUnitaryProjRep (n : ℕ) (ι : Type) [Fintype ι] [DecidableEq ι] where
  ψ : AddUnitaryTwoCocycle n
  U : ElemAb2 n → Matrix ι ι ℂ
  unitary : ∀ x, U x * (U x)ᴴ = 1
  map_zero : U 0 = 1
  map_add : ∀ x y, U x * U y = ψ.val x y • U (x + y)

lemma AddUnitaryProjRep.unitary_left {n : ℕ} {ι : Type} [Fintype ι] [DecidableEq ι]
    (ρ : AddUnitaryProjRep n ι) (x : ElemAb2 n) : (ρ.U x)ᴴ * ρ.U x = 1 :=
  mul_eq_one_comm.mp (ρ.unitary x)

/-- Single-link gauge covariance for `ElemAb2 n` (exponent 2, so `b⁻¹ = b`). -/
lemma AddUnitaryProjRep.conj_link {n : ℕ} {ι : Type} [Fintype ι] [DecidableEq ι]
    (ρ : AddUnitaryProjRep n ι) (a h b : ElemAb2 n) :
    ρ.U (a + h + b) =
      (ρ.ψ.val (a + h + b) b * (ρ.ψ.val a h)⁻¹) • (ρ.U a * ρ.U h * (ρ.U b)ᴴ) := by
  have h1 : ρ.U (a + h + b) * ρ.U b = ρ.ψ.val (a + h + b) b • ρ.U (a + h) := by
    rw [ρ.map_add, add_assoc (a + h), elemAb2_add_self, add_zero]
  have h2 : ρ.U a * ρ.U h = ρ.ψ.val a h • ρ.U (a + h) := ρ.map_add a h
  have hne : ρ.ψ.val a h ≠ 0 := ρ.ψ.ne_zero a h
  calc ρ.U (a + h + b)
      = ρ.U (a + h + b) * (ρ.U b * (ρ.U b)ᴴ) := by rw [ρ.unitary b, Matrix.mul_one]
    _ = (ρ.U (a + h + b) * ρ.U b) * (ρ.U b)ᴴ := by rw [Matrix.mul_assoc]
    _ = (ρ.ψ.val (a + h + b) b • ρ.U (a + h)) * (ρ.U b)ᴴ := by rw [h1]
    _ = ρ.ψ.val (a + h + b) b • (((ρ.ψ.val a h)⁻¹ • (ρ.U a * ρ.U h)) * (ρ.U b)ᴴ) := by
          rw [h2, smul_smul, inv_mul_cancel₀ hne, one_smul, Matrix.smul_mul]
    _ = (ρ.ψ.val (a + h + b) b * (ρ.ψ.val a h)⁻¹) • (ρ.U a * ρ.U h * (ρ.U b)ᴴ) := by
          rw [Matrix.smul_mul, smul_smul]

/-- Periodic ring configurations `(ElemAb2 n)^{m+1}`. -/
abbrev AddCfg (n m : ℕ) := Fin (m + 1) → ElemAb2 n

def nextIdx {m : ℕ} (j : Fin (m + 1)) : Fin (m + 1) :=
  ⟨(j.val + 1) % (m + 1), Nat.mod_lt _ (Nat.succ_pos m)⟩

def nextEquiv (m : ℕ) : Fin (m + 1) ≃ Fin (m + 1) where
  toFun := nextIdx
  invFun j := ⟨(j.val + m) % (m + 1), Nat.mod_lt _ (Nat.succ_pos m)⟩
  left_inv j := by
    apply Fin.ext; dsimp [nextIdx]
    by_cases h : j.val + 1 < m + 1
    · rw [Nat.mod_eq_of_lt h, show j.val + 1 + m = j.val + (m + 1) by omega,
        Nat.add_mod_right, Nat.mod_eq_of_lt j.isLt]
    · have hj : j.val = m := by omega
      rw [hj, Nat.mod_self, zero_add, Nat.mod_eq_of_lt (Nat.lt_succ_self m)]
  right_inv j := by
    apply Fin.ext; dsimp [nextIdx]
    by_cases h : j.val = 0
    · rw [h, zero_add, Nat.mod_eq_of_lt (Nat.lt_succ_self m), Nat.mod_self]
    · have hlt : j.val + m = (m + 1) + (j.val - 1) := by omega
      have hsub : j.val - 1 < m + 1 := by omega
      rw [hlt, Nat.add_mod_left, Nat.mod_eq_of_lt hsub,
        show j.val - 1 + 1 = j.val by omega, Nat.mod_eq_of_lt j.isLt]

/-- Periodic gauge transformation on `(ElemAb2 n)^{m+1}`: `(k · h)_j = k_j + h_j + k_{j+1}`. -/
def addLinkAct {n m : ℕ} (k h : AddCfg n m) : AddCfg n m :=
  fun j => k j + h j + k (nextIdx j)

lemma addLinkAct_zero {n m : ℕ} (h : AddCfg n m) : addLinkAct (fun _ => 0) h = h := by
  funext j; simp [addLinkAct]

lemma addLinkAct_add {n m : ℕ} (k₁ k₂ h : AddCfg n m) :
    addLinkAct k₁ (addLinkAct k₂ h) = addLinkAct (fun j => k₁ j + k₂ j) h := by
  funext j; simp only [addLinkAct]; abel

lemma addLinkAct_invol {n m : ℕ} (k h : AddCfg n m) :
    addLinkAct k (addLinkAct k h) = h := by
  rw [addLinkAct_add]
  have h0 : (fun j : Fin (m + 1) => k j + k j) = fun _ => 0 := by
    funext j; exact elemAb2_add_self (k j)
  rw [h0, addLinkAct_zero]

lemma addLinkAct_eq_iff {n m : ℕ} (k h₁ h₂ : AddCfg n m) :
    addLinkAct k h₁ = h₂ ↔ addLinkAct k h₂ = h₁ :=
  ⟨fun h => by rw [← h, addLinkAct_invol], fun h => by rw [← h, addLinkAct_invol]⟩

/-- Periodic holonomy `W(h) = ∑_{j=0}^m h_j ∈ ElemAb2 n`. -/
def addHolonomy {n m : ℕ} (h : AddCfg n m) : ElemAb2 n :=
  ∑ j : Fin (m + 1), h j

lemma addHolonomy_linkAct {n m : ℕ} (k h : AddCfg n m) :
    addHolonomy (addLinkAct k h) = addHolonomy h := by
  unfold addHolonomy addLinkAct
  simp only [Finset.sum_add_distrib]
  have hshift : ∑ j : Fin (m + 1), k (nextIdx j) = ∑ j : Fin (m + 1), k j :=
    Fintype.sum_equiv (nextEquiv m) _ _ (fun _ => rfl)
  rw [hshift]
  calc (∑ j : Fin (m + 1), k j) + (∑ j : Fin (m + 1), h j) + (∑ j : Fin (m + 1), k j)
      = ((∑ j : Fin (m + 1), k j) + (∑ j : Fin (m + 1), k j)) + (∑ j : Fin (m + 1), h j) := by abel
    _ = 0 + (∑ j : Fin (m + 1), h j) := by rw [elemAb2_add_self]
    _ = ∑ j : Fin (m + 1), h j := zero_add _

/-- Per-link Dijkgraaf–Witten phase `ψ(k_j + h_j + k_{j+1}, k_{j+1}) · ψ(k_j, h_j)⁻¹`. -/
def addLinkPhase {n m : ℕ} (ψ : AddUnitaryTwoCocycle n) (k h : AddCfg n m) (j : Fin (m + 1)) : ℂ :=
  ψ.val (addLinkAct k h j) (k (nextIdx j)) * (ψ.val (k j) (h j))⁻¹

def omegaAddCov {n m : ℕ} (ψ : AddUnitaryTwoCocycle n) (k h : AddCfg n m) : ℂ :=
  ∏ j : Fin (m + 1), addLinkPhase ψ k h j

lemma omegaAddCov_unit_mod {n m : ℕ} (ψ : AddUnitaryTwoCocycle n) (k h : AddCfg n m) :
    omegaAddCov ψ k h * star (omegaAddCov ψ k h) = 1 := by
  unfold omegaAddCov
  rw [star_prod, ← Finset.prod_mul_distrib]
  refine Finset.prod_eq_one fun j _ => ?_
  unfold addLinkPhase
  simp only [star_mul, star_inv₀, ψ.star_eq_inv]
  have h1 := ψ.ne_zero (addLinkAct k h j) (k (nextIdx j))
  have h2 := ψ.ne_zero (k j) (h j)
  field_simp [h1, h2]

lemma omegaAddCov_ne_zero {n m : ℕ} (ψ : AddUnitaryTwoCocycle n) (k h : AddCfg n m) :
    omegaAddCov ψ k h ≠ 0 := by
  intro hz; have h1 := omegaAddCov_unit_mod ψ k h; rw [hz, zero_mul] at h1; exact zero_ne_one h1

lemma omegaAddCov_zero {n m : ℕ} (ψ : AddUnitaryTwoCocycle n) (h : AddCfg n m) :
    omegaAddCov ψ (fun _ => 0) h = 1 := by
  unfold omegaAddCov
  refine Finset.prod_eq_one fun j _ => ?_
  simp [addLinkPhase, addLinkAct, ψ.zero_left, ψ.zero_right]

private lemma addLinkPhase_mul_plaquette {n m : ℕ} (ψ : AddUnitaryTwoCocycle n)
    (k₁ k₂ h : AddCfg n m) (j : Fin (m + 1)) :
    addLinkPhase ψ k₁ (addLinkAct k₂ h) j * addLinkPhase ψ k₂ h j =
      (ψ.val (k₁ (nextIdx j)) (k₂ (nextIdx j)) * (ψ.val (k₁ j) (k₂ j))⁻¹) *
        addLinkPhase ψ (fun i => k₁ i + k₂ i) h j := by
  set a₁ := k₁ j
  set a₂ := k₂ j
  set b₁ := k₁ (nextIdx j)
  set b₂ := k₂ (nextIdx j)
  set x := h j
  set h' := a₂ + x + b₂
  set h'' := a₁ + h' + b₁
  have hh''_eq : addLinkAct (fun i => k₁ i + k₂ i) h j = h'' := by
    simp only [addLinkAct, h'', h', a₁, a₂, b₁, b₂, x]; abel
  have heq_a2x : h' + b₂ = a₂ + x := by
    dsimp only [h']; rw [add_assoc, elemAb2_add_self, add_zero]
  have heq_a1h' : h'' + b₁ = a₁ + h' := by
    dsimp only [h'']; rw [add_assoc, elemAb2_add_self, add_zero]
  have hc1 := ψ.cocycle a₁ a₂ x
  have hc2 := ψ.cocycle a₁ h' b₂
  have hc3 := ψ.cocycle h'' b₁ b₂
  rw [heq_a2x] at hc2
  rw [heq_a1h'] at hc3
  have hne1 := ψ.ne_zero a₁ a₂
  have hne2 := ψ.ne_zero (a₁ + a₂) x
  have hne3 := ψ.ne_zero a₁ h'
  have hne4 := ψ.ne_zero a₂ x
  change (ψ.val h'' b₁ * (ψ.val a₁ h')⁻¹) * (ψ.val h' b₂ * (ψ.val a₂ x)⁻¹) =
    (ψ.val b₁ b₂ * (ψ.val a₁ a₂)⁻¹) *
      (ψ.val (addLinkAct (fun i => k₁ i + k₂ i) h j) (b₁ + b₂) * (ψ.val (a₁ + a₂) x)⁻¹)
  rw [hh''_eq]
  field_simp [hne1, hne2, hne3, hne4]
  calc ψ.val h'' b₁ * ψ.val h' b₂ * ψ.val a₁ a₂ * ψ.val (a₁ + a₂) x
      = ψ.val h'' b₁ * ψ.val h' b₂ * (ψ.val (a₁ + a₂) x * ψ.val a₁ a₂) := by ring
    _ = ψ.val h'' b₁ * (ψ.val h' b₂ * ψ.val a₁ (a₂ + x)) * ψ.val a₂ x := by rw [← hc1]; ring
    _ = (ψ.val h'' b₁ * ψ.val (a₁ + h') b₂) * ψ.val a₁ h' * ψ.val a₂ x := by rw [hc2]; ring
    _ = (ψ.val b₁ b₂ * ψ.val h'' (b₁ + b₂)) * ψ.val a₁ h' * ψ.val a₂ x := by
          rw [mul_comm (ψ.val h'' b₁) (ψ.val (a₁ + h') b₂), ← hc3]
    _ = ψ.val a₁ h' * ψ.val a₂ x * ψ.val b₁ b₂ * ψ.val h'' (b₁ + b₂) := by ring

/-- Exact periodic 1-cocycle law for `omegaAddCov`. -/
theorem omegaAddCov_cocycle {n m : ℕ} (ψ : AddUnitaryTwoCocycle n) (k₁ k₂ h : AddCfg n m) :
    omegaAddCov ψ k₁ (addLinkAct k₂ h) * omegaAddCov ψ k₂ h =
      omegaAddCov ψ (fun j => k₁ j + k₂ j) h := by
  unfold omegaAddCov
  rw [← Finset.prod_mul_distrib]
  simp_rw [addLinkPhase_mul_plaquette]
  rw [Finset.prod_mul_distrib]
  have htele : ∏ j : Fin (m + 1),
      (ψ.val (k₁ (nextIdx j)) (k₂ (nextIdx j)) * (ψ.val (k₁ j) (k₂ j))⁻¹) = 1 := by
    rw [Finset.prod_mul_distrib, Finset.prod_inv_distrib]
    have hshift : ∏ j : Fin (m + 1), ψ.val (k₁ (nextIdx j)) (k₂ (nextIdx j)) =
        ∏ j : Fin (m + 1), ψ.val (k₁ j) (k₂ j) :=
      Fintype.prod_equiv (nextEquiv m) _ _ (fun _ => rfl)
    rw [hshift]
    exact mul_inv_cancel₀ (Finset.prod_ne_zero_iff.mpr fun j _ => ψ.ne_zero (k₁ j) (k₂ j))
  rw [htele, one_mul]

lemma omegaAddCov_star_shift {n m : ℕ} (ψ : AddUnitaryTwoCocycle n) (k h : AddCfg n m) :
    star (omegaAddCov ψ k (addLinkAct k h)) = omegaAddCov ψ k h := by
  have h1 := omegaAddCov_cocycle ψ k k h
  have h0 : (fun j : Fin (m + 1) => k j + k j) = fun _ => 0 := by
    funext j; exact elemAb2_add_self (k j)
  rw [h0, omegaAddCov_zero] at h1
  have hu := omegaAddCov_unit_mod ψ k (addLinkAct k h)
  have hne := omegaAddCov_ne_zero ψ k (addLinkAct k h)
  apply mul_left_cancel₀ hne
  rw [hu, h1]

/-- Ordered matrix product `ρ(h_0) ⋯ ρ(h_{t-1})`. -/
def addOrderedProd {n m : ℕ} {ι : Type} [Fintype ι] [DecidableEq ι]
    (ρ : AddUnitaryProjRep n ι) (h : AddCfg n m) : ∀ (t : ℕ), t ≤ m + 1 → Matrix ι ι ℂ
  | 0, _ => 1
  | t + 1, ht => addOrderedProd ρ h t (Nat.le_of_succ_le ht) * ρ.U (h ⟨t, ht⟩)

/-- 1D SPT projective Wilson loop `W_ρ(h) = Tr(ρ(h_0) ⋯ ρ(h_m))`. -/
def addProjWilson {n m : ℕ} {ι : Type} [Fintype ι] [DecidableEq ι]
    (ρ : AddUnitaryProjRep n ι) (h : AddCfg n m) : ℂ :=
  (addOrderedProd ρ h (m + 1) le_rfl).trace

lemma addProjWilson_linkAct {n m : ℕ} {ι : Type} [Fintype ι] [DecidableEq ι]
    (ρ : AddUnitaryProjRep n ι) (k h : AddCfg n m) :
    addProjWilson ρ (addLinkAct k h) = omegaAddCov ρ.ψ k h * addProjWilson ρ h := by
  have hpre : ∀ (t : ℕ) (ht : t ≤ m + 1),
      addOrderedProd ρ (addLinkAct k h) t ht =
        (∏ j : Fin (m + 1), if j.val < t then addLinkPhase ρ.ψ k h j else 1) •
          (ρ.U (k ⟨0, Nat.succ_pos m⟩) * addOrderedProd ρ h t ht *
            (ρ.U (k ⟨t % (m + 1), Nat.mod_lt _ (Nat.succ_pos m)⟩))ᴴ) := by
    intro t
    induction t with
    | zero =>
      intro _
      simp only [addOrderedProd, Nat.not_lt_zero, ite_false, Finset.prod_const_one, one_smul,
        Matrix.mul_one, Nat.zero_mod, ρ.unitary]
    | succ t ih =>
      intro ht
      have ht' : t ≤ m + 1 := Nat.le_of_succ_le ht
      have hmod_t : t % (m + 1) = t := Nat.mod_eq_of_lt ht
      have hnext : nextIdx ⟨t, ht⟩ = ⟨(t + 1) % (m + 1), Nat.mod_lt _ (Nat.succ_pos m)⟩ := rfl
      have hlink : ρ.U (addLinkAct k h ⟨t, ht⟩) =
          addLinkPhase ρ.ψ k h ⟨t, ht⟩ •
            (ρ.U (k ⟨t, ht⟩) * ρ.U (h ⟨t, ht⟩) *
              (ρ.U (k ⟨(t + 1) % (m + 1), Nat.mod_lt _ (Nat.succ_pos m)⟩))ᴴ) := by
        simpa only [addLinkPhase, addLinkAct, hnext] using
          ρ.conj_link (k ⟨t, ht⟩) (h ⟨t, ht⟩) (k (nextIdx ⟨t, ht⟩))
      have hprod_split :
          (∏ j : Fin (m + 1), if j.val < t + 1 then addLinkPhase ρ.ψ k h j else 1) =
            (∏ j : Fin (m + 1), if j.val < t then addLinkPhase ρ.ψ k h j else 1) *
              addLinkPhase ρ.ψ k h ⟨t, ht⟩ := by
        have hsing : addLinkPhase ρ.ψ k h ⟨t, ht⟩ =
            ∏ j : Fin (m + 1), if j = ⟨t, ht⟩ then addLinkPhase ρ.ψ k h j else 1 := by
          rw [Finset.prod_ite_eq']; simp
        rw [hsing, ← Finset.prod_mul_distrib]
        refine Finset.prod_congr rfl fun j _ => ?_
        by_cases hlt : j.val < t
        · have hlt1 : j.val < t + 1 := by omega
          have hne : j ≠ ⟨t, ht⟩ := fun heq => by rw [heq] at hlt; exact Nat.lt_irrefl _ hlt
          simp [hlt, hlt1, hne]
        · by_cases heq : j = ⟨t, ht⟩
          · subst heq; simp
          · have hlt1 : ¬ (j.val < t + 1) := by
              intro h1; apply heq; apply Fin.ext; dsimp; omega
            simp [hlt, hlt1, heq]
      dsimp only [addOrderedProd]
      rw [ih ht', hlink, Matrix.smul_mul, Matrix.mul_smul, smul_smul, ← hprod_split]
      congr 1
      have hk_eq : (⟨t % (m + 1), Nat.mod_lt _ (Nat.succ_pos m)⟩ : Fin (m + 1)) = ⟨t, ht⟩ :=
        Fin.ext hmod_t
      rw [hk_eq]
      calc (ρ.U (k ⟨0, Nat.succ_pos m⟩) * addOrderedProd ρ h t ht' * (ρ.U (k ⟨t, ht⟩))ᴴ) *
            (ρ.U (k ⟨t, ht⟩) * ρ.U (h ⟨t, ht⟩) *
              (ρ.U (k ⟨(t + 1) % (m + 1), Nat.mod_lt _ (Nat.succ_pos m)⟩))ᴴ)
          = ρ.U (k ⟨0, Nat.succ_pos m⟩) * addOrderedProd ρ h t ht' *
              ((ρ.U (k ⟨t, ht⟩))ᴴ * ρ.U (k ⟨t, ht⟩)) * ρ.U (h ⟨t, ht⟩) *
              (ρ.U (k ⟨(t + 1) % (m + 1), Nat.mod_lt _ (Nat.succ_pos m)⟩))ᴴ := by
                simp only [Matrix.mul_assoc]
        _ = ρ.U (k ⟨0, Nat.succ_pos m⟩) * (addOrderedProd ρ h t ht' * ρ.U (h ⟨t, ht⟩)) *
              (ρ.U (k ⟨(t + 1) % (m + 1), Nat.mod_lt _ (Nat.succ_pos m)⟩))ᴴ := by
                rw [ρ.unitary_left, Matrix.mul_one]; simp only [Matrix.mul_assoc]
  have hfull := hpre (m + 1) le_rfl
  have hcond : (∏ j : Fin (m + 1), if j.val < m + 1 then addLinkPhase ρ.ψ k h j else 1) =
      omegaAddCov ρ.ψ k h := by
    unfold omegaAddCov
    refine Finset.prod_congr rfl fun j _ => by simp [j.isLt]
  have hmod0 : (⟨(m + 1) % (m + 1), Nat.mod_lt _ (Nat.succ_pos m)⟩ : Fin (m + 1)) =
      ⟨0, Nat.succ_pos m⟩ := Fin.ext (Nat.mod_self (m + 1))
  rw [hcond, hmod0] at hfull
  unfold addProjWilson
  rw [hfull, Matrix.trace_smul, smul_eq_mul]
  congr 1
  calc (ρ.U (k ⟨0, Nat.succ_pos m⟩) * addOrderedProd ρ h (m + 1) le_rfl *
          (ρ.U (k ⟨0, Nat.succ_pos m⟩))ᴴ).trace
      = ((ρ.U (k ⟨0, Nat.succ_pos m⟩))ᴴ *
          (ρ.U (k ⟨0, Nat.succ_pos m⟩) * addOrderedProd ρ h (m + 1) le_rfl)).trace :=
            Matrix.trace_mul_comm _ _
    _ = ((ρ.U (k ⟨0, Nat.succ_pos m⟩))ᴴ * ρ.U (k ⟨0, Nat.succ_pos m⟩) *
          addOrderedProd ρ h (m + 1) le_rfl).trace := by rw [Matrix.mul_assoc]
    _ = (addOrderedProd ρ h (m + 1) le_rfl).trace := by rw [ρ.unitary_left, Matrix.one_mul]

/-- Exact gauge- and cohomology-invariance of `|W_ρ(h)|² = |Tr(ρ(W(h)))|²`. -/
lemma normSq_addProjWilson_eq_holonomy {n m : ℕ} {ι : Type} [Fintype ι] [DecidableEq ι]
    (ρ : AddUnitaryProjRep n ι) (h : AddCfg n m) :
    star (addProjWilson ρ h) * addProjWilson ρ h =
      star (ρ.U (addHolonomy h)).trace * (ρ.U (addHolonomy h)).trace := by
  have hprod : ∀ (t : ℕ) (ht : t ≤ m + 1),
      ∃ ζ : ℂ, ζ * star ζ = 1 ∧
        addOrderedProd ρ h t ht = ζ • ρ.U (∑ j : Fin (m + 1), if j.val < t then h j else 0) := by
    intro t
    induction t with
    | zero =>
      intro _
      refine ⟨1, by simp, ?_⟩
      simp [addOrderedProd, ρ.map_zero]
    | succ t ih =>
      intro ht
      obtain ⟨ζ, hζ, hEq⟩ := ih (Nat.le_of_succ_le ht)
      have hsum : (∑ j : Fin (m + 1), if j.val < t + 1 then h j else 0) =
          (∑ j : Fin (m + 1), if j.val < t then h j else 0) + h ⟨t, ht⟩ := by
        have hsing : h ⟨t, ht⟩ = ∑ j : Fin (m + 1), if j = ⟨t, ht⟩ then h j else 0 := by
          rw [Finset.sum_ite_eq']; simp
        rw [hsing, ← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun j _ => ?_
        by_cases hlt : j.val < t
        · have hlt1 : j.val < t + 1 := by omega
          have hne : j ≠ ⟨t, ht⟩ := fun heq => by rw [heq] at hlt; exact Nat.lt_irrefl _ hlt
          simp [hlt, hlt1, hne]
        · by_cases heq : j = ⟨t, ht⟩
          · subst heq; simp
          · have hlt1 : ¬ (j.val < t + 1) := by intro h1; apply heq; apply Fin.ext; dsimp; omega
            simp [hlt, hlt1, heq]
      refine ⟨ζ * ρ.ψ.val (∑ j : Fin (m + 1), if j.val < t then h j else 0) (h ⟨t, ht⟩), ?_, ?_⟩
      · rw [star_mul]
        calc (ζ * ρ.ψ.val _ _) * (star (ρ.ψ.val _ _) * star ζ)
            = (ζ * star ζ) * (ρ.ψ.val _ _ * star (ρ.ψ.val _ _)) := by ring
          _ = 1 := by rw [hζ, ρ.ψ.unit_mod, mul_one]
      · dsimp only [addOrderedProd]
        rw [hEq, Matrix.smul_mul, ρ.map_add, smul_smul, hsum]
  obtain ⟨ζ, hζ, hEq⟩ := hprod (m + 1) le_rfl
  have hhol : (∑ j : Fin (m + 1), if j.val < m + 1 then h j else 0) = addHolonomy h := by
    unfold addHolonomy; refine Finset.sum_congr rfl fun j _ => by simp [j.isLt]
  rw [hhol] at hEq
  unfold addProjWilson
  rw [hEq, Matrix.trace_smul, smul_eq_mul, star_mul]
  calc star (ρ.U (addHolonomy h)).trace * star ζ * (ζ * (ρ.U (addHolonomy h)).trace)
      = (ζ * star ζ) * (star (ρ.U (addHolonomy h)).trace * (ρ.U (addHolonomy h)).trace) := by ring
    _ = star (ρ.U (addHolonomy h)).trace * (ρ.U (addHolonomy h)).trace := by rw [hζ, one_mul]

/-- Local unitary matter representation of `(ElemAb2 n)^{m+1}` on `ℂ^α`. -/
structure AddLocalUnitaryRep (n : ℕ) (α : Type) [Fintype α] [DecidableEq α] (m : ℕ) where
  U : AddCfg n m → Matrix α α ℂ
  map_zero : U (fun _ => 0) = 1
  map_add : ∀ k₁ k₂, U (fun j => k₁ j + k₂ j) = U k₁ * U k₂
  conjTranspose_eq_self : ∀ k, (U k)ᴴ = U k

def addGaussOp {n m : ℕ} {α : Type} [Fintype α] [DecidableEq α]
    (R : AddLocalUnitaryRep n α m) (k : AddCfg n m) :
    Matrix (α × AddCfg n m) (α × AddCfg n m) ℂ :=
  Matrix.of fun x y => R.U k x.1 y.1 * (if addLinkAct k y.2 = x.2 then 1 else 0)

def addPGauss {n m : ℕ} {α : Type} [Fintype α] [DecidableEq α]
    (R : AddLocalUnitaryRep n α m) : Matrix (α × AddCfg n m) (α × AddCfg n m) ℂ :=
  (((2 : ℂ) ^ n) ^ (m + 1))⁻¹ • ∑ k : AddCfg n m, addGaussOp R k

def addGaussOpPsiInv {n m : ℕ} {α : Type} [Fintype α] [DecidableEq α]
    (ψ : AddUnitaryTwoCocycle n) (R : AddLocalUnitaryRep n α m) (k : AddCfg n m) :
    Matrix (α × AddCfg n m) (α × AddCfg n m) ℂ :=
  Matrix.of fun x y =>
    R.U k x.1 y.1 * (if addLinkAct k y.2 = x.2 then 1 else 0) * star (omegaAddCov ψ k y.2)

def addPGaussPsiInv {n m : ℕ} {α : Type} [Fintype α] [DecidableEq α]
    (ψ : AddUnitaryTwoCocycle n) (R : AddLocalUnitaryRep n α m) :
    Matrix (α × AddCfg n m) (α × AddCfg n m) ℂ :=
  (((2 : ℂ) ^ n) ^ (m + 1))⁻¹ • ∑ k : AddCfg n m, addGaussOpPsiInv ψ R k

def addProjM {n m : ℕ} {α ι : Type} [Fintype α] [DecidableEq α] [Fintype ι] [DecidableEq ι]
    (ρ : AddUnitaryProjRep n ι) : Matrix (α × AddCfg n m) (α × AddCfg n m) ℂ :=
  Matrix.diagonal fun x => addProjWilson ρ x.2

/-- Microscopic discrete-torsion / anomalous gauging operator `D_{G, ρ → G} = P_G M_ρ P_{G, ψ⁻¹}`. -/
def addDualityOp {n m : ℕ} {α ι : Type} [Fintype α] [DecidableEq α] [Fintype ι] [DecidableEq ι]
    (ρ : AddUnitaryProjRep n ι) (R : AddLocalUnitaryRep n α m) :
    Matrix (α × AddCfg n m) (α × AddCfg n m) ℂ :=
  addPGauss R * addProjM ρ * addPGaussPsiInv ρ.ψ R

private lemma addGaussOp_mul {n m : ℕ} {α : Type} [Fintype α] [DecidableEq α]
    (R : AddLocalUnitaryRep n α m) (k₁ k₂ : AddCfg n m) :
    addGaussOp R k₁ * addGaussOp R k₂ = addGaussOp R (fun j => k₁ j + k₂ j) := by
  ext ⟨a₁, h₁⟩ ⟨a₂, h₂⟩
  rw [Matrix.mul_apply, Fintype.sum_prod_type]
  simp only [addGaussOp, Matrix.of_apply]
  have hinner : ∀ a : α,
      (∑ h : AddCfg n m, (R.U k₁ a₁ a * if addLinkAct k₁ h = h₁ then 1 else 0) *
        (R.U k₂ a a₂ * if addLinkAct k₂ h₂ = h then 1 else 0)) =
      R.U k₁ a₁ a * R.U k₂ a a₂ * (if addLinkAct (fun j => k₁ j + k₂ j) h₂ = h₁ then 1 else 0) := by
    intro a
    rw [Finset.sum_eq_single (addLinkAct k₂ h₂)]
    · rw [addLinkAct_add]; simp
    · intro h _ hne; simp [Ne.symm hne]
    · intro h; exact absurd (Finset.mem_univ _) h
  simp_rw [hinner, ← Finset.sum_mul]
  rw [← Matrix.mul_apply, ← R.map_add]

private lemma addGaussOp_conjTranspose {n m : ℕ} {α : Type} [Fintype α] [DecidableEq α]
    (R : AddLocalUnitaryRep n α m) (k : AddCfg n m) :
    (addGaussOp R k)ᴴ = addGaussOp R k := by
  ext ⟨a₁, h₁⟩ ⟨a₂, h₂⟩
  simp only [Matrix.conjTranspose_apply, addGaussOp, Matrix.of_apply, star_mul]
  have hU : star (R.U k a₂ a₁) = R.U k a₁ a₂ := by
    calc star (R.U k a₂ a₁) = (R.U k)ᴴ a₁ a₂ := rfl
      _ = R.U k a₁ a₂ := by rw [R.conjTranspose_eq_self]
  by_cases hact : addLinkAct k h₁ = h₂
  · have hact' := (addLinkAct_eq_iff k h₁ h₂).mp hact
    simp [hact, hact', hU]
  · have hact' : addLinkAct k h₂ ≠ h₁ := fun hh => hact ((addLinkAct_eq_iff k h₁ h₂).mpr hh)
    simp [hact, hact']

private lemma addPGauss_conjTranspose {n m : ℕ} {α : Type} [Fintype α] [DecidableEq α]
    (R : AddLocalUnitaryRep n α m) : (addPGauss R)ᴴ = addPGauss R := by
  unfold addPGauss
  rw [Matrix.conjTranspose_smul, Matrix.conjTranspose_sum]
  simp_rw [addGaussOp_conjTranspose]
  congr 1; simp

private lemma addPGauss_mul_addGaussOp {n m : ℕ} {α : Type} [Fintype α] [DecidableEq α]
    (R : AddLocalUnitaryRep n α m) (k₀ : AddCfg n m) :
    addPGauss R * addGaussOp R k₀ = addPGauss R := by
  unfold addPGauss
  rw [Matrix.smul_mul, Matrix.sum_mul]
  simp_rw [addGaussOp_mul]
  refine congrArg (_ • ·) ?_
  let e : AddCfg n m ≃ AddCfg n m :=
    { toFun := fun k j => k j + k₀ j, invFun := fun k j => k j + k₀ j,
      left_inv := fun k => by funext j; dsimp only; rw [add_assoc, elemAb2_add_self, add_zero],
      right_inv := fun k => by funext j; dsimp only; rw [add_assoc, elemAb2_add_self, add_zero] }
  exact Fintype.sum_equiv e _ _ (fun _ => rfl)

private lemma addGaussOp_mul_addPGauss {n m : ℕ} {α : Type} [Fintype α] [DecidableEq α]
    (R : AddLocalUnitaryRep n α m) (k₀ : AddCfg n m) :
    addGaussOp R k₀ * addPGauss R = addPGauss R := by
  have h := congrArg Matrix.conjTranspose (addPGauss_mul_addGaussOp R k₀)
  rwa [Matrix.conjTranspose_mul, addPGauss_conjTranspose, addGaussOp_conjTranspose] at h

private lemma addPGauss_idem {n m : ℕ} {α : Type} [Fintype α] [DecidableEq α]
    (R : AddLocalUnitaryRep n α m) : addPGauss R * addPGauss R = addPGauss R := by
  have hcard : (Fintype.card (AddCfg n m) : ℂ) = ((2 : ℂ) ^ n) ^ (m + 1) := by
    rw [Fintype.card_fun, card_elemAb2, Fintype.card_fin]; push_cast; rfl
  have hsplit : addPGauss R * addPGauss R =
      ((((2 : ℂ) ^ n) ^ (m + 1))⁻¹ • ∑ k : AddCfg n m, addGaussOp R k) * addPGauss R := rfl
  rw [hsplit, Matrix.smul_mul, Matrix.sum_mul]
  simp_rw [addGaussOp_mul_addPGauss]
  rw [Finset.sum_const, Finset.card_univ, ← Nat.cast_smul_eq_nsmul ℂ, hcard, smul_smul]
  have hne : ((2 : ℂ) ^ n) ^ (m + 1) ≠ 0 := by
    apply pow_ne_zero; apply pow_ne_zero; norm_num
  rw [inv_mul_cancel₀ hne, one_smul]

private lemma addGaussOp_mul_projM {n m : ℕ} {α ι : Type} [Fintype α] [DecidableEq α]
    [Fintype ι] [DecidableEq ι]
    (ρ : AddUnitaryProjRep n ι) (R : AddLocalUnitaryRep n α m) (k : AddCfg n m) :
    addGaussOp R k * addProjM ρ = addProjM ρ * addGaussOpPsiInv ρ.ψ R k := by
  ext ⟨a₁, h₁⟩ ⟨a₂, h₂⟩
  simp only [addProjM, Matrix.mul_diagonal, Matrix.diagonal_mul, addGaussOp, addGaussOpPsiInv,
    Matrix.of_apply]
  by_cases hact : addLinkAct k h₂ = h₁
  · subst hact
    simp only [ite_true, mul_one]
    rw [addProjWilson_linkAct]
    have hinv : omegaAddCov ρ.ψ k h₂ * star (omegaAddCov ρ.ψ k h₂) = 1 :=
      omegaAddCov_unit_mod ρ.ψ k h₂
    calc R.U k a₁ a₂ * addProjWilson ρ h₂
        = (omegaAddCov ρ.ψ k h₂ * star (omegaAddCov ρ.ψ k h₂)) *
            (R.U k a₁ a₂ * addProjWilson ρ h₂) := by rw [hinv, one_mul]
      _ = omegaAddCov ρ.ψ k h₂ * addProjWilson ρ h₂ * (R.U k a₁ a₂ * star (omegaAddCov ρ.ψ k h₂)) := by
            ring
  · simp [hact]

private lemma addPGauss_mul_projM {n m : ℕ} {α ι : Type} [Fintype α] [DecidableEq α]
    [Fintype ι] [DecidableEq ι]
    (ρ : AddUnitaryProjRep n ι) (R : AddLocalUnitaryRep n α m) :
    addPGauss R * addProjM ρ = addProjM ρ * addPGaussPsiInv ρ.ψ R := by
  unfold addPGauss addPGaussPsiInv
  rw [Matrix.smul_mul, Matrix.mul_smul, Matrix.sum_mul, Matrix.mul_sum]
  congr 1
  exact Finset.sum_congr rfl fun k _ => addGaussOp_mul_projM ρ R k

private lemma addGaussOpPsiInv_mul {n m : ℕ} {α : Type} [Fintype α] [DecidableEq α]
    (ψ : AddUnitaryTwoCocycle n) (R : AddLocalUnitaryRep n α m) (k₁ k₂ : AddCfg n m) :
    addGaussOpPsiInv ψ R k₁ * addGaussOpPsiInv ψ R k₂ =
      addGaussOpPsiInv ψ R (fun j => k₁ j + k₂ j) := by
  ext ⟨a₁, h₁⟩ ⟨a₂, h₂⟩
  rw [Matrix.mul_apply, Fintype.sum_prod_type]
  simp only [addGaussOpPsiInv, Matrix.of_apply]
  have hinner : ∀ a : α,
      (∑ h : AddCfg n m,
        (R.U k₁ a₁ a * (if addLinkAct k₁ h = h₁ then 1 else 0) * star (omegaAddCov ψ k₁ h)) *
        (R.U k₂ a a₂ * (if addLinkAct k₂ h₂ = h then 1 else 0) * star (omegaAddCov ψ k₂ h₂))) =
      R.U k₁ a₁ a * R.U k₂ a a₂ *
        (if addLinkAct (fun j => k₁ j + k₂ j) h₂ = h₁ then 1 else 0) *
        star (omegaAddCov ψ (fun j => k₁ j + k₂ j) h₂) := by
    intro a
    rw [Finset.sum_eq_single (addLinkAct k₂ h₂)]
    · rw [addLinkAct_add, ← omegaAddCov_cocycle, star_mul]
      simp only [ite_true, mul_one]
      split_ifs <;> ring
    · intro h _ hne; simp [Ne.symm hne]
    · intro h; exact absurd (Finset.mem_univ _) h
  simp_rw [hinner, ← Finset.sum_mul]
  rw [← Matrix.mul_apply, ← R.map_add]

private lemma addGaussOpPsiInv_conjTranspose {n m : ℕ} {α : Type} [Fintype α] [DecidableEq α]
    (ψ : AddUnitaryTwoCocycle n) (R : AddLocalUnitaryRep n α m) (k : AddCfg n m) :
    (addGaussOpPsiInv ψ R k)ᴴ = addGaussOpPsiInv ψ R k := by
  ext ⟨a₁, h₁⟩ ⟨a₂, h₂⟩
  simp only [Matrix.conjTranspose_apply, addGaussOpPsiInv, Matrix.of_apply, star_mul, star_star]
  have hU : star (R.U k a₂ a₁) = R.U k a₁ a₂ := by
    calc star (R.U k a₂ a₁) = (R.U k)ᴴ a₁ a₂ := rfl
      _ = R.U k a₁ a₂ := by rw [R.conjTranspose_eq_self]
  by_cases hact : addLinkAct k h₁ = h₂
  · have hact' := (addLinkAct_eq_iff k h₁ h₂).mp hact
    simp only [hact, hact', ite_true, star_one, mul_one, hU]
    have hom : omegaAddCov ψ k h₁ = star (omegaAddCov ψ k h₂) := by
      rw [← hact, omegaAddCov_star_shift]
    rw [hom]; ring
  · have hact' : addLinkAct k h₂ ≠ h₁ := fun hh => hact ((addLinkAct_eq_iff k h₁ h₂).mpr hh)
    simp [hact, hact']

private lemma addPGaussPsiInv_herm_idem {n m : ℕ} {α : Type} [Fintype α] [DecidableEq α]
    (ψ : AddUnitaryTwoCocycle n) (R : AddLocalUnitaryRep n α m) :
    (addPGaussPsiInv ψ R)ᴴ = addPGaussPsiInv ψ R ∧
    addPGaussPsiInv ψ R * addPGaussPsiInv ψ R = addPGaussPsiInv ψ R := by
  have hH : (addPGaussPsiInv ψ R)ᴴ = addPGaussPsiInv ψ R := by
    unfold addPGaussPsiInv
    rw [Matrix.conjTranspose_smul, Matrix.conjTranspose_sum]
    simp_rw [addGaussOpPsiInv_conjTranspose]
    have hstar : star ((((2 : ℂ) ^ n) ^ (m + 1))⁻¹) = (((2 : ℂ) ^ n) ^ (m + 1))⁻¹ := by simp
    rw [hstar]
  refine ⟨hH, ?_⟩
  have hmul : ∀ k₀ : AddCfg n m,
      addPGaussPsiInv ψ R * addGaussOpPsiInv ψ R k₀ = addPGaussPsiInv ψ R := by
    intro k₀
    unfold addPGaussPsiInv
    rw [Matrix.smul_mul, Matrix.sum_mul]
    simp_rw [addGaussOpPsiInv_mul]
    refine congrArg (_ • ·) ?_
    let e : AddCfg n m ≃ AddCfg n m :=
      { toFun := fun k j => k j + k₀ j, invFun := fun k j => k j + k₀ j,
        left_inv := fun k => by funext j; dsimp only; rw [add_assoc, elemAb2_add_self, add_zero],
        right_inv := fun k => by funext j; dsimp only; rw [add_assoc, elemAb2_add_self, add_zero] }
    exact Fintype.sum_equiv e _ _ (fun _ => rfl)
  have hcard : (Fintype.card (AddCfg n m) : ℂ) = ((2 : ℂ) ^ n) ^ (m + 1) := by
    rw [Fintype.card_fun, card_elemAb2, Fintype.card_fin]; push_cast; rfl
  have hsplit : addPGaussPsiInv ψ R * addPGaussPsiInv ψ R =
      addPGaussPsiInv ψ R * ((((2 : ℂ) ^ n) ^ (m + 1))⁻¹ • ∑ k : AddCfg n m, addGaussOpPsiInv ψ R k) := rfl
  rw [hsplit, Matrix.mul_smul, Matrix.mul_sum]
  simp_rw [hmul]
  rw [Finset.sum_const, Finset.card_univ, ← Nat.cast_smul_eq_nsmul ℂ, hcard, smul_smul]
  have hne : ((2 : ℂ) ^ n) ^ (m + 1) ≠ 0 := by
    apply pow_ne_zero; apply pow_ne_zero; norm_num
  rw [inv_mul_cancel₀ hne, one_smul]

private lemma addGaussOp_comm_holDiag {n m : ℕ} {α : Type} [Fintype α] [DecidableEq α]
    (R : AddLocalUnitaryRep n α m) (f : ElemAb2 n → ℂ) (k : AddCfg n m) :
    addGaussOp R k * (Matrix.diagonal fun x : α × AddCfg n m => f (addHolonomy x.2)) =
      (Matrix.diagonal fun x : α × AddCfg n m => f (addHolonomy x.2)) * addGaussOp R k := by
  ext ⟨a₁, h₁⟩ ⟨a₂, h₂⟩
  simp only [Matrix.mul_diagonal, Matrix.diagonal_mul, addGaussOp, Matrix.of_apply]
  by_cases hact : addLinkAct k h₂ = h₁
  · subst hact; simp [addHolonomy_linkAct, mul_comm]
  · simp [hact]

/-- **Exact Microscopic Abelian Discrete-Torsion Formula (All `n`, All `ψ`, All `ρ`, All `L ≥ 1`, All `R`):**
`D_{G, ρ → G} * D_{G, ρ → G}ᴴ = diag(|Tr(ρ(W(h)))|²) * P_Gauss^G`. -/
theorem addDualityOp_mul_conjTranspose {n m : ℕ} {α ι : Type} [Fintype α] [DecidableEq α]
    [Fintype ι] [DecidableEq ι]
    (ρ : AddUnitaryProjRep n ι) (R : AddLocalUnitaryRep n α m) :
    addDualityOp ρ R * (addDualityOp ρ R)ᴴ =
      (Matrix.diagonal fun x : α × AddCfg n m =>
        star (ρ.U (addHolonomy x.2)).trace * (ρ.U (addHolonomy x.2)).trace) * addPGauss R := by
  have hP := addPGaussPsiInv_herm_idem ρ.ψ R
  have hD : addDualityOp ρ R = addPGauss R * addProjM ρ := by
    unfold addDualityOp
    rw [addPGauss_mul_projM, Matrix.mul_assoc, hP.2, ← addPGauss_mul_projM]
  have hMM : addProjM ρ * (addProjM ρ)ᴴ =
      Matrix.diagonal fun x : α × AddCfg n m =>
        star (ρ.U (addHolonomy x.2)).trace * (ρ.U (addHolonomy x.2)).trace := by
    have hMH : (addProjM ρ)ᴴ = Matrix.diagonal fun x : α × AddCfg n m => star (addProjWilson ρ x.2) := by
      ext x y; simp only [addProjM, Matrix.conjTranspose_apply, Matrix.diagonal_apply]
      by_cases hxy : y = x
      · subst hxy; simp
      · simp [hxy, Ne.symm hxy]
    rw [hMH]
    ext x y
    simp only [addProjM, Matrix.diagonal_mul_diagonal, Matrix.diagonal_apply]
    by_cases hxy : x = y
    · subst hxy; simp only [ite_true]; rw [mul_comm, normSq_addProjWilson_eq_holonomy]
    · simp [hxy]
  have hcomm : addPGauss R * (Matrix.diagonal fun x : α × AddCfg n m =>
        star (ρ.U (addHolonomy x.2)).trace * (ρ.U (addHolonomy x.2)).trace) =
      (Matrix.diagonal fun x : α × AddCfg n m =>
        star (ρ.U (addHolonomy x.2)).trace * (ρ.U (addHolonomy x.2)).trace) * addPGauss R := by
    unfold addPGauss
    rw [Matrix.smul_mul, Matrix.mul_smul, Matrix.sum_mul, Matrix.mul_sum]
    refine congrArg (_ • ·) ?_
    exact Finset.sum_congr rfl fun k _ =>
      addGaussOp_comm_holDiag R (fun w => star (ρ.U w).trace * (ρ.U w).trace) k
  calc addDualityOp ρ R * (addDualityOp ρ R)ᴴ
      = (addPGauss R * addProjM ρ) * (addPGauss R * addProjM ρ)ᴴ := by rw [hD]
    _ = addPGauss R * (addProjM ρ * (addProjM ρ)ᴴ) * addPGauss R := by
          rw [Matrix.conjTranspose_mul, addPGauss_conjTranspose]; simp only [Matrix.mul_assoc]
    _ = (addPGauss R * Matrix.diagonal (fun x : α × AddCfg n m =>
          star (ρ.U (addHolonomy x.2)).trace * (ρ.U (addHolonomy x.2)).trace)) * addPGauss R := by
          rw [hMM]
    _ = Matrix.diagonal (fun x : α × AddCfg n m =>
          star (ρ.U (addHolonomy x.2)).trace * (ρ.U (addHolonomy x.2)).trace) *
          (addPGauss R * addPGauss R) := by rw [hcomm, Matrix.mul_assoc]
    _ = Matrix.diagonal (fun x : α × AddCfg n m =>
          star (ρ.U (addHolonomy x.2)).trace * (ρ.U (addHolonomy x.2)).trace) * addPGauss R := by
          rw [addPGauss_idem]

end ElemAb2LatticeGauging

/-! ## 2. Stage 5A: Grand Index–Radical–Anomaly Unification & Dual Wilson-Loop Law (`H³((ℤ/2)^n, U(1))`) -/

section Stage5AGrandUnification

/-- Package the transgressed 2-cocycle `alpha c g` as an `AddUnitaryTwoCocycle n`. -/
def alphaCocycle {n : ℕ} (c : NormalizedCocycle3 n) (g : ElemAb2 n) : AddUnitaryTwoCocycle n where
  val := alpha c g
  unit_mod := alpha_unit_mod c g
  zero_left := alpha_zero_left c g
  zero_right := alpha_zero_right c g
  cocycle := alpha_cocycle c g

/-- Package any `ProjRep c g ι` from `MixedFluxMultiplicity` as an `AddUnitaryProjRep n ι`. -/
def projRepToAdd {n : ℕ} (c : NormalizedCocycle3 n) {g : ElemAb2 n} {ι : Type}
    [Fintype ι] [DecidableEq ι] [Nonempty ι] (ρ : ProjRep c g ι) : AddUnitaryProjRep n ι where
  ψ := alphaCocycle c g
  U := ρ.U
  unitary := ρ.unitary
  map_zero := ρ.one_law
  map_add := ρ.mul_law

/-- Microscopic gauging operator `D_{G, ρ → G}` for an anomalous `g`-flux projective rep `ρ`. -/
def dualityAnomalous {n m : ℕ} {α ι : Type} [Fintype α] [DecidableEq α]
    [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (c : NormalizedCocycle3 n) (g : ElemAb2 n) (ρ : ProjRep c g ι) (R : AddLocalUnitaryRep n α m) :
    Matrix (α × AddCfg n m) (α × AddCfg n m) ℂ :=
  addDualityOp (projRepToAdd c ρ) R

/-- Diagonal holonomy projector onto a `ℤ/2`-subspace `S ≤ ElemAb2 n`. -/
def subspaceHolProj {n m : ℕ} {α : Type} [Fintype α] [DecidableEq α]
    (S : Submodule (ZMod 2) (ElemAb2 n)) : Matrix (α × AddCfg n m) (α × AddCfg n m) ℂ :=
  Matrix.diagonal fun x => if addHolonomy x.2 ∈ S then (1 : ℂ) else 0

/-- Character `χ(w) = (-1)^{χ · w}` on `ElemAb2 n`. -/
def charSign {n : ℕ} (χ w : ElemAb2 n) : ℂ :=
  zmod2Sign (∑ i : Fin n, χ i * w i)

/-- Dual `Rep((ℤ/2)^n)` Wilson-loop operator `Õ_χ = diag(χ(W(h))) * P_Gauss`. -/
def dualWilsonOp {n m : ℕ} {α : Type} [Fintype α] [DecidableEq α]
    (R : AddLocalUnitaryRep n α m) (χ : ElemAb2 n) :
    Matrix (α × AddCfg n m) (α × AddCfg n m) ℂ :=
  (Matrix.diagonal fun x : α × AddCfg n m => charSign χ (addHolonomy x.2)) * addPGauss R

/-- Orthogonal complement `S^⊥ = {χ ∈ (ℤ/2)^n | ∀ r ∈ S, χ · r = 0}`. -/
def orthSubspace {n : ℕ} (S : Submodule (ZMod 2) (ElemAb2 n)) :
    Submodule (ZMod 2) (ElemAb2 n) where
  carrier := {χ | ∀ r ∈ S, (∑ i : Fin n, χ i * r i) = 0}
  zero_mem' r _ := by simp
  add_mem' {χ₁ χ₂} h₁ h₂ r hr := by
    simp only [Pi.add_apply, add_mul, Finset.sum_add_distrib, h₁ r hr, h₂ r hr, add_zero]
  smul_mem' a χ hχ r hr := by
    simp only [Pi.smul_apply, smul_eq_mul, mul_assoc, ← Finset.mul_sum, hχ r hr, mul_zero]

/-- Pontryagin duality on `ElemAb2 n`: `∑_{χ ∈ S^⊥} χ(w) = 2^{n - dim S} · 1_{w ∈ S}`. -/
lemma sum_orthSubspace_charSign {n : ℕ} (S : Submodule (ZMod 2) (ElemAb2 n)) (w : ElemAb2 n) :
    (∑ χ : orthSubspace S, charSign χ.1 w) =
      if w ∈ S then ((2 : ℂ) ^ (n - Module.finrank (ZMod 2) ↥S)) else 0 := by
  classical
  -- Linear restriction map `res : ElemAb2 n →ₗ (S →ₗ ZMod 2)` with kernel `orthSubspace S`
  let res : ElemAb2 n →ₗ[ZMod 2] (↥S →ₗ[ZMod 2] ZMod 2) :=
    { toFun := fun χ =>
        { toFun := fun r => ∑ i : Fin n, χ i * r.1 i
          map_add' := fun r₁ r₂ => by
            simp only [Submodule.coe_add, Pi.add_apply, mul_add, Finset.sum_add_distrib]
          map_smul' := fun a r => by
            simp only [SetLike.val_smul, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]
            calc ∑ i : Fin n, χ i * (a * r.1 i)
                = ∑ i : Fin n, a * (χ i * r.1 i) := Finset.sum_congr rfl fun i _ => by ring
              _ = a * ∑ i : Fin n, χ i * r.1 i := (Finset.mul_sum _ _ _).symm }
      map_add' := fun χ₁ χ₂ => by
        ext r; simp [add_mul, Finset.sum_add_distrib]
      map_smul' := fun a χ => by
        ext r; simp [mul_assoc, Finset.mul_sum] }
  have hker : LinearMap.ker res = orthSubspace S := by
    ext χ
    simp only [LinearMap.mem_ker, orthSubspace, Submodule.mem_mk, AddSubmonoid.mem_mk,
      AddSubsemigroup.mem_mk, Set.mem_ofPred_eq]
    constructor
    · intro h r hr
      exact congrFun (congrArg DFunLike.coe h) ⟨r, hr⟩
    · intro h
      ext ⟨r, hr⟩; exact h r hr
  have hsurj : Function.Surjective res := by
    intro φ
    obtain ⟨Q, hQ⟩ := Submodule.exists_isCompl S
    let pS := S.projectionOnto Q hQ
    let ψ : ElemAb2 n →ₗ[ZMod 2] ZMod 2 := φ.comp pS
    have hψ : ∀ r : ↥S, ψ r.1 = φ r := fun r => by
      change φ (S.projectionOnto Q hQ r.1) = φ r
      rw [Submodule.projectionOnto_apply_left hQ r]
    refine ⟨fun i => ψ (Pi.single i 1), ?_⟩
    ext ⟨r, hr⟩
    have hr_exp : r = ∑ i : Fin n, r i • Pi.single i (1 : ZMod 2) := by
      ext j; simp [Finset.sum_apply, Pi.single_apply]
    calc ∑ i : Fin n, ψ (Pi.single i 1) * r i
        = ∑ i : Fin n, r i * ψ (Pi.single i 1) := Finset.sum_congr rfl fun i _ => mul_comm _ _
      _ = ψ (∑ i : Fin n, r i • Pi.single i (1 : ZMod 2)) := by
            rw [map_sum]; refine Finset.sum_congr rfl fun i _ => by rw [map_smul, smul_eq_mul]
      _ = ψ r := by rw [← hr_exp]
      _ = φ ⟨r, hr⟩ := hψ ⟨r, hr⟩
  have hcard_orth : Fintype.card ↥(orthSubspace S) = 2 ^ (n - Module.finrank (ZMod 2) ↥S) := by
    have hrn := LinearMap.finrank_range_add_finrank_ker res
    rw [LinearMap.range_eq_top.mpr hsurj, finrank_top, hker] at hrn
    have hdimV : Module.finrank (ZMod 2) (ElemAb2 n) = n := by simp [ElemAb2]
    have hdimD : Module.finrank (ZMod 2) (↥S →ₗ[ZMod 2] ZMod 2) = Module.finrank (ZMod 2) ↥S := by
      rw [Module.finrank_linearMap, Module.finrank_self, mul_one]
    rw [hdimV, hdimD] at hrn
    have hle : Module.finrank (ZMod 2) ↥S ≤ n := by omega
    have hdimO : Module.finrank (ZMod 2) ↥(orthSubspace S) = n - Module.finrank (ZMod 2) ↥S := by omega
    have hcard := Module.card_eq_pow_finrank (K := ZMod 2) (V := ↥(orthSubspace S))
    rw [ZMod.card, hdimO] at hcard
    exact_mod_cast hcard
  by_cases hw : w ∈ S
  · simp only [hw, ite_true]
    have h1 : ∀ χ : orthSubspace S, charSign χ.1 w = 1 := fun χ => by
      unfold charSign; rw [χ.2 w hw, zmod2Sign_zero]
    simp_rw [h1, Finset.sum_const, Finset.card_univ, hcard_orth, nsmul_eq_mul, mul_one]
    push_cast; rfl
  · simp only [hw, ite_false]
    -- Construct `χ₀ ∈ orthSubspace S` with `χ₀ · w = 1`
    have hex : ∃ χ₀ : orthSubspace S, (∑ i : Fin n, χ₀.1 i * w i) = 1 := by
      obtain ⟨Q, hQ⟩ := Submodule.exists_isCompl S
      let pQ := Q.projectionOnto S hQ.symm
      have hwQ : (pQ w).1 ≠ 0 := by
        intro h0
        have hmem : w ∈ LinearMap.ker pQ := by
          rw [LinearMap.mem_ker]; exact Subtype.ext h0
        rw [Submodule.ker_projectionOnto hQ.symm] at hmem
        exact hw hmem
      obtain ⟨i₀, hi₀⟩ : ∃ i₀ : Fin n, (pQ w).1 i₀ ≠ 0 := by
        by_contra hall
        push Not at hall
        exact hwQ (funext hall)
      let ψ : ElemAb2 n →ₗ[ZMod 2] ZMod 2 := (LinearMap.proj i₀).comp (Q.subtype.comp pQ)
      have hψS : ∀ r ∈ S, ψ r = 0 := fun r hr => by
        have hkerS : pQ r = 0 := by
          rw [← LinearMap.mem_ker, Submodule.ker_projectionOnto hQ.symm]; exact hr
        simp [ψ, hkerS]
      have hψw : ψ w = 1 := by
        change (pQ w).1 i₀ = 1
        rcases zmod2_eq_zero_or_one ((pQ w).1 i₀) with h0 | h1
        · exact absurd h0 hi₀
        · exact h1
      let χ₀ : ElemAb2 n := fun i => ψ (Pi.single i 1)
      have hdot : ∀ u : ElemAb2 n, (∑ i : Fin n, χ₀ i * u i) = ψ u := fun u => by
        have hu_exp : u = ∑ i : Fin n, u i • Pi.single i (1 : ZMod 2) := by
          ext j; simp [Finset.sum_apply, Pi.single_apply]
        calc ∑ i : Fin n, χ₀ i * u i
            = ∑ i : Fin n, u i * ψ (Pi.single i 1) := Finset.sum_congr rfl fun i _ => mul_comm _ _
          _ = ψ (∑ i : Fin n, u i • Pi.single i (1 : ZMod 2)) := by
                rw [map_sum]; refine Finset.sum_congr rfl fun i _ => by rw [map_smul, smul_eq_mul]
          _ = ψ u := by rw [← hu_exp]
      exact ⟨⟨χ₀, fun r hr => (hdot r).trans (hψS r hr)⟩, (hdot w).trans hψw⟩
    obtain ⟨χ₀, hχ₀⟩ := hex
    let e : orthSubspace S ≃ orthSubspace S :=
      { toFun := fun χ => χ + χ₀, invFun := fun χ => χ + χ₀,
        left_inv := fun χ => by ext i; simp [add_assoc, CharTwo.add_self_eq_zero],
        right_inv := fun χ => by ext i; simp [add_assoc, CharTwo.add_self_eq_zero] }
    have hshift : (∑ χ : orthSubspace S, charSign χ.1 w) =
        ∑ χ : orthSubspace S, charSign (e χ).1 w := (Fintype.sum_equiv e _ _ (fun _ => rfl)).symm
    have hneg : ∀ χ : orthSubspace S, charSign (e χ).1 w = -charSign χ.1 w := fun χ => by
      unfold charSign
      change zmod2Sign (∑ i : Fin n, (χ.1 i + χ₀.1 i) * w i) = -zmod2Sign (∑ i : Fin n, χ.1 i * w i)
      simp only [add_mul, Finset.sum_add_distrib, zmod2Sign_add, hχ₀, zmod2Sign_one, mul_neg_one]
    simp_rw [hneg, Finset.sum_neg_distrib] at hshift
    linear_combination hshift / 2

/-- **THEOREM 5A.1 — GRAND INDEX–RADICAL–ANOMALY UNIFICATION:**
For ANY `n ≥ 1`, ANY normalized 3-cocycle `c : NormalizedCocycle3 n`, ANY flux `g : ElemAb2 n`,
ANY irreducible projective `g`-flux realization `ρ : ProjRep c g ι`, ANY ring length `L = m + 1 ≥ 1`,
ANY local unitary matter representation `R`, and ANY traceless balanced Clifford data `F`:
  `D_{G, ρ → G} * D_{G, ρ → G}ᴴ`
  `  = (fluxCompleteIndex c g : ℂ) • (subspaceHolProj (rad c g) * P_Gauss)`
  `  = (completeIndex (wordAlgebra F ⊤) (condExp F (rad c g)) : ℂ) • (subspaceHolProj (rad c g) * P_Gauss)`
  `  = ∑ χ : orthSubspace (rad c g), dualWilsonOp R χ.1`. -/
theorem stage5A_anomalous_gauging_eq_fluxCompleteIndex_proj
    {n m : ℕ} {α ι ιF : Type} [Fintype α] [DecidableEq α] [Fintype ι] [DecidableEq ι] [Nonempty ι]
    [Fintype ιF] [DecidableEq ιF] [Nonempty ιF]
    (c : NormalizedCocycle3 n) (g : ElemAb2 n) (ρ : ProjRep c g ι) (hIrr : IsIrreducible c ρ)
    (R : AddLocalUnitaryRep n α m) (F : BalancedData n ιF) (hF : WordTraceless F) :
    dualityAnomalous c g ρ R * (dualityAnomalous c g ρ R)ᴴ =
      (fluxCompleteIndex c g : ℂ) • (subspaceHolProj (rad c g) * addPGauss R) ∧
    dualityAnomalous c g ρ R * (dualityAnomalous c g ρ R)ᴴ =
      (completeIndex (wordAlgebra F ⊤) (condExp F (rad c g)) : ℂ) •
        (subspaceHolProj (rad c g) * addPGauss R) ∧
    dualityAnomalous c g ρ R * (dualityAnomalous c g ρ R)ᴴ =
      ∑ χ : orthSubspace (rad c g), dualWilsonOp R χ.1 := by
  have hchar_sq : ∀ w : ElemAb2 n,
      star (ρ.U w).trace * (ρ.U w).trace =
        if w ∈ rad c g then (fluxCompleteIndex c g : ℂ) else 0 := by
    intro w
    have hidx := (irred_carrier_index_eq_fluxCompleteIndex c ρ hIrr).2.1
    by_cases hw : w ∈ rad c g
    · simp only [hw, ite_true]
      obtain ⟨lam, hlamu, _, htr⟩ := projChar_on_rad c ρ hIrr w hw
      change star (projChar c ρ w) * projChar c ρ w = _
      rw [htr, star_mul]
      have hcardR : (Fintype.card ι : ℂ) * (Fintype.card ι : ℂ) = (fluxCompleteIndex c g : ℂ) := by
        have hsq : ((Fintype.card ι : ℝ) ^ 2 : ℂ) = (fluxCompleteIndex c g : ℂ) := by
          exact_mod_cast hidx
        simpa [sq] using hsq
      calc star lam * star (Fintype.card ι : ℂ) * ((Fintype.card ι : ℂ) * lam)
          = (lam * star lam) * ((Fintype.card ι : ℂ) * (Fintype.card ι : ℂ)) := by simp; ring
        _ = (fluxCompleteIndex c g : ℂ) := by rw [hlamu, one_mul, hcardR]
    · simp only [hw, ite_false]
      have hz := projChar_eq_zero_of_not_mem_rad c ρ w hw
      change star (projChar c ρ w) * projChar c ρ w = 0
      rw [hz, star_zero, mul_zero]
  have hmain : dualityAnomalous c g ρ R * (dualityAnomalous c g ρ R)ᴴ =
      (fluxCompleteIndex c g : ℂ) • (subspaceHolProj (rad c g) * addPGauss R) := by
    unfold dualityAnomalous
    rw [addDualityOp_mul_conjTranspose, ← Matrix.smul_mul]
    congr 1
    ext x y
    simp only [projRepToAdd, Matrix.smul_apply, subspaceHolProj, Matrix.diagonal_apply, smul_eq_mul]
    by_cases hxy : x = y
    · subst hxy; simp only [ite_true, hchar_sq]; split_ifs <;> ring
    · simp [hxy]
  have hclif : dualityAnomalous c g ρ R * (dualityAnomalous c g ρ R)ᴴ =
      (completeIndex (wordAlgebra F ⊤) (condExp F (rad c g)) : ℂ) •
        (subspaceHolProj (rad c g) * addPGauss R) := by
    rw [fluxCompleteIndex_eq_clifford_completeIndex F hF c g, hmain]
  have hwilson : dualityAnomalous c g ρ R * (dualityAnomalous c g ρ R)ᴴ =
      ∑ χ : orthSubspace (rad c g), dualWilsonOp R χ.1 := by
    rw [hmain]
    unfold dualWilsonOp
    rw [← Matrix.sum_mul, ← Matrix.smul_mul]
    congr 1
    ext x y
    simp only [Matrix.smul_apply, Matrix.sum_apply, subspaceHolProj, Matrix.diagonal_apply, smul_eq_mul]
    by_cases hxy : x = y
    · subst hxy
      simp only [ite_true]
      rw [sum_orthSubspace_charSign]
      unfold fluxCompleteIndex
      split_ifs <;> simp
    · simp [hxy]
  exact ⟨hmain, hclif, hwilson⟩

/-- **THEOREM 5A.2 — EXACT 3-COBOUNDARY GAUGE INVARIANCE OF MICROSCOPIC LATTICE GAUGING:**
Shifting the bulk 3-cocycle `c ↦ mulCoboundary c b` leaves `D_{G, ρ → G} Dᴴ` 100% identical for
every chain length `L ≥ 1`, every matter rep `R`, and any irreducible realizations `ρ, ρ'`. -/
theorem stage5A_anomalous_gauging_gauge_invariant
    {n m : ℕ} {α ι₁ ι₂ : Type} [Fintype α] [DecidableEq α]
    [Fintype ι₁] [DecidableEq ι₁] [Nonempty ι₁]
    [Fintype ι₂] [DecidableEq ι₂] [Nonempty ι₂]
    (c : NormalizedCocycle3 n) (b : NormalizedCochain2 n) (g : ElemAb2 n)
    (ρ : ProjRep c g ι₁) (hIrr : IsIrreducible c ρ)
    (ρ' : ProjRep (mulCoboundary c b) g ι₂) (hIrr' : IsIrreducible (mulCoboundary c b) ρ')
    (R : AddLocalUnitaryRep n α m) :
    dualityAnomalous (mulCoboundary c b) g ρ' R * (dualityAnomalous (mulCoboundary c b) g ρ' R)ᴴ =
      dualityAnomalous c g ρ R * (dualityAnomalous c g ρ R)ᴴ := by
  -- Use `stage5A_anomalous_gauging_eq_fluxCompleteIndex_proj` via the direct radical proof
  have h1 : dualityAnomalous c g ρ R * (dualityAnomalous c g ρ R)ᴴ =
      (fluxCompleteIndex c g : ℂ) • (subspaceHolProj (rad c g) * addPGauss R) := by
    unfold dualityAnomalous
    rw [addDualityOp_mul_conjTranspose, ← Matrix.smul_mul]
    congr 1; ext x y
    simp only [projRepToAdd, Matrix.smul_apply, subspaceHolProj, Matrix.diagonal_apply, smul_eq_mul]
    by_cases hxy : x = y
    · subst hxy; simp only [ite_true]
      by_cases hw : addHolonomy x.2 ∈ rad c g
      · simp only [hw, ite_true, mul_one]
        obtain ⟨lam, hlamu, _, htr⟩ := projChar_on_rad c ρ hIrr _ hw
        have hidx := (irred_carrier_index_eq_fluxCompleteIndex c ρ hIrr).2.1
        have hsq : (Fintype.card ι₁ : ℂ) * (Fintype.card ι₁ : ℂ) = (fluxCompleteIndex c g : ℂ) := by
          have h' : ((Fintype.card ι₁ : ℝ) ^ 2 : ℂ) = (fluxCompleteIndex c g : ℂ) := by exact_mod_cast hidx
          simpa [sq] using h'
        change star (projChar c ρ _) * projChar c ρ _ = _
        rw [htr, star_mul]
        calc star lam * star (Fintype.card ι₁ : ℂ) * ((Fintype.card ι₁ : ℂ) * lam)
            = (lam * star lam) * ((Fintype.card ι₁ : ℂ) * (Fintype.card ι₁ : ℂ)) := by simp; ring
          _ = (fluxCompleteIndex c g : ℂ) := by rw [hlamu, one_mul, hsq]
      · simp only [hw, ite_false, mul_zero]
        have hz := projChar_eq_zero_of_not_mem_rad c ρ _ hw
        change star (projChar c ρ _) * projChar c ρ _ = 0
        rw [hz, star_zero, mul_zero]
    · simp [hxy]
  have h2 : dualityAnomalous (mulCoboundary c b) g ρ' R *
        (dualityAnomalous (mulCoboundary c b) g ρ' R)ᴴ =
      (fluxCompleteIndex (mulCoboundary c b) g : ℂ) •
        (subspaceHolProj (rad (mulCoboundary c b) g) * addPGauss R) := by
    unfold dualityAnomalous
    rw [addDualityOp_mul_conjTranspose, ← Matrix.smul_mul]
    congr 1; ext x y
    simp only [projRepToAdd, Matrix.smul_apply, subspaceHolProj, Matrix.diagonal_apply, smul_eq_mul]
    by_cases hxy : x = y
    · subst hxy; simp only [ite_true]
      by_cases hw : addHolonomy x.2 ∈ rad (mulCoboundary c b) g
      · simp only [hw, ite_true, mul_one]
        obtain ⟨lam, hlamu, _, htr⟩ := projChar_on_rad (mulCoboundary c b) ρ' hIrr' _ hw
        have hidx := (irred_carrier_index_eq_fluxCompleteIndex (mulCoboundary c b) ρ' hIrr').2.1
        have hsq : (Fintype.card ι₂ : ℂ) * (Fintype.card ι₂ : ℂ) =
            (fluxCompleteIndex (mulCoboundary c b) g : ℂ) := by
          have h' : ((Fintype.card ι₂ : ℝ) ^ 2 : ℂ) = (fluxCompleteIndex (mulCoboundary c b) g : ℂ) := by
            exact_mod_cast hidx
          simpa [sq] using h'
        change star (projChar (mulCoboundary c b) ρ' _) * projChar (mulCoboundary c b) ρ' _ = _
        rw [htr, star_mul]
        calc star lam * star (Fintype.card ι₂ : ℂ) * ((Fintype.card ι₂ : ℂ) * lam)
            = (lam * star lam) * ((Fintype.card ι₂ : ℂ) * (Fintype.card ι₂ : ℂ)) := by simp; ring
          _ = (fluxCompleteIndex (mulCoboundary c b) g : ℂ) := by rw [hlamu, one_mul, hsq]
      · simp only [hw, ite_false, mul_zero]
        have hz := projChar_eq_zero_of_not_mem_rad (mulCoboundary c b) ρ' _ hw
        change star (projChar (mulCoboundary c b) ρ' _) * projChar (mulCoboundary c b) ρ' _ = 0
        rw [hz, star_zero, mul_zero]
    · simp [hxy]
  rw [h1, h2, fluxCompleteIndex_gauge_invariant, rad_gauge_invariant]

/-- **THEOREM 5A.3 — SHARP QUANTIZED NON-INVERTIBILITY GAP (`1` vs `≥ 4`):**
- If flux `g` is anomaly-free (`∀ x y, B c g x y = 1`), then `fluxCompleteIndex c g = 1`,
  `rad c g = ⊤`, and `D_{G, ρ → G} Dᴴ = P_Gauss` (invertible on `ℋ̃`).
- If flux `g` is anomalous (`∃ x y, B c g x y = -1`), then `4 ≤ fluxCompleteIndex c g` and
  `D_{G, ρ → G} Dᴴ` annihilates every holonomy outside `rad c g` (strictly non-invertible). -/
theorem stage5A_sharp_noninvertibility_gap
    {n m : ℕ} {α ι : Type} [Fintype α] [DecidableEq α] [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (c : NormalizedCocycle3 n) (g : ElemAb2 n) (ρ : ProjRep c g ι) (hIrr : IsIrreducible c ρ)
    (R : AddLocalUnitaryRep n α m) :
    ((∀ x y : ElemAb2 n, B c g x y = 1) →
      fluxCompleteIndex c g = 1 ∧
      dualityAnomalous c g ρ R * (dualityAnomalous c g ρ R)ᴴ = addPGauss R) ∧
    ((∃ x y : ElemAb2 n, B c g x y = -1) ↔ 4 ≤ fluxCompleteIndex c g) := by
  refine ⟨?_, anomalous_flux_threshold_ge_four c g⟩
  intro hall
  have hidx1 : fluxCompleteIndex c g = 1 := (fluxCompleteIndex_eq_one_iff c g).mpr hall
  have htop : rad c g = ⊤ := by
    ext x; simp only [Submodule.mem_top, iff_true, mem_rad_iff]; exact hall x
  refine ⟨hidx1, ?_⟩
  have hEq : dualityAnomalous c g ρ R * (dualityAnomalous c g ρ R)ᴴ =
      (fluxCompleteIndex c g : ℂ) • (subspaceHolProj (rad c g) * addPGauss R) := by
    -- Reuse the exact diagonal identity
    unfold dualityAnomalous
    rw [addDualityOp_mul_conjTranspose, ← Matrix.smul_mul]
    congr 1; ext x y
    simp only [projRepToAdd, Matrix.smul_apply, subspaceHolProj, Matrix.diagonal_apply, smul_eq_mul]
    by_cases hxy : x = y
    · subst hxy; simp only [ite_true]
      have hw : addHolonomy x.2 ∈ rad c g := by rw [htop]; trivial
      simp only [hw, ite_true, mul_one]
      obtain ⟨lam, hlamu, _, htr⟩ := projChar_on_rad c ρ hIrr _ hw
      have hidx := (irred_carrier_index_eq_fluxCompleteIndex c ρ hIrr).2.1
      have hsq : (Fintype.card ι : ℂ) * (Fintype.card ι : ℂ) = (fluxCompleteIndex c g : ℂ) := by
        have h' : ((Fintype.card ι : ℝ) ^ 2 : ℂ) = (fluxCompleteIndex c g : ℂ) := by exact_mod_cast hidx
        simpa [sq] using h'
      change star (projChar c ρ _) * projChar c ρ _ = _
      rw [htr, star_mul]
      calc star lam * star (Fintype.card ι : ℂ) * ((Fintype.card ι : ℂ) * lam)
          = (lam * star lam) * ((Fintype.card ι : ℂ) * (Fintype.card ι : ℂ)) := by simp; ring
        _ = (fluxCompleteIndex c g : ℂ) := by rw [hlamu, one_mul, hsq]
    · simp [hxy]
  rw [hEq, hidx1, Complex.ofReal_one, one_smul, htop]
  have hsub1 : (subspaceHolProj (n := n) (m := m) (α := α) ⊤) = 1 := by
    ext x y; simp [subspaceHolProj, Matrix.diagonal_apply, Matrix.one_apply]
  rw [hsub1, Matrix.one_mul]

/-- Tensor product of two `AddUnitaryProjRep`s (realizing flux fusion `ρ_a ⊗ ρ_b`). -/
def addTensorProjRep {n : ℕ} {ι₁ ι₂ : Type} [Fintype ι₁] [DecidableEq ι₁] [Fintype ι₂] [DecidableEq ι₂]
    (ρ₁ : AddUnitaryProjRep n ι₁) (ρ₂ : AddUnitaryProjRep n ι₂) :
    AddUnitaryProjRep n (ι₁ × ι₂) where
  ψ := {
    val := fun x y => ρ₁.ψ.val x y * ρ₂.ψ.val x y
    unit_mod := fun x y => by
      rw [star_mul]
      calc (ρ₁.ψ.val x y * ρ₂.ψ.val x y) * (star (ρ₂.ψ.val x y) * star (ρ₁.ψ.val x y))
          = (ρ₁.ψ.val x y * star (ρ₁.ψ.val x y)) * (ρ₂.ψ.val x y * star (ρ₂.ψ.val x y)) := by ring
        _ = 1 := by rw [ρ₁.ψ.unit_mod, ρ₂.ψ.unit_mod, mul_one]
    zero_left := fun y => by rw [ρ₁.ψ.zero_left, ρ₂.ψ.zero_left, mul_one]
    zero_right := fun x => by rw [ρ₁.ψ.zero_right, ρ₂.ψ.zero_right, mul_one]
    cocycle := fun x y z => by
      calc (ρ₁.ψ.val y z * ρ₂.ψ.val y z) * (ρ₁.ψ.val x (y + z) * ρ₂.ψ.val x (y + z))
          = (ρ₁.ψ.val y z * ρ₁.ψ.val x (y + z)) * (ρ₂.ψ.val y z * ρ₂.ψ.val x (y + z)) := by ring
        _ = (ρ₁.ψ.val (x + y) z * ρ₁.ψ.val x y) * (ρ₂.ψ.val (x + y) z * ρ₂.ψ.val x y) := by
              rw [ρ₁.ψ.cocycle, ρ₂.ψ.cocycle]
        _ = (ρ₁.ψ.val (x + y) z * ρ₂.ψ.val (x + y) z) * (ρ₁.ψ.val x y * ρ₂.ψ.val x y) := by ring
  }
  U x := Matrix.of fun p q => ρ₁.U x p.1 q.1 * ρ₂.U x p.2 q.2
  unitary x := by
    ext ⟨i₁, i₂⟩ ⟨j₁, j₂⟩
    rw [Matrix.mul_apply, Fintype.sum_prod_type]
    simp only [Matrix.conjTranspose_apply, Matrix.of_apply, Matrix.one_apply, Prod.mk.injEq, star_mul]
    calc ∑ a : ι₁, ∑ b : ι₂, ρ₁.U x i₁ a * ρ₂.U x i₂ b * (star (ρ₂.U x j₂ b) * star (ρ₁.U x j₁ a))
        = (∑ a : ι₁, ρ₁.U x i₁ a * star (ρ₁.U x j₁ a)) *
          (∑ b : ι₂, ρ₂.U x i₂ b * star (ρ₂.U x j₂ b)) := by
            rw [Finset.sum_mul_sum]
            refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => by ring
      _ = ((ρ₁.U x * (ρ₁.U x)ᴴ) i₁ j₁) * ((ρ₂.U x * (ρ₂.U x)ᴴ) i₂ j₂) := rfl
      _ = (if i₁ = j₁ then 1 else 0) * (if i₂ = j₂ then 1 else 0) := by
            rw [ρ₁.unitary, ρ₂.unitary]; simp [Matrix.one_apply]
      _ = if i₁ = j₁ ∧ i₂ = j₂ then 1 else 0 := by split_ifs <;> simp_all
  map_zero := by
    ext ⟨i₁, i₂⟩ ⟨j₁, j₂⟩
    simp only [Matrix.of_apply, ρ₁.map_zero, ρ₂.map_zero, Matrix.one_apply, Prod.mk.injEq]
    split_ifs <;> simp_all
  map_add x y := by
    ext ⟨i₁, i₂⟩ ⟨j₁, j₂⟩
    rw [Matrix.mul_apply, Fintype.sum_prod_type]
    simp only [Matrix.smul_apply, Matrix.of_apply, smul_eq_mul]
    calc ∑ a : ι₁, ∑ b : ι₂, ρ₁.U x i₁ a * ρ₂.U x i₂ b * (ρ₁.U y a j₁ * ρ₂.U y b j₂)
        = (∑ a : ι₁, ρ₁.U x i₁ a * ρ₁.U y a j₁) * (∑ b : ι₂, ρ₂.U x i₂ b * ρ₂.U y b j₂) := by
            rw [Finset.sum_mul_sum]
            refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => by ring
      _ = ((ρ₁.U x * ρ₁.U y) i₁ j₁) * ((ρ₂.U x * ρ₂.U y) i₂ j₂) := rfl
      _ = (ρ₁.ψ.val x y * ρ₁.U (x + y) i₁ j₁) * (ρ₂.ψ.val x y * ρ₂.U (x + y) i₂ j₂) := by
            rw [ρ₁.map_add, ρ₂.map_add]; rfl
      _ = ρ₁.ψ.val x y * ρ₂.ψ.val x y * (ρ₁.U (x + y) i₁ j₁ * ρ₂.U (x + y) i₂ j₂) := by ring

/-- **THEOREM 5A.4 — EXACT FLUX-FUSION MULTIPLICATIVE HOMOMORPHISM:**
Fusing two anomalous irreducible flux representations `ρ_a` (flux `g`) and `ρ_b` (flux `h`)
maps DIRECTLY to matrix multiplication of their microscopic lattice gauging operators at EVERY
chain length `L = m + 1 ≥ 1` and EVERY local unitary rep `R`:
  `D_{ρ_a ⊗ ρ_b} Dᴴ = (D_{ρ_a} Dᴴ) * (D_{ρ_b} Dᴴ)`
  `                 = (fluxCompleteIndex c g * fluxCompleteIndex c h) • (subspaceHolProj (rad c g ⊓ rad c h) * P_Gauss)`. -/
theorem stage5A_flux_fusion_gauging_homomorphism
    {n m : ℕ} {α ι₁ ι₂ : Type} [Fintype α] [DecidableEq α]
    [Fintype ι₁] [DecidableEq ι₁] [Nonempty ι₁]
    [Fintype ι₂] [DecidableEq ι₂] [Nonempty ι₂]
    (c : NormalizedCocycle3 n) (g h : ElemAb2 n)
    (ρ₁ : ProjRep c g ι₁) (hIrr₁ : IsIrreducible c ρ₁)
    (ρ₂ : ProjRep c h ι₂) (hIrr₂ : IsIrreducible c ρ₂)
    (R : AddLocalUnitaryRep n α m) :
    let ρ₁₂ := addTensorProjRep (projRepToAdd c ρ₁) (projRepToAdd c ρ₂)
    addDualityOp ρ₁₂ R * (addDualityOp ρ₁₂ R)ᴴ =
      (dualityAnomalous c g ρ₁ R * (dualityAnomalous c g ρ₁ R)ᴴ) *
        (dualityAnomalous c h ρ₂ R * (dualityAnomalous c h ρ₂ R)ᴴ) ∧
    addDualityOp ρ₁₂ R * (addDualityOp ρ₁₂ R)ᴴ =
      (((fluxCompleteIndex c g * fluxCompleteIndex c h : ℝ) : ℂ) •
        subspaceHolProj (rad c g ⊓ rad c h)) * addPGauss R := by
  intro ρ₁₂
  have htr_tens : ∀ w : ElemAb2 n,
      (ρ₁₂.U w).trace = (ρ₁.U w).trace * (ρ₂.U w).trace := fun w => by
    simp only [ρ₁₂, addTensorProjRep, projRepToAdd, Matrix.trace, Matrix.diag, Matrix.of_apply,
      Fintype.sum_prod_type]
    rw [Finset.sum_mul_sum]
  have hchar_sq : ∀ {f : ElemAb2 n} {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι]
      (ρ : ProjRep c f ι), IsIrreducible c ρ → ∀ w : ElemAb2 n,
      star (ρ.U w).trace * (ρ.U w).trace =
        if w ∈ rad c f then (fluxCompleteIndex c f : ℂ) else 0 := by
    intro f ι _ _ _ ρ hIrr w
    by_cases hw : w ∈ rad c f
    · simp only [hw, ite_true]
      obtain ⟨lam, hlamu, _, htr⟩ := projChar_on_rad c ρ hIrr w hw
      have hidx := (irred_carrier_index_eq_fluxCompleteIndex c ρ hIrr).2.1
      have hsq : (Fintype.card ι : ℂ) * (Fintype.card ι : ℂ) = (fluxCompleteIndex c f : ℂ) := by
        have h' : ((Fintype.card ι : ℝ) ^ 2 : ℂ) = (fluxCompleteIndex c f : ℂ) := by exact_mod_cast hidx
        simpa [sq] using h'
      change star (projChar c ρ w) * projChar c ρ w = _
      rw [htr, star_mul]
      calc star lam * star (Fintype.card ι : ℂ) * ((Fintype.card ι : ℂ) * lam)
          = (lam * star lam) * ((Fintype.card ι : ℂ) * (Fintype.card ι : ℂ)) := by simp; ring
        _ = (fluxCompleteIndex c f : ℂ) := by rw [hlamu, one_mul, hsq]
    · simp only [hw, ite_false]
      have hz := projChar_eq_zero_of_not_mem_rad c ρ w hw
      change star (projChar c ρ w) * projChar c ρ w = 0
      rw [hz, star_zero, mul_zero]
  have hLHS : addDualityOp ρ₁₂ R * (addDualityOp ρ₁₂ R)ᴴ =
      (((fluxCompleteIndex c g * fluxCompleteIndex c h : ℝ) : ℂ) •
        subspaceHolProj (rad c g ⊓ rad c h)) * addPGauss R := by
    rw [addDualityOp_mul_conjTranspose]
    congr 1
    ext x y
    simp only [Matrix.smul_apply, subspaceHolProj, Matrix.diagonal_apply, smul_eq_mul]
    by_cases hxy : x = y
    · subst hxy
      simp only [ite_true, htr_tens, star_mul, Submodule.mem_inf]
      calc star (ρ₂.U (addHolonomy x.2)).trace * star (ρ₁.U (addHolonomy x.2)).trace *
            ((ρ₁.U (addHolonomy x.2)).trace * (ρ₂.U (addHolonomy x.2)).trace)
          = (star (ρ₁.U (addHolonomy x.2)).trace * (ρ₁.U (addHolonomy x.2)).trace) *
            (star (ρ₂.U (addHolonomy x.2)).trace * (ρ₂.U (addHolonomy x.2)).trace) := by ring
        _ = (if addHolonomy x.2 ∈ rad c g then (fluxCompleteIndex c g : ℂ) else 0) *
            (if addHolonomy x.2 ∈ rad c h then (fluxCompleteIndex c h : ℂ) else 0) := by
              rw [hchar_sq ρ₁ hIrr₁, hchar_sq ρ₂ hIrr₂]
        _ = ((fluxCompleteIndex c g * fluxCompleteIndex c h : ℝ) : ℂ) *
            if addHolonomy x.2 ∈ rad c g ∧ addHolonomy x.2 ∈ rad c h then 1 else 0 := by
              by_cases hg : addHolonomy x.2 ∈ rad c g <;> by_cases hh : addHolonomy x.2 ∈ rad c h <;>
                simp [hg, hh]
    · simp [hxy]
  have hcomm_rad : ∀ S : Submodule (ZMod 2) (ElemAb2 n),
      addPGauss R * subspaceHolProj (m := m) (α := α) S =
        subspaceHolProj (m := m) (α := α) S * addPGauss R := fun S => by
    unfold addPGauss subspaceHolProj
    rw [Matrix.smul_mul, Matrix.mul_smul, Matrix.sum_mul, Matrix.mul_sum]
    congr 1
    exact Finset.sum_congr rfl fun k _ => addGaussOp_comm_holDiag R (fun w => if w ∈ S then 1 else 0) k
  have h1 : dualityAnomalous c g ρ₁ R * (dualityAnomalous c g ρ₁ R)ᴴ =
      ((fluxCompleteIndex c g : ℂ) • subspaceHolProj (rad c g)) * addPGauss R := by
    unfold dualityAnomalous; rw [addDualityOp_mul_conjTranspose]
    congr 1; ext x y
    simp only [projRepToAdd, Matrix.smul_apply, subspaceHolProj, Matrix.diagonal_apply, smul_eq_mul]
    by_cases hxy : x = y
    · subst hxy; simp only [ite_true, hchar_sq ρ₁ hIrr₁]; split_ifs <;> ring
    · simp [hxy]
  have h2 : dualityAnomalous c h ρ₂ R * (dualityAnomalous c h ρ₂ R)ᴴ =
      ((fluxCompleteIndex c h : ℂ) • subspaceHolProj (rad c h)) * addPGauss R := by
    unfold dualityAnomalous; rw [addDualityOp_mul_conjTranspose]
    congr 1; ext x y
    simp only [projRepToAdd, Matrix.smul_apply, subspaceHolProj, Matrix.diagonal_apply, smul_eq_mul]
    by_cases hxy : x = y
    · subst hxy; simp only [ite_true, hchar_sq ρ₂ hIrr₂]; split_ifs <;> ring
    · simp [hxy]
  have hprod_rad : subspaceHolProj (m := m) (α := α) (rad c g) *
      subspaceHolProj (m := m) (α := α) (rad c h) =
      subspaceHolProj (m := m) (α := α) (rad c g ⊓ rad c h) := by
    ext x y
    simp only [subspaceHolProj, Matrix.diagonal_mul_diagonal, Matrix.diagonal_apply, Submodule.mem_inf]
    by_cases hxy : x = y
    · subst hxy; simp only [ite_true]; split_ifs <;> simp_all
    · simp [hxy]
  refine ⟨?_, hLHS⟩
  rw [hLHS, h1, h2]
  calc (((fluxCompleteIndex c g * fluxCompleteIndex c h : ℝ) : ℂ) •
          subspaceHolProj (rad c g ⊓ rad c h)) * addPGauss R
      = ((fluxCompleteIndex c g : ℂ) * (fluxCompleteIndex c h : ℂ)) •
          (subspaceHolProj (rad c g) * subspaceHolProj (rad c h) *
            (addPGauss R * addPGauss R)) := by
            rw [hprod_rad, addPGauss_idem, Complex.ofReal_mul, Matrix.smul_mul]
    _ = ((fluxCompleteIndex c g : ℂ) • subspaceHolProj (rad c g) * addPGauss R) *
        ((fluxCompleteIndex c h : ℂ) • subspaceHolProj (rad c h) * addPGauss R) := by
            simp only [Matrix.smul_mul, Matrix.mul_smul, smul_smul, Matrix.mul_assoc]
            rw [← Matrix.mul_assoc (addPGauss R), hcomm_rad (rad c h), Matrix.mul_assoc,
              mul_comm (fluxCompleteIndex c g : ℂ)]

/-- **THEOREM 5A.5 — EXPLICIT TYPE-III `(ℤ/2)³` ANOMALY WITNESS & EXACT 1-BIT RECOVERY:**
At flux `e₀ = (1, 0, 0)` in `G = (ℤ/2)³`:
- `trivialCocycle3 3` yields `fluxCompleteIndex = 1` and invertible `D Dᴴ = P_Gauss`.
- `typeIIICocycle3` yields `fluxCompleteIndex = 4`, `rad = span {e₀}`, and non-invertible
  `D Dᴴ = 4 • (subspaceHolProj (span {e₀}) * P_Gauss)` (sum of 4 dual Wilson loops).
- Certified exact 1-bit recovery separating `trivialCocycle3 3` from `typeIIICocycle3` via
  `Obelisk.recovery_iff_constant_on_fibres`. -/
theorem stage5A_typeIII_z2_cubed_witness_and_recovery
    {m : ℕ} {α ι₀ ι₁ : Type} [Fintype α] [DecidableEq α]
    [Fintype ι₀] [DecidableEq ι₀] [Nonempty ι₀]
    [Fintype ι₁] [DecidableEq ι₁] [Nonempty ι₁]
    (ρ₀ : ProjRep (trivialCocycle3 3) (Pi.single 0 1) ι₀) (hIrr₀ : IsIrreducible (trivialCocycle3 3) ρ₀)
    (ρ₁ : ProjRep typeIIICocycle3 (Pi.single 0 1) ι₁) (hIrr₁ : IsIrreducible typeIIICocycle3 ρ₁)
    (R : AddLocalUnitaryRep 3 α m) :
    let e₀ : ElemAb2 3 := Pi.single 0 1
    let idxRec : Bool → ℝ := fun b =>
      if b then fluxCompleteIndex (trivialCocycle3 3) e₀ else fluxCompleteIndex typeIIICocycle3 e₀
    dualityAnomalous (trivialCocycle3 3) e₀ ρ₀ R * (dualityAnomalous (trivialCocycle3 3) e₀ ρ₀ R)ᴴ =
      addPGauss R ∧
    dualityAnomalous typeIIICocycle3 e₀ ρ₁ R * (dualityAnomalous typeIIICocycle3 e₀ ρ₁ R)ᴴ =
      (4 : ℂ) • (subspaceHolProj (Submodule.span (ZMod 2) ({e₀} : Set (ElemAb2 3))) * addPGauss R) ∧
    (idxRec true = 1 ∧ idxRec false = 4) ∧
    (∃ decode : {p // ∃ b : Bool, idxRec b = p} → Bool, ∀ b, decode ⟨idxRec b, b, rfl⟩ = b) := by
  intro e₀ idxRec
  have hT3 := typeIIICocycle3_anomalous_flux_index_eq_four
  have htriv : dualityAnomalous (trivialCocycle3 3) e₀ ρ₀ R *
      (dualityAnomalous (trivialCocycle3 3) e₀ ρ₀ R)ᴴ = addPGauss R :=
    ((stage5A_sharp_noninvertibility_gap (trivialCocycle3 3) e₀ ρ₀ hIrr₀ R).1
      (fun x y => by simp [B, alpha, trivialCocycle3])).2
  have hanom : dualityAnomalous typeIIICocycle3 e₀ ρ₁ R *
      (dualityAnomalous typeIIICocycle3 e₀ ρ₁ R)ᴴ =
      (4 : ℂ) • (subspaceHolProj (Submodule.span (ZMod 2) ({e₀} : Set (ElemAb2 3))) * addPGauss R) := by
    have hEq : dualityAnomalous typeIIICocycle3 e₀ ρ₁ R *
        (dualityAnomalous typeIIICocycle3 e₀ ρ₁ R)ᴴ =
        (fluxCompleteIndex typeIIICocycle3 e₀ : ℂ) • (subspaceHolProj (rad typeIIICocycle3 e₀) * addPGauss R) := by
      unfold dualityAnomalous
      rw [addDualityOp_mul_conjTranspose, ← Matrix.smul_mul]
      congr 1; ext x y
      simp only [projRepToAdd, Matrix.smul_apply, subspaceHolProj, Matrix.diagonal_apply, smul_eq_mul]
      by_cases hxy : x = y
      · subst hxy; simp only [ite_true]
        by_cases hw : addHolonomy x.2 ∈ rad typeIIICocycle3 e₀
        · simp only [hw, ite_true, mul_one]
          obtain ⟨lam, hlamu, _, htr⟩ := projChar_on_rad typeIIICocycle3 ρ₁ hIrr₁ _ hw
          have hidx := (irred_carrier_index_eq_fluxCompleteIndex typeIIICocycle3 ρ₁ hIrr₁).2.1
          have hsq : (Fintype.card ι₁ : ℂ) * (Fintype.card ι₁ : ℂ) =
              (fluxCompleteIndex typeIIICocycle3 e₀ : ℂ) := by
            have h' : ((Fintype.card ι₁ : ℝ) ^ 2 : ℂ) = (fluxCompleteIndex typeIIICocycle3 e₀ : ℂ) := by
              exact_mod_cast hidx
            simpa [sq] using h'
          change star (projChar typeIIICocycle3 ρ₁ _) * projChar typeIIICocycle3 ρ₁ _ = _
          rw [htr, star_mul]
          calc star lam * star (Fintype.card ι₁ : ℂ) * ((Fintype.card ι₁ : ℂ) * lam)
              = (lam * star lam) * ((Fintype.card ι₁ : ℂ) * (Fintype.card ι₁ : ℂ)) := by simp; ring
            _ = (fluxCompleteIndex typeIIICocycle3 e₀ : ℂ) := by rw [hlamu, one_mul, hsq]
        · simp only [hw, ite_false, mul_zero]
          have hz := projChar_eq_zero_of_not_mem_rad typeIIICocycle3 ρ₁ _ hw
          change star (projChar typeIIICocycle3 ρ₁ _) * projChar typeIIICocycle3 ρ₁ _ = 0
          rw [hz, star_zero, mul_zero]
      · simp [hxy]
    rw [hEq, hT3.2.2.2.1, hT3.2.1]
    norm_num
    rfl
  have hT3_4 : fluxCompleteIndex typeIIICocycle3 e₀ = 4 := hT3.2.2.2.1
  have hT3_1 : fluxCompleteIndex (trivialCocycle3 3) e₀ = 1 := hT3.2.2.2.2
  refine ⟨htriv, hanom, ⟨hT3_1, hT3_4⟩, ?_⟩
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro b₁ b₂ heq
  cases b₁ <;> cases b₂
  · rfl
  · dsimp only [idxRec] at heq; rw [hT3_4, hT3_1] at heq; norm_num at heq
  · dsimp only [idxRec] at heq; rw [hT3_4, hT3_1] at heq; norm_num at heq
  · rfl

end Stage5AGrandUnification

/-! ## 3. Stage 5B: Total Blindness of Stages 0–5A to `C76 ∈ H⁴(Q₈ × ℤ/2, U(1))` & Irreducible Coset Repair -/

section Stage5BC76Unification

open C76Gauging
open ObeliskV6.Bridges ObeliskV6.Cited.PointedMorita
open QuaternionFourClass (gmul tt univ)

/-- **THEOREM 5B.1 — COMPLETE STAGE 5B GRAND UNIFICATION (`G₁₆ = Q₈ × ℤ/2`, `zero` vs `C76`):**
1. **Total Proper-Subgroup Blindness (Stages 1–4):** Every one of the 18 proper subgroups
   `A ⊊ G₁₆` (`11` Abelian of order `≤ 4`, `4` non-Abelian `Q₈` graphs, `3` Abelian `ℤ₄ × ℤ₂` axes)
   is completely unobstructed (`TrivialOn gmul A (bulk s)`) for BOTH `s = 0` (`zero`) and `s = 1` (`C76`).
2. **Total Stage-5A Operational Flux-Gauging Blindness:** For EVERY homomorphism
   `f : ElemAb2 n → G₁₆`, EVERY `g : G₁₆`, EVERY `h : ElemAb2 n`, EVERY chain length `L = m + 1 ≥ 1`,
   and EVERY local unitary matter rep `R`, the slanted 3-cocycle of `C76` along `(g, f)` is realized by
   `w = trivialCocycle3 n` whose Stage-5A microscopic gauging operator collapses to `1 · P_Gauss`
   (`fluxCompleteIndex w h = 1`).
3. **Total Stage-4 Double-Slant Commutator Blindness:** `readClass 0 = readClass 1` (every double
   slant `two C76 g h` is an exact 2-coboundary, so every projective commutator `β ≡ +1`).
4. **Formal Obelisk Impossibility Lower Bound (`Obelisk.recovery_iff_constant_on_fibres`):**
   NO decoder on the combined `(all 18 proper-subgroup trivialities, all double-slant classes)` record
   can distinguish `zero` from `C76` (`¬ ∃ decode`).
5. **Exact 1-Bit Irreducible Full-Group Coset Repairs (`Obelisk.recovery_iff_constant_on_fibres`):**
   - On any of the `4` non-Abelian maximal `Q₈` subgroups `graph i`: `CosetLoops.Exact` separates
     `zero` (`0 mod 1`) from `C76` (`4/8 mod 1`), and `CosetTransport` separates dihedral `D` from
     quaternion `H`.
   - On any of the `3` Abelian maximal `ℤ₄ × ℤ₂` subgroups `axis j`: `CosetSquare.Trivial` separates
     `zero` (`s = 0`) from `C76` (`s = 1`).
   - Uniqueness (`C76Gauging.blind_dichotomy`): `C76` is the UNIQUE nontrivial Abelian-blind 4-cocycle
     class on `G₁₆`. -/
theorem stage5B_c76_total_blindness_and_irreducible_repair
    (i : Fin 4) (j : Fin 3) (l : Fin 3) (ψ : CosetLoops.Phase) (x y z r : Int) :
    let recBlind : Fin 2 → Prop × (G16 → G16 → Prop) :=
      fun s => ((∀ A : G16 → Bool, Sub A → A ≠ univ → TrivialOn gmul A (bulk s)), readClass s)
    let loopProbe : Fin 2 → Prop :=
      fun s => CosetLoops.Exact (CosetLoops.loop (bulk s) ψ i tt)
    let squareProbe : Fin 2 → Prop :=
      fun s => CosetSquare.Trivial (CosetSquare.output j s x y z r)
    -- (1) Exact collision on the full Stage 0–5A blind record (all 18 proper subgroups + all double slants)
    recBlind 0 = recBlind 1 ∧
    -- (2) Every (ℤ/2)^n Stage-5A transgressed gauging operator on C76 collapses to invertible P_Gauss (index 1)
    (∀ {n m : ℕ} {α ι : Type} [Fintype α] [DecidableEq α] [Fintype ι] [DecidableEq ι] [Nonempty ι]
       (f : ElemAb2 n → G16), f 0 = 0 → (∀ a b, f (a + b) = gmul (f a) (f b)) →
       ∀ (g : G16) (h : ElemAb2 n),
         ∃ w : NormalizedCocycle3 n,
           (∀ a b d, w.ω a b d = Complex.exp (2 * Real.pi * Complex.I *
             (slant C76 g (f a) (f b) (f d) : ℂ))) ∧
           fluxCompleteIndex w h = 1 ∧
           ∀ (ρ : ProjRep w h ι), IsIrreducible w ρ → ∀ (R : AddLocalUnitaryRep n α m),
             dualityAnomalous w h ρ R * (dualityAnomalous w h ρ R)ᴴ = addPGauss R) ∧
    -- (3) Formal impossibility lower bound via Obelisk.recovery_iff_constant_on_fibres
    ¬ (∃ decode : {p // ∃ s : Fin 2, recBlind s = p} → Fin 2, ∀ s, decode ⟨recBlind s, s, rfl⟩ = s) ∧
    -- (4) Exact 1-bit CosetLoops repair (Q₈ maximal subgroups) + CosetTransport D vs H separation
    (∃ decode : {p // ∃ s : Fin 2, (recBlind s, loopProbe s) = p} → Fin 2,
        ∀ s, decode ⟨(recBlind s, loopProbe s), s, rfl⟩ = s) ∧
    ((∃ A, CosetTransport.Decorates GluingRecovery.zero tt i l A ∧
        CosetTransport.Table A Obelisk.Readings.ClosureMemory.D ∧
        ¬ CosetTransport.Table A Obelisk.Readings.ClosureMemory.H) ∧
     (∃ A, CosetTransport.Decorates C76 tt i l A ∧
        CosetTransport.Table A Obelisk.Readings.ClosureMemory.H ∧
        ¬ CosetTransport.Table A Obelisk.Readings.ClosureMemory.D)) ∧
    -- (5) Exact 1-bit CosetSquare repair (ℤ₄ × ℤ₂ maximal subgroups)
    (∃ decode : {p // ∃ s : Fin 2, (recBlind s, squareProbe s) = p} → Fin 2,
        ∀ s, decode ⟨(recBlind s, squareProbe s), s, rfl⟩ = s) ∧
    -- (6) Uniqueness of C76 among all Abelian-blind 4-cocycles on G₁₆
    (∀ f : GluingRecovery.Bulk, CocycleQZ gmul f → (∀ A, Abelian A → TrivialOn gmul A f) →
        TrivialOn gmul univ f ∨ GluingRecovery.Matches f C76) := by
  intro recBlind loopProbe squareProbe
  have hblind0 : ∀ A : G16 → Bool, Sub A → A ≠ univ → TrivialOn gmul A (bulk 0) := by
    intro A _ _
    refine ⟨fun _ _ _ => 0, fun _ _ _ _ _ _ _ _ => ?_⟩
    simp only [bulk, ite_true, GluingRecovery.zero, cob3, sub_self, add_zero]
    exact ⟨0, rfl⟩
  have hblind1 : ∀ A : G16 → Bool, Sub A → A ≠ univ → TrivialOn gmul A (bulk 1) := by
    intro A hS hne
    simpa [bulk] using proper_blind A hS hne
  have hcoll : recBlind 0 = recBlind 1 := by
    apply Prod.ext
    · exact propext ⟨fun _ => hblind1, fun _ => hblind0⟩
    · exact C76Gauging.collision
  refine ⟨hcoll, ?_, ?_, ?_, C76Gauging.transport i l, ?_, C76Gauging.blind_dichotomy⟩
  · -- (2) Stage-5A operational flux gauging collapse on C76
    intro n m α ι _ _ _ _ _ f hf0 hfhom g h
    obtain ⟨_, w, hw_exp, hw_idx⟩ := C76Gauging.operational f hf0 hfhom g h
    refine ⟨w, hw_exp, hw_idx, fun ρ hIrr R => ?_⟩
    have hall : ∀ a b : ElemAb2 n, B w h a b = 1 := (fluxCompleteIndex_eq_one_iff w h).mp hw_idx
    exact ((stage5A_sharp_noninvertibility_gap w h ρ hIrr R).1 hall).2
  · -- (3) Impossibility lower bound via Obelisk.recovery_iff_constant_on_fibres
    rw [Obelisk.recovery_iff_constant_on_fibres]
    intro hrec
    exact (by decide +kernel : (0 : Fin 2) ≠ 1) (hrec 0 1 hcoll)
  · -- (4) Exact 1-bit CosetLoops repair via Obelisk.recovery_iff_constant_on_fibres
    rw [Obelisk.recovery_iff_constant_on_fibres]
    intro s₁ s₂ heq
    have hp := congrArg Prod.snd heq
    have hiff : ∀ s : Fin 2, loopProbe s ↔ s = 0 := fun s => by
      by_cases hs : s = 0
      · subst hs; simp only [loopProbe, bulk, ite_true, iff_true]; exact (C76Gauging.quaternion i ψ).1
      · have hs1 : s = 1 := by omega
        subst hs1
        simp only [loopProbe, bulk, show (1 : Fin 2) ≠ 0 by decide +kernel, ite_false, iff_false]
        exact (C76Gauging.quaternion i ψ).2.2.2.2
    have h12 : (s₁ = 0) ↔ (s₂ = 0) := by
      rw [← hiff s₁, ← hiff s₂]; exact Iff.of_eq hp
    omega
  · -- (5) Exact 1-bit CosetSquare repair via Obelisk.recovery_iff_constant_on_fibres
    rw [Obelisk.recovery_iff_constant_on_fibres]
    intro s₁ s₂ heq
    have hp := congrArg Prod.snd heq
    have hiff : ∀ s : Fin 2, squareProbe s ↔ s = 0 := fun s =>
      (C76Gauging.abelian_square j s x y z r).2
    have h12 : (s₁ = 0) ↔ (s₂ = 0) := by
      rw [← hiff s₁, ← hiff s₂]; exact Iff.of_eq hp
    omega

end Stage5BC76Unification

end

end TwistedGaugingStage5

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.Substrate.OperationalAnomalyDetection.fluxCompleteIndex_eq_clifford_completeIndex
#print axioms Obelisk.Substrate.OperationalAnomalyDetection.anomalous_flux_threshold_ge_four
#print axioms C76Gauging.C76GaugingSeparation
#print axioms TwistedGaugingStage5.omegaAddCov_cocycle
#print axioms TwistedGaugingStage5.addDualityOp_mul_conjTranspose
#print axioms TwistedGaugingStage5.stage5A_anomalous_gauging_eq_fluxCompleteIndex_proj
#print axioms TwistedGaugingStage5.stage5A_anomalous_gauging_gauge_invariant
#print axioms TwistedGaugingStage5.stage5A_sharp_noninvertibility_gap
#print axioms TwistedGaugingStage5.stage5A_flux_fusion_gauging_homomorphism
#print axioms TwistedGaugingStage5.stage5A_typeIII_z2_cubed_witness_and_recovery
#print axioms TwistedGaugingStage5.stage5B_c76_total_blindness_and_irreducible_repair


set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 8000

namespace Strips
-- Ring calculations on local tangles. No commutativity is assumed.
section Local
variable {A : Type} [Ring A]
def cross (e : A) := 1 - 4*e

theorem twice (e : A) (ee : e*e = 8*e) :
    cross e * cross e - 1 = 120*e := by
  unfold cross
  calc
    _ = 16*(e*e)-8*e := by noncomm_ring
    _ = _ := by rw [ee]; noncomm_ring

theorem braidDefect (e f : A) (ee : e*e = 8*e) (ff : f*f = 8*f)
    (ef : e*f*e = e) (fe : f*e*f = f) :
    cross e*cross f*cross e - cross f*cross e*cross f = 60*(e-f) := by
  unfold cross
  calc
    _ = -4*(e-f)+16*(e*e-f*f)-64*(e*f*e-f*e*f) := by noncomm_ring
    _ = _ := by rw [ee,ff,ef,fe]; noncomm_ring

theorem slideDefect (e f u v : A) (eu : e*u = 8*u) (fu : f*u = v) (ev : e*v = u) :
    cross e*(cross f*u) = -4*v - 15*u := by
  unfold cross
  simp only [sub_mul, one_mul, mul_assoc, fu, mul_sub, eu]
  have h : e*(4*v) = 4*u := by rw [← ev]; noncomm_ring
  rw [h]
  noncomm_ring

theorem distant (e f : A) (h : e*f = f*e) : cross e*cross f = cross f*cross e := by
  unfold cross
  calc
    _ = 1-4*(e+f)+16*(e*f) := by noncomm_ring
    _ = _ := by rw [h]; noncomm_ring

theorem localRules (h : (15:A) = 0) (e f u v : A)
    (ee : e*e = 8*e) (ff : f*f = 8*f) (ef : e*f*e = e) (fe : f*e*f = f)
    (eu : e*u = 8*u) (fu : f*u = v) (ev : e*v = u) :
    cross e*cross e = 1 ∧ cross e*cross f*cross e = cross f*cross e*cross f ∧
    cross e*(cross f*u) = -4*v ∧ cross e*u = -u := by
  have h30 : (30:A) = 0 := by rw [show (30:A) = 2*15 by norm_num,h,mul_zero]
  have h60 : (60:A) = 0 := by rw [show (60:A) = 4*15 by norm_num,h,mul_zero]
  have h120 : (120:A) = 0 := by rw [show (120:A) = 8*15 by norm_num,h,mul_zero]
  refine ⟨sub_eq_zero.mp ?_, sub_eq_zero.mp ?_, ?_, ?_⟩
  · rw [twice e ee,h120,zero_mul]
  · rw [braidDefect e f ee ff ef fe,h60,zero_mul]
  · rw [slideDefect e f u v eu fu ev,h,zero_mul,sub_zero]
  · unfold cross
    rw [sub_mul,one_mul,mul_assoc,eu]
    calc
      _ = -u - 30*u := by noncomm_ring
      _ = _ := by rw [h30,zero_mul,sub_zero]

theorem units : (4:ZMod 15)*4 = 1 ∧ (-4:ZMod 15)*(-4) = 1 ∧
    (8:ZMod 15)*2 = 1 := by decide +kernel
end Local
end Strips

namespace Repair
def amp (cs : List (Nat × Nat × Nat × Int)) (t : Bool) (i : Nat) : Int :=
  (cs.map fun (x,y,z,w) => w * (if t then (y.testBit i).toInt - (z.testBit i).toInt
     else (x.testBit i).toInt)).sum

def forward : List (Nat × Nat × Nat × Int) := [(40081181822374617099021967336663374689070242439363138860516168901269037707599555374943972238897031632417460497, 40081181822374617099021967336663374689070242439363138860516168901269037707599555374943972238897031632417460497, 0, 1), (467873717770909927225937361906576358238174036257157262963223761493412891528399479084949092282844727226662963, 467873717770909927225937361906576358238174036257157262963223761493412891528399479084949092282844727226662963, 0, 1), (31521244226479181998269340882408861073598956112800550109770033289869515669576056331294062807696987071840225545958195, 31521244226479181998269340882408861073598956112800550109770033289869515669576056331294062807696987071840225545958195, 0, -1), (155957905923636642408645787302192119412724678752385754321074587164470963842799826361649697427614909075554321, 155957905923636642408645787302192119412724678752385754321074587164470963842799826361649697427614909075554321, 0, -2), (31521203989339453700015599451795737108032147629833431994245418452626027236067384888938861502075050747193684052943377, 20973279232404436271222012805026907562589188697622155909613524095594113538900800127047800545199162604220539176493585, 10547924756935017428793586646768829545442958932211276084631894357031913697166584761891060956875888142973144876449792, 1)]
theorem forward_only : (∀ j : Fin 512, amp forward false j.val = 0) ∧
    amp forward true 19 ≠ 0 := by decide +kernel
#print axioms forward_only

def reverse : List (Nat × Nat × Nat × Int) := [(120243545467123851297065902009990124067210727318089416581548506703807113122798666124831916716691094897252381491, 120243545467123851297065902009990124067210727318089416581548506703807113122798666124831916716691094897252381491, 0, 1), (40081181822374617099021967336663374689070242439363138860516168901269037707599555374943972238897031632417460497, 40081181822374617099021967336663374689070242439363138860516168901269037707599555374943972238897031632417460497, 0, -1), (56294136361779, 56294136361779, 0, -1), (18764712120593, 18764712120593, 0, 2), (4345610440760506954909398999918083767803700784489097481003141478669208053956680326913724689, 4345610440760506954909398999918083767803700784489097481003141478669208053956680326913724689, 0, -1), (3689348814741910323, 3689348814741910323, 0, 2), (1229782938247303441, 1229782938247303441, 0, -4), (7880280995733428718604517472542373911629154589616807882214014640891879699261954887869202497757148530234969512162099, 427197407184182016455845923386447183835826707469592972418754324631315832348240282551824533369651, 7880280995733428718177320065358191895173308666230360698378187933422286726843200563237886665408908247683144978792448, -1), (2626760331911142906201505824180791303876384863205602627404671546963959899753984962623067499252382843411656504054033, 142399135728060672151948641128815727945275569156530990806251441543771944116080094183941511123217, 2626760331911142906059106688452730631724436222076786899459395977807428908947733521079295555136302749227714992930816, 1), (7880401239278895842455808020028722760992789436245626094504944483847406772728856181823109325861784286281229325775667, 7880401239278895842455808020028722760992789436245626094504944483847406772728856181823109325861784286281229325775667, 0, -1), (2626800413092965280818602673342907586997596478748542031501648161282468924242952060607703108620594762093743108591889, 2626800413092965280818602673342907586997596478748542031501648161282468924242952060607703108620594762093743108591889, 0, 1), (284798271456121344303897282257631455890551138313061981612502883087543888232158958584944774942993, 284798271456121344303897282257631455890551138313061981612502883087543888232158958584944774942993, 0, 2)]
theorem reverse_only : (∀ j : Fin 512, amp reverse true j.val = 0) ∧
    amp reverse false 81 ≠ 0 := by decide +kernel
#print axioms reverse_only

def square : List (Nat × Nat × Nat × Int) := [(31521123982933714874418050334922512224235321266171731897479103446913988596109155037340155979592351315793965732344627, 1708770073489744643542086601250289103966351713224841688736352784388609317956718325061385817174835, 31521123982933714872709280261432767580693234664921442793512751733689146907372802252951546661635632990732579915169792, -1), (7880280995733428718604517472542373911629154589616807882214014640891879699261954887869202497757148530234969512162099, 427197407184182016455845923386447183835826707469592972418754324631315832348240282551824533369651, 7880280995733428718177320065358191895173308666230360698378187933422286726843200563237886665408908247683144978792448, 1), (31521244226479181998269340882408861073598956112800550109770033289869515669576056331294062807696987071840225545958195, 31521244226479181998269340882408861073598956112800550109770033289869515669576056331294062807696987071840225545958195, 0, 1), (7880401239278895842455808020028722760992789436245626094504944483847406772728856181823109325861784286281229325775667, 7880401239278895842455808020028722760992789436245626094504944483847406772728856181823109325861784286281229325775667, 0, -1)]
theorem square_only : (∀ j : Fin 512, amp square false j.val = 0) ∧
    amp square true 80 ≠ 0 := by decide +kernel
#print axioms square_only
end Repair

namespace Strips
abbrev Row := Fin 512
def patterns : Array (Nat × Nat) :=
  #[(1,0),(2,0),(3,0),(4,0),(0,1),(0,3),(0,4),(1,1),(2,2),(4,4)]

theorem cover : ∀ i : Fin 10, ∀ u : Fin 5, u.val ≠ 0 →
    let (x,y) := patterns[i.val]!
    (u.val*x)%5 ≠ 0 ∨ (u.val*y)%5 ≠ 0 := by decide +kernel

-- The external sieve supplies either a common nonzero trit or the residue
-- pair at rows 1 and 65, up to a projective unit. Input amplitudes are
-- integers after removing nonzero common normalization.
structure Screen (a : Bool → Row → ℤ) : Prop where
  trit : (∃ j, a false j = a true j ∧ a false j % 3 ≠ 0) ∨
    ∃ i : Fin 10, ∃ u : Fin 5, u.val ≠ 0 ∧
      ∀ t, (a t 1 % 5).toNat = (u.val * (patterns[i.val]!).1)%5 ∧
        (a t 65 % 5).toNat = (u.val * (patterns[i.val]!).2)%5

theorem common {a : Bool → Row → ℤ} (h : Screen a) :
    ∃ j, ∀ t, a t j ≠ 0 := by
  rcases h.trit with ⟨j,e,x⟩ | ⟨i,u,hu,hh⟩
  · have v : a false j ≠ 0 := fun z => x (by rw [z]; rfl)
    exact ⟨j,fun t => by cases t; exact v; rw [← e]; exact v⟩
  · rcases cover i u hu with x|y
    · refine ⟨1,fun t z => x ?_⟩
      exact (hh t).1.symm.trans (by rw [z];rfl)
    · refine ⟨65,fun t z => y ?_⟩
      exact (hh t).2.symm.trans (by rw [z];rfl)

theorem outside {a : Bool → Row → ℤ} (h : Screen a) (t : Bool) :
    ¬ (∀ j, a t j = 0) := by
  obtain ⟨j,hj⟩ := common h
  exact fun v => hj t (v j)

-- The terminal effect can be pulled back through subunital instruments.
-- A first split into nonempty orthogonal sectors leaves a strict miss.
def Split (p : ℝ) : Prop := ∃ x y a : ℝ, 0 < x ∧ 0 < y ∧ x+y ≤ 1 ∧
    0 ≤ a ∧ a ≤ 1 ∧ p ≤ a*x+(1-a)*y

theorem splitStrict {p : ℝ} (h : Split p) : p < 1 := by
  obtain ⟨x,y,a,hx,hy,hl,ha,hb,hp⟩ := h
  have e : a*x+(1-a)*y ≤ max x y := by
    rcases le_total x y with m|m
    · rw [max_eq_right m]; nlinarith
    · rw [max_eq_left m]; nlinarith
  exact lt_of_le_of_lt (hp.trans e) (max_lt (by linarith) (by linarith))

-- An intact prefix either continues identically or has a first loss.
inductive Trace : (Bool → ℝ) → Prop where
  | close (p : ℝ) : Trace (fun _ => p)
  | reject (p : Bool → ℝ) (b : ℝ) (loss : b < 1) (sub : ∀ t, p t ≤ b) : Trace p
  | sectors (p : Bool → ℝ) (both : ∀ t, Split (p t)) : Trace p
  | pass {p : Bool → ℝ} (rest : Trace p) : Trace p

theorem missed {p : Bool → ℝ} (h : Trace p) (s t : Bool) :
    0 < 1-p s → 0 < 1-p t := by
  induction h with
  | close a => exact id
  | reject p b u h => intro _; linarith [h t]
  | sectors p e => intro _; linarith [splitStrict (e t)]
  | pass _ ih => exact ih

structure Trial where
  a : Bool → Row → ℤ
  sieve : Screen a
  p : Bool → ℝ
  trace : Trace p
  pool : ∀ t j, a t j ≠ 0 → 0 < p t
  bound : ∀ t, p t ≤ 1

def out (p : Trial) (t r : Bool) := if r then p.p t else 1-p.p t
theorem bit (p : Trial) (s t r : Bool) : 0 < out p s r → 0 < out p t r := by
  cases r
  · exact missed p.trace s t
  · obtain ⟨j,h⟩ := common p.sieve
    exact fun _ => p.pool t j (h t)

abbrev History := List (Trial × Bool)
def mass (t : Bool) : History → ℝ
  | [] => 1
  | (p,r)::h => out p t r * mass t h
theorem nn (p : Trial) (t r : Bool) : 0 ≤ out p t r := by
  cases r
  · exact sub_nonneg.mpr (p.bound t)
  · obtain ⟨j,h⟩ := common p.sieve
    exact (p.pool t j (h t)).le
theorem shared (s t : Bool) (w : History) : 0 < mass s w → 0 < mass t w := by
  induction w with
  | nil => exact id
  | cons a w h =>
    rcases a with ⟨p,r⟩
    simp only [mass]
    intro e
    have x := pos_of_mul_pos_right e (nn p s r)
    have y := pos_of_mul_pos_left e x.le
    exact mul_pos (bit p s t r y) (h x)
def read (w : {x : Bool × History // 0 < mass x.1 x.2}) := w.val.2
def goal (w : {x : Bool × History // 0 < mass x.1 x.2}) := w.val.1
theorem collision (w : History) (h : 0 < mass false w) :
    ¬ ∃ f : {y // ∃ x, read x = y} → Bool, ∀ x, f ⟨read x,x,rfl⟩ = goal x := by
  intro e
  exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres read goal).mp e
    ⟨(false,w),h⟩ ⟨(true,w),shared false true w h⟩ rfl)
theorem abstain (ans : History → Option Bool)
    (safe : ∀ w t r, 0 < mass t w → ans w = some r → r = t)
    (w : History) (u : Bool) (hw : 0 < mass u w) : ans w = none := by
  cases h : ans w with
  | none => rfl
  | some r => exact False.elim (Bool.false_ne_true
      ((safe w false r (shared u false w hw) h).symm.trans (safe w true r (shared u true w hw) h)))

def exampleTrial : Trial where
  a := fun _ j => if j.val &&& 146 = 0 then 1 else 0
  sieve := ⟨Or.inl ⟨0,rfl,by decide +kernel⟩⟩
  p := fun _ => 1
  trace := Trace.pass (Trace.pass (Trace.pass (Trace.close _)))
  pool := by intros;norm_num
  bound := by intros;norm_num

theorem nonempty : 0 < mass false [(exampleTrial,true)] := by
  norm_num [mass,out,exampleTrial]
end Strips
#print axioms Strips.twice
#print axioms Strips.braidDefect
#print axioms Strips.slideDefect
#print axioms Strips.distant
#print axioms Strips.localRules
#print axioms Strips.units
#print axioms Strips.cover
#print axioms Strips.common
#print axioms Strips.outside
#print axioms Strips.splitStrict
#print axioms Strips.missed
#print axioms Strips.bit
#print axioms Strips.nn
#print axioms Strips.shared
#print axioms Strips.collision
#print axioms Strips.abstain
#print axioms Strips.nonempty
namespace Endpoint
noncomputable section
open Module
abbrev K := ZMod 2
abbrev F := ZMod 3
abbrev Mat (m l : ℕ) := Matrix (Fin m) (Fin l) K
variable {m l : ℕ}

theorem nullity (a : Mat m l) :
    a.rank + finrank K (LinearMap.ker a.mulVecLin) = l := by
  have h := LinearMap.finrank_range_add_finrank_ker a.mulVecLin
  rw [finrank_fintype_fun_eq_card,Fintype.card_fin] at h
  exact h

def solutions (a : Mat m l) := Nat.card (LinearMap.ker a.mulVecLin)

theorem incidence (a : Mat m l) :
    solutions a * solutions a.transpose * 4^a.rank = 2^(l+m) := by
  have p := nullity a
  have q := nullity a.transpose
  rw [Matrix.rank_transpose] at q
  unfold solutions
  rw [Module.natCard_eq_pow_finrank (K := K) (V := ↥(LinearMap.ker a.mulVecLin)),Module.natCard_eq_pow_finrank (K := K) (V := ↥(LinearMap.ker a.transpose.mulVecLin))]
  rw [Nat.card_eq_fintype_card,ZMod.card,show (4:ℕ) = 2^2 by rfl,←pow_mul,←pow_add,←pow_add]
  congr 1
  omega

theorem signpow (n : ℕ) : (2:F)^n * 2^n = 1 := by
  rw [←mul_pow, show (2:F)*2=1 by decide +kernel, one_pow]

theorem resolved (a : Mat m l) :
    ((2 * 4^l * solutions a * solutions a.transpose : ℕ) : F) = 2^(1+m)*(-1)^l := by
  have h := congrArg (Nat.cast : ℕ → F) (incidence a)
  push_cast at h ⊢
  rw [show (4:F)=1 by decide +kernel,one_pow,mul_one] at h
  rw [show (4:F)=1 by decide +kernel,one_pow,mul_one,mul_assoc,h,pow_add,pow_add,pow_one]
  rw [show (-1:F)=2 by decide +kernel]
  ring

-- A leaf permits any binary incidence matrix with the actual number of components.
-- At a split, the alternate routing joins two loops or splits one into two.
inductive Routing (m : ℕ) : ℕ → ℕ → F → Prop
  | leaf {l : ℕ} (a : Mat m l) :
    Routing m l 0 ((2 * 4^l * solutions a * solutions a.transpose : ℕ) : F)
  | tile {l k n : ℕ} {x y : F} (flip : k = l+1 ∨ l = k+1)
      (straight : Routing m l n x) (bent : Routing m k n y) :
    Routing m l (n+1) (4*x-y)

theorem signed {n : ℕ} {z : F} (h : Routing m l n z) :
    z = 2^(1+m)*(-1)^l*2^n := by
  induction h with
  | leaf a => rw [resolved,pow_zero,mul_one]
  | @tile l k n x y hk _ _ hx hy =>
    have e : (-1:F)^k = -((-1:F)^l) := by
      rcases hk with rfl|rfl <;> simp [pow_succ]
    rw [hx,hy,e,pow_succ (2:F) n]
    rw [show (4:F)=1 by decide +kernel]
    ring

theorem live {n : ℕ} {z : F} (h : Routing m l n z) : z ≠ 0 := by
  rw [signed h]
  have e : (2:F) ≠ 0 := by decide +kernel
  exact mul_ne_zero (mul_ne_zero (pow_ne_zero _ e) (pow_ne_zero _ (neg_ne_zero.mpr one_ne_zero))) (pow_ne_zero _ e)

theorem shared_row {Ω : Type} [Fintype Ω] {n : ℕ} (a : Bool → Ω → ℤ)
    (common : ∀ i, a false i = a true i)
    (net : Routing m l n (∑ i, (a false i : F))) :
    ∃ i, ∀ t, a t i ≠ 0 := by
  obtain ⟨i,_,hi⟩ := Finset.exists_ne_zero_of_sum_ne_zero (live net)
  have hn : a false i ≠ 0 := fun h => hi (by rw [h,Int.cast_zero])
  refine ⟨i,?_⟩
  intro t
  cases t
  · exact hn
  · rw [←common]; exact hn

theorem inhabitedRouting (m : ℕ) :
    ∃ z, Routing m 2 1 z ∧ z ≠ 0 := by
  have e := Routing.tile (m:=m) (l:=2) (k:=1) (Or.inr rfl)
    (Routing.leaf 0) (Routing.leaf 0)
  exact ⟨_,e,live e⟩
end
end Endpoint

namespace Endpoint
def dark {I : Type} (p : ℕ) (v : I → ℤ) : Prop := ∀ i, (v i : ZMod p) = 0
def serial {I J : Type} (v : I → ℤ) (w : J → ℤ) (i : I × J) := v i.1 * w i.2

local instance : Fact (Nat.Prime 5) := ⟨by decide +kernel⟩
theorem reset_iff {I J : Type} (v : I → ℤ) (w : J → ℤ)
    (zero : dark 3 v) (i : I) (one : (v i : ZMod 5) ≠ 0) :
    (dark 3 (serial v w) ∧ dark 5 (serial v w)) ↔ dark 5 w := by
  constructor
  · intro h j
    have q := h.2 (i,j)
    simp only [serial,Int.cast_mul] at q
    exact (mul_eq_zero.mp q).resolve_left one
  · intro h
    constructor
    · intro k
      simp only [serial,Int.cast_mul,zero k.1,zero_mul]
    · intro k
      simp only [serial,Int.cast_mul,h k.2,mul_zero]

theorem repeat_nonzero {I J : Type} (v : I → ℤ) (w : J → ℤ) (i : I) (h : v i ≠ 0) :
    (∀ k, serial v w k = 0) ↔ (∀ j, w j = 0) := by
  constructor
  · exact fun g j => (mul_eq_zero.mp (g (i,j))).resolve_left h
  · intro g k
    simp [serial,g]

theorem one_prime {C : Type} (rows : C → Type) (v : (c : C) → rows c → ℤ)
    (put : C → C) (prefixAllowed : C → Prop)
    (ok : ∀ c, prefixAllowed (put c))
    (resets : ∀ c, (dark 3 (v (put c)) ∧ dark 5 (v (put c))) ↔ dark 5 (v c)) :
    (∃ c, prefixAllowed c ∧ dark 3 (v c) ∧ dark 5 (v c)) ↔ ∃ c, dark 5 (v c) := by
  constructor
  · rintro ⟨c,_,_,h⟩
    exact ⟨c,h⟩
  · rintro ⟨c,h⟩
    exact ⟨put c,ok c,(resets c).mpr h⟩

-- Keeping the subspace, never the sum of the branch vectors.
noncomputable section
variable {V A D : Type} [AddCommGroup V] [Module (ZMod 5) V]
abbrev Lin (V : Type) [AddCommGroup V] [Module (ZMod 5) V] := V →ₗ[ZMod 5] V
def step (L : A → D → Lin V) (s : Submodule (ZMod 5) V) (a : A) :=
  ⨆ d, Submodule.map (L a d) s
def branches (L : A → D → Lin V) (s : Set V) (a : A) : Set V := ⋃ d, (L a d) '' s
theorem exact_step (L : A → D → Lin V) (s : Set V) (a : A) :
    step L (Submodule.span (ZMod 5) s) a =
      Submodule.span (ZMod 5) (branches L s a) := by
  simp only [step,branches,Submodule.map_span,Submodule.span_iUnion]
theorem exact_word (L : A → D → Lin V) (s : Set V) (w : List A) :
    w.foldl (step L) (Submodule.span (ZMod 5) s) =
      Submodule.span (ZMod 5) (w.foldl (branches L) s) := by
  induction w generalizing s with
  | nil => rfl
  | cons a w ih => rw [List.foldl_cons, List.foldl_cons, exact_step,ih]
theorem terminal (L : A → D → Lin V) (s : Set V) (w : List A)
    (cap : V →ₗ[ZMod 5] ZMod 5) :
    (w.foldl (step L) (Submodule.span (ZMod 5) s) ≤ LinearMap.ker cap) ↔
      ∀ v ∈ w.foldl (branches L) s, cap v = 0 := by
  rw [exact_word,Submodule.span_le]
  exact Iff.rfl

theorem finite_cutoff {S : Type} [Fintype S] (f : S → A → S) (start : S)
    (P : S → Prop) (w : List A) (h : P (w.foldl f start)) :
    ∃ v : List A, v.length < Fintype.card S ∧ P (v.foldl f start) := by
  let M : DFA A S := ⟨f,start,{s | P s}⟩
  induction w using WellFounded.induction (measure (List.length (α := A))).wf with
  | h w ih =>
    by_cases hlt : w.length < Fintype.card S
    · exact ⟨w,hlt,h⟩
    obtain ⟨q,a,b,c,hw,_,hb,hq,_,hc⟩ :=
      M.evalFrom_split (s:=start) (x:=w) (le_of_not_gt hlt) rfl
    have e : M.evalFrom start (a++c) = M.evalFrom start w := by
      rw [M.evalFrom_of_append,hq,hc]
    apply ih (a++c)
    · change (a++c).length < w.length
      rw [hw]; simp; grind
    · change P (M.evalFrom start (a++c))
      rw [e]
      exact h

theorem statuses {X Z : Type} [Fintype X] [DecidableEq Z] (r : X → Z) (q : X → Bool) :
   (∃ d : {y // ∃ x, r x = y} → Bool, ∀ x, d ⟨r x,x,rfl⟩ = q x) ↔
      ∀ z, Comp14.forceStatus r q z ≠ .undetermined :=
  (Obelisk.recovery_iff_constant_on_fibres r q).trans
    (Comp14.f16_covers_iff_no_undetermined r q)

end
end Endpoint
namespace Endpoint
open C76Gauging ObeliskV6.Bridges ObeliskV6.Cited.PointedMorita
open QuaternionFourClass (gmul tt univ)
def blind (s : Fin 2) := ((∀ A : G16 → Bool, Sub A → A ≠ univ → TrivialOn gmul A (bulk s)), readClass s)
def click {I : Type} (v : Bool → I → ℤ) (s : Fin 2) : Prop := ∃ i, v (decide (s = 1)) i ≠ 0
theorem joined {I : Type} [Fintype I] {m l n : ℕ} (v : Bool → I → ℤ)
    (common : ∀ i, v false i = v true i)
    (net : Routing m l n (∑ i, (v false i : F)))
    (a : Fin 4) (b c : Fin 3) (ψ : CosetLoops.Phase) (x y z r : ℤ) :
    let record := fun s => (blind s, click v s)
    ¬ (∃ d : {p // ∃ s, record s = p} → Fin 2, ∀ s, d ⟨record s,s,rfl⟩ = s) := by
  intro record
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have ha := (TwistedGaugingStage5.stage5B_c76_total_blindness_and_irreducible_repair a b c ψ x y z r).1
  obtain ⟨i,hi⟩ := shared_row v common net
  have hc (s : Fin 2) : click v s := ⟨i,hi _⟩
  exact (by decide +kernel : (0:Fin 2) ≠ 1) (h 0 1 (Prod.ext ha (propext ⟨fun _ => hc 1,fun _ => hc 0⟩)))

noncomputable section
variable {V A D : Type} [AddCommGroup V] [Module (ZMod 5) V] [Finite V]
theorem bounded (L : A → D → Lin V) (s : Set V) (w : List A)
    (cap : V →ₗ[ZMod 5] ZMod 5) (h : ∀ v ∈ w.foldl (branches L) s, cap v = 0) :
    ∃ u : List A, u.length < Nat.card (Submodule (ZMod 5) V) ∧
      ∀ v ∈ u.foldl (branches L) s, cap v = 0 := by
  classical
  let _ := Fintype.ofFinite (Submodule (ZMod 5) V)
  obtain ⟨u,hu,he⟩ := finite_cutoff (step L) (Submodule.span (ZMod 5) s)
    (fun t => t ≤ LinearMap.ker cap) w ((terminal L s w cap).mpr h)
  exact ⟨u,by rw [Nat.card_eq_fintype_card]; exact hu,(terminal L s u cap).mp he⟩
end

noncomputable section
open ObeliskUnified
variable {V A D : Type} [AddCommGroup V] [Module (ZMod 5) V]
local notation "SubV" => Submodule (ZMod 5) V
def back (L : A → D → Lin V) (a : A) (B : SubV) : SubV :=
  ⨅ d, Submodule.comap (L a d) B
theorem dual (L : A → D → Lin V) (a : A) (S B : SubV) :
    step L S a ≤ B ↔ S ≤ back L a B := by
  simp only [step,back,iSup_le_iff,le_iInf_iff,Submodule.map_le_iff_le_comap]
theorem profile (L : A → D → Lin V) (B S : SubV) (w : List A) :
    futureView (step L) (fun T => T ≤ B) S w ↔ S ≤ w.foldr (back L) B := by
  induction w generalizing S with
  | nil => rfl
  | cons a w ih => rw [futureView,ih,dual,List.foldr_cons]

theorem minimum {Code : Type} (L : A → D → Lin V) (B : SubV) (r : SubV → Code) :
    (∃ d : {c // ∃ s, r s = c} → (List A → Prop),
      ∀ s, d ⟨r s,s,rfl⟩ = futureView (step L) (fun t => t ≤ B) s) ↔
    ∀ s t, r s = r t → ∀ w : List A, (s ≤ w.foldr (back L) B ↔ t ≤ w.foldr (back L) B) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h s t he w
    rw [←profile,←profile,h s t he]
  · intro h s t he
    funext w
    exact propext ((profile L B s w).trans ((h s t he w).trans (profile L B t w).symm))

-- A family of upper bounds on all reachable backward kernels is complete.
-- Retaining its maximal members suffices for existential reachability.
theorem certificate (L : A → D → Lin V) (B S : SubV) :
    (∀ w : List A, ¬ S ≤ w.foldr (back L) B) ↔
    ∃ P : Set (SubV), B ∈ P ∧ (∀ U ∈ P, ¬ S ≤ U) ∧
      ∀ U ∈ P, ∀ a, ∃ T ∈ P, back L a U ≤ T := by
  constructor
  · intro h
    refine ⟨Set.range (fun w : List A => w.foldr (back L) B),⟨[],rfl⟩,?_,?_⟩
    · rintro _ ⟨w,rfl⟩
      exact h w
    · rintro _ ⟨w,rfl⟩ a
      exact ⟨_,⟨a::w,rfl⟩,le_rfl⟩
  · rintro ⟨P,hb,hn,hc⟩ w h
    have hbound : ∃ T ∈ P, w.foldr (back L) B ≤ T := by
      clear h
      induction w with
      | nil => exact ⟨B,hb,le_rfl⟩
      | cons a w ih =>
        obtain ⟨U,hu,he⟩ := ih
        obtain ⟨T,ht,hi⟩ := hc U hu a
        exact ⟨T,ht,le_trans (iInf_mono fun _ => Submodule.comap_mono he) hi⟩
    obtain ⟨T,ht,hi⟩ := hbound
    exact hn T ht (le_trans h hi)
end

def W2 (t : Bool) (i : Fin 64) : ℤ :=
  (if t then ([-354524316112565336160, -253929390347144627808, 0, 0, -263983533690073399392, -253929390347144627808, 0, 0, -293004215932465462368, -211666568591037080160, 0, 0, -220127094283873026144, -211665944268399189600, 0, 0, 8383180769247628800, 5085198773075627520, -269828874240, 269828874240, 5236842704087846400, 5085198773075627520, -269828874240, 269828874240, 8383180769247628800, 5085198773075627520, 269828874240, -269828874240, 5236842704087846400, 5085198773075627520, 269828874240, -269828874240, -292970268494853037152, -211644370258215034464, 0, 0, -220103631691937897568, -211644370258215034464, 0, 0, -293004215932465462368, -211665944268399189600, 0, 0, -220127094283873026144, -211666568591037080160, 0, 0, 8383180769247628800, 5085198773075627520, -269828874240, 269828874240, 5236842704087846400, 5085198773075627520, -269828874240, 269828874240, 8383180769247628800, 5085198773075627520, 269828874240, -269828874240, 5236842704087846400, 5085198773075627520, 269828874240, -269828874240] : List ℤ) else [-354524316112565336160, -253929390347144627808, 0, 0, -263983533690073399392, -253929390347144627808, 0, 0, -293004215932465462368, -211666568591037080160, 0, 0, -220127094283873026144, -211665944268399189600, 0, 0, 8383180769247628800, 5085198773075627520, -269828874240, -269828874240, 5236842704087846400, 5085198773075627520, -269828874240, -269828874240, 8383180769247628800, 5085198773075627520, -269828874240, -269828874240, 5236842704087846400, 5085198773075627520, -269828874240, -269828874240, -292970268494853037152, -211644370258215034464, 0, 0, -220103631691937897568, -211644370258215034464, 0, 0, -293004215932465462368, -211665944268399189600, 0, 0, -220127094283873026144, -211666568591037080160, 0, 0, 8383180769247628800, 5085198773075627520, -269828874240, -269828874240, 5236842704087846400, 5085198773075627520, -269828874240, -269828874240, 8383180769247628800, 5085198773075627520, -269828874240, -269828874240, 5236842704087846400, 5085198773075627520, -269828874240, -269828874240]).getD i.val 0
instance (t : Bool) : Decidable (dark 3 (W2 t)) := by unfold dark; infer_instance
theorem short_witness : ∀ t, dark 3 (W2 t) ∧ (W2 t 1 : ZMod 5) ≠ 0 ∧ W2 t 1 ≠ 0 := by decide +kernel
theorem invisible : ∀ i, W2 false i ^ 2 = W2 true i ^ 2 := by decide +kernel
theorem short_splice {J : Type} (t : Bool) (v : J → ℤ) :
    ((dark 3 (serial (W2 t) v) ∧ dark 5 (serial (W2 t) v)) ↔ dark 5 v) ∧
    ((∀ i, serial (W2 t) v i = 0) ↔ (∀ j, v j = 0)) :=
  ⟨reset_iff _ _ (short_witness t).1 1 (short_witness t).2.1,repeat_nonzero _ _ 1 (short_witness t).2.2⟩
def sample (j : Fin 6) := W2 (decide (j.val ≥ 3)) ⟨j.val % 3,by omega⟩
theorem language : ∀ j,
   Cert_Residue.r_0 j = ((sample j % 3).toNat) ∧
   Cert_Residue.q_0 j = (decide (sample j % 5 ≠ 0)).toNat ∧
   Cert_Residue.q_1 j = (decide (sample j ≠ 0)).toNat := by decide +kernel
-- The sign-reading criterion is a reuse of the Kramers-Wannier concordance,
-- on the live coordinates only. No sign is attached to a zero entry.
abbrev Hit := {i : Fin 64 // W2 false i ≠ 0}
def negative (t : Bool) (i : Hit) := decide (W2 t i.val < 0)
def changed (i : Hit) := negative false i ^^ negative true i
theorem phase_menu (E : Hit → Hit → Prop) (A : Hit → Prop) :
    Concordance.record E A (negative false) ≠ Concordance.record E A (negative true) ↔
    (∃ i j, E i j ∧ changed i ≠ changed j) ∨ (∃ i, A i ∧ changed i ≠ false) := by
  rw [Ne,Concordance.fibre,Concordance.Invisible,not_and_or]
  simp only [changed,not_forall, exists_prop]

theorem phase_edge :
    ∃ i j : Hit, changed i ≠ changed j := by
  exact ⟨⟨1,by decide +kernel⟩,⟨19,by decide +kernel⟩,by decide +kernel⟩

def four : Bool → Prop
 | true => ∃ x : ZMod 4, x+x ≠ 0 ∧ x+x+x+x = 0
 | false => ∃ x : ZMod 2 × ZMod 2, x+x ≠ 0 ∧ x+x+x+x = 0
theorem richer : ¬ ObeliskUnified.Covers (fun t i => W2 t i ^ 2) four ∧
    ObeliskUnified.Covers four (id : Bool → Bool) := by
  obtain ⟨h,e⟩ := Comp18.c76_one_bit_order4_invertible_detector
  have n : ¬ four false := by
    rintro ⟨x,hx,_⟩
    exact hx (h x)
  have d : four false ≠ four true := fun eq => n (eq.mpr e)
  constructor
  · exact fun h' => d (h' false true (funext invisible))
  · intro x y eq
    cases x <;> cases y
    · rfl
    · exact (d eq).elim
    · exact (d eq.symm).elim
    · rfl

abbrev Tag := Bool × Bool × Bool
def mul (a b : Tag) : Tag :=
  (a.1 ^^ b.1, a.2.1 ^^ b.2.1, a.2.2 ^^ b.2.2 ^^ (a.1 && b.1) ^^
    (a.2.1 && b.2.1) ^^ (a.2.1 && b.1))
theorem move : ∀ a b g : Tag, mul g (mul a b) = mul (mul g a) b ∧
    (mul a b).1 = (a.1 ^^ b.1) ∧ (mul a b).2.1 = (a.2.1 ^^ b.2.1) := by decide +kernel

-- Both offset populations inside the active interval have even size.
theorem even_flip (n : ℕ) (e : Finset (Fin n)) (x : Fin n → K) (b : K)
    (h : Even e.card) : (∑ i ∈ e, (x i + b)) = ∑ i ∈ e, x i := by
  obtain ⟨k,hk⟩ := h
  rw [Finset.sum_add_distrib,Finset.sum_const,hk,add_smul,←smul_add,
      show b + b = 0 by rw [←two_mul,show (2:K)=0 by decide +kernel,zero_mul],smul_zero,add_zero]
theorem orbit_count :
    2 * (2 * 128 * 256 / 8) + 126 * (2 * 64 * 256 / 32) = (145408:ℕ) := by decide +kernel


def W (t : Bool) (i : Fin 512) : ℤ :=
  (if t then ([-45379112462408363028480, -32502961964434512359424, 0, 0, -33789892312329395122176, -32502961964434512359424, 0, 0, -37504539639355579183104, -27093320779652746260480, 0, 0, -28176268068335747346432, -27093240866355096268800, 0, 0, 1073047138463696486400, 650905442953680322560, -34538095902720, 34538095902720, 670315866123244339200, 650905442953680322560, -34538095902720, 34538095902720, 1073047138463696486400, 650905442953680322560, 34538095902720, -34538095902720, 670315866123244339200, 650905442953680322560, 34538095902720, -34538095902720, -37500194367341188755456, -27090479393051524411392, 0, 0, -28173264856568050888704, -27090479393051524411392, 0, 0, -37504539639355579183104, -27093240866355096268800, 0, 0, -28176268068335747346432, -27093320779652746260480, 0, 0, 1073047138463696486400, 650905442953680322560, -34538095902720, 34538095902720, 670315866123244339200, 650905442953680322560, -34538095902720, 34538095902720, 1073047138463696486400, 650905442953680322560, 34538095902720, -34538095902720, 670315866123244339200, 650905442953680322560, 34538095902720, -34538095902720, -45379112462408363028480, -32502961964434512359424, 0, 0, -33789892312329395122176, -32502961964434512359424, 0, 0, -37504539639355579183104, -27093320779652746260480, 0, 0, -28176268068335747346432, -27093240866355096268800, 0, 0, 1073047138463696486400, 650905442953680322560, -34538095902720, 34538095902720, 670315866123244339200, 650905442953680322560, -34538095902720, 34538095902720, 1073047138463696486400, 650905442953680322560, 34538095902720, -34538095902720, 670315866123244339200, 650905442953680322560, 34538095902720, -34538095902720, -37500194367341188755456, -27090479393051524411392, 0, 0, -28173264856568050888704, -27090479393051524411392, 0, 0, -37504539639355579183104, -27093240866355096268800, 0, 0, -28176268068335747346432, -27093320779652746260480, 0, 0, 1073047138463696486400, 650905442953680322560, -34538095902720, 34538095902720, 670315866123244339200, 650905442953680322560, -34538095902720, 34538095902720, 1073047138463696486400, 650905442953680322560, 34538095902720, -34538095902720, 670315866123244339200, 650905442953680322560, 34538095902720, -34538095902720, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -45379112462408363028480, -32502961964434512359424, 0, 0, -33789892312329395122176, -32502961964434512359424, 0, 0, -37504539639355579183104, -27093320779652746260480, 0, 0, -28176268068335747346432, -27093240866355096268800, 0, 0, 1073047138463696486400, 650905442953680322560, -34538095902720, 34538095902720, 670315866123244339200, 650905442953680322560, -34538095902720, 34538095902720, 1073047138463696486400, 650905442953680322560, 34538095902720, -34538095902720, 670315866123244339200, 650905442953680322560, 34538095902720, -34538095902720, -37500194367341188755456, -27090479393051524411392, 0, 0, -28173264856568050888704, -27090479393051524411392, 0, 0, -37504539639355579183104, -27093240866355096268800, 0, 0, -28176268068335747346432, -27093320779652746260480, 0, 0, 1073047138463696486400, 650905442953680322560, -34538095902720, 34538095902720, 670315866123244339200, 650905442953680322560, -34538095902720, 34538095902720, 1073047138463696486400, 650905442953680322560, 34538095902720, -34538095902720, 670315866123244339200, 650905442953680322560, 34538095902720, -34538095902720, -45379112462408363028480, -32502961964434512359424, 0, 0, -33789892312329395122176, -32502961964434512359424, 0, 0, -37504539639355579183104, -27093320779652746260480, 0, 0, -28176268068335747346432, -27093240866355096268800, 0, 0, 1073047138463696486400, 650905442953680322560, -34538095902720, 34538095902720, 670315866123244339200, 650905442953680322560, -34538095902720, 34538095902720, 1073047138463696486400, 650905442953680322560, 34538095902720, -34538095902720, 670315866123244339200, 650905442953680322560, 34538095902720, -34538095902720, -37500194367341188755456, -27090479393051524411392, 0, 0, -28173264856568050888704, -27090479393051524411392, 0, 0, -37504539639355579183104, -27093240866355096268800, 0, 0, -28176268068335747346432, -27093320779652746260480, 0, 0, 1073047138463696486400, 650905442953680322560, -34538095902720, 34538095902720, 670315866123244339200, 650905442953680322560, -34538095902720, 34538095902720, 1073047138463696486400, 650905442953680322560, 34538095902720, -34538095902720, 670315866123244339200, 650905442953680322560, 34538095902720, -34538095902720, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] : List ℤ) else [-45379112462408363028480, -32502961964434512359424, 0, 0, -33789892312329395122176, -32502961964434512359424, 0, 0, -37504539639355579183104, -27093320779652746260480, 0, 0, -28176268068335747346432, -27093240866355096268800, 0, 0, 1073047138463696486400, 650905442953680322560, -34538095902720, -34538095902720, 670315866123244339200, 650905442953680322560, -34538095902720, -34538095902720, 1073047138463696486400, 650905442953680322560, -34538095902720, -34538095902720, 670315866123244339200, 650905442953680322560, -34538095902720, -34538095902720, -37500194367341188755456, -27090479393051524411392, 0, 0, -28173264856568050888704, -27090479393051524411392, 0, 0, -37504539639355579183104, -27093240866355096268800, 0, 0, -28176268068335747346432, -27093320779652746260480, 0, 0, 1073047138463696486400, 650905442953680322560, -34538095902720, -34538095902720, 670315866123244339200, 650905442953680322560, -34538095902720, -34538095902720, 1073047138463696486400, 650905442953680322560, -34538095902720, -34538095902720, 670315866123244339200, 650905442953680322560, -34538095902720, -34538095902720, -45379112462408363028480, -32502961964434512359424, 0, 0, -33789892312329395122176, -32502961964434512359424, 0, 0, -37504539639355579183104, -27093320779652746260480, 0, 0, -28176268068335747346432, -27093240866355096268800, 0, 0, 1073047138463696486400, 650905442953680322560, -34538095902720, -34538095902720, 670315866123244339200, 650905442953680322560, -34538095902720, -34538095902720, 1073047138463696486400, 650905442953680322560, -34538095902720, -34538095902720, 670315866123244339200, 650905442953680322560, -34538095902720, -34538095902720, -37500194367341188755456, -27090479393051524411392, 0, 0, -28173264856568050888704, -27090479393051524411392, 0, 0, -37504539639355579183104, -27093240866355096268800, 0, 0, -28176268068335747346432, -27093320779652746260480, 0, 0, 1073047138463696486400, 650905442953680322560, -34538095902720, -34538095902720, 670315866123244339200, 650905442953680322560, -34538095902720, -34538095902720, 1073047138463696486400, 650905442953680322560, -34538095902720, -34538095902720, 670315866123244339200, 650905442953680322560, -34538095902720, -34538095902720, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -45379112462408363028480, -32502961964434512359424, 0, 0, -33789892312329395122176, -32502961964434512359424, 0, 0, -37504539639355579183104, -27093320779652746260480, 0, 0, -28176268068335747346432, -27093240866355096268800, 0, 0, 1073047138463696486400, 650905442953680322560, -34538095902720, -34538095902720, 670315866123244339200, 650905442953680322560, -34538095902720, -34538095902720, 1073047138463696486400, 650905442953680322560, -34538095902720, -34538095902720, 670315866123244339200, 650905442953680322560, -34538095902720, -34538095902720, -37500194367341188755456, -27090479393051524411392, 0, 0, -28173264856568050888704, -27090479393051524411392, 0, 0, -37504539639355579183104, -27093240866355096268800, 0, 0, -28176268068335747346432, -27093320779652746260480, 0, 0, 1073047138463696486400, 650905442953680322560, -34538095902720, -34538095902720, 670315866123244339200, 650905442953680322560, -34538095902720, -34538095902720, 1073047138463696486400, 650905442953680322560, -34538095902720, -34538095902720, 670315866123244339200, 650905442953680322560, -34538095902720, -34538095902720, -45379112462408363028480, -32502961964434512359424, 0, 0, -33789892312329395122176, -32502961964434512359424, 0, 0, -37504539639355579183104, -27093320779652746260480, 0, 0, -28176268068335747346432, -27093240866355096268800, 0, 0, 1073047138463696486400, 650905442953680322560, -34538095902720, -34538095902720, 670315866123244339200, 650905442953680322560, -34538095902720, -34538095902720, 1073047138463696486400, 650905442953680322560, -34538095902720, -34538095902720, 670315866123244339200, 650905442953680322560, -34538095902720, -34538095902720, -37500194367341188755456, -27090479393051524411392, 0, 0, -28173264856568050888704, -27090479393051524411392, 0, 0, -37504539639355579183104, -27093240866355096268800, 0, 0, -28176268068335747346432, -27093320779652746260480, 0, 0, 1073047138463696486400, 650905442953680322560, -34538095902720, -34538095902720, 670315866123244339200, 650905442953680322560, -34538095902720, -34538095902720, 1073047138463696486400, 650905442953680322560, -34538095902720, -34538095902720, 670315866123244339200, 650905442953680322560, -34538095902720, -34538095902720, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]).getD i.val 0 / 2
instance (t : Bool) : Decidable (dark 3 (W t)) := by unfold dark; infer_instance
theorem witness : ∀ t, dark 3 (W t) ∧ (W t 1 : ZMod 5) ≠ 0 ∧ W t 1 ≠ 0 := by
  decide +kernel
theorem splice {J : Type} (t : Bool) (v : J → ℤ) :
    ((dark 3 (serial (W t) v) ∧ dark 5 (serial (W t) v)) ↔ dark 5 v) ∧
    ((∀ i, serial (W t) v i = 0) ↔ (∀ j, v j = 0)) :=
  ⟨reset_iff _ _ (witness t).1 1 (witness t).2.1,repeat_nonzero _ _ 1 (witness t).2.2⟩
end Endpoint
#print axioms Endpoint.nullity
#print axioms Endpoint.incidence
#print axioms Endpoint.signpow
#print axioms Endpoint.resolved
#print axioms Endpoint.signed
#print axioms Endpoint.live
#print axioms Endpoint.shared_row
#print axioms Endpoint.inhabitedRouting
#print axioms Endpoint.reset_iff
#print axioms Endpoint.repeat_nonzero
#print axioms Endpoint.one_prime
#print axioms Endpoint.exact_step
#print axioms Endpoint.exact_word
#print axioms Endpoint.terminal
#print axioms Endpoint.finite_cutoff
#print axioms Endpoint.statuses
#print axioms Endpoint.joined
#print axioms Endpoint.bounded
#print axioms Endpoint.dual
#print axioms Endpoint.profile
#print axioms Endpoint.minimum
#print axioms Endpoint.certificate
#print axioms Endpoint.short_witness
#print axioms Endpoint.invisible
#print axioms Endpoint.short_splice
#print axioms Endpoint.language
#print axioms Endpoint.phase_menu
#print axioms Endpoint.phase_edge
#print axioms Endpoint.richer
#print axioms Endpoint.move
#print axioms Endpoint.even_flip
#print axioms Endpoint.orbit_count
#print axioms Endpoint.witness
#print axioms Endpoint.splice
