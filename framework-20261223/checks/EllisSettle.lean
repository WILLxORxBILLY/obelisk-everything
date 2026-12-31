import Mathlib
/-! # What settles the open numbers of a new place? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 31, 2026.
Things are read by a comparison B with values 0 and 1, and nothing is other to itself. A turn of x by p adds p to x if the two are other (F18). -/
namespace Settle
section register
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
/-- The turn of x by p. -/
def turn (p x : V) : V := x + B p x • p
/-- **1. A turn takes itself back.** -/
theorem turn_twice (self : ∀ p, B p p = 0) (p x : V) : turn B p (turn B p x) = x := by
  have two : ∀ c : ZMod 2, c + c = 0 := by decide
  unfold turn; rw [map_add, map_smul, self p, smul_zero, add_zero, add_assoc, ← add_smul, two, zero_smul, add_zero]
/-- **2. So a cut takes itself back.** The far end b of a link is read through the pair, as b turned by p2 and then by p1. The same two turns, the last one first, give b again. -/
theorem cut_back (self : ∀ p, B p p = 0) (p1 p2 b : V) : turn B p2 (turn B p1 (turn B p1 (turn B p2 b))) = b := by
  rw [turn_twice B self, turn_twice B self]
end register
/-- **3. Where the open numbers come from.** Space is made of cells with four corners. One place more in a cell (`place`) brings 4 links and 3 cells more. One link more between two places that are there (`link`) brings 1 cell more. Each can also be taken out. For a cut of 2 old places: 52 places, 312 links and 260 cells more. Then there are 104 more steps of the kind `link` than are taken out, in whatever order. -/
theorem steps (place unplace link unlink : ℤ) (hv : place - unplace = 52) (he : 4 * place + link - 4 * unplace - unlink = 312) : link - unlink = 104 ∧ 3 * place + link - 3 * unplace - unlink = 260 := by constructor <;> linarith
/-- 4. For each new place: six lengths in space, four of them moves of the place, two left. -/
theorem two_left : (312 : ℤ) = 6 * 52 ∧ (208 : ℤ) = 4 * 52 ∧ (312 - 208 : ℤ) = 2 * 52 := by norm_num
/-- **5. As many conditions as numbers, and no free one: then there is just one answer,** whatever news came. -/
theorem one_only (n : ℕ) (law : (Fin n → ℝ) →ₗ[ℝ] (Fin n → ℝ)) (nofree : ∀ x, law x = 0 → x = 0) (told : Fin n → ℝ) : ∃! x, law x = told := by
  have inj : Function.Injective law := (injective_iff_map_eq_zero law).mpr nofree
  obtain ⟨x, hx⟩ := (LinearMap.injective_iff_surjective.mp inj) told
  exact ⟨x, hx, fun y hy => inj (hy.trans hx.symm)⟩
/-- 6. The count: 112 conditions from the cut and 112 from the taking back, on 216 numbers after the cut and 8 after the taking back. -/
theorem as_many : 112 + 112 = 216 + 8 := by norm_num
/-- **7. With acts of a size both cannot be sharp.** If Q and P do not follow each other freely (QP - PQ = c, not nothing), then no state has a sharp value of both. -/
theorem not_both {H : Type*} [AddCommGroup H] [Module ℂ H] (Q P : H →ₗ[ℂ] H) (c a b : ℂ) (hc : c ≠ 0) (s : H) (size : Q (P s) - P (Q s) = c • s) (hq : Q s = a • s) (hp : P s = b • s) : s = 0 := by
  rw [hq, hp, map_smul, map_smul, hq, hp, smul_smul, smul_smul, mul_comm b a, sub_self] at size
  exact (smul_eq_zero.mp size.symm).resolve_left hc
end Settle
#print axioms Settle.turn_twice
#print axioms Settle.cut_back
#print axioms Settle.steps
#print axioms Settle.two_left
#print axioms Settle.one_only
#print axioms Settle.as_many
#print axioms Settle.not_both
