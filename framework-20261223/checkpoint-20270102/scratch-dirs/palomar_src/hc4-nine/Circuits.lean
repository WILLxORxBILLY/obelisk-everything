module

public import HC4Nine
public import Mathlib.Tactic.FinCases

/-!
# Concrete ordered circuits over the binary field

The nine-product example has three quadratic terms, an affine subspace indicator
and a final product. The fifteen-product circuit computes the six-cycle sum.
-/

@[expose] public section
open SinkTwo
namespace Nine.Target
noncomputable section
set_option maxHeartbeats 4000000

def sample (x : E) : K :=
  x 9 * x 7 + x 3 * x 11 + x 6 * x 10 +
  (x 2 + x 9 + 1) * (x 4 + x 7 + 1) * (x 0 + x 3 + 1) *
  (x 8 + x 11 + 1) * (x 1 + x 6 + 1) * (x 5 + x 10 + 1) +
  (x 2 + x 9) * (x 8 + x 11)

def nine : Dag 12 9 where
  row := ![⟨⟨fun w => (w.1 9, w.1 7), by simp⟩, by intros; apply Prod.ext <;> simp⟩,
    ⟨⟨fun w => (w.1 3, w.1 11), by simp⟩, by intros; apply Prod.ext <;> simp⟩,
    ⟨⟨fun w => (w.1 6, w.1 10), by simp⟩, by intros; apply Prod.ext <;> simp⟩,
    ⟨⟨fun w => (w.1 2 + w.1 9, w.1 4 + w.1 7), by simp⟩, by intros; apply Prod.ext <;> simp <;> abel⟩,
    ⟨⟨fun w => (w.2 3, w.1 0 + w.1 3), by simp⟩, by intros; apply Prod.ext <;> simp; abel⟩,
    ⟨⟨fun w => (w.2 4, w.1 8 + w.1 11), by simp⟩, by intros; apply Prod.ext <;> simp; abel⟩,
    ⟨⟨fun w => (w.2 5, w.1 1 + w.1 6), by simp⟩, by intros; apply Prod.ext <;> simp; abel⟩,
    ⟨⟨fun w => (w.2 6, w.1 5 + w.1 10), by simp⟩, by intros; apply Prod.ext <;> simp; abel⟩,
    ⟨⟨fun w => (w.1 2 + w.1 9, w.1 8 + w.1 11), by simp⟩, by intros; apply Prod.ext <;> simp <;> abel⟩]
  d := ![(0, 0), (0, 0), (0, 0), (1, 1), (0, 1), (0, 1), (0, 1), (0, 1), (0, 0)]
  p := 0
  b := ![1, 1, 1, 0, 0, 0, 0, 1, 1]
  e := 0
  tri := by
    intro i x y z h
    fin_cases i
    · rfl
    · rfl
    · rfl
    · rfl
    · change (y 3, x 0 + x 3) = (z 3, x 0 + x 3)
      rw [h 3 (by decide)]
    · change (y 4, x 8 + x 11) = (z 4, x 8 + x 11)
      rw [h 4 (by decide)]
    · change (y 5, x 1 + x 6) = (z 5, x 1 + x 6)
      rw [h 5 (by decide)]
    · change (y 6, x 5 + x 10) = (z 6, x 5 + x 10)
      rw [h 6 (by decide)]
    · rfl
  run x := ![(x 9) * (x 7),
    (x 3) * (x 11),
    (x 6) * (x 10),
    (x 2 + x 9 + 1) * (x 4 + x 7 + 1),
    (((x 2 + x 9 + 1) * (x 4 + x 7 + 1))) * (x 0 + x 3 + 1),
    (((((x 2 + x 9 + 1) * (x 4 + x 7 + 1))) * (x 0 + x 3 + 1))) * (x 8 + x 11 + 1),
    (((((((x 2 + x 9 + 1) * (x 4 + x 7 + 1))) * (x 0 + x 3 + 1))) * (x 8 + x 11 + 1))) * (x 1 + x 6 + 1),
    (((((((((x 2 + x 9 + 1) * (x 4 + x 7 + 1))) * (x 0 + x 3 + 1))) * (x 8 + x 11 + 1))) * (x 1 + x 6 + 1))) * (x 5 + x 10 + 1),
    (x 2 + x 9) * (x 8 + x 11)]
  ok := by
    intro x i
    fin_cases i <;> simp

theorem nine_value (x : E) : nine.e + nine.base 0 (x,nine.run x) = sample x := by
  simp [nine, Dag.base, dot, Fin.sum_univ_succ, sample]
  ring

def fifteen : Dag 12 15 where
  row := ![⟨⟨fun w => (w.1 4, w.1 8), by simp⟩, by intros; apply Prod.ext <;> simp⟩,
    ⟨⟨fun w => (w.2 0, w.1 9), by simp⟩, by intros; apply Prod.ext <;> simp⟩,
    ⟨⟨fun w => (w.1 5, w.1 6), by simp⟩, by intros; apply Prod.ext <;> simp⟩,
    ⟨⟨fun w => (w.2 2, w.1 11), by simp⟩, by intros; apply Prod.ext <;> simp⟩,
    ⟨⟨fun w => (w.1 0, w.2 1 + w.2 3), by simp⟩, by intros; apply Prod.ext <;> simp; abel⟩,
    ⟨⟨fun w => (w.1 5, w.1 7), by simp⟩, by intros; apply Prod.ext <;> simp⟩,
    ⟨⟨fun w => (w.2 5, w.1 9), by simp⟩, by intros; apply Prod.ext <;> simp⟩,
    ⟨⟨fun w => (w.1 3, w.1 8), by simp⟩, by intros; apply Prod.ext <;> simp⟩,
    ⟨⟨fun w => (w.2 7, w.1 10), by simp⟩, by intros; apply Prod.ext <;> simp⟩,
    ⟨⟨fun w => (w.1 1, w.2 6 + w.2 8), by simp⟩, by intros; apply Prod.ext <;> simp; abel⟩,
    ⟨⟨fun w => (w.1 4, w.1 6), by simp⟩, by intros; apply Prod.ext <;> simp⟩,
    ⟨⟨fun w => (w.2 10, w.1 10), by simp⟩, by intros; apply Prod.ext <;> simp⟩,
    ⟨⟨fun w => (w.1 3, w.1 7), by simp⟩, by intros; apply Prod.ext <;> simp⟩,
    ⟨⟨fun w => (w.2 12, w.1 11), by simp⟩, by intros; apply Prod.ext <;> simp⟩,
    ⟨⟨fun w => (w.1 2, w.2 11 + w.2 13), by simp⟩, by intros; apply Prod.ext <;> simp; abel⟩]
  d := ![(0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0)]
  p := 0
  b := ![0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1]
  e := 0
  tri := by
    intro i x y z h
    fin_cases i
    · rfl
    · change (y 0, x 9) = (z 0, x 9)
      rw [h 0 (by decide)]
    · rfl
    · change (y 2, x 11) = (z 2, x 11)
      rw [h 2 (by decide)]
    · change (x 0, y 1 + y 3) = (x 0, z 1 + z 3)
      rw [h 1 (by decide), h 3 (by decide)]
    · rfl
    · change (y 5, x 9) = (z 5, x 9)
      rw [h 5 (by decide)]
    · rfl
    · change (y 7, x 10) = (z 7, x 10)
      rw [h 7 (by decide)]
    · change (x 1, y 6 + y 8) = (x 1, z 6 + z 8)
      rw [h 6 (by decide), h 8 (by decide)]
    · rfl
    · change (y 10, x 10) = (z 10, x 10)
      rw [h 10 (by decide)]
    · rfl
    · change (y 12, x 11) = (z 12, x 11)
      rw [h 12 (by decide)]
    · change (x 2, y 11 + y 13) = (x 2, z 11 + z 13)
      rw [h 11 (by decide), h 13 (by decide)]
  run x := ![(x 4) * (x 8),
    (((x 4) * (x 8))) * (x 9),
    (x 5) * (x 6),
    (((x 5) * (x 6))) * (x 11),
    (x 0) * (((((x 4) * (x 8))) * (x 9)) + ((((x 5) * (x 6))) * (x 11))),
    (x 5) * (x 7),
    (((x 5) * (x 7))) * (x 9),
    (x 3) * (x 8),
    (((x 3) * (x 8))) * (x 10),
    (x 1) * (((((x 5) * (x 7))) * (x 9)) + ((((x 3) * (x 8))) * (x 10))),
    (x 4) * (x 6),
    (((x 4) * (x 6))) * (x 10),
    (x 3) * (x 7),
    (((x 3) * (x 7))) * (x 11),
    (x 2) * (((((x 4) * (x 6))) * (x 10)) + ((((x 3) * (x 7))) * (x 11)))]
  ok := by
    intro x i
    fin_cases i <;> simp

theorem fifteen_value (x : E) : fifteen.e + fifteen.base 0 (x,fifteen.run x) = hc4 x := by
  have expand (m : ℕ) : lit m x =
    (if m.testBit 0 then x 0 else 1) *
    (if m.testBit 1 then x 1 else 1) *
    (if m.testBit 2 then x 2 else 1) *
    (if m.testBit 3 then x 3 else 1) *
    (if m.testBit 4 then x 4 else 1) *
    (if m.testBit 5 then x 5 else 1) *
    (if m.testBit 6 then x 6 else 1) *
    (if m.testBit 7 then x 7 else 1) *
    (if m.testBit 8 then x 8 else 1) *
    (if m.testBit 9 then x 9 else 1) *
    (if m.testBit 10 then x 10 else 1) *
    (if m.testBit 11 then x 11 else 1) := by
    unfold lit
    simp only [Fin.prod_univ_succ,Fin.prod_univ_zero,mul_one,mul_assoc]
    rfl
  have form : hc4 x = ((x 0 : K) * 1 * 1 * 1 * (x 4 : K) * 1 * 1 * 1 * (x 8 : K) * (x 9 : K) * 1 * 1) +
      ((x 0 : K) * 1 * 1 * 1 * 1 * (x 5 : K) * (x 6 : K) * 1 * 1 * 1 * 1 * (x 11 : K)) +
      (1 * (x 1 : K) * 1 * 1 * 1 * (x 5 : K) * 1 * (x 7 : K) * 1 * (x 9 : K) * 1 * 1) +
      (1 * (x 1 : K) * 1 * (x 3 : K) * 1 * 1 * 1 * 1 * (x 8 : K) * 1 * (x 10 : K) * 1) +
      (1 * 1 * (x 2 : K) * 1 * (x 4 : K) * 1 * (x 6 : K) * 1 * 1 * 1 * (x 10 : K) * 1) +
      (1 * 1 * (x 2 : K) * (x 3 : K) * 1 * 1 * 1 * (x 7 : K) * 1 * 1 * 1 * (x 11 : K)) + 0 := by
    simp only [hc4,poly,cycles,List.map_cons,List.map_nil,List.sum_cons,List.sum_nil,expand,add_assoc]
    rfl
  rw [form]
  simp [fifteen, Dag.base, dot, Fin.sum_univ_succ]
  ring

end
end Nine.Target
