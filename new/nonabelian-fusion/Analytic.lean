import Std

set_option autoImplicit false

/-! Algebraic steps in THICKENING §§3–6. The scalar type K may be any
linearly ordered commutative ring. The application takes K = ℝ, with
real parts of the positive Hodge pairings. No differential geometry,
variation of Hodge structure or ODE existence is assumed by Lean itself. -/

namespace Analytic

open Std Lean.Grind Lean.Grind.OrderedRing

section Estimates

variable {K : Type} [CommRing K] [LE K] [LT K] [LawfulOrderLT K]
    [IsLinearOrder K] [OrderedRing K]

theorem sqMono {x y : K} (hx : 0 ≤ x) (h : x ≤ y) : x*x ≤ y*y := by
  exact Std.le_trans (mul_le_mul_of_nonneg_right h hx)
    (mul_le_mul_of_nonneg_left h (Std.le_trans hx h))

theorem cancelPos {x y a : K} (ha : 0 < a) (h : a*x ≤ a*y) : x ≤ y := by
  apply LinearOrder.le_of_not_lt
  intro hy
  exact Preorder.not_ge_of_lt (mul_lt_mul_of_pos_left hy ha) h

theorem dualNorm {x a : K} (ha : 0 ≤ a) (h : x*x ≤ a*x) : x ≤ a := by
  apply LinearOrder.le_of_not_lt
  intro hx
  exact Preorder.not_ge_of_lt (mul_lt_mul_of_pos_right hx (Std.lt_of_le_of_lt ha hx)) h

structure Fiber (K X : Type) [CommRing K] [LE K] where
  norm : X → K
  dot : X → X → K
  scale : K → X → X
  nonneg : ∀ x, 0 ≤ norm x
  self : ∀ x, dot x x = norm x * norm x
  cs : ∀ x y, dot x y ≤ norm x * norm y
  symm : ∀ x y, dot x y = dot y x
  linear : ∀ a x y, dot (scale a x) y = a * dot x y
  separate : ∀ x y, dot x x + dot y y ≤ 2 * dot x y → x = y

variable {X Y : Type}

/-- Dualizing the operator estimate, including zero input. -/
theorem adjBound (P : Fiber K X) (Q : Fiber K Y) (f : X → Y) (g : Y → X)
    (adj : ∀ y x, P.dot (g y) x = Q.dot y (f x))
    (a : K) (ha : 0 ≤ a) (bound : ∀ x, Q.norm (f x) ≤ a * P.norm x) (z : Y) :
    P.norm (g z) ≤ Q.norm z * a := by
  apply dualNorm (mul_nonneg (Q.nonneg z) ha)
  rw [← P.self, adj, Semiring.mul_assoc]
  exact Std.le_trans (Q.cs _ _) (mul_le_mul_of_nonneg_left (bound _) (Q.nonneg z))

/-- At equality the adjoint takes the unit output back to the scaled input.
The last axiom of Fiber says only that nonpositive squared distance forces equality. -/
theorem singular (P : Fiber K X) (Q : Fiber K Y) (f : X → Y) (g : Y → X)
    (adj : ∀ y x, P.dot (g y) x = Q.dot y (f x))
    (a : K) (ha : 0 ≤ a) (bound : ∀ x, Q.norm (f x) ≤ a * P.norm x)
    (b : X) (c : Y) (hb : P.norm b = 1) (hc : Q.norm c = 1)
    (attained : f b = Q.scale a c) : g c = P.scale a b := by
  have h := adjBound P Q f g adj a ha bound c
  rw [hc, Semiring.one_mul] at h
  have hsq := sqMono (P.nonneg _) h
  apply P.separate
  rw [P.self, P.linear, P.symm b, P.linear, P.self, hb,
      P.symm (g c), P.linear, P.symm b, adj, attained, Q.symm,
      Q.linear, Q.self, hc]
  grind only

variable {E₁ E₂ E₃ : Type}

/-- μ = √λ. The argument tests the actual vector A₂(u)* b.
The tangent is identified isometrically with E₁ by A₁(·)l.
The two integrability laws are used separately. -/
theorem middleBound (P : Fiber K E₁) (Q : Fiber K E₂) (S : Fiber K E₃)
    (A₂ : E₁ → E₁ → E₂) (A₃ : E₁ → E₂ → E₃)
    (int₂ : ∀ u w, A₂ u w = A₂ w u)
    (int₃ : ∀ u w v, A₃ u (A₂ w v) = A₃ w (A₂ u v))
    (u : E₁) (b : E₂) (c : E₃) (hc : S.norm c = 1)
    (g₂ : E₂ → E₁) (g₃ : E₃ → E₂)
    (adj₂ : ∀ y x, P.dot (g₂ y) x = Q.dot y (A₂ u x))
    (adj₃ : ∀ y x, Q.dot (g₃ y) x = S.dot y (A₃ u x))
    (μ : K) (pos : 0 < μ)
    (bound : ∀ w y, S.norm (A₃ w y) ≤ μ * P.norm w * Q.norm y)
    (sv : g₃ c = Q.scale μ b) :
    P.norm (g₂ b) ≤ Q.norm (A₂ u u) := by
  apply dualNorm (Q.nonneg _)
  apply cancelPos pos
  rw [← P.self, adj₂, ← Q.linear, ← sv, adj₃, int₂ u (g₂ b), int₃,
      CommRing.mul_comm (Q.norm _), ← Semiring.mul_assoc]
  have h := S.cs c (A₃ (g₂ b) (A₂ u u))
  rw [hc, Semiring.one_mul] at h
  exact Std.le_trans h (bound _ _)

/-- Maximum principle calculation. The analytic hypotheses are the attained
global bound, the flatness formulas for normalized curvatures, and
nonpositivity of the log-ratio jet with its perpendicular contribution J. -/
theorem extremal (P : Fiber K E₁) (Q : Fiber K E₂) (S : Fiber K E₃)
    (A₂ : E₁ → E₁ → E₂) (A₃ : E₁ → E₂ → E₃)
    (int₂ : ∀ u w, A₂ u w = A₂ w u)
    (int₃ : ∀ u w v, A₃ u (A₂ w v) = A₃ w (A₂ u v))
    (u : E₁) (b : E₂) (c : E₃)
    (hu : P.norm u = 1) (hb : Q.norm b = 1) (hc : S.norm c = 1)
    (g₂ : E₂ → E₁) (g₃ : E₃ → E₂)
    (adj₂ : ∀ y x, P.dot (g₂ y) x = Q.dot y (A₂ u x))
    (adj₃ : ∀ y x, Q.dot (g₃ y) x = S.dot y (A₃ u x))
    (μ : K) (pos : 0 < μ)
    (bound : ∀ w y, S.norm (A₃ w y) ≤ μ * P.norm w * Q.norm y)
    (attained : A₃ u b = S.scale μ c)
    (R₃ R₂ Rₜ J : K)
    (top : Rₜ = Q.dot (A₂ u u) (A₂ u u) - 2)
    (middle : R₂ = S.dot (A₃ u b) (A₃ u b) - P.dot (g₂ b) (g₂ b))
    (last : R₃ = -Q.dot (g₃ c) (g₃ c))
    (jet : 0 ≤ J) (maximum : -R₃ + Rₜ + R₂ + J ≤ 0) :
    μ * μ ≤ 1 := by
  have bu := bound u
  rw [hu, Semiring.mul_one] at bu
  have sv := singular Q S (A₃ u) g₃ adj₃ μ (Std.le_of_lt pos) bu b c hb hc attained
  have compare := middleBound P Q S A₂ A₃ int₂ int₃ u b c hc g₂ g₃ adj₂ adj₃ μ pos bound sv
  have squares := sqMono (P.nonneg _) compare
  rw [sv, Q.linear, Q.symm b, Q.linear, Q.self, hb] at last
  rw [attained, S.linear, S.symm c, S.linear, S.self, hc, P.self] at middle
  rw [Q.self] at top
  grind only

/-- Horizontal metric domination after clearing s = 1-r² > 0.
The estimate on the forward operator can be sharp. -/
theorem horizontal (P : Fiber K X) (Q : Fiber K Y) (f : X → Y) (g : Y → X)
    (adj : ∀ y x, P.dot (g y) x = Q.dot y (f x))
    (u : K) (hu : 0 ≤ u) (bound : ∀ x, Q.norm (f x) ≤ u * P.norm x)
    (z : Y) (s H : K) (hs : s = 1 - Q.norm z * Q.norm z) (inside : 0 < s)
    (metric : s * H = u*u - P.norm (g z) * P.norm (g z)) :
    u*u ≤ H := by
  have h := sqMono (P.nonneg _) (adjBound P Q f g adj u hu bound z)
  apply cancelPos inside
  rw [metric, hs]
  grind only

/-- V is the vertical squared speed and d is the signed radial derivative.
At z = 0 use this formula wherever that derivative exists. -/
theorem vertical (r s d w im V : K)
    (hs : s = 1-r*r) (inside : 0 < s) (speed : d*d ≤ w*w)
    (metric : s*s*V = s*(w*w) + (r*d)*(r*d) + im*im) :
    d*d ≤ s*s*V := by
  have h := mul_le_mul_of_nonneg_left speed (Std.le_of_lt inside)
  have i := sq_nonneg (a := im)
  subst s
  grind only

end Estimates

section Escape

variable {K : Type} [CommRing K] [LE K] [LT K] [LawfulOrderLT K]
    [IsLinearOrder K] [OrderedRing K] {D Y : Type}

/-- The compactness premise asks only for a cluster point for tails
confined to a bounded base ball and a bounded artanh radius. This is the
closed subdisk bundle compactness input over a proper Riemannian base.
The two Lipschitz inequalities are the integrated length comparisons. -/
theorem diskComplete
    (dist : D → D → K) (base : D → Y) (db : Y → Y → K) (radius : D → K)
    (triangle : ∀ x y z, dist x z ≤ dist x y + dist y z)
    (split : ∀ ε : K, 0 < ε → ∃ δ : K, 0 < δ ∧ δ + δ ≤ ε)
    (projection : ∀ x y, db (base x) (base y) ≤ dist x y)
    (radial : ∀ x y, radius y ≤ radius x + dist x y)
    (compact : ∀ (seq : Nat → D) (N : Nat) (y : Y) (R M : K),
      (∀ n, N ≤ n → db y (base (seq n)) ≤ R ∧ radius (seq n) ≤ M) →
      ∃ p, ∀ ε : K, 0 < ε → ∀ k : Nat, ∃ n, k ≤ n ∧ dist (seq n) p < ε)
    (x : Nat → D)
    (cauchy : ∀ ε : K, 0 < ε → ∃ N : Nat,
      ∀ m n, N ≤ m → N ≤ n → dist (x m) (x n) < ε) :
    ∃ p, ∀ ε : K, 0 < ε → ∃ N : Nat, ∀ m, N ≤ m → dist (x m) p < ε := by
  obtain ⟨N,hN⟩ := cauchy 1 zero_lt_one
  have bounded : ∀ n, N ≤ n →
      db (base (x N)) (base (x n)) ≤ 1 ∧ radius (x n) ≤ radius (x N) + 1 := by
    intro n hn
    have h := Std.le_of_lt (hN N n (Nat.le_refl _) hn)
    exact ⟨Std.le_trans (projection _ _) h,
      Std.le_trans (radial _ _) (OrderedAdd.add_le_right _ h)⟩
  obtain ⟨p,hp⟩ := compact x N _ _ _ bounded
  refine ⟨p, ?_⟩
  intro ε he
  obtain ⟨δ,hd,hs⟩ := split ε he
  obtain ⟨k,hk⟩ := cauchy δ hd
  obtain ⟨n,hn,near⟩ := hp δ hd k
  refine ⟨k, ?_⟩
  intro m hm
  exact Std.lt_of_le_of_lt (triangle (x m) (x n) p)
    (Std.lt_of_lt_of_le (OrderedAdd.add_lt_add (hk m n hm hn) near) hs)

end Escape

section Radial

variable {B C D Phase : Type}

/-- C is the circle bundle, π projects to D, and a is the B-coordinate.
`segment t b` means the endpoint of horizontal transport from t along the
straight segment from a(t) to b. Existence, uniqueness (reversal), and
phase covariance of this transport are analytic inputs. For the inverse
we only need transitivity in each fiber, freeness at the center, and a
single zero downstairs. We prove unique coordinates without choosing
representatives globally. No smoothness theorem is claimed here. -/
theorem radialCoordinates (π : C → D) (a : C → B) (segment : C → B → C)
    (rotate : Phase → C → C) (zero : B) (t₀ : C)
    (over : ∀ x, ∃ t, π t = x)
    (fiber : ∀ s t, π s = π t → ∃ g, rotate g s = t)
    (phase : ∀ g t, π (rotate g t) = π t)
    (free : ∀ g, rotate g t₀ = t₀ → ∀ t, rotate g t = t)
    (start : a t₀ = zero)
    (center : ∀ t, a t = zero → π t = π t₀)
    (ends : ∀ t b, a (segment t b) = b)
    (reverse : ∀ t b, segment (segment t b) (a t) = t)
    (inward : ∀ g t, segment (rotate g t) zero = rotate g (segment t zero)) :
    ∀ x, ∃ b, π (segment t₀ b) = x ∧ ∀ c, π (segment t₀ c) = x → c = b := by
  intro x
  obtain ⟨t,ht⟩ := over x
  obtain ⟨g,hg⟩ := fiber _ _ (center _ (ends t zero))
  let b := a (rotate g t)
  have lift : segment t₀ b = rotate g t := by
    have h := reverse (rotate g t) zero
    rw [inward, hg] at h
    exact h
  have hx : π (segment t₀ b) = x := by rw [lift, phase, ht]
  refine ⟨b, hx, ?_⟩
  intro c hc
  obtain ⟨k,hk⟩ := fiber _ _ (hc.trans hx.symm)
  have atZero (v : B) : segment (segment t₀ v) zero = t₀ := by
    rw [← start, reverse]
  have fixed := congrArg (fun y => segment y zero) hk
  rw [inward, atZero, atZero] at fixed
  rw [free k fixed] at hk
  exact (ends t₀ c).symm.trans ((congrArg a hk).trans (ends t₀ b))

/-- Normalized symmetries intertwine outward radial lift with their
action on B. ODE uniqueness gives the covariance premise. -/
theorem radialEquivariant (π : C → D) (segment : C → B → C) (t₀ : C)
    (h : C → C) (k : B → B) (d : D → D) (fix : h t₀ = t₀)
    (proj : ∀ t, π (h t) = d (π t))
    (covariant : ∀ t b, h (segment t b) = segment (h t) (k b)) :
    ∀ b, d (π (segment t₀ b)) = π (segment t₀ (k b)) := by
  intro b
  rw [← proj, covariant, fix]

end Radial

#print axioms adjBound
#print axioms singular
#print axioms middleBound
#print axioms extremal
#print axioms horizontal
#print axioms vertical
#print axioms diskComplete
#print axioms radialCoordinates
#print axioms radialEquivariant

end Analytic
