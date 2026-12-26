/-! No value assignment on signed words (framework session, Dec 26). Written by the nested Pusey
research session (`related/PUSEY.md`, §2.1) and rechecked here. Hypotheses: an associative product,
a central sign, two pairs (A₁,B₁), (A₂,B₂), other within each pair (order gives the sign) and silent
across pairs. No squares, no phases, no matrices, no choice of central-sign type are used. -/
structure Words (E : Type) where
  mul : E → E → E
  neg : E → E
  assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  neg_mul : ∀ a b, mul (neg a) b = neg (mul a b)
  mul_neg : ∀ a b, mul a (neg b) = neg (mul a b)

variable {E : Type} (W : Words E)

/-- The one identity: (A₁A₂)(B₁B₂) = −(A₁B₂)(B₁A₂). It needs only that A₂,B₂ are other,
and that B₁ is silent to A₂ and B₂. -/
theorem one_identity (A₁ A₂ B₁ B₂ : E)
    (h2 : W.mul A₂ B₂ = W.neg (W.mul B₂ A₂))
    (c21 : W.mul A₂ B₁ = W.mul B₁ A₂) (cBB : W.mul B₁ B₂ = W.mul B₂ B₁) :
    W.mul (W.mul A₁ A₂) (W.mul B₁ B₂) = W.neg (W.mul (W.mul A₁ B₂) (W.mul B₁ A₂)) := by
  have e1 : W.mul A₂ (W.mul B₁ B₂) = W.neg (W.mul B₂ (W.mul B₁ A₂)) := by
    rw [← W.assoc, c21, W.assoc, h2, W.mul_neg, ← W.assoc, cBB, W.assoc]
  rw [W.assoc, e1, W.mul_neg, W.assoc]

/-- The nine-word square has no values: any map that flips with the sign, is never zero, and
multiplies on words that are silent to each other, is impossible. -/
theorem no_values (A₁ A₂ B₁ B₂ : E)
    (h1 : W.mul A₁ B₁ = W.neg (W.mul B₁ A₁)) (h2 : W.mul A₂ B₂ = W.neg (W.mul B₂ A₂))
    (cAA : W.mul A₁ A₂ = W.mul A₂ A₁) (cBB : W.mul B₁ B₂ = W.mul B₂ B₁)
    (c12 : W.mul A₁ B₂ = W.mul B₂ A₁) (c21 : W.mul A₂ B₁ = W.mul B₁ A₂)
    (nn : ∀ a, W.neg (W.neg a) = a)
    (v : E → Int) (vneg : ∀ g, v (W.neg g) = - v g) (v0 : ∀ g, v g ≠ 0)
    (vmul : ∀ g h, W.mul g h = W.mul h g → v (W.mul g h) = v g * v h) : False := by
  have key := one_identity W A₁ A₂ B₁ B₂ h2 c21 cBB
  have key' : W.mul (W.mul B₁ B₂) (W.mul A₁ A₂) = W.neg (W.mul (W.mul B₁ A₂) (W.mul A₁ B₂)) := by
    refine one_identity W B₁ B₂ A₁ A₂ ?_ c12.symm cAA
    rw [h2, nn]
  have x1 : W.mul (W.mul A₁ B₂) (W.mul B₁ A₂) = W.mul (W.mul B₁ A₂) (W.mul A₁ B₂) := by
    have l : W.mul (W.mul A₁ B₂) (W.mul B₁ A₂) = W.mul (W.mul A₁ B₁) (W.mul B₂ A₂) := by
      rw [W.assoc, ← W.assoc B₂, ← cBB, W.assoc B₁, ← W.assoc]
    have r : W.mul (W.mul B₁ A₂) (W.mul A₁ B₂) = W.mul (W.mul B₁ A₁) (W.mul A₂ B₂) := by
      rw [W.assoc, ← W.assoc A₂, ← cAA, W.assoc A₁, ← W.assoc]
    rw [l, r, h1, h2, W.neg_mul, W.mul_neg]
  have x2 : W.mul (W.mul A₁ A₂) (W.mul B₁ B₂) = W.mul (W.mul B₁ B₂) (W.mul A₁ A₂) := by
    rw [key, key', x1]
  have a := vmul _ _ x2
  have b := vmul _ _ x1
  rw [key, vneg, b, vmul _ _ c12, vmul _ _ c21.symm, vmul _ _ cAA, vmul _ _ cBB] at a
  have e : v A₁ * v A₂ * (v B₁ * v B₂) = v A₁ * v B₂ * (v B₁ * v A₂) := by
    simp only [Int.mul_comm, Int.mul_left_comm, Int.mul_assoc]
  rw [e] at a
  have nz : v A₁ * v B₂ * (v B₁ * v A₂) ≠ 0 :=
    Int.mul_ne_zero (Int.mul_ne_zero (v0 _) (v0 _)) (Int.mul_ne_zero (v0 _) (v0 _))
  omega

#print axioms one_identity
#print axioms no_values
