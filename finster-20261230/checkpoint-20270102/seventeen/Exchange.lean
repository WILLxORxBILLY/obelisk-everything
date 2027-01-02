import Mathlib
/-! Can the thing `h` and its record `r` be exchanged by acts of the world itself, while the kept `J` and the thing `c` that is other to all three stay? -/
namespace Exchange
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (b : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
def T (a x : V) : V := x + b a x • a
/-- four acts -/
def move (u h r x : V) : V := T b u (T b h (T b r (T b u x)))

theorem tw (x : V) : x + x = 0 := by rw [← two_smul (ZMod 2) x, show (2 : ZMod 2) = 0 by decide, zero_smul]
theorem T1 (a x : V) (h : b a x = 1) : T b a x = x + a := by rw [T, h, one_smul]
theorem T0 (a x : V) (h : b a x = 0) : T b a x = x := by rw [T, h, zero_smul, add_zero]
theorem T_keeps (se : ∀ u, b u u = 0) (sy : ∀ u v, b u v = b v u) (a x y : V) : b (T b a x) (T b a y) = b x y := by
  unfold T; simp only [map_add, LinearMap.add_apply, map_smul, LinearMap.smul_apply, smul_eq_mul, se, mul_zero, add_zero]
  rw [sy x a]; generalize b a x = p; generalize b a y = s; generalize b x y = z; revert p s z; decide

/-- **The exchange.** With `u` other to both: `h` and `r` change places; every comparison stays; what is silent to all three stays; and so does what is other to all three. -/
theorem exchange (se : ∀ u, b u u = 0) (sy : ∀ u v, b u v = b v u) (u h r : V) (hr : b h r = 0) (uh : b u h = 1) (ur : b u r = 1) :
    move b u h r h = r ∧ move b u h r r = h ∧ (∀ x y, b (move b u h r x) (move b u h r y) = b x y) ∧
    (∀ x, b u x = 0 → b h x = 0 → b r x = 0 → move b u h r x = x) ∧ (∀ x, b u x = 1 → b h x = 1 → b r x = 1 → move b u h r x = x) := by
  have rh : b r h = 0 := by rw [sy, hr]
  have hu : b h u = 1 := by rw [sy, uh]
  have ru : b r u = 1 := by rw [sy, ur]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · unfold move; rw [T1 b u h uh, T1 b r (h + u) (by rw [map_add, rh, ru]; decide), T1 b h (h + u + r) (by rw [map_add, map_add, se, hu, hr]; decide),
      T1 b u (h + u + r + h) (by rw [map_add, map_add, map_add, uh, se, ur]; decide)]
    calc _ = (h + h) + (u + u) + r := by abel
      _ = r := by rw [tw, tw, zero_add, zero_add]
  · unfold move; rw [T1 b u r ur, T1 b r (r + u) (by rw [map_add, se, ru]; decide), T1 b h (r + u + r) (by rw [map_add, map_add, hr, hu]; decide),
      T1 b u (r + u + r + h) (by rw [map_add, map_add, map_add, uh, se, ur]; decide)]
    calc _ = (r + r) + (u + u) + h := by abel
      _ = h := by rw [tw, tw, zero_add, zero_add]
  · intro x y; unfold move; rw [T_keeps b se sy, T_keeps b se sy, T_keeps b se sy, T_keeps b se sy]
  · intro x a c d; unfold move; rw [T0 b u x a, T0 b r x d, T0 b h x c, T0 b u x a]
  · intro x a c d; unfold move
    rw [T1 b u x a, T0 b r (x + u) (by rw [map_add, d, ru]; decide), T0 b h (x + u) (by rw [map_add, c, hu]; decide), T1 b u (x + u) (by rw [map_add, a, se]; decide)]
    rw [add_assoc, tw, add_zero]

/-- **Such a `u` can be taken among the made things, in every world** where all that has charge 1 and can be told is made, once `h, r, J, c` can be told apart at all. -/
theorem made_u (q : V → ZMod 2) (hq : ∀ u v, q (u + v) = q u + q v + b u v) (se : ∀ u, b u u = 0) (sy : ∀ u v, b u v = b v u) (h r J c u : V)
    (qh : q h = 1) (qJ : q J = 1) (hr : b h r = 0) (hJ : b h J = 0) (rJ : b r J = 0) (ch : b c h = 1) (cJ : b c J = 1)
    (uh : b u h = 1) (ur : b u r = 1) (uJ : b u J = 0) (uc : b u c = 1) :
    ∃ w, q w = 1 ∧ b w h = 1 ∧ b w r = 1 ∧ b w J = 0 ∧ b w c = 1 := by
  have hz : q u = 1 ∨ q u = 0 := by generalize q u = z; revert z; decide
  rcases hz with z | z
  · exact ⟨u, z, uh, ur, uJ, uc⟩
  · refine ⟨u + (h + J), ?_, ?_, ?_, ?_, ?_⟩
    · rw [hq, hq, z, qh, qJ, hJ, map_add, uh, uJ]; decide
    · simp only [map_add, LinearMap.add_apply, uh, se, sy J h, hJ]; decide
    · simp only [map_add, LinearMap.add_apply, ur, hr, sy J r, rJ]; decide
    · simp only [map_add, LinearMap.add_apply, uJ, hJ, se]; decide
    · simp only [map_add, LinearMap.add_apply, uc, sy h c, ch, sy J c, cJ]; decide

/-- **But "they agree" is no better than the two others:** `g = h + r + J` is made, silent to `h`, `r`, `J` and other to `c`, just as `h` and `r` are. -/
theorem agree_is_alike (q : V → ZMod 2) (hq : ∀ u v, q (u + v) = q u + q v + b u v) (se : ∀ u, b u u = 0) (sy : ∀ u v, b u v = b v u) (h r J c : V)
    (qh : q h = 1) (qr : q r = 1) (qJ : q J = 1) (hr : b h r = 0) (hJ : b h J = 0) (rJ : b r J = 0) (ch : b c h = 1) (cr : b c r = 1) (cJ : b c J = 1) :
    q (h + r + J) = 1 ∧ b h (h + r + J) = 0 ∧ b r (h + r + J) = 0 ∧ b (h + r + J) J = 0 ∧ b c (h + r + J) = 1 ∧ h + (h + r + J) + J = r := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [hq, hq, qh, qr, qJ, hr, map_add, LinearMap.add_apply, hJ, rJ]; decide
  · simp only [map_add, se, hr, hJ]; decide
  · simp only [map_add, se, sy r h, hr, rJ]; decide
  · simp only [map_add, LinearMap.add_apply, hJ, rJ, se]; decide
  · simp only [map_add, ch, cr, cJ]; decide
  · calc _ = (h + h) + (J + J) + r := by abel
      _ = r := by rw [tw, tw, zero_add, zero_add]
end Exchange
#print axioms Exchange.exchange
#print axioms Exchange.made_u
#print axioms Exchange.agree_is_alike
