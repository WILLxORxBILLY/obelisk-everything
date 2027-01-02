import Obelisk.Distinctions
/-! Exact links between Obelisk's own definitions and published formulas of Turok and coauthors.
Lean 4.36.0 core only; `Obelisk.Distinctions` is compiled unchanged from the v6 core. -/
namespace TurokBridge
open Lean.Grind Obelisk.Distinctions Obelisk.ExteriorField

/-! ## A. The Boyle–Turok scale-factor equation (arXiv:2109.06204, eq. 3)
A point of the line is `a/a₀ = u/v`. `quartic` is the general right-hand side of the Friedmann
equation: c0 radiation, c1 dust, c2 curvature, c3 domain walls, c4 vacuum energy. -/
section A
variable {α : Type} [CommRing α]
def quartic (c0 c1 c2 c3 c4 : α) (p : Port α) : α :=
  c0*p.v^4 + c1*p.u*p.v^3 + c2*p.u^2*p.v^2 + c3*p.u^3*p.v + c4*p.u^4
end A

/-- Invariance under both exchanges holds exactly when there is no dust, no walls, and
radiation and vacuum energy have equal weight (that is, `a` is measured from their equality). -/
theorem both_exchanges_iff (c0 c1 c2 c3 c4 : Rat) :
    (∀ p : Port Rat, quartic c0 c1 c2 c3 c4 (exchBoth p) = quartic c0 c1 c2 c3 c4 p ∧
      quartic c0 c1 c2 c3 c4 (exchIs p) = quartic c0 c1 c2 c3 c4 p) ↔
    c1 = 0 ∧ c3 = 0 ∧ c0 = c4 := by
  constructor
  · intro h
    have h1 := (h ⟨1, 1⟩).1
    have h2 := (h ⟨1, 2⟩).1
    have h3 := (h ⟨1, 0⟩).2
    simp only [quartic, exchBoth, exchIs] at h1 h2 h3
    refine ⟨?_, ?_, ?_⟩ <;> grind
  · rintro ⟨rfl, rfl, rfl⟩ p
    simp only [quartic, exchBoth, exchIs]
    constructor <;> grind

/-- The mirror alone excludes exactly the odd terms, dust and walls. -/
theorem mirror_iff (c0 c1 c2 c3 c4 : Rat) :
    (∀ p : Port Rat, quartic c0 c1 c2 c3 c4 (exchBoth p) = quartic c0 c1 c2 c3 c4 p) ↔
    c1 = 0 ∧ c3 = 0 := by
  constructor
  · intro h
    have h1 := h ⟨1, 1⟩
    have h2 := h ⟨1, 2⟩
    simp only [quartic, exchBoth] at h1 h2
    constructor <;> grind
  · rintro ⟨rfl, rfl⟩ p
    simp only [quartic, exchBoth]; grind

section A2
variable {α : Type} [CommRing α]
/-- The equation is Obelisk's unit squared minus a multiple of the question `is / is not` squared. -/
theorem friedmann_in_obelisk_forms (c : α) (w : Port α) :
    quartic 1 0 (-2*c) 0 1 w = unit w ^ 2 - 2*(1+c) * form (isPair : Excitation α) w ^ 2 := by
  rw [unit_eq, form_isPair]; simp only [quartic]; grind
/-- Critical positive curvature (the static universe) is the square of the question `both / neither`. -/
theorem static_universe_is_both (w : Port α) :
    quartic 1 0 (-2) 0 1 w = form (bothPair : Excitation α) w ^ 2 := by
  rw [form_bothPair]; simp only [quartic]; grind
/-- The opposite critical curvature is the square of the unit. -/
theorem opposite_critical_is_unit (w : Port α) :
    quartic 1 0 2 0 1 w = unit w ^ 2 := by
  rw [unit_eq]; simp only [quartic]; grind
end A2

/-! ## B. Ghost parity and the Krein Born rule (arXiv:2607.00096, eqs. 1, 6, 14) -/
structure M (α : Type) where
  (a b c d : α)
section B
variable {α : Type} [CommRing α]
def mul (A B : M α) : M α := ⟨A.a*B.a+A.b*B.c, A.a*B.b+A.b*B.d, A.c*B.a+A.d*B.c, A.c*B.b+A.d*B.d⟩
def tp (A : M α) : M α := ⟨A.a, A.c, A.b, A.d⟩
def tr (A : M α) : α := A.a + A.d
def I : M α := ⟨1,0,0,1⟩
def X : M α := ⟨0,1,1,0⟩
def Z : M α := ⟨1,0,0,-1⟩
def XZ : M α := ⟨0,-1,1,0⟩
/-- The amount of each word in an operator: A = pI + qX + rZ + sXZ. -/
def ofWords (p q r s : α) : M α := ⟨p+r, q-s, q+s, p-r⟩
/-- `tr(A†A)` with the Krein adjoint for the Gram matrix X: a word counts with a plus sign when
it is silent to ghost parity X, and with a minus sign when it is other to it. -/
theorem krein_born_X (p q r s : α) :
    tr (mul (mul X (mul (tp (ofWords p q r s)) X)) (ofWords p q r s))
      = 2*(p^2 + q^2 - r^2 - s^2) := by
  simp only [tr, mul, tp, X, ofWords]; grind
theorem krein_born_Z (p q r s : α) :
    tr (mul (mul Z (mul (tp (ofWords p q r s)) Z)) (ofWords p q r s))
      = 2*(p^2 - q^2 + r^2 - s^2) := by
  simp only [tr, mul, tp, Z, ofWords]; grind
/-- The ordinary Hilbert-space rule: all plus. -/
theorem born_I (p q r s : α) :
    tr (mul (mul I (mul (tp (ofWords p q r s)) I)) (ofWords p q r s))
      = 2*(p^2 + q^2 + r^2 + s^2) := by
  simp only [tr, mul, tp, I, ofWords]; grind
end B

/-- GF(2) comparison of charges (x, z), as in Obelisk. -/
def B2 (u v : Bool × Bool) : Bool := (u.1 && v.2) ^^ (u.2 && v.1)
/-- The four signs of `krein_born_X`, `krein_born_Z`, read off the comparison with ghost parity. -/
theorem signs_are_comparison :
    [(false,false),(true,false),(false,true),(true,true)].map (B2 (true,false)) = [false,false,true,true] ∧
    [(false,false),(true,false),(false,true),(true,true)].map (B2 (false,true)) = [false,true,false,true] := by
  decide

/-- Every ghost parity for the Gram matrix X: an involution κ with Xκ symmetric and positive
is `[[0,b],[c,0]]` with `b c = 1`, `c > 0`. -/
theorem ghost_parity_family (k : M Rat)
    (h2 : mul k k = I) (hs : (mul X k).b = (mul X k).c) (hp : 0 < (mul X k).a) :
    k.a = 0 ∧ k.d = 0 ∧ k.b * k.c = 1 ∧ 0 < k.c := by
  obtain ⟨a, b, c, d⟩ := k
  simp only [mul, X, I, M.mk.injEq] at *
  have hc : 0 < c := by grind
  have hc0 : c ≠ 0 := by grind
  have had : a = d := by grind
  subst had
  have h3 : c * (a + a) = 0 := by grind
  have h4 : a + a = 0 := by
    rcases Rat.mul_eq_zero.mp h3 with h | h
    · exact absurd h hc0
    · exact h
  have ha : a = 0 := by grind
  subst ha
  refine ⟨rfl, rfl, by grind, hc⟩

/-- Asking also for symmetry under the swap Ω ↔ Υ leaves exactly one: the swap itself. -/
theorem ghost_parity_unique (k : M Rat)
    (h2 : mul k k = I) (hs : (mul X k).b = (mul X k).c) (hp : 0 < (mul X k).a)
    (hsw : mul (mul X k) X = k) : k = X := by
  have ⟨ha, hd, hbc, hc⟩ := ghost_parity_family k h2 hs hp
  obtain ⟨a, b, c, d⟩ := k
  simp only [mul, X, M.mk.injEq] at *
  have hb : b = c := by grind
  subst hb
  have h5 : (b - 1) * (b + 1) = 0 := by grind
  have h6 : b = 1 := by
    rcases Rat.mul_eq_zero.mp h5 with h | h <;> grind
  subst h6; subst ha; subst hd; exact ⟨rfl, rfl, rfl, rfl⟩

/-- Ghost parities combine by Obelisk's crossing rule `2x − y`. With κ_x = [[0, t^(-x)],[t^x, 0]],
written with `b = t^(-x)`, `b' = t^x`, `b b' = 1`: κ_x κ_y κ_x has entries `b² c'`, `b'² c`. -/
theorem ghost_parity_crossing (b b' c c' : Rat) :
    mul (mul ⟨0,b,b',0⟩ ⟨0,c,c',0⟩) ⟨0,b,b',0⟩ = (⟨0, b^2*c', b'^2*c, 0⟩ : M Rat) := by
  simp only [mul, M.mk.injEq]; grind

/-! ## C. The mirror for spinors (arXiv:2208.10396, eqs. 1, 3, 7) -/
/-- Complex numbers with whole-number parts. -/
structure C where
  (re im : Int)
def cm (x y : C) : C := ⟨x.re*y.re - x.im*y.im, x.re*y.im + x.im*y.re⟩
def ca (x y : C) : C := ⟨x.re+y.re, x.im+y.im⟩
def cj (x : C) : C := ⟨x.re, -x.im⟩
/-- `J φ = (n·σ) ε φ*` with n·σ = [[n0+n3, n1−i n2],[n1+i n2, n0−n3]], ε = [[0,1],[−1,0]]. -/
def J (n0 n1 n2 n3 : Int) (f : C × C) : C × C :=
  let e : C × C := (cj f.2, ⟨-(cj f.1).re, -(cj f.1).im⟩)
  (ca (cm ⟨n0+n3,0⟩ e.1) (cm ⟨n1,-n2⟩ e.2), ca (cm ⟨n1,n2⟩ e.1) (cm ⟨n0-n3,0⟩ e.2))
/-- Reflecting twice multiplies by −n²: −1 at the bang (n = (1,0,0,0)), +1 at a wall. -/
theorem mirror_twice (n0 n1 n2 n3 : Int) (f : C × C) :
    J n0 n1 n2 n3 (J n0 n1 n2 n3 f) =
      (⟨-(n0^2-n1^2-n2^2-n3^2)*f.1.re, -(n0^2-n1^2-n2^2-n3^2)*f.1.im⟩,
       ⟨-(n0^2-n1^2-n2^2-n3^2)*f.2.re, -(n0^2-n1^2-n2^2-n3^2)*f.2.im⟩) := by
  obtain ⟨⟨a,b⟩,⟨c,d⟩⟩ := f
  simp only [J, cj, cm, ca, Prod.mk.injEq, C.mk.injEq]
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> grind
/-- So at the bang no nonzero spinor equals its own mirror image. -/
theorem no_self_mirror_at_bang (f : C × C) (h : J 1 0 0 0 f = f) :
    f = (⟨0,0⟩,⟨0,0⟩) := by
  obtain ⟨⟨a,b⟩,⟨c,d⟩⟩ := f
  simp only [J, cj, cm, ca, Prod.mk.injEq, C.mk.injEq] at *
  omega

/-! ## D. The anomaly count (arXiv:2110.06258, eqs. 13, 16, 17) -/
theorem anomaly_count (n0 nh n1 nz : Int) :
    (n0 - 2*nh + 2*n1 + 2*nz = 0 ∧ 2*n0 + 11*nh + 124*n1 - 56*nz = 0 ∧ n0 + 3*nh + 12*n1 - 8*nz = 0)
      ↔ (n0 = 0 ∧ nh = 4*n1 ∧ nz = 3*n1) := by omega
end TurokBridge
#print axioms TurokBridge.both_exchanges_iff
#print axioms TurokBridge.mirror_iff
#print axioms TurokBridge.friedmann_in_obelisk_forms
#print axioms TurokBridge.static_universe_is_both
#print axioms TurokBridge.opposite_critical_is_unit
#print axioms TurokBridge.krein_born_X
#print axioms TurokBridge.krein_born_Z
#print axioms TurokBridge.born_I
#print axioms TurokBridge.signs_are_comparison
#print axioms TurokBridge.ghost_parity_family
#print axioms TurokBridge.ghost_parity_unique
#print axioms TurokBridge.ghost_parity_crossing
#print axioms TurokBridge.mirror_twice
#print axioms TurokBridge.no_self_mirror_at_bang
#print axioms TurokBridge.anomaly_count
