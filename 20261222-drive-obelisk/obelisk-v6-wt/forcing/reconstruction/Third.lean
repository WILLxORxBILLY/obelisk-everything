import Mathlib.Algebra.Star.Basic

/-!
A third sharp observable is equivalent to a commuting orthogonal complex
structure. The argument works in any unital star ring. For operators on a
real inner product space, star is adjoint and star J * J = 1 is isometry.
The ordered pair is fixed. Its existence alone does not supply a third.
-/
namespace Forcing.Reconstruction.Third

variable {A : Type*} [Ring A] [StarRing A] {Z X Y J : A}

structure Pair (Z X : A) : Prop where
  zstar : star Z = Z
  xstar : star X = X
  zsq : Z * Z = 1
  xsq : X * X = 1
  zx : Z * X = -(X * Z)

/-- The conditions on the additional observable, for a fixed pair. -/
structure Sharp (Z X Y : A) : Prop where
  self : star Y = Y
  sq : Y * Y = 1
  zy : Z * Y = -(Y * Z)
  xy : X * Y = -(Y * X)

structure ComplexOn (Z X J : A) : Prop where
  sq : J * J = -1
  iso : star J * J = 1
  zj : Z * J = J * Z
  xj : X * J = J * X

def volume (Z X Y : A) := Z * X * Y
def recover (Z X J : A) := -(Z * X * J)

omit [StarRing A] in
private lemma reverse_sign {a b : A} (h : a * b = -(b * a)) : b * a = -(a * b) := by
  rw [h, neg_neg]

omit [StarRing A] in
private lemma two_signs {a b c : A} (h : a * c = -(c * a)) (k : b * c = -(c * b)) :
    a * b * c = c * (a * b) := by
  rw [mul_assoc, k, mul_neg, ← mul_assoc, h, neg_mul, neg_neg, mul_assoc]

omit [StarRing A] in
private lemma square_product {a b : A} (h : a * b = b * a) :
    a * b * (a * b) = a * a * (b * b) := by
  rw [← mul_assoc, mul_assoc a b a, ← h, ← mul_assoc, mul_assoc]

private lemma Pair.skew (p : Pair Z X) : star (Z * X) = -(Z * X) := by
  rw [star_mul, p.zstar, p.xstar, reverse_sign p.zx]

private lemma Pair.sq (p : Pair Z X) : Z * X * (Z * X) = -1 := by
  rw [← mul_assoc, mul_assoc Z X Z, reverse_sign p.zx, mul_neg, neg_mul,
    ← mul_assoc, p.zsq, one_mul, p.xsq]

private lemma Pair.left (p : Pair Z X) : Z * X * Z = -(Z * (Z * X)) := by
  rw [mul_assoc, reverse_sign p.zx, mul_neg]

private lemma Pair.right (p : Pair Z X) : Z * X * X = -(X * (Z * X)) := by
  rw [← mul_assoc X Z X, reverse_sign p.zx, neg_mul, neg_neg]

theorem ComplexOn.skew (h : ComplexOn Z X J) : star J = -J := by
  calc
    star J = star J * (J * (-J)) := by rw [mul_neg, h.sq, neg_neg, mul_one]
    _ = -J := by rw [← mul_assoc, h.iso, one_mul]

theorem ComplexOn.orthogonal (h : ComplexOn Z X J) : J * star J = 1 := by
  rw [h.skew, mul_neg, h.sq, neg_neg]

theorem commutes_third (h : Sharp Z X Y) : volume Z X Y * Y = Y * volume Z X Y := by
  unfold volume
  rw [← mul_assoc Y (Z * X), ← two_signs h.zy h.xy]

theorem forward (p : Pair Z X) (h : Sharp Z X Y) : ComplexOn Z X (volume Z X Y) := by
  have c := two_signs h.zy h.xy
  have sq : volume Z X Y * volume Z X Y = -1 := by
    rw [volume, square_product c, p.sq, h.sq, mul_one]
  have skew : star (volume Z X Y) = -volume Z X Y := by
    rw [volume, star_mul, p.skew, h.self, mul_neg, ← c]
  exact ⟨sq, by rw [skew, neg_mul, sq, neg_neg],
    (two_signs p.left (reverse_sign h.zy)).symm,
    (two_signs p.right (reverse_sign h.xy)).symm⟩

theorem backward (p : Pair Z X) (h : ComplexOn Z X J) : Sharp Z X (recover Z X J) := by
  have c : Z * X * J = J * (Z * X) := by
    rw [mul_assoc, h.xj, ← mul_assoc, h.zj, mul_assoc]
  unfold recover
  constructor
  · rw [star_neg, star_mul, h.skew, p.skew, neg_mul_neg, ← c]
  · rw [neg_mul_neg, square_product c, p.sq, h.sq, neg_mul_neg, one_mul]
  · rw [mul_neg, neg_mul, neg_neg, mul_assoc (Z * X) J Z, ← h.zj,
      ← mul_assoc (Z * X), p.left, neg_mul, mul_assoc Z (Z * X)]
  · rw [mul_neg, neg_mul, neg_neg, mul_assoc (Z * X) J X, ← h.xj,
      ← mul_assoc (Z * X), p.right, neg_mul, mul_assoc X (Z * X)]

theorem recover_volume (p : Pair Z X) (y : A) : recover Z X (volume Z X y) = y := by
  rw [recover, volume, ← mul_assoc, p.sq, neg_mul, one_mul, neg_neg]

theorem volume_recover (p : Pair Z X) (j : A) : volume Z X (recover Z X j) = j := by
  rw [volume, recover, mul_neg, ← mul_assoc, p.sq, neg_mul, one_mul, neg_neg]

theorem unique (p : Pair Z X) (h : ComplexOn Z X J) :
    ∃! y, Sharp Z X y ∧ volume Z X y = J := by
  refine ⟨recover Z X J, ⟨backward p h, volume_recover p J⟩, ?_⟩
  rintro y ⟨_,rfl⟩
  exact (recover_volume p y).symm

#print axioms forward
#print axioms commutes_third
#print axioms ComplexOn.skew
#print axioms ComplexOn.orthogonal
#print axioms backward
#print axioms recover_volume
#print axioms volume_recover
#print axioms unique

end Forcing.Reconstruction.Third
