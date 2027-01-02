/-
Lift.lean -- if a whole obeys the laws an item obeys, no comparison can be favoured. One pair.
Lean 4.15.0 core only. No `sorry`, no `native_decide`.
A total is (x, z, y): signed counts of is, isn't, both. A law gives weights: `a` for is-isn't,
`b` for isn't-both, `c` for is-both (both orders alike, by Whole.lean).
-/
namespace Lift

/-! ## 1. For items: a trace is other to both its makers. Any size. -/
theorem trace_other_to_makers {V : Type} (add : V → V → V) (B : V → V → Bool)
    (self : ∀ x, B x x = false) (sym : ∀ x y, B x y = B y x)
    (lin : ∀ x y z, B x (add y z) = xor (B x y) (B x z)) (u v : V) (h : B u v = true) :
    B u (add u v) = true ∧ B v (add u v) = true := by
  have h' : B v u = true := by rw [sym]; exact h
  simp [lin, self, h, h']

structure T where (x z y : Int)
/-- what P leaves on Q under the law (the cross product of Whole.lean, with weights) -/
def onto (a b c : Int) (P Q : T) : T :=
  ⟨b * (P.y * Q.z - P.z * Q.y), c * (P.x * Q.y - P.y * Q.x), a * (P.x * Q.z - P.z * Q.x)⟩
/-- the size of a whole, from its product with itself: is and isn't square to +1, both to -1 -/
def dot (P Q : T) : Int := P.x * Q.x + P.z * Q.z - P.y * Q.y

/-- 2. The product of a whole with itself is only a number: every cross term cancels (whole numbers, 2 x 2 tables). -/
def tab (P : T) : Int × Int × Int × Int := (P.z, P.x - P.y, P.x + P.y, -P.z)
theorem square_is_size (P : T) :
    let m := tab P
    m.1 * m.1 + m.2.1 * m.2.2.1 = dot P P ∧ m.1 * m.2.1 + m.2.1 * m.2.2.2 = 0 ∧
    m.2.2.1 * m.1 + m.2.2.2 * m.2.2.1 = 0 ∧ m.2.2.1 * m.2.1 + m.2.2.2 * m.2.2.2 = dot P P := by
  simp only [tab, dot, Int.sub_mul, Int.mul_sub, Int.add_mul, Int.mul_add, Int.neg_mul, Int.mul_neg,
    Int.mul_comm P.y P.x, Int.mul_comm P.x P.z, Int.mul_comm P.y P.z, Int.neg_neg]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> omega

/-- **3. The lift.** The trace of two wholes stands at right angles to both makers, for all wholes,
exactly when the three comparisons have the same weight. -/
theorem right_angle_iff (a b c : Int) :
    (∀ P Q : T, dot P (onto a b c P Q) = 0 ∧ dot Q (onto a b c P Q) = 0) ↔ (a = b ∧ b = c) := by
  constructor
  · intro h
    have h1 := (h ⟨1, 0, 1⟩ ⟨0, 1, 0⟩).1
    have h2 := (h ⟨1, 1, 0⟩ ⟨0, 0, 1⟩).1
    simp [dot, onto] at h1 h2
    constructor <;> omega
  · rintro ⟨rfl, rfl⟩ P Q
    obtain ⟨x, z, y⟩ := P; obtain ⟨u, w, v⟩ := Q
    simp only [dot, onto, Int.mul_sub, Int.mul_assoc]
    constructor
    · rw [show x * (a * (y * w)) = a * (x * (y * w)) from Int.mul_left_comm _ _ _,
        show x * (a * (z * v)) = a * (x * (z * v)) from Int.mul_left_comm _ _ _,
        show z * (a * (x * v)) = a * (x * (z * v)) from by simp [Int.mul_left_comm, Int.mul_comm],
        show z * (a * (y * u)) = a * (y * (z * u)) from by simp [Int.mul_left_comm, Int.mul_comm],
        show y * (a * (x * w)) = a * (x * (y * w)) from by simp [Int.mul_left_comm, Int.mul_comm],
        show y * (a * (z * u)) = a * (y * (z * u)) from by simp [Int.mul_left_comm, Int.mul_comm]]
      omega
    · rw [show u * (a * (y * w)) = a * (u * (y * w)) from Int.mul_left_comm _ _ _,
        show u * (a * (z * v)) = a * (u * (z * v)) from Int.mul_left_comm _ _ _,
        show w * (a * (x * v)) = a * (x * (w * v)) from by simp [Int.mul_left_comm, Int.mul_comm],
        show w * (a * (y * u)) = a * (u * (y * w)) from by simp [Int.mul_left_comm, Int.mul_comm],
        show v * (a * (x * w)) = a * (x * (w * v)) from by simp [Int.mul_left_comm, Int.mul_comm],
        show v * (a * (z * u)) = a * (u * (z * v)) from by simp [Int.mul_left_comm, Int.mul_comm]]
      omega

#print axioms trace_other_to_makers
#print axioms square_is_size
#print axioms right_angle_iff
end Lift
