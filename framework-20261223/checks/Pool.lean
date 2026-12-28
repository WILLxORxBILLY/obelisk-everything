import Mathlib
/-! # Pooled counts: one pool is blind, two are not

Agent-written, Dec 26, 2026. Lean 4.15.0, Mathlib v4.15.0.

A turn (chain step 25) is the pool `1 + J`: one history does nothing, one makes the move `J`, and
`J² = −1`. The pool with counts (p, q) is `p + q J`. Words are elements of a ring of operators acting
on states. "Other" words anticommute. A word acts on each cell separately, so it never changes the
entropy of a cut; that fact is used in the prose, not proved here. -/
namespace Pool

section ring
variable {R : Type*} [Ring R]

/-- The pool with counts `p`, `q`. -/
def pool (p q : ℤ) (J : R) : R := (p : R) + (q : R) * J

/-- Two pools with real counts and the same move multiply as Gaussian integers. -/
theorem pool_mul (J : R) (hJ : J * J = -1) (p q r s : ℤ) :
    pool p q J * pool r s J = pool (p * r - q * s) (p * s + q * r) J := by
  have c1 : (r : R) * J = J * (r : R) := (Int.cast_commute r J).eq
  have c2 : (s : R) * J = J * (s : R) := (Int.cast_commute s J).eq
  have e : (q : R) * J * ((s : R) * J) = -((q : R) * (s : R)) := by
    calc (q : R) * J * ((s : R) * J) = (q : R) * (J * (s : R)) * J := by noncomm_ring
      _ = (q : R) * ((s : R) * J) * J := by rw [c2]
      _ = (q : R) * (s : R) * (J * J) := by noncomm_ring
      _ = _ := by rw [hJ]; noncomm_ring
  have e2 : (q : R) * J * (r : R) = (q : R) * (r : R) * J := by
    rw [mul_assoc, ← c1, ← mul_assoc]
  unfold pool
  push_cast
  rw [add_mul, mul_add, mul_add, e, e2]
  noncomm_ring

/-- A word that is other to the move turns the pool into its mirror. -/
theorem other_mirrors (J X : R) (h : X * J = -(J * X)) (p q : ℤ) :
    pool p q J * X = X * pool p (-q) J := by
  have c : (q : R) * X = X * (q : R) := (Int.cast_commute q X).eq
  have cp : (p : R) * X = X * (p : R) := (Int.cast_commute p X).eq
  unfold pool
  push_cast
  rw [add_mul, mul_add, cp]
  congr 1
  calc (q : R) * J * X = (q : R) * (J * X) := mul_assoc _ _ _
    _ = (q : R) * -(X * J) := by rw [h, neg_neg]
    _ = -((q : R) * X * J) := by rw [mul_neg, mul_assoc]
    _ = -(X * (q : R) * J) := by rw [c]
    _ = _ := by rw [neg_mul, mul_neg, mul_assoc]

/-- **The turn is its own mirror, up to a word.** `1 + J = J (1 − J)`. -/
theorem turn_is_its_own_mirror (J : R) (hJ : J * J = -1) : pool 1 1 J = J * pool 1 (-1) J := by
  unfold pool
  push_cast
  rw [mul_add, mul_one, neg_one_mul, mul_neg, hJ, one_mul]
  abel

/-- **What a shared question does to two (2,1) pools.** Read `z` as a word with `z² = 1` that is silent
to `J` (the identity itself needs only `J² = −1`). In the block where `z = 1` the pools add up to
`3 + 4 J`. Where `z = −1` they cancel to `5`. -/
theorem two_pools (J z : R) (hJ : J * J = -1) :
    pool 2 1 (z * J) * pool 2 1 J = 4 - z + 2 * (1 + z) * J := by
  unfold pool
  push_cast
  have e : z * J * J = -z := by rw [mul_assoc, hJ, mul_neg, mul_one]
  rw [one_mul, one_mul, add_mul, mul_add, mul_add, e]
  have t : z * J * 2 = 2 * (z * J) := by rw [mul_two, two_mul]
  have f : (2 : R) * 2 = 4 := by norm_num
  rw [t, f]
  noncomm_ring

/-- the block `z = 1` -/
theorem block_plus (J : R) (hJ : J * J = -1) : pool 2 1 J * pool 2 1 J = pool 3 4 J := by
  rw [pool_mul J hJ]; norm_num

/-- the block `z = −1` -/
theorem block_minus (J : R) (hJ : J * J = -1) : pool 2 (-1) J * pool 2 1 J = pool 5 0 J := by
  rw [pool_mul J hJ]; norm_num
end ring

section state
variable {R M : Type*} [Ring R] [AddCommGroup M] [Module R M]

/-- **One pool is blind.** Let `s` be a word that fixes the state and is other to `J`. Let `X` be any
word other to `J`, for example one that flips a shared question. After one pool with any counts, the
two states `ψ` and `X ψ` still differ only by the word `X s`. So every cut has the same entropy for
both. -/
theorem one_pool_is_blind (J X s : R) (hX : X * J = -(J * X)) (hs : s * J = -(J * s))
    (p q : ℤ) (ψ : M) (hψ : s • ψ = ψ) :
    pool p q J • (X • ψ) = (X * s) • (pool p q J • ψ) := by
  have h1 := other_mirrors J X hX p q
  have h2 := other_mirrors J s hs p (-q)
  rw [neg_neg] at h2
  calc pool p q J • (X • ψ) = (pool p q J * X) • ψ := (mul_smul _ _ _).symm
    _ = (X * pool p (-q) J) • (s • ψ) := by rw [h1, hψ]
    _ = (X * (pool p (-q) J * s)) • ψ := by rw [← mul_smul, mul_assoc]
    _ = (X * (s * pool p q J)) • ψ := by rw [h2]
    _ = _ := by rw [← mul_assoc, mul_smul]

/-- If `X` is silent to `J`, the two states differ by the word `X`. -/
theorem one_pool_silent (J X : R) (hX : X * J = J * X) (p q : ℤ) (ψ : M) :
    pool p q J • (X • ψ) = X • (pool p q J • ψ) := by
  have : pool p q J * X = X * pool p q J := by
    unfold pool
    rw [add_mul, mul_add, (Int.cast_commute p X).eq, mul_assoc, ← hX, ← mul_assoc,
      (Int.cast_commute q X).eq, mul_assoc]
  rw [← mul_smul, this, mul_smul]
end state

end Pool

#print axioms Pool.pool_mul
#print axioms Pool.other_mirrors
#print axioms Pool.turn_is_its_own_mirror
#print axioms Pool.two_pools
#print axioms Pool.block_plus
#print axioms Pool.block_minus
#print axioms Pool.one_pool_is_blind
#print axioms Pool.one_pool_silent
