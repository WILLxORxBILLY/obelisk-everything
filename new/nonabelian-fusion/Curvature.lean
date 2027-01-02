import Connect

set_option autoImplicit false

/-! At one chosen tangent direction of THICKENING §§3 and 6. The geometric
inputs are stated as identities of operators in a smooth Hodge frame. The
jet calculations are formal coefficient calculations in normal frames. -/
noncomputable section
namespace Curvature

/-- Axis Taylor coefficients for a real function with value 1 at the origin.
xx and yy include the factor 1/2. An xy term does not enter the Levi form. -/
structure RawJet where
  x : ℝ
  y : ℝ
  xx : ℝ
  yy : ℝ

/-- Mixed coefficient of log in the complex coordinate t = x + iy. -/
def RawJet.levi (j : RawJet) : ℝ := (j.xx + j.yy) / 2 - (j.x^2 + j.y^2) / 4

variable {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℂ E]

/-- Section s + t d + t² e in a normal frame. The metric's mixed
coefficient on s is -R, and p is its pure quadratic part on the real axis.
Along the imaginary axis the pure term changes sign. -/
def normJet (s d e : E) (R p : ℝ) : RawJet where
  x := 2 * (inner ℂ s d).re
  y := 2 * (inner ℂ s (Complex.I • d)).re
  xx := ‖d‖^2 + 2 * (inner ℂ s e).re - R + p
  yy := ‖Complex.I • d‖^2 + 2 * (inner ℂ s (-e)).re - R - p

def perpendicular (s d : E) : ℝ := ‖d‖^2 - ‖inner ℂ s d‖^2

theorem perpendicular_nonneg (s d : E) (unit : ‖s‖ = 1) : 0 ≤ perpendicular s d := by
  have h := norm_inner_le_norm (𝕜 := ℂ) s d
  rw [unit, one_mul] at h
  exact sub_nonneg.mpr (pow_le_pow_left₀ (norm_nonneg _) h 2)

theorem mixed (s d e : E) (R p : ℝ) :
    (normJet s d e R p).levi = -R + perpendicular s d := by
  simp [normJet, RawJet.levi, perpendicular, inner_smul_right, inner_neg_right,
    norm_smul, Complex.sq_norm, Complex.normSq_apply]
  ring

theorem normal (s e : E) (R p : ℝ) :
    (normJet s 0 e R p).levi = -R := by simp [mixed, perpendicular]



/-- Exact axis expansion before adding the metric correction. This
calculation works on either axis, using d,e or i d,-e. -/
theorem axis (s d e : E) (unit : ‖s‖ = 1) (t : ℝ) :
    ‖s + (t : ℂ) • d + (t : ℂ)^2 • e‖^2 =
      1 + t * (2 * (inner ℂ s d).re) +
      t^2 * (‖d‖^2 + 2 * (inner ℂ s e).re) +
      t^3 * (2 * (inner ℂ d e).re + t * ‖e‖^2) := by
  rw [norm_add_sq (𝕜 := ℂ), norm_add_sq (𝕜 := ℂ), unit]
  simp only [inner_add_left, inner_smul_left, inner_smul_right, norm_smul, norm_pow]
  simp [mul_pow, ← pow_mul, RCLike.re_to_complex, ← Complex.ofReal_pow]
  ring

variable {U V W : Type} [NormedAddCommGroup U] [InnerProductSpace ℂ U]
    [NormedAddCommGroup V] [InnerProductSpace ℂ V]
    [NormedAddCommGroup W] [InnerProductSpace ℂ W]

/-- Identify U with the tangent by evaluating the first Higgs arrow on
the chosen unit top vector. The first coordinate is in that unit frame. -/
def lower (B : U → U → V) (C : U → V → W) (u : U)
    (q : ℂ × U × V × W) : ℂ × U × V × W :=
  (0, q.1 • u, B u q.2.1, C u q.2.2.1)

def raise (g : V → U) (h : W → V) (u : U)
    (q : ℂ × U × V × W) : ℂ × U × V × W :=
  (inner ℂ u q.2.1, g q.2.2.1, h q.2.2.2, 0)

def grade (R₀ : ℂ → ℂ) (R₁ : U → U) (R₂ : V → V) (R₃ : W → W)
    (q : ℂ × U × V × W) : ℂ × U × V × W :=
  (R₀ q.1, R₁ q.2.1, R₂ q.2.2.1, R₃ q.2.2.2)

omit [InnerProductSpace ℂ V] [InnerProductSpace ℂ W] in
theorem integrable (B : U → U → V) (C : U → V → W)
    (wedge : ∀ v w q, lower B C v (lower B C w q) = lower B C w (lower B C v q)) :
    (∀ v w, B v w = B w v) ∧ (∀ v w x, C v (B w x) = C w (B v x)) := by
  constructor
  · intro v w
    simpa [lower] using congrArg (fun q => q.2.2.1) (wedge v w (1,0,0,0))
  · intro v w x
    exact congrArg (fun q => q.2.2.2) (wedge v w (0,x,0,0))

omit [InnerProductSpace ℂ V] [InnerProductSpace ℂ W] in
/-- Project the grade-preserving part R + [A,A*] = 0 onto all four
diagonal entries, including the zero terminal arrow. -/
theorem blocks (B : U → U → V) (C : U → V → W)
    (u : U) (g : V → U) (h : W → V)
    (R₀ : ℂ → ℂ) (R₁ : U → U) (R₂ : V → V) (R₃ : W → W)
    (flat : ∀ q, grade R₀ R₁ R₂ R₃ q + lower B C u (raise g h u q) =
      raise g h u (lower B C u q)) :
    (∀ a, R₀ a = inner ℂ u (a • u)) ∧
    (∀ x, R₁ x = g (B u x) - inner ℂ u x • u) ∧
    (∀ y, R₂ y = h (C u y) - B u (g y)) ∧
    (∀ z, R₃ z = -C u (h z)) := by
  refine ⟨fun a => ?_, fun x => ?_, fun y => ?_, fun z => ?_⟩
  · simpa [grade, lower, raise] using congrArg Prod.fst (flat (a,0,0,0))
  · exact eq_sub_of_add_eq (congrArg (fun q => q.2.1) (flat (0,x,0,0)))
  · exact eq_sub_of_add_eq (congrArg (fun q => q.2.2.1) (flat (0,0,y,0)))
  · exact eq_neg_of_add_eq_zero_left (congrArg (fun q => q.2.2.2) (flat (0,0,0,z)))


def weight (R : E → E) (x : E) : ℝ := (inner ℂ (R x) x).re

theorem weightSelf (x : E) : (inner ℂ x x).re = ‖x‖^2 :=
  inner_self_eq_norm_sq (𝕜 := ℂ) x

theorem weightSymm (x y : E) : (inner ℂ x y).re = (inner ℂ y x).re := by
  rw [← inner_conj_symm]
  rfl

omit [InnerProductSpace ℂ W] in
/-- Applying curvature to evaluation of a Hom at the chosen unit line
generator gives the curvature of the tangent copy U. -/
theorem tangent (B : U → U → V) (u : U) (hu : ‖u‖ = 1) (g : V → U)
    (adB : ∀ y x, inner ℂ (g y) x = inner ℂ y (B u x))
    (R₀ : ℂ → ℂ) (R₁ RT : U → U)
    (top : ∀ a, R₀ a = inner ℂ u (a • u))
    (next : ∀ x, R₁ x = g (B u x) - inner ℂ u x • u)
    (evaluation : ∀ x, R₁ x = RT x + (R₀ 1) • x) :
    weight RT u = ‖B u u‖^2 - 2 := by
  have h := evaluation u
  rw [top, next, one_smul, inner_self_eq_norm_sq_to_K, hu] at h
  simp only [map_one, one_pow, one_smul] at h
  have r := congrArg (fun v => (inner ℂ v u).re) h
  simp only [inner_sub_left, inner_add_left, Complex.sub_re, Complex.add_re,
    adB, weightSelf, hu] at r
  unfold weight
  linarith

theorem weights (B : U → U → V) (C : U → V → W)
    (u : U) (hu : ‖u‖ = 1) (g : V → U) (h : W → V)
    (adB : ∀ y x, inner ℂ (g y) x = inner ℂ y (B u x))
    (adC : ∀ y x, inner ℂ (h y) x = inner ℂ y (C u x))
    (R₀ : ℂ → ℂ) (R₁ RT : U → U) (R₂ : V → V) (R₃ : W → W)
    (flat : ∀ q, grade R₀ R₁ R₂ R₃ q + lower B C u (raise g h u q) =
      raise g h u (lower B C u q))
    (evaluation : ∀ x, R₁ x = RT x + (R₀ 1) • x) (b : V) (c : W) :
    weight RT u = ‖B u u‖^2 - 2 ∧
    weight R₂ b = ‖C u b‖^2 - ‖g b‖^2 ∧ weight R₃ c = -‖h c‖^2 := by
  obtain ⟨r₀,r₁,r₂,r₃⟩ := blocks B C u g h R₀ R₁ R₂ R₃ flat
  refine ⟨tangent B u hu g adB R₀ R₁ RT r₀ r₁ evaluation, ?_, ?_⟩
  · unfold weight
    rw [r₂, inner_sub_left, adC, Complex.sub_re, weightSelf, weightSymm _ b,
      ← adB, weightSelf]
  · unfold weight
    rw [r₃, inner_neg_left, Complex.neg_re, weightSymm _ c, ← adC, weightSelf]


/-- The forward bound at the peak forces a bound by one. Besides
flatness, adjunction and the curvature rule for evaluation, this requires
a maximizing triple, normal-frame norm jets, and the sign of the mixed
log-ratio coefficient. The denominator first section jets vanish. -/
theorem fromJets
    (B : U → U → V) (C : U → V → W)
    (wedge : ∀ v w q, lower B C v (lower B C w q) = lower B C w (lower B C v q))
    (u : U) (b : V) (c : W) (hu : ‖u‖=1) (hb : ‖b‖=1) (hc : ‖c‖=1)
    (g : V → U) (h : W → V)
    (adB : ∀ y x, inner ℂ (g y) x = inner ℂ y (B u x))
    (adC : ∀ y x, inner ℂ (h y) x = inner ℂ y (C u x))
    (μ : ℝ) (pos : 0 < μ)
    (bound : ∀ w y, ‖C w y‖ ≤ μ * ‖w‖ * ‖y‖)
    (attained : C u b = (μ : ℂ) • c)
    (R₀ : ℂ → ℂ) (R₁ RT : U → U) (R₂ : V → V) (R₃ : W → W)
    (flat : ∀ q, grade R₀ R₁ R₂ R₃ q + lower B C u (raise g h u q) =
      raise g h u (lower B C u q))
    (evaluation : ∀ x, R₁ x = RT x + (R₀ 1) • x)
    (d e : W) (v : U) (y : V) (p q r : ℝ)
    (num base arg : RawJet)
    (numJet : num = normJet c d e (weight R₃ c) p)
    (baseJet : base = normJet u 0 v (weight RT u) q)
    (argJet : arg = normJet b 0 y (weight R₂ b) r)
    (maxJet : num.levi - base.levi - arg.levi ≤ 0) :
    ∀ w z, ‖C w z‖ ≤ ‖w‖ * ‖z‖ := by
  obtain ⟨i₂, i₃⟩ := integrable B C wedge
  obtain ⟨rt,r₂,r₃⟩ := weights B C u hu g h adB adC R₀ R₁ RT R₂ R₃ flat evaluation b c
  rw [numJet, baseJet, argJet, mixed, normal, normal, rt, r₂, r₃] at maxJet
  let : InnerProductSpace ℝ U := InnerProductSpace.complexToReal
  let : InnerProductSpace ℝ V := InnerProductSpace.complexToReal
  let : InnerProductSpace ℝ W := InnerProductSpace.complexToReal
  refine Connect.lastArrow B C i₂ i₃ u b c hu hb hc g h ?_ ?_ μ pos bound ?_
    (perpendicular c d) (perpendicular_nonneg c d hc) ?_
  · intro a x
    exact congrArg Complex.re (adB a x)
  · intro a x
    exact congrArg Complex.re (adC a x)
  · rw [attained]
    rfl
  · linarith only [maxJet]

#print axioms axis
#print axioms mixed
#print axioms normal
#print axioms perpendicular_nonneg
#print axioms integrable
#print axioms blocks
#print axioms tangent
#print axioms weights
#print axioms fromJets
end Curvature
end


namespace Curvature
section Parity

variable {S : Type} [AddCommGroup S] [Module ℂ S]

/-- Applied to local sections, P is multiplication by (-1)^j in grade j.
D and D' preserve grading. A and A' shift by one in either direction.
The full covariant derivatives commute on the two coordinate fields.
Conjugating by P and adding isolates the two commutators. -/
theorem even (D D' A A' P : S →+ S)
    (invol : ∀ x, P (P x) = x)
    (evenD : ∀ x, P (D x) = D (P x)) (evenD' : ∀ x, P (D' x) = D' (P x))
    (oddA : ∀ x, P (A x) = -A (P x)) (oddA' : ∀ x, P (A' x) = -A' (P x))
    (flat : ∀ x, (D + A) ((D' + A') x) = (D' + A') ((D + A) x)) (x : S) :
    (D (D' x) - D' (D x)) + A (A' x) = A' (A x) := by
  have h₁ := flat x
  have h₂ := congrArg P (flat (P x))
  simp only [AddMonoidHom.add_apply, map_add, evenD, evenD', oddA,
    oddA', map_neg, invol, neg_neg] at h₁ h₂
  apply smul_right_injective S (show (2 : ℂ) ≠ 0 by norm_num)
  dsimp only
  rw [two_smul, two_smul]
  calc
    _ = (D (D' x) + A (D' x) + (D (A' x) + A (A' x))) +
        (D (D' x) + -A (D' x) + (-D (A' x) + A (A' x))) -
        (D' (D x) + D' (D x)) := by abel
    _ = _ := by rw [h₁, h₂]; abel


/-- Evaluate the preceding identity at the chosen point. Curvature of
the graded connection and the two Higgs maps depend only on the value
of the section. No such hypothesis is made for D or D' individually. -/
theorem gradedFlat {U V W : Type} [NormedAddCommGroup U] [InnerProductSpace ℂ U]
    [NormedAddCommGroup V] [NormedAddCommGroup W]
    (B : U → U → V) (C : U → V → W) (u : U) (g : V → U) (h : W → V)
    (R₀ : ℂ → ℂ) (R₁ : U → U) (R₂ : V → V) (R₃ : W → W)
    (D D' A A' P : S →+ S)
    (invol : ∀ x, P (P x) = x)
    (evenD : ∀ x, P (D x) = D (P x)) (evenD' : ∀ x, P (D' x) = D' (P x))
    (oddA : ∀ x, P (A x) = -A (P x)) (oddA' : ∀ x, P (A' x) = -A' (P x))
    (flat : ∀ x, (D + A) ((D' + A') x) = (D' + A') ((D + A) x))
    (ev : S →+ ℂ × U × V × W) (onto : Function.Surjective ev)
    (curv : ∀ x, ev (D (D' x) - D' (D x)) = grade R₀ R₁ R₂ R₃ (ev x))
    (down : ∀ x, ev (A x) = lower B C u (ev x))
    (up : ∀ x, ev (A' x) = raise g h u (ev x)) :
    ∀ q, grade R₀ R₁ R₂ R₃ q + lower B C u (raise g h u q) =
      raise g h u (lower B C u q) := by
  intro q
  obtain ⟨x,rfl⟩ := onto q
  have eq := congrArg ev (even D D' A A' P invol evenD evenD' oddA oddA' flat x)
  rw [map_add, curv, down, up, up, down] at eq
  exact eq

#print axioms even
#print axioms gradedFlat

/-- For two (1,0) directions the two arrows shift by the same amount.
Multiplication by i^j in grade j separates the degree-two term from
degree zero. This yields integrability on sections. -/
theorem degreeTwo (D D' A A' P Q : S →+ S)
    (invol : ∀ x, P (P x) = x)
    (evenD : ∀ x, P (D x) = D (P x)) (evenD' : ∀ x, P (D' x) = D' (P x))
    (oddA : ∀ x, P (A x) = -A (P x)) (oddA' : ∀ x, P (A' x) = -A' (P x))
    (flat : ∀ x, (D + A) ((D' + A') x) = (D' + A') ((D + A) x))
    (onto : Function.Surjective Q)
    (dQ : ∀ x, Q (D x) = D (Q x)) (dQ' : ∀ x, Q (D' x) = D' (Q x))
    (aQ : ∀ x, Q (A x) = Complex.I • A (Q x))
    (aQ' : ∀ x, Q (A' x) = Complex.I • A' (Q x))
    (ai : ∀ x, A (Complex.I • x) = Complex.I • A x)
    (ai' : ∀ x, A' (Complex.I • x) = Complex.I • A' x)
    (y : S) : A (A' y) = A' (A y) := by
  obtain ⟨x,rfl⟩ := onto y
  have e := even D D' A A' P invol evenD evenD' oddA oddA' flat
  have t := congrArg Q (e x)
  simp only [map_add, map_sub, dQ, dQ', aQ, aQ', ai, ai', smul_smul,
    Complex.I_mul_I, neg_one_smul] at t
  have k := e (Q x)
  apply smul_right_injective S (show (2 : ℂ) ≠ 0 by norm_num)
  dsimp only
  rw [two_smul, two_smul]
  calc
    _ = (D (D' (Q x)) - D' (D (Q x)) + A (A' (Q x))) -
        (D (D' (Q x)) - D' (D (Q x)) + -A (A' (Q x))) := by abel
    _ = _ := by rw [k,t]; abel

#print axioms degreeTwo

omit [Module ℂ S] in
/-- Apply degreeTwo for any two holomorphic directions and evaluate. -/
theorem wedgeAt {U V W : Type} [NormedAddCommGroup U] [InnerProductSpace ℂ U]
    [NormedAddCommGroup V] [NormedAddCommGroup W]
    (B : U → U → V) (C : U → V → W)
    (ev : S →+ ℂ × U × V × W) (onto : Function.Surjective ev)
    (A : U → S →+ S) (down : ∀ v x, ev (A v x) = lower B C v (ev x))
    (comm : ∀ v w x, A v (A w x) = A w (A v x)) :
    ∀ v w q, lower B C v (lower B C w q) = lower B C w (lower B C v q) := by
  intro v w q
  obtain ⟨x,rfl⟩ := onto q
  rw [← down, ← down, ← down, ← down, comm]

end Parity

/-- Commuting two Leibniz rules for evaluation yields its curvature
rule. Here T, L, F are spaces of sections of Hom(L,F), the line and
the first graded piece respectively. -/
theorem evaluationRule {T L F : Type} [AddCommGroup T] [AddCommGroup L] [AddCommGroup F]
    (action : T →+ L →+ F)
    (D D' : T →+ T) (d d' : L →+ L) (H H' : F →+ F)
    (product : ∀ x y, H (action x y) = action (D x) y + action x (d y))
    (product' : ∀ x y, H' (action x y) = action (D' x) y + action x (d' y))
    (x : T) (y : L) :
    H (H' (action x y)) - H' (H (action x y)) =
      action (D (D' x) - D' (D x)) y + action x (d (d' y) - d' (d y)) := by
  simp only [product, product', map_add, map_sub, AddMonoidHom.sub_apply]
  abel

#print axioms wedgeAt
#print axioms evaluationRule

/-- Evaluate the identity on sections over a unit generator of the top
line. The Hom fiber is identified with U using that generator. -/
theorem evaluationAt {T L F U : Type} [AddCommGroup T] [AddCommGroup L] [AddCommGroup F]
    [AddCommGroup U] [Module ℂ U]
    (action : T →+ L →+ F)
    (D D' : T →+ T) (d d' : L →+ L) (H H' : F →+ F)
    (product : ∀ x y, H (action x y) = action (D x) y + action x (d y))
    (product' : ∀ x y, H' (action x y) = action (D' x) y + action x (d' y))
    (et : T → U) (el : L → ℂ) (ef : F →+ U)
    (atPoint : ∀ x y, ef (action x y) = el y • et x)
    (onto : Function.Surjective et) (s : L) (unit : el s = 1)
    (R₀ : ℂ → ℂ) (R₁ RT : U → U)
    (curvT : ∀ x, et (D (D' x) - D' (D x)) = RT (et x))
    (curvL : ∀ x, el (d (d' x) - d' (d x)) = R₀ (el x))
    (curvF : ∀ x, ef (H (H' x) - H' (H x)) = R₁ (ef x)) :
    ∀ u, R₁ u = RT u + (R₀ 1) • u := by
  intro u
  obtain ⟨x,rfl⟩ := onto u
  have eq := congrArg ef (evaluationRule action D D' d d' H H' product product' x s)
  rw [curvF, map_add, atPoint, atPoint, atPoint, curvT, curvL, unit,
    one_smul, one_smul] at eq
  exact eq

#print axioms evaluationAt
end Curvature
