namespace Central
def key (t : Bool) (j : J) := ids.getD (t.toNat * 512 + j.val) 99
def dot (i : Nat) := (List.zipWith (· * ·) weights (paths.getD i [])).sum
def amp (t : Bool) (j : J) := dot (key t j)
def goal (j : J) := Active.tag (pair j) && decide (j.val % 8 = 4)
theorem sums : ∀ i : Fin 47, dot i.val = totals.getD i.val 0 := by decide +kernel
theorem address : ∀ t : Bool, ∀ j : J, key t j < 47 ∧
    totals.getD (key t j) 0 = (if !t && goal j then 64151281991680 else 0) := by
  decide +kernel
theorem lifted (t : Bool) (j : J) :
    amp t j = (if !t && goal j then 64151281991680 else 0) := by
  have h := address t j
  unfold amp
  rw [show dot (key t j) = _ from sums ⟨key t j,h.1⟩]
  exact h.2

theorem click : support amp false ∧ ¬support amp true := by
  constructor
  · refine ⟨140, ?_⟩
    rw [lifted]
    decide +kernel
  · rintro ⟨j,h⟩
    exact h (by simp [lifted])

def shape (i : Fin 40) (j : J) (a b : ℚ) :=
  if i.val % 10 = 2 then
    if Third.goal j then a else if i.val / 10 % 2 = 1 ∧ goal j then b else 0
  else 0

-- Row relations and pivot independence are certified externally over the integers.
theorem classification (cut : Fin 40) (u v : J → Fin 1430 → ℚ) (b : J → J → ℚ)
    (rel : ∀ j i, u j i = shape cut j (u 137 i) (u 140 i) + ∑ k, b j k * v k i)
    (x : Fin 1430 → ℚ) (zero : ∀ k, ∑ i, v k i * x i = 0) (j : J) :
    ∑ i, u j i * x i = shape cut j (∑ i, u 137 i * x i) (∑ i, u 140 i * x i) := by
  have h : ∑ i, (∑ k, b j k * v k i) * x i = 0 := by
    simp only [Finset.sum_mul, mul_assoc]
    rw [Finset.sum_comm]
    simp only [← Finset.mul_sum, zero, mul_zero, Finset.sum_const_zero]
  simp only [rel j, add_mul, Finset.sum_add_distrib, h, add_zero]
  unfold shape
  by_cases hc : cut.val % 10 = 2
  · by_cases ha : Third.goal j = true
    · simp [hc, ha]
    · by_cases hb : cut.val / 10 % 2 = 1 ∧ goal j = true
      · simp only [ite_eq_left hc, ite_eq_right ha, ite_eq_left hb]
      · simp only [ite_eq_left hc, ite_eq_right ha, ite_eq_right hb, zero_mul, Finset.sum_const_zero]
  · simp [hc]

theorem noUniform (i : Fin 40) (a b c : ℚ)
    (h : ∀ j, shape i j a b = if Active.tag (pair j) then c else 0) : c = 0 := by
  have z := h 136
  have off : Third.goal 136 = false ∧ goal 136 = false ∧ Active.tag (pair 136) = true := by
    decide +kernel
  simpa [shape, off.1, off.2.1, off.2.2] using z.symm

#print axioms lifted
#print axioms click
#print axioms classification
#print axioms noUniform
end Central
