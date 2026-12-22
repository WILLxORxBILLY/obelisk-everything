import Mathlib
import ObeliskV6.Bridges.BoundaryCharacters
import ObeliskV6.Bridges.ConeBoundaryGroup
import ObeliskV6.Bridges.ConeQuaternionMemory
import ObeliskV6.Analysis.Information.AreaLawN
import ObeliskV6.Analysis.Information.SignCircuitCut

/-!
# Symplectic commutator collapse for shared-wire `(other, change)` circuits and delocalized `Q₈`
# surface holonomy

Mathlib. Joins the shared-wire `(other, change)` circuit calculus of
`Analysis.Information.SignCircuitCut` and the multi-cell symplectic form `AreaLawN.omega` of
`Analysis.Information.AreaLawN` to the quaternion central extension `Q₈` and character map `ab` of
`Bridges.ConeBoundaryGroup`, `Bridges.BoundaryCharacters`, and `Bridges.ConeQuaternionMemory`.

Proved:
1. **Zero-coset affine-subspace collapse and symplectic rank lower bound on shared-wire circuits
   (`isotropic_finrank_le`, `exists_affine_subspace_of_prog`, `exists_affine_subspace_of_decider`,
   `delta2_eq_zero_of_isAffineOn`, `symplectic_pullback_changeCount_ge`):**
   Every shared-wire `(other, change)` circuit `D : Decider n` (with unrestricted total gate count,
   depth, `other` gates, and wire copying) admits a linear subspace `W` of codimension at most
   `D.changeCount` through `0` on which `D.eval` collapses to an affine functional and its
   second-order difference `delta2` vanishes identically. Whenever `delta2` pulls back along an
   affine map onto the non-degenerate `r`-cell symplectic form `AreaLawN.omega r`, isotropy of `W`
   forces `finrank W ≤ r` and hence `r ≤ D.changeCount` — yielding arbitrarily large linear
   `changeCount` lower bounds even on quadratic (`degree = 2`) polynomials where Schnorr's degree
   bound gives only `1`.
2. **Boundary `Q₈` multiplication cocycle, tight 2-`change` pair bound, and `3 * K` closed-loop
   commutator scaling (`toQ_mul_sign_and_ab`, `q8PairSign_changeCount_ge_two`,
   `q8PairSign_decider_two`, `q8ClosedFourLoopChain_changeCount_ge`):**
   In `ConeBoundaryGroup.toQ`, Klein coordinates compose purely by `otherOp` (`changeCount = 0`)
   while the central sign bit carries `(a₁ ∧ b₁) ⊕ (a₁ ∧ b₂) ⊕ (a₂ ∧ b₂)`. A single `Q₈`
   multiplication (`L = 2`) has symplectic rank `4`, forcing `2 ≤ D.changeCount` (matched tightly by
   an explicit 2-`change` `Decider 6`). Across `K` concatenated closed `Q₈` four-loops—every loop
   having trivial abelianization `ab = (false, false, false)` so its product lies strictly in the
   commutator kernel `{+1, −1}` and has algebraic degree `≤ 2`—the symplectic pullback onto
   `AreaLawN.omega (3 * K)` forces `3 * K ≤ D.changeCount`.
3. **Inductive delocalized `Q₈` sphere holonomy (`2 * N + 4` faces) and genus-1 torus reversal
   (`sphereSys_untwisted_sat`, `sphereSys_twisted_unsat`, `sphereSys_twisted_punctured_sat`,
   `sphereSys_abelian_blind`, `heawoodTorus_twisted_imag_sat`):**
   Iterated stellar subdivision builds an infinite family `sphereSys N` of oriented triangulated
   spheres (`2 * N + 4` faces, `3 * N + 6` edges) on which untwisted `+1` flat `Q₈` holonomy is
   satisfiable, a single central commutator defect `−1 = [i, j]` is unsatisfiable for all `N`,
   deleting any single face `f_skip : Fin (2 * N + 4)` restores satisfiability (maximal
   `(2 * N + 3)`-face delocalization), and every `ℤ/2` character `IsChar χ` is blind to the defect.
   On the 14-face, 21-edge Heawood genus-1 torus triangulation, handle commutator `[i, j] = −1`
   absorbs the defect inside imaginary `Q₈` (`{±i, ±j, ±k}`).
4. **Five-term imaginary-`Q₈` marginal swap (`imagSwap_exact_Z_marginals`,
   `imagSwap_exact_ZMod2_marginals`, `imagMinus_uniform_LP_marginals`):**
   Five valid `−1`-triples in `{±i, ±j, ±k}³` with weights `(+1, +1, +1, −1, −1)` match the unit
   total weight and all three single-edge marginals of the `+1`-triple `(+i, +k, +j)` simultaneously
   over `ℤ` and `ZMod 2`, while uniform weight `1 / 24` across all `24` imaginary `−1`-triples gives
   exact marginal `1 / 6` in `[0, 1]`.
-/

namespace ObeliskV6.Analysis.Information.CommutatorHolonomyCut

open scoped BigOperators
open Module
open ObeliskV6.Bridges.QuaternionClass (Q mul)
open ObeliskV6.Bridges.QuaternionFourClass (ι gmul)
open ObeliskV6.Bridges.BoundaryCharacters (ab IsChar)
open ObeliskV6.Bridges.ConeBoundaryGroup (toQ)
open ObeliskV6.Analysis.Information.SignCircuitCut

/-! ## 1. Zero-coset affine collapse and symplectic rank lower bound on shared-wire circuits -/

private theorem zmod2_add_self (x : ZMod 2) : x + x = 0 := by
  fin_cases x <;> decide

/-- Every isotropic subspace of `(AreaLawN.V r, AreaLawN.omega r)` has dimension at most `r`. -/
theorem isotropic_finrank_le {r : ℕ} (U : Submodule (ZMod 2) (AreaLawN.V r))
    (hIso : ∀ v ∈ U, ∀ w ∈ U, AreaLawN.omega r v w = 0) :
    finrank (ZMod 2) U ≤ r := by
  have hle : U ≤ (AreaLawN.omega r).orthogonal U := fun w hw v hv => hIso v hv w hw
  have hdim : finrank (ZMod 2) U ≤ finrank (ZMod 2) ((AreaLawN.omega r).orthogonal U) :=
    Submodule.finrank_mono hle
  rw [LinearMap.BilinForm.finrank_orthogonal (AreaLawN.omega_nondegenerate r),
    AreaLawN.finrank_V] at hdim
  omega

/-- Linear equivalence between `Fin (2 * r) → ZMod 2` and `AreaLawN.V r`. -/
def equivV (r : ℕ) : (Fin (2 * r) → ZMod 2) ≃ₗ[ZMod 2] AreaLawN.V r where
  toFun z i := (z ⟨2 * i.val, by omega⟩, z ⟨2 * i.val + 1, by omega⟩)
  invFun v j :=
    if j.val % 2 = 0 then
      (v ⟨j.val / 2, by omega⟩).1
    else
      (v ⟨j.val / 2, by omega⟩).2
  map_add' x y := by
    funext i; ext <;> rfl
  map_smul' c x := by
    funext i; ext <;> rfl
  left_inv z := by
    funext j
    by_cases hEven : j.val % 2 = 0
    · simp only [hEven, ↓reduceIte]
      congr 1; apply Fin.ext
      change 2 * (j.val / 2) = j.val; omega
    · simp only [hEven, ↓reduceIte]
      congr 1; apply Fin.ext
      change 2 * (j.val / 2) + 1 = j.val; omega
  right_inv v := by
    funext i
    have h0 : (2 * i.val) % 2 = 0 := by omega
    have h1 : (2 * i.val + 1) % 2 ≠ 0 := by omega
    have hd0 : (2 * i.val) / 2 = i.val := by omega
    have hd1 : (2 * i.val + 1) / 2 = i.val := by omega
    ext
    · simp only [h0, ↓reduceIte]
      congr 2; ext; exact hd0
    · simp only [h1, ↓reduceIte]
      congr 2; ext; exact hd1

private theorem isAffineOn_zero_snoc {d m : ℕ}
    (S : Submodule (ZMod 2) (Fin d → ZMod 2))
    (w : (Fin d → ZMod 2) → (Fin m → Bool))
    (val : (Fin d → ZMod 2) → Bool)
    (hW : ∀ i : Fin m, IsAffineOn S 0 (fun z => b2z (w z i)))
    (hVal : IsAffineOn S 0 (fun z => b2z (val z)))
    (i : Fin (m + 1)) :
    IsAffineOn S 0 (fun z => b2z (snocWire (w z) (val z) i)) := by
  by_cases hi : i.val < m
  · have hEq : (fun z => b2z (snocWire (w z) (val z) i)) =
        (fun z => b2z (w z ⟨i.val, hi⟩)) := by
      funext z; simp [snocWire, hi]
    rw [hEq]; exact hW ⟨i.val, hi⟩
  · have hEq : (fun z => b2z (snocWire (w z) (val z) i)) =
        (fun z => b2z (val z)) := by
      funext z; simp [snocWire, hi]
    rw [hEq]; exact hVal

/-- **Zero-Coset Affine-Subspace Collapse for `Prog`:** Along any shared-wire `(other, change)`
program `P : Prog m M` (with arbitrary wire copying and arbitrary `other` gates), if the `m`
starting wires are affine on `S`, there is a linear subspace `W ≤ S` of codimension at most
`P.changeCount` on which all `M` wires of `P` are affine. -/
theorem exists_affine_subspace_of_prog :
    {m M : ℕ} → (P : Prog m M) → {d : ℕ} →
    (S : Submodule (ZMod 2) (Fin d → ZMod 2)) →
    (w : (Fin d → ZMod 2) → (Fin m → Bool)) →
    (hAff : ∀ i : Fin m, IsAffineOn S 0 (fun z => b2z (w z i))) →
    ∃ W : Submodule (ZMod 2) (Fin d → ZMod 2),
      W ≤ S ∧
      finrank (ZMod 2) S ≤ finrank (ZMod 2) W + P.changeCount ∧
      ∀ j : Fin M, IsAffineOn W 0 (fun z => b2z (evalProg P (w z) j))
  | _, _, .nil _, _, S, _, hAff =>
      ⟨S, le_rfl, by simp [Prog.changeCount], hAff⟩
  | m, M, .cons (.const b) rest, d, S, w, hAff => by
      have hAff' := isAffineOn_zero_snoc S w (fun _ => b) hAff (isAffineOn_const S 0 (b2z b))
      obtain ⟨W, hWS, hDim, hW⟩ :=
        exists_affine_subspace_of_prog rest S (fun z => snocWire (w z) b) hAff'
      exact ⟨W, hWS, by simpa [Prog.changeCount] using hDim, hW⟩
  | m, M, .cons (.other u v) rest, d, S, w, hAff => by
      have hVal : IsAffineOn S 0 (fun z => b2z (otherOp (w z u) (w z v))) := by
        have hEq : (fun z => b2z (otherOp (w z u) (w z v))) =
            (fun z => b2z (w z u) + b2z (w z v)) := by
          funext z; exact b2z_other (w z u) (w z v)
        rw [hEq]; exact isAffineOn_add (hAff u) (hAff v)
      have hAff' := isAffineOn_zero_snoc S w (fun z => otherOp (w z u) (w z v)) hAff hVal
      obtain ⟨W, hWS, hDim, hW⟩ :=
        exists_affine_subspace_of_prog rest S
          (fun z => snocWire (w z) (otherOp (w z u) (w z v))) hAff'
      exact ⟨W, hWS, by simpa [Prog.changeCount] using hDim, hW⟩
  | m, M, .cons (.change u v) rest, d, S, w, hAff => by
      rcases hAff u with ⟨cu, linu, hUeq⟩
      let linS : S →ₗ[ZMod 2] ZMod 2 := linu.comp S.subtype
      let K : Submodule (ZMod 2) S := LinearMap.ker linS
      let S' : Submodule (ZMod 2) (Fin d → ZMod 2) := K.map S.subtype
      have hSub : S' ≤ S := by
        rintro _ ⟨k, _, rfl⟩; exact k.2
      have hRankEq : finrank (ZMod 2) S' = finrank (ZMod 2) K := by
        have hEqRange : S' = LinearMap.range (S.subtype.comp K.subtype) := by
          ext x; simp [S', K]
        rw [hEqRange]
        exact LinearMap.finrank_range_of_inj
          ((Submodule.subtype_injective S).comp (Submodule.subtype_injective K))
      have hRangeLe : finrank (ZMod 2) (LinearMap.range linS) ≤ 1 := by
        have hle := Submodule.finrank_le (LinearMap.range linS)
        rwa [Module.finrank_self] at hle
      have hStepDim : finrank (ZMod 2) S ≤ finrank (ZMod 2) S' + 1 := by
        have hRN := LinearMap.finrank_range_add_finrank_ker linS
        change finrank (ZMod 2) (LinearMap.range linS) + finrank (ZMod 2) K =
          finrank (ZMod 2) S at hRN
        omega
      have hZeroOn : ∀ z ∈ S', linu z = 0 := by
        rintro _ ⟨k, hk, rfl⟩; exact hk
      have hW0 : ∀ i : Fin m, IsAffineOn S' 0 (fun z => b2z (w z i)) := by
        intro i
        have h0 := isAffineOn_mono hSub 0 S.zero_mem (hAff i)
        rw [add_zero] at h0; exact h0
      have hVal : IsAffineOn S' 0 (fun z => b2z (changeOp (w z u) (w z v))) := by
        rcases isAffineOn_const_mul cu (hW0 v) with ⟨cv, linv, hVeq⟩
        refine ⟨cv, linv, fun z hz => ?_⟩
        dsimp only
        rw [b2z_change]
        have hUz : b2z (w (0 + z) u) = cu + linu z := hUeq z (hSub hz)
        rw [hUz, hZeroOn z hz, add_zero]
        exact hVeq z hz
      have hAff' := isAffineOn_zero_snoc S' w (fun z => changeOp (w z u) (w z v)) hW0 hVal
      obtain ⟨W, hWS', hDim, hW⟩ :=
        exists_affine_subspace_of_prog rest S'
          (fun z => snocWire (w z) (changeOp (w z u) (w z v))) hAff'
      refine ⟨W, le_trans hWS' hSub, ?_, hW⟩
      simp only [Prog.changeCount]
      omega

/-- **Zero-Coset Affine-Subspace Collapse for `Decider`:** Every shared-wire `(other, change)`
circuit `D : Decider n` pulled back along an affine input map `φ` on `(Fin d → ZMod 2)` becomes
purely affine on a linear subspace `W` with `d ≤ finrank W + D.changeCount`. -/
theorem exists_affine_subspace_of_decider {n d : ℕ} (D : Decider n)
    (φ : (Fin d → ZMod 2) → (Fin n → Bool))
    (hAff : ∀ i : Fin n, IsAffineOn ⊤ 0 (fun z => b2z (φ z i))) :
    ∃ W : Submodule (ZMod 2) (Fin d → ZMod 2),
      d ≤ finrank (ZMod 2) W + D.changeCount ∧
      IsAffineOn W 0 (fun z => b2z (D.eval (φ z))) := by
  obtain ⟨W, _, hDim, hW⟩ := exists_affine_subspace_of_prog D.prog ⊤ φ hAff
  rw [finrank_top, Module.finrank_pi, Fintype.card_fin] at hDim
  refine ⟨W, hDim, ?_⟩
  cases hOut : D.out with
  | inl b =>
      have hEq : (fun z => b2z (D.eval (φ z))) = (fun _ => b2z b) := by
        funext z; simp [Decider.eval, hOut]
      rw [hEq]; exact isAffineOn_const W 0 (b2z b)
  | inr idx =>
      have hEq : (fun z => b2z (D.eval (φ z))) = (fun z => b2z (evalProg D.prog (φ z) idx)) := by
        funext z; simp [Decider.eval, hOut]
      rw [hEq]; exact hW idx

/-- Second-order difference (commutator form) of `F` at `0`. -/
def delta2 {d : ℕ} (F : (Fin d → ZMod 2) → ZMod 2) (u v : Fin d → ZMod 2) : ZMod 2 :=
  F (u + v) + F u + F v + F 0

/-- `delta2 F` vanishes identically on any subspace `W` where `F` is affine. -/
theorem delta2_eq_zero_of_isAffineOn {d : ℕ}
    {W : Submodule (ZMod 2) (Fin d → ZMod 2)}
    {F : (Fin d → ZMod 2) → ZMod 2}
    (hAff : IsAffineOn W 0 F) {u v : Fin d → ZMod 2} (hu : u ∈ W) (hv : v ∈ W) :
    delta2 F u v = 0 := by
  rcases hAff with ⟨c0, lin, hEq⟩
  have h0 := hEq 0 W.zero_mem
  have hU := hEq u hu
  have hV := hEq v hv
  have hUV := hEq (u + v) (W.add_mem hu hv)
  simp only [zero_add, map_zero, map_add, add_zero] at h0 hU hV hUV
  unfold delta2
  rw [hUV, hU, hV, h0]
  have hc : c0 + c0 = 0 := zmod2_add_self c0
  have ha : lin u + lin u = 0 := zmod2_add_self (lin u)
  have hb : lin v + lin v = 0 := zmod2_add_self (lin v)
  calc (c0 + (lin u + lin v)) + (c0 + lin u) + (c0 + lin v) + c0
      = (c0 + c0) + (c0 + c0) + (lin u + lin u) + (lin v + lin v) := by ring
    _ = 0 := by rw [hc, ha, hb]; simp

/-- **Unconditional Symplectic Pullback Lower Bound on `changeCount`:** If an affine input map
`φ : (Fin (2 * r) → ZMod 2) → (Fin n → Bool)` pulls the second-order difference `delta2` of
`D.eval` back onto `AreaLawN.omega r`, then `r ≤ D.changeCount` — regardless of total gate count,
`other` gates, wire copying, or low algebraic degree (`degree = 2`). -/
theorem symplectic_pullback_changeCount_ge {n r : ℕ} (D : Decider n)
    (φ : (Fin (2 * r) → ZMod 2) → (Fin n → Bool))
    (hAff : ∀ i : Fin n, IsAffineOn ⊤ 0 (fun z => b2z (φ z i)))
    (hOmega : ∀ u v : Fin (2 * r) → ZMod 2,
      delta2 (fun z => b2z (D.eval (φ z))) u v = AreaLawN.omega r (equivV r u) (equivV r v)) :
    r ≤ D.changeCount := by
  obtain ⟨W, hDim, hWAff⟩ := exists_affine_subspace_of_decider D φ hAff
  let U : Submodule (ZMod 2) (AreaLawN.V r) := W.map (equivV r).toLinearMap
  have hRankEq : finrank (ZMod 2) U = finrank (ZMod 2) W := by
    have hEqRange : U = LinearMap.range ((equivV r).toLinearMap.comp W.subtype) := by
      ext x
      constructor
      · rintro ⟨a, ha, rfl⟩
        exact ⟨⟨a, ha⟩, rfl⟩
      · rintro ⟨⟨a, ha⟩, rfl⟩
        exact ⟨a, ha, rfl⟩
    rw [hEqRange]
    exact LinearMap.finrank_range_of_inj
      ((equivV r).injective.comp (Submodule.subtype_injective W))
  have hIso : ∀ v ∈ U, ∀ w ∈ U, AreaLawN.omega r v w = 0 := by
    rintro _ ⟨u1, hu1, rfl⟩ _ ⟨u2, hu2, rfl⟩
    change AreaLawN.omega r (equivV r u1) (equivV r u2) = 0
    rw [← hOmega u1 u2]
    exact delta2_eq_zero_of_isAffineOn hWAff hu1 hu2
  have hLeR : finrank (ZMod 2) U ≤ r := isotropic_finrank_le U hIso
  rw [hRankEq] at hLeR
  omega

/-! ## 2. Boundary `Q₈` cocycle, tight 2-`change` pair bound, and `3 * K` closed-loop scaling -/

/-- Exact decomposition of `QuaternionClass.mul` on `ConeBoundaryGroup.toQ` into `otherOp`,
`changeOp`, and the abelianization `BoundaryCharacters.ab`. -/
theorem toQ_mul_sign_and_ab (s1 a1 a2 s2 b1 b2 : Bool) :
    mul (toQ (s1, (a1, a2))) (toQ (s2, (b1, b2))) =
      toQ (otherOp (otherOp s1 s2)
        (otherOp (otherOp (changeOp a1 b1) (changeOp a1 b2)) (changeOp a2 b2)),
        (otherOp a1 b1, otherOp a2 b2)) ∧
      ab (ι (toQ (s1, (a1, a2)))) = (a2, a1, false) := by
  decide +revert

/-- Central sign bit of `q : Q` (`false` on `{+1, +i, +j, +k}`, `true` on `{−1, −i, −j, −k}`). -/
def q8SignBit (q : Q) : Bool := decide (4 ≤ q.val)

/-- Central sign bit of multiplying two boundary quaternions encoded on `6` input wires
`(s₁, a₁, a₂, s₂, b₁, b₂)`. -/
def q8PairSign (x : Fin 6 → Bool) : Bool :=
  q8SignBit (mul (toQ (x 0, (x 1, x 2))) (toQ (x 3, (x 4, x 5))))

/-- Explicit 2-`change` shared-wire circuit computing `q8PairSign` via
`s₁ ⊕ s₂ ⊕ (a₁ ∧ (b₁ ⊕ b₂ ⊕ a₂)) ⊕ (a₂ ∧ (a₁ ⊕ b₂))`. -/
def q8PairSignDecider : Decider 6 :=
  let g0 : Gate 6 := .other 4 5               -- wire 6: b1 ⊕ b2
  let g1 : Gate 7 := .other 6 2               -- wire 7: b1 ⊕ b2 ⊕ a2
  let g2 : Gate 8 := .change 1 7              -- wire 8: a1 ∧ (b1 ⊕ b2 ⊕ a2)   [change #1]
  let g3 : Gate 9 := .other 1 5               -- wire 9: a1 ⊕ b2
  let g4 : Gate 10 := .change 2 9             -- wire 10: a2 ∧ (a1 ⊕ b2)       [change #2]
  let g5 : Gate 11 := .other 8 10             -- wire 11: cocycle
  let g6 : Gate 12 := .other 0 3              -- wire 12: s1 ⊕ s2
  let g7 : Gate 13 := .other 12 11            -- wire 13: s1 ⊕ s2 ⊕ cocycle
  ⟨14, .cons g0 (.cons g1 (.cons g2 (.cons g3 (.cons g4 (.cons g5 (.cons g6 (.cons g7 (.nil 14)))))))),
    .inr (Fin.last 13)⟩

private def coordProj (d : ℕ) (k : Fin d) : (Fin d → ZMod 2) →ₗ[ZMod 2] ZMod 2 :=
  LinearMap.proj k

theorem q8PairSign_decider_two :
    q8PairSignDecider.changeCount = 2 ∧
      ∀ x : Fin 6 → Bool, q8PairSignDecider.eval x = q8PairSign x := by
  refine ⟨rfl, fun x => ?_⟩
  have h6 : ∀ s1 a1 a2 s2 b1 b2 : Bool,
      q8PairSignDecider.eval ![s1, a1, a2, s2, b1, b2] =
        q8PairSign ![s1, a1, a2, s2, b1, b2] := by decide
  have hx : x = ![x 0, x 1, x 2, x 3, x 4, x 5] := by
    funext i; fin_cases i <;> rfl
  conv_lhs => rw [hx]
  conv_rhs => rw [hx]
  exact h6 (x 0) (x 1) (x 2) (x 3) (x 4) (x 5)

/-- **Single `Q₈` Multiplication Symplectic Lower Bound:** Even though `q8PairSign` has algebraic
degree `2`, every shared-wire `(other, change)` circuit computing `q8PairSign` requires at least
`2` `.change` gates (matching `q8PairSignDecider`). -/
theorem q8PairSign_changeCount_ge_two (D : Decider 6)
    (hComputes : ∀ x, D.eval x = q8PairSign x) :
    2 ≤ D.changeCount := by
  -- Map (p0, q0, p1, q1) ↦ (0, p0, p1, 0, q0 + q1, q1)
  let linMap : Fin 6 → ((Fin 4 → ZMod 2) →ₗ[ZMod 2] ZMod 2)
    | ⟨0, _⟩ => 0
    | ⟨1, _⟩ => coordProj 4 0
    | ⟨2, _⟩ => coordProj 4 2
    | ⟨3, _⟩ => 0
    | ⟨4, _⟩ => coordProj 4 1 + coordProj 4 3
    | ⟨5, _⟩ => coordProj 4 3
  let φ : (Fin 4 → ZMod 2) → (Fin 6 → Bool) := fun z i => z2b (linMap i z)
  have hAff : ∀ i : Fin 6, IsAffineOn ⊤ 0 (fun z => b2z (φ z i)) := fun i =>
    ⟨0, linMap i, fun z _ => by simp [φ]⟩
  apply symplectic_pullback_changeCount_ge (r := 2) D φ hAff
  intro u v
  have hVal : ∀ z : Fin 4 → ZMod 2, b2z (D.eval (φ z)) = z 0 * z 1 + z 2 * z 3 := by
    intro z
    rw [hComputes]
    have hPair : b2z (q8PairSign (φ z)) =
        b2z (φ z 0) + b2z (φ z 3) +
          (b2z (φ z 1) * b2z (φ z 4) + b2z (φ z 1) * b2z (φ z 5) + b2z (φ z 2) * b2z (φ z 5)) := by
      unfold q8PairSign
      rw [(toQ_mul_sign_and_ab (φ z 0) (φ z 1) (φ z 2) (φ z 3) (φ z 4) (φ z 5)).1]
      have hSign : ∀ s c1 c2 : Bool, q8SignBit (toQ (s, (c1, c2))) = s := by decide
      rw [hSign, b2z_other, b2z_other, b2z_other, b2z_other, b2z_change, b2z_change, b2z_change]
    rw [hPair]
    simp only [φ, b2z_z2b, linMap, coordProj, LinearMap.zero_apply, LinearMap.add_apply,
      LinearMap.proj_apply]
    have hCancel : z 0 * z 3 + z 0 * z 3 = 0 := zmod2_add_self (z 0 * z 3)
    calc 0 + 0 + (z 0 * (z 1 + z 3) + z 0 * z 3 + z 2 * z 3)
        = z 0 * z 1 + (z 0 * z 3 + z 0 * z 3) + z 2 * z 3 := by ring
      _ = z 0 * z 1 + z 2 * z 3 := by rw [hCancel]; ring
  unfold delta2
  simp only [hVal, Pi.add_apply, Pi.zero_apply, AreaLawN.omega_apply, equivV,
    LinearEquiv.coe_mk, Fin.sum_univ_two]
  have h00 : u 0 * u 1 + u 0 * u 1 = 0 := zmod2_add_self (u 0 * u 1)
  have h01 : v 0 * v 1 + v 0 * v 1 = 0 := zmod2_add_self (v 0 * v 1)
  have h10 : u 2 * u 3 + u 2 * u 3 = 0 := zmod2_add_self (u 2 * u 3)
  have h11 : v 2 * v 3 + v 2 * v 3 = 0 := zmod2_add_self (v 2 * v 3)
  calc ((u 0 + v 0) * (u 1 + v 1) + (u 2 + v 2) * (u 3 + v 3)) +
        (u 0 * u 1 + u 2 * u 3) + (v 0 * v 1 + v 2 * v 3) + (0 * 0 + 0 * 0)
      = (u 0 * v 1 + u 1 * v 0) + (u 2 * v 3 + u 3 * v 2) +
          (u 0 * u 1 + u 0 * u 1) + (v 0 * v 1 + v 0 * v 1) +
          (u 2 * u 3 + u 2 * u 3) + (v 2 * v 3 + v 2 * v 3) := by ring
    _ = (u 0 * v 1 + u 1 * v 0) + (u 2 * v 3 + u 3 * v 2) := by
          rw [h00, h01, h10, h11]; ring

/-- Ordered `L`-step quaternion product `g₀ · g₁ · … · g_{L−1}` in `Q₈`. -/
def q8WordProd : (L : ℕ) → (Fin L → Q) → Q
  | 0, _ => 0
  | L + 1, g => mul (q8WordProd L (fun i => g i.castSucc)) (g (Fin.last L))

/-- Decode `3 * L` wires into `L` boundary quaternions via `ConeBoundaryGroup.toQ`. -/
def wiresToQ8Word (L : ℕ) (x : Fin (3 * L) → Bool) (t : Fin L) : Q :=
  toQ (x ⟨3 * t.val, by omega⟩, (x ⟨3 * t.val + 1, by omega⟩, x ⟨3 * t.val + 2, by omega⟩))

/-- Central sign bit of the `L`-step boundary quaternion product on `3 * L` input wires. -/
def q8WordSign (L : ℕ) (x : Fin (3 * L) → Bool) : Bool :=
  q8SignBit (q8WordProd L (wiresToQ8Word L x))

private theorem q8_central_mul_sign (c q : Q) (hc : c.val % 4 = 0) :
    (mul c q).val % 4 = q.val % 4 ∧
      q8SignBit (mul c q) = otherOp (q8SignBit c) (q8SignBit q) := by
  decide +revert

private theorem q8_mul_assoc (a b d : Q) : mul (mul a b) d = mul a (mul b d) := by
  decide +revert

private theorem q8_mul_zero_left (q : Q) : mul 0 q = q := by
  decide +revert

private theorem q8WordProd_append_four {L : ℕ} (g : Fin (L + 4) → Q)
    (hCentral : (q8WordProd L (fun i => g ⟨i.val, by omega⟩)).val % 4 = 0) :
    (q8WordProd (L + 4) g).val % 4 =
        (q8WordProd 4 (fun r : Fin 4 => g ⟨L + r.val, by omega⟩)).val % 4 ∧
      q8SignBit (q8WordProd (L + 4) g) =
        otherOp (q8SignBit (q8WordProd L (fun i => g ⟨i.val, by omega⟩)))
          (q8SignBit (q8WordProd 4 (fun r : Fin 4 => g ⟨L + r.val, by omega⟩))) := by
  let c := q8WordProd L (fun i => g ⟨i.val, by omega⟩)
  let q0 := g ⟨L, by omega⟩
  let q1 := g ⟨L + 1, by omega⟩
  let q2 := g ⟨L + 2, by omega⟩
  let q3 := g ⟨L + 3, by omega⟩
  have hUnfoldL : q8WordProd (L + 4) g = mul (mul (mul (mul c q0) q1) q2) q3 := by
    show mul (mul (mul (mul (q8WordProd L (fun i => g i.castSucc.castSucc.castSucc.castSucc))
      (g ⟨L, by omega⟩)) (g ⟨L + 1, by omega⟩)) (g ⟨L + 2, by omega⟩)) (g ⟨L + 3, by omega⟩) =
      mul (mul (mul (mul c q0) q1) q2) q3
    rfl
  have hUnfold4 : q8WordProd 4 (fun r : Fin 4 => g ⟨L + r.val, by omega⟩) =
      mul (mul (mul q0 q1) q2) q3 := by
    show mul (mul (mul (mul 0 q0) q1) q2) q3 = mul (mul (mul q0 q1) q2) q3
    rw [q8_mul_zero_left q0]
  rw [hUnfoldL, q8_mul_assoc c q0 q1, q8_mul_assoc c (mul q0 q1) q2,
    q8_mul_assoc c (mul (mul q0 q1) q2) q3, ← hUnfold4]
  exact q8_central_mul_sign c _ hCentral

/-- Pure `Bool` parameterization of the 6-dimensional subspace of closed `Q₈` four-loops (`ab = 0`). -/
private def loop4WireBool (b0 b1 b2 b3 b4 b5 : Bool) : Fin 12 → Bool
  | ⟨0, _⟩ => false
  | ⟨1, _⟩ => xor (xor (xor b0 b2) b3) b4
  | ⟨2, _⟩ => xor (xor (xor b1 b2) b3) b5
  | ⟨3, _⟩ => false
  | ⟨4, _⟩ => b2
  | ⟨5, _⟩ => b4
  | ⟨6, _⟩ => false
  | ⟨7, _⟩ => xor b3 b5
  | ⟨8, _⟩ => b5
  | ⟨9, _⟩ => false
  | ⟨10, _⟩ => xor (xor b0 b4) b5
  | ⟨11, _⟩ => xor (xor (xor b1 b2) b3) b4

/-- Linear parameterization of the same 6-dimensional subspace over `ZMod 2`. -/
private def loop4WireLin : Fin 12 → ((Fin 6 → ZMod 2) →ₗ[ZMod 2] ZMod 2)
  | ⟨0, _⟩ => 0
  | ⟨1, _⟩ => coordProj 6 0 + coordProj 6 2 + coordProj 6 3 + coordProj 6 4
  | ⟨2, _⟩ => coordProj 6 1 + coordProj 6 2 + coordProj 6 3 + coordProj 6 5
  | ⟨3, _⟩ => 0
  | ⟨4, _⟩ => coordProj 6 2
  | ⟨5, _⟩ => coordProj 6 4
  | ⟨6, _⟩ => 0
  | ⟨7, _⟩ => coordProj 6 3 + coordProj 6 5
  | ⟨8, _⟩ => coordProj 6 5
  | ⟨9, _⟩ => 0
  | ⟨10, _⟩ => coordProj 6 0 + coordProj 6 4 + coordProj 6 5
  | ⟨11, _⟩ => coordProj 6 1 + coordProj 6 2 + coordProj 6 3 + coordProj 6 4

private theorem loop4_bool_central_and_eval (b0 b1 b2 b3 b4 b5 : Bool) :
    (q8WordProd 4 (wiresToQ8Word 4 (loop4WireBool b0 b1 b2 b3 b4 b5))).val % 4 = 0 ∧
      ab (ι (q8WordProd 4 (wiresToQ8Word 4 (loop4WireBool b0 b1 b2 b3 b4 b5)))) =
        (false, false, false) ∧
      q8WordSign 4 (loop4WireBool b0 b1 b2 b3 b4 b5) =
        xor (xor (xor (xor (b0 && b1) (b2 && b3)) (b4 && b5)) b0) b1 := by
  decide +revert

private theorem loop4WireLin_eq_bool (z : Fin 6 → ZMod 2) :
    (fun j : Fin 12 => z2b (loop4WireLin j z)) =
      loop4WireBool (z2b (z 0)) (z2b (z 1)) (z2b (z 2)) (z2b (z 3)) (z2b (z 4)) (z2b (z 5)) := by
  have hXor : ∀ x y : ZMod 2, z2b (x + y) = xor (z2b x) (z2b y) := by
    intro x y; fin_cases x <;> fin_cases y <;> decide
  have hZero : z2b (0 : ZMod 2) = false := by decide
  funext j
  fin_cases j <;>
    simp [loop4WireLin, loop4WireBool, coordProj, hXor, hZero]

private theorem loop4_central_and_eval (z : Fin 6 → ZMod 2) :
    (q8WordProd 4 (wiresToQ8Word 4 (fun j => z2b (loop4WireLin j z)))).val % 4 = 0 ∧
      ab (ι (q8WordProd 4 (wiresToQ8Word 4 (fun j => z2b (loop4WireLin j z))))) =
        (false, false, false) ∧
      b2z (q8WordSign 4 (fun j => z2b (loop4WireLin j z))) =
        z 0 * z 1 + z 2 * z 3 + z 4 * z 5 + z 0 + z 1 := by
  rw [loop4WireLin_eq_bool z]
  have hB := loop4_bool_central_and_eval
    (z2b (z 0)) (z2b (z 1)) (z2b (z 2)) (z2b (z 3)) (z2b (z 4)) (z2b (z 5))
  refine ⟨hB.1, hB.2.1, ?_⟩
  rw [hB.2.2]
  change b2z (otherOp (otherOp (otherOp (otherOp
    (changeOp (z2b (z 0)) (z2b (z 1)))
    (changeOp (z2b (z 2)) (z2b (z 3))))
    (changeOp (z2b (z 4)) (z2b (z 5))))
    (z2b (z 0))) (z2b (z 1))) = _
  simp only [b2z_other, b2z_change, b2z_z2b]

/-- **`3 * K` Closed-Loop Commutator Lower Bound at Algebraic Degree `2`:** Across `K` concatenated
closed `Q₈` four-loops (`4 * K` boundary quaternions on `12 * K` input wires), every 4-block has
identically trivial abelianization `ab = (false, false, false)` (so its product lies in
`{+1, −1} = ker(ab)` and every character `IsChar` vanishes on it) and algebraic degree `≤ 2`, yet
**every** shared-wire `(other, change)` circuit `D : Decider (12 * K)` computing `q8WordSign (4 * K)`
satisfies `3 * K ≤ D.changeCount`. -/
theorem q8ClosedFourLoopChain_changeCount_ge (K : ℕ) (D : Decider (12 * K))
    (hComputes : ∀ x : Fin (12 * K) → Bool,
      D.eval x = q8WordSign (4 * K) (fun idx => x ⟨idx.val, by omega⟩)) :
    3 * K ≤ D.changeCount := by
  -- Slice `Fin (2 * (3 * K)) → ZMod 2` into `K` blocks of `Fin 6 → ZMod 2`
  let blockProj (t : Fin K) :
      (Fin (2 * (3 * K)) → ZMod 2) →ₗ[ZMod 2] (Fin 6 → ZMod 2) :=
    LinearMap.pi fun r : Fin 6 => coordProj (2 * (3 * K)) ⟨6 * t.val + r.val, by omega⟩
  let wireLin (idx : Fin (12 * K)) : (Fin (2 * (3 * K)) → ZMod 2) →ₗ[ZMod 2] ZMod 2 :=
    (loop4WireLin ⟨idx.val % 12, by omega⟩).comp (blockProj ⟨idx.val / 12, by omega⟩)
  let φ : (Fin (2 * (3 * K)) → ZMod 2) → (Fin (12 * K) → Bool) :=
    fun z idx => z2b (wireLin idx z)
  have hAff : ∀ idx : Fin (12 * K), IsAffineOn ⊤ 0 (fun z => b2z (φ z idx)) := fun idx =>
    ⟨0, wireLin idx, fun z _ => by simp [φ]⟩
  apply symplectic_pullback_changeCount_ge (r := 3 * K) D φ hAff
  -- Evaluate the `4 * m`-prefix of `q8WordProd` by induction on `m ≤ K`
  have hPrefix : ∀ (m : ℕ) (hm : m ≤ K) (z : Fin (2 * (3 * K)) → ZMod 2),
      let gPrefix : Fin (4 * m) → Q := fun s =>
        wiresToQ8Word (4 * K) (fun idx => φ z ⟨idx.val, by omega⟩) ⟨s.val, by omega⟩
      (q8WordProd (4 * m) gPrefix).val % 4 = 0 ∧
        b2z (q8SignBit (q8WordProd (4 * m) gPrefix)) =
          ∑ t : Fin m,
            (let bz := blockProj ⟨t.val, Nat.lt_of_lt_of_le t.isLt hm⟩ z
             bz 0 * bz 1 + bz 2 * bz 3 + bz 4 * bz 5 + bz 0 + bz 1) := by
    intro m
    induction m with
    | zero =>
        intro _ z
        refine ⟨rfl, ?_⟩
        simp [q8WordProd, q8SignBit, b2z]
    | succ m ih =>
        intro hm z
        obtain ⟨hCentM, hSignM⟩ := ih (Nat.le_of_succ_le hm) z
        let gNext : Fin (4 * m + 4) → Q := fun s =>
          wiresToQ8Word (4 * K) (fun idx => φ z ⟨idx.val, by omega⟩) ⟨s.val, by omega⟩
        have hStep := q8WordProd_append_four (L := 4 * m) gNext hCentM
        have hBlockEq : (fun r : Fin 4 => gNext ⟨4 * m + r.val, by omega⟩) =
            wiresToQ8Word 4 (fun j => z2b (loop4WireLin j (blockProj ⟨m, hm⟩ z))) := by
          funext r
          simp only [gNext, wiresToQ8Word, φ, wireLin, LinearMap.comp_apply]
          have hT0 : (⟨(3 * (4 * m + r.val)) / 12, by omega⟩ : Fin K) = ⟨m, hm⟩ :=
            Fin.ext (by dsimp; omega)
          have hJ0 : (⟨(3 * (4 * m + r.val)) % 12, by omega⟩ : Fin 12) = ⟨3 * r.val, by omega⟩ :=
            Fin.ext (by dsimp; omega)
          have hT1 : (⟨(3 * (4 * m + r.val) + 1) / 12, by omega⟩ : Fin K) = ⟨m, hm⟩ :=
            Fin.ext (by dsimp; omega)
          have hJ1 : (⟨(3 * (4 * m + r.val) + 1) % 12, by omega⟩ : Fin 12) =
              ⟨3 * r.val + 1, by omega⟩ :=
            Fin.ext (by dsimp; omega)
          have hT2 : (⟨(3 * (4 * m + r.val) + 2) / 12, by omega⟩ : Fin K) = ⟨m, hm⟩ :=
            Fin.ext (by dsimp; omega)
          have hJ2 : (⟨(3 * (4 * m + r.val) + 2) % 12, by omega⟩ : Fin 12) =
              ⟨3 * r.val + 2, by omega⟩ :=
            Fin.ext (by dsimp; omega)
          rw [hT0, hJ0, hT1, hJ1, hT2, hJ2]
        have h4 := loop4_central_and_eval (blockProj ⟨m, hm⟩ z)
        refine ⟨?_, ?_⟩
        · change (q8WordProd (4 * m + 4) gNext).val % 4 = 0
          rw [hStep.1, hBlockEq]
          exact h4.1
        · change b2z (q8SignBit (q8WordProd (4 * m + 4) gNext)) = _
          rw [hStep.2, b2z_other, hSignM, hBlockEq]
          have h4Sign : b2z (q8SignBit (q8WordProd 4
              (wiresToQ8Word 4 (fun j => z2b (loop4WireLin j (blockProj ⟨m, hm⟩ z)))))) =
              (let bz := blockProj ⟨m, hm⟩ z
               bz 0 * bz 1 + bz 2 * bz 3 + bz 4 * bz 5 + bz 0 + bz 1) := h4.2.2
          rw [h4Sign, Fin.sum_univ_castSucc]
          rfl
  intro u v
  have hEvalZ : ∀ z : Fin (2 * (3 * K)) → ZMod 2,
      b2z (D.eval (φ z)) =
        ∑ t : Fin K,
          (let bz := blockProj t z
           bz 0 * bz 1 + bz 2 * bz 3 + bz 4 * bz 5 + bz 0 + bz 1) := by
    intro z
    rw [hComputes]
    exact (hPrefix K le_rfl z).2
  unfold delta2
  simp only [hEvalZ]
  have hSum4 : ∀ (f1 f2 f3 f4 : Fin K → ZMod 2),
      (∑ t, f1 t) + (∑ t, f2 t) + (∑ t, f3 t) + (∑ t, f4 t) =
        ∑ t, (f1 t + f2 t + f3 t + f4 t) := by
    intro f1 f2 f3 f4
    simp only [← Finset.sum_add_distrib]
  rw [hSum4]
  -- Match sum over `t : Fin K` of 3 pairs with sum over `s : Fin (3 * K)` in `AreaLawN.omega (3 * K)`
  have hTerm : ∀ t : Fin K,
      ((let bz := blockProj t (u + v)
        bz 0 * bz 1 + bz 2 * bz 3 + bz 4 * bz 5 + bz 0 + bz 1) +
       (let bz := blockProj t u
        bz 0 * bz 1 + bz 2 * bz 3 + bz 4 * bz 5 + bz 0 + bz 1) +
       (let bz := blockProj t v
        bz 0 * bz 1 + bz 2 * bz 3 + bz 4 * bz 5 + bz 0 + bz 1) +
       (let bz := blockProj t 0
        bz 0 * bz 1 + bz 2 * bz 3 + bz 4 * bz 5 + bz 0 + bz 1)) =
      ∑ r : Fin 3,
        (u ⟨2 * (3 * t.val + r.val), by omega⟩ * v ⟨2 * (3 * t.val + r.val) + 1, by omega⟩ +
         u ⟨2 * (3 * t.val + r.val) + 1, by omega⟩ * v ⟨2 * (3 * t.val + r.val), by omega⟩) := by
    intro t
    simp only [map_add, map_zero, Pi.add_apply, Pi.zero_apply, Fin.sum_univ_three]
    dsimp only [blockProj, coordProj, LinearMap.pi_apply, LinearMap.proj_apply, Fin.isValue,
      Fin.val_zero, Fin.val_one]
    have hv2 : ((2 : Fin 3) : ℕ) = 2 := rfl
    have hv62 : ((2 : Fin 6) : ℕ) = 2 := rfl
    have hv63 : ((3 : Fin 6) : ℕ) = 3 := rfl
    have hv64 : ((4 : Fin 6) : ℕ) = 4 := rfl
    have hv65 : ((5 : Fin 6) : ℕ) = 5 := rfl
    simp only [hv2, hv62, hv63, hv64, hv65]
    have c1 := zmod2_add_self (u ⟨6 * t.val + 0, by omega⟩ * u ⟨6 * t.val + 1, by omega⟩)
    have c2 := zmod2_add_self (v ⟨6 * t.val + 0, by omega⟩ * v ⟨6 * t.val + 1, by omega⟩)
    have c3 := zmod2_add_self (u ⟨6 * t.val + 2, by omega⟩ * u ⟨6 * t.val + 3, by omega⟩)
    have c4 := zmod2_add_self (v ⟨6 * t.val + 2, by omega⟩ * v ⟨6 * t.val + 3, by omega⟩)
    have c5 := zmod2_add_self (u ⟨6 * t.val + 4, by omega⟩ * u ⟨6 * t.val + 5, by omega⟩)
    have c6 := zmod2_add_self (v ⟨6 * t.val + 4, by omega⟩ * v ⟨6 * t.val + 5, by omega⟩)
    have l1 := zmod2_add_self (u ⟨6 * t.val + 0, by omega⟩)
    have l2 := zmod2_add_self (v ⟨6 * t.val + 0, by omega⟩)
    have l3 := zmod2_add_self (u ⟨6 * t.val + 1, by omega⟩)
    have l4 := zmod2_add_self (v ⟨6 * t.val + 1, by omega⟩)
    have e0 : (⟨2 * (3 * t.val + 0), by omega⟩ : Fin (2 * (3 * K))) = ⟨6 * t.val + 0, by omega⟩ :=
      Fin.ext (by dsimp; omega)
    have e1 : (⟨2 * (3 * t.val + 0) + 1, by omega⟩ : Fin (2 * (3 * K))) = ⟨6 * t.val + 1, by omega⟩ :=
      Fin.ext (by dsimp; omega)
    have e2 : (⟨2 * (3 * t.val + 1), by omega⟩ : Fin (2 * (3 * K))) = ⟨6 * t.val + 2, by omega⟩ :=
      Fin.ext (by dsimp; omega)
    have e3 : (⟨2 * (3 * t.val + 1) + 1, by omega⟩ : Fin (2 * (3 * K))) = ⟨6 * t.val + 3, by omega⟩ :=
      Fin.ext (by dsimp; omega)
    have e4 : (⟨2 * (3 * t.val + 2), by omega⟩ : Fin (2 * (3 * K))) = ⟨6 * t.val + 4, by omega⟩ :=
      Fin.ext (by dsimp; omega)
    have e5 : (⟨2 * (3 * t.val + 2) + 1, by omega⟩ : Fin (2 * (3 * K))) = ⟨6 * t.val + 5, by omega⟩ :=
      Fin.ext (by dsimp; omega)
    rw [e0, e1, e2, e3, e4, e5]
    linear_combination c1 + c2 + c3 + c4 + c5 + c6 + l1 + l2 + l3 + l4
  rw [Finset.sum_congr rfl (fun t _ => hTerm t)]
  rw [AreaLawN.omega_apply]
  let F : Fin K × Fin 3 → ZMod 2 := fun p =>
    u ⟨2 * (3 * p.1.val + p.2.val), by omega⟩ * v ⟨2 * (3 * p.1.val + p.2.val) + 1, by omega⟩ +
      u ⟨2 * (3 * p.1.val + p.2.val) + 1, by omega⟩ * v ⟨2 * (3 * p.1.val + p.2.val), by omega⟩
  change (∑ t : Fin K, ∑ r : Fin 3, F (t, r)) = _
  rw [← Fintype.sum_prod_type F]
  let eIdx : Fin K × Fin 3 ≃ Fin (3 * K) :=
    { toFun := fun ⟨t, r⟩ => ⟨3 * t.val + r.val, by omega⟩
      invFun := fun i => (⟨i.val / 3, by omega⟩, ⟨i.val % 3, by omega⟩)
      left_inv := fun ⟨t, r⟩ => by
        (ext <;> simp); omega
      right_inv := fun i => by
        ext; simp; omega }
  exact Fintype.sum_equiv eIdx F _ (fun ⟨t, r⟩ => rfl)

/-! ## 3. Inductive delocalized `Q₈` sphere holonomy (`2 * N + 4` faces) and genus-1 torus reversal -/

/-- Group inverse in `Q₈` (`QuaternionClass.Q`). -/
def qInv (q : Q) : Q :=
  if q.val % 4 = 0 then q else ⟨(q.val + 4) % 8, Nat.mod_lt _ (by decide)⟩

theorem qInv_mul_cancel (q : Q) : mul q (qInv q) = 0 ∧ mul (qInv q) q = 0 := by
  revert q; decide

/-- Oriented triangle boundary `(e₁^{±1}, e₂^{±1}, e₃^{±1})` over `E` edges. -/
abbrev TriFace (E : ℕ) := (Fin E × Bool) × (Fin E × Bool) × (Fin E × Bool)

/-- System of `F` oriented triangle faces over `E` edges. -/
abbrev TriSystem (E F : ℕ) := Fin F → TriFace E

/-- Signed edge evaluation (`true ↦ a e`, `false ↦ qInv (a e)`). -/
def evalOrientedEdge {E : ℕ} (a : Fin E → Q) (es : Fin E × Bool) : Q :=
  if es.2 then a es.1 else qInv (a es.1)

/-- Non-abelian `Q₈` holonomy around face `f`. -/
def faceHol {E F : ℕ} (sys : TriSystem E F) (a : Fin E → Q) (f : Fin F) : Q :=
  let tf := sys f
  mul (mul (evalOrientedEdge a tf.1) (evalOrientedEdge a tf.2.1)) (evalOrientedEdge a tf.2.2)

/-- Base `S²` tetrahedron triangulation (`K₄` cubic dual: `E = 6` edges, `F = 4` faces). -/
def tetraSys : TriSystem 6 4
  | ⟨0, _⟩ => ((0, true), (3, true), (1, false))
  | ⟨1, _⟩ => ((1, true), (5, true), (2, false))
  | ⟨2, _⟩ => ((2, true), (4, false), (0, false))
  | ⟨3, _⟩ => ((4, true), (5, false), (3, false))

private theorem q8_tri_solve_mid (x y z : Q) (h : mul (mul x y) (qInv z) = 0) :
    y = mul (qInv x) z := by
  revert x y z; decide

private theorem q8_tri_solve_mid_inv (x y z : Q) (h : mul (mul x (qInv y)) (qInv z) = 0) :
    y = mul (qInv z) x := by
  revert x y z; decide

private theorem q8_tetra_van_kampen (e0 e1 e2 : Q) :
    mul (mul (mul (qInv e0) e2) (qInv (mul (qInv e1) e2))) (qInv (mul (qInv e0) e1)) = 0 := by
  revert e0 e1 e2; decide

theorem tetra_van_kampen_closure (a : Fin 6 → Q)
    (h0 : faceHol tetraSys a 0 = 0)
    (h1 : faceHol tetraSys a 1 = 0)
    (h2 : faceHol tetraSys a 2 = 0) :
    faceHol tetraSys a 3 = 0 := by
  have he3 : a 3 = mul (qInv (a 0)) (a 1) := q8_tri_solve_mid (a 0) (a 3) (a 1) h0
  have he5 : a 5 = mul (qInv (a 1)) (a 2) := q8_tri_solve_mid (a 1) (a 5) (a 2) h1
  have he4 : a 4 = mul (qInv (a 0)) (a 2) := q8_tri_solve_mid_inv (a 2) (a 4) (a 0) h2
  change mul (mul (a 4) (qInv (a 5))) (qInv (a 3)) = 0
  rw [he3, he5, he4]
  exact q8_tetra_van_kampen (a 0) (a 1) (a 2)

private theorem q8_solve_spoke (x d2 d1 : Q) (h : mul (mul x d2) (qInv d1) = 0) :
    x = mul d1 (qInv d2) := by
  decide +revert

private theorem q8_spoke_telescope (d1 d2 d3 : Q) :
    mul (mul d1 (qInv d2)) (mul d2 (qInv d3)) = mul d1 (qInv d3) := by
  decide +revert

private theorem q8_subdiv_forward (x1 x2 d1 d2 d3 : Q)
    (ha : mul (mul x1 d2) (qInv d1) = 0)
    (hb : mul (mul x2 d3) (qInv d2) = 0) :
    mul x1 x2 = mul d1 (qInv d3) := by
  rw [q8_solve_spoke x1 d2 d1 ha, q8_solve_spoke x2 d3 d2 hb]
  exact q8_spoke_telescope d1 d2 d3

private theorem q8_subdiv_central_aux (x3 d1 d3 c : Q) (hc : c = 0 ∨ c = 4) :
    mul (mul x3 d1) (qInv d3) = c ↔ mul (mul (mul d1 (qInv d3)) x3) 0 = c := by
  decide +revert

private theorem q8_subdiv_central (w x3 d1 d3 c : Q)
    (hw : w = mul d1 (qInv d3))
    (hc : c = 0 ∨ c = 4) :
    mul (mul x3 d1) (qInv d3) = c ↔ mul (mul w x3) 0 = c := by
  subst hw
  exact q8_subdiv_central_aux x3 d1 d3 c hc

private theorem mul_zero_right_q8 (q : Q) : mul q 0 = q := by
  decide +revert

private theorem q8_cancel_inv_q0 (x : Q) : mul (mul x (qInv x)) (qInv 0) = 0 := by
  decide +revert

private theorem q8_cancel_prod_inv (x1 x2 : Q) :
    mul (mul x2 (qInv (mul x1 x2))) (qInv (qInv x1)) = 0 := by
  decide +revert

private theorem q8_central_swap_0 (w x3 : Q) (h : mul w x3 = 0) :
    mul (mul x3 0) (qInv (qInv w)) = 0 := by
  decide +revert

private theorem q8_central_swap_4 (w x3 : Q) (h : mul w x3 = 4) :
    mul (mul x3 0) (qInv (qInv w)) = 4 := by
  decide +revert

private theorem q8_cancel_self_inv (x2 x3 : Q) :
    mul (mul x2 (mul 4 x3)) (qInv (mul x2 (mul 4 x3))) = 0 := by
  decide +revert

private theorem q8_mul_four_inv (x3 : Q) :
    mul (mul x3 0) (qInv (mul 4 x3)) = 4 := by
  decide +revert

/-- Stellar subdivision step directly from `(3 * N + 6, 2 * N + 4)` to
`(3 * (N + 1) + 6, 2 * (N + 1) + 4)`. -/
def subdivideSphere (N : ℕ) (sys : TriSystem (3 * N + 6) (2 * N + 4)) :
    TriSystem (3 * (N + 1) + 6) (2 * (N + 1) + 4) :=
  let liftEdge (es : Fin (3 * N + 6) × Bool) : Fin (3 * (N + 1) + 6) × Bool :=
    (⟨es.1.val, by omega⟩, es.2)
  let tf := sys ⟨2 * N + 3, by omega⟩
  let d1 : Fin (3 * (N + 1) + 6) := ⟨3 * N + 6, by omega⟩
  let d2 : Fin (3 * (N + 1) + 6) := ⟨3 * N + 7, by omega⟩
  let d3 : Fin (3 * (N + 1) + 6) := ⟨3 * N + 8, by omega⟩
  fun idx =>
    if hlt : idx.val < 2 * N + 3 then
      let old := sys ⟨idx.val, by omega⟩
      (liftEdge old.1, liftEdge old.2.1, liftEdge old.2.2)
    else if idx.val = 2 * N + 3 then
      (liftEdge tf.1, (d2, true), (d1, false))
    else if idx.val = 2 * N + 4 then
      (liftEdge tf.2.1, (d3, true), (d2, false))
    else
      (liftEdge tf.2.2, (d1, true), (d3, false))

/-- Infinite family of triangulated `S²` spheres (`3 * N + 6` edges, `2 * N + 4` faces). -/
def sphereSys : (N : ℕ) → TriSystem (3 * N + 6) (2 * N + 4)
  | 0 => tetraSys
  | N + 1 => subdivideSphere N (sphereSys N)

/-- Target holonomy charges on `sphereSys N` (`0 = +1` everywhere vs `4 = −1` on the last face). -/
def sphereTarget (N : ℕ) (twisted : Bool) (f : Fin (2 * N + 4)) : Q :=
  if twisted && decide (f.val = 2 * N + 3) then 4 else 0

/-- **Van Kampen `S²` Closure for All `N`:** Any `Q₈` edge assignment on `sphereSys N` with `+1`
holonomy on the first `2 * N + 3` faces automatically has `+1` holonomy on the last face. -/
theorem sphereSys_van_kampen_closure :
    ∀ (N : ℕ) (a : Fin (3 * N + 6) → Q),
      (∀ f : Fin (2 * N + 4), f.val < 2 * N + 3 → faceHol (sphereSys N) a f = 0) →
      faceHol (sphereSys N) a ⟨2 * N + 3, by omega⟩ = 0
  | 0, a, hPrev =>
      tetra_van_kampen_closure a
        (hPrev 0 (by decide))
        (hPrev 1 (by decide))
        (hPrev 2 (by decide))
  | N + 1, a, hPrev => by
      let aOld : Fin (3 * N + 6) → Q := fun e => a ⟨e.val, by omega⟩
      have hOld : ∀ f : Fin (2 * N + 4), f.val < 2 * N + 3 →
          faceHol (sphereSys N) aOld f = 0 := by
        intro f hf
        have hlt : f.val < 2 * (N + 1) + 3 := by omega
        have hNew := hPrev ⟨f.val, by omega⟩ hlt
        unfold faceHol sphereSys subdivideSphere at hNew
        simp only [hf, ↓reduceDIte] at hNew
        simpa [faceHol, evalOrientedEdge, aOld] using hNew
      have hLastOld := sphereSys_van_kampen_closure N aOld hOld
      have hSubA := hPrev ⟨2 * N + 3, by omega⟩ (by dsimp; omega)
      have hSubB := hPrev ⟨2 * N + 4, by omega⟩ (by dsimp; omega)
      let tf := (sphereSys N) ⟨2 * N + 3, by omega⟩
      let x1 := evalOrientedEdge aOld tf.1
      let x2 := evalOrientedEdge aOld tf.2.1
      let x3 := evalOrientedEdge aOld tf.2.2
      let d1 := a ⟨3 * N + 6, by omega⟩
      let d2 := a ⟨3 * N + 7, by omega⟩
      let d3 := a ⟨3 * N + 8, by omega⟩
      have ha' : mul (mul x1 d2) (qInv d1) = 0 := by
        unfold faceHol sphereSys subdivideSphere at hSubA
        have hlt : ¬ (2 * N + 3 < 2 * N + 3) := by omega
        simp only [hlt, ↓reduceDIte, evalOrientedEdge] at hSubA
        simpa [x1, d1, d2, tf, evalOrientedEdge, aOld] using hSubA
      have hb' : mul (mul x2 d3) (qInv d2) = 0 := by
        unfold faceHol sphereSys subdivideSphere at hSubB
        have hlt : ¬ (2 * N + 4 < 2 * N + 3) := by omega
        have hne : ¬ (2 * N + 4 = 2 * N + 3) := by omega
        simp only [hlt, hne, ↓reduceDIte, evalOrientedEdge] at hSubB
        simpa [x2, d2, d3, tf, evalOrientedEdge, aOld] using hSubB
      have hFwd := q8_subdiv_forward x1 x2 d1 d2 d3 ha' hb'
      have hEquiv := q8_subdiv_central (mul x1 x2) x3 d1 d3 0 hFwd (.inl rfl)
      rw [mul_zero_right_q8] at hEquiv
      have hOldProd : mul (mul x1 x2) x3 = 0 := by
        simpa [faceHol, tf, x1, x2, x3] using hLastOld
      have hFinal : mul (mul x3 d1) (qInv d3) = 0 := hEquiv.mpr hOldProd
      unfold faceHol sphereSys subdivideSphere
      have hlt : ¬ (2 * (N + 1) + 3 < 2 * N + 3) := by omega
      have hne1 : ¬ (2 * (N + 1) + 3 = 2 * N + 3) := by omega
      have hne2 : ¬ (2 * (N + 1) + 3 = 2 * N + 4) := by omega
      simp only [hlt, hne1, hne2, ↓reduceDIte]
      simpa [x3, d1, d3, tf, evalOrientedEdge, aOld] using hFinal

private theorem faceHol_sphereSys_succ_lt (N : ℕ) (a : Fin (3 * (N + 1) + 6) → Q)
    (f : Fin (2 * (N + 1) + 4)) (hf : f.val < 2 * N + 3) :
    faceHol (sphereSys (N + 1)) a f =
      faceHol (sphereSys N) (fun e => a ⟨e.val, by omega⟩) ⟨f.val, by omega⟩ := by
  change faceHol (subdivideSphere N (sphereSys N)) a f = _
  unfold faceHol subdivideSphere
  simp only [hf, ↓reduceDIte, evalOrientedEdge]

private theorem faceHol_sphereSys_succ_eq0 (N : ℕ) (a : Fin (3 * (N + 1) + 6) → Q)
    (f : Fin (2 * (N + 1) + 4)) (hf0 : f.val = 2 * N + 3) :
    faceHol (sphereSys (N + 1)) a f =
      mul (mul (evalOrientedEdge (fun e => a ⟨e.val, by omega⟩)
                 ((sphereSys N) ⟨2 * N + 3, by omega⟩).1)
               (a ⟨3 * N + 7, by omega⟩))
          (qInv (a ⟨3 * N + 6, by omega⟩)) := by
  have hlt : ¬ (2 * N + 3 < 2 * N + 3) := by omega
  change faceHol (subdivideSphere N (sphereSys N)) a f = _
  unfold faceHol subdivideSphere
  simp only [hf0, hlt, ↓reduceDIte, ↓reduceIte, evalOrientedEdge]; rfl

private theorem faceHol_sphereSys_succ_eq1 (N : ℕ) (a : Fin (3 * (N + 1) + 6) → Q)
    (f : Fin (2 * (N + 1) + 4)) (hf1 : f.val = 2 * N + 4) :
    faceHol (sphereSys (N + 1)) a f =
      mul (mul (evalOrientedEdge (fun e => a ⟨e.val, by omega⟩)
                 ((sphereSys N) ⟨2 * N + 3, by omega⟩).2.1)
               (a ⟨3 * N + 8, by omega⟩))
          (qInv (a ⟨3 * N + 7, by omega⟩)) := by
  have hlt : ¬ (2 * N + 4 < 2 * N + 3) := by omega
  have hne0 : ¬ (2 * N + 4 = 2 * N + 3) := by omega
  change faceHol (subdivideSphere N (sphereSys N)) a f = _
  unfold faceHol subdivideSphere
  simp only [hf1, hlt, hne0, ↓reduceDIte, ↓reduceIte, evalOrientedEdge]; rfl

private theorem faceHol_sphereSys_succ_eq2 (N : ℕ) (a : Fin (3 * (N + 1) + 6) → Q)
    (f : Fin (2 * (N + 1) + 4)) (hf2 : f.val = 2 * N + 5) :
    faceHol (sphereSys (N + 1)) a f =
      mul (mul (evalOrientedEdge (fun e => a ⟨e.val, by omega⟩)
                 ((sphereSys N) ⟨2 * N + 3, by omega⟩).2.2)
               (a ⟨3 * N + 6, by omega⟩))
          (qInv (a ⟨3 * N + 8, by omega⟩)) := by
  have hlt : ¬ (2 * N + 5 < 2 * N + 3) := by omega
  have hne0 : ¬ (2 * N + 5 = 2 * N + 3) := by omega
  have hne1 : ¬ (2 * N + 5 = 2 * N + 4) := by omega
  change faceHol (subdivideSphere N (sphereSys N)) a f = _
  unfold faceHol subdivideSphere
  simp only [hf2, hlt, hne0, hne1, ↓reduceDIte, ↓reduceIte, evalOrientedEdge]; rfl

/-- **1. Untwisted `S²` Satisfiability for All `N`:** `sphereTarget N false` (`+1` everywhere) is
satisfiable for every `N : ℕ`. -/
theorem sphereSys_untwisted_sat :
    ∀ N : ℕ, ∃ a : Fin (3 * N + 6) → Q,
      ∀ f : Fin (2 * N + 4), faceHol (sphereSys N) a f = sphereTarget N false f
  | 0 => ⟨![1, 2, 3, 7, 2, 5], by decide⟩
  | N + 1 => by
      obtain ⟨aOld, hOld⟩ := sphereSys_untwisted_sat N
      let tf := (sphereSys N) ⟨2 * N + 3, by omega⟩
      let x1 := evalOrientedEdge aOld tf.1
      let x2 := evalOrientedEdge aOld tf.2.1
      let x3 := evalOrientedEdge aOld tf.2.2
      let aNew : Fin (3 * (N + 1) + 6) → Q := fun e =>
        if h : e.val < 3 * N + 6 then aOld ⟨e.val, h⟩
        else if e.val = 3 * N + 6 then 0
        else if e.val = 3 * N + 7 then qInv x1
        else qInv (mul x1 x2)
      have hOldFun : (fun e : Fin (3 * N + 6) => aNew ⟨e.val, by omega⟩) = aOld := by
        funext e; simp [aNew, e.isLt]
      have hN6 : aNew ⟨3 * N + 6, by omega⟩ = 0 := by simp [aNew]
      have hN7 : aNew ⟨3 * N + 7, by omega⟩ = qInv x1 := by simp [aNew]
      have hN8 : aNew ⟨3 * N + 8, by omega⟩ = qInv (mul x1 x2) := by simp [aNew]
      refine ⟨aNew, fun f => ?_⟩
      simp only [sphereTarget, Bool.false_and, Bool.false_eq_true, ↓reduceIte]
      by_cases hf : f.val < 2 * N + 3
      · rw [faceHol_sphereSys_succ_lt N aNew f hf, hOldFun]
        have hEqOld := hOld ⟨f.val, by omega⟩
        simpa [sphereTarget] using hEqOld
      · by_cases hf0 : f.val = 2 * N + 3
        · rw [faceHol_sphereSys_succ_eq0 N aNew f hf0, hOldFun, hN7, hN6]
          exact q8_cancel_inv_q0 x1
        · by_cases hf1 : f.val = 2 * N + 4
          · rw [faceHol_sphereSys_succ_eq1 N aNew f hf1, hOldFun, hN8, hN7]
            exact q8_cancel_prod_inv x1 x2
          · have hf2 : f.val = 2 * N + 5 := by omega
            have hOldLast := hOld ⟨2 * N + 3, by omega⟩
            simp only [sphereTarget, Bool.false_and, Bool.false_eq_true, ↓reduceIte] at hOldLast
            have hProd : mul (mul x1 x2) x3 = 0 := by
              simpa [faceHol, tf, x1, x2, x3] using hOldLast
            rw [faceHol_sphereSys_succ_eq2 N aNew f hf2, hOldFun, hN6, hN8]
            exact q8_central_swap_0 (mul x1 x2) x3 hProd

/-- **2. Single-Defect `−1 = [i, j]` `S²` Unsatisfiability for All `N`:** `sphereTarget N true` is
unsatisfiable for every `N : ℕ`. -/
theorem sphereSys_twisted_unsat (N : ℕ) :
    ¬ ∃ a : Fin (3 * N + 6) → Q,
      ∀ f : Fin (2 * N + 4), faceHol (sphereSys N) a f = sphereTarget N true f := by
  rintro ⟨a, ha⟩
  have hPrev : ∀ f : Fin (2 * N + 4), f.val < 2 * N + 3 → faceHol (sphereSys N) a f = 0 := by
    intro f hf
    have h := ha f
    have hne : f.val ≠ 2 * N + 3 := by omega
    simpa [sphereTarget, hne] using h
  have hZero := sphereSys_van_kampen_closure N a hPrev
  have hFour := ha ⟨2 * N + 3, by omega⟩
  simp only [sphereTarget, Bool.true_and, decide_true, ↓reduceIte] at hFour
  rw [hZero] at hFour
  exact absurd hFour (by decide)

/-- **3. Maximal `(2 * N + 3)`-Local `{0, 1}`-Delocalization for All `N`:** Deleting **any** single
face `f_skip : Fin (2 * N + 4)` makes the `−1`-twisted sphere system `sphereTarget N true`
satisfiable! -/
theorem sphereSys_twisted_punctured_sat :
    ∀ (N : ℕ) (f_skip : Fin (2 * N + 4)),
      ∃ a : Fin (3 * N + 6) → Q,
        ∀ f : Fin (2 * N + 4), f ≠ f_skip → faceHol (sphereSys N) a f = sphereTarget N true f
  | 0, f_skip => by
      fin_cases f_skip
      · exact ⟨![1, 2, 3, 3, 2, 5], by decide⟩
      · exact ⟨![1, 2, 3, 7, 2, 1], by decide⟩
      · exact ⟨![1, 2, 3, 7, 6, 5], by decide⟩
      · exact ⟨![1, 2, 3, 7, 2, 5], by decide⟩
  | N + 1, f_skip => by
      by_cases hSkipOld : f_skip.val < 2 * N + 3
      · obtain ⟨aOld, hOld⟩ := sphereSys_twisted_punctured_sat N ⟨f_skip.val, by omega⟩
        let tf := (sphereSys N) ⟨2 * N + 3, by omega⟩
        let x1 := evalOrientedEdge aOld tf.1
        let x2 := evalOrientedEdge aOld tf.2.1
        let x3 := evalOrientedEdge aOld tf.2.2
        let aNew : Fin (3 * (N + 1) + 6) → Q := fun e =>
          if h : e.val < 3 * N + 6 then aOld ⟨e.val, h⟩
          else if e.val = 3 * N + 6 then 0
          else if e.val = 3 * N + 7 then qInv x1
          else qInv (mul x1 x2)
        have hOldFun : (fun e : Fin (3 * N + 6) => aNew ⟨e.val, by omega⟩) = aOld := by
          funext e; simp [aNew, e.isLt]
        have hN6 : aNew ⟨3 * N + 6, by omega⟩ = 0 := by simp [aNew]
        have hN7 : aNew ⟨3 * N + 7, by omega⟩ = qInv x1 := by simp [aNew]
        have hN8 : aNew ⟨3 * N + 8, by omega⟩ = qInv (mul x1 x2) := by simp [aNew]
        refine ⟨aNew, fun f hfNe => ?_⟩
        by_cases hf : f.val < 2 * N + 3
        · have hOldNe : (⟨f.val, by omega⟩ : Fin (2 * N + 4)) ≠ ⟨f_skip.val, by omega⟩ := by
            intro hEq
            exact hfNe (Fin.ext (Fin.mk.inj hEq))
          have hEq := hOld ⟨f.val, by omega⟩ hOldNe
          have hNotLastOld : f.val ≠ 2 * N + 3 := by omega
          have hNotLastNew : f.val ≠ 2 * (N + 1) + 3 := by omega
          simp only [sphereTarget, hNotLastOld, decide_false, Bool.and_false,
            Bool.false_eq_true, ↓reduceIte] at hEq
          simp only [sphereTarget, hNotLastNew, decide_false, Bool.and_false,
            Bool.false_eq_true, ↓reduceIte]
          rw [faceHol_sphereSys_succ_lt N aNew f hf, hOldFun]
          exact hEq
        · by_cases hf0 : f.val = 2 * N + 3
          · have hNotLastNew : f.val ≠ 2 * (N + 1) + 3 := by omega
            simp only [sphereTarget, hNotLastNew, decide_false, Bool.and_false,
              Bool.false_eq_true, ↓reduceIte]
            rw [faceHol_sphereSys_succ_eq0 N aNew f hf0, hOldFun, hN7, hN6]
            exact q8_cancel_inv_q0 x1
          · by_cases hf1 : f.val = 2 * N + 4
            · have hNotLastNew : f.val ≠ 2 * (N + 1) + 3 := by omega
              simp only [sphereTarget, hNotLastNew, decide_false, Bool.and_false,
                Bool.false_eq_true, ↓reduceIte]
              rw [faceHol_sphereSys_succ_eq1 N aNew f hf1, hOldFun, hN8, hN7]
              exact q8_cancel_prod_inv x1 x2
            · have hf2 : f.val = 2 * N + 5 := by omega
              have hfLast : f.val = 2 * (N + 1) + 3 := by omega
              simp only [sphereTarget, hfLast, decide_true, Bool.and_true, ↓reduceIte]
              have hLastNe : (⟨2 * N + 3, by omega⟩ : Fin (2 * N + 4)) ≠ ⟨f_skip.val, by omega⟩ := by
                intro hEq; have hv := congrArg Fin.val hEq; dsimp at hv; omega
              have hOldLast := hOld ⟨2 * N + 3, by omega⟩ hLastNe
              simp only [sphereTarget, decide_true, Bool.and_true, ↓reduceIte] at hOldLast
              have hProd4 : mul (mul x1 x2) x3 = 4 := by
                simpa [faceHol, tf, x1, x2, x3] using hOldLast
              rw [faceHol_sphereSys_succ_eq2 N aNew f hf2, hOldFun, hN6, hN8]
              exact q8_central_swap_4 (mul x1 x2) x3 hProd4
      · obtain ⟨aOld, hOld⟩ := sphereSys_untwisted_sat N
        let tf := (sphereSys N) ⟨2 * N + 3, by omega⟩
        let x1 := evalOrientedEdge aOld tf.1
        let x2 := evalOrientedEdge aOld tf.2.1
        let x3 := evalOrientedEdge aOld tf.2.2
        let d2Choice : Q :=
          if f_skip.val = 2 * N + 3 then mul x2 (mul 4 x3) else qInv x1
        let d3Choice : Q :=
          if f_skip.val = 2 * N + 5 then qInv (mul x1 x2) else mul 4 x3
        let aNew : Fin (3 * (N + 1) + 6) → Q := fun e =>
          if h : e.val < 3 * N + 6 then aOld ⟨e.val, h⟩
          else if e.val = 3 * N + 6 then 0
          else if e.val = 3 * N + 7 then d2Choice
          else d3Choice
        have hOldFun : (fun e : Fin (3 * N + 6) => aNew ⟨e.val, by omega⟩) = aOld := by
          funext e; simp [aNew, e.isLt]
        have hN6 : aNew ⟨3 * N + 6, by omega⟩ = 0 := by simp [aNew]
        have hN7 : aNew ⟨3 * N + 7, by omega⟩ = d2Choice := by simp [aNew]
        have hN8 : aNew ⟨3 * N + 8, by omega⟩ = d3Choice := by simp [aNew]
        refine ⟨aNew, fun f hfNe => ?_⟩
        by_cases hf : f.val < 2 * N + 3
        · have hEq := hOld ⟨f.val, by omega⟩
          simp only [sphereTarget, Bool.false_and, Bool.false_eq_true, ↓reduceIte] at hEq
          have hNotLastNew : f.val ≠ 2 * (N + 1) + 3 := by omega
          simp only [sphereTarget, hNotLastNew, decide_false, Bool.and_false,
            Bool.false_eq_true, ↓reduceIte]
          rw [faceHol_sphereSys_succ_lt N aNew f hf, hOldFun]
          exact hEq
        · by_cases hf0 : f.val = 2 * N + 3
          · have hSkipNe : f_skip.val ≠ 2 * N + 3 := fun hEq =>
              hfNe (Fin.ext (by omega))
            have hNotLastNew : f.val ≠ 2 * (N + 1) + 3 := by omega
            simp only [sphereTarget, hNotLastNew, decide_false, Bool.and_false,
              Bool.false_eq_true, ↓reduceIte]
            rw [faceHol_sphereSys_succ_eq0 N aNew f hf0, hOldFun, hN7, hN6]
            simp only [d2Choice, hSkipNe, ↓reduceIte]
            exact q8_cancel_inv_q0 x1
          · by_cases hf1 : f.val = 2 * N + 4
            · have hNotLastNew : f.val ≠ 2 * (N + 1) + 3 := by omega
              simp only [sphereTarget, hNotLastNew, decide_false, Bool.and_false,
                Bool.false_eq_true, ↓reduceIte]
              rw [faceHol_sphereSys_succ_eq1 N aNew f hf1, hOldFun, hN8, hN7]
              by_cases hSkip3 : f_skip.val = 2 * N + 3
              · have h35 : ¬ (2 * N + 3 = 2 * N + 5) := by omega
                simp only [d2Choice, d3Choice, hSkip3, h35, ↓reduceIte]
                exact q8_cancel_self_inv x2 x3
              · have hSkip5 : f_skip.val = 2 * N + 5 := by
                  have hSkipNe4 : f_skip.val ≠ 2 * N + 4 := fun hEq =>
                    hfNe (Fin.ext (by omega))
                  omega
                have h53 : ¬ (2 * N + 5 = 2 * N + 3) := by omega
                simp only [d2Choice, d3Choice, hSkip5, h53, ↓reduceIte]
                exact q8_cancel_prod_inv x1 x2
            · have hf2 : f.val = 2 * N + 5 := by omega
              have hfLast : f.val = 2 * (N + 1) + 3 := by omega
              have hSkipNe5 : f_skip.val ≠ 2 * N + 5 := fun hEq =>
                hfNe (Fin.ext (by omega))
              simp only [sphereTarget, hfLast, decide_true, Bool.and_true, ↓reduceIte]
              rw [faceHol_sphereSys_succ_eq2 N aNew f hf2, hOldFun, hN6, hN8]
              simp only [d3Choice, hSkipNe5, ↓reduceIte]
              exact q8_mul_four_inv x3

/-- **4. Complete Abelian Character Blindness (`BoundaryCharacters.IsChar`):** Every `ℤ/2` character
`χ` of `G = Q₈ × ℤ/2` takes identical values (`false`) on `sphereTarget N false` and
`sphereTarget N true` at every face `f` for every `N : ℕ`. -/
theorem sphereSys_abelian_blind (N : ℕ)
    (χ : ObeliskV6.Bridges.QuaternionFourClass.G → Bool) (hχ : IsChar χ)
    (f : Fin (2 * N + 4)) :
    χ (ι (sphereTarget N true f)) = χ (ι (sphereTarget N false f)) ∧
      ab (ι (sphereTarget N true f)) = ab (ι (sphereTarget N false f)) := by
  have hDot0 : ∀ u : Bool × Bool × Bool,
      ObeliskV6.Bridges.BoundaryCharacters.dot3 u (false, false, false) = false := by
    decide
  have hChar0 : χ (ι 0) = false := by
    rw [ObeliskV6.Bridges.BoundaryCharacters.char_classification χ hχ (ι 0)]
    have hab0 : ab (ι 0) = (false, false, false) := by decide
    rw [hab0]
    exact hDot0 _
  have hChar4 : χ (ι 4) = false := by
    rw [ObeliskV6.Bridges.BoundaryCharacters.char_classification χ hχ (ι 4)]
    have hab4 : ab (ι 4) = (false, false, false) := by decide
    rw [hab4]
    exact hDot0 _
  unfold sphereTarget
  by_cases hLast : f.val = 2 * N + 3
  · simp only [hLast, decide_true, Bool.true_and, Bool.false_and, Bool.false_eq_true, ↓reduceIte]
    exact ⟨hChar4.trans hChar0.symm, by decide⟩
  · simp [hLast]

/-- **Genus-1 Torus Handle Reversal (`T²`, 14-face Császár / Heawood cubic dual):** The `−1`-twisted
holonomy system (`4` on face `13`, `0` on faces `0..12`) is **satisfiable** even when every edge is
restricted strictly to the imaginary quaternions `{±i, ±j, ±k} = {1, 2, 3, 5, 6, 7}`. -/
def heawoodTorusSys : TriSystem 21 14
  | ⟨0, _⟩ => ((0, true), (7, true), (2, false))
  | ⟨1, _⟩ => ((6, true), (12, true), (8, false))
  | ⟨2, _⟩ => ((11, true), (16, true), (13, false))
  | ⟨3, _⟩ => ((15, true), (19, true), (17, false))
  | ⟨4, _⟩ => ((18, true), (4, false), (3, true))
  | ⟨5, _⟩ => ((20, true), (10, false), (9, true))
  | ⟨6, _⟩ => ((5, false), (1, true), (14, true))
  | ⟨7, _⟩ => ((2, true), (11, false), (1, false))
  | ⟨8, _⟩ => ((8, true), (15, false), (7, false))
  | ⟨9, _⟩ => ((13, true), (18, false), (12, false))
  | ⟨10, _⟩ => ((17, true), (20, false), (16, false))
  | ⟨11, _⟩ => ((3, false), (5, true), (19, false))
  | ⟨12, _⟩ => ((9, false), (0, false), (4, true))
  | ⟨13, _⟩ => ((14, false), (6, false), (10, true))

def isImagQ8 (q : Q) : Bool := decide (q.val % 4 ≠ 0)

def heawoodTorusWitness : Fin 21 → Q :=
  ![1, 6, 3, 7, 2, 1, 1, 2, 3, 7, 6, 1, 2, 3, 7, 5, 2, 7, 5, 2, 1]

theorem heawoodTorus_twisted_imag_sat :
    (∀ e : Fin 21, isImagQ8 (heawoodTorusWitness e) = true) ∧
      (∀ f : Fin 14,
        faceHol heawoodTorusSys heawoodTorusWitness f = if f.val = 13 then 4 else 0) := by
  decide

/-! ## 4. Five-term imaginary-`Q₈` marginal swap (ℚ, ℤ, and `ZMod 2` blindness) -/

/-- Valid `−1`-holonomy triple in `{±i, ±j, ±k}³` (`a · b · c = −1`). -/
def isImagMinusTriple (t : Q × Q × Q) : Bool :=
  isImagQ8 t.1 && isImagQ8 t.2.1 && isImagQ8 t.2.2 &&
    decide (mul (mul t.1 t.2.1) t.2.2 = 4)

/-- Five-term `{−1, 0, +1}` signed combination of imaginary `−1`-triples whose total weight and all
three single-edge marginals match the `+1`-triple `(+i, +k, +j) = (1, 3, 2)`. -/
def imagSwapWeight (t : Q × Q × Q) : ℤ :=
  if t = (1, 2, 3) ∨ t = (2, 3, 1) ∨ t = (7, 5, 2) then 1
  else if t = (2, 5, 3) ∨ t = (7, 2, 1) then -1
  else 0

private theorem sum_Q3 {α : Type*} [AddCommMonoid α] (F : Q × Q × Q → α) :
    (∑ t : Q × Q × Q, F t) = ∑ a : Q, ∑ b : Q, ∑ c : Q, F (a, b, c) := by
  rw [Fintype.sum_prod_type]
  refine Finset.sum_congr rfl (fun a _ => ?_)
  exact Fintype.sum_prod_type _

private theorem sum_Q3_const_rat (P : Q × Q × Q → Bool) (r : ℚ) :
    (∑ t : Q × Q × Q, if P t then r else 0) =
      ((∑ a : Q, ∑ b : Q, ∑ c : Q, if P (a, b, c) then (1 : ℕ) else 0 : ℕ) : ℚ) * r := by
  rw [sum_Q3]
  simp only [Nat.cast_sum, Finset.sum_mul]
  refine Finset.sum_congr rfl (fun a _ => Finset.sum_congr rfl (fun b _ =>
    Finset.sum_congr rfl (fun c _ => ?_)))
  cases P (a, b, c) <;> simp

theorem imagSwap_supported_on_minus_triples :
    mul (mul (1 : Q) 3) 2 = 0 ∧
      ∀ t : Q × Q × Q, imagSwapWeight t ≠ 0 → isImagMinusTriple t = true := by
  have h3 : ∀ a b c : Q, imagSwapWeight (a, b, c) ≠ 0 → isImagMinusTriple (a, b, c) = true := by
    decide
  exact ⟨by decide, fun ⟨a, b, c⟩ h => h3 a b c h⟩

/-- **Exact `ℤ` Marginal Indistinguishability:** `imagSwapWeight` (supported strictly on `−1`
triples) has total sum `1` and single-slot marginals identical to `(+i, +k, +j)` (`+1` triple). -/
theorem imagSwap_exact_Z_marginals :
    (∑ t : Q × Q × Q, imagSwapWeight t) = 1 ∧
      (∀ q : Q, (∑ t : Q × Q × Q, if t.1 = q then imagSwapWeight t else 0) =
        if q = 1 then 1 else 0) ∧
      (∀ q : Q, (∑ t : Q × Q × Q, if t.2.1 = q then imagSwapWeight t else 0) =
        if q = 3 then 1 else 0) ∧
      (∀ q : Q, (∑ t : Q × Q × Q, if t.2.2 = q then imagSwapWeight t else 0) =
        if q = 2 then 1 else 0) := by
  simp only [sum_Q3]
  decide

/-- **Exact `ZMod 2` Parity Marginal Indistinguishability (`other`-only blindness):** Reducing
`imagSwapWeight` to `ZMod 2` satisfies all parity marginal equations of `(+i, +k, +j)`. -/
theorem imagSwap_exact_ZMod2_marginals :
    (∑ t : Q × Q × Q, (imagSwapWeight t : ZMod 2)) = 1 ∧
      (∀ q : Q, (∑ t : Q × Q × Q, if t.1 = q then (imagSwapWeight t : ZMod 2) else 0) =
        if q = 1 then 1 else 0) ∧
      (∀ q : Q, (∑ t : Q × Q × Q, if t.2.1 = q then (imagSwapWeight t : ZMod 2) else 0) =
        if q = 3 then 1 else 0) ∧
      (∀ q : Q, (∑ t : Q × Q × Q, if t.2.2 = q then (imagSwapWeight t : ZMod 2) else 0) =
        if q = 2 then 1 else 0) := by
  simp only [sum_Q3]
  decide

/-- **Exact Uniform Rational LP Cover (`1 / 24` per imaginary `−1`-triple, `1 / 6` per imaginary
edge state):** -/
theorem imagMinus_uniform_LP_marginals :
    (∑ t : Q × Q × Q, if isImagMinusTriple t then (1 / 24 : ℚ) else 0) = 1 ∧
      (∀ q : Q, (∑ t : Q × Q × Q,
        if isImagMinusTriple t && decide (t.1 = q) then (1 / 24 : ℚ) else 0) =
          if isImagQ8 q then (1 / 6 : ℚ) else 0) ∧
      (∀ q : Q, (∑ t : Q × Q × Q,
        if isImagMinusTriple t && decide (t.2.1 = q) then (1 / 24 : ℚ) else 0) =
          if isImagQ8 q then (1 / 6 : ℚ) else 0) ∧
      (∀ q : Q, (∑ t : Q × Q × Q,
        if isImagMinusTriple t && decide (t.2.2 = q) then (1 / 24 : ℚ) else 0) =
          if isImagQ8 q then (1 / 6 : ℚ) else 0) := by
  have hCountTot :
      (∑ a : Q, ∑ b : Q, ∑ c : Q, if isImagMinusTriple (a, b, c) then 1 else 0) = 24 := by
    decide
  have hCount1 : ∀ q : Q,
      (∑ a : Q, ∑ b : Q, ∑ c : Q,
        if isImagMinusTriple (a, b, c) && decide (a = q) then 1 else 0) =
      if isImagQ8 q then 4 else 0 := by
    decide
  have hCount2 : ∀ q : Q,
      (∑ a : Q, ∑ b : Q, ∑ c : Q,
        if isImagMinusTriple (a, b, c) && decide (b = q) then 1 else 0) =
      if isImagQ8 q then 4 else 0 := by
    decide
  have hCount3 : ∀ q : Q,
      (∑ a : Q, ∑ b : Q, ∑ c : Q,
        if isImagMinusTriple (a, b, c) && decide (c = q) then 1 else 0) =
      if isImagQ8 q then 4 else 0 := by
    decide
  refine ⟨?_, fun q => ?_, fun q => ?_, fun q => ?_⟩
  · rw [sum_Q3_const_rat, hCountTot]; norm_num
  · rw [sum_Q3_const_rat, hCount1 q]; cases isImagQ8 q <;> norm_num
  · rw [sum_Q3_const_rat, hCount2 q]; cases isImagQ8 q <;> norm_num
  · rw [sum_Q3_const_rat, hCount3 q]; cases isImagQ8 q <;> norm_num

end ObeliskV6.Analysis.Information.CommutatorHolonomyCut
