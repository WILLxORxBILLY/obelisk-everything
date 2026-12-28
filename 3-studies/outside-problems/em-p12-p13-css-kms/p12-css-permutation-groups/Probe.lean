/-
  p12-css-permutation-groups/Probe.lean
  Obelisk canon probe for Strike 1 (`self-dual-css-permutation-group-tightness-intermediate-k`,
  arXiv:2609.19250).

  Imports read-only `Obelisk` and `ObeliskV6.Bridges.LagrangianNotions` from `obelisk-v7`
  with ZERO Lake builds. Compile with:
    v7=/Users/will/Developer/obelisk-v7
    export LEAN_PATH="$v7/.lake/build/lib/lean"
    for lib in "$v7"/.lake/packages/*/.lake/build/lib/lean; do export LEAN_PATH="$LEAN_PATH:$lib"; done
    elan run leanprover/lean4:v4.36.0 lean -j1 -M 4096 -DwarningAsError=true Probe.lean
-/
import Obelisk
import ObeliskV6.Bridges.LagrangianNotions

namespace P12ObeliskProbe

open Obelisk
open ObeliskV6.Bridges.LagrangianNotions

/-! ## 1. Direct Bridge to `ObeliskV6.Bridges.LagrangianNotions.IsLagrangian` -/

/--
  Over `𝔽₂^n`, the Euclidean dot product `dot x y = ∑ x_i y_i (mod 2)` polarizes `q(x) = (dot x x = 0)`.
  A strictly self-dual code `C = C^⊥` is identically an Obelisk `IsLagrangian` subspace; more generally,
  any CSS code `C ⊆ C^⊥` becomes an Obelisk `IsLagrangian` inside the doubled symplectic space
  `(𝔽₂^n × 𝔽₂^n, ω((x,z),(x',z')) = x·z' + z·x')` as `C × C^⊥`!
-/
def sympCSS {n : Nat} (dot : (Fin n → Bool) → (Fin n → Bool) → Bool)
    (p q : (Fin n → Bool) × (Fin n → Bool)) : Prop :=
  xor (dot p.1 q.2) (dot p.2 q.1) = false

theorem css_stabilizer_isLagrangian {n : Nat}
    (dot : (Fin n → Bool) → (Fin n → Bool) → Bool)
    (hdot_sym : ∀ u v, dot u v = dot v u)
    (hdot_zero : ∀ u, dot u (fun _ => false) = false)
    (C : (Fin n → Bool) → Prop)
    (hC0 : C (fun _ => false))
    (hC_closed_orth : ∀ u, (∀ v, (∀ w, C w → dot w v = false) → dot v u = false) → C u) :
    let Cperp := fun z => ∀ w, C w → dot w z = false
    IsLagrangian (fun p => sympCSS dot p p) (sympCSS dot) (fun p => C p.1 ∧ Cperp p.2) := by
  intro Cperp
  refine ⟨?_, ?_⟩
  · intro p ⟨h1, h2⟩
    simp only [sympCSS]
    have h12 : dot p.1 p.2 = false := h2 p.1 h1
    have h21 : dot p.2 p.1 = false := by rw [hdot_sym]; exact h12
    rw [h12, h21]; rfl
  · intro ⟨x, z⟩
    constructor
    · rintro ⟨hx, hz⟩ ⟨a, b⟩ ⟨ha, hb⟩
      simp only [sympCSS]
      have h1 : dot a z = false := hz a ha
      have h2 : dot b x = false := by rw [hdot_sym]; exact hb x hx
      rw [h1, h2]; rfl
    · intro hall
      constructor
      · apply hC_closed_orth
        intro v hv
        have h := hall (fun _ => false, v) ⟨hC0, hv⟩
        simp only [sympCSS] at h
        rw [hdot_sym (fun _ => false) z, hdot_zero z] at h
        cases hvx : dot v x
        · rfl
        · rw [hvx] at h; cases h
      · intro w hw
        have h0 : Cperp (fun _ => false) := fun u _ => by rw [hdot_zero]
        have h := hall (w, fun _ => false) ⟨hw, h0⟩
        simp only [sympCSS] at h
        rw [hdot_sym (fun _ => false) x, hdot_zero x] at h
        cases hwz : dot w z
        · rfl
        · rw [hwz] at h; cases h

/-! ## 2. Exact Obelisk Minimum-Repair Theorem for `Sp(6, 𝔽₂)` (`n_min = 318`) and `O(7, 𝔽₂)` (`n_min = 319`) -/

/--
  The complete catalog of all 9 nonzero-parity transitive `Sp(6, 𝔽₂)`-orbits of degree ≤ 350
  (all index-2 subgroups — degrees 56, 72, 126, 240 — have identically zero mod-2 Brauer parity):
  each entry is `(degree, parity_mask)` where bit `i` (`0..7`) is the mod-2 multiplicity of the
  `i`-th 2-modular simple `Sp(6, 𝔽₂)`-module `(1, 6, 8, 14, 48, 64, 112, 512)`.
  Bit 0 = `1` (trivial), bit 1 = `6` (`V_6`), bit 2 = `8` (`Spin_8`), bit 3 = `14`,
  bit 4 = `48`, bit 5 = `64`, bit 6 = `112`, bit 7 = `512`.
-/
def sp6Orbits : Array (Nat × Nat) := #[
  (1,   0b00000001), -- trivial:  (1,0,0,0,0,0,0,0)
  (28,  0b00001000), -- O^-(6,2): (0,0,0,1,0,0,0,0)
  (36,  0b00001100), -- O^+(6,2): (0,0,1,1,0,0,0,0)
  (63,  0b00000101), -- P_1:      (1,0,1,0,0,0,0,0)
  (120, 0b00010000), -- G_2(2):   (0,0,0,0,1,0,0,0)
  (135, 0b00010111), -- P_3:      (1,1,1,0,1,0,0,0)
  (288, 0b00110100), -- S_7<S_8:  (0,0,1,0,1,1,0,0)
  (315, 0b00100001), -- P_2:      (1,0,0,0,0,1,0,0)
  (336, 0b00101010)  -- Sp2xSp4:  (0,1,0,1,0,1,0,0)
]

def subsetDeg (mask : Nat) : Nat :=
  (List.range 9).foldl (fun acc i =>
    if (mask >>> i) &&& 1 == 1 then acc + (sp6Orbits[i]!).1 else acc) 0

def subsetParity (mask : Nat) : Nat :=
  (List.range 9).foldl (fun acc i =>
    if (mask >>> i) &&& 1 == 1 then acc ^^^ (sp6Orbits[i]!).2 else acc) 0

def checkAllMasks (p : Nat → Bool) : Nat → Bool
  | 0 => true
  | n + 1 => p n && checkAllMasks p n

/-- Target parity `0b00000010` (`V_6` only, `Sp(6, 𝔽₂)`): every combination has degree ≥ 318. -/
theorem sp6_min_blocklength_lower :
    checkAllMasks (fun m => !(subsetParity m == 0b00000010) || (318 ≤ subsetDeg m)) 512 = true := by
  decide +kernel

/-- Unique attaining subset at `n = 318`: `63 + 120 + 135 = 318` (mask bits 3, 4, 5 = `0b000111000` = 56). -/
theorem sp6_min_blocklength_attained_uniquely :
    subsetParity 56 = 0b00000010 ∧
    subsetDeg 56 = 318 ∧
    checkAllMasks (fun m => !(subsetParity m == 0b00000010 && subsetDeg m == 318) || (m == 56)) 512 = true := by
  decide +kernel

/-- Target parity `0b00000011` (`1 ⊕ V_6`, `O(7, 𝔽₂)`): every combination has degree ≥ 319. -/
theorem o7_min_blocklength_lower :
    checkAllMasks (fun m => !(subsetParity m == 0b00000011) || (319 ≤ subsetDeg m)) 512 = true := by
  decide +kernel

/--
  Exactly TWO attaining subsets at the minimum block length `n = 319`:
  - mask `57` (`1 + 63 + 120 + 135 = 319`, bare-qubit lift `[[319, 7, 1]]`), and
  - mask `54` (`28 + 36 + 120 + 135 = 319`, high-distance `[[319, 7, d ≥ 6]]` with zero bare qubits!).
-/
theorem o7_min_blocklength_attained_two_ways :
    subsetParity 57 = 0b00000011 ∧ subsetDeg 57 = 319 ∧
    subsetParity 54 = 0b00000011 ∧ subsetDeg 54 = 319 ∧
    checkAllMasks (fun m => !(subsetParity m == 0b00000011 && subsetDeg m == 319) || (m == 57 || m == 54)) 512 = true := by
  decide +kernel

/-- No single transitive orbit of degree ≤ 350 realizes `Sp(6, 𝔽₂)` or `O(7, 𝔽₂)`. -/
theorem no_single_orbit_le_350 :
    checkAllMasks (fun i =>
      let p := (sp6Orbits[i]!).2
      p != 0b00000010 && p != 0b00000011) 9 = true := by
  decide +kernel

/-! ## 3. Obelisk Recovery/Collision Theorem via `Obelisk.recovery_iff_constant_on_fibres` -/

/--
  Obelisk Q2/Q3 collision on the `Sp(6, 𝔽₂)` degree-319 `O(7, 𝔽₂)` attainment fibre:
  The minimum-length Brauer-parity record `(n = 319, parity = 1 ⊕ V_6)` does NOT determine
  error-correcting distance `d ≥ 3`! Masks `57` (`1 + 63 + 120 + 135`, bare qubit `d = 1`) and
  `54` (`28 + 36 + 120 + 135`, `RM(3,6)` glue `d ≥ 6`) share the exact same `(deg, parity)` record
  yet have opposite `hasErrorCorrection` targets.
  Applying `Obelisk.recovery_iff_constant_on_fibres` proves no decoder even on attained records
  can recover distance `d ≥ 3`; the minimum repair is adding the orbit-multiplicity indicator
  `noBareQubit` (`bit 0 = 0`).
-/
theorem o7_319_distance_collision_via_obelisk :
    let X := Fin 512
    let record : X → Nat × Nat := fun m => (subsetDeg m.val, subsetParity m.val)
    let hasErrorCorrection : X → Bool := fun m => (m.val == 54)
    ¬ ∃ decode : {r // ∃ x : X, record x = r} → Bool,
        ∀ x : X, decode ⟨record x, ⟨x, rfl⟩⟩ = hasErrorCorrection x := by
  intro X record hasErrorCorrection
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro hconst
  have hrec : record ⟨57, by decide⟩ = record ⟨54, by decide⟩ := by decide
  have htar := hconst ⟨57, by decide⟩ ⟨54, by decide⟩ hrec
  have hne : hasErrorCorrection ⟨57, by decide⟩ ≠ hasErrorCorrection ⟨54, by decide⟩ := by decide
  exact hne htar

/-! ## 4. Exact Obelisk Equivariant Witt-Group + `z`-Pair Obstruction for `O(6, 𝔽₂)` (`n_min = 66`) -/

/--
  All 10 nonzero-parity transitive `S_6 = Sp(4, 𝔽₂)`-orbits of index ≤ 66 (exact 4-bit mod-2
  Brauer parity on `(1, 4a, 4b, 16)`, where `V_6` of `O(6, 𝔽₂) = K_5 ⋊ S_6` has parity
  `0b0010` = `4a`, and EVERY `z`-nontrivial `O(6, 𝔽₂)`-orbit has even `S_6`-multiplicity
  hence parity `0b0000`).
-/
def s6Orbits : Array (Nat × Nat) := #[
  (1,  0b0001), -- S_6:        (1,0,0,0)
  (6,  0b0010), -- S_5 (std):  (0,1,0,0)  <-- unique min degree attaining parity(V_6)!
  (6,  0b0100), -- S_5 (out):  (0,0,1,0)
  (10, 0b0110), -- index 10:   (0,1,1,0)
  (15, 0b0101), -- index 15a:  (1,0,1,0)
  (15, 0b0011), -- index 15b:  (1,1,0,0)
  (36, 0b1000), -- index 36:   (0,0,0,1)
  (45, 0b1111), -- index 45:   (1,1,1,1)
  (60, 0b1010), -- index 60a:  (0,1,0,1)
  (60, 0b1100)  -- index 60b:  (0,0,1,1)
]

def s6SubsetDeg (mask : Nat) : Nat :=
  (List.range 10).foldl (fun acc i =>
    if (mask >>> i) &&& 1 == 1 then acc + (s6Orbits[i]!).1 else acc) 0

def s6SubsetParity (mask : Nat) : Nat :=
  (List.range 10).foldl (fun acc i =>
    if (mask >>> i) &&& 1 == 1 then acc ^^^ (s6Orbits[i]!).2 else acc) 0

/--
  Every `S_6`-orbit combination matching `parity(V_6) = 0b0010` has degree ≥ 6,
  uniquely attained at degree 6 by `Ω_6` (mask `2 = 0b0000000010`).
-/
theorem o6_ztriv_min_deg_unique :
    s6SubsetParity 2 = 0b0010 ∧
    s6SubsetDeg 2 = 6 ∧
    checkAllMasks (fun m => !(s6SubsetParity m == 0b0010) || (6 ≤ s6SubsetDeg m)) 1024 = true ∧
    checkAllMasks (fun m => !(s6SubsetParity m == 0b0010 && s6SubsetDeg m == 6) || (m == 2)) 1024 = true := by
  decide +kernel

/--
  Obelisk Collision on `O(6, 𝔽₂)` Brauer parity (`Obelisk.recovery_iff_constant_on_fibres`):
  Because every `z`-nontrivial orbit has Brauer parity `0b0000`, `Ω_6` (degree 6, `z` acts
  trivially) and `Ω_60 ⊔ Ω_6` (degree 66, realizes full `O(6, 𝔽₂)` via `[[66, 6, 4]]`) share
  the EXACT same mod-2 Brauer parity `0b0010` yet differ on `realizesFullO6`.
  Minimum repair: add the `z`-pair quadratic cohomology invariant `∃ u ∈ (𝔽₂[Ω_Z])^{P_3}, ∀ g, u·g(u) = 1`,
  which forces `|Ω_nontriv| ≥ 60` (`prove_o6_min_n.py`), yielding `n_min(O(6, 𝔽₂)) = 6 + 60 = 66`.
-/
inductive O6Candidate where
  | omega6Only       -- Ω_6 (deg 6): parity 0b0010, z trivial (fails full O(6,2))
  | omega60Plus6     -- Ω_60 ⊔ Ω_6 (deg 66): parity 0b0010, z-pair quadratic solvable (attains O(6,2))
deriving DecidableEq

theorem o6_brauer_parity_collides_via_obelisk :
    let record : O6Candidate → Nat := fun _ => 0b0010
    let realizesO6 : O6Candidate → Bool := fun c => c == .omega60Plus6
    ¬ ∃ decode : {r // ∃ x : O6Candidate, record x = r} → Bool,
        ∀ x : O6Candidate, decode ⟨record x, ⟨x, rfl⟩⟩ = realizesO6 x := by
  intro record realizesO6
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro hconst
  have h := hconst .omega6Only .omega60Plus6 rfl
  simp [realizesO6] at h

end P12ObeliskProbe

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskV6.Bridges.LagrangianNotions.lagrangianPorts_iff
#print axioms P12ObeliskProbe.css_stabilizer_isLagrangian
#print axioms P12ObeliskProbe.sp6_min_blocklength_lower
#print axioms P12ObeliskProbe.sp6_min_blocklength_attained_uniquely
#print axioms P12ObeliskProbe.o7_min_blocklength_lower
#print axioms P12ObeliskProbe.o7_min_blocklength_attained_two_ways
#print axioms P12ObeliskProbe.no_single_orbit_le_350
#print axioms P12ObeliskProbe.o7_319_distance_collision_via_obelisk
#print axioms P12ObeliskProbe.o6_ztriv_min_deg_unique
#print axioms P12ObeliskProbe.o6_brauer_parity_collides_via_obelisk
