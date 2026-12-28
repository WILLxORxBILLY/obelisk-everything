import Mathlib
/-! # Real or complex? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 28, 2026.
A readable word squares to plus one. On a bare pair x, j and y = x j all square to minus one (steps 23, 64), so a reading of them needs an i: a kept item J with J J = -1 that is silent to the pair (step 62). -/
namespace RealOrComplex
/-! ## Part 1. Any group of words with a minus m -/
section general
variable {G : Type*} [Group G] (m : G)
/-- **1. Nothing fixes whether two i's agree.** H = the kept words, χ = their answers. Let c go round the words of H and stay in H. Then the answers seen after that are again a record: the same on every word that is silent to c, and the opposite on every word that is other to c. So if c is other to J2 and silent to everything else that the two starts keep, then J1 J2 may be plus or minus, and no other answer changes. -/
theorem the_other_record (H : Subgroup G) (χ : H →* ℤˣ) (hm : m ∈ H) (minus : χ ⟨m, hm⟩ = -1) (c : G) (stay : ∀ h ∈ H, c * h * c⁻¹ ∈ H) :
    ∃ χ' : H →* ℤˣ, (∀ h : H, c * h = h * c → χ' h = χ h) ∧ (∀ h : H, c * h = m * (h * c) → χ' h = -χ h) := by
  refine ⟨⟨⟨fun h => χ ⟨c * h * c⁻¹, stay h h.2⟩, ?_⟩, ?_⟩, ?_, ?_⟩
  · refine Eq.trans (congrArg χ ?_) (map_one χ); ext; simp
  · intro a b; simp only; rw [← map_mul]; congr 1; ext; simp [mul_assoc]
  · intro h e; show χ _ = χ h; congr 1; ext; show c * h * c⁻¹ = h; rw [e, mul_assoc, mul_inv_cancel, mul_one]
  · intro h e
    have : (⟨c * h * c⁻¹, stay h h.2⟩ : H) = ⟨m, hm⟩ * h := by ext; show c * h * c⁻¹ = m * h; rw [e, mul_assoc, mul_assoc, mul_inv_cancel, mul_one]
    show χ _ = -χ h; rw [this, map_mul, minus, neg_one_mul]
end general
/-! ## Part 2. The words of the test with two sources. Four bare pairs: a, b, b', c (bits 0 to 3). Source one holds a and b, and the item J1. Source two holds b' and c, and the item J2. W2 = the item that J2 is other to. -/
/-- minus?, x bits, j bits, J bits (J1 = 1, J2 = 2), W bits -/
structure W where (s : Bool) (x z J K : Nat) deriving DecidableEq
def par (n : Nat) : Bool := (List.range 4).foldl (fun t i => xor t (n.testBit i)) false
/-- x x = j j = J J = -1, j x = - x j, W J = - J W -/
def mul (a b : W) : W := ⟨xor (xor a.s b.s) (xor (xor (par (Nat.land a.z b.x)) (xor (par (Nat.land a.x b.x)) (par (Nat.land a.z b.z)))) (xor (par (Nat.land a.J b.J)) (par (Nat.land a.K b.J)))), Nat.xor a.x b.x, Nat.xor a.z b.z, Nat.xor a.J b.J, Nat.xor a.K b.K⟩
instance : Mul W := ⟨mul⟩
def one : W := ⟨false, 0, 0, 0, 0⟩
def neg (a : W) : W := ⟨!a.s, a.x, a.z, a.J, a.K⟩
/-- letter l (0 = x, 1 = j, 2 = y) on pair p -/
def let' (l p : Nat) : W := if l = 0 then ⟨false, 2^p, 0, 0, 0⟩ else if l = 1 then ⟨false, 0, 2^p, 0, 0⟩ else ⟨false, 2^p, 2^p, 0, 0⟩
def J1 : W := ⟨false, 0, 0, 1, 0⟩
def J2 : W := ⟨false, 0, 0, 2, 0⟩
def W2 : W := ⟨false, 0, 0, 0, 2⟩
/-- **2. On a bare pair nothing is readable without an i, and with one all three letters are.** -/
theorem needs_an_i : ∀ l < 3, let' l 0 * let' l 0 = neg one ∧ (J1 * let' l 0) * (J1 * let' l 0) = one := by decide
/-- **3. What the middle reads joins the ends.** For each letter l: (l on a, l on b), (l on b, l on b') and (l on b', l on c) multiply to l on a and c. So the middle knows the answer of l l on the ends, for all three letters. -/
theorem the_ends_are_joined : ∀ l < 3, (let' l 0 * let' l 1) * (let' l 1 * let' l 2) * (let' l 2 * let' l 3) = let' l 0 * let' l 3 := by decide
/-- **4. But the ends read with their own i's.** The product of their two answers is the answer of l l times the answer of J1 J2, with the same J1 J2 for all three letters. -/
theorem the_ends_read_with_their_own : ∀ l < 3, (J1 * let' l 0) * (J2 * let' l 3) = (J1 * J2) * (let' l 0 * let' l 3) := by decide
/-- **5. And J1 J2 is open.** W2 is other to J1 J2 and silent to all that the two sources keep and that the middle reads. So by 1 both answers of J1 J2 go with the same record. -/
theorem nothing_tells_the_two_i : W2 * (J1 * J2) = neg ((J1 * J2) * W2) ∧ (∀ l < 3, W2 * (let' l 0 * let' l 1) = (let' l 0 * let' l 1) * W2 ∧ W2 * (let' l 2 * let' l 3) = (let' l 2 * let' l 3) * W2 ∧ W2 * (let' l 1 * let' l 2) = (let' l 1 * let' l 2) * W2) := by decide
/-- **6. With one i for both, nothing is open:** J J = -1. -/
theorem one_i_nothing_open : J1 * J1 = neg one := by decide
/-! ## Part 3. The score (Renou and others 2021). Three Bell numbers, for the letters 1 2, 1 3 and 2 3. In each the far end reads two directions (a, b) and (a, -b) between the two letters, so that the number is 2 a c + 2 b c', with c, c' = the products of the two ends' answers for the letters. -/
def score (a12 b12 a13 b13 a23 b23 c1 c2 c3 : ℝ) : ℝ := (2 * a12 * c1 + 2 * b12 * c2) + (2 * a13 * c1 + 2 * b13 * c3) + (2 * a23 * c2 + 2 * b23 * c3)
/-- **7. One i for all:** all three products are right. With the first port beyond the words, (3/5, 4/5), the score is 42/5 = 8.4, and with the port (20/29, 21/29) it is 246/29 = 8.48. Both are above 7.66 and above the measured 8.09. -/
theorem one_i_passes : score (3/5) (4/5) (3/5) (4/5) (3/5) (4/5) 1 1 1 = 42 / 5 ∧ score (20/29) (21/29) (20/29) (21/29) (20/29) (21/29) 1 1 1 = 246 / 29 ∧ (42 / 5 : ℝ) > 8.09 ∧ (8.09 : ℝ) > 7.66 := by
  unfold score; norm_num
/-- **8. Each source its own i:** half of the time all three products are turned round. The middle can see that, but it can answer only with one of its four words, and they put right two letters of the three. Say that letter 3 is given up. Then the mean of (1, 1, 1) and (1, 1, -1) is at most 4 + 2 √2 = 6.83, for all directions. -/
theorem own_i_fails (a12 b12 a13 b13 a23 b23 : ℝ) (h12 : a12 ^ 2 + b12 ^ 2 ≤ 1) (h13 : a13 ^ 2 + b13 ^ 2 ≤ 1) (h23 : a23 ^ 2 + b23 ^ 2 ≤ 1) :
    (score a12 b12 a13 b13 a23 b23 1 1 1 + score a12 b12 a13 b13 a23 b23 1 1 (-1)) / 2 ≤ 4 + 2 * √2 ∧ (4 + 2 * √2 : ℝ) < 7.66 := by
  have s : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have p : 0 ≤ √2 := Real.sqrt_nonneg 2
  constructor
  · have h : a12 + b12 ≤ √2 := by apply Real.le_sqrt_of_sq_le; nlinarith [sq_nonneg (a12 - b12)]
    have h1 : a13 ≤ 1 := by nlinarith [sq_nonneg b13, sq_nonneg (a13 - 1)]
    have h2 : a23 ≤ 1 := by nlinarith [sq_nonneg b23, sq_nonneg (a23 - 1)]
    unfold score; linarith
  · nlinarith [sq_nonneg (√2 - 1.5)]
/-- the four words of the middle: signs for the letters whose product is minus one. A record with all three turned round has product plus one, and agrees with some word of the middle in two letters, never in three. -/
theorem two_of_three : ∀ c1 c2 c3 : Bool, xor (xor c1 c2) c3 = true → ∀ d1 d2 d3 : Bool, xor (xor d1 d2) d3 = true → ((c1 == !d1) && (c2 == !d2) && (c3 == !d3)) = false := by decide
/-! ## Part 4. The test on three sides of `Joint.lean`, on bare pairs, each side with its own i from the one source -/
structure V where (s : Bool) (x z J : Nat) deriving DecidableEq
def vm (a b : V) : V := ⟨xor (xor a.s b.s) (xor (xor (par (Nat.land a.z b.x)) (xor (par (Nat.land a.x b.x)) (par (Nat.land a.z b.z)))) (par (Nat.land a.J b.J))), Nat.xor a.x b.x, Nat.xor a.z b.z, Nat.xor a.J b.J⟩
def r (x z : Nat) : V := ⟨false, x, z, 7⟩
/-- **9. It stands.** Read with J1 J2 J3, the place and its three edges are silent to each other and square to one, and the loop is minus the place. -/
theorem three_sides_stand : ([r 7 0, r 4 3, r 2 5, r 1 6].all fun a => vm a a == ⟨false, 0, 0, 0⟩ && [r 7 0, r 4 3, r 2 5, r 1 6].all fun b => vm a b == vm b a) = true ∧ vm (vm (r 4 3) (r 2 5)) (r 1 6) = ⟨true, 7, 0, 7⟩ := by decide
end RealOrComplex
#print axioms RealOrComplex.the_other_record
#print axioms RealOrComplex.the_ends_read_with_their_own
#print axioms RealOrComplex.nothing_tells_the_two_i
#print axioms RealOrComplex.one_i_passes
#print axioms RealOrComplex.own_i_fails
#print axioms RealOrComplex.three_sides_stand
