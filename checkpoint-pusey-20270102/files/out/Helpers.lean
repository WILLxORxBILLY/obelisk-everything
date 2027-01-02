/-! # One helper for each word (step 82). Lean 4.15.0 core, no Mathlib. See `related/Helpers.md`.
n pairs hold a full set of mutually silent words, one word for each string s of n bits; the string 0 is "nothing". The records of the n
pairs are lists of numbers u(x), one for each string x. -/
set_option autoImplicit false
set_option linter.unusedVariables false
namespace Helpers

/-! ## 1. The joint question: helper s is tied to word s. The record that comes out. -/
/-- The answer that word s has on the string x: 0 or 1. -/
def dot : List Bool → List Bool → Bool
  | s :: ss, x :: xs => xor (s && x) (dot ss xs)
  | _, _ => false
/-- In how many words s of n bits (0 included) the strings x and y give the same answer. -/
def same : List Bool → List Bool → Nat
  | x :: xs, y :: ys => if x = y then 2 * same xs ys else 2 ^ xs.length
  | _, _ => 1

/-- All strings of n bits. -/
def all : Nat → List (List Bool)
  | 0 => [[]]
  | n + 1 => (all n).map (false :: ·) ++ (all n).map (true :: ·)
theorem all_length : ∀ n, (all n).length = 2 ^ n
  | 0 => rfl
  | n + 1 => by simp only [all, List.length_append, List.length_map, all_length n, Nat.pow_succ]; omega
theorem mem_length : ∀ n, ∀ s ∈ all n, s.length = n
  | 0, s, h => by simp only [all, List.mem_singleton] at h; subst h; rfl
  | n + 1, s, h => by
      simp only [all, List.mem_append, List.mem_map] at h
      rcases h with ⟨t, ht, e⟩ | ⟨t, ht, e⟩ <;> subst e <;> simp [mem_length n t ht]

theorem split (p : List Bool → Bool) : ∀ l : List (List Bool), l.countP p + l.countP (fun s => !p s) = l.length
  | [] => rfl
  | a :: l => by have := split p l; cases h : p a <;> simp [List.countP_cons, h] <;> omega

/-- `same` really counts the words. -/
theorem same_counts : ∀ (n : Nat) (x y : List Bool), x.length = n → y.length = n →
    (all n).countP (fun s => dot s x == dot s y) = same x y
  | 0, [], [], _, _ => by simp [all, dot, same]
  | n + 1, x :: xs, y :: ys, hx, hy => by
      have hx' : xs.length = n := by simpa using hx
      have hy' : ys.length = n := by simpa using hy
      have ih := same_counts n xs ys hx' hy'
      have sp := split (fun s => dot s xs == dot s ys) (all n)
      rw [ih, all_length] at sp
      have e0 : (all n).countP ((fun s => dot s (x :: xs) == dot s (y :: ys)) ∘ (false :: ·)) = same xs ys := by
        rw [← ih]; apply List.countP_congr; intro s _; simp [dot]
      simp only [all, List.countP_append, List.countP_map, e0]
      by_cases e : x = y
      · subst e
        have e1 : (all n).countP ((fun s => dot s (x :: xs) == dot s (x :: ys)) ∘ (true :: ·)) = same xs ys := by
          rw [← ih]; apply List.countP_congr; intro s _
          have k : ∀ a b c : Bool, (xor (true && c) a == xor (true && c) b) = (a == b) := by decide
          simp only [Function.comp, dot]; rw [k]
        rw [e1]; simp only [same, if_true]; omega
      · have e1 : (all n).countP ((fun s => dot s (x :: xs) == dot s (y :: ys)) ∘ (true :: ·)) = (all n).countP (fun s => !(dot s xs == dot s ys)) := by
          apply List.countP_congr; intro s _
          have k : ∀ a b c d : Bool, c ≠ d → (xor (true && c) a == xor (true && d) b) = !(a == b) := by decide
          simp only [Function.comp, dot]; rw [k _ _ _ _ e]
        rw [e1]; simp only [same, if_neg e, hx']; omega

/-- **Any two different strings agree in exactly half of the words; a string agrees with itself in all of them.** -/
theorem agree_in_half : ∀ (x y : List Bool), x.length = y.length → same x y = if x = y then 2 ^ x.length else 2 ^ x.length / 2
  | [], [], _ => rfl
  | x :: xs, y :: ys, h => by
      have h' : xs.length = ys.length := by simpa using h
      have ih := agree_in_half xs ys h'
      simp only [same, List.cons.injEq, List.length_cons, Nat.pow_succ]
      by_cases e : x = y
      · by_cases f : xs = ys
        · rw [if_pos e, ih, if_pos f, if_pos ⟨e, f⟩]; omega
        · rw [if_pos e, ih, if_neg f, if_neg (fun k => f k.2)]
          have pos : 1 ≤ xs.length := by
            cases xs with
            | nil => cases ys with
              | nil => exact absurd rfl f
              | cons _ _ => simp at h'
            | cons _ _ => simp
          obtain ⟨m, hm⟩ : ∃ m, xs.length = m + 1 := ⟨xs.length - 1, by omega⟩
          rw [hm, Nat.pow_succ]; omega
      · rw [if_neg e, if_neg (fun k => e k.1)]; omega

/-- Two pairs, three helpers, written out. Give helper s the two numbers p = product of t(y) over the strings where word s says 0, and
q = the same where it says 1. The joint question multiplies, for each string x, the number that each helper has for word s on x. The
result is t(x)² times one common factor. So the record (t0², t1², t2², t3²) is asked, for any numbers t. -/
theorem three_helpers_two_pairs {K : Type} (mul : K → K → K) (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)) (comm : ∀ a b, mul a b = mul b a)
    (t0 t1 t2 t3 : K) :
    let m := mul; let T := m (m t0 t1) (m t2 t3)
    let p1 := m t0 t2; let q1 := m t1 t3; let p2 := m t0 t1; let q2 := m t2 t3; let p3 := m t0 t3; let q3 := m t1 t2
    m (m p1 p2) p3 = m T (m t0 t0) ∧ m (m q1 p2) q3 = m T (m t1 t1) ∧ m (m p1 q2) q3 = m T (m t2 t2) ∧ m (m q1 q2) p3 = m T (m t3 t3) := by
  have : Std.Associative mul := ⟨assoc⟩
  have : Std.Commutative mul := ⟨comm⟩
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ac_rfl

/-! ## 2. Without a helper off the words nothing new is asked. -/
/-- Ask any set of mutually silent joint words of a witness and its helpers, where the helpers hold only words: then the parts that fall
on the witness are mutually silent too. So the question is just a word question about the witness. Any world, any size. -/
theorem words_only_ask_words {V H : Type} (B : V → V → Bool) (BH : H → H → Bool) (Held : H → Prop)
    (held : ∀ h k, Held h → Held k → BH h k = false) (p p' : V) (h h' : H) (hh : Held h) (hh' : Held h')
    (asked : xor (B p p') (BH h h') = false) : B p p' = false := by
  rw [held h h' hh hh', Bool.xor_false] at asked; exact asked
/-- On one pair, mutually silent words are the same word (F5). So such an answer is a multiple of 1 + word or 1 − word, and its pools
t + aX + bY + cZ have |a| + |b| + |c| ≤ t. Every table with readings from −D to D gives them a share that is not negative: also 1, 1, 1. -/
theorem word_pools_refuse_nothing (t D a b c x y z : Int) (a' b' c' : Int) (ha : a ≤ a' ∧ -a ≤ a') (hb : b ≤ b' ∧ -b ≤ b') (hc : c ≤ c' ∧ -c ≤ c')
    (small : a' + b' + c' ≤ t) (hD : 0 ≤ D) (hx : -D ≤ x ∧ x ≤ D) (hy : -D ≤ y ∧ y ≤ D) (hz : -D ≤ z ∧ z ≤ D) :
    0 ≤ t * D + a * x + b * y + c * z := by
  have term : ∀ u u' v : Int, (u ≤ u' ∧ -u ≤ u') → (-D ≤ v ∧ v ≤ D) → 0 ≤ u' * D + u * v := by
    intro u u' v hu hv
    rcases Int.le_total 0 v with h | h
    · have h1 := Int.mul_le_mul_of_nonneg_left hv.2 (show 0 ≤ u' by omega)
      have h2 := Int.mul_le_mul_of_nonneg_right hu.2 h
      rw [Int.neg_mul] at h2; omega
    · have h1 := Int.mul_le_mul_of_nonneg_left (show -v ≤ D by omega) (show 0 ≤ u' by omega)
      have h2 := Int.mul_le_mul_of_nonneg_right hu.1 (show 0 ≤ -v by omega)
      rw [Int.mul_neg] at h1 h2; rw [Int.mul_neg] at h2; omega
  have k1 := term a a' x ha hx; have k2 := term b b' y hb hy; have k3 := term c c' z hc hz
  have k4 := Int.mul_le_mul_of_nonneg_right small hD
  rw [Int.add_mul, Int.add_mul] at k4; omega

/-! ## 3. One kind of helper is enough: 3-4-5. -/
/-- k helpers with the table (3, 4, 0) of 5, tied to one word, act as the number (3 + 4i)^k, out of 5^k. -/
def power : Nat → Int × Int
  | 0 => (1, 0)
  | k + 1 => (3 * (power k).1 - 4 * (power k).2, 4 * (power k).1 + 3 * (power k).2)
/-- **It never comes back to a word direction**, however many helpers are used: both parts keep the remainders 3 and 4 by 5. -/
theorem never_returns : ∀ k : Nat, (power (k + 1)).1 % 5 = 3 ∧ (power (k + 1)).2 % 5 = 4
  | 0 => by decide
  | k + 1 => by
      have ih := never_returns k
      have e1 : (power (k + 1 + 1)).1 = 3 * (power (k + 1)).1 - 4 * (power (k + 1)).2 := rfl
      have e2 : (power (k + 1 + 1)).2 = 4 * (power (k + 1)).1 + 3 * (power (k + 1)).2 := rfl
      rw [e1, e2]; omega
theorem never_a_word_direction (k : Nat) : (power (k + 1)).1 ≠ 0 ∧ (power (k + 1)).2 ≠ 0 := by
  have h := never_returns k; constructor <;> intro e <;> rw [e] at h <;> omega
/-- It stays on the circle: (3-4-5)^k has length 5^k. -/
theorem stays_on_the_circle : ∀ k : Nat, (power k).1 * (power k).1 + (power k).2 * (power k).2 = 25 ^ k
  | 0 => by decide
  | k + 1 => by
      have ih := stays_on_the_circle k
      obtain ⟨a, ha⟩ : ∃ a, a = (power k).1 := ⟨_, rfl⟩
      obtain ⟨b, hb⟩ : ∃ b, b = (power k).2 := ⟨_, rfl⟩
      show (3 * (power k).1 - 4 * (power k).2) * (3 * (power k).1 - 4 * (power k).2) + (4 * (power k).1 + 3 * (power k).2) * (4 * (power k).1 + 3 * (power k).2) = _
      rw [← ha, ← hb] at ih ⊢
      have s1 : (3 * a - 4 * b) * (3 * a - 4 * b) = 9 * (a * a) - 24 * (a * b) + 16 * (b * b) := by
        rw [Int.sub_mul, Int.mul_sub, Int.mul_sub, Int.mul_assoc, Int.mul_assoc, Int.mul_assoc, Int.mul_assoc, Int.mul_left_comm a 3 a, Int.mul_left_comm a 4 b,
          Int.mul_left_comm b 3 a, Int.mul_left_comm b 4 b, Int.mul_comm b a]; omega
      have s2 : (4 * a + 3 * b) * (4 * a + 3 * b) = 16 * (a * a) + 24 * (a * b) + 9 * (b * b) := by
        rw [Int.add_mul, Int.mul_add, Int.mul_add, Int.mul_assoc, Int.mul_assoc, Int.mul_assoc, Int.mul_assoc, Int.mul_left_comm a 4 a, Int.mul_left_comm a 3 b,
          Int.mul_left_comm b 4 a, Int.mul_left_comm b 3 b, Int.mul_comm b a]; omega
      rw [s1, s2, Int.pow_succ]; omega
/-- **Where 3-4-5 comes from.** Step 9 pools replies (a, b): t = a² + b², x = 2ab, z = a² − b². A single reply with counts −1, 0 or 1 is
always a word: one of x, z is 0 and the other is t or −t. The reply (1, 2) is the first that is not: it gives t = 5, x = 4, z = −3. -/
theorem small_replies_are_words : ∀ a b : Fin 3, let p : Int := (a.val : Int) - 1; let r : Int := (b.val : Int) - 1
    let t := p * p + r * r; let x := 2 * (p * r); let z := p * p - r * r
    (x = 0 ∧ (z = t ∨ z = -t)) ∨ (z = 0 ∧ (x = t ∨ x = -t)) := by decide
theorem reply_one_two : ((1 * 1 + 2 * 2 : Int), (2 * (1 * 2) : Int), (1 * 1 - 2 * 2 : Int)) = (5, 4, -3) := by decide
end Helpers
#print axioms Helpers.small_replies_are_words
#print axioms Helpers.same_counts
#print axioms Helpers.agree_in_half
#print axioms Helpers.three_helpers_two_pairs
#print axioms Helpers.words_only_ask_words
#print axioms Helpers.word_pools_refuse_nothing
#print axioms Helpers.never_returns
#print axioms Helpers.never_a_word_direction
#print axioms Helpers.stays_on_the_circle
