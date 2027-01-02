import Mathlib.Tactic
/-! # Which pair counts do not care whether opposite ways are netted first? Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027
(Maldacena session; CHAIN step 292, an attack on the Pusey session's step 462, `SureIsSure.lean`).
A way is a kind (ℕ) and a sign (Bool). A pair counts p if the two are of one kind and one sign, m if of one kind and opposite
signs, n if of different kinds (a name). The count of a list adds this over all ordered pairs.
* `blind_iff`: taking a way and its opposite out of a list never changes the count, for every list, exactly when m = −p and n = 0.
* `one_way_minus`: a way with its opposite counts nothing only if m = −p (462's demand on a list that is not netted).
* `nonneg_never`: with p > 0 and no pair counting below 0, no list with a way in it counts nothing. -/
namespace NetBlind
variable (p m n : ℤ)
def ans (x y : ℕ × Bool) : ℤ := if x.1 = y.1 then (if x.2 = y.2 then p else m) else n
def count (l : List (ℕ × Bool)) : ℤ := (l.map fun x => (l.map (ans p m n x)).sum).sum
theorem ans_symm (x y : ℕ × Bool) : ans p m n x y = ans p m n y x := by
  unfold ans
  by_cases h1 : x.1 = y.1
  · rw [if_pos h1, if_pos h1.symm]
    by_cases h2 : x.2 = y.2
    · rw [if_pos h2, if_pos h2.symm]
    · rw [if_neg h2, if_neg (fun h => h2 h.symm)]
  · rw [if_neg h1, if_neg (fun h => h1 h.symm)]
theorem count_cons (a : ℕ × Bool) (l : List (ℕ × Bool)) :
    count p m n (a :: l) = ans p m n a a + 2 * (l.map (ans p m n a)).sum + count p m n l := by
  unfold count
  simp only [List.map_cons, List.sum_cons]
  have h : (l.map fun x => ans p m n x a + (l.map (ans p m n x)).sum).sum
      = (l.map (ans p m n a)).sum + (l.map fun x => (l.map (ans p m n x)).sum).sum := by
    rw [List.sum_map_add]; congr 1; congr 1; exact List.map_congr_left (fun x _ => ans_symm p m n x a)
  rw [h]; ring
theorem one_way_minus (k : ℕ) (h : count p m n [(k, true), (k, false)] = 0) : m = -p := by
  simp [count_cons, count, ans] at h; linarith
/-- **Netting a way with its opposite never changes the count, for every list, exactly for (p, −p, 0).** -/
theorem blind_iff : (∀ (k : ℕ) (l : List (ℕ × Bool)), count p m n ((k, true) :: (k, false) :: l) = count p m n l)
    ↔ (m = -p ∧ n = 0) := by
  constructor
  · intro h
    have h0 := h 0 []
    have h1 := h 0 [(1, true)]
    simp [count_cons, count, ans] at h0 h1
    constructor <;> linarith
  · rintro ⟨hm, hn⟩ k l
    rw [count_cons, count_cons]
    have key : (l.map (ans p m n (k, true))).sum + (l.map (ans p m n (k, false))).sum = 0 := by
      rw [← List.sum_map_add]
      apply List.sum_eq_zero
      intro x hx
      simp only [List.mem_map] at hx
      obtain ⟨y, _, rfl⟩ := hx
      unfold ans; subst hm; subst hn
      by_cases h1 : k = y.1 <;> cases hy : y.2 <;> simp [h1, hy]
    simp only [List.map_cons, List.sum_cons]
    have e1 : ans p m n (k, true) (k, true) = p := by simp [ans]
    have e2 : ans p m n (k, true) (k, false) = m := by simp [ans]
    have e3 : ans p m n (k, false) (k, false) = p := by simp [ans]
    rw [e1, e2, e3]; subst hm; linarith
theorem count_nonneg (hp : 0 ≤ p) (hm : 0 ≤ m) (hn : 0 ≤ n) (l : List (ℕ × Bool)) : 0 ≤ count p m n l := by
  induction l with
  | nil => simp [count]
  | cons a l ih =>
    rw [count_cons]
    have h1 : 0 ≤ (l.map (ans p m n a)).sum := by
      apply List.sum_nonneg; intro x hx
      simp only [List.mem_map] at hx
      obtain ⟨y, _, rfl⟩ := hx
      unfold ans; split_ifs <;> assumption
    have h2 : ans p m n a a = p := by simp [ans]
    linarith
/-- **With no pair counting below 0, a list with a way in it never counts nothing.** -/
theorem nonneg_never (hp : 0 < p) (hm : 0 ≤ m) (hn : 0 ≤ n) (a : ℕ × Bool) (l : List (ℕ × Bool)) : 0 < count p m n (a :: l) := by
  rw [count_cons]
  have h0 := count_nonneg p m n hp.le hm hn l
  have h1 : 0 ≤ (l.map (ans p m n a)).sum := by
    apply List.sum_nonneg; intro x hx
    simp only [List.mem_map] at hx
    obtain ⟨y, _, rfl⟩ := hx
    unfold ans; split_ifs <;> linarith
  have h2 : ans p m n a a = p := by simp [ans]
  linarith
end NetBlind
#print axioms NetBlind.one_way_minus
#print axioms NetBlind.blind_iff
#print axioms NetBlind.nonneg_never
