import Mathlib
/-! # How do new places go into the net of five cells? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 31, 2026. -/
namespace New
/-- **1. In a net of two sets no link has a ring.** If links go only from the one set to the other, no place is next to both ends of a link. -/
theorem no_ring {P : Type*} (link : P → P → Prop) (col : P → Bool) (two : ∀ a b, link a b → col a ≠ col b) (b c r : P) (h : link b c) (hb : link r b) (hc : link r c) : False := by
  have h1 := two _ _ h; have h2 := two _ _ hb; have h3 := two _ _ hc
  cases hb' : col b <;> cases hc' : col c <;> cases hr : col r <;> simp_all
/-- **2. One new place on a link fits neither set.** -/
theorem one_fits_neither (b c s : Bool) (link : b ≠ c) : ¬ (s ≠ b ∧ s ≠ c) := by cases b <;> cases c <;> cases s <;> simp_all
/-- **A pair fits, and in one way only.** -/
theorem pair_fits (b c : Bool) (link : b ≠ c) (z x : Bool) : (z ≠ b ∧ x ≠ z ∧ c ≠ x) ↔ (z = c ∧ x = b) := by cases b <;> cases c <;> cases z <;> cases x <;> simp_all
/-- **3. The pair goes in by two acts, and nobody else sees it.** c is turned by z, then by x. The new end reads x and no longer b, and every y that is silent to z and x reads it as before. -/
theorem pair_goes_in {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (om : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (self : ∀ v, om v v = 0)
    (b c z x : V) (bc : om c b = 1) (zb : om z b = 1) (xb : om x b = 0) (cz : om c z = 1) (cx : om c x = 0) (zx : om z x = 1) (xz : om x z = 1) :
    om (c + z + x) b = 0 ∧ om (c + z + x) x = 1 ∧ om (c + z + x) z = 0 ∧ (∀ y, om z y = 0 → om x y = 0 → om (c + z + x) y = om c y) := by
  simp only [map_add, LinearMap.add_apply, bc, zb, xb, cz, cx, zx, xz, self]
  refine ⟨by decide, by decide, by decide, fun y hz hx => by rw [hz, hx]; simp⟩
/-- **4. Whole blocks.** Two blocks of m × m × m places that stand side by side are joined by m × m links. That is odd only if m is odd. So a block of eight goes silent, and one of 27 does not. -/
theorem blocks (m : ℕ) : Odd (m * m) ↔ Odd m := by simp [Nat.odd_mul]
/-- **5. In thirds each old place stays in its set. In halves all old places fall into one.** -/
theorem thirds_keep (n : ℤ) : Even (3 * n) ↔ Even n := by simp [Int.even_mul, show ¬ Even (3 : ℤ) by decide]
theorem halves_do_not (n : ℤ) : Even (2 * n) := even_two_mul n
/-- 6. What each old place becomes: itself, two on each of its three links, four in each of its three faces, eight in its cube. -/
theorem twenty_seven : 1 + 3 * 2 + 3 * 4 + 8 = 3 ^ 3 := by norm_num
/-- **7. The levels do not jump.** A third of a link next to an uncut link would need a pair (it is longer than b). If the stretch differs by less than three times from the one to the other, the uncut link is longer than b as well, and so was cut before. -/
theorem no_jump (l b s t : ℝ) (hl : 0 < l) (near : s < 3 * t) (third : b < s * (l / 3)) : b < t * l := by nlinarith
end New
#print axioms New.no_ring
#print axioms New.one_fits_neither
#print axioms New.pair_fits
#print axioms New.pair_goes_in
#print axioms New.blocks
#print axioms New.thirds_keep
#print axioms New.no_jump
