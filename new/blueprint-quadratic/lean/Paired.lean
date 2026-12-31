import Quotient
namespace Blueprint18.Paired
set_option autoImplicit false
variable {I V : Type} {add : V → V → V} {g : V → V → Bool} {c : V}

theorem both (F : Chart I add g c) (x y p : V)
    (projected : ∀ v, F.atBit v p = (F.atBit v x && F.atBit v y)) (v : I) :
    (F.atBit v x && F.atBit v p) = F.atBit v p ∧
    (F.atBit v x && F.atBit v (add y p)) = false := by
  rw [F.linear, projected]
  exact (by decide : ∀ a b : Bool, (a && (a && b)) = (a && b) ∧
    (a && (b ^^ (a && b))) = false) _ _

theorem freeRead (F : Chart I add g c) (x y z : V) (t : Bool)
    (known : ∀ v, (F.atBit v x && F.atBit v z) = (t && F.atBit v z)) :
    cubic F x y z = (t && g y z) := by
  unfold cubic
  rw [← F.gram y z]
  suffices h : ∀ vs, tally vs (fun i => F.atBit i x && F.atBit i y && F.atBit i z)
        = (t && tally vs (fun i => F.atBit i y && F.atBit i z)) from h _
  intro vs
  induction vs with
  | nil => simp [tally]
  | cons i is ih =>
    simp only [tally,List.foldr_cons] at *
    rw [ih]
    exact (by decide : ∀ a b c t d : Bool, (a && c) = (t && c) →
      ((a && b && c) ^^ (t && d)) = (t && ((b && c) ^^ d))) _ _ _ _ _ (known i)

theorem doubleBound (i : Nat) : i + i ≤ 2^i := by
  induction i with
  | zero => decide
  | succ i ih =>
    rw [Nat.pow_succ]
    cases i
    · decide
    · omega

theorem lossHalf (i j : Nat) : j * (2^i - 1) + j * (2^i - 1) ≤ 2^(i+j) - 1 := by
  by_cases h : j = 0
  · simp [h]
  have hh := Nat.mul_le_mul_right (2^i) (doubleBound j)
  rw [Nat.add_mul, Nat.mul_comm (2^j)] at hh
  rw [Nat.mul_sub, Nat.mul_one, Nat.pow_add]
  have hx : 0 < 2^i := Nat.pow_pos (by decide)
  have hy := Nat.mul_le_mul_left j (show 1 ≤ 2^i from hx)
  rw [Nat.mul_one] at hy
  omega

theorem expectedLoss (i j : Nat) :
    j * (2^i - 1) + i * (2^j - 1) ≤ 2^(i+j) - 1 := by
  have a := lossHalf i j
  have b := lossHalf j i
  rw [Nat.add_comm j i] at b
  omega

#print axioms both
#print axioms freeRead
#print axioms doubleBound
#print axioms lossHalf
#print axioms expectedLoss
end Blueprint18.Paired
