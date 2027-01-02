import Mathlib
/-! # Is the one i the one direction of time? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 28, 2026.
G = any group of words, m = its minus: it swaps freely with everything and m m = 1. Two words are other when they swap with a minus. A readable word squares to one. -/
namespace OneI
variable {G : Type*} [Group G] (m : G)
/-- three letters of one pair: readable, and other to each other -/
structure Letters (x y z : G) : Prop where
  xx : x * x = 1
  yy : y * y = 1
  zz : z * z = 1
  yx : y * x = m * (x * y)
  zx : z * x = m * (x * z)
  zy : z * y = m * (y * z)
section letters
variable {m} (c : ∀ g, m * g = g * m) (mm : m * m = 1) {x y z : G} (L : Letters m x y z)
include c mm L
/-- **1. Three readings in order make an i.** x, then y, then z: the product squares to minus one ... -/
theorem three_readings_make_an_i : (x * y * z) * (x * y * z) = m := by
  have h1 : z * (x * (y * z)) = x * (y * (z * z)) := by
    calc z * (x * (y * z)) = (z * x) * (y * z) := by group
      _ = m * (x * z) * (y * z) := by rw [L.zx]
      _ = m * x * (z * y) * z := by group
      _ = m * x * (m * (y * z)) * z := by rw [L.zy]
      _ = m * (x * m) * (y * z) * z := by group
      _ = (m * m) * (x * (y * (z * z))) := by rw [← c x]; group
      _ = x * (y * (z * z)) := by rw [mm, one_mul]
  calc (x * y * z) * (x * y * z) = x * y * (z * (x * (y * z))) := by group
    _ = x * (y * x) * y * (z * z) := by rw [h1]; group
    _ = x * (m * (x * y)) * y := by rw [L.yx, L.zz, mul_one]
    _ = (x * m) * x * (y * y) := by group
    _ = m * (x * x) * (y * y) := by rw [← c x]; group
    _ = m := by rw [L.xx, L.yy, mul_one, mul_one]
/-- **2. ... and in the opposite order they make minus that i.** -/
theorem the_other_way_round : z * y * x = m * (x * y * z) := by
  calc z * y * x = m * (y * z) * x := by rw [L.zy]
    _ = m * y * (z * x) := by group
    _ = m * y * (m * (x * z)) := by rw [L.zx]
    _ = m * (y * m) * (x * z) := by group
    _ = (m * m) * (y * x) * z := by rw [← c y]; group
    _ = m * (x * y) * z := by rw [mm, one_mul, L.yx]
    _ = m * (x * y * z) := by group
/-- **3. Turning all orders round takes i to minus i,** if the three letters stay what they are. ρ = any map that turns products round. -/
theorem turning_time_round (ρ : G → G) (turns : ∀ a b, ρ (a * b) = ρ b * ρ a) (hx : ρ x = x) (hy : ρ y = y) (hz : ρ z = z) : ρ (x * y * z) = m * (x * y * z) := by
  rw [turns, turns, hx, hy, hz, ← mul_assoc]; exact the_other_way_round c mm L
end letters
/-- **4. But one order for all does not give one i for all.** φ = any map that keeps products, and so keeps every order. If it leaves the letters of one part alone and turns the answers of all three letters of another part round, then it leaves the first i alone and takes the second to minus itself. -/
theorem same_order_two_i (c : ∀ g, m * g = g * m) (mm : m * m = 1) (φ : G ≃* G) (x y z x' y' z' : G) (hx : φ x = x) (hy : φ y = y) (hz : φ z = z) (hx' : φ x' = m * x') (hy' : φ y' = m * y') (hz' : φ z' = m * z') :
    φ (x * y * z) = x * y * z ∧ φ (x' * y' * z') = m * (x' * y' * z') := by
  constructor
  · rw [map_mul, map_mul, hx, hy, hz]
  · rw [map_mul, map_mul, hx', hy', hz']
    calc m * x' * (m * y') * (m * z') = m * (x' * m) * y' * m * z' := by group
      _ = (m * m) * x' * (y' * m) * z' := by rw [← c x']; group
      _ = x' * (m * y') * z' := by rw [mm, ← c y']; group
      _ = (x' * m) * y' * z' := by group
      _ = m * (x' * y' * z') := by rw [← c x']; group
/-- **5. No item is the i for everything.** J J = -1. If c is charged and other to J, then J c is not readable: it squares to minus one. (In a frame every item that is not nothing has some c that is other to it: F8.) -/
theorem no_i_for_all (z : ∀ g, m * g = g * m) (mm : m * m = 1) (J c : G) (jj : J * J = m) (cc : c * c = m) (o : c * J = m * (J * c)) : (J * c) * (J * c) = m := by
  calc (J * c) * (J * c) = J * (c * J) * c := by group
    _ = J * (m * (J * c)) * c := by rw [o]
    _ = (J * m) * J * (c * c) := by group
    _ = m * (J * J) * (c * c) := by rw [← z J]; group
    _ = m := by rw [jj, cc, mm, one_mul]
/-! ## Passing the agreement on. J 0, J 1, J 2, ... = the i's of laboratories, each next to the one before. -/
/-- what the neighbours read: J 0 J 1, then J 1 J 2, and so on -/
def chain (J : ℕ → G) : ℕ → G | 0 => J 0 * J 1 | n + 1 => chain J n * (J (n + 1) * J (n + 2))
/-- **6. The readings of neighbours give the agreement of the two ends,** however long the row is. -/
theorem passed_on (z : ∀ g, m * g = g * m) (J : ℕ → G) (jj : ∀ k, J k * J k = m) (n : ℕ) : chain J n = m ^ n * (J 0 * J (n + 1)) := by
  induction n with
  | zero => simp [chain]
  | succ n ih =>
    calc chain J n * (J (n + 1) * J (n + 2)) = m ^ n * J 0 * (J (n + 1) * J (n + 1)) * J (n + 2) := by rw [ih]; group
      _ = m ^ n * (J 0 * m) * J (n + 2) := by rw [jj]; group
      _ = m ^ (n + 1) * (J 0 * J (n + 2)) := by rw [← z (J 0), pow_succ]; group
/-- **7. Round a loop it always fits.** Back at the first laboratory the readings multiply to a fixed sign, whatever they were one by one. So no two ways round can disagree. -/
theorem round_a_loop (z : ∀ g, m * g = g * m) (J : ℕ → G) (jj : ∀ k, J k * J k = m) (n : ℕ) (loop : J (n + 1) = J 0) : chain J n = m ^ (n + 1) := by
  rw [passed_on m z J jj, loop, jj, pow_succ]
/-- the answers of a record: they multiply. The answer of J 0 J (n+1) follows from the answers of the neighbours. -/
theorem the_ends_know (z : ∀ g, m * g = g * m) (J : ℕ → G) (jj : ∀ k, J k * J k = m) (H : Subgroup G) (χ : H →* ℤˣ) (hm : m ∈ H) (n : ℕ) (h : chain J n ∈ H) (h' : J 0 * J (n + 1) ∈ H) :
    χ ⟨J 0 * J (n + 1), h'⟩ = (χ ⟨m, hm⟩ ^ n)⁻¹ * χ ⟨chain J n, h⟩ := by
  have e : (⟨chain J n, h⟩ : H) = ⟨m, hm⟩ ^ n * ⟨J 0 * J (n + 1), h'⟩ := by ext; push_cast; exact passed_on m z J jj n
  rw [e, map_mul, map_pow, inv_mul_cancel_left]
/-- **8. And then all three letters come out right.** The ends read i x with their own i. If they know the answer s of J J', one of them multiplies its answers by s, for every letter. -/
theorem one_sign_for_all_letters (J J' x x' : G) (s1 : J' * x = x * J') (H : Subgroup G) (χ : H →* ℤˣ) (a : J * J' ∈ H) (b : x * x' ∈ H) (e : (J * x) * (J' * x') ∈ H) :
    χ ⟨J * J', a⟩ * χ ⟨(J * x) * (J' * x'), e⟩ = χ ⟨x * x', b⟩ := by
  have k : (⟨(J * x) * (J' * x'), e⟩ : H) = ⟨J * J', a⟩ * ⟨x * x', b⟩ := by
    ext; push_cast; calc (J * x) * (J' * x') = J * (x * J') * x' := by group
      _ = J * J' * (x * x') := by rw [← s1]; group
  rw [k, map_mul, ← mul_assoc, Int.units_mul_self, one_mul]
end OneI
#print axioms OneI.three_readings_make_an_i
#print axioms OneI.the_other_way_round
#print axioms OneI.turning_time_round
#print axioms OneI.same_order_two_i
#print axioms OneI.no_i_for_all
#print axioms OneI.passed_on
#print axioms OneI.round_a_loop
#print axioms OneI.the_ends_know
#print axioms OneI.one_sign_for_all_letters
