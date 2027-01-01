import Readout

/-! Invisible trades on finite response rows. The test index may be infinite. -/
namespace F43
open Finset C42
open scoped Classical
noncomputable section
variable {I O X M : Type*} [AddCommMonoid M]

/-- Each test is a predicate of one observation, evaluated on a common row. -/
def event (w : List (I × (O → Prop))) (a : I → O) :=
  ∀ p ∈ w, p.2 (a p.1)

/-- Every cylinder of order at most j has zero net charge. -/
def Silent (s : Finset (I → O)) (w : (I → O) → M) (j : ℕ) :=
  ∀ l, List.length l ≤ j → ∑ a ∈ s with event l a, w a = 0

theorem empty_test {s : Finset (I → O)} {w : (I → O) → M} {j : ℕ}
    (h : Silent s w j) : ∑ a ∈ s, w a = 0 := by
  simpa [event] using h [] (Nat.zero_le j)

theorem split_test {s : Finset (I → O)} {w : (I → O) → M} {j : ℕ}
    (h : Silent s w (j+1)) (i : I) (p : O → Prop) [DecidablePred p] :
    Silent (s.filter fun a => p (a i)) w j := by
  intro l hl
  rw [filter_filter]
  convert h ((i,p) :: l) (Nat.succ_le_succ hl) using 2
  ext a
  simp [event]

theorem second_row {s : Finset (I → O)} {w : (I → O) → M} {j : ℕ}
    (h : Silent s w j) {a : I → O} (ha : a ∈ s) (ne : w a ≠ 0) :
    ∃ b ∈ s, b ≠ a ∧ w b ≠ 0 := by
  by_contra! hn
  apply ne
  rw [← sum_eq_single a hn (fun hh => (hh ha).elim)]
  exact empty_test h

/-- A first visible distinction of order j+1 needs 2^(j+1) different rows. -/
theorem doubling {s : Finset (I → O)} {w : (I → O) → M} {j : ℕ}
    (h : Silent s w j) {a : I → O} (ha : a ∈ s) (ne : w a ≠ 0) :
    2^(j+1) ≤ s.card := by
  induction j generalizing s a with
  | zero =>
    obtain ⟨b,hb,d,_⟩ := second_row h ha ne
    have l : ({b,a} : Finset (I → O)) ⊆ s := by simp [insert_subset_iff,ha,hb]
    simpa [d] using card_le_card l
  | succ j ih =>
    obtain ⟨b,hb,d,hn⟩ := second_row h ha ne
    obtain ⟨i,hi⟩ : ∃ i, b i ≠ a i := by
      by_contra! he
      exact d (funext he)
    have l := ih (split_test h i (fun x => x = a i))
      (mem_filter.mpr ⟨ha,rfl⟩) ne
    have r := ih (split_test h i (fun x => x ≠ a i))
      (mem_filter.mpr ⟨hb,hi⟩) hn
    have t := card_filter_add_card_filter_not (s := s) (fun z : I → O => z i = a i)
    rw [pow_succ,mul_two]
    exact (Nat.add_le_add l r).trans_eq t

theorem log_test (s : Finset (I → O)) (w : (I → O) → M)
    (j : ℕ) (hj : s.card < 2^(j+1)) :
    Silent s w j ↔ ∀ a ∈ s, w a = 0 := by
  constructor
  · intro h a ha
    by_contra ne
    exact hj.not_ge (doubling h ha ne)
  · intro z l _
    exact sum_eq_zero fun a ha => z _ (mem_filter.mp ha).1

def push [Fintype X] (r : X → I → O) (w : X → M) (a : I → O) :=
  ∑ x ∈ fibre r a, w x

theorem total [Fintype X] (r : X → I → O) (w : X → M)
    (l : List (I × (O → Prop))) :
    ∑ a ∈ names r with event l a, push r w a =
      ∑ x : X with event l (r x), w x := by
  rw [sum_filter, sum_filter]
  apply sum_image' (fun x => if event l (r x) then w x else 0)
  intro x _
  split
  · next e =>
      apply sum_congr rfl
      intro y hy
      simp [(mem_filter.mp hy).2,e]
  · next e =>
      symm
      apply sum_eq_zero
      intro y hy
      simp [(mem_filter.mp hy).2,e]

theorem balance_test [Fintype X] (r : X → I → O) (w : X → M) :
    Balanced r w ↔ Silent (names r) (push r w) (Nat.log 2 (names r).card) := by
  rw [log_test _ _ _ (Nat.lt_pow_succ_log_self (by decide) _)]
  refine ⟨fun h a _ => h a, fun h a => ?_⟩
  by_cases ha : a ∈ names r
  · exact h a ha
  apply sum_eq_zero
  intro x hx
  exact (ha (mem_image.mpr ⟨x, mem_univ _,(mem_filter.mp hx).2⟩)).elim

theorem entropy_test {A : Type*} [Fintype X] (δ : A → X → Option X) (r : X → O)
    (k : ℕ) (w : X → ℝ) (hw : ∀ i, 0 < w i) (q : X → Bool) :
    (∃ s : X → Fin k, Stable δ (joint r s) ∧
      measure (joint r s) w (signed w q) C = ∑ x, w x ∧
      measure (joint r s) w (signed w q) U = ∑ x, w x) ↔
    (∀ o, width δ r o ≤ k) ∧
    Silent (names (future δ r)) (push (future δ r) (signed w q))
      (Nat.log 2 (names (future δ r)).card) := by
  rw [reusable_maximum δ r k w hw q,balance_test]

end
end F43

#print axioms F43.empty_test
#print axioms F43.split_test
#print axioms F43.second_row
#print axioms F43.doubling
#print axioms F43.log_test
#print axioms F43.total
#print axioms F43.balance_test
#print axioms F43.entropy_test
