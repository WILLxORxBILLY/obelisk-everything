import ObeliskV6.Bridges.HermitianBoundary

/-! The choice of a rational Hermitian basis fixes the scalar representation of the unary exchange. -/

/-!
P5 after the signed two-point action. Over the background rationals, the
commutant of J = XZ on a *coefficient* copy is exactly the Gaussian field.
Using these coefficients in both slots makes i central. The original J on
the two slots is not central. Extending scalars this way is a construction.
-/
namespace OneLaw.Scalar

open ObeliskV6.Forms.HarmonicQuadruple
open ObeliskV6.Forms.Gauss
open ObeliskV6.Forms.Hermitian
open ObeliskV6.Bridges.HermitianBoundary

def J : M2 Rat := toRat (X.mul Z)

theorem square : J.mul J = (M2.one : M2 Rat).neg := by decide +kernel

theorem noncentral : J.mul (toRat X) ≠ (toRat X).mul J := by decide +kernel

/-- Matrix of a + bi acting on rational coefficients by aI + bJ. -/
def coeff (q : GQ) : M2 Rat := ⟨q.re, -q.im, q.im, q.re⟩

theorem unit : coeff 1 = M2.one := by decide
theorem imaginary : coeff GQ.I = J := by decide

theorem faithful (p q : GQ) (h : coeff p = coeff q) : p = q :=
  GQ.ext (congrArg M2.a h) (congrArg M2.c h)

theorem addition (p q : GQ) :
    coeff (p + q) = ⟨(coeff p).a + (coeff q).a, (coeff p).b + (coeff q).b,
                      (coeff p).c + (coeff q).c, (coeff p).d + (coeff q).d⟩ := by
  simp only [coeff, GQ.add_re, GQ.add_im, M2.mk.injEq]
  grind

theorem product (p q : GQ) : coeff (p * q) = (coeff p).mul (coeff q) := by
  simp only [coeff, GQ.mul_re, GQ.mul_im, M2.mul, M2.mk.injEq]
  grind

theorem inverse (q : GQ) (hq : q ≠ 0) : (coeff q).mul (coeff q⁻¹) = M2.one := by
  rw [← product, Lean.Grind.Field.mul_inv_cancel hq, unit]

theorem conjugate (q : GQ) : coeff (GQ.conj q) = (coeff q).tr := by
  simp only [coeff, GQ.conj_re, GQ.conj_im, M2.tr, M2.mk.injEq]
  grind

theorem commutant (A : M2 Rat) : A.mul J = J.mul A ↔ ∃ q : GQ, A = coeff q := by
  constructor
  · intro h
    refine ⟨⟨A.a, A.c⟩, ?_⟩
    have j : J = ⟨0, -1, 1, 0⟩ := by decide
    cases A
    simp only [j, M2.mul, M2.mk.injEq, coeff] at *
    grind
  · rintro ⟨q, rfl⟩
    rw [← imaginary, ← product, ← product, Lean.Grind.CommRing.mul_comm]

/-- Recover the Gaussian coordinate of the coefficient matrix J. -/
def i : GQ := ⟨J.a, J.c⟩
theorem i_eq : i = GQ.I := by decide

/-- A scalar acts on each of the two slots, commuting with every slot matrix. -/
def scalar (q : GQ) : MC := ⟨q, 0, 0, q⟩

theorem central (q : GQ) (M : MC) :
    (scalar q).mul M = smulM q M ∧ M.mul (scalar q) = smulM q M := by
  simp only [scalar, M2.mul, smulM, M2.mk.injEq]
  grind

def lift (M : M2 Int) : MC :=
  ⟨rq (toRat M).a, rq (toRat M).b, rq (toRat M).c, rq (toRat M).d⟩

def third : MC := (scalar i).mul ((lift X).mul (lift Z))

theorem third_eq : third = Yc := by
  rw [third, i_eq, (central _ _).1, show lift X = Xc by decide, show lift Z = Zc by decide]
  exact pauli_relations.2.2.2.2.2.2.2.symm

theorem third_square : third.mul third = Ic := by rw [third_eq]; exact pauli_relations.2.1

/-- Reassemble the remainder using only the lifted pair and their coefficient action. -/
def remainder (x y z h : Rat) : MC :=
  let entry (f : MC → GQ) :=
    rq ((1 - h) / 2) * f Ic + rq (x / 2) * f (lift X) +
      rq (y / 2) * f third + rq (z / 2) * f (lift Z)
  ⟨entry M2.a, entry M2.b, entry M2.c, entry M2.d⟩

theorem remainder_eq (x y z h : Rat) : remainder x y z h = remainderH x y z h := by
  unfold remainder
  rw [third_eq, show lift X = Xc by decide, show lift Z = Zc by decide]
  exact (herm_eq _ _ _ _).symm

theorem determinant (x y z h : Rat) :
    detM (remainder x y z h) = rq (((1 - h) * (1 - h) - x*x - y*y - z*z) / 4) := by
  rw [remainder_eq, four_det]

theorem inverse_witness :
    i ≠ 0 ∧ coeff i = J ∧ J.mul (coeff i⁻¹) = M2.one := by
  have nz : i ≠ 0 := by decide +kernel
  have eq : coeff i = J := by rw [i_eq, imaginary]
  exact ⟨nz,eq,eq ▸ inverse i nz⟩

end OneLaw.Scalar
