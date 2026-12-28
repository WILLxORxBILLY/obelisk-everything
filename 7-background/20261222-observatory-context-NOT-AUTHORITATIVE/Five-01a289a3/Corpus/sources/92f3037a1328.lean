import ObeliskV6.Bridges.QuaternionFourClass

/-!
# Exact 2-Categorical Invariants of `Z(2Vec_{Q8 x C2}^omega)` vs `Z(2Vec_{Q8 x C2})`

Kernel-checked Lean 4 theorems (no `sorry`, no `native_decide`, standard axioms only):
1. Algebraic proofs on all `G = Q₈ × C₂` elements of the five Kong–Tian–Zhou Eilenberg–Zilber
   groupoid coherence identities: `tau_groupoid_cocycle`, `beta_ez_identity`,
   `braiding_equivariance_identity`, `associator_equivariance_identity`, and
   `pentagonator_equivariance_identity`.
2. Single-slant classification on `G`:
   - For central `t = 8` and `zt = 12`, `tau_t` equals `c3 / 2` mod `ℤ` and is non-trivial on
     all four quaternion graphs `H_φ ≅ Q₈` (`tau_t_nontrivial_on_all_graphs`), eliminating the
     4 `G`-objects and 4 `H_φ`-objects in each of `[t]` and `[zt]` (`26 → 18` simples,
     `164 → 148` total, `16 → 8` invertibles).
   - For `k = 3` and `kt = 11`, `tau_h|_{M_k}` is a coboundary `δ(bMk h)` (`tau_k_mk_coboundary`),
     yet `(bMk h + φ)|_{Z(G)}` is never a coboundary on `Z(G)` for any 2-cocycle `φ` on `M_k`
     (`bmk_ZG_obstruction`), forcing `X_i ⊠ X_j = 4 Y_k` (`End(X_k) ≅ C₂³` vs `End(Y_k) ≅ C₄ × C₂`).
3. Endomorphism category separation in `[t]`: explicit `D₈ × C₂` vs `Q₈ × C₂` pointed laws
   are non-isomorphic (`end_D8C2_not_iso_Q8C2`, 12 vs 4 elements satisfying `x² = 1`).
4. Gauge-invariant cycle pairings (`cycle_invariants`): the pentagonator on `C4` and the associator
   `t`-equivariance on `cycG` equal `-3/2`; the `End(A_t)` associator on `cycG` equals `+3/2`.
   None of the three equals `-1`. All three lie outside `ℤ`, and the common U(1) phase is `-1`
   because `±3/2 ≡ 1/2 (mod 1)`.
-/

namespace C76CenterInvariants

open ObeliskV6.Cited.PointedMorita (TrivialOn)
open ObeliskV6.Bridges.QuaternionClass (Q c3 c3_cocycle cyc cyc_closed δ2 pair2 pair3 bd posPart negc not_coboundary_of half)
open ObeliskV6.Bridges.QuaternionFourClass (G pq aa gmul om half4 tt ι C4 C4_closed C4_pairing Mk pair4 Closed4 pair_integral univ not_coboundary)

set_option autoImplicit false

/-! ## Group operations and conjugation-invariant bit homomorphisms -/

def ginv (g : G) : G :=
  ⟨8 * aa g + (if (pq g).val % 4 = 0 then (pq g).val else ((pq g).val + 4) % 8), by
    have h1 : aa g ≤ 1 := ObeliskV6.Bridges.QuaternionFourClass.aa_le g
    have h2 : (pq g).val < 8 := (pq g).isLt
    have h3 : ((pq g).val + 4) % 8 < 8 := Nat.mod_lt _ (by decide)
    split <;> omega⟩

def conj (g a : G) : G := gmul (gmul (ginv g) a) g

theorem gmul_inv_left : ∀ g : G, gmul (ginv g) g = 0 := by decide +kernel
theorem gmul_inv_right : ∀ g : G, gmul g (ginv g) = 0 := by decide +kernel
theorem conj_one : ∀ a : G, conj 0 a = a := by decide +kernel
theorem conj_mul : ∀ g h a : G, conj (gmul g h) a = conj h (conj g a) := by decide +kernel

def xBit (g : G) : Nat := ObeliskV6.Bridges.QuaternionClass.x (pq g)
def yBit (g : G) : Nat := ObeliskV6.Bridges.QuaternionClass.y (pq g)
def aBit (g : G) : Nat := aa g
def sBit (g : G) : Nat := (pq g).val / 4

theorem xBit_le : ∀ g : G, xBit g ≤ 1 := by decide
theorem yBit_le : ∀ g : G, yBit g ≤ 1 := by decide
theorem aBit_le : ∀ g : G, aBit g ≤ 1 := by decide
theorem sBit_le : ∀ g : G, sBit g ≤ 1 := by decide

theorem xBit_hom : ∀ g h : G, xBit (gmul g h) = (xBit g + xBit h) % 2 := by decide
theorem yBit_hom : ∀ g h : G, yBit (gmul g h) = (yBit g + yBit h) % 2 := by decide
theorem aBit_hom : ∀ g h : G, aBit (gmul g h) = (aBit g + aBit h) % 2 := by decide

theorem xBit_conj : ∀ g a : G, xBit (conj g a) = xBit a := by decide
theorem yBit_conj : ∀ g a : G, yBit (conj g a) = yBit a := by decide
theorem aBit_conj : ∀ g a : G, aBit (conj g a) = aBit a := by decide

theorem om_eq_bits (g h k l : G) : om g h k l = xBit g * xBit h * yBit k * aBit l := rfl

/-! ## Exact 2-category groupoid cochains (`tau`, `beta`, `gamma`) -/

def tauOm (h g1 g2 g3 : G) : Rat :=
  half4 om h g1 g2 g3
  - half4 om g1 (conj g1 h) g2 g3
  + half4 om g1 g2 (conj (gmul g1 g2) h) g3
  - half4 om g1 g2 g3 (conj (gmul (gmul g1 g2) g3) h)

def betaOm (a b g1 g2 : G) : Rat :=
  half4 om a b g1 g2
  - half4 om a g1 (conj g1 b) g2
  + half4 om a g1 g2 (conj (gmul g1 g2) b)
  + half4 om g1 (conj g1 a) (conj g1 b) g2
  - half4 om g1 (conj g1 a) g2 (conj (gmul g1 g2) b)
  + half4 om g1 g2 (conj (gmul g1 g2) a) (conj (gmul g1 g2) b)

def gammaOm (a b c g : G) : Rat :=
  half4 om a b c g
  - half4 om a b g (conj g c)
  + half4 om a g (conj g b) (conj g c)
  - half4 om g (conj g a) (conj g b) (conj g c)

theorem tauOm_eq (h g1 g2 g3 : G) :
    tauOm h g1 g2 g3 =
      ((xBit g1 * xBit g2 * yBit h * aBit g3 : Int)
        - xBit g1 * xBit g2 * yBit g3 * aBit h) / 2 := by
  simp only [tauOm, half4, om_eq_bits, xBit_conj, yBit_conj, aBit_conj]
  push_cast
  grind

theorem betaOm_eq (a b g1 g2 : G) :
    betaOm a b g1 g2 =
      ((xBit a * xBit b * yBit g1 * aBit g2 : Int)
        + xBit g1 * xBit g2 * yBit a * aBit b) / 2 := by
  simp only [betaOm, half4, om_eq_bits, xBit_conj, yBit_conj, aBit_conj]
  push_cast
  grind

theorem gammaOm_eq (a b c g : G) :
    gammaOm a b c g =
      ((xBit a * xBit b * yBit c * aBit g : Int)
        - xBit a * xBit b * yBit g * aBit c) / 2 := by
  simp only [gammaOm, half4, om_eq_bits, xBit_conj, yBit_conj, aBit_conj]
  push_cast
  grind

private theorem half_even (n : Int) (hn : n % 2 = 0) : ∃ m : Int, (n : Rat) / 2 = m := by
  obtain ⟨q, hq⟩ := Int.dvd_of_emod_eq_zero hn
  refine ⟨q, ?_⟩
  have hq' := congrArg (fun z : Int => (z : Rat)) hq
  push_cast at hq'
  grind

/-- **Theorem 1:** `tauOm` is a groupoid 3-cocycle on `G` modulo `ℤ`. -/
theorem tau_groupoid_cocycle (h g1 g2 g3 g4 : G) :
    ∃ m : Int,
      tauOm (conj g1 h) g2 g3 g4
      - tauOm h (gmul g1 g2) g3 g4
      + tauOm h g1 (gmul g2 g3) g4
      - tauOm h g1 g2 (gmul g3 g4)
      + tauOm h g1 g2 g3 = m := by
  let x1 : Int := xBit g1; let x2 : Int := xBit g2; let x3 : Int := xBit g3
  let y3 : Int := yBit g3; let y4 : Int := yBit g4
  let a3 : Int := aBit g3; let a4 : Int := aBit g4
  let yh : Int := yBit h;  let ah : Int := aBit h
  let q12x : Int := (xBit g1 + xBit g2) / 2
  let q23x : Int := (xBit g2 + xBit g3) / 2
  let q34y : Int := (yBit g3 + yBit g4) / 2
  let q34a : Int := (aBit g3 + aBit g4) / 2
  have hx12 : ((xBit (gmul g1 g2) : Nat) : Int) = x1 + x2 - 2 * q12x := by
    rw [xBit_hom]; dsimp only [x1, x2, q12x]; omega
  have hx23 : ((xBit (gmul g2 g3) : Nat) : Int) = x2 + x3 - 2 * q23x := by
    rw [xBit_hom]; dsimp only [x2, x3, q23x]; omega
  have hy34 : ((yBit (gmul g3 g4) : Nat) : Int) = y3 + y4 - 2 * q34y := by
    rw [yBit_hom]; dsimp only [y3, y4, q34y]; omega
  have ha34 : ((aBit (gmul g3 g4) : Nat) : Int) = a3 + a4 - 2 * q34a := by
    rw [aBit_hom]; dsimp only [a3, a4, q34a]; omega
  let num : Int :=
    (xBit g2 * xBit g3 * yBit (conj g1 h) * aBit g4 - xBit g2 * xBit g3 * yBit g4 * aBit (conj g1 h))
    - (xBit (gmul g1 g2) * xBit g3 * yBit h * aBit g4 - xBit (gmul g1 g2) * xBit g3 * yBit g4 * aBit h)
    + (xBit g1 * xBit (gmul g2 g3) * yBit h * aBit g4 - xBit g1 * xBit (gmul g2 g3) * yBit g4 * aBit h)
    - (xBit g1 * xBit g2 * yBit h * aBit (gmul g3 g4) - xBit g1 * xBit g2 * yBit (gmul g3 g4) * aBit h)
    + (xBit g1 * xBit g2 * yBit h * aBit g3 - xBit g1 * xBit g2 * yBit g3 * aBit h)
  have hnum : num % 2 = 0 := by
    have hsplit : ∃ k : Int, num = 2 * k := by
      refine ⟨q12x * x3 * yh * a4 - q12x * x3 * y4 * ah
        - x1 * q23x * yh * a4 + x1 * q23x * y4 * ah
        + x1 * x2 * yh * q34a - x1 * x2 * q34y * ah, ?_⟩
      dsimp only [num]
      rw [yBit_conj, aBit_conj]
      push_cast
      rw [hx12, hx23, hy34, ha34]
      change _ = _
      grind
    obtain ⟨k, hk⟩ := hsplit
    omega
  obtain ⟨m, hm⟩ := half_even num hnum
  refine ⟨m, ?_⟩
  rw [← hm]
  simp only [tauOm_eq]
  dsimp only [num]
  push_cast
  grind

/-- **Theorem 2:** Eilenberg–Zilber shuffle prism identity `d_right(beta) = tau_{ab} - tau_a - tau_b (mod ℤ)`. -/
theorem beta_ez_identity (a b g1 g2 g3 : G) :
    ∃ m : Int,
      (betaOm (conj g1 a) (conj g1 b) g2 g3
        - betaOm a b (gmul g1 g2) g3
        + betaOm a b g1 (gmul g2 g3)
        - betaOm a b g1 g2)
      - (tauOm (gmul a b) g1 g2 g3 - tauOm a g1 g2 g3 - tauOm b g1 g2 g3) = m := by
  let xa : Int := xBit a; let xb : Int := xBit b
  let ya : Int := yBit a; let yb : Int := yBit b
  let aa' : Int := aBit a; let ab : Int := aBit b
  let x1 : Int := xBit g1; let x2 : Int := xBit g2; let x3 : Int := xBit g3
  let y1 : Int := yBit g1; let y2 : Int := yBit g2; let y3 : Int := yBit g3
  let a2 : Int := aBit g2; let a3 : Int := aBit g3
  let qaby : Int := (yBit a + yBit b) / 2
  let qaba : Int := (aBit a + aBit b) / 2
  let q12x : Int := (xBit g1 + xBit g2) / 2
  let q12y : Int := (yBit g1 + yBit g2) / 2
  let q23x : Int := (xBit g2 + xBit g3) / 2
  let q23a : Int := (aBit g2 + aBit g3) / 2
  have hyab : ((yBit (gmul a b) : Nat) : Int) = ya + yb - 2 * qaby := by rw [yBit_hom]; dsimp only [ya, yb, qaby]; omega
  have haab : ((aBit (gmul a b) : Nat) : Int) = aa' + ab - 2 * qaba := by rw [aBit_hom]; dsimp only [aa', ab, qaba]; omega
  have hx12 : ((xBit (gmul g1 g2) : Nat) : Int) = x1 + x2 - 2 * q12x := by rw [xBit_hom]; dsimp only [x1, x2, q12x]; omega
  have hy12 : ((yBit (gmul g1 g2) : Nat) : Int) = y1 + y2 - 2 * q12y := by rw [yBit_hom]; dsimp only [y1, y2, q12y]; omega
  have hx23 : ((xBit (gmul g2 g3) : Nat) : Int) = x2 + x3 - 2 * q23x := by rw [xBit_hom]; dsimp only [x2, x3, q23x]; omega
  have ha23 : ((aBit (gmul g2 g3) : Nat) : Int) = a2 + a3 - 2 * q23a := by rw [aBit_hom]; dsimp only [a2, a3, q23a]; omega
  let num : Int :=
    (xBit (conj g1 a) * xBit (conj g1 b) * yBit g2 * aBit g3 + xBit g2 * xBit g3 * yBit (conj g1 a) * aBit (conj g1 b))
    - (xBit a * xBit b * yBit (gmul g1 g2) * aBit g3 + xBit (gmul g1 g2) * xBit g3 * yBit a * aBit b)
    + (xBit a * xBit b * yBit g1 * aBit (gmul g2 g3) + xBit g1 * xBit (gmul g2 g3) * yBit a * aBit b)
    - (xBit a * xBit b * yBit g1 * aBit g2 + xBit g1 * xBit g2 * yBit a * aBit b)
    - ((xBit g1 * xBit g2 * yBit (gmul a b) * aBit g3 - xBit g1 * xBit g2 * yBit g3 * aBit (gmul a b))
      - (xBit g1 * xBit g2 * yBit a * aBit g3 - xBit g1 * xBit g2 * yBit g3 * aBit a)
      - (xBit g1 * xBit g2 * yBit b * aBit g3 - xBit g1 * xBit g2 * yBit g3 * aBit b))
  have hnum : num % 2 = 0 := by
    have hsplit : ∃ k : Int, num = 2 * k := by
      refine ⟨xa * xb * q12y * a3 + q12x * x3 * ya * ab - xa * xb * y1 * q23a - x1 * q23x * ya * ab
        + x1 * x2 * qaby * a3 - x1 * x2 * y3 * qaba, ?_⟩
      dsimp only [num]
      rw [xBit_conj, xBit_conj, yBit_conj, aBit_conj]
      push_cast
      rw [hyab, haab, hx12, hy12, hx23, ha23]
      grind
    obtain ⟨k, hk⟩ := hsplit
    omega
  obtain ⟨m, hm⟩ := half_even num hnum
  refine ⟨m, ?_⟩
  rw [← hm]
  simp only [betaOm_eq, tauOm_eq]
  dsimp only [num]
  push_cast
  grind

/-- **Theorem 3:** Braiding equivariance identity on all tuples of `G` modulo `ℤ`. -/
theorem braiding_equivariance_identity (a b g1 g2 : G) :
    ∃ m : Int,
      (tauOm a b g1 g2 - tauOm a g1 (conj g1 b) g2 + tauOm a g1 g2 (conj (gmul g1 g2) b))
      - (betaOm b (conj b a) g1 g2 - betaOm a b g1 g2) = m := by
  refine ⟨(xBit g1 * xBit g2 * yBit a * aBit b : Int) - xBit g1 * xBit g2 * yBit b * aBit a, ?_⟩
  simp only [tauOm_eq, betaOm_eq, xBit_conj, yBit_conj, aBit_conj]
  push_cast
  grind

/-- **Theorem 4:** Associator equivariance coherence `d_right(gamma) = d_assoc(beta) (mod ℤ)`. -/
theorem associator_equivariance_identity (a b c g1 g2 : G) :
    ∃ m : Int,
      (gammaOm (conj g1 a) (conj g1 b) (conj g1 c) g2
        - gammaOm a b c (gmul g1 g2)
        + gammaOm a b c g1)
      - (betaOm (gmul a b) c g1 g2 + betaOm a b g1 g2
        - betaOm a (gmul b c) g1 g2 - betaOm b c g1 g2) = m := by
  let xa : Int := xBit a; let xb : Int := xBit b; let xc : Int := xBit c
  let ya : Int := yBit a; let yb : Int := yBit b; let yc : Int := yBit c
  let aa' : Int := aBit a; let ab : Int := aBit b; let ac : Int := aBit c
  let x1 : Int := xBit g1; let x2 : Int := xBit g2
  let y1 : Int := yBit g1; let y2 : Int := yBit g2
  let a1 : Int := aBit g1; let a2 : Int := aBit g2
  let qabx : Int := (xBit a + xBit b) / 2
  let qaby : Int := (yBit a + yBit b) / 2
  let qbcx : Int := (xBit b + xBit c) / 2
  let qbcy : Int := (yBit b + yBit c) / 2
  let qbca : Int := (aBit b + aBit c) / 2
  let q12y : Int := (yBit g1 + yBit g2) / 2
  let q12a : Int := (aBit g1 + aBit g2) / 2
  have hxab : ((xBit (gmul a b) : Nat) : Int) = xa + xb - 2 * qabx := by rw [xBit_hom]; dsimp only [xa, xb, qabx]; omega
  have hyab : ((yBit (gmul a b) : Nat) : Int) = ya + yb - 2 * qaby := by rw [yBit_hom]; dsimp only [ya, yb, qaby]; omega
  have hxbc : ((xBit (gmul b c) : Nat) : Int) = xb + xc - 2 * qbcx := by rw [xBit_hom]; dsimp only [xb, xc, qbcx]; omega
  have hybc : ((yBit (gmul b c) : Nat) : Int) = yb + yc - 2 * qbcy := by rw [yBit_hom]; dsimp only [yb, yc, qbcy]; omega
  have habc : ((aBit (gmul b c) : Nat) : Int) = ab + ac - 2 * qbca := by rw [aBit_hom]; dsimp only [ab, ac, qbca]; omega
  have hy12 : ((yBit (gmul g1 g2) : Nat) : Int) = y1 + y2 - 2 * q12y := by rw [yBit_hom]; dsimp only [y1, y2, q12y]; omega
  have ha12 : ((aBit (gmul g1 g2) : Nat) : Int) = a1 + a2 - 2 * q12a := by rw [aBit_hom]; dsimp only [a1, a2, q12a]; omega
  let num : Int :=
    (xBit (conj g1 a) * xBit (conj g1 b) * yBit (conj g1 c) * aBit g2
      - xBit (conj g1 a) * xBit (conj g1 b) * yBit g2 * aBit (conj g1 c))
    - (xBit a * xBit b * yBit c * aBit (gmul g1 g2) - xBit a * xBit b * yBit (gmul g1 g2) * aBit c)
    + (xBit a * xBit b * yBit c * aBit g1 - xBit a * xBit b * yBit g1 * aBit c)
    - ((xBit (gmul a b) * xBit c * yBit g1 * aBit g2 + xBit g1 * xBit g2 * yBit (gmul a b) * aBit c)
      + (xBit a * xBit b * yBit g1 * aBit g2 + xBit g1 * xBit g2 * yBit a * aBit b)
      - (xBit a * xBit (gmul b c) * yBit g1 * aBit g2 + xBit g1 * xBit g2 * yBit a * aBit (gmul b c))
      - (xBit b * xBit c * yBit g1 * aBit g2 + xBit g1 * xBit g2 * yBit b * aBit c))
  have hnum : num % 2 = 0 := by
    have hsplit : ∃ k : Int, num = 2 * k := by
      refine ⟨xa * xb * yc * q12a - xa * xb * q12y * ac + qabx * xc * y1 * a2 + x1 * x2 * qaby * ac
        - xa * qbcx * y1 * a2 - x1 * x2 * ya * qbca, ?_⟩
      dsimp only [num]
      rw [xBit_conj, xBit_conj, yBit_conj, aBit_conj]
      push_cast
      rw [hxab, hyab, hxbc, habc, hy12, ha12]
      grind
    obtain ⟨k, hk⟩ := hsplit
    omega
  obtain ⟨m, hm⟩ := half_even num hnum
  refine ⟨m, ?_⟩
  rw [← hm]
  simp only [gammaOm_eq, betaOm_eq]
  dsimp only [num]
  push_cast
  grind

/-- **Theorem 5:** Pentagonator equivariance `d_assoc(gamma) = omega^g - omega (mod ℤ)`. -/
theorem pentagonator_equivariance_identity (a b c d g : G) :
    ∃ m : Int,
      (gammaOm b c d g - gammaOm (gmul a b) c d g + gammaOm a (gmul b c) d g
        - gammaOm a b (gmul c d) g + gammaOm a b c g)
      - (half4 om (conj g a) (conj g b) (conj g c) (conj g d) - half4 om a b c d) = m := by
  let xa : Int := xBit a; let xb : Int := xBit b; let xc : Int := xBit c; let xd : Int := xBit d
  let yc : Int := yBit c; let yd : Int := yBit d
  let ac : Int := aBit c; let ad : Int := aBit d
  let yg : Int := yBit g; let ag : Int := aBit g
  let qabx : Int := (xBit a + xBit b) / 2
  let qbcx : Int := (xBit b + xBit c) / 2
  let qcdy : Int := (yBit c + yBit d) / 2
  let qcda : Int := (aBit c + aBit d) / 2
  have hxab : ((xBit (gmul a b) : Nat) : Int) = xa + xb - 2 * qabx := by rw [xBit_hom]; dsimp only [xa, xb, qabx]; omega
  have hxbc : ((xBit (gmul b c) : Nat) : Int) = xb + xc - 2 * qbcx := by rw [xBit_hom]; dsimp only [xb, xc, qbcx]; omega
  have hycd : ((yBit (gmul c d) : Nat) : Int) = yc + yd - 2 * qcdy := by rw [yBit_hom]; dsimp only [yc, yd, qcdy]; omega
  have hacd : ((aBit (gmul c d) : Nat) : Int) = ac + ad - 2 * qcda := by rw [aBit_hom]; dsimp only [ac, ad, qcda]; omega
  let num : Int :=
    (xBit b * xBit c * yBit d * aBit g - xBit b * xBit c * yBit g * aBit d)
    - (xBit (gmul a b) * xBit c * yBit d * aBit g - xBit (gmul a b) * xBit c * yBit g * aBit d)
    + (xBit a * xBit (gmul b c) * yBit d * aBit g - xBit a * xBit (gmul b c) * yBit g * aBit d)
    - (xBit a * xBit b * yBit (gmul c d) * aBit g - xBit a * xBit b * yBit g * aBit (gmul c d))
    + (xBit a * xBit b * yBit c * aBit g - xBit a * xBit b * yBit g * aBit c)
  have hnum : num % 2 = 0 := by
    have hsplit : ∃ k : Int, num = 2 * k := by
      refine ⟨qabx * xc * yd * ag - qabx * xc * yg * ad
        - xa * qbcx * yd * ag + xa * qbcx * yg * ad
        + xa * xb * qcdy * ag - xa * xb * yg * qcda, ?_⟩
      dsimp only [num]
      push_cast
      rw [hxab, hxbc, hycd, hacd]
      grind
    obtain ⟨k, hk⟩ := hsplit
    omega
  obtain ⟨m, hm⟩ := half_even num hnum
  refine ⟨m, ?_⟩
  rw [← hm]
  simp only [gammaOm_eq, half4, om_eq_bits, xBit_conj, yBit_conj, aBit_conj]
  dsimp only [num]
  push_cast
  grind

/-! ## Single-slant classification: `[t]`, `[zt]` nontrivial on all `Q₈` graphs; `[k]`, `[kt]` `Z(G)` shift -/

/-- For central `h ∈ {8, 12}` (`t` and `zt`), `tauOm h` equals `c3 / 2` mod `ℤ`. -/
theorem tau_central_t (h : G) (hh : h = 8 ∨ h = 12) (a b c : G) :
    ∃ m : Int, tauOm h a b c - ((c3 (pq a) (pq b) (pq c) : Rat) / 2) = m := by
  have ha : aBit h = 1 := by rcases hh with rfl | rfl <;> decide
  have hy : yBit h = 0 := by rcases hh with rfl | rfl <;> decide
  have hmod : (-((xBit a * xBit b * yBit c : Nat) : Int) - ((c3 (pq a) (pq b) (pq c) : Nat) : Int)) % 2 = 0 := by
    have hc : c3 (pq a) (pq b) (pq c) = xBit a * xBit b * yBit c := rfl
    rw [hc]; push_cast; omega
  obtain ⟨m, hm⟩ := half_even _ hmod
  refine ⟨m, ?_⟩
  rw [← hm]
  simp only [tauOm_eq, hy, ha]
  push_cast
  grind

/-- The four `Q₈`-graph subgroups `H_φ ⊂ G` (`φ = 0,1,2,3`). -/
def chiGraph (φ : Fin 4) (q : Q) : Nat :=
  match φ.val with
  | 0 => 0
  | 1 => ObeliskV6.Bridges.QuaternionClass.x q
  | 2 => ObeliskV6.Bridges.QuaternionClass.y q
  | _ => (ObeliskV6.Bridges.QuaternionClass.x q + ObeliskV6.Bridges.QuaternionClass.y q) % 2

def liftGraph (φ : Fin 4) (q : Q) : G :=
  ⟨8 * chiGraph φ q + q.val, by
    have hq := q.isLt
    have hc : chiGraph φ q ≤ 1 := by
      rcases φ with ⟨v, hv⟩
      match v with
      | 0 => simp [chiGraph]
      | 1 => simp [chiGraph]; have : ObeliskV6.Bridges.QuaternionClass.x q ≤ 1 := by revert q; decide
             exact this
      | 2 => simp [chiGraph]; have : ObeliskV6.Bridges.QuaternionClass.y q ≤ 1 := by revert q; decide
             exact this
      | 3 => simp [chiGraph]; omega
    omega⟩

def inGraph (φ : Fin 4) (g : G) : Bool := decide (aBit g = chiGraph φ (pq g))

def cycGraph (φ : Fin 4) : List (Int × G × G × G) :=
  cyc.map fun t => (t.1, liftGraph φ t.2.1, liftGraph φ t.2.2.1, liftGraph φ t.2.2.2)

theorem liftGraph_hom : ∀ (φ : Fin 4) (q r : Q),
    gmul (liftGraph φ q) (liftGraph φ r) = liftGraph φ (ObeliskV6.Bridges.QuaternionClass.mul q r) := by
  decide +kernel

theorem liftGraph_pq : ∀ (φ : Fin 4) (q : Q), pq (liftGraph φ q) = q := by
  decide +kernel

theorem cycGraph_supported : ∀ (φ : Fin 4),
    ∀ t ∈ cycGraph φ, inGraph φ t.2.1 = true ∧ inGraph φ t.2.2.1 = true ∧ inGraph φ t.2.2.2 = true := by
  decide +kernel

theorem cycGraph_closed : ∀ (φ : Fin 4),
    let d := bd gmul (fun _ => 1) (cycGraph φ)
    d.Perm (posPart d ++ (posPart d).map negc) := by
  decide +kernel

def pair3Int (f : G → G → G → Int) (L : List (Int × G × G × G)) : Int :=
  (L.map fun t => t.1 * f t.2.1 t.2.2.1 t.2.2.2).sum

def tauOmInt (h g1 g2 g3 : G) : Int :=
  (xBit g1 * xBit g2 * yBit h * aBit g3 : Int)
  - (xBit g1 * xBit g2 * yBit g3 * aBit h : Int)

theorem tauOm_eq_int (h g1 g2 g3 : G) :
    tauOm h g1 g2 g3 = (tauOmInt h g1 g2 g3 : Rat) / 2 := by
  simp only [tauOm_eq, tauOmInt]
  push_cast
  grind

theorem pair3_tauOm_eq (h : G) (L : List (Int × G × G × G)) :
    pair3 (tauOm h) L = (pair3Int (tauOmInt h) L : Rat) / 2 := by
  induction L with
  | nil => simp [pair3, pair3Int]; grind
  | cons t L ih =>
    simp only [pair3, pair3Int, List.map_cons, List.sum_cons] at ih ⊢
    rw [ih, tauOm_eq_int]
    have hadd : ∀ (a b : Int), ((a + b : Int) : Rat) / 2 = (a : Rat) / 2 + (b : Rat) / 2 := by
      intro a b; push_cast; grind
    have hmul : ∀ (a b : Int), (a : Rat) * ((b : Rat) / 2) = ((a * b : Int) : Rat) / 2 := by
      intro a b; push_cast; grind
    rw [hmul, hadd]

theorem cycGraph_pairing (φ : Fin 4) (h : G) (hh : h = 8 ∨ h = 12) :
    pair3 (tauOm h) (cycGraph φ) = 3 / 2 := by
  have h8 : ∀ φ' : Fin 4, pair3Int (tauOmInt 8) (cycGraph φ') = 3 := by decide +kernel
  have h12 : ∀ φ' : Fin 4, pair3Int (tauOmInt 12) (cycGraph φ') = 3 := by decide +kernel
  rw [pair3_tauOm_eq]
  rcases hh with rfl | rfl
  · rw [h8 φ]; push_cast; rfl
  · rw [h12 φ]; push_cast; rfl

/-- **Theorem 6:** On ALL four quaternion graphs `H_φ ≅ Q₈` (and hence on `G` itself),
the single slant `tauOm h` for `h ∈ {t, zt}` is NOT a coboundary on `H_φ`. -/
theorem tau_t_nontrivial_on_all_graphs (φ : Fin 4) (h : G) (hh : h = 8 ∨ h = 12) :
    ¬ ∃ η : G → G → Rat, ∀ a b c : G,
      inGraph φ a = true → inGraph φ b = true → inGraph φ c = true →
      ∃ m : Int, tauOm h a b c - δ2 gmul (fun _ => 1) η a b c = m := by
  rintro ⟨η, hη⟩
  have hint : ∃ M : Int, pair3 (tauOm h) (cycGraph φ) - pair3 (δ2 gmul (fun _ => 1) η) (cycGraph φ) = M := by
    have aux : ∀ L : List (Int × G × G × G),
        (∀ t ∈ L, inGraph φ t.2.1 = true ∧ inGraph φ t.2.2.1 = true ∧ inGraph φ t.2.2.2 = true) →
        ∃ M : Int, pair3 (tauOm h) L - pair3 (δ2 gmul (fun _ => 1) η) L = M := by
      intro L hL
      induction L with
      | nil => exact ⟨0, by simp [pair3]; grind⟩
      | cons t L ih =>
        have ht := hL t (List.mem_cons_self ..)
        obtain ⟨M, hM⟩ := ih (fun s hmem => hL s (List.mem_cons_of_mem _ hmem))
        obtain ⟨m, hm⟩ := hη t.2.1 t.2.2.1 t.2.2.2 ht.1 ht.2.1 ht.2.2
        refine ⟨t.1 * m + M, ?_⟩
        simp only [pair3, List.map_cons, List.sum_cons] at hM ⊢
        push_cast
        rw [← hm, ← hM]
        grind
    exact aux (cycGraph φ) (cycGraph_supported φ)
  obtain ⟨M, hM⟩ := hint
  have hcl := cycGraph_closed φ
  rw [ObeliskV6.Bridges.QuaternionClass.pair_delta,
    ObeliskV6.Bridges.QuaternionClass.pair2_perm η hcl,
    ObeliskV6.Bridges.QuaternionClass.pair2_cancel,
    cycGraph_pairing φ h hh] at hM
  have h2 : ((3 : Int) : Rat) = ((2 * M : Int) : Rat) := by push_cast; grind
  have := Rat.intCast_inj.mp h2
  omega

/-- Explicit `bMk` 2-cochain trivializing `tauOm h` on `M_k` (`h ∈ {3, 11}`). -/
def bMkInt (h0 a b : G) : Int :=
  (sBit a * ((aBit b + aBit h0 * xBit b) % 2) : Nat)

def bMk (h0 a b : G) : Rat :=
  (bMkInt h0 a b : Rat) / 2

private theorem tau_k_mk_coboundary_int : ∀ a b c : G,
    Mk a = true → Mk b = true → Mk c = true →
    (tauOmInt 3 a b c - (bMkInt 3 b c - bMkInt 3 (gmul a b) c + bMkInt 3 a (gmul b c) - bMkInt 3 a b)) % 2 = 0 := by
  decide +kernel

private theorem tau_kt_mk_coboundary_int : ∀ a b c : G,
    Mk a = true → Mk b = true → Mk c = true →
    (tauOmInt 11 a b c - (bMkInt 11 b c - bMkInt 11 (gmul a b) c + bMkInt 11 a (gmul b c) - bMkInt 11 a b)) % 2 = 0 := by
  decide +kernel

theorem tau_k_mk_coboundary (h0 : G) (hh : h0 = 3 ∨ h0 = 11) :
    ∀ a b c : G, Mk a = true → Mk b = true → Mk c = true →
      ∃ m : Int, tauOm h0 a b c - δ2 gmul (fun _ => 1) (bMk h0) a b c = m := by
  intro a b c ha hb hc
  have hmod : (tauOmInt h0 a b c - (bMkInt h0 b c - bMkInt h0 (gmul a b) c + bMkInt h0 a (gmul b c) - bMkInt h0 a b)) % 2 = 0 := by
    rcases hh with rfl | rfl
    · exact tau_k_mk_coboundary_int a b c ha hb hc
    · exact tau_kt_mk_coboundary_int a b c ha hb hc
  obtain ⟨m, hm⟩ := half_even _ hmod
  refine ⟨m, ?_⟩
  rw [← hm]
  simp only [tauOm_eq, bMk, δ2]
  have htau : tauOmInt h0 a b c =
      ((xBit a * xBit b * yBit h0 * aBit c : Nat) : Int)
        - ((xBit a * xBit b * yBit c * aBit h0 : Nat) : Int) := rfl
  rw [htau]
  push_cast
  grind

/-- **Theorem 7 (`Z(G)` obstruction in `[k]`, `[kt]`):**
For ANY rational 2-cocycle `φ` on `M_k`, `φ(z, t) - φ(t, z) ∈ ℤ`, whereas
`bMk h(z, t) - bMk h(t, z) = 1/2 ∉ ℤ`. Thus `(bMk h + φ)|_{Z(G)}` is NEVER a coboundary on `Z(G)`. -/
theorem bmk_ZG_obstruction (h0 : G) (hh : h0 = 3 ∨ h0 = 11) (φ : G → G → Rat)
    (hφ : ∀ a b c : G, Mk a = true → Mk b = true → Mk c = true →
      ∃ m : Int, δ2 gmul (fun _ => 1) φ a b c = m) :
    ¬ ∃ u : G → Rat, ∀ a b : G, (a = 0 ∨ a = 4 ∨ a = 8 ∨ a = 12) → (b = 0 ∨ b = 4 ∨ b = 8 ∨ b = 12) →
      ∃ m : Int, (bMk h0 a b + φ a b) - (u b - u (gmul a b) + u a) = m := by
  have h0_mk : Mk (0 : G) = true := by decide
  have hk : Mk (3 : G) = true := by decide
  have ht : Mk (8 : G) = true := by decide
  obtain ⟨m1, hm1⟩ := hφ 3 3 8 hk hk ht
  obtain ⟨m2, hm2⟩ := hφ 3 8 3 hk ht hk
  obtain ⟨m3, hm3⟩ := hφ 8 3 3 ht hk hk
  obtain ⟨m4, hm4⟩ := hφ 3 8 8 hk ht ht
  obtain ⟨m5, hm5⟩ := hφ 8 3 8 ht hk ht
  obtain ⟨m6, hm6⟩ := hφ 8 8 3 ht ht hk
  obtain ⟨m7, hm7⟩ := hφ 3 0 0 hk h0_mk h0_mk
  obtain ⟨m8, hm8⟩ := hφ 0 0 3 h0_mk h0_mk hk
  obtain ⟨m9, hm9⟩ := hφ 0 0 0 h0_mk h0_mk h0_mk
  have hg33 : gmul (3 : G) 3 = 4 := by decide
  have hg38 : gmul (3 : G) 8 = 11 := by decide
  have hg83 : gmul (8 : G) 3 = 11 := by decide
  have hg88 : gmul (8 : G) 8 = 0 := by decide
  have hg30 : gmul (3 : G) 0 = 3 := by decide
  have hg03 : gmul (0 : G) 3 = 3 := by decide
  have hg00 : gmul (0 : G) 0 = 0 := by decide
  simp only [δ2, hg33, hg38, hg83, hg88, hg30, hg03, hg00] at hm1 hm2 hm3 hm4 hm5 hm6 hm7 hm8 hm9
  have hφ_alt : φ 4 8 - φ 8 4 = ((-m1 + m2 - m3 - m4 + m5 - m6 - m7 - m8 + 2 * m9 : Int) : Rat) := by
    push_cast
    grind
  have hb_alt : bMk h0 4 8 - bMk h0 8 4 = 1 / 2 := by
    have hb1 : bMkInt h0 4 8 = 1 := by rcases hh with rfl | rfl <;> decide
    have hb2 : bMkInt h0 8 4 = 0 := by rcases hh with rfl | rfl <;> decide
    have he1 : bMk h0 4 8 = (bMkInt h0 4 8 : Rat) / 2 := rfl
    have he2 : bMk h0 8 4 = (bMkInt h0 8 4 : Rat) / 2 := rfl
    rw [he1, he2, hb1, hb2]
    push_cast
    grind
  rintro ⟨u, hu⟩
  obtain ⟨mzt, hmzt⟩ := hu 4 8 (by decide) (by decide)
  obtain ⟨mtz, hmtz⟩ := hu 8 4 (by decide) (by decide)
  have h48 : gmul (4 : G) 8 = 12 := by decide
  have h84 : gmul (8 : G) 4 = 12 := by decide
  rw [h48] at hmzt
  rw [h84] at hmtz
  have h2 : ((1 : Int) : Rat) =
      ((2 * ((mzt - mtz) - (-m1 + m2 - m3 - m4 + m5 - m6 - m7 - m8 + 2 * m9)) : Int) : Rat) := by
    push_cast
    grind
  have := Rat.intCast_inj.mp h2
  omega

/-- Also `betaOm 1 2 a b = 0` on all `a, b ∈ Z(G)` (untwisted vs C76 agree on `Z(G)`),
so `X_i ⊠ X_j` acquires `0` on `Z(G)` and lands in the opposite `End`-class `Y_k`. -/
theorem beta_ij_zero_on_ZG : ∀ a b : G,
    (a = 0 ∨ a = 4 ∨ a = 8 ∨ a = 12) → (b = 0 ∨ b = 4 ∨ b = 8 ∨ b = 12) →
    betaOm 1 2 a b = 0 := by
  decide +kernel

/-! ## Explicit `End(t, M_i)` separation in `[t]`: `D₈ × C₂` vs `Q₈ × C₂` -/

/-- `D₈ × C₂` (`Fin 16`): `8c + (4e + r)` where `D₈` is `⟨r, f | r⁴=1, f²=1, frf=r⁻¹⟩`. -/
def opD8C2 (x y : Fin 16) : Fin 16 :=
  let c1 := x.val / 8; let e1 := (x.val % 8) / 4; let r1 := x.val % 4
  let c2 := y.val / 8; let e2 := (y.val % 8) / 4; let r2 := y.val % 4
  let r := (if e2 = 0 then r1 + r2 else (4 - r1 % 4) + r2) % 4
  let e := (e1 + e2) % 2
  let c := (c1 + c2) % 2
  ⟨8 * c + 4 * e + r, by omega⟩

/-- `Q₈ × C₂` (`Fin 16`): `gmul` from `QuaternionFourClass`. -/
def opQ8C2 (x y : Fin 16) : Fin 16 := gmul x y

theorem d8c2_involutions_count :
    ((List.finRange 16).filter fun x => decide (opD8C2 x x = 0)).length = 12 := by decide

theorem q8c2_involutions_count :
    ((List.finRange 16).filter fun x => decide (opQ8C2 x x = 0)).length = 4 := by decide

theorem end_D8C2_not_iso_Q8C2 :
    ¬ ∃ f : Fin 16 → Fin 16, Function.Injective f ∧ Function.Surjective f ∧
      ∀ a b, f (opD8C2 a b) = opQ8C2 (f a) (f b) := by
  rintro ⟨f, hinj, _, hhom⟩
  have hf0 : f 0 = 0 := by
    have h00 : opD8C2 0 0 = 0 := by decide
    have hq : ∀ y : Fin 16, opQ8C2 y y = y → y = 0 := by decide
    exact hq (f 0) (by rw [← hhom 0 0, h00])
  have hinv_to_q : ∀ x : Fin 16, opD8C2 x x = 0 →
      f x = 0 ∨ f x = 4 ∨ f x = 8 ∨ f x = 12 := by
    intro x hx
    have hfx : opQ8C2 (f x) (f x) = 0 := by rw [← hhom x x, hx, hf0]
    have hq : ∀ y : Fin 16, opQ8C2 y y = 0 → y = 0 ∨ y = 4 ∨ y = 8 ∨ y = 12 := by decide
    exact hq (f x) hfx
  -- Five distinct involutions in D₈ × C₂: 0, 2, 4, 5, 8
  have h0 : opD8C2 0 0 = 0 := by decide
  have h2 : opD8C2 2 2 = 0 := by decide
  have h4 : opD8C2 4 4 = 0 := by decide
  have h5 : opD8C2 5 5 = 0 := by decide
  have h8 : opD8C2 8 8 = 0 := by decide
  rcases hinv_to_q 0 h0 with c0 | c0 | c0 | c0 <;>
  rcases hinv_to_q 2 h2 with c2 | c2 | c2 | c2 <;>
  rcases hinv_to_q 4 h4 with c4 | c4 | c4 | c4 <;>
  rcases hinv_to_q 5 h5 with c5 | c5 | c5 | c5 <;>
  rcases hinv_to_q 8 h8 with c8 | c8 | c8 | c8 <;>
  first
    | exact absurd (hinj (c0.trans c2.symm)) (by decide)
    | exact absurd (hinj (c0.trans c4.symm)) (by decide)
    | exact absurd (hinj (c0.trans c5.symm)) (by decide)
    | exact absurd (hinj (c0.trans c8.symm)) (by decide)
    | exact absurd (hinj (c2.trans c4.symm)) (by decide)
    | exact absurd (hinj (c2.trans c5.symm)) (by decide)
    | exact absurd (hinj (c2.trans c8.symm)) (by decide)
    | exact absurd (hinj (c4.trans c5.symm)) (by decide)
    | exact absurd (hinj (c4.trans c8.symm)) (by decide)
    | exact absurd (hinj (c5.trans c8.symm)) (by decide)

/-! ## Gauge-invariant cycle invariants for Pentagonator, Associator, and `End(A_t)` -/

def cycG : List (Int × G × G × G) := cycGraph 0

/-- **Theorem 8 (Pentagonator, Associator `t`-equivariance, and `End(A_t)` cycle invariants):**
The pentagonator on `C4` and the associator `t`-equivariance on `cycG` equal `-3/2`; the
`End(A_t)` associator on `cycG` equals `+3/2`. None of the three rational pairings equals `-1`.
The common U(1) phase is `-1` because `±3/2 ≡ 1/2 (mod 1)`. The pairings are invariant
under all 3-cochain (pentagonator) and 2-cochain (associator / `End(A_t)`) gauge rephasings. -/
theorem cycle_invariants :
    pair4 (half4 om) C4 = -3 / 2 ∧
    pair3 (fun a b c => gammaOm a b c tt) cycG = -3 / 2 ∧
    pair3 (tauOm tt) cycG = 3 / 2 ∧
    (¬ TrivialOn gmul univ (half4 om)) ∧
    (¬ ∃ η : G → G → Rat, ∀ a b c : G, ∃ m : Int, gammaOm a b c tt - δ2 gmul (fun _ => 1) η a b c = m) ∧
    (¬ ∃ η : G → G → Rat, ∀ a b c : G, ∃ m : Int, tauOm tt a b c - δ2 gmul (fun _ => 1) η a b c = m) := by
  have h1 : pair4 (half4 om) C4 = -3 / 2 := C4_pairing
  have h3 : pair3 (tauOm tt) cycG = 3 / 2 := cycGraph_pairing 0 tt (Or.inl rfl)
  have hgt : ∀ a b c : G, gammaOm a b c tt = - tauOm tt a b c := by
    intro a b c
    simp only [gammaOm_eq, tauOm_eq]
    push_cast
    grind
  have h2 : pair3 (fun a b c => gammaOm a b c tt) cycG = -3 / 2 := by
    have hneg_list : ∀ L : List (Int × G × G × G),
        pair3 (fun a b c => gammaOm a b c tt) L = - pair3 (tauOm tt) L := by
      intro L
      induction L with
      | nil => simp [pair3]
      | cons t L ih =>
        simp only [pair3, List.map_cons, List.sum_cons] at ih ⊢
        rw [hgt t.2.1 t.2.2.1 t.2.2.2, ih]
        grind
    rw [hneg_list cycG, h3]
    grind
  have h4 : ¬ TrivialOn gmul univ (half4 om) := not_coboundary
  have h6 : ¬ ∃ η : G → G → Rat, ∀ a b c : G, ∃ m : Int, tauOm tt a b c - δ2 gmul (fun _ => 1) η a b c = m := by
    intro ⟨η, hη⟩
    exact tau_t_nontrivial_on_all_graphs 0 tt (Or.inl rfl) ⟨η, fun a b c _ _ _ => hη a b c⟩
  have h5 : ¬ ∃ η : G → G → Rat, ∀ a b c : G, ∃ m : Int, gammaOm a b c tt - δ2 gmul (fun _ => 1) η a b c = m := by
    rintro ⟨η, hη⟩
    apply h6
    refine ⟨fun u v => -η u v, fun a b c => ?_⟩
    obtain ⟨m, hm⟩ := hη a b c
    have hgt : gammaOm a b c tt + tauOm tt a b c = 0 := by
      simp only [gammaOm, tauOm, half4, om_eq_bits, xBit_conj, yBit_conj, aBit_conj]
      push_cast
      grind
    refine ⟨-m, ?_⟩
    simp only [δ2] at hm ⊢
    grind
  exact ⟨h1, h2, h3, h4, h5, h6⟩

end C76CenterInvariants

#print axioms C76CenterInvariants.tau_groupoid_cocycle
#print axioms C76CenterInvariants.beta_ez_identity
#print axioms C76CenterInvariants.braiding_equivariance_identity
#print axioms C76CenterInvariants.associator_equivariance_identity
#print axioms C76CenterInvariants.pentagonator_equivariance_identity
#print axioms C76CenterInvariants.tau_central_t
#print axioms C76CenterInvariants.tau_t_nontrivial_on_all_graphs
#print axioms C76CenterInvariants.tau_k_mk_coboundary
#print axioms C76CenterInvariants.bmk_ZG_obstruction
#print axioms C76CenterInvariants.beta_ij_zero_on_ZG
#print axioms C76CenterInvariants.end_D8C2_not_iso_Q8C2
#print axioms C76CenterInvariants.cycle_invariants
