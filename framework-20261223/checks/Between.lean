import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Group.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic
/-! # Words stop at two, ports do not. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 442)
Two who share a start. One asks a or a', the other asks b or b'. For each pair of askings take how often they agree less how often they do not. Add three of these and take away the fourth: call it S.
1. `words_stop_at_two`  words with signs. K: all signed words that are facts, closed under products, and never a word with both signs. A reading is 1 on a fact, -1 on the opposite of a fact, and 0 on a name (steps 64 and 438). Then S is at most 2, whatever is held, in every start.
   `mix_stops_at_two`   the same for any mix of such worlds.
2. `whole`              ports. [q, w]^2 is how much w is other to q (step 78). With the count for the opposite port it makes the whole.
3. `over_two`           four ports with whole numbers: (1,0), (1,1), (3,1), (3,-1). By the counts of step 78 the shares that agree are 9 of 10, 9 of 10, 8 of 10 and 2 of 10, and S is 14/5.
4. `never_over_eight`   for all ports S^2 is at most 8. -/
namespace Between
open Classical in
/-- what is read: 1 on a fact, -1 on the opposite of a fact, 0 on a name -/
noncomputable def read {G : Type*} [Group G] (K : Subgroup G) (e w : G) : ℤ := if w ∈ K then 1 else if e * w ∈ K then -1 else 0
theorem read_le {G : Type*} [Group G] (K : Subgroup G) (e w : G) : read K e w ≤ 1 ∧ -1 ≤ read K e w := by unfold read; split_ifs <;> constructor <;> norm_num
theorem one_iff {G : Type*} [Group G] (K : Subgroup G) (e w : G) : read K e w = 1 ↔ w ∈ K := by unfold read; split_ifs <;> simp_all
theorem words_stop_at_two {G : Type*} [Group G] (K : Subgroup G) (e a a' b b' : G) (ec : ∀ g, e * g = g * e) (two : e ∉ K) (aa : a * a = 1) (aa' : a' * a' = 1) (bb : b * b = 1) (bb' : b' * b' = 1) (ab : a * b = b * a) (ab' : a * b' = b' * a) (a'b : a' * b = b * a') (a'b' : a' * b' = b' * a') :
    read K e (a * b) + read K e (a * b') + read K e (a' * b) - read K e (a' * b') ≤ 2 := by
  have m (w : G) (h : w ∈ K) : e * w ∉ K := fun h' => two (by simpa using K.mul_mem h' (K.inv_mem h))
  have neg (w : G) (h : read K e w = -1) : e * w ∈ K := by
    by_contra h2; unfold read at h
    by_cases h1 : w ∈ K
    · rw [if_pos h1] at h; norm_num at h
    · rw [if_neg h1, if_neg h2] at h; norm_num at h
  obtain ⟨u1, l1⟩ := read_le K e (a * b); obtain ⟨u2, l2⟩ := read_le K e (a * b'); obtain ⟨u3, l3⟩ := read_le K e (a' * b); obtain ⟨u4, l4⟩ := read_le K e (a' * b')
  by_contra no; push_neg at no
  -- three of the four are as large as can be, and the product of these three settles the fourth
  have p4 : a * b ∈ K → a * b' ∈ K → a' * b ∈ K → a' * b' ∈ K := fun h1 h2 h3 => by
    have h := K.mul_mem (K.mul_mem h3 h1) h2
    rwa [show a' * b * (a * b) * (a * b') = a' * b' by rw [show a' * b * (a * b) * (a * b') = a' * b * (a * b * a) * b' by group, ab, show b * a * a = b * (a * a) by group, aa, mul_one, show a' * b * b * b' = a' * (b * b) * b' by group, bb, mul_one]] at h
  have p3 : a * b ∈ K → a * b' ∈ K → e * (a' * b') ∈ K → e * (a' * b) ∈ K := fun h1 h2 h4 => by
    have h := K.mul_mem (K.mul_mem h4 h2) h1
    rwa [show e * (a' * b') * (a * b') * (a * b) = e * (a' * b) by rw [show e * (a' * b') * (a * b') * (a * b) = e * (a' * b' * (a * b' * a) * b) by group, ab', show b' * a * a = b' * (a * a) by group, aa, mul_one, show a' * b' * b' * b = a' * (b' * b') * b by group, bb', mul_one]] at h
  have p2 : a * b ∈ K → a' * b ∈ K → e * (a' * b') ∈ K → e * (a * b') ∈ K := fun h1 h3 h4 => by
    have h := K.mul_mem (K.mul_mem h1 h3) h4
    rwa [show a * b * (a' * b) * (e * (a' * b')) = e * (a * b') by rw [← mul_assoc _ e, ← ec, show e * (a * b * (a' * b)) * (a' * b') = e * (a * (b * (a' * b) * a') * b') by group, a'b, show b * (b * a') * a' = (b * b) * (a' * a') by group, bb, aa', mul_one, mul_one]] at h
  have p1 : a * b' ∈ K → a' * b ∈ K → e * (a' * b') ∈ K → e * (a * b) ∈ K := fun h2 h3 h4 => by
    have h := K.mul_mem (K.mul_mem h2 h4) h3
    rwa [show a * b' * (e * (a' * b')) * (a' * b) = e * (a * b) by rw [← mul_assoc _ e, ← ec, show e * (a * b') * (a' * b') * (a' * b) = e * (a * (b' * (a' * b') * a') * b) by group, a'b', show b' * (b' * a') * a' = (b' * b') * (a' * a') by group, bb', aa', mul_one, mul_one]] at h
  have k1 := one_iff K e (a * b); have k2 := one_iff K e (a * b'); have k3 := one_iff K e (a' * b)
  have cases : (read K e (a * b) = 1 ∧ read K e (a * b') = 1 ∧ read K e (a' * b) = 1) ∨ (read K e (a * b) = 1 ∧ read K e (a * b') = 1 ∧ read K e (a' * b') = -1) ∨ (read K e (a * b) = 1 ∧ read K e (a' * b) = 1 ∧ read K e (a' * b') = -1) ∨ (read K e (a * b') = 1 ∧ read K e (a' * b) = 1 ∧ read K e (a' * b') = -1) := by omega
  have minus (w : G) (h : e * w ∈ K) : read K e w = -1 := by
    have n : w ∉ K := fun h' => m w h' h
    unfold read; rw [if_neg n, if_pos h]
  rcases cases with ⟨h1, h2, h3⟩ | ⟨h1, h2, h4⟩ | ⟨h1, h3, h4⟩ | ⟨h2, h3, h4⟩
  · have := (one_iff K e (a' * b')).2 (p4 (k1.1 h1) (k2.1 h2) (k3.1 h3)); omega
  · have := minus _ (p3 (k1.1 h1) (k2.1 h2) (neg _ h4)); omega
  · have := minus _ (p2 (k1.1 h1) (k3.1 h3) (neg _ h4)); omega
  · have := minus _ (p1 (k2.1 h2) (k3.1 h3) (neg _ h4)); omega
/-- and so does any mix of worlds, each with its own facts: n of them, each counted once -/
theorem mix_stops_at_two {G : Type*} [Group G] (n : ℕ) (K : Fin n → Subgroup G) (e a a' b b' : G) (ec : ∀ g, e * g = g * e) (two : ∀ i, e ∉ K i) (aa : a * a = 1) (aa' : a' * a' = 1) (bb : b * b = 1) (bb' : b' * b' = 1) (ab : a * b = b * a) (ab' : a * b' = b' * a) (a'b : a' * b = b * a') (a'b' : a' * b' = b' * a') :
    ∑ i, read (K i) e (a * b) + ∑ i, read (K i) e (a * b') + ∑ i, read (K i) e (a' * b) - ∑ i, read (K i) e (a' * b') ≤ 2 * n := by
  rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
  refine (Finset.sum_le_sum fun i _ => words_stop_at_two (K i) e a a' b b' ec (two i) aa aa' bb bb' ab ab' a'b a'b').trans ?_
  simp [mul_comm]
/-! ## Ports, by the counts of step 78 -/
/-- how much w is other to q -/
def other (q w : ℤ × ℤ) : ℤ := (q.1 * w.2 - q.2 * w.1) ^ 2
/-- the opposite port -/
def opp (q : ℤ × ℤ) : ℤ × ℤ := (-q.2, q.1)
def size (q : ℤ × ℤ) : ℤ := q.1 ^ 2 + q.2 ^ 2
theorem whole (q w : ℤ × ℤ) : other q w + other (opp q) w = size q * size w := by unfold other opp size; ring
/-- agree less not agree, as a share of the whole -/
def lean (q w : ℤ × ℤ) : ℚ := (other (opp q) w - other q w) / (size q * size w)
theorem same_port (q : ℤ × ℤ) : other q q = 0 := by unfold other; ring
theorem over_two : other (opp (1, 0)) (3, 1) = 9 ∧ size (1, 0) * size (3, 1) = 10 ∧ other (opp (1, 0)) (3, -1) = 9 ∧ other (opp (1, 1)) (3, 1) = 16 ∧ size (1, 1) * size (3, 1) = 20 ∧ other (opp (1, 1)) (3, -1) = 4 ∧ lean (1, 0) (3, 1) + lean (1, 0) (3, -1) + lean (1, 1) (3, 1) - lean (1, 1) (3, -1) = 14 / 5 := by
  unfold lean other opp size; norm_num
theorem never_over_eight (a₁ a₂ c₁ c₂ b₁ b₂ d₁ d₂ : ℝ) (a : a₁ ^ 2 + a₂ ^ 2 = 1) (c : c₁ ^ 2 + c₂ ^ 2 = 1) (b : b₁ ^ 2 + b₂ ^ 2 = 1) (d : d₁ ^ 2 + d₂ ^ 2 = 1) :
    ((a₁ * b₁ + a₂ * b₂) + (a₁ * d₁ + a₂ * d₂) + (c₁ * b₁ + c₂ * b₂) - (c₁ * d₁ + c₂ * d₂)) ^ 2 ≤ 8 := by
  have cs (x y u v : ℝ) (h : x ^ 2 + y ^ 2 = 1) : (x * u + y * v) ^ 2 ≤ u ^ 2 + v ^ 2 := by nlinarith [sq_nonneg (x * v - y * u), congrArg (· * (u ^ 2 + v ^ 2)) h]
  have h1 := cs a₁ a₂ (b₁ + d₁) (b₂ + d₂) a
  have h2 := cs c₁ c₂ (b₁ - d₁) (b₂ - d₂) c
  nlinarith [sq_nonneg ((a₁ * (b₁ + d₁) + a₂ * (b₂ + d₂)) - (c₁ * (b₁ - d₁) + c₂ * (b₂ - d₂)))]
end Between
#print axioms Between.words_stop_at_two
#print axioms Between.mix_stops_at_two
#print axioms Between.whole
#print axioms Between.same_port
#print axioms Between.over_two
#print axioms Between.never_over_eight
