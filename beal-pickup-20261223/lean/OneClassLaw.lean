import Init
set_option maxRecDepth 100000
/-!
Lane claude/charming-lamport-jwhw0a, 1 January 2027, NEW-RESULTS section 46: the one-class law at 3.
A is a list of integers all divisible by 3 (A translated into 3Z), B a list whose entries are each = 0 or each = 0 or 1
(mod 3) -- one other class --, and 7 * S_j(B) = m * S_j(A) for j = 4, 5, 6 (equal normalized power means, |A| = 7).
Then the number of entries of B that are = 1 (mod 3) is divisible by 81.  The same for the class 2 (x -> -x).
Proof: the certificate 67 + 3 x^4 + 6 x^5 + 5 x^6 = 0 (mod 81) for every x = 1 (mod 3) (and 3 x^4 + 6 x^5 + 5 x^6 = 0 for
x = 0 (mod 3)); summing over B gives 67 N = 0 (mod 81).  Kernel-checked residue facts by `decide`.
-/
namespace OneClassLaw

def S (l : List Int) (j : Nat) : Int := (l.map (· ^ j)).sum
/-- indicator of the class c (mod 3), as an integer -/
def ind (c : Int) (x : Int) : Int := if x % 3 = c then 1 else 0
def cnt (c : Int) (l : List Int) : Int := (l.map (ind c)).sum

theorem pow_mod81 (x : Int) (k : Nat) : x ^ k % 81 = (x % 81) ^ k % 81 := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Int.pow_succ, Int.pow_succ, Int.mul_emod, ih]
    conv => rhs; rw [Int.mul_emod]
    simp only [Int.emod_emod]

/-- the residue facts, for every residue r mod 81 (27 with r = 1 mod 3, 27 with r = 0 mod 3, 27 with r = 2 mod 3) -/
theorem cert_fin : ∀ r : Fin 81,
    ((r.val : Int) % 3 = 1 → (67 + 3 * (r.val : Int) ^ 4 + 6 * (r.val : Int) ^ 5 + 5 * (r.val : Int) ^ 6) % 81 = 0) ∧
    ((r.val : Int) % 3 = 2 → (67 + 3 * (r.val : Int) ^ 4 - 6 * (r.val : Int) ^ 5 + 5 * (r.val : Int) ^ 6) % 81 = 0) ∧
    ((r.val : Int) % 3 = 0 → (r.val : Int) ^ 4 % 81 = 0 ∧ (r.val : Int) ^ 5 % 81 = 0 ∧ (r.val : Int) ^ 6 % 81 = 0) := by
  decide

theorem red (x : Int) : ∃ r : Fin 81, x % 81 = (r.val : Int) ∧ x % 3 = (r.val : Int) % 3 := by
  have h0 : 0 ≤ x % 81 := Int.emod_nonneg x (by decide)
  have h1 : x % 81 < 81 := Int.emod_lt_of_pos x (by decide)
  refine ⟨⟨(x % 81).toNat, by omega⟩, by simp; omega, ?_⟩
  simp
  have : (x % 81).toNat = x % 81 := Int.toNat_of_nonneg h0
  omega

theorem elem1 (x : Int) (h : x % 3 = 0 ∨ x % 3 = 1) : (67 * ind 1 x + 3 * x ^ 4 + 6 * x ^ 5 + 5 * x ^ 6) % 81 = 0 := by
  obtain ⟨r, hr, h3⟩ := red x
  have c := cert_fin r
  have e4 := pow_mod81 x 4; have e5 := pow_mod81 x 5; have e6 := pow_mod81 x 6
  rw [hr] at e4 e5 e6
  unfold ind
  rcases h with h | h
  · have hc := c.2.2 (by omega)
    have : ¬ (x % 3 = 1) := by omega
    simp [this]; omega
  · have hc := c.1 (by omega)
    simp [h]; omega

theorem elem2 (x : Int) (h : x % 3 = 0 ∨ x % 3 = 2) : (67 * ind 2 x + 3 * x ^ 4 - 6 * x ^ 5 + 5 * x ^ 6) % 81 = 0 := by
  obtain ⟨r, hr, h3⟩ := red x
  have c := cert_fin r
  have e4 := pow_mod81 x 4; have e5 := pow_mod81 x 5; have e6 := pow_mod81 x 6
  rw [hr] at e4 e5 e6
  unfold ind
  rcases h with h | h
  · have hc := c.2.2 (by omega)
    have : ¬ (x % 3 = 2) := by omega
    simp [this]; omega
  · have hc := c.2.1 (by omega)
    simp [h]; omega

theorem sum1 (l : List Int) (h : ∀ x ∈ l, x % 3 = 0 ∨ x % 3 = 1) :
    (67 * cnt 1 l + 3 * S l 4 + 6 * S l 5 + 5 * S l 6) % 81 = 0 := by
  induction l with
  | nil => simp [cnt, S]
  | cons x l ih =>
    have hx := elem1 x (h x (by simp))
    have hl := ih (fun y hy => h y (by simp [hy]))
    simp only [cnt, S, List.map_cons, List.sum_cons] at *
    omega

theorem sum2 (l : List Int) (h : ∀ x ∈ l, x % 3 = 0 ∨ x % 3 = 2) :
    (67 * cnt 2 l + 3 * S l 4 - 6 * S l 5 + 5 * S l 6) % 81 = 0 := by
  induction l with
  | nil => simp [cnt, S]
  | cons x l ih =>
    have hx := elem2 x (h x (by simp))
    have hl := ih (fun y hy => h y (by simp [hy]))
    simp only [cnt, S, List.map_cons, List.sum_cons] at *
    omega

theorem A81 (A : List Int) (hA : ∀ a ∈ A, a % 3 = 0) (j : Nat) (hj : j = 4 ∨ j = 5 ∨ j = 6) : S A j % 81 = 0 := by
  induction A with
  | nil => simp [S]
  | cons a A ih =>
    have ha := hA a (by simp)
    have hl := ih (fun y hy => hA y (by simp [hy]))
    obtain ⟨r, hr, h3⟩ := red a
    have c := (cert_fin r).2.2 (by omega)
    have e := pow_mod81 a j
    rw [hr] at e
    simp only [S, List.map_cons, List.sum_cons] at *
    rcases hj with hj | hj | hj <;> subst hj <;> omega

theorem inv7 (b p : Int) (h : 7 * b = p) (hp : p % 81 = 0) : b % 81 = 0 := by omega

theorem inv67 (n r : Int) (hr : r % 81 = 0) (s : (67 * n + r) % 81 = 0) : n % 81 = 0 := by omega

theorem comb (b4 b5 b6 : Int) (c4 c5 c6 : Int) (h4 : b4 % 81 = 0) (h5 : b5 % 81 = 0) (h6 : b6 % 81 = 0) :
    (c4 * b4 + c5 * b5 + c6 * b6) % 81 = 0 := by
  rw [Int.add_emod, Int.add_emod (c4 * b4), Int.mul_emod c4, Int.mul_emod c5, Int.mul_emod c6, h4, h5, h6]; simp

/-- The one-class law at 3, in the B16 form (|A| = 7): if A lies in 3Z and B meets only the classes 0 and 1 (mod 3),
equal normalized power means of orders 4, 5, 6 force 81 to divide the number of entries of B in the class 1. -/
theorem one_class_law (A B : List Int) (m : Int) (hA : ∀ a ∈ A, a % 3 = 0) (hB : ∀ b ∈ B, b % 3 = 0 ∨ b % 3 = 1)
    (h4 : 7 * S B 4 = m * S A 4) (h5 : 7 * S B 5 = m * S A 5) (h6 : 7 * S B 6 = m * S A 6) : cnt 1 B % 81 = 0 := by
  have a4 := A81 A hA 4 (by simp); have a5 := A81 A hA 5 (by simp); have a6 := A81 A hA 6 (by simp)
  have m4 : m * S A 4 % 81 = 0 := by rw [Int.mul_emod, a4]; simp
  have m5 : m * S A 5 % 81 = 0 := by rw [Int.mul_emod, a5]; simp
  have m6 : m * S A 6 % 81 = 0 := by rw [Int.mul_emod, a6]; simp
  have b4 := inv7 _ _ h4 m4; have b5 := inv7 _ _ h5 m5; have b6 := inv7 _ _ h6 m6
  have r := comb _ _ _ 3 6 5 b4 b5 b6
  have s := sum1 B hB
  have e : 67 * cnt 1 B + 3 * S B 4 + 6 * S B 5 + 5 * S B 6 = 67 * cnt 1 B + (3 * S B 4 + 6 * S B 5 + 5 * S B 6) := by
    simp only [Int.add_assoc]
  rw [e] at s
  exact inv67 _ _ r s

theorem one_class_law2 (A B : List Int) (m : Int) (hA : ∀ a ∈ A, a % 3 = 0) (hB : ∀ b ∈ B, b % 3 = 0 ∨ b % 3 = 2)
    (h4 : 7 * S B 4 = m * S A 4) (h5 : 7 * S B 5 = m * S A 5) (h6 : 7 * S B 6 = m * S A 6) : cnt 2 B % 81 = 0 := by
  have a4 := A81 A hA 4 (by simp); have a5 := A81 A hA 5 (by simp); have a6 := A81 A hA 6 (by simp)
  have m4 : m * S A 4 % 81 = 0 := by rw [Int.mul_emod, a4]; simp
  have m5 : m * S A 5 % 81 = 0 := by rw [Int.mul_emod, a5]; simp
  have m6 : m * S A 6 % 81 = 0 := by rw [Int.mul_emod, a6]; simp
  have b4 := inv7 _ _ h4 m4; have b5 := inv7 _ _ h5 m5; have b6 := inv7 _ _ h6 m6
  have r := comb _ _ _ 3 (-6) 5 b4 b5 b6
  have s := sum2 B hB
  have e : 67 * cnt 2 B + 3 * S B 4 - 6 * S B 5 + 5 * S B 6 = 67 * cnt 2 B + (3 * S B 4 + -6 * S B 5 + 5 * S B 6) := by
    simp only [Int.sub_eq_add_neg, Int.add_assoc, Int.neg_mul]
  rw [e] at s
  exact inv67 _ _ r s

/-- control: the law is not vacuous and not stronger than stated: 27 entries = 1 satisfy the certificate identity
while their fourth power sum is not 0 mod 81 (so the hypotheses fail, as the law says they must). -/
theorem control27 : (67 * cnt 1 (List.replicate 27 1) + 3 * S (List.replicate 27 1) 4 + 6 * S (List.replicate 27 1) 5
    + 5 * S (List.replicate 27 1) 6) % 81 = 0 ∧ S (List.replicate 27 1) 4 % 81 ≠ 0 := by decide

#print axioms one_class_law
#print axioms one_class_law2
end OneClassLaw
