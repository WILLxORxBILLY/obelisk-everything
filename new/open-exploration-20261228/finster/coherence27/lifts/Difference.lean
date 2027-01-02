import Mathlib
namespace Lift

-- A hit on an h-edge, followed by its return on a parallel h-edge.
theorem parallel (q f g o : ZMod 2) (hit : q + f = 1)
    (silent : o = 0) (noflip : o = 0 → f = g) :
    q + g = 1 := by rw [← noflip silent, hit]

-- A linear combination of two independent linear forms cannot be selected
-- differently on different directions and still be additive.
theorem sameBit (p r s : ZMod 2)
    (h : ∀ x y : ZMod 2, p*x+r*y=s*(x+y)) : p = r := by
  have hx := h 1 0
  have hy := h 0 1
  simp at hx hy
  exact hx.trans hy.symm

-- At a fiber with both lifts, their product reveals w and flips every other fiber.
theorem flip {V : Type} [AddCommGroup V] (a b w : V) (ha : a + a = 0)
    (h : b = a + w) : a + b = w := by rw [h,← add_assoc,ha,zero_add]

theorem wordCounts (x y : ℤ) (h : x+y = 16) (h' : 6*x + 10*y = 120) :
    x = 10 ∧ y = 6 := by constructor <;> omega

theorem distances : 64+1024+7680+25600+24640+6144+384 = 2^16 := by norm_num
end Lift
