import Std
namespace Delivery

-- An arbitrary adaptive verifier may choose the next transition from its current
-- state. Even with feedback every visible cut is unchanged under triplication.
theorem refine {S : Type} (choose : S → S → S)
    (inv : ∀ s x, choose s (choose s x) = x)
    (a b : Nat → S) (init : a 0 = b 0)
    (one : ∀ i, a (i+1) = choose (a i) (a i))
    (three : ∀ i, b (i+1) = choose (b i) (choose (b i) (choose (b i) (b i)))) :
    ∀ i, a i = b i := by
  intro i
  induction i with
  | zero => exact init
  | succ i ih => rw [one, three, inv, ih]

-- F16: successful test makes no more distinctions than its observable.
theorem invisible {H R : Type} (record : H → R) (goal : H → Bool)
    (a b : H) (same : record a = record b) (different : goal a ≠ goal b) :
    ¬∃ D : R → Bool, ∀ x, D (record x) = goal x := by
  rintro ⟨D,h⟩
  exact different ((h a).symm.trans ((congrArg D same).trans (h b)))

theorem minCount (l : List Nat) (pos : ∀ x ∈ l, 0 < x) :
    l.length ≤ l.sum := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp at pos
    have h := ih pos.2
    simp
    omega

theorem tight (l : List Nat) (pos : ∀ x ∈ l, 0 < x)
    (cap : l.sum ≤ l.length) : ∀ x ∈ l, x = 1 := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp at pos cap
    have h := minCount l pos.2
    simp
    exact ⟨by omega, ih pos.2 (by omega)⟩

-- These hypotheses are obtained from rank, silence and the checksum in the text.
theorem once (l : List Nat) (pos : ∀ x ∈ l, 0 < x)
    (cap : l.sum ≤ l.length + 1)
    (parity : l.sum % 2 = l.length % 2) : ∀ x ∈ l, x = 1 := by
  exact tight l pos (by omega)

-- Disjoint latent sides, observed lower ranks and full observed sum.
theorem split (a b x y : Nat) (l : a ≤ x) (r : b ≤ y)
    (full : x + y ≤ a + b) : a = x ∧ b = y := by omega

theorem oddBound (s t : Nat) (odd : t%2 = 1) (bound : s < t) :
    ∀ k, 0 < k → k ≤ s → 2*k ≠ t ∧ 2*k < 2*t := by
  intro k p q
  omega

def parity3 (x : Nat) := (x ^^^ (x >>> 1) ^^^ (x >>> 2)) &&& 1
-- Packed indices of the rank-three counterexamples, no trusted world label.
def pair (x y : Nat) :=
  parity3 ((x >>> 3) &&& y) ^^^ parity3 ((y >>> 3) &&& x)
def turn (x y : Nat) := if pair x y == 1 then x ^^^ y else y
theorem controls :
    (turn 9 (turn 9 (turn 9 56)) = turn 9 56) ∧
    (turn 19 (turn 26 56) = turn 9 56) ∧
    (pair 7 45 = 0) ∧ (pair 7 36 = 1) ∧
    (pair 7 (9 ^^^ 18 ^^^ 45) = 0) ∧ (pair 7 (9 ^^^ 18 ^^^ 36) = 1) := by
  decide +kernel
#print axioms refine
#print axioms invisible
#print axioms once
#print axioms split
#print axioms oddBound
#print axioms controls
end Delivery
namespace Delivery
-- The two-end heat condition. B(q,d) is the XOR of both initial heats
-- when d=a+b. A cold insertion at either end is the converse witness.
theorem noTwo (qa qb ab : Bool)
    (first : qa = true) (other : qb = true)
    (target : (qa ^^ qb) = true)
    (_second : (qb ^^ ab) = true) : False := by
  simp [first,other] at target

-- A two-productive-turn factorization has a cold second actor at entry,
-- and its mutual pairing with the first actor must be one.
theorem hotPair (qa qb ab : Bool) (target : (qa ^^ qb) = true) :
    (qa = true ∧ (qb ^^ ab) = true) ↔ (qa = true ∧ ab = true) := by
  cases qa <;> cases qb <;> cases ab <;> simp_all
#print axioms noTwo
#print axioms hotPair
end Delivery
