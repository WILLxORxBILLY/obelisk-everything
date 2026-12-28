def key (t : Bool) (j : J) := lookup.getD (t.toNat * 512 + j.val) 99
def dot (i : Nat) := (List.zipWith (· * ·) coeff (paths.getD i [])).sum
def amp (t : Bool) (j : J) := dot (key t j)
def pair (j : J) : Active.H := ⟨j.val / 8, by omega⟩
def lastT (j : J) := decide (j.val % 4 = 1)
def goal (j : J) := Active.tag (pair j) && lastT j
def product (t : Bool) (j : J) :=
  (if t then filter1 else filter0).getD (pair j).val 0 * (Active.raw t (pair j) : ℤ)

theorem sums : ∀ i : Fin 38, dot i.val = totals.getD i.val 0 := by decide +kernel
theorem address : ∀ t : Bool, ∀ j : J, key t j < 38 ∧
    totals.getD (key t j) 0 = (if !t && goal j then 65770723737600 else 0) ∧
    totals.getD (key t j) 0 = (if lastT j then -factor * product t j else 0) := by
  decide +kernel

theorem lifted (t : Bool) (j : J) :
    amp t j = (if !t && goal j then 65770723737600 else 0) ∧
    amp t j = (if lastT j then -factor * product t j else 0) := by
  have h := address t j
  unfold amp
  rw [show dot (key t j) = _ from sums ⟨key t j,h.1⟩]
  exact h.2

def click (t : Bool) := ∃ j, amp t j ≠ 0

theorem clicked : click false ∧ ¬click true := by
  constructor
  · refine ⟨137, ?_⟩
    rw [(lifted false 137).1]
    decide +kernel
  · rintro ⟨j,h⟩
    exact h (by simp [(lifted true j).1])

theorem recovered : ∃ d : {y // ∃ t, click t = y} → Bool,
    ∀ t, d ⟨click t,t,rfl⟩ = t := by
  refine (Obelisk.recovery_iff_constant_on_fibres click id).2 ?_
  intro a b h
  cases a <;> cases b <;> first | rfl | simp [clicked.1,clicked.2] at h

-- Pull the test through the final two insertions.
theorem transfer (x : Fin 132 → ℤ) (T : Fin 1430 → Fin 132 → ℤ)
    (w : Fin 1430 → ℤ) :
    (∑ i, w i * ∑ k, T i k * x k) = ∑ k, (∑ i, w i * T i k) * x k := by
  simp only [Finset.mul_sum, Finset.sum_mul, mul_assoc]
  rw [Finset.sum_comm]

abbrev Single :=  Fin 465 × Fin 10395 × Fin 13 × Fin 15
theorem size : Fintype.card Single = 942566625 := by
  simp [Single, Fintype.card_prod]

abbrev Double := Fin 10754 × Fin 523005
abbrev Code := Single ⊕ Double
theorem doubleSize : Fintype.card Double = 5624395770 ∧
    (2027025 : ℕ)^2 = 4108830350625 := by
  simp [Double, Fintype.card_prod]

-- An involution transfers across the middle pairing and cancels on the right.
theorem move {L R V : Type} (x : L) (y : R) (f : L → L) (g : R → R)
    (B : L → R → V) (slide : ∀ l r, B (f l) r = B l (g r))
    (inv : ∀ r, g (g r) = r) : B (f x) (g y) = B x y := by
  rw [slide, inv]

-- Two simultaneous swaps fix the outer matching.
theorem outer {L V : Type} (x : L) (f g : L → L)
    (B : L → V) (slide : ∀ l, B (f l) = B (g l))
    (inv : ∀ l, g (g l) = l) : B (f (g x)) = B x := by
  rw [slide, inv]

#print axioms doubleSize
#print axioms move
#print axioms outer

def support (m : Bool → J → ℤ) (t : Bool) := ∃ j, m t j ≠ 0
-- Hypotheses supplied by the diagram reduction and external finite sweep.
theorem obstruction {Circuit : Type} (m : Circuit → Bool → J → ℤ)
    (test : Code → Bool → J → ℤ)
    (compile : ∀ c, ∃ p, ∀ t j, test p t j % 5 ≠ 0 → m c t j ≠ 0)
    (sweep : ∀ p, ∃ j, ∀ t, test p t j % 5 ≠ 0) :
    (∀ c, ∃ j, ∀ t, m c t j ≠ 0) ∧
    ¬ (∃ d : {y // ∃ t, (fun c => support (m c) t) = y} → Bool,
        ∀ t, d ⟨(fun c => support (m c) t),t,rfl⟩ = t) := by
  have common : ∀ c, ∃ j, ∀ t, m c t j ≠ 0 := by
    intro c
    obtain ⟨p,h⟩ := compile c
    obtain ⟨j,hj⟩ := sweep p
    exact ⟨j,fun t => h t j (hj t)⟩
  refine ⟨common, ?_⟩
  intro h
  have bad := (Obelisk.recovery_iff_constant_on_fibres
    (fun t c => support (m c) t) id).1 h false true
  apply Bool.false_ne_true
  apply bad
  funext c
  obtain ⟨j,hj⟩ := common c
  exact propext ⟨fun _ => ⟨j,hj true⟩, fun _ => ⟨j,hj false⟩⟩

-- Each row difference belongs to the twisted row span.
theorem uniqueOutput (u v : J → Fin 1430 → ℚ) (b : J → J → ℚ)
    (rel : ∀ j i, u j i = (if goal j then u 137 i else 0) + ∑ k, b j k * v k i)
    (x : Fin 1430 → ℚ) (zero : ∀ k, ∑ i, v k i * x i = 0) (j : J) :
    ∑ i, u j i * x i = if goal j then ∑ i, u 137 i * x i else 0 := by
  have h : ∑ i, (∑ k, b j k * v k i) * x i = 0 := by
    simp only [Finset.sum_mul, mul_assoc]
    rw [Finset.sum_comm]
    simp only [← Finset.mul_sum, zero, mul_zero, Finset.sum_const_zero]
  simp only [rel j, add_mul, Finset.sum_add_distrib, h, add_zero]
  by_cases hj : goal j = true <;> simp [hj]

#print axioms lifted
#print axioms recovered
#print axioms transfer
#print axioms size
#print axioms obstruction
#print axioms uniqueOutput
end Third
