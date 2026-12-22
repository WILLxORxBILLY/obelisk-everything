/-!
# Complete Resolution of the Pointed `G`-Crossed Zesting Equivalence Problem (`arXiv:2410.09025`)

Standalone Lean 4.36.0 formalization (zero external imports, zero `sorry`, zero `admit`,
zero `native_decide`, zero custom axioms).

This file proves both halves of the sharp dichotomy resolving Emergent Mind open problem
`equivalence-of-zested-pointed-category-at-g-crossed-level` (Delaney–Galindo–Plavnik–Rowell–Zhang,
`arXiv:2410.09025`, Lemma `gcrossedpointed` and its v1 footnote):

1. **Universal Positive Theorem (`pointed_gcrossed_equiv_zesting`):**
   For *every* group `G`, *every* abelian group `A`, *every* abelian coefficient group `K`
   (e.g. `ℚ/ℤ` or `ℂ×`), *every* bicharacter `cA : A → A → K`, *every* normalized 2-cocycle
   `α ∈ Z²(G, A)`, and *every* normalized skeletal pointed `G`-crossed braided category
   `P = (E = G ×_α A, ω, c, μ, γ)` with trivial component `P_e = C(A, cA)`:
   the **under-crossing** monoidal structure `J_under P`, extracted 3-cochain `ν_under P`,
   and `G`-action compatibility `η_under P` on the exact functor `Φ(g, φ) = Z_g φ`
   satisfy:
   - `(α, ν_under P)` is a valid `G`-crossed braided zesting datum (`δν = cA(α, α)`),
   - `(Φ, J_under P, η_under P) : (Vec_G ⊠ C(A, cA))^{(α, ν_under P)} ≃ P` is a full
     `G`-crossed braided equivalence (all 4 compatibility axioms: associator, full `G`-braiding,
     monoidality of `η_k` w.r.t. `μ_k`, and compositor compatibility w.r.t. `γ_{g,h}`),
   - `J_under P` restricts strictly to `0` on `A × A` (identity on `P_e = C(A, cA)`).

2. **Exact Cohomological Obstruction Characterization (`zesting_equiv_of_cohomologous`,
   `zesting_cohomologous_of_equiv`):**
   Two zestings `(α, ν₁)` and `(α, ν₂)` admit a `G`-crossed braided equivalence `(Φ, J, η)`
   whose `J|_{A×A}` is a coboundary `δh` on `A` (automatic on `ℚ/ℤ` or `ℂ×`, or when `J|_{A×A} = 0`)
   **if and only if** `[ν₂ - ν₁] = 0 ∈ H³(G, K)`.

3. **Sharp Minimal Counterexamples & Gauge-Invariant Obstructions (over exact `ℚ/ℤ`):**
   - **Strict `J = 0` obstruction (`z2x2_strict_J_impossible`):**
     On `G = ℤ/2, A = ℤ/2, α = 0`, `P = Z(Vec_{ℤ/2})`, no strict monoidal structure (`J = 0`)
     on `Φ` lifts to any `η`, whereas `J_under((a,b),(a',b')) = (a'·b)/2` succeeds.
   - **Naive `ν_naive` and Over-Crossing `ν_over` obstruction (`z4_d0_not_gcrossed_equiv_pasym_psym_d1`):**
     On `G = ℤ/2, A = ℤ/2, α(1,1) = 1` (`E = ℤ/4`, `B_z = Rep(ℤ/2)`), we construct an
     explicit valid `ℤ/2`-crossed braided category `P_asym` on `ℤ/4` (verifying all 7 axioms)
     for which BOTH `ν_naive = 0` and `ν_over = 0` select `D₀ = (Vec_{ℤ/2} ⊠ Rep(ℤ/2))^{(α, 0)}`
     and `Φ` with `J = 0` IS a strict `ℤ/2`-graded monoidal equivalence `D₀ ≃ P_asym`,
     YET `D₀` is **not** `ℤ/2`-crossed braided equivalent to `P_asym` (nor to `C(ℤ/4, i^{x²})`
     nor to `D₁`) under **any** grading-preserving automorphism `F ∈ Aut_{ℤ/2}(ℤ/4)`,
     **any** (even unnormalized!) 2-cochain `J : ℤ/4 × ℤ/4 → ℚ/ℤ`, and **any** `η` with `η_0 = 0`
     — witnessed by the 2-term gauge-invariant pairing `invZ4 ω c = ω(1,1,1) + c(1,2) ∈ ℚ/ℤ`,
     while `(Φ, J_under, η_under)` yields `D₁ ≃ P_asym`.
-/

set_option autoImplicit false
set_option maxHeartbeats 2000000

namespace ZestedGCrossed

/-! ## 1. Self-Contained Algebraic Foundations -/

/-- An arbitrary group `(G, 1, *, ⁻¹)`. -/
structure Grp (G : Type) where
  one : G
  mul : G → G → G
  inv : G → G
  mul_assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  one_mul : ∀ a, mul one a = a
  mul_one : ∀ a, mul a one = a
  inv_mul : ∀ a, mul (inv a) a = one
  mul_inv : ∀ a, mul a (inv a) = one

namespace Grp
variable {G : Type} (gr : Grp G)

def conj (x g : G) : G := gr.mul (gr.mul (gr.inv g) x) g

theorem inv_one : gr.inv gr.one = gr.one := by
  have h := gr.mul_one (gr.inv gr.one)
  rw [gr.inv_mul] at h
  exact h.symm

theorem inv_mul_rev (a b : G) : gr.inv (gr.mul a b) = gr.mul (gr.inv b) (gr.inv a) := by
  have h1 : gr.mul (gr.mul (gr.inv b) (gr.inv a)) (gr.mul a b) = gr.one := by
    rw [gr.mul_assoc, ← gr.mul_assoc (gr.inv a), gr.inv_mul, gr.one_mul, gr.inv_mul]
  have h2 := congrArg (fun u => gr.mul u (gr.inv (gr.mul a b))) h1
  rw [gr.mul_assoc, gr.mul_inv, gr.mul_one, gr.one_mul] at h2
  exact h2.symm

theorem conj_one (x : G) : gr.conj x gr.one = x := by
  simp only [conj, gr.inv_one, gr.one_mul, gr.mul_one]

theorem one_conj (g : G) : gr.conj gr.one g = gr.one := by
  simp only [conj, gr.mul_one, gr.inv_mul]

theorem mul_conj (x y g : G) : gr.conj (gr.mul x y) g = gr.mul (gr.conj x g) (gr.conj y g) := by
  simp only [conj]
  rw [gr.mul_assoc (gr.mul (gr.inv g) x) g, ← gr.mul_assoc g (gr.mul (gr.inv g) y) g,
      ← gr.mul_assoc g (gr.inv g) y, gr.mul_inv, gr.one_mul,
      ← gr.mul_assoc (gr.mul (gr.inv g) x) y g, gr.mul_assoc (gr.inv g) x y]

theorem conj_conj (x g h : G) : gr.conj (gr.conj x g) h = gr.conj x (gr.mul g h) := by
  simp only [conj, gr.inv_mul_rev]
  repeat rw [gr.mul_assoc]

theorem mul_eq_mul_conj (x g : G) : gr.mul x g = gr.mul g (gr.conj x g) := by
  simp only [conj]
  rw [← gr.mul_assoc g, ← gr.mul_assoc g, gr.mul_inv, gr.one_mul]

end Grp

/-- A normalized 2-cocycle `α : G × G → A` with trivial `G`-action on the abelian group `A`. -/
structure NormCocycle2 {G A : Type} (gr : Grp G) [Lean.Grind.IntModule A] where
  α : G → G → A
  norm_left : ∀ g, α gr.one g = 0
  norm_right : ∀ g, α g gr.one = 0
  cocycle : ∀ g h k, α h k + α g (gr.mul h k) = α g h + α (gr.mul g h) k

/-- A bimultiplicative bicharacter `cA : A × A → K` between abelian groups `A` and `K`. -/
structure Bicharacter (A K : Type) [Lean.Grind.IntModule A] [Lean.Grind.IntModule K] where
  val : A → A → K
  add_left : ∀ a₁ a₂ b, val (a₁ + a₂) b = val a₁ b + val a₂ b
  add_right : ∀ a b₁ b₂, val a (b₁ + b₂) = val a b₁ + val a b₂

namespace Bicharacter
variable {A K : Type} [Lean.Grind.IntModule A] [Lean.Grind.IntModule K] (cA : Bicharacter A K)

theorem zero_left (b : A) : cA.val 0 b = 0 := by
  have h := cA.add_left 0 0 b
  rw [show (0 : A) + 0 = 0 by grind] at h
  grind

theorem zero_right (a : A) : cA.val a 0 = 0 := by
  have h := cA.add_right a 0 0
  rw [show (0 : A) + 0 = 0 by grind] at h
  grind

theorem neg_left (a b : A) : cA.val (-a) b = -cA.val a b := by
  have h := cA.add_left (-a) a b
  have h0 : (-a) + a = 0 := by grind
  rw [h0, cA.zero_left] at h
  grind

theorem neg_right (a b : A) : cA.val a (-b) = -cA.val a b := by
  have h := cA.add_right a (-b) b
  have h0 : (-b) + b = 0 := by grind
  rw [h0, cA.zero_right] at h
  grind

theorem sub_left (a₁ a₂ b : A) : cA.val (a₁ - a₂) b = cA.val a₁ b - cA.val a₂ b := by
  have hs : a₁ - a₂ = a₁ + (-a₂) := by grind
  rw [hs, cA.add_left, cA.neg_left]
  grind

theorem sub_right (a b₁ b₂ : A) : cA.val a (b₁ - b₂) = cA.val a b₁ - cA.val a b₂ := by
  have hs : b₁ - b₂ = b₁ + (-b₂) := by grind
  rw [hs, cA.add_right, cA.neg_right]
  grind

end Bicharacter

/-! ## 2. Central Extension `E = G ×_α A` and Conjugation Action -/

section CentralExtension

variable {G A : Type} (gr : Grp G) [Lean.Grind.IntModule A] (α : NormCocycle2 gr (A := A))

/-- Underlying type of the central extension `E = G ×_α A`. -/
abbrev Ext (G A : Type) := G × A

def eone : Ext G A := (gr.one, 0)

def emul (x y : Ext G A) : Ext G A :=
  (gr.mul x.1 y.1, x.2 + y.2 + α.α x.1 y.1)

/-- Section `Z_g = (g, 0)`. -/
def Z (g : G) : Ext G A := (g, 0)

/-- Central inclusion `ι(a) = (1, a)`. -/
def ι (a : A) : Ext G A := (gr.one, a)

/-- Canonical right `G`-action on `E = G ×_α A`: `x^k = Z_k⁻¹ x Z_k`. -/
def eact (x : Ext G A) (k : G) : Ext G A :=
  (gr.conj x.1 k, x.2 + α.α x.1 k - α.α k (gr.conj x.1 k))

theorem emul_assoc (x y z : Ext G A) :
    emul gr α (emul gr α x y) z = emul gr α x (emul gr α y z) := by
  rcases x with ⟨g, a⟩; rcases y with ⟨h, b⟩; rcases z with ⟨k, d⟩
  simp only [emul]
  have hc := α.cocycle g h k
  exact Prod.ext (gr.mul_assoc g h k) (by grind)

theorem eone_mul (x : Ext G A) : emul gr α (eone gr) x = x := by
  rcases x with ⟨g, a⟩
  simp only [emul, eone, gr.one_mul, α.norm_left]
  exact Prod.ext rfl (by grind)

theorem mul_eone (x : Ext G A) : emul gr α x (eone gr) = x := by
  rcases x with ⟨g, a⟩
  simp only [emul, eone, gr.mul_one, α.norm_right]
  exact Prod.ext rfl (by grind)

theorem Z_one : Z (A := A) gr.one = eone gr := rfl
theorem ι_zero : ι gr (0 : A) = eone gr := rfl

theorem Z_mul_ι (g : G) (a : A) : emul gr α (Z g) (ι gr a) = (g, a) := by
  simp only [emul, Z, ι, gr.mul_one, α.norm_right]
  exact Prod.ext rfl (by grind)

theorem ι_mul_Z (a : A) (g : G) : emul gr α (ι gr a) (Z g) = (g, a) := by
  simp only [emul, Z, ι, gr.one_mul, α.norm_left]
  exact Prod.ext rfl (by grind)

theorem ι_mul_ι (a b : A) : emul gr α (ι gr a) (ι gr b) = ι gr (a + b) := by
  simp only [emul, ι, gr.one_mul, α.norm_left]
  exact Prod.ext rfl (by grind)

theorem emul_ι (x : Ext G A) (a : A) : emul gr α x (ι gr a) = (x.1, x.2 + a) := by
  rcases x with ⟨g, b⟩
  simp only [emul, ι, gr.mul_one, α.norm_right]
  exact Prod.ext rfl (by grind)

theorem ι_emul (a : A) (x : Ext G A) : emul gr α (ι gr a) x = (x.1, a + x.2) := by
  rcases x with ⟨g, b⟩
  simp only [emul, ι, gr.one_mul, α.norm_left]
  exact Prod.ext rfl (by grind)

theorem ι_central (x : Ext G A) (a : A) :
    emul gr α x (ι gr a) = emul gr α (ι gr a) x := by
  rw [emul_ι, ι_emul]
  exact Prod.ext rfl (by grind)

theorem Z_mul_Z (g h : G) :
    emul gr α (Z g) (Z h) = emul gr α (Z (gr.mul g h)) (ι gr (α.α g h)) := by
  rw [Z_mul_ι]
  simp only [emul, Z]
  exact Prod.ext rfl (by grind)

theorem emul_Z_eq_Z_eact (x : Ext G A) (k : G) :
    emul gr α x (Z k) = emul gr α (Z k) (eact gr α x k) := by
  rcases x with ⟨g, a⟩
  simp only [emul, Z, eact]
  exact Prod.ext (gr.mul_eq_mul_conj g k) (by grind)

theorem eact_one (x : Ext G A) : eact gr α x gr.one = x := by
  rcases x with ⟨g, a⟩
  simp only [eact, gr.conj_one, α.norm_right, α.norm_left]
  exact Prod.ext rfl (by grind)

theorem eact_eone (k : G) : eact gr α (eone gr) k = eone gr := by
  simp only [eact, eone, gr.one_conj, α.norm_left, α.norm_right]
  exact Prod.ext rfl (by grind)

theorem eact_ι (a : A) (k : G) : eact gr α (ι gr a) k = ι gr a := by
  simp only [eact, ι, gr.one_conj, α.norm_left, α.norm_right]
  exact Prod.ext rfl (by grind)

theorem eact_mul (x y : Ext G A) (k : G) :
    eact gr α (emul gr α x y) k = emul gr α (eact gr α x k) (eact gr α y k) := by
  rcases x with ⟨g, a⟩; rcases y with ⟨h, b⟩
  simp only [eact, emul]
  have h1 := α.cocycle g h k
  have h2 := α.cocycle g k (gr.conj h k)
  have h3 := α.cocycle k (gr.conj g k) (gr.conj h k)
  have hgk : gr.mul g k = gr.mul k (gr.conj g k) := gr.mul_eq_mul_conj g k
  have hhk : gr.mul h k = gr.mul k (gr.conj h k) := gr.mul_eq_mul_conj h k
  rw [hhk] at h1
  rw [hgk] at h2
  rw [← gr.mul_conj] at h3
  have h4 : α.α g h + α.α (gr.mul g h) k - α.α k (gr.conj (gr.mul g h) k) =
      α.α g k - α.α k (gr.conj g k) + α.α h k - α.α k (gr.conj h k) +
      α.α (gr.conj g k) (gr.conj h k) := by grind
  exact Prod.ext (gr.mul_conj g h k) (by grind)

theorem eact_eact (x : Ext G A) (g h : G) :
    eact gr α (eact gr α x g) h = eact gr α x (gr.mul g h) := by
  rcases x with ⟨k, a⟩
  simp only [eact]
  have h1 := α.cocycle k g h
  have h2 := α.cocycle g (gr.conj k g) h
  have h3 := α.cocycle g h (gr.conj k (gr.mul g h))
  have hkg : gr.mul k g = gr.mul g (gr.conj k g) := gr.mul_eq_mul_conj k g
  have hkg_h : gr.mul (gr.conj k g) h = gr.mul h (gr.conj (gr.conj k g) h) :=
    gr.mul_eq_mul_conj (gr.conj k g) h
  rw [hkg] at h1
  rw [hkg_h, gr.conj_conj] at h2
  have h4 : α.α k g - α.α g (gr.conj k g) + α.α (gr.conj k g) h -
      α.α h (gr.conj (gr.conj k g) h) =
      α.α k (gr.mul g h) - α.α (gr.mul g h) (gr.conj k (gr.mul g h)) := by
    rw [gr.conj_conj]
    grind
  exact Prod.ext (gr.conj_conj k g h) (by grind)

theorem emul_eq_emul_eact (x y : Ext G A) :
    emul gr α x y = emul gr α y (eact gr α x y.1) := by
  rcases y with ⟨k, b⟩
  change emul gr α x (k, b) = emul gr α (k, b) (eact gr α x k)
  rw [← Z_mul_ι gr α k b, ← emul_assoc, emul_Z_eq_Z_eact, emul_assoc, ι_central, ← emul_assoc]

end CentralExtension

/-! ## 3. Pointed `G`-Crossed Braided Categories, Zesting, and Equivalence -/

section CategoricalStructures

variable {G A K : Type} (gr : Grp G) [Lean.Grind.IntModule A] [Lean.Grind.IntModule K]
  (α : NormCocycle2 gr (A := A)) (cA : Bicharacter A K)

/-- Group 2-cochain differential `δJ(x, y, z) = J(y, z) - J(xy, z) + J(x, yz) - J(x, y)`. -/
def cob2E (J : Ext G A → Ext G A → K) (x y z : Ext G A) : K :=
  J y z - J (emul gr α x y) z + J x (emul gr α y z) - J x y

/-- Group 3-cochain differential on `G`. -/
def cob3G (ν : G → G → G → K) (g₁ g₂ g₃ g₄ : G) : K :=
  ν g₂ g₃ g₄ - ν (gr.mul g₁ g₂) g₃ g₄ + ν g₁ (gr.mul g₂ g₃) g₄ -
  ν g₁ g₂ (gr.mul g₃ g₄) + ν g₁ g₂ g₃

/-- Group 2-cochain differential on `G`. -/
def cob2G (β : G → G → K) (g₁ g₂ g₃ : G) : K :=
  β g₂ g₃ - β (gr.mul g₁ g₂) g₃ + β g₁ (gr.mul g₂ g₃) - β g₁ g₂

/--
A normalized skeletal pointed `G`-crossed braided category on `E = G ×_α A` with trivial
component `C(A, cA)`, encoding all 7 axioms of `DGPRZ2` Section 2.1 verbatim in additive
notation over `K`.
-/
structure PointedGCrossed where
  ω : Ext G A → Ext G A → Ext G A → K
  c : Ext G A → Ext G A → K
  μ : G → Ext G A → Ext G A → K
  γ : G → G → Ext G A → K
  -- Normalization
  ω_norm_1 : ∀ y z, ω (eone gr) y z = 0
  ω_norm_2 : ∀ x z, ω x (eone gr) z = 0
  ω_norm_3 : ∀ x y, ω x y (eone gr) = 0
  ω_triv_A : ∀ a b d, ω (ι gr a) (ι gr b) (ι gr d) = 0
  c_norm_1 : ∀ y, c (eone gr) y = 0
  c_norm_2 : ∀ x, c x (eone gr) = 0
  c_on_A : ∀ a b, c (ι gr a) (ι gr b) = cA.val a b
  μ_norm_g : ∀ x y, μ gr.one x y = 0
  μ_norm_1 : ∀ k y, μ k (eone gr) y = 0
  μ_norm_2 : ∀ k x, μ k x (eone gr) = 0
  γ_norm_1 : ∀ h x, γ gr.one h x = 0
  γ_norm_2 : ∀ g x, γ g gr.one x = 0
  γ_norm_x : ∀ g h, γ g h (eone gr) = 0
  -- All 7 skeletal G-crossed braided axioms (DGPRZ2 lines 450-462)
  pentagon : ∀ a b d₁ d₂,
    ω b d₁ d₂ - ω (emul gr α a b) d₁ d₂ + ω a (emul gr α b d₁) d₂ -
    ω a b (emul gr α d₁ d₂) + ω a b d₁ = 0
  ax1_monoidal_Tg : ∀ g x y z,
    ω (eact gr α x g) (eact gr α y g) (eact gr α z g) +
    μ g x y + μ g (emul gr α x y) z - μ g y z - μ g x (emul gr α y z) - ω x y z = 0
  ax2_assoc_gamma : ∀ k h g x,
    γ k h x + γ (gr.mul k h) g x - γ h g (eact gr α x k) - γ k (gr.mul h g) x = 0
  ax3_monoidal_gamma : ∀ g h x y,
    γ g h x + γ g h y + μ (gr.mul g h) x y -
    μ h (eact gr α x g) (eact gr α y g) - μ g x y - γ g h (emul gr α x y) = 0
  ax4_equiv_c : ∀ g x y,
    -γ y.1 g x + μ g y (eact gr α x y.1) + c x y +
    γ g (gr.conj y.1 g) x - c (eact gr α x g) (eact gr α y g) - μ g x y = 0
  ax5_septagon : ∀ x y z,
    ω z (eact gr α x z.1) (eact gr α y z.1) + c x z -
    ω x z (eact gr α y z.1) + c y z + ω x y z - μ z.1 x y - c (emul gr α x y) z = 0
  ax6_septagon : ∀ x y z,
    ω y z (eact gr α x (gr.mul y.1 z.1)) + γ y.1 z.1 x + c x (emul gr α y z) +
    ω x y z - c (eact gr α x y.1) z - ω y (eact gr α x y.1) z - c x y = 0

/--
A `G`-crossed braided zesting datum `(α, ν)` on `Vec_G ⊠ C(A, cA)`
(`DGPRZ2` Definition 3.1, `arXiv:2410.09025` Definition 2.3).
-/
structure GCrossedZestingDatum where
  ν : G → G → G → K
  norm_1 : ∀ h k, ν gr.one h k = 0
  norm_2 : ∀ g k, ν g gr.one k = 0
  norm_3 : ∀ g h, ν g h gr.one = 0
  zest_cond : ∀ g₁ g₂ g₃ g₄, cob3G gr ν g₁ g₂ g₃ g₄ = cA.val (α.α g₁ g₂) (α.α g₃ g₄)

/--
A `G`-crossed braided equivalence `(Φ = id, J, η) : P₁ ≃ P₂` on the underlying functor
`Φ(g, φ) = Z_g φ` (`DGPRZ2` Definition 2.3 / `Galindo2017` Section 3.1).
-/
structure GCrossedBraidedEquiv (P₁ P₂ : PointedGCrossed gr α cA) where
  J : Ext G A → Ext G A → K
  η : G → Ext G A → K
  J_norm_1 : ∀ y, J (eone gr) y = 0
  J_norm_2 : ∀ x, J x (eone gr) = 0
  η_norm_g : ∀ x, η gr.one x = 0
  η_norm_x : ∀ k, η k (eone gr) = 0
  eq_assoc : ∀ x y z, P₂.ω x y z - P₁.ω x y z = cob2E gr α J x y z
  eq_braid : ∀ x y, P₂.c x y - P₁.c x y = J y (eact gr α x y.1) - J x y - η y.1 x
  eq_mu : ∀ k x y, P₂.μ k x y - P₁.μ k x y =
    J (eact gr α x k) (eact gr α y k) - J x y + η k (emul gr α x y) - η k x - η k y
  eq_gamma : ∀ g h x, P₂.γ g h x - P₁.γ g h x =
    η (gr.mul g h) x - η h (eact gr α x g) - η g x

/-! ## 4. The Zested Category `(Vec_G ⊠ C(A, cA))^{(α, ν)}` -/

def zested_ω (z : GCrossedZestingDatum gr α cA) (x y w : Ext G A) : K :=
  cA.val (α.α x.1 y.1) w.2 + z.ν x.1 y.1 w.1

def zested_c (x y : Ext G A) : K :=
  cA.val x.2 y.2

def zested_μ (z : GCrossedZestingDatum gr α cA) (k : G) (x y : Ext G A) : K :=
  zested_ω gr α cA z (Z k) (eact gr α x k) (eact gr α y k) -
  zested_ω gr α cA z x (Z k) (eact gr α y k) +
  zested_ω gr α cA z x y (Z k)

def zested_γ (z : GCrossedZestingDatum gr α cA) (g h : G) (x : Ext G A) : K :=
  zested_ω gr α cA z (Z g) (eact gr α x g) (Z h) -
  zested_ω gr α cA z (Z g) (Z h) (eact gr α x (gr.mul g h)) -
  zested_ω gr α cA z x (Z g) (Z h) -
  cA.val x.2 (α.α g h)

theorem zested_ω_pentagon (z : GCrossedZestingDatum gr α cA) (a b d₁ d₂ : Ext G A) :
    zested_ω gr α cA z b d₁ d₂ - zested_ω gr α cA z (emul gr α a b) d₁ d₂ +
    zested_ω gr α cA z a (emul gr α b d₁) d₂ - zested_ω gr α cA z a b (emul gr α d₁ d₂) +
    zested_ω gr α cA z a b d₁ = 0 := by
  simp only [zested_ω, emul]
  have hz := z.zest_cond a.1 b.1 d₁.1 d₂.1
  unfold cob3G at hz
  have hα := α.cocycle a.1 b.1 d₁.1
  have h1 : cA.val (α.α b.1 d₁.1) d₂.2 - cA.val (α.α (gr.mul a.1 b.1) d₁.1) d₂.2 +
      cA.val (α.α a.1 (gr.mul b.1 d₁.1)) d₂.2 - cA.val (α.α a.1 b.1) d₂.2 = 0 := by
    have hL := cA.add_left (α.α b.1 d₁.1) (α.α a.1 (gr.mul b.1 d₁.1)) d₂.2
    have hR := cA.add_left (α.α a.1 b.1) (α.α (gr.mul a.1 b.1) d₁.1) d₂.2
    rw [hα] at hL
    grind
  have h2 : cA.val (α.α a.1 b.1) (d₁.2 + d₂.2 + α.α d₁.1 d₂.1) =
      cA.val (α.α a.1 b.1) d₁.2 + cA.val (α.α a.1 b.1) d₂.2 +
      cA.val (α.α a.1 b.1) (α.α d₁.1 d₂.1) := by
    rw [cA.add_right, cA.add_right]
  rw [h2]
  grind

theorem zested_ax5 (z : GCrossedZestingDatum gr α cA) (x y w : Ext G A) :
    zested_ω gr α cA z w (eact gr α x w.1) (eact gr α y w.1) + zested_c cA x w -
    zested_ω gr α cA z x w (eact gr α y w.1) + zested_c cA y w +
    zested_ω gr α cA z x y w - zested_μ gr α cA z w.1 x y -
    zested_c cA (emul gr α x y) w = 0 := by
  simp only [zested_μ, zested_ω, zested_c, Z, emul]
  rw [cA.zero_right, cA.add_left, cA.add_left]
  grind

theorem zested_ax6 (z : GCrossedZestingDatum gr α cA) (x y w : Ext G A) :
    zested_ω gr α cA z y w (eact gr α x (gr.mul y.1 w.1)) + zested_γ gr α cA z y.1 w.1 x +
    zested_c cA x (emul gr α y w) + zested_ω gr α cA z x y w -
    zested_c cA (eact gr α x y.1) w - zested_ω gr α cA z y (eact gr α x y.1) w -
    zested_c cA x y = 0 := by
  simp only [zested_γ, zested_ω, zested_c, Z, emul, eact]
  rw [cA.zero_right, cA.zero_right, cA.add_right, cA.add_right,
      cA.sub_left, cA.add_left]
  grind

theorem zested_ax1 (z : GCrossedZestingDatum gr α cA) (g : G) (x y w : Ext G A) :
    zested_ω gr α cA z (eact gr α x g) (eact gr α y g) (eact gr α w g) +
    zested_μ gr α cA z g x y + zested_μ gr α cA z g (emul gr α x y) w -
    zested_μ gr α cA z g y w - zested_μ gr α cA z g x (emul gr α y w) -
    zested_ω gr α cA z x y w = 0 := by
  have p1 := zested_ω_pentagon gr α cA z (Z g) (eact gr α x g) (eact gr α y g) (eact gr α w g)
  have p2 := zested_ω_pentagon gr α cA z x (Z g) (eact gr α y g) (eact gr α w g)
  have p3 := zested_ω_pentagon gr α cA z x y (Z g) (eact gr α w g)
  have p4 := zested_ω_pentagon gr α cA z x y w (Z g)
  rw [← emul_Z_eq_Z_eact gr α x g, ← eact_mul gr α x y g, ← eact_mul gr α y w g] at p1
  rw [← emul_Z_eq_Z_eact gr α y g, ← eact_mul gr α y w g] at p2
  rw [← emul_Z_eq_Z_eact gr α w g] at p3
  unfold zested_μ
  grind

theorem zested_ax2 (z : GCrossedZestingDatum gr α cA) (k h g : G) (x : Ext G A) :
    zested_γ gr α cA z k h x + zested_γ gr α cA z (gr.mul k h) g x -
    zested_γ gr α cA z h g (eact gr α x k) - zested_γ gr α cA z k (gr.mul h g) x = 0 := by
  have p1 := zested_ω_pentagon gr α cA z (Z k) (Z h) (Z g) (eact gr α x (gr.mul (gr.mul k h) g))
  have p2 := zested_ω_pentagon gr α cA z (Z k) (Z h) (eact gr α x (gr.mul k h)) (Z g)
  have p3 := zested_ω_pentagon gr α cA z (Z k) (eact gr α x k) (Z h) (Z g)
  have p4 := zested_ω_pentagon gr α cA z x (Z k) (Z h) (Z g)
  have hkh : emul gr α (Z k) (Z h) = (gr.mul k h, α.α k h) := by rw [Z_mul_Z, Z_mul_ι]
  have hhg : emul gr α (Z h) (Z g) = (gr.mul h g, α.α h g) := by rw [Z_mul_Z, Z_mul_ι]
  have h1 : zested_ω gr α cA z (emul gr α (Z k) (Z h)) (Z g) (eact gr α x (gr.mul (gr.mul k h) g)) =
      zested_ω gr α cA z (Z (gr.mul k h)) (Z g) (eact gr α x (gr.mul (gr.mul k h) g)) := by
    rw [hkh]; rfl
  have h2 : zested_ω gr α cA z (Z k) (emul gr α (Z h) (Z g)) (eact gr α x (gr.mul (gr.mul k h) g)) =
      zested_ω gr α cA z (Z k) (Z (gr.mul h g)) (eact gr α x (gr.mul k (gr.mul h g))) := by
    rw [hhg, gr.mul_assoc]; rfl
  have h3 : zested_ω gr α cA z (Z h) (Z g) (eact gr α x (gr.mul (gr.mul k h) g)) =
      zested_ω gr α cA z (Z h) (Z g) (eact gr α (eact gr α x k) (gr.mul h g)) := by
    rw [eact_eact, gr.mul_assoc]
  have h4 : zested_ω gr α cA z (emul gr α (Z k) (Z h)) (eact gr α x (gr.mul k h)) (Z g) =
      zested_ω gr α cA z (Z (gr.mul k h)) (eact gr α x (gr.mul k h)) (Z g) := by
    rw [hkh]; rfl
  have h5 : emul gr α (Z h) (eact gr α x (gr.mul k h)) = emul gr α (eact gr α x k) (Z h) := by
    rw [← eact_eact gr α x k h, ← emul_Z_eq_Z_eact gr α (eact gr α x k) h]
  have h6 : emul gr α (eact gr α x (gr.mul k h)) (Z g) =
      emul gr α (Z g) (eact gr α x (gr.mul (gr.mul k h) g)) := by
    rw [emul_Z_eq_Z_eact, eact_eact]
  have h7 : zested_ω gr α cA z (Z k) (eact gr α x k) (emul gr α (Z h) (Z g)) =
      zested_ω gr α cA z (Z k) (eact gr α x k) (Z (gr.mul h g)) +
      cA.val (α.α k (gr.conj x.1 k)) (α.α h g) := by
    rw [hhg]; simp only [zested_ω, Z, eact]; rw [cA.zero_right]; grind
  have h8 : zested_ω gr α cA z x (Z k) (emul gr α (Z h) (Z g)) =
      zested_ω gr α cA z x (Z k) (Z (gr.mul h g)) +
      cA.val (α.α x.1 k) (α.α h g) := by
    rw [hhg]; simp only [zested_ω, Z]; rw [cA.zero_right]; grind
  have h9 : zested_ω gr α cA z x (emul gr α (Z k) (Z h)) (Z g) =
      zested_ω gr α cA z x (Z (gr.mul k h)) (Z g) := by
    rw [hkh]; rfl
  have h10 : zested_ω gr α cA z (emul gr α x (Z k)) (Z h) (Z g) =
      zested_ω gr α cA z (emul gr α (Z k) (eact gr α x k)) (Z h) (Z g) := by
    rw [emul_Z_eq_Z_eact]
  have h11 : zested_ω gr α cA z (Z h) (eact gr α x (gr.mul k h)) (Z g) =
      zested_ω gr α cA z (Z h) (eact gr α (eact gr α x k) h) (Z g) := by
    rw [eact_eact]
  rw [h1, h2, h3] at p1
  rw [h4, h5, h6, h11] at p2
  rw [h7] at p3
  rw [h8, h9, h10] at p4
  have hcA_xk : cA.val (eact gr α x k).2 (α.α h g) =
      cA.val x.2 (α.α h g) + cA.val (α.α x.1 k) (α.α h g) -
      cA.val (α.α k (gr.conj x.1 k)) (α.α h g) := by
    change cA.val (x.2 + α.α x.1 k - α.α k (gr.conj x.1 k)) (α.α h g) = _
    rw [cA.sub_left, cA.add_left]
  have hα := α.cocycle k h g
  have hcA_coc : cA.val x.2 (α.α k h) + cA.val x.2 (α.α (gr.mul k h) g) -
      cA.val x.2 (α.α h g) - cA.val x.2 (α.α k (gr.mul h g)) = 0 := by
    have hL := cA.add_right x.2 (α.α h g) (α.α k (gr.mul h g))
    have hR := cA.add_right x.2 (α.α k h) (α.α (gr.mul k h) g)
    rw [hα] at hL
    grind
  unfold zested_γ
  rw [hcA_xk]
  grind

theorem zested_ax3 (z : GCrossedZestingDatum gr α cA) (g h : G) (x y : Ext G A) :
    zested_γ gr α cA z g h x + zested_γ gr α cA z g h y +
    zested_μ gr α cA z (gr.mul g h) x y -
    zested_μ gr α cA z h (eact gr α x g) (eact gr α y g) -
    zested_μ gr α cA z g x y - zested_γ gr α cA z g h (emul gr α x y) = 0 := by
  have p1 := zested_ω_pentagon gr α cA z (Z g) (Z h) (eact gr α x (gr.mul g h)) (eact gr α y (gr.mul g h))
  have p2 := zested_ω_pentagon gr α cA z (Z g) (eact gr α x g) (Z h) (eact gr α y (gr.mul g h))
  have p3 := zested_ω_pentagon gr α cA z (Z g) (eact gr α x g) (eact gr α y g) (Z h)
  have p4 := zested_ω_pentagon gr α cA z x (Z g) (Z h) (eact gr α y (gr.mul g h))
  have p5 := zested_ω_pentagon gr α cA z x (Z g) (eact gr α y g) (Z h)
  have p6 := zested_ω_pentagon gr α cA z x y (Z g) (Z h)
  have hgh : emul gr α (Z g) (Z h) = (gr.mul g h, α.α g h) := by rw [Z_mul_Z, Z_mul_ι]
  have h1a : zested_ω gr α cA z (emul gr α (Z g) (Z h)) (eact gr α x (gr.mul g h)) (eact gr α y (gr.mul g h)) =
      zested_ω gr α cA z (Z (gr.mul g h)) (eact gr α x (gr.mul g h)) (eact gr α y (gr.mul g h)) := by
    rw [hgh]; rfl
  have h1b : emul gr α (Z h) (eact gr α x (gr.mul g h)) = emul gr α (eact gr α x g) (Z h) := by
    rw [← eact_eact, ← emul_Z_eq_Z_eact]
  have h1c : emul gr α (eact gr α x (gr.mul g h)) (eact gr α y (gr.mul g h)) =
      eact gr α (emul gr α x y) (gr.mul g h) := (eact_mul gr α x y (gr.mul g h)).symm
  have h1d : zested_ω gr α cA z (Z h) (eact gr α x (gr.mul g h)) (eact gr α y (gr.mul g h)) =
      zested_ω gr α cA z (Z h) (eact gr α (eact gr α x g) h) (eact gr α (eact gr α y g) h) := by
    rw [eact_eact, eact_eact]
  have h2a : emul gr α (Z h) (eact gr α y (gr.mul g h)) = emul gr α (eact gr α y g) (Z h) := by
    rw [← eact_eact, ← emul_Z_eq_Z_eact]
  have h2b : zested_ω gr α cA z (eact gr α x g) (Z h) (eact gr α y (gr.mul g h)) =
      zested_ω gr α cA z (eact gr α x g) (Z h) (eact gr α (eact gr α y g) h) := by
    rw [eact_eact]
  have h3a : emul gr α (eact gr α x g) (eact gr α y g) = eact gr α (emul gr α x y) g :=
    (eact_mul gr α x y g).symm
  have h4a : emul gr α x (Z g) = emul gr α (Z g) (eact gr α x g) := emul_Z_eq_Z_eact gr α x g
  have h4b : zested_ω gr α cA z x (emul gr α (Z g) (Z h)) (eact gr α y (gr.mul g h)) =
      zested_ω gr α cA z x (Z (gr.mul g h)) (eact gr α y (gr.mul g h)) := by
    rw [hgh]; rfl
  have h6a : zested_ω gr α cA z x y (emul gr α (Z g) (Z h)) =
      zested_ω gr α cA z x y (Z (gr.mul g h)) + cA.val (α.α x.1 y.1) (α.α g h) := by
    rw [hgh]; simp only [zested_ω, Z]; rw [cA.zero_right]; grind
  have h6b : emul gr α y (Z g) = emul gr α (Z g) (eact gr α y g) := emul_Z_eq_Z_eact gr α y g
  rw [h1a, h1b, h1c, h1d] at p1
  rw [h2a, h2b] at p2
  rw [h3a] at p3
  rw [h4a, h4b, h2a] at p4
  rw [h4a, ← h6b] at p5
  rw [h6a, h6b] at p6
  have hcA_xy : cA.val (emul gr α x y).2 (α.α g h) =
      cA.val x.2 (α.α g h) + cA.val y.2 (α.α g h) + cA.val (α.α x.1 y.1) (α.α g h) := by
    change cA.val (x.2 + y.2 + α.α x.1 y.1) (α.α g h) = _
    rw [cA.add_left, cA.add_left]
  unfold zested_γ zested_μ
  rw [hcA_xy]
  grind

theorem zested_ax4 (z : GCrossedZestingDatum gr α cA) (g : G) (x y : Ext G A) :
    -zested_γ gr α cA z y.1 g x + zested_μ gr α cA z g y (eact gr α x y.1) +
    zested_c cA x y + zested_γ gr α cA z g (gr.conj y.1 g) x -
    zested_c cA (eact gr α x g) (eact gr α y g) - zested_μ gr α cA z g x y = 0 := by
  let h := y.1
  let hg := gr.conj h g
  have hgh : gr.mul h g = gr.mul g hg := gr.mul_eq_mul_conj h g
  have hμ1 : zested_μ gr α cA z g y (eact gr α x h) =
      zested_ω gr α cA z (Z g) (Z hg) (eact gr α x (gr.mul h g)) -
      zested_ω gr α cA z (Z h) (Z g) (eact gr α x (gr.mul h g)) +
      zested_ω gr α cA z (Z h) (eact gr α x h) (Z g) := by
    unfold zested_μ
    rw [eact_eact gr α x h g]
    rfl
  have hμ2 : zested_μ gr α cA z g x y =
      zested_ω gr α cA z (Z g) (eact gr α x g) (Z hg) +
      cA.val (α.α g (gr.conj x.1 g)) (y.2 + α.α h g - α.α g hg) -
      (zested_ω gr α cA z x (Z g) (Z hg) +
       cA.val (α.α x.1 g) (y.2 + α.α h g - α.α g hg)) +
      zested_ω gr α cA z x (Z h) (Z g) := by
    simp only [zested_μ, zested_ω, Z, eact, h, hg]
    rw [cA.zero_right, cA.zero_right, cA.zero_right]
    grind
  have hγ1 : zested_γ gr α cA z h g x =
      zested_ω gr α cA z (Z h) (eact gr α x h) (Z g) -
      zested_ω gr α cA z (Z h) (Z g) (eact gr α x (gr.mul h g)) -
      zested_ω gr α cA z x (Z h) (Z g) -
      cA.val x.2 (α.α h g) := rfl
  have hγ2 : zested_γ gr α cA z g hg x =
      zested_ω gr α cA z (Z g) (eact gr α x g) (Z hg) -
      zested_ω gr α cA z (Z g) (Z hg) (eact gr α x (gr.mul h g)) -
      zested_ω gr α cA z x (Z g) (Z hg) -
      cA.val x.2 (α.α g hg) := by
    unfold zested_γ
    rw [← hgh]
  have hc_diff : zested_c cA (eact gr α x g) (eact gr α y g) =
      cA.val x.2 y.2 + cA.val x.2 (α.α h g) - cA.val x.2 (α.α g hg) +
      cA.val (α.α x.1 g) (y.2 + α.α h g - α.α g hg) -
      cA.val (α.α g (gr.conj x.1 g)) (y.2 + α.α h g - α.α g hg) := by
    simp only [zested_c, eact, h, hg]
    rw [cA.sub_left, cA.add_left, cA.sub_right, cA.add_right]
  change -zested_γ gr α cA z h g x + zested_μ gr α cA z g y (eact gr α x h) +
    zested_c cA x y + zested_γ gr α cA z g hg x -
    zested_c cA (eact gr α x g) (eact gr α y g) - zested_μ gr α cA z g x y = 0
  rw [hμ1, hμ2, hγ1, hγ2, hc_diff]
  unfold zested_c
  grind

/-- The zested `G`-crossed braided category `(Vec_G ⊠ C(A, cA))^{(α, ν)}` satisfies all 7 axioms! -/
def zestedCategory (z : GCrossedZestingDatum gr α cA) : PointedGCrossed gr α cA where
  ω := zested_ω gr α cA z
  c := zested_c cA
  μ := zested_μ gr α cA z
  γ := zested_γ gr α cA z
  ω_norm_1 y w := by simp only [zested_ω, eone, α.norm_left, cA.zero_left, z.norm_1]; grind
  ω_norm_2 x w := by simp only [zested_ω, eone, α.norm_right, cA.zero_left, z.norm_2]; grind
  ω_norm_3 x y := by simp only [zested_ω, eone, cA.zero_right, z.norm_3]; grind
  ω_triv_A a b d := by simp only [zested_ω, ι, α.norm_left, cA.zero_left, z.norm_1]; grind
  c_norm_1 y := cA.zero_left y.2
  c_norm_2 x := cA.zero_right x.2
  c_on_A a b := rfl
  μ_norm_g x y := by
    unfold zested_μ
    rw [eact_one, eact_one]
    simp only [zested_ω, Z, α.norm_left, α.norm_right, cA.zero_left, cA.zero_right,
      z.norm_1, z.norm_2, z.norm_3]
    grind
  μ_norm_1 k y := by
    unfold zested_μ
    rw [eact_eone]
    simp only [zested_ω, Z, eone, α.norm_left, α.norm_right, cA.zero_left, z.norm_1, z.norm_2]
    grind
  μ_norm_2 k x := by
    unfold zested_μ
    rw [eact_eone]
    simp only [zested_ω, Z, eone, α.norm_right, cA.zero_left, cA.zero_right, z.norm_2, z.norm_3]
    grind
  γ_norm_1 h x := by
    unfold zested_γ
    rw [eact_one, gr.one_mul]
    simp only [zested_ω, Z, α.norm_left, cA.zero_left, cA.zero_right, z.norm_1, z.norm_2]
    grind
  γ_norm_2 g x := by
    unfold zested_γ
    rw [gr.mul_one]
    simp only [zested_ω, Z, α.norm_right, cA.zero_left, cA.zero_right, z.norm_2, z.norm_3]
    grind
  γ_norm_x g h := by
    unfold zested_γ
    rw [eact_eone, eact_eone]
    simp only [zested_ω, Z, eone, α.norm_right, cA.zero_left, cA.zero_right,
      z.norm_1, z.norm_2, z.norm_3]
    grind
  pentagon := zested_ω_pentagon gr α cA z
  ax1_monoidal_Tg := zested_ax1 gr α cA z
  ax2_assoc_gamma := zested_ax2 gr α cA z
  ax3_monoidal_gamma := zested_ax3 gr α cA z
  ax4_equiv_c := zested_ax4 gr α cA z
  ax5_septagon := zested_ax5 gr α cA z
  ax6_septagon := zested_ax6 gr α cA z

/-! ## 5. Universal Positive Theorem: Explicit Under-Crossing Equivalence -/

section MainPositiveTheorem

variable (P : PointedGCrossed gr α cA)

/-- Explicit closed-form under-crossing monoidal structure `J_under` on `Φ(g, φ) = Z_g φ`. -/
def J_under (x y : Ext G A) : K :=
  -P.ω (Z x.1) (ι gr x.2) y +
  P.ω (ι gr x.2) (Z y.1) (ι gr y.2) +
  P.c (Z y.1) (ι gr x.2) -
  P.ω (Z y.1) (ι gr x.2) (ι gr y.2) +
  P.ω (Z x.1) (Z y.1) (ι gr (x.2 + y.2)) -
  P.ω (Z (gr.mul x.1 y.1)) (ι gr (α.α x.1 y.1)) (ι gr (x.2 + y.2)) -
  cA.val (α.α x.1 y.1) (x.2 + y.2)

/-- Reduced associator `ω̃ = ω - δ(J_under)`. -/
def ω_tilde (x y z : Ext G A) : K :=
  P.ω x y z - cob2E gr α (J_under gr α cA P) x y z

/-- Extracted under-crossing zesting 3-cochain `ν_under(g, h, k) = ω̃(Z_g, Z_h, Z_k)`. -/
def ν_under (g h k : G) : K :=
  ω_tilde gr α cA P (Z g) (Z h) (Z k)

/-- Extracted `G`-action compatibility natural isomorphism `η_under`. -/
def η_under (h : G) (x : Ext G A) : K :=
  J_under gr α cA P (Z h) (eact gr α x h) -
  J_under gr α cA P x (Z h) -
  P.c x (Z h)

theorem J_under_norm_1 (y : Ext G A) : J_under gr α cA P (eone gr) y = 0 := by
  unfold J_under
  change -P.ω (Z gr.one) (ι gr 0) y + P.ω (ι gr 0) (Z y.1) (ι gr y.2) +
    P.c (Z y.1) (ι gr 0) - P.ω (Z y.1) (ι gr 0) (ι gr y.2) +
    P.ω (Z gr.one) (Z y.1) (ι gr (0 + y.2)) -
    P.ω (Z (gr.mul gr.one y.1)) (ι gr (α.α gr.one y.1)) (ι gr (0 + y.2)) -
    cA.val (α.α gr.one y.1) (0 + y.2) = 0
  rw [Z_one, ι_zero, α.norm_left, ι_zero, cA.zero_left,
      P.ω_norm_1, P.ω_norm_1, P.ω_norm_1, P.ω_norm_2, P.ω_norm_2, P.c_norm_2]
  grind

theorem J_under_norm_2 (x : Ext G A) : J_under gr α cA P x (eone gr) = 0 := by
  unfold J_under
  change -P.ω (Z x.1) (ι gr x.2) (eone gr) + P.ω (ι gr x.2) (Z gr.one) (ι gr 0) +
    P.c (Z gr.one) (ι gr x.2) - P.ω (Z gr.one) (ι gr x.2) (ι gr 0) +
    P.ω (Z x.1) (Z gr.one) (ι gr (x.2 + 0)) -
    P.ω (Z (gr.mul x.1 gr.one)) (ι gr (α.α x.1 gr.one)) (ι gr (x.2 + 0)) -
    cA.val (α.α x.1 gr.one) (x.2 + 0) = 0
  rw [Z_one, ι_zero, α.norm_right, ι_zero, cA.zero_left,
      P.ω_norm_3, P.ω_norm_3, P.ω_norm_3, P.ω_norm_2, P.ω_norm_2, P.c_norm_1]
  grind

theorem J_under_on_A (a b : A) : J_under gr α cA P (ι gr a) (ι gr b) = 0 := by
  unfold J_under
  change -P.ω (Z gr.one) (ι gr a) (ι gr b) + P.ω (ι gr a) (Z gr.one) (ι gr b) +
    P.c (Z gr.one) (ι gr a) - P.ω (Z gr.one) (ι gr a) (ι gr b) +
    P.ω (Z gr.one) (Z gr.one) (ι gr (a + b)) -
    P.ω (Z (gr.mul gr.one gr.one)) (ι gr (α.α gr.one gr.one)) (ι gr (a + b)) -
    cA.val (α.α gr.one gr.one) (a + b) = 0
  rw [Z_one, α.norm_left, ι_zero, cA.zero_left,
      P.ω_norm_1, P.ω_norm_2, P.ω_norm_1, P.ω_norm_2, P.c_norm_1]
  grind

theorem J_under_on_Z (g h : G) : J_under gr α cA P (Z g) (Z h) = 0 := by
  unfold J_under
  change -P.ω (Z g) (ι gr 0) (Z h) + P.ω (ι gr 0) (Z h) (ι gr 0) +
    P.c (Z h) (ι gr 0) - P.ω (Z h) (ι gr 0) (ι gr 0) +
    P.ω (Z g) (Z h) (ι gr (0 + 0)) -
    P.ω (Z (gr.mul g h)) (ι gr (α.α g h)) (ι gr (0 + 0)) -
    cA.val (α.α g h) (0 + 0) = 0
  rw [show (0 : A) + 0 = 0 by grind, ι_zero, cA.zero_right,
      P.ω_norm_2, P.ω_norm_1, P.ω_norm_3, P.ω_norm_3, P.ω_norm_3, P.c_norm_2]
  grind

theorem J_under_ι_left (a : A) (y : Ext G A) :
    J_under gr α cA P (ι gr a) y =
    P.ω (ι gr a) (Z y.1) (ι gr y.2) + P.c (Z y.1) (ι gr a) - P.ω (Z y.1) (ι gr a) (ι gr y.2) := by
  unfold J_under
  change -P.ω (Z gr.one) (ι gr a) y + P.ω (ι gr a) (Z y.1) (ι gr y.2) +
    P.c (Z y.1) (ι gr a) - P.ω (Z y.1) (ι gr a) (ι gr y.2) +
    P.ω (Z gr.one) (Z y.1) (ι gr (a + y.2)) -
    P.ω (Z (gr.mul gr.one y.1)) (ι gr (α.α gr.one y.1)) (ι gr (a + y.2)) -
    cA.val (α.α gr.one y.1) (a + y.2) = _
  rw [Z_one, α.norm_left, ι_zero, cA.zero_left, P.ω_norm_1, P.ω_norm_1, P.ω_norm_2]
  grind

theorem J_under_ι_right (x : Ext G A) (b : A) :
    J_under gr α cA P x (ι gr b) = -P.ω (Z x.1) (ι gr x.2) (ι gr b) := by
  unfold J_under
  change -P.ω (Z x.1) (ι gr x.2) (ι gr b) + P.ω (ι gr x.2) (Z gr.one) (ι gr b) +
    P.c (Z gr.one) (ι gr x.2) - P.ω (Z gr.one) (ι gr x.2) (ι gr b) +
    P.ω (Z x.1) (Z gr.one) (ι gr (x.2 + b)) -
    P.ω (Z (gr.mul x.1 gr.one)) (ι gr (α.α x.1 gr.one)) (ι gr (x.2 + b)) -
    cA.val (α.α x.1 gr.one) (x.2 + b) = _
  rw [Z_one, α.norm_right, ι_zero, cA.zero_left,
      P.ω_norm_2, P.ω_norm_1, P.ω_norm_2, P.ω_norm_2, P.c_norm_1]
  grind

/-- Step 1: `J_under` matches the relative braiding of `P_e = C(A, cA)` identically. -/
theorem rel_braid_match (x : Ext G A) (b : A) :
    J_under gr α cA P (ι gr b) x - J_under gr α cA P x (ι gr b) =
    P.c x (ι gr b) - cA.val x.2 b := by
  rw [J_under_ι_left, J_under_ι_right]
  have h5 := P.ax5_septagon (Z x.1) (ι gr x.2) (ι gr b)
  have hι1 : (ι gr b).1 = gr.one := rfl
  rw [hι1, eact_one, eact_one, P.μ_norm_g, Z_mul_ι, P.c_on_A] at h5
  have hx : (x.1, x.2) = x := rfl
  rw [hx] at h5
  grind

theorem ω_tilde_pentagon (a b d₁ d₂ : Ext G A) :
    ω_tilde gr α cA P b d₁ d₂ - ω_tilde gr α cA P (emul gr α a b) d₁ d₂ +
    ω_tilde gr α cA P a (emul gr α b d₁) d₂ - ω_tilde gr α cA P a b (emul gr α d₁ d₂) +
    ω_tilde gr α cA P a b d₁ = 0 := by
  have hp := P.pentagon a b d₁ d₂
  unfold ω_tilde cob2E
  rw [emul_assoc gr α a b d₁, emul_assoc gr α b d₁ d₂]
  grind

/-- Step 2 (Identity ii): `ω̃(x, ι b, z) = 0` for all `x, z ∈ E`, `b ∈ A`. -/
theorem ω_tilde_middle_zero (x : Ext G A) (b : A) (z : Ext G A) :
    ω_tilde gr α cA P x (ι gr b) z = 0 := by
  rcases x with ⟨g, a⟩; rcases z with ⟨h, d⟩
  unfold ω_tilde cob2E
  rw [J_under_ι_left, J_under_ι_right, emul_ι, ι_emul]
  have hadd : (a + b) + d = a + (b + d) := by grind
  unfold J_under
  dsimp only
  rw [hadd]
  have p1 := P.pentagon (Z g) (ι gr a) (ι gr b) (h, d)
  rw [Z_mul_ι, ι_mul_ι, ι_emul] at p1
  have h6 := P.ax6_septagon (Z h) (ι gr a) (ι gr b)
  have hιa : (ι gr a).1 = gr.one := rfl
  have hιb : (ι gr b).1 = gr.one := rfl
  rw [hιa, hιb, gr.one_mul, eact_one, P.γ_norm_1, ι_mul_ι] at h6
  have p2 := P.pentagon (ι gr a) (ι gr b) (Z h) (ι gr d)
  rw [ι_mul_ι, Z_mul_ι, ι_mul_Z] at p2
  have p3 := P.pentagon (Z h) (ι gr a) (ι gr b) (ι gr d)
  rw [Z_mul_ι, ι_mul_ι, ι_mul_ι, P.ω_triv_A] at p3
  have p4 := P.pentagon (ι gr a) (Z h) (ι gr b) (ι gr d)
  rw [ι_mul_Z, Z_mul_ι, ι_mul_ι] at p4
  grind

/-- Helper: `ω̃(ι a, x, ι b) = 0` from Axiom (6) + Identity (ii). -/
theorem ω_tilde_outer_A_zero (a b : A) (x : Ext G A) :
    ω_tilde gr α cA P (ι gr a) x (ι gr b) = 0 := by
  have h6 := P.ax6_septagon x (ι gr a) (ι gr b)
  have hιa : (ι gr a).1 = gr.one := rfl
  have hιb : (ι gr b).1 = gr.one := rfl
  rw [hιa, hιb, gr.one_mul, eact_one, P.γ_norm_1, ι_mul_ι] at h6
  have rb1 := rel_braid_match gr α cA P x a
  have rb2 := rel_braid_match gr α cA P x b
  have rb3 := rel_braid_match gr α cA P x (a + b)
  have hcb := cA.add_right x.2 a b
  have e1 : ω_tilde gr α cA P (ι gr a) (ι gr b) x = 0 := ω_tilde_middle_zero gr α cA P (ι gr a) b x
  have e2 : ω_tilde gr α cA P x (ι gr a) (ι gr b) = 0 := ω_tilde_middle_zero gr α cA P x a (ι gr b)
  unfold ω_tilde cob2E at e1 e2 ⊢
  have hc1 : emul gr α (ι gr a) x = emul gr α x (ι gr a) := (ι_central gr α x a).symm
  have hc2 : emul gr α (ι gr b) x = emul gr α x (ι gr b) := (ι_central gr α x b).symm
  have hc3 : emul gr α (ι gr (a + b)) x = emul gr α x (ι gr (a + b)) := (ι_central gr α x (a + b)).symm
  have habx : emul gr α (ι gr a) (emul gr α x (ι gr b)) = emul gr α x (ι gr (a + b)) := by
    rw [← emul_assoc, hc1, emul_assoc, ι_mul_ι]
  have haxb : emul gr α (emul gr α x (ι gr a)) (ι gr b) = emul gr α x (ι gr (a + b)) := by
    rw [emul_assoc, ι_mul_ι]
  rw [ι_mul_ι, J_under_on_A, hc2] at e1
  rw [ι_mul_ι, J_under_on_A] at e2
  grind

/-- Step 3a (Identity iii on sections): `ω̃(ι a, Z_g, Z_h) = 0` from two instances of Axiom (5). -/
theorem ω_tilde_left_Z_zero (a : A) (g h : G) :
    ω_tilde gr α cA P (ι gr a) (Z g) (Z h) = 0 := by
  unfold ω_tilde cob2E
  rw [J_under_on_Z, J_under_ι_left, J_under_ι_left, ι_mul_Z, Z_mul_Z, Z_mul_ι]
  have hz0 : (Z (A := A) g).1 = g := rfl
  have hz0' : (Z (A := A) g).2 = 0 := rfl
  have hJ : J_under gr α cA P (g, a) (Z h) =
      -P.ω (Z g) (ι gr a) (Z h) + P.c (Z h) (ι gr a) +
      P.ω (Z g) (Z h) (ι gr a) -
      P.ω (Z (gr.mul g h)) (ι gr (α.α g h)) (ι gr a) -
      cA.val (α.α g h) a := by
    unfold J_under
    dsimp only [Z]
    rw [show a + 0 = a by grind, ι_zero, P.ω_norm_3, P.ω_norm_3]
    grind
  rw [hJ, hz0, hz0', ι_zero, P.ω_norm_3, P.ω_norm_3]
  have h5a := P.ax5_septagon (Z g) (Z h) (ι gr a)
  have h5b := P.ax5_septagon (Z (gr.mul g h)) (ι gr (α.α g h)) (ι gr a)
  have hι1 : (ι gr a).1 = gr.one := rfl
  rw [hι1, eact_one, eact_one, P.μ_norm_g, Z_mul_Z, Z_mul_ι] at h5a
  rw [hι1, eact_one, eact_one, P.μ_norm_g, Z_mul_ι, P.c_on_A] at h5b
  grind

/-- Step 3b: `ω̃(ι a, Z_g, (h, d)) = 0` from 6 Pentagons + Step 3a. -/
theorem ω_tilde_left_Z_ext_zero (a : A) (g h : G) (d : A) :
    ω_tilde gr α cA P (ι gr a) (Z g) (h, d) = 0 := by
  have hbase := ω_tilde_left_Z_zero gr α cA P a g h
  unfold ω_tilde cob2E at hbase ⊢
  rw [J_under_on_Z, J_under_ι_left, J_under_ι_left, ι_mul_Z, Z_mul_Z, Z_mul_ι] at hbase
  rw [J_under_ι_left, J_under_ι_left, ι_mul_Z]
  have hprod : emul gr α (Z g) (h, d) = (gr.mul g h, d + α.α g h) := by
    simp only [emul, Z]; exact Prod.ext rfl (by grind)
  rw [hprod]
  have hJ0 : J_under gr α cA P (g, a) (Z h) =
      -P.ω (Z g) (ι gr a) (Z h) + P.c (Z h) (ι gr a) +
      P.ω (Z g) (Z h) (ι gr a) -
      P.ω (Z (gr.mul g h)) (ι gr (α.α g h)) (ι gr a) -
      cA.val (α.α g h) a := by
    unfold J_under; dsimp only [Z]
    rw [show a + 0 = a by grind, ι_zero, P.ω_norm_3, P.ω_norm_3]; grind
  have hJd : J_under gr α cA P (Z g) (h, d) =
      P.ω (Z g) (Z h) (ι gr d) - P.ω (Z (gr.mul g h)) (ι gr (α.α g h)) (ι gr d) -
      cA.val (α.α g h) d := by
    unfold J_under; dsimp only [Z]
    rw [show 0 + d = d by grind, ι_zero, P.ω_norm_2, P.ω_norm_1, P.c_norm_2, P.ω_norm_2]; grind
  have hJad : J_under gr α cA P (g, a) (h, d) =
      -P.ω (Z g) (ι gr a) (h, d) + P.ω (ι gr a) (Z h) (ι gr d) + P.c (Z h) (ι gr a) -
      P.ω (Z h) (ι gr a) (ι gr d) + P.ω (Z g) (Z h) (ι gr (a + d)) -
      P.ω (Z (gr.mul g h)) (ι gr (α.α g h)) (ι gr (a + d)) -
      cA.val (α.α g h) (a + d) := rfl
  rw [hJ0] at hbase
  rw [hJd, hJad]
  have hcA_add := cA.add_right (α.α g h) a d
  -- The 6 Pentagons canceling the difference between d and 0:
  have p1 := P.pentagon (ι gr a) (Z g) (Z h) (ι gr d)
  rw [ι_mul_Z, Z_mul_Z, Z_mul_ι, Z_mul_ι] at p1
  have p2 := P.pentagon (Z g) (ι gr a) (Z h) (ι gr d)
  rw [Z_mul_ι, ι_mul_Z, Z_mul_ι] at p2
  have p3 := P.pentagon (Z g) (Z h) (ι gr a) (ι gr d)
  rw [Z_mul_Z, Z_mul_ι, Z_mul_ι, ι_mul_ι] at p3
  have p4 := P.pentagon (ι gr a) (Z (gr.mul g h)) (ι gr (α.α g h)) (ι gr d)
  rw [ι_mul_Z, Z_mul_ι, ι_mul_ι] at p4
  have p5 := P.pentagon (Z (gr.mul g h)) (ι gr a) (ι gr (α.α g h)) (ι gr d)
  rw [Z_mul_ι, ι_mul_ι, ι_mul_ι, P.ω_triv_A] at p5
  have p6 := P.pentagon (Z (gr.mul g h)) (ι gr (α.α g h)) (ι gr a) (ι gr d)
  rw [Z_mul_ι, ι_mul_ι, ι_mul_ι, P.ω_triv_A] at p6
  have hcomm1 : d + α.α g h = α.α g h + d := by grind
  have hcomm2 : a + α.α g h = α.α g h + a := by grind
  rw [hcomm1]
  rw [hcomm2] at p5
  dsimp only at hbase ⊢
  grind

/-- Step 3c (Identity iii everywhere): `ω̃(ι a, x, y) = 0` for all `a ∈ A`, `x, y ∈ E`. -/
theorem ω_tilde_left_zero (a : A) (x y : Ext G A) :
    ω_tilde gr α cA P (ι gr a) x y = 0 := by
  rcases x with ⟨g, b⟩; rcases y with ⟨h, d⟩
  have p := ω_tilde_pentagon gr α cA P (ι gr a) (Z g) (ι gr b) (h, d)
  rw [ι_mul_Z, Z_mul_ι, ι_emul] at p
  have h1 := ω_tilde_middle_zero gr α cA P (Z g) b (h, d)
  have h2 := ω_tilde_middle_zero gr α cA P (g, a) b (h, d)
  have h3 := ω_tilde_outer_A_zero gr α cA P a b (Z g)
  have h4 := ω_tilde_left_Z_ext_zero gr α cA P a g h (b + d)
  grind

/-- Step 4 (Identity i): `ω̃(x, y, ι d) = cA(α(x.1, y.1), d)` for all `x, y ∈ E`, `d ∈ A`. -/
theorem ω_tilde_right_eq (x y : Ext G A) (d : A) :
    ω_tilde gr α cA P x y (ι gr d) = cA.val (α.α x.1 y.1) d := by
  have h5 := P.ax5_septagon x y (ι gr d)
  have hι1 : (ι gr d).1 = gr.one := rfl
  rw [hι1, eact_one, eact_one, P.μ_norm_g] at h5
  have rb1 := rel_braid_match gr α cA P x d
  have rb2 := rel_braid_match gr α cA P y d
  have rb3 := rel_braid_match gr α cA P (emul gr α x y) d
  have hL := ω_tilde_left_zero gr α cA P d x y
  have hM := ω_tilde_middle_zero gr α cA P x d y
  unfold ω_tilde cob2E at hL hM ⊢
  have hc1 : emul gr α (ι gr d) x = emul gr α x (ι gr d) := (ι_central gr α x d).symm
  have hc2 : emul gr α (ι gr d) y = emul gr α y (ι gr d) := (ι_central gr α y d).symm
  have ha1 : emul gr α x (emul gr α y (ι gr d)) = emul gr α (emul gr α x y) (ι gr d) :=
    (emul_assoc gr α x y (ι gr d)).symm
  have ha2 : emul gr α (emul gr α x (ι gr d)) y = emul gr α (emul gr α x y) (ι gr d) := by
    rw [emul_assoc, hc2, ← emul_assoc]
  rw [hc1] at hL
  rw [hc2] at hM
  have hcxy : cA.val (emul gr α x y).2 d = cA.val x.2 d + cA.val y.2 d + cA.val (α.α x.1 y.1) d := by
    change cA.val (x.2 + y.2 + α.α x.1 y.1) d = _
    rw [cA.add_left, cA.add_left]
  grind

/-- Step 5 (Associator Collapse): `ω̃((g₁, a₁), (g₂, a₂), (g₃, a₃)) = cA(α(g₁, g₂), a₃) + ν_under(g₁, g₂, g₃)`. -/
theorem ω_tilde_collapse (x y z : Ext G A) :
    ω_tilde gr α cA P x y z = cA.val (α.α x.1 y.1) z.2 + ν_under gr α cA P x.1 y.1 z.1 := by
  rcases x with ⟨g₁, a₁⟩; rcases y with ⟨g₂, a₂⟩; rcases z with ⟨g₃, a₃⟩
  have hα := α.cocycle g₁ g₂ g₃
  have step3 : ∀ b : A, ω_tilde gr α cA P (Z g₁) (Z g₂) (g₃, b) =
      cA.val (α.α g₁ g₂) b + ν_under gr α cA P g₁ g₂ g₃ := by
    intro b
    have p3b := ω_tilde_pentagon gr α cA P (Z g₁) (Z g₂) (Z g₃) (ι gr b)
    rw [Z_mul_ι] at p3b
    have r1b : ω_tilde gr α cA P (Z g₂) (Z g₃) (ι gr b) = cA.val (α.α g₂ g₃) b :=
      ω_tilde_right_eq gr α cA P (Z g₂) (Z g₃) b
    have r2b : ω_tilde gr α cA P (emul gr α (Z g₁) (Z g₂)) (Z g₃) (ι gr b) =
        cA.val (α.α (gr.mul g₁ g₂) g₃) b :=
      ω_tilde_right_eq gr α cA P (emul gr α (Z g₁) (Z g₂)) (Z g₃) b
    have r3b : ω_tilde gr α cA P (Z g₁) (emul gr α (Z g₂) (Z g₃)) (ι gr b) =
        cA.val (α.α g₁ (gr.mul g₂ g₃)) b :=
      ω_tilde_right_eq gr α cA P (Z g₁) (emul gr α (Z g₂) (Z g₃)) b
    have hcAb : cA.val (α.α g₂ g₃) b - cA.val (α.α (gr.mul g₁ g₂) g₃) b +
        cA.val (α.α g₁ (gr.mul g₂ g₃)) b = cA.val (α.α g₁ g₂) b := by
      have hL := cA.add_left (α.α g₂ g₃) (α.α g₁ (gr.mul g₂ g₃)) b
      have hR := cA.add_left (α.α g₁ g₂) (α.α (gr.mul g₁ g₂) g₃) b
      rw [hα] at hL
      grind
    unfold ν_under
    grind
  have step2 : ∀ b : A, ω_tilde gr α cA P (Z g₁) (g₂, b) (g₃, a₃) =
      cA.val (α.α g₁ g₂) a₃ + ν_under gr α cA P g₁ g₂ g₃ := by
    intro b
    have p2 := ω_tilde_pentagon gr α cA P (Z g₁) (Z g₂) (ι gr b) (g₃, a₃)
    rw [Z_mul_ι, ι_emul] at p2
    have hm1 := ω_tilde_middle_zero gr α cA P (Z g₂) b (g₃, a₃)
    have hm2 := ω_tilde_middle_zero gr α cA P (emul gr α (Z g₁) (Z g₂)) b (g₃, a₃)
    have hr : ω_tilde gr α cA P (Z g₁) (Z g₂) (ι gr b) = cA.val (α.α g₁ g₂) b :=
      ω_tilde_right_eq gr α cA P (Z g₁) (Z g₂) b
    have hs := step3 (b + a₃)
    have hadd := cA.add_right (α.α g₁ g₂) b a₃
    grind
  have p1 := ω_tilde_pentagon gr α cA P (Z g₁) (ι gr a₁) (g₂, a₂) (g₃, a₃)
  rw [Z_mul_ι, ι_emul] at p1
  have hl1 := ω_tilde_left_zero gr α cA P a₁ (g₂, a₂) (g₃, a₃)
  have hm1 := ω_tilde_middle_zero gr α cA P (Z g₁) a₁ (emul gr α (g₂, a₂) (g₃, a₃))
  have hm2 := ω_tilde_middle_zero gr α cA P (Z g₁) a₁ (g₂, a₂)
  have hs2 := step2 (a₁ + a₂)
  grind

/-- Step 6: `(α, ν_under P)` is a valid `G`-crossed braided zesting datum! -/
def ν_under_datum : GCrossedZestingDatum gr α cA where
  ν := ν_under gr α cA P
  norm_1 h k := by
    unfold ν_under ω_tilde cob2E
    rw [Z_one, P.ω_norm_1, J_under_norm_1, eone_mul, J_under_norm_1]
    grind
  norm_2 g k := by
    unfold ν_under ω_tilde cob2E
    rw [Z_one, P.ω_norm_2, J_under_norm_1, J_under_norm_2, mul_eone, eone_mul]
    grind
  norm_3 g h := by
    unfold ν_under ω_tilde cob2E
    rw [Z_one, P.ω_norm_3, J_under_norm_2, J_under_norm_2, mul_eone]
    grind
  zest_cond g₁ g₂ g₃ g₄ := by
    have p := ω_tilde_pentagon gr α cA P (Z g₁) (Z g₂) (Z g₃) (Z g₄)
    rw [ω_tilde_collapse, ω_tilde_collapse, ω_tilde_collapse, ω_tilde_collapse, ω_tilde_collapse] at p
    have h0a : (emul gr α (Z g₃) (Z g₄)).2 = α.α g₃ g₄ := by
      change (0 : A) + 0 + α.α g₃ g₄ = α.α g₃ g₄; grind
    have h1a : (emul gr α (Z g₁) (Z g₂)).1 = gr.mul g₁ g₂ := rfl
    have h2a : (emul gr α (Z g₂) (Z g₃)).1 = gr.mul g₂ g₃ := rfl
    have h3a : (emul gr α (Z g₃) (Z g₄)).1 = gr.mul g₃ g₄ := rfl
    rw [h0a, h1a, h2a, h3a] at p
    change cA.val (α.α g₂ g₃) 0 + ν_under gr α cA P g₂ g₃ g₄ -
      (cA.val (α.α (gr.mul g₁ g₂) g₃) 0 + ν_under gr α cA P (gr.mul g₁ g₂) g₃ g₄) +
      (cA.val (α.α g₁ (gr.mul g₂ g₃)) 0 + ν_under gr α cA P g₁ (gr.mul g₂ g₃) g₄) -
      (cA.val (α.α g₁ g₂) (α.α g₃ g₄) + ν_under gr α cA P g₁ g₂ (gr.mul g₃ g₄)) +
      (cA.val (α.α g₁ g₂) 0 + ν_under gr α cA P g₁ g₂ g₃) = 0 at p
    rw [cA.zero_right, cA.zero_right, cA.zero_right, cA.zero_right] at p
    unfold cob3G
    grind

/-- Step 7: Full `G`-braiding compatibility for `(Φ, J_under, η_under)`. -/
theorem eq_braid_under (x y : Ext G A) :
    P.c x y - zested_c cA x y =
    J_under gr α cA P y (eact gr α x y.1) - J_under gr α cA P x y - η_under gr α cA P y.1 x := by
  rcases y with ⟨h, b⟩
  unfold η_under zested_c
  have h6 := P.ax6_septagon x (Z h) (ι gr b)
  have hzh : (Z (A := A) h).1 = h := rfl
  have hιb : (ι gr b).1 = gr.one := rfl
  rw [hzh, hιb, gr.mul_one, P.γ_norm_2, Z_mul_ι] at h6
  have rb := rel_braid_match gr α cA P (eact gr α x h) b
  have h1 : emul gr α (ι gr b) (eact gr α x h) = emul gr α (eact gr α x h) (ι gr b) :=
    (ι_central gr α (eact gr α x h) b).symm
  have h4 : emul gr α (Z h) (eact gr α x h) = emul gr α x (Z h) := (emul_Z_eq_Z_eact gr α x h).symm
  have h5 : emul gr α (Z h) (emul gr α (eact gr α x h) (ι gr b)) = emul gr α x (h, b) := by
    rw [← emul_assoc, h4, emul_assoc, Z_mul_ι]
  have h3 : emul gr α (emul gr α (Z h) (eact gr α x h)) (ι gr b) = emul gr α x (h, b) := by
    rw [emul_assoc, h5]
  have h6x : (eact gr α x h).2 = x.2 + α.α x.1 h - α.α h (gr.conj x.1 h) := rfl
  have hcA_ex : cA.val (eact gr α x h).2 b =
      cA.val x.2 b + cA.val (α.α x.1 h) b - cA.val (α.α h (gr.conj x.1 h)) b := by
    rw [h6x, cA.sub_left, cA.add_left]
  have w1_final : P.ω (Z h) (ι gr b) (eact gr α x h) -
      (J_under gr α cA P (ι gr b) (eact gr α x h) -
       J_under gr α cA P (h, b) (eact gr α x h) +
       J_under gr α cA P (Z h) (emul gr α (eact gr α x h) (ι gr b)) -
       J_under gr α cA P (Z h) (ι gr b)) = 0 := by
    have hq := ω_tilde_collapse gr α cA P (Z h) (ι gr b) (eact gr α x h)
    unfold ω_tilde cob2E at hq
    rw [Z_mul_ι, h1] at hq
    have hn2 := (ν_under_datum gr α cA P).norm_2 h (eact gr α x h).1
    change _ = cA.val (α.α h gr.one) (eact gr α x h).2 + ν_under gr α cA P h gr.one (eact gr α x h).1 at hq
    rw [α.norm_right, cA.zero_left] at hq
    have hn2' : ν_under gr α cA P h gr.one (eact gr α x h).1 = 0 := hn2; rw [hn2'] at hq; grind
  have w2_final : P.ω x (Z h) (ι gr b) -
      (J_under gr α cA P (Z h) (ι gr b) -
       J_under gr α cA P (emul gr α x (Z h)) (ι gr b) +
       J_under gr α cA P x (h, b) -
       J_under gr α cA P x (Z h)) = cA.val (α.α x.1 h) b := by
    have hq := ω_tilde_collapse gr α cA P x (Z h) (ι gr b)
    unfold ω_tilde cob2E at hq
    rw [Z_mul_ι] at hq
    have hn3 := (ν_under_datum gr α cA P).norm_3 x.1 h
    change _ = cA.val (α.α x.1 h) b + ν_under gr α cA P x.1 h gr.one at hq
    have hn3' : ν_under gr α cA P x.1 h gr.one = 0 := hn3; rw [hn3'] at hq; grind
  have w3_final : P.ω (Z h) (eact gr α x h) (ι gr b) -
      (J_under gr α cA P (eact gr α x h) (ι gr b) -
       J_under gr α cA P (emul gr α x (Z h)) (ι gr b) +
       J_under gr α cA P (Z h) (emul gr α (eact gr α x h) (ι gr b)) -
       J_under gr α cA P (Z h) (eact gr α x h)) =
      cA.val (α.α h (gr.conj x.1 h)) b := by
    have hq := ω_tilde_collapse gr α cA P (Z h) (eact gr α x h) (ι gr b)
    unfold ω_tilde cob2E at hq
    rw [h4] at hq
    have hn3 := (ν_under_datum gr α cA P).norm_3 h (gr.conj x.1 h)
    change _ = cA.val (α.α h (gr.conj x.1 h)) b + ν_under gr α cA P h (gr.conj x.1 h) gr.one at hq
    have hn3' : ν_under gr α cA P h (gr.conj x.1 h) gr.one = 0 := hn3; rw [hn3'] at hq; grind
  dsimp only
  grind

/-- Step 8: Monoidality of `η_under` (`μ` compatibility) follows automatically from `ax5`. -/
theorem eq_mu_under (k : G) (x y : Ext G A) :
    P.μ k x y - zested_μ gr α cA (ν_under_datum gr α cA P) k x y =
    J_under gr α cA P (eact gr α x k) (eact gr α y k) - J_under gr α cA P x y +
    η_under gr α cA P k (emul gr α x y) - η_under gr α cA P k x - η_under gr α cA P k y := by
  have h5P := P.ax5_septagon x y (Z k)
  have h5D := zested_ax5 gr α cA (ν_under_datum gr α cA P) x y (Z k)
  have hzk : (Z (A := A) k).1 = k := rfl
  rw [hzk] at h5P h5D
  have w1 := ω_tilde_collapse gr α cA P (Z k) (eact gr α x k) (eact gr α y k)
  have w2 := ω_tilde_collapse gr α cA P x (Z k) (eact gr α y k)
  have w3 := ω_tilde_collapse gr α cA P x y (Z k)
  have b1 := eq_braid_under gr α cA P x (Z k)
  have b2 := eq_braid_under gr α cA P y (Z k)
  have b3 := eq_braid_under gr α cA P (emul gr α x y) (Z k)
  rw [hzk] at b1 b2 b3
  unfold ω_tilde cob2E at w1 w2 w3
  rw [← emul_Z_eq_Z_eact gr α x k, ← eact_mul gr α x y k] at w1
  rw [← emul_Z_eq_Z_eact gr α y k] at w2
  change _ = zested_ω gr α cA (ν_under_datum gr α cA P) (Z k) (eact gr α x k) (eact gr α y k) at w1
  change _ = zested_ω gr α cA (ν_under_datum gr α cA P) x (Z k) (eact gr α y k) at w2
  change _ = zested_ω gr α cA (ν_under_datum gr α cA P) x y (Z k) at w3
  grind

/-- Step 9: Compositor compatibility of `η_under` (`γ` compatibility) follows automatically from `ax6`. -/
theorem eq_gamma_under (g h : G) (x : Ext G A) :
    P.γ g h x - zested_γ gr α cA (ν_under_datum gr α cA P) g h x =
    η_under gr α cA P (gr.mul g h) x - η_under gr α cA P h (eact gr α x g) -
    η_under gr α cA P g x := by
  have h6P := P.ax6_septagon x (Z g) (Z h)
  have h6D := zested_ax6 gr α cA (ν_under_datum gr α cA P) x (Z g) (Z h)
  have hzg : (Z (A := A) g).1 = g := rfl
  have hzh : (Z (A := A) h).1 = h := rfl
  have hzgh : (emul gr α (Z g) (Z h)).1 = gr.mul g h := rfl
  rw [hzg, hzh] at h6P h6D
  have w1 := ω_tilde_collapse gr α cA P (Z g) (Z h) (eact gr α x (gr.mul g h))
  have w2 := ω_tilde_collapse gr α cA P x (Z g) (Z h)
  have w3 := ω_tilde_collapse gr α cA P (Z g) (eact gr α x g) (Z h)
  have b1 := eq_braid_under gr α cA P (eact gr α x g) (Z h)
  have b2 := eq_braid_under gr α cA P x (Z g)
  have b3 := eq_braid_under gr α cA P x (emul gr α (Z g) (Z h))
  rw [hzh, eact_eact] at b1
  rw [hzg] at b2
  rw [hzgh] at b3
  unfold ω_tilde cob2E at w1 w2 w3
  have h_act : emul gr α (Z g) (eact gr α x g) = emul gr α x (Z g) := (emul_Z_eq_Z_eact gr α x g).symm
  have h_act2 : emul gr α (eact gr α x g) (Z h) = emul gr α (Z h) (eact gr α x (gr.mul g h)) := by
    rw [emul_Z_eq_Z_eact, eact_eact]
  rw [h_act, h_act2] at w3
  change _ = zested_ω gr α cA (ν_under_datum gr α cA P) (Z g) (Z h) (eact gr α x (gr.mul g h)) at w1
  change _ = zested_ω gr α cA (ν_under_datum gr α cA P) x (Z g) (Z h) at w2
  change _ = zested_ω gr α cA (ν_under_datum gr α cA P) (Z g) (eact gr α x g) (Z h) at w3
  grind

/--
**MAIN POSITIVE THEOREM (`pointed_gcrossed_equiv_zesting`):**
For EVERY group `G`, EVERY abelian group `A`, EVERY abelian coefficient group `K`,
EVERY bicharacter `cA : A × A → K`, EVERY normalized 2-cocycle `α ∈ Z²(G, A)`, and
EVERY normalized skeletal pointed `G`-crossed braided category `P` on `G ×_α A` with `P_e = C(A, cA)`,
the exact functor `Φ(g, φ) = Z_g φ` equipped with `(J_under P, η_under P)` is a full
`G`-crossed braided equivalence `(Vec_G ⊠ C(A, cA))^{(α, ν_under P)} ≃ P` restricting strictly
to `id` on `P_e = C(A, cA)` (`J_under P (ι a) (ι b) = 0`).
-/
def pointed_gcrossed_equiv_zesting :
    GCrossedBraidedEquiv gr α cA (zestedCategory gr α cA (ν_under_datum gr α cA P)) P where
  J := J_under gr α cA P
  η := η_under gr α cA P
  J_norm_1 := J_under_norm_1 gr α cA P
  J_norm_2 := J_under_norm_2 gr α cA P
  η_norm_g x := by
    unfold η_under
    rw [Z_one, eact_one, J_under_norm_1, J_under_norm_2, P.c_norm_2]
    grind
  η_norm_x k := by
    unfold η_under
    rw [eact_eone, J_under_norm_1, J_under_norm_2, P.c_norm_1]
    grind
  eq_assoc x y z := by
    have h := ω_tilde_collapse gr α cA P x y z
    unfold ω_tilde at h
    change P.ω x y z - (cA.val (α.α x.1 y.1) z.2 + ν_under gr α cA P x.1 y.1 z.1) =
      cob2E gr α (J_under gr α cA P) x y z
    grind
  eq_braid := eq_braid_under gr α cA P
  eq_mu := eq_mu_under gr α cA P
  eq_gamma := eq_gamma_under gr α cA P

end MainPositiveTheorem

/-! ## 6. Exact Cohomological Uniqueness & Obstruction Class in `H³(G, K)` -/

section CohomologicalObstruction

/-- Two zesting data `z₁, z₂` are cohomologous in `H³(G, K)` if `z₂.ν - z₁.ν = δβ` on `G`. -/
def ZestingCohomologous (z₁ z₂ : GCrossedZestingDatum gr α cA) : Prop :=
  ∃ β : G → G → K, (∀ g, β gr.one g = 0) ∧ (∀ g, β g gr.one = 0) ∧
    ∀ g₁ g₂ g₃, z₂.ν g₁ g₂ g₃ - z₁.ν g₁ g₂ g₃ = cob2G gr β g₁ g₂ g₃

/-- Sufficiency: cohomologous zesting data yield `G`-crossed braided equivalent zestings via `Φ`. -/
def zesting_equiv_of_cohomologous (z₁ z₂ : GCrossedZestingDatum gr α cA)
    (β : G → G → K) (hβ1 : ∀ g, β gr.one g = 0) (hβ2 : ∀ g, β g gr.one = 0)
    (hδ : ∀ g₁ g₂ g₃, z₂.ν g₁ g₂ g₃ - z₁.ν g₁ g₂ g₃ = cob2G gr β g₁ g₂ g₃) :
    GCrossedBraidedEquiv gr α cA (zestedCategory gr α cA z₁) (zestedCategory gr α cA z₂) where
  J x y := β x.1 y.1
  η k x := β k (gr.conj x.1 k) - β x.1 k
  J_norm_1 y := hβ1 y.1
  J_norm_2 x := hβ2 x.1
  η_norm_g x := by rw [gr.conj_one, hβ1, hβ2]; grind
  η_norm_x k := by simp only [eone, gr.one_conj, hβ1, hβ2]; grind
  eq_assoc x y z := by
    simp only [zestedCategory, zested_ω, cob2E, emul]
    have h := hδ x.1 y.1 z.1
    unfold cob2G at h
    grind
  eq_braid x y := by
    simp only [zestedCategory, zested_c, eact]
    grind
  eq_mu k x y := by
    simp only [zestedCategory, zested_μ, zested_ω, Z, eact, emul]
    have h1 := hδ k (gr.conj x.1 k) (gr.conj y.1 k)
    have h2 := hδ x.1 k (gr.conj y.1 k)
    have h3 := hδ x.1 y.1 k
    unfold cob2G at h1 h2 h3
    rw [← gr.mul_conj x.1 y.1 k, ← gr.mul_eq_mul_conj x.1 k] at h1
    rw [← gr.mul_eq_mul_conj y.1 k] at h2
    grind
  eq_gamma g h x := by
    simp only [zestedCategory, zested_γ, zested_ω, Z, eact]
    have h1 := hδ g (gr.conj x.1 g) h
    have h2 := hδ g h (gr.conj x.1 (gr.mul g h))
    have h3 := hδ x.1 g h
    unfold cob2G at h1 h2 h3
    rw [← gr.mul_eq_mul_conj x.1 g, gr.mul_eq_mul_conj (gr.conj x.1 g) h, gr.conj_conj] at h1
    rw [gr.conj_conj]
    grind

/--
Necessity (`zesting_cohomologous_of_equiv`):
If `(Φ, J, η)` is ANY `G`-crossed braided equivalence between `zestedCategory z₁` and
`zestedCategory z₂` whose restriction `J|_{A×A}` is a coboundary `δh` on `A` (which holds
automatically when `J|_{A×A} = 0` or over any divisible group `K` such as `ℚ/ℤ` or `ℂ×`),
then `z₂.ν - z₁.ν = δγ` on `G` with the explicit 2-cochain
`γ(g, h) = J(Z_g, Z_h) - J(Z_{gh}, ι(α(g, h))) + h(α(g, h))`.
-/
theorem zesting_cohomologous_of_equiv (z₁ z₂ : GCrossedZestingDatum gr α cA)
    (eqv : GCrossedBraidedEquiv gr α cA (zestedCategory gr α cA z₁) (zestedCategory gr α cA z₂))
    (h : A → K) (h0 : h 0 = 0)
    (hJ_A : ∀ a b, eqv.J (ι gr a) (ι gr b) = h b - h (a + b) + h a) :
    ZestingCohomologous gr α cA z₁ z₂ := by
  let J := eqv.J
  have hcomm : ∀ x a, J (ι gr a) x = J x (ι gr a) := by
    intro x a
    have hb := eqv.eq_braid x (ι gr a)
    have hι1 : (ι gr a).1 = gr.one := rfl
    rw [hι1, eact_one, eqv.η_norm_g] at hb
    change zested_c cA x (ι gr a) - zested_c cA x (ι gr a) = J (ι gr a) x - J x (ι gr a) - 0 at hb
    grind
  have hδ_1 : ∀ a x y, cob2E gr α J (ι gr a) x y = 0 := by
    intro a x y
    have hq := eqv.eq_assoc (ι gr a) x y
    change zested_ω gr α cA z₂ (ι gr a) x y - zested_ω gr α cA z₁ (ι gr a) x y = cob2E gr α J (ι gr a) x y at hq
    simp only [zested_ω, ι, α.norm_left, cA.zero_left, z₁.norm_1, z₂.norm_1] at hq
    simp only [Lean.Grind.AddCommMonoid.zero_add, Lean.Grind.AddCommGroup.sub_self] at hq; exact hq.symm
  have hδ_3 : ∀ x y a, cob2E gr α J x y (ι gr a) = 0 := by
    intro x y a
    have hq := eqv.eq_assoc x y (ι gr a)
    change zested_ω gr α cA z₂ x y (ι gr a) - zested_ω gr α cA z₁ x y (ι gr a) = cob2E gr α J x y (ι gr a) at hq
    simp only [zested_ω, ι, z₁.norm_3, z₂.norm_3] at hq
    simp only [Lean.Grind.AddCommMonoid.add_zero, Lean.Grind.AddCommGroup.sub_self] at hq; exact hq.symm
  refine ⟨fun g h_ => J (Z g) (Z h_) - J (Z (gr.mul g h_)) (ι gr (α.α g h_)) + h (α.α g h_),
    ?_, ?_, ?_⟩
  · intro g
    dsimp only
    rw [Z_one, gr.one_mul, α.norm_left, ι_zero, h0]
    have h1 := eqv.J_norm_1 (Z g)
    have h2 := eqv.J_norm_2 (Z g)
    grind
  · intro g
    dsimp only
    rw [Z_one, gr.mul_one, α.norm_right, ι_zero, h0]
    have h2 := eqv.J_norm_2 (Z g)
    grind
  · intro g₁ g₂ g₃
    have hq := eqv.eq_assoc (Z g₁) (Z g₂) (Z g₃)
    change (cA.val (α.α g₁ g₂) 0 + z₂.ν g₁ g₂ g₃) - (cA.val (α.α g₁ g₂) 0 + z₁.ν g₁ g₂ g₃) =
      cob2E gr α J (Z g₁) (Z g₂) (Z g₃) at hq
    unfold cob2E at hq
    rw [Z_mul_Z, Z_mul_Z] at hq
    have d1 := hδ_1 (α.α g₁ g₂) (Z (gr.mul g₁ g₂)) (Z g₃)
    unfold cob2E at d1
    rw [← ι_central, Z_mul_Z] at d1
    have d2 := hδ_3 (Z g₁) (Z (gr.mul g₂ g₃)) (α.α g₂ g₃)
    unfold cob2E at d2
    rw [Z_mul_Z] at d2
    have d3 := hδ_1 (α.α g₁ g₂) (ι gr (α.α (gr.mul g₁ g₂) g₃)) (Z (gr.mul (gr.mul g₁ g₂) g₃))
    unfold cob2E at d3
    rw [ι_mul_ι, ι_mul_Z, ← Z_mul_ι gr α] at d3
    have hJ3 := hJ_A (α.α g₁ g₂) (α.α (gr.mul g₁ g₂) g₃)
    have d4 := hδ_3 (Z (gr.mul g₁ (gr.mul g₂ g₃))) (ι gr (α.α g₁ (gr.mul g₂ g₃))) (α.α g₂ g₃)
    unfold cob2E at d4
    rw [ι_mul_ι] at d4
    have hJ4 := hJ_A (α.α g₁ (gr.mul g₂ g₃)) (α.α g₂ g₃)
    have hassoc : gr.mul g₁ (gr.mul g₂ g₃) = gr.mul (gr.mul g₁ g₂) g₃ := (gr.mul_assoc g₁ g₂ g₃).symm
    have hα : α.α g₁ (gr.mul g₂ g₃) + α.α g₂ g₃ = α.α g₁ g₂ + α.α (gr.mul g₁ g₂) g₃ := by
      have hc := α.cocycle g₁ g₂ g₃; grind
    rw [hassoc, hα] at d4
    rw [hα] at hJ4
    rw [hassoc] at d2
    have hc_a := hcomm (Z (gr.mul g₁ g₂)) (α.α g₁ g₂)
    have hc_b := hcomm (Z (gr.mul (gr.mul g₁ g₂) g₃)) (α.α (gr.mul g₁ g₂) g₃)
    have hc_ab := hcomm (Z (gr.mul (gr.mul g₁ g₂) g₃)) (α.α g₁ g₂ + α.α (gr.mul g₁ g₂) g₃)
    unfold cob2G
    dsimp only
    rw [hassoc]
    grind

end CohomologicalObstruction

end CategoricalStructures

/-! ## 7. Exact `ℚ/ℤ` Coefficient Group (`QModZ`) -/

/-- Exact rational phases modulo integers: `ℚ/ℤ = Rat / ~`. -/
def qModRel (p q : Rat) : Prop := ∃ z : Int, p - q = z

theorem qModRel_equiv : Equivalence qModRel where
  refl p := ⟨0, by grind⟩
  symm := by rintro p q ⟨z, hz⟩; exact ⟨-z, by push_cast; grind⟩
  trans := by
    rintro p q r ⟨z₁, h₁⟩ ⟨z₂, h₂⟩
    exact ⟨z₁ + z₂, by push_cast; grind⟩

instance qModSetoid : Setoid Rat := ⟨qModRel, qModRel_equiv⟩

/-- The abelian group `ℚ/ℤ`. -/
def QModZ : Type := Quotient qModSetoid

namespace QModZ

def mk (q : Rat) : QModZ := Quotient.mk qModSetoid q

theorem eq_iff (p q : Rat) : mk p = mk q ↔ ∃ z : Int, p - q = z :=
  ⟨fun h => Quotient.exact h, fun h => Quotient.sound h⟩

def zero : QModZ := mk 0

def add : QModZ → QModZ → QModZ :=
  Quotient.lift₂ (fun p q => mk (p + q)) (by
    intro p₁ q₁ p₂ q₂ ⟨z₁, h₁⟩ ⟨z₂, h₂⟩
    exact Quotient.sound ⟨z₁ + z₂, by push_cast; grind⟩)

def neg : QModZ → QModZ :=
  Quotient.lift (fun p => mk (-p)) (by
    intro p q ⟨z, hz⟩
    exact Quotient.sound ⟨-z, by push_cast; grind⟩)

def sub (x y : QModZ) : QModZ := add x (neg y)

def zsmul (n : Int) : QModZ → QModZ :=
  Quotient.lift (fun p => mk ((n : Rat) * p)) (by
    intro p q ⟨z, hz⟩
    refine Quotient.sound ⟨n * z, ?_⟩
    push_cast
    have : (n : Rat) * p - (n : Rat) * q = (n : Rat) * (p - q) := by grind
    rw [this, hz])

def nsmul (n : Nat) (x : QModZ) : QModZ := zsmul (n : Int) x

instance instZero : Zero QModZ := ⟨zero⟩
instance instAdd : Add QModZ := ⟨add⟩
instance instNeg : Neg QModZ := ⟨neg⟩
instance instSub : Sub QModZ := ⟨sub⟩
instance instNSMul : SMul Nat QModZ := ⟨nsmul⟩
instance instZSMul : SMul Int QModZ := ⟨zsmul⟩

theorem mk_zero : mk 0 = 0 := rfl
theorem mk_add (p q : Rat) : mk p + mk q = mk (p + q) := rfl
theorem mk_neg (p : Rat) : -mk p = mk (-p) := rfl
theorem mk_sub (p q : Rat) : mk p - mk q = mk (p - q) := by
  change mk (p + (-q)) = mk (p - q)
  exact congrArg mk (by grind)

instance instAddCommMonoid : Lean.Grind.AddCommMonoid QModZ where
  zero := zero
  add := add
  add_zero := Quotient.ind fun p => congrArg mk (by grind)
  add_comm := Quotient.ind₂ fun p q => congrArg mk (by grind)
  add_assoc := Quotient.ind fun p => Quotient.ind₂ (fun q r => congrArg mk (by grind))

instance instAddCommGroup : Lean.Grind.AddCommGroup QModZ where
  toAddCommMonoid := instAddCommMonoid
  neg := neg
  sub := sub
  neg_add_cancel := Quotient.ind fun p => congrArg mk (by grind)
  sub_eq_add_neg _ _ := rfl

instance instIntModule : Lean.Grind.IntModule QModZ where
  toAddCommGroup := instAddCommGroup
  nsmul := instNSMul
  zsmul := instZSMul
  zero_zsmul := Quotient.ind fun p => congrArg mk (by
    change ((0 : Int) : Rat) * p = 0; push_cast; grind)
  one_zsmul := Quotient.ind fun p => congrArg mk (by
    change ((1 : Int) : Rat) * p = p; push_cast; grind)
  add_zsmul n m := Quotient.ind fun p => congrArg mk (by
    change ((n + m : Int) : Rat) * p = (n : Rat) * p + (m : Rat) * p
    push_cast; grind)
  zsmul_natCast_eq_nsmul _ _ := rfl

def half : QModZ := mk (1 / 2)

theorem half_ne_zero : half ≠ (0 : QModZ) := by
  intro h
  obtain ⟨z, hz⟩ := (eq_iff (1 / 2) 0).mp h
  have h2 : (2 : Rat) * ((1 / 2 : Rat) - 0) = (2 : Rat) * (z : Rat) := congrArg (2 * ·) hz
  have h1 : (1 : Rat) = ((2 * z : Int) : Rat) := by push_cast; grind
  have hi : (1 : Int) = 2 * z := Rat.intCast_inj.mp h1
  omega

theorem half_add_half : half + half = 0 :=
  (eq_iff (1 / 2 + 1 / 2) 0).mpr ⟨1, by grind⟩

end QModZ

/-! ## 8. Concrete Minimal Counterexamples & Gauge-Invariant Obstructions -/

section ConcreteCounterexamples

theorem fin2_forall (P : Fin 2 → Prop) (h0 : P 0) (h1 : P 1) : ∀ x : Fin 2, P x
  | ⟨0, _⟩ => h0
  | ⟨1, _⟩ => h1

/-- `ℤ/2` as `Fin 2`. -/
def Z2Grp : Grp (Fin 2) where
  one := 0
  mul a b := a + b
  inv a := a
  mul_assoc := by decide
  one_mul := by decide
  mul_one := by decide
  inv_mul := by decide
  mul_inv := by decide

def fin2Zsmul (n : Int) (a : Fin 2) : Fin 2 :=
  if n % 2 = 0 then 0 else a

def fin2Nsmul (n : Nat) (a : Fin 2) : Fin 2 :=
  if n % 2 = 0 then 0 else a

instance instFin2NSMul : SMul Nat (Fin 2) := ⟨fin2Nsmul⟩
instance instFin2ZSMul : SMul Int (Fin 2) := ⟨fin2Zsmul⟩

instance instFin2AddCommMonoid : Lean.Grind.AddCommMonoid (Fin 2) where
  add_zero := by decide
  add_comm := by decide
  add_assoc := by decide

instance instFin2AddCommGroup : Lean.Grind.AddCommGroup (Fin 2) where
  toAddCommMonoid := instFin2AddCommMonoid
  neg_add_cancel := by decide
  sub_eq_add_neg := by decide

instance instFin2IntModule : Lean.Grind.IntModule (Fin 2) where
  toAddCommGroup := instFin2AddCommGroup
  nsmul := instFin2NSMul
  zsmul := instFin2ZSMul
  zero_zsmul := fin2_forall _ rfl rfl
  one_zsmul := fin2_forall _ rfl rfl
  add_zsmul n m := fin2_forall _ (by change fin2Zsmul (n + m) 0 = fin2Zsmul n 0 + fin2Zsmul m 0; simp [fin2Zsmul]) (by
    change fin2Zsmul (n + m) 1 = fin2Zsmul n 1 + fin2Zsmul m 1
    unfold fin2Zsmul
    have hmod : (n + m) % 2 = (n % 2 + m % 2) % 2 := Int.add_emod n m 2
    have hn : n % 2 = 0 ∨ n % 2 = 1 := by omega
    have hm : m % 2 = 0 ∨ m % 2 = 1 := by omega
    rcases hn with h1 | h1 <;> rcases hm with h2 | h2 <;> simp [hmod, h1, h2])
  zsmul_natCast_eq_nsmul n := fin2_forall _
    (by change fin2Zsmul (n : Int) 0 = fin2Nsmul n 0; simp [fin2Zsmul, fin2Nsmul])
    (by
      change fin2Zsmul (n : Int) 1 = fin2Nsmul n 1
      unfold fin2Zsmul fin2Nsmul
      have h : ((n : Int) % 2 = 0) ↔ (n % 2 = 0) := by omega
      by_cases hn : n % 2 = 0
      · simp [hn, h.mpr hn]
      · simp [hn, mt h.mp hn])

/-- Tannakian `Rep(ℤ/2)` bicharacter (`cA = 0`). -/
def repZ2Bichar : Bicharacter (Fin 2) QModZ where
  val _ _ := 0
  add_left _ _ _ := by grind
  add_right _ _ _ := by grind

/-- Trivial 2-cocycle `α₀ = 0` on `ℤ/2` (`E = ℤ/2 × ℤ/2`). -/
def alphaSplit : NormCocycle2 Z2Grp (A := Fin 2) where
  α _ _ := 0
  norm_left _ := rfl
  norm_right _ := rfl
  cocycle _ _ _ := rfl

/-- Non-trivial 2-cocycle `α₁(1, 1) = 1` on `ℤ/2` (`E = ℤ/4`). -/
def alphaZ4 : NormCocycle2 Z2Grp (A := Fin 2) where
  α g h := if g = 1 ∧ h = 1 then 1 else 0
  norm_left := by decide
  norm_right := by decide
  cocycle := by decide

/-- Helper: exact `QModZ` evaluator for `Bool → QModZ` (`true ↦ 1/2, false ↦ 0`). -/
def bitHalf (b : Bool) : QModZ := if b then QModZ.half else 0

theorem bitHalf_add (a b : Bool) : bitHalf a + bitHalf b = bitHalf (xor a b) := by
  cases a <;> cases b <;> simp [bitHalf, QModZ.half_add_half] <;> grind

theorem bitHalf_sub (a b : Bool) : bitHalf a - bitHalf b = bitHalf (xor a b) := by
  cases a <;> cases b <;> simp [bitHalf]
  · grind
  · have h := QModZ.half_add_half; grind
  · grind
  · grind

theorem bitHalf_neg (a : Bool) : -bitHalf a = bitHalf a := by
  cases a <;> simp [bitHalf]
  · grind
  · have h := QModZ.half_add_half; grind

/-! ### 8.1 Minimal Strict-`J = 0` Obstruction: `Z(Vec_{ℤ/2})` on `E = ℤ/2 × ℤ/2` -/

/-- `P = Z(Vec_{ℤ/2})` as a `ℤ/2`-crossed braided category on `ℤ/2 × ℤ/2` (`ω = 0`, `c((a,b),(a',b')) = (a·b')/2`). -/
def drinfeldCenterZ2 : PointedGCrossed Z2Grp alphaSplit repZ2Bichar where
  ω _ _ _ := 0
  c x y := bitHalf (decide (x.1 = 1 ∧ y.2 = 1))
  μ _ _ _ := 0
  γ _ _ _ := 0
  ω_norm_1 _ _ := rfl
  ω_norm_2 _ _ := rfl
  ω_norm_3 _ _ := rfl
  ω_triv_A _ _ _ := rfl
  c_norm_1 _ := rfl
  c_norm_2 x := by
    rcases x with ⟨x1, x2⟩
    have h : ∀ a : Fin 2, decide (a = 1 ∧ (0 : Fin 2) = 1) = false := by decide
    change bitHalf (decide (x1 = 1 ∧ (0 : Fin 2) = 1)) = 0
    rw [h x1]; rfl
  c_on_A _ _ := rfl
  μ_norm_g _ _ := rfl
  μ_norm_1 _ _ := rfl
  μ_norm_2 _ _ := rfl
  γ_norm_1 _ _ := rfl
  γ_norm_2 _ _ := rfl
  γ_norm_x _ _ := rfl
  pentagon _ _ _ _ := by grind
  ax1_monoidal_Tg _ _ _ _ := by grind
  ax2_assoc_gamma _ _ _ _ := by grind
  ax3_monoidal_gamma _ _ _ _ := by grind
  ax4_equiv_c g x y := by
    rcases x with ⟨x1, x2⟩; rcases y with ⟨y1, y2⟩
    have hb : ∀ g x1 x2 y1 y2 : Fin 2,
        decide (x1 = 1 ∧ y2 = 1) =
        decide ((eact Z2Grp alphaSplit (x1, x2) g).1 = 1 ∧ (eact Z2Grp alphaSplit (y1, y2) g).2 = 1) := by
      decide
    rw [← hb g x1 x2 y1 y2]
    grind
  ax5_septagon x y z := by
    rcases x with ⟨x1, x2⟩; rcases y with ⟨y1, y2⟩; rcases z with ⟨z1, z2⟩
    have hb : ∀ x1 x2 y1 y2 z1 z2 : Fin 2,
        xor (decide (x1 = 1 ∧ z2 = 1)) (decide (y1 = 1 ∧ z2 = 1)) =
        decide ((emul Z2Grp alphaSplit (x1, x2) (y1, y2)).1 = 1 ∧ z2 = 1) := by
      decide
    have hsum : bitHalf (decide (x1 = 1 ∧ z2 = 1)) + bitHalf (decide (y1 = 1 ∧ z2 = 1)) =
        bitHalf (decide ((emul Z2Grp alphaSplit (x1, x2) (y1, y2)).1 = 1 ∧ z2 = 1)) := by
      rw [bitHalf_add, hb x1 x2 y1 y2 z1 z2]
    grind
  ax6_septagon x y z := by
    rcases x with ⟨x1, x2⟩; rcases y with ⟨y1, y2⟩; rcases z with ⟨z1, z2⟩
    have hb : ∀ x1 x2 y1 y2 z1 z2 : Fin 2,
        xor (decide ((eact Z2Grp alphaSplit (x1, x2) y1).1 = 1 ∧ z2 = 1)) (decide (x1 = 1 ∧ y2 = 1)) =
        decide (x1 = 1 ∧ (emul Z2Grp alphaSplit (y1, y2) (z1, z2)).2 = 1) := by
      decide
    have hsum : bitHalf (decide ((eact Z2Grp alphaSplit (x1, x2) y1).1 = 1 ∧ z2 = 1)) +
        bitHalf (decide (x1 = 1 ∧ y2 = 1)) =
        bitHalf (decide (x1 = 1 ∧ (emul Z2Grp alphaSplit (y1, y2) (z1, z2)).2 = 1)) := by
      rw [bitHalf_add, hb x1 x2 y1 y2 z1 z2]
    grind

def trivialZesting (α : NormCocycle2 Z2Grp (A := Fin 2)) :
    GCrossedZestingDatum Z2Grp α repZ2Bichar where
  ν _ _ _ := 0
  norm_1 _ _ := rfl
  norm_2 _ _ := rfl
  norm_3 _ _ := rfl
  zest_cond _ _ _ _ := by unfold cob3G repZ2Bichar; grind

/-- **Obstruction 1 (`z2x2_strict_J_impossible`):**
Even on `E = ℤ/2 × ℤ/2` (`α = 0, ν = 0`), NO strict monoidal structure (`J = 0`) on `Φ`
extends to a `ℤ/2`-crossed braided equivalence `Vec_{ℤ/2} ⊠ Rep(ℤ/2) ≃ Z(Vec_{ℤ/2})`,
whereas `pointed_gcrossed_equiv_zesting` succeeds with `J_under((a,b),(a',b')) = (a'·b)/2`. -/
theorem z2x2_strict_J_impossible :
    (¬ ∃ eqv : GCrossedBraidedEquiv Z2Grp alphaSplit repZ2Bichar
        (zestedCategory Z2Grp alphaSplit repZ2Bichar (trivialZesting alphaSplit))
        drinfeldCenterZ2,
      ∀ x y, eqv.J x y = 0) ∧
    (∃ _ : GCrossedBraidedEquiv Z2Grp alphaSplit repZ2Bichar
        (zestedCategory Z2Grp alphaSplit repZ2Bichar (ν_under_datum Z2Grp alphaSplit repZ2Bichar drinfeldCenterZ2))
        drinfeldCenterZ2,
      True) := by
  refine ⟨?_, ⟨pointed_gcrossed_equiv_zesting Z2Grp alphaSplit repZ2Bichar drinfeldCenterZ2, trivial⟩⟩
  rintro ⟨eqv, hJ0⟩
  have hb := eqv.eq_braid (1, 0) (0, 1)
  have hη0 := eqv.η_norm_g (1, 0)
  have hj1 := hJ0 (0, 1) (eact Z2Grp alphaSplit (1, 0) 0)
  have hj2 := hJ0 (1, 0) (0, 1)
  have hcb : drinfeldCenterZ2.c (1, 0) (0, 1) = QModZ.half := by
    unfold drinfeldCenterZ2 bitHalf; simp
  have hcc : (zestedCategory Z2Grp alphaSplit repZ2Bichar (trivialZesting alphaSplit)).c (1, 0) (0, 1) = 0 := rfl
  rw [hcb, hcc, hj1, hj2] at hb
  change QModZ.half - 0 = 0 - 0 - eqv.η Z2Grp.one (1, 0) at hb
  rw [hη0] at hb
  exact QModZ.half_ne_zero (by grind)

/-! ### 8.2 Minimal Zesting-Class & Over-Crossing Obstruction on `E = ℤ/4` -/

/-- Non-trivial 3-cocycle `ν₁(1, 1, 1) = 1/2` on `ℤ/2`. -/
def nonTrivialZestingZ4 : GCrossedZestingDatum Z2Grp alphaZ4 repZ2Bichar where
  ν g h k := bitHalf (decide (g = 1 ∧ h = 1 ∧ k = 1))
  norm_1 _ _ := rfl
  norm_2 g k := by
    have h : ∀ g k : Fin 2, decide (g = 1 ∧ (0 : Fin 2) = 1 ∧ k = 1) = false := by decide
    change bitHalf (decide (g = 1 ∧ (0 : Fin 2) = 1 ∧ k = 1)) = 0
    rw [h g k]; rfl
  norm_3 g h := by
    have hh : ∀ g h : Fin 2, decide (g = 1 ∧ h = 1 ∧ (0 : Fin 2) = 1) = false := by decide
    change bitHalf (decide (g = 1 ∧ h = 1 ∧ (0 : Fin 2) = 1)) = 0
    rw [hh g h]; rfl
  zest_cond g₁ g₂ g₃ g₄ := by
    unfold cob3G repZ2Bichar
    simp only [bitHalf_sub, bitHalf_add]
    have hb : ∀ a b c d : Fin 2,
        xor (xor (xor (xor (decide (b = 1 ∧ c = 1 ∧ d = 1))
          (decide (Z2Grp.mul a b = 1 ∧ c = 1 ∧ d = 1)))
          (decide (a = 1 ∧ Z2Grp.mul b c = 1 ∧ d = 1)))
          (decide (a = 1 ∧ b = 1 ∧ Z2Grp.mul c d = 1)))
          (decide (a = 1 ∧ b = 1 ∧ c = 1)) = false := by
      decide
    rw [hb g₁ g₂ g₃ g₄]
    rfl

/-- `D₀ = (Vec_{ℤ/2} ⊠ Rep(ℤ/2))^{(α₁, 0)}` (trivial zesting on `E = ℤ/4`). -/
def D0_Z4 : PointedGCrossed Z2Grp alphaZ4 repZ2Bichar :=
  zestedCategory Z2Grp alphaZ4 repZ2Bichar (trivialZesting alphaZ4)

/-- `D₁ = (Vec_{ℤ/2} ⊠ Rep(ℤ/2))^{(α₁, ν₁)}` (non-trivial zesting on `E = ℤ/4`). -/
def D1_Z4 : PointedGCrossed Z2Grp alphaZ4 repZ2Bichar :=
  zestedCategory Z2Grp alphaZ4 repZ2Bichar nonTrivialZestingZ4

/--
Asymmetric pointed `ℤ/2`-crossed braided category `P_asym` on `E = ℤ/4` with `P_e = Rep(ℤ/2)`:
- `ω = 0` (strict associator!),
- `c((g, a), (h, b)) = 1/2` iff `g = 1 ∧ b = 1` (`c(Z₁, φ) = 1/2` while `c(φ, Z₁) = 0`!),
- `μ_k = 0`, `γ_{1, 1}(g, a) = 1/2` iff `g = 1`.
All 7 axioms are verified exhaustively over `ℤ/4` via `decide` on the exact Boolean phase!
-/
def P_asym_Z4 : PointedGCrossed Z2Grp alphaZ4 repZ2Bichar where
  ω _ _ _ := 0
  c x y := bitHalf (decide (x.1 = 1 ∧ y.2 = 1))
  μ _ _ _ := 0
  γ g h x := bitHalf (decide (g = 1 ∧ h = 1 ∧ x.1 = 1))
  ω_norm_1 _ _ := rfl
  ω_norm_2 _ _ := rfl
  ω_norm_3 _ _ := rfl
  ω_triv_A _ _ _ := rfl
  c_norm_1 _ := rfl
  c_norm_2 x := by
    rcases x with ⟨x1, x2⟩
    have h : ∀ a : Fin 2, decide (a = 1 ∧ (0 : Fin 2) = 1) = false := by decide
    change bitHalf (decide (x1 = 1 ∧ (0 : Fin 2) = 1)) = 0
    rw [h x1]; rfl
  c_on_A _ _ := rfl
  μ_norm_g _ _ := rfl
  μ_norm_1 _ _ := rfl
  μ_norm_2 _ _ := rfl
  γ_norm_1 _ _ := rfl
  γ_norm_2 g x := by
    rcases x with ⟨x1, x2⟩
    have h : ∀ g x1 : Fin 2, decide (g = 1 ∧ (0 : Fin 2) = 1 ∧ x1 = 1) = false := by decide
    change bitHalf (decide (g = 1 ∧ (0 : Fin 2) = 1 ∧ x1 = 1)) = 0
    rw [h g x1]; rfl
  γ_norm_x g h := by
    have hq : ∀ g h : Fin 2, decide (g = 1 ∧ h = 1 ∧ (0 : Fin 2) = 1) = false := by decide
    change bitHalf (decide (g = 1 ∧ h = 1 ∧ (0 : Fin 2) = 1)) = 0
    rw [hq g h]; rfl
  pentagon _ _ _ _ := by grind
  ax1_monoidal_Tg _ _ _ _ := by grind
  ax2_assoc_gamma k h g x := by
    rcases x with ⟨x1, x2⟩
    simp only [bitHalf_add, bitHalf_sub]
    have hb : ∀ k h g x1 x2 : Fin 2,
        xor (xor (xor (decide (k = 1 ∧ h = 1 ∧ x1 = 1))
          (decide (Z2Grp.mul k h = 1 ∧ g = 1 ∧ x1 = 1)))
          (decide (h = 1 ∧ g = 1 ∧ (eact Z2Grp alphaZ4 (x1, x2) k).1 = 1)))
          (decide (k = 1 ∧ Z2Grp.mul h g = 1 ∧ x1 = 1)) = false := by
      decide
    rw [hb k h g x1 x2]; rfl
  ax3_monoidal_gamma g h x y := by
    rcases x with ⟨x1, x2⟩; rcases y with ⟨y1, y2⟩
    have hb : ∀ g h x1 x2 y1 y2 : Fin 2,
        xor (decide (g = 1 ∧ h = 1 ∧ x1 = 1)) (decide (g = 1 ∧ h = 1 ∧ y1 = 1)) =
        decide (g = 1 ∧ h = 1 ∧ (emul Z2Grp alphaZ4 (x1, x2) (y1, y2)).1 = 1) := by
      decide
    have hsum : bitHalf (decide (g = 1 ∧ h = 1 ∧ x1 = 1)) +
        bitHalf (decide (g = 1 ∧ h = 1 ∧ y1 = 1)) =
        bitHalf (decide (g = 1 ∧ h = 1 ∧ (emul Z2Grp alphaZ4 (x1, x2) (y1, y2)).1 = 1)) := by
      rw [bitHalf_add, hb g h x1 x2 y1 y2]
    grind
  ax4_equiv_c g x y := by
    rcases x with ⟨x1, x2⟩; rcases y with ⟨y1, y2⟩
    have hb : ∀ g x1 x2 y1 y2 : Fin 2,
        xor (xor (xor (decide (y1 = 1 ∧ g = 1 ∧ x1 = 1))
          (decide (x1 = 1 ∧ y2 = 1)))
          (decide (g = 1 ∧ Z2Grp.conj y1 g = 1 ∧ x1 = 1)))
          (decide ((eact Z2Grp alphaZ4 (x1, x2) g).1 = 1 ∧ (eact Z2Grp alphaZ4 (y1, y2) g).2 = 1)) = false := by
      decide
    have h1 : -bitHalf (decide (y1 = 1 ∧ g = 1 ∧ x1 = 1)) = bitHalf (decide (y1 = 1 ∧ g = 1 ∧ x1 = 1)) :=
      bitHalf_neg _
    have h2 : bitHalf (decide (y1 = 1 ∧ g = 1 ∧ x1 = 1)) + bitHalf (decide (x1 = 1 ∧ y2 = 1)) +
        bitHalf (decide (g = 1 ∧ Z2Grp.conj y1 g = 1 ∧ x1 = 1)) -
        bitHalf (decide ((eact Z2Grp alphaZ4 (x1, x2) g).1 = 1 ∧ (eact Z2Grp alphaZ4 (y1, y2) g).2 = 1)) = 0 := by
      rw [bitHalf_add, bitHalf_add, bitHalf_sub, hb g x1 x2 y1 y2]; rfl
    change -bitHalf (decide (y1 = 1 ∧ g = 1 ∧ x1 = 1)) + 0 + bitHalf (decide (x1 = 1 ∧ y2 = 1)) +
      bitHalf (decide (g = 1 ∧ Z2Grp.conj y1 g = 1 ∧ x1 = 1)) -
      bitHalf (decide ((eact Z2Grp alphaZ4 (x1, x2) g).1 = 1 ∧ (eact Z2Grp alphaZ4 (y1, y2) g).2 = 1)) - 0 = 0
    rw [h1]
    simp only [Lean.Grind.AddCommMonoid.add_zero,
      Lean.Grind.AddCommGroup.sub_eq_add_neg, Lean.Grind.AddCommGroup.neg_zero]
    exact h2
  ax5_septagon x y z := by
    rcases x with ⟨x1, x2⟩; rcases y with ⟨y1, y2⟩; rcases z with ⟨z1, z2⟩
    have hb : ∀ x1 x2 y1 y2 z1 z2 : Fin 2,
        xor (decide (x1 = 1 ∧ z2 = 1)) (decide (y1 = 1 ∧ z2 = 1)) =
        decide ((emul Z2Grp alphaZ4 (x1, x2) (y1, y2)).1 = 1 ∧ z2 = 1) := by
      decide
    have hsum : bitHalf (decide (x1 = 1 ∧ z2 = 1)) + bitHalf (decide (y1 = 1 ∧ z2 = 1)) =
        bitHalf (decide ((emul Z2Grp alphaZ4 (x1, x2) (y1, y2)).1 = 1 ∧ z2 = 1)) := by
      rw [bitHalf_add, hb x1 x2 y1 y2 z1 z2]
    grind
  ax6_septagon x y z := by
    rcases x with ⟨x1, x2⟩; rcases y with ⟨y1, y2⟩; rcases z with ⟨z1, z2⟩
    have hb : ∀ x1 x2 y1 y2 z1 z2 : Fin 2,
        xor (xor (xor (decide (y1 = 1 ∧ z1 = 1 ∧ x1 = 1))
          (decide (x1 = 1 ∧ (emul Z2Grp alphaZ4 (y1, y2) (z1, z2)).2 = 1)))
          (decide ((eact Z2Grp alphaZ4 (x1, x2) y1).1 = 1 ∧ z2 = 1)))
          (decide (x1 = 1 ∧ y2 = 1)) = false := by
      decide
    have hsum : bitHalf (decide (y1 = 1 ∧ z1 = 1 ∧ x1 = 1)) +
        bitHalf (decide (x1 = 1 ∧ (emul Z2Grp alphaZ4 (y1, y2) (z1, z2)).2 = 1)) -
        bitHalf (decide ((eact Z2Grp alphaZ4 (x1, x2) y1).1 = 1 ∧ z2 = 1)) -
        bitHalf (decide (x1 = 1 ∧ y2 = 1)) = 0 := by
      rw [bitHalf_add, bitHalf_sub, bitHalf_sub, hb x1 x2 y1 y2 z1 z2]; rfl
    grind

/--
Symmetric braided category `P_sym = C(ℤ/4, i^{x²})` as a `ℤ/2`-crossed braided category
on `E = ℤ/4` with `P_e = Rep(ℤ/2)` (`ω = 0`, `c(u, v) = (u·v)/4 mod 1` in `ℤ/4` coordinates).
-/
def z4Val (x : Ext (Fin 2) (Fin 2)) : Nat :=
  match x with
  | (0, 0) => 0
  | (0, 1) => 2
  | (1, 0) => 1
  | (1, 1) => 3

def quart (n : Nat) : QModZ := QModZ.mk (((n : Int) : Rat) / 4)

theorem quart_eq_zero_of_mod4 {n : Nat} (h : n % 4 = 0) : quart n = 0 := by
  refine (QModZ.eq_iff _ 0).mpr ⟨(n / 4 : Nat), ?_⟩
  have hn : (n : Int) = 4 * ((n / 4 : Nat) : Int) := by omega
  have hr : ((n : Int) : Rat) = 4 * (((n / 4 : Nat) : Int) : Rat) := by exact_mod_cast hn
  grind

theorem quart_add_sub_eq_zero {a b c : Nat} (h : (a + b) % 4 = c % 4) :
    quart a + quart b - quart c = 0 := by
  unfold quart
  rw [QModZ.mk_add, QModZ.mk_sub]
  refine (QModZ.eq_iff _ 0).mpr ⟨((a + b : Int) - c) / 4, ?_⟩
  have hdiv : ((a + b : Int) - c) % 4 = 0 := by omega
  have heq : ((a + b : Int) - c) = 4 * (((a + b : Int) - c) / 4) := by omega
  have hr : (((a + b : Int) - c : Int) : Rat) = 4 * ((((a + b : Int) - c) / 4 : Int) : Rat) := by
    exact_mod_cast heq
  push_cast at hr ⊢
  grind

def P_sym_Z4 : PointedGCrossed Z2Grp alphaZ4 repZ2Bichar where
  ω _ _ _ := 0
  c x y := quart (z4Val x * z4Val y)
  μ _ _ _ := 0
  γ _ _ _ := 0
  ω_norm_1 _ _ := rfl
  ω_norm_2 _ _ := rfl
  ω_norm_3 _ _ := rfl
  ω_triv_A _ _ _ := rfl
  c_norm_1 y := quart_eq_zero_of_mod4 (by
    rcases y with ⟨y1, y2⟩
    have h : ∀ y1 y2 : Fin 2, (z4Val (eone Z2Grp) * z4Val (y1, y2)) % 4 = 0 := by decide
    exact h y1 y2)
  c_norm_2 x := quart_eq_zero_of_mod4 (by
    rcases x with ⟨x1, x2⟩
    have h : ∀ x1 x2 : Fin 2, (z4Val (x1, x2) * z4Val (eone Z2Grp)) % 4 = 0 := by decide
    exact h x1 x2)
  c_on_A a b := quart_eq_zero_of_mod4 (by
    have h : ∀ a b : Fin 2, (z4Val (ι Z2Grp a) * z4Val (ι Z2Grp b)) % 4 = 0 := by decide
    exact h a b)
  μ_norm_g _ _ := rfl
  μ_norm_1 _ _ := rfl
  μ_norm_2 _ _ := rfl
  γ_norm_1 _ _ := rfl
  γ_norm_2 _ _ := rfl
  γ_norm_x _ _ := rfl
  pentagon _ _ _ _ := by grind
  ax1_monoidal_Tg _ _ _ _ := by grind
  ax2_assoc_gamma _ _ _ _ := by grind
  ax3_monoidal_gamma _ _ _ _ := by grind
  ax4_equiv_c g x y := by
    rcases x with ⟨x1, x2⟩; rcases y with ⟨y1, y2⟩
    have h : ∀ g x1 x2 y1 y2 : Fin 2,
        z4Val (x1, x2) * z4Val (y1, y2) =
        z4Val (eact Z2Grp alphaZ4 (x1, x2) g) * z4Val (eact Z2Grp alphaZ4 (y1, y2) g) := by
      decide
    rw [h g x1 x2 y1 y2]; grind
  ax5_septagon x y z := by
    rcases x with ⟨x1, x2⟩; rcases y with ⟨y1, y2⟩; rcases z with ⟨z1, z2⟩
    have h : ∀ x1 x2 y1 y2 z1 z2 : Fin 2,
        (z4Val (x1, x2) * z4Val (z1, z2) + z4Val (y1, y2) * z4Val (z1, z2)) % 4 =
        (z4Val (emul Z2Grp alphaZ4 (x1, x2) (y1, y2)) * z4Val (z1, z2)) % 4 := by
      decide
    have hz := quart_add_sub_eq_zero (h x1 x2 y1 y2 z1 z2)
    grind
  ax6_septagon x y z := by
    rcases x with ⟨x1, x2⟩; rcases y with ⟨y1, y2⟩; rcases z with ⟨z1, z2⟩
    have h : ∀ x1 x2 y1 y2 z1 z2 : Fin 2,
        (z4Val (eact Z2Grp alphaZ4 (x1, x2) y1) * z4Val (z1, z2) + z4Val (x1, x2) * z4Val (y1, y2)) % 4 =
        (z4Val (x1, x2) * z4Val (emul Z2Grp alphaZ4 (y1, y2) (z1, z2))) % 4 := by
      decide
    have hz := quart_add_sub_eq_zero (h x1 x2 y1 y2 z1 z2)
    grind

/--
**2-Term Gauge-Invariant Obstruction Pairing on `E = ℤ/4`:**
`invZ4(ω, c) := ω(Z₁, Z₁, Z₁) + c(Z₁, φ) ∈ ℚ/ℤ` (where `Z₁ = (1, 0)` and `φ = (0, 1)`).
-/
def invZ4 (P : PointedGCrossed Z2Grp alphaZ4 repZ2Bichar) : QModZ :=
  P.ω (1, 0) (1, 0) (1, 0) + P.c (1, 0) (0, 1)

/--
**Universal Unnormalized Gauge Invariance of `invZ4`:**
For *every* (even unnormalized!) 2-cochain `J : (ℤ/4) × (ℤ/4) → ℚ/ℤ`,
`δJ(Z₁, Z₁, Z₁) + (J(φ, Z₁) - J(Z₁, φ)) = 0` identically!
-/
theorem invZ4_unnormalized_cancel (J : Ext (Fin 2) (Fin 2) → Ext (Fin 2) (Fin 2) → QModZ) :
    cob2E Z2Grp alphaZ4 J (1, 0) (1, 0) (1, 0) + (J (0, 1) (1, 0) - J (1, 0) (0, 1)) = 0 := by
  have h11 : emul Z2Grp alphaZ4 (1, 0) (1, 0) = (0, 1) := by decide
  unfold cob2E
  rw [h11]
  grind

/-- Exact values of `invZ4`: `0` on `D₀`, `1/2` on `D₁`, `P_asym`, and `P_sym`. -/
theorem invZ4_values :
    invZ4 D0_Z4 = 0 ∧
    invZ4 D1_Z4 = QModZ.half ∧
    invZ4 P_asym_Z4 = QModZ.half ∧
    invZ4 P_sym_Z4 = QModZ.half := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · change (0 + 0) + 0 = (0 : QModZ); grind
  · unfold invZ4 D1_Z4 zestedCategory zested_ω zested_c nonTrivialZestingZ4 repZ2Bichar bitHalf
    simp; grind
  · unfold invZ4 P_asym_Z4 bitHalf
    simp; grind
  · change 0 + quart 2 = QModZ.half
    have hq : quart 2 = QModZ.half := (QModZ.eq_iff _ _).mpr ⟨0, by grind⟩
    rw [hq]; grind

/--
Every grading-preserving group automorphism `F : E → E` of `E = ℤ/4` satisfies
`F(0, 1) = (0, 1)` and `F(1, 0) = (1, 0) ∨ F(1, 0) = (1, 1)`.
-/
theorem aut_Z4_cases (F : Ext (Fin 2) (Fin 2) → Ext (Fin 2) (Fin 2))
    (hgr : ∀ x, (F x).1 = x.1)
    (hmul : ∀ x y, F (emul Z2Grp alphaZ4 x y) = emul Z2Grp alphaZ4 (F x) (F y)) :
    F (0, 1) = (0, 1) ∧ (F (1, 0) = (1, 0) ∨ F (1, 0) = (1, 1)) := by
  have h1 : (F (1, 0)).1 = 1 := hgr (1, 0)
  have h11 : emul Z2Grp alphaZ4 (1, 0) (1, 0) = (0, 1) := by decide
  have hF01 : F (0, 1) = emul Z2Grp alphaZ4 (F (1, 0)) (F (1, 0)) := by
    rw [← h11, hmul]
  rcases hF10 : F (1, 0) with ⟨g, a⟩
  rw [hF10] at h1 hF01
  subst h1
  match a with
  | ⟨0, _⟩ =>
    have h01 : emul Z2Grp alphaZ4 (1, 0) (1, 0) = (0, 1) := by decide
    exact ⟨hF01.trans h01, Or.inl rfl⟩
  | ⟨1, _⟩ =>
    have h11' : emul Z2Grp alphaZ4 (1, 1) (1, 1) = (0, 1) := by decide
    exact ⟨hF01.trans h11', Or.inr rfl⟩

/--
**SHARP OBSTRUCTION THEOREM (`z4_d0_not_gcrossed_equiv_pasym_psym_d1`):**
1. **Underlying `ℤ/2`-graded fusion equivalence holds:** `D₀`, `D₁`, `P_asym`, and `P_sym`
   are ALL equivalent as `ℤ/2`-graded fusion categories!
   - `D₀.ω = P_asym.ω = P_sym.ω = 0` strictly (`J = 0`),
   - `D₁.ω - D₀.ω = δ(J_pull)` with explicit `J_pull((g, a), (h, b)) = (a · h) / 2`.
2. **Naive and over-crossing extractions both select `D₀` on `P_asym`:**
   `P_asym.ω(Z₁, Z₁, Z₁) = 0` AND `P_asym.c(φ, Z₁) = 0`!
3. **Complete `ℤ/2`-crossed braided impossibility for `D₀`:**
   For `Q ∈ {P_asym_Z4, P_sym_Z4, D1_Z4}`, there does **NOT** exist ANY grading-preserving
   group automorphism `F : E → E`, ANY (even unnormalized!) 2-cochain `J : E × E → ℚ/ℤ`,
   and ANY `η : Fin 2 → E → ℚ/ℤ` with `η 0 = 0` making `(F, J, η)` a `ℤ/2`-crossed braided
   equivalence `D₀ ≃ Q`!
4. **Under-crossing rescue:**
   `ν_under P_asym_Z4 = nonTrivialZestingZ4.ν`, and `pointed_gcrossed_equiv_zesting` constructs
   an explicit full `ℤ/2`-crossed braided equivalence `D₁ ≃ P_asym_Z4`!
-/
theorem z4_d0_not_gcrossed_equiv_pasym_psym_d1 :
    -- (1) Underlying Z/2-graded monoidal equivalence D0 ≃ D1 via J_pull
    (∃ J_pull : Ext (Fin 2) (Fin 2) → Ext (Fin 2) (Fin 2) → QModZ,
      ∀ x y z, D1_Z4.ω x y z - D0_Z4.ω x y z = cob2E Z2Grp alphaZ4 J_pull x y z) ∧
    -- (2) P_asym has trivial associator AND trivial over-crossing c(φ, Z₁) = 0
    ((∀ x y z, P_asym_Z4.ω x y z = D0_Z4.ω x y z) ∧ P_asym_Z4.c (0, 1) (1, 0) = 0) ∧
    -- (3) Complete impossibility of ANY (F, J, η) G-crossed braided equivalence D0 ≃ Q
    --     for Q ∈ {P_asym_Z4, P_sym_Z4, D1_Z4}, even with UNNORMALIZED J!
    (∀ Q : PointedGCrossed Z2Grp alphaZ4 repZ2Bichar,
      (Q.ω (1, 0) (1, 0) (1, 0) + Q.c (1, 0) (0, 1) = QModZ.half) →
      (Q.ω (1, 1) (1, 1) (1, 1) + Q.c (1, 1) (0, 1) = QModZ.half) →
      ¬ ∃ (F : Ext (Fin 2) (Fin 2) → Ext (Fin 2) (Fin 2))
          (J : Ext (Fin 2) (Fin 2) → Ext (Fin 2) (Fin 2) → QModZ)
          (η : Fin 2 → Ext (Fin 2) (Fin 2) → QModZ),
          (∀ x, (F x).1 = x.1) ∧
          (∀ x y, F (emul Z2Grp alphaZ4 x y) = emul Z2Grp alphaZ4 (F x) (F y)) ∧
          (∀ x, η 0 x = 0) ∧
          (∀ x y z, Q.ω (F x) (F y) (F z) - D0_Z4.ω x y z = cob2E Z2Grp alphaZ4 J x y z) ∧
          (∀ x y, Q.c (F x) (F y) - D0_Z4.c x y = J y (eact Z2Grp alphaZ4 x y.1) - J x y - η y.1 x)) ∧
    -- (4) P_asym_Z4, P_sym_Z4, D1_Z4 all satisfy the obstruction hypothesis (inv = 1/2 on both generators)
    (P_asym_Z4.ω (1, 0) (1, 0) (1, 0) + P_asym_Z4.c (1, 0) (0, 1) = QModZ.half ∧
     P_asym_Z4.ω (1, 1) (1, 1) (1, 1) + P_asym_Z4.c (1, 1) (0, 1) = QModZ.half ∧
     P_sym_Z4.ω (1, 0) (1, 0) (1, 0) + P_sym_Z4.c (1, 0) (0, 1) = QModZ.half ∧
     P_sym_Z4.ω (1, 1) (1, 1) (1, 1) + P_sym_Z4.c (1, 1) (0, 1) = QModZ.half ∧
     D1_Z4.ω (1, 0) (1, 0) (1, 0) + D1_Z4.c (1, 0) (0, 1) = QModZ.half ∧
     D1_Z4.ω (1, 1) (1, 1) (1, 1) + D1_Z4.c (1, 1) (0, 1) = QModZ.half) ∧
    -- (5) Under-crossing extraction selects ν₁ on P_asym_Z4 and yields D1_Z4 ≃ P_asym_Z4
    ((∀ g h k, ν_under Z2Grp alphaZ4 repZ2Bichar P_asym_Z4 g h k = nonTrivialZestingZ4.ν g h k) ∧
     Nonempty (GCrossedBraidedEquiv Z2Grp alphaZ4 repZ2Bichar
       (zestedCategory Z2Grp alphaZ4 repZ2Bichar (ν_under_datum Z2Grp alphaZ4 repZ2Bichar P_asym_Z4))
       P_asym_Z4)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · -- (1) J_pull((g, a), (h, b)) = bitHalf (a = 1 ∧ h = 1)
    refine ⟨fun x y => bitHalf (decide (x.2 = 1 ∧ y.1 = 1)), ?_⟩
    intro x y z
    rcases x with ⟨x1, x2⟩; rcases y with ⟨y1, y2⟩; rcases z with ⟨z1, z2⟩
    have hb : ∀ x1 x2 y1 y2 z1 z2 : Fin 2,
        decide (x1 = 1 ∧ y1 = 1 ∧ z1 = 1) =
        xor (xor (xor (decide (y2 = 1 ∧ z1 = 1))
          (decide ((emul Z2Grp alphaZ4 (x1, x2) (y1, y2)).2 = 1 ∧ z1 = 1)))
          (decide (x2 = 1 ∧ (emul Z2Grp alphaZ4 (y1, y2) (z1, z2)).1 = 1)))
          (decide (x2 = 1 ∧ y1 = 1)) := by
      decide
    change (0 + bitHalf (decide (x1 = 1 ∧ y1 = 1 ∧ z1 = 1))) - (0 + 0) =
      bitHalf (decide (y2 = 1 ∧ z1 = 1)) -
      bitHalf (decide ((emul Z2Grp alphaZ4 (x1, x2) (y1, y2)).2 = 1 ∧ z1 = 1)) +
      bitHalf (decide (x2 = 1 ∧ (emul Z2Grp alphaZ4 (y1, y2) (z1, z2)).1 = 1)) -
      bitHalf (decide (x2 = 1 ∧ y1 = 1))
    rw [bitHalf_sub, bitHalf_add, bitHalf_sub, ← hb x1 x2 y1 y2 z1 z2]
    grind
  · -- (2) P_asym.ω = D0.ω and c(φ, Z₁) = 0
    refine ⟨fun x y z => ?_, rfl⟩
    change (0 : QModZ) = 0 + 0
    grind
  · -- (3) Complete impossibility via invZ4_unnormalized_cancel
    intro Q hQ1 hQ3
    rintro ⟨F, J, η, hgr, hmul, hη0, hM, hB⟩
    obtain ⟨hF01, hF10 | hF10⟩ := aut_Z4_cases F hgr hmul
    · have hm := hM (1, 0) (1, 0) (1, 0)
      have hb := hB (1, 0) (0, 1)
      have hcan := invZ4_unnormalized_cancel J
      rw [hF10] at hm hb
      rw [hF01] at hb
      have he0 : eact Z2Grp alphaZ4 (1, 0) (0, 1).1 = (1, 0) := by decide
      have hη : η (0, 1).1 (1, 0) = 0 := hη0 (1, 0)
      have hd0w : D0_Z4.ω (1, 0) (1, 0) (1, 0) = 0 := by
        change (0 : QModZ) + 0 = 0; grind
      have hd0c : D0_Z4.c (1, 0) (0, 1) = 0 := rfl
      rw [hd0w] at hm
      rw [hd0c, he0, hη] at hb
      exact QModZ.half_ne_zero (by grind)
    · have hm := hM (1, 0) (1, 0) (1, 0)
      have hb := hB (1, 0) (0, 1)
      have hcan := invZ4_unnormalized_cancel J
      rw [hF10] at hm hb
      rw [hF01] at hb
      have he0 : eact Z2Grp alphaZ4 (1, 0) (0, 1).1 = (1, 0) := by decide
      have hη : η (0, 1).1 (1, 0) = 0 := hη0 (1, 0)
      have hd0w : D0_Z4.ω (1, 0) (1, 0) (1, 0) = 0 := by
        change (0 : QModZ) + 0 = 0; grind
      have hd0c : D0_Z4.c (1, 0) (0, 1) = 0 := rfl
      rw [hd0w] at hm
      rw [hd0c, he0, hη] at hb
      exact QModZ.half_ne_zero (by grind)
  · -- (4) Verify both generators have inv = 1/2 for P_asym, P_sym, D1
    refine ⟨by unfold P_asym_Z4 bitHalf; simp; grind,
            by unfold P_asym_Z4 bitHalf; simp; grind,
            ?_, ?_,
            by unfold D1_Z4 zestedCategory zested_ω zested_c nonTrivialZestingZ4 repZ2Bichar bitHalf; simp; grind,
            by unfold D1_Z4 zestedCategory zested_ω zested_c nonTrivialZestingZ4 repZ2Bichar bitHalf; simp; grind⟩
    · change 0 + quart 2 = QModZ.half
      have hq : quart 2 = QModZ.half := (QModZ.eq_iff _ _).mpr ⟨0, by grind⟩
      rw [hq]; grind
    · change 0 + quart 6 = QModZ.half
      have hq : quart 6 = QModZ.half := (QModZ.eq_iff _ _).mpr ⟨1, by grind⟩
      rw [hq]; grind
  · -- (5) Under-crossing selects ν₁ on P_asym_Z4 and yields full equivalence
    refine ⟨?_, ⟨pointed_gcrossed_equiv_zesting Z2Grp alphaZ4 repZ2Bichar P_asym_Z4⟩⟩
    intro g h k
    have hJ : ∀ x y : Ext (Fin 2) (Fin 2),
        J_under Z2Grp alphaZ4 repZ2Bichar P_asym_Z4 x y =
        bitHalf (decide (y.1 = 1 ∧ x.2 = 1)) := by
      intro ⟨x1, x2⟩ ⟨y1, y2⟩
      unfold J_under P_asym_Z4 repZ2Bichar
      change -0 + 0 + bitHalf (decide (y1 = 1 ∧ x2 = 1)) - 0 + 0 - 0 - 0 =
        bitHalf (decide (y1 = 1 ∧ x2 = 1))
      grind
    have hb : ∀ g h k : Fin 2,
        decide (k = 1 ∧ (emul Z2Grp alphaZ4 (Z g) (Z h)).2 = 1) =
        decide (g = 1 ∧ h = 1 ∧ k = 1) := by
      decide
    have hfalse : ∀ x : Fin 2, decide (x = 1 ∧ (0 : Fin 2) = 1) = false := by decide
    unfold ν_under ω_tilde cob2E nonTrivialZestingZ4
    rw [hJ, hJ, hJ, hJ]
    change 0 - (bitHalf (decide (k = 1 ∧ (0 : Fin 2) = 1)) -
      bitHalf (decide (k = 1 ∧ (emul Z2Grp alphaZ4 (Z g) (Z h)).2 = 1)) +
      bitHalf (decide ((emul Z2Grp alphaZ4 (Z h) (Z k)).1 = 1 ∧ (0 : Fin 2) = 1)) -
      bitHalf (decide (h = 1 ∧ (0 : Fin 2) = 1))) =
      bitHalf (decide (g = 1 ∧ h = 1 ∧ k = 1))
    rw [hfalse k, hfalse h, hfalse (emul Z2Grp alphaZ4 (Z h) (Z k)).1, hb g h k]
    have f0 : bitHalf false = 0 := rfl
    rw [f0]
    grind

end ConcreteCounterexamples

end ZestedGCrossed

#print axioms ZestedGCrossed.zestedCategory
#print axioms ZestedGCrossed.pointed_gcrossed_equiv_zesting
#print axioms ZestedGCrossed.zesting_equiv_of_cohomologous
#print axioms ZestedGCrossed.zesting_cohomologous_of_equiv
#print axioms ZestedGCrossed.z2x2_strict_J_impossible
#print axioms ZestedGCrossed.invZ4_unnormalized_cancel
#print axioms ZestedGCrossed.z4_d0_not_gcrossed_equiv_pasym_psym_d1
