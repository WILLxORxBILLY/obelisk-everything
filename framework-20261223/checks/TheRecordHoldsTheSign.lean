/-! # The record holds the sign. Lean 4.15.0, core only. Agent-written, Dec 28, 2026.
Step 26a: the sign is one global bit, on or off. Decision 2: a thing is how it was made. Here a thing is made from start items 0 .. N-1 by firing, and
`par d i` says whether start item i was used an odd number of times. A rule β gives the sign that order leaves: x_i x_j = (−1)^(β i j) in the chosen
normal form. Two rules belong to one frame when they agree on the comparison (β i j + β j i) and on the squares (β i i) of the start items. Such a
rule needs an order of the start items, which is a choice. The question: does the sign between two things need that choice? -/
namespace TheRecordHoldsTheSign
inductive Item where
  | start (i : Nat) : Item
  | made (u v : Item) : Item
/-- xor of f 0 .. f (n-1) -/
def sum : Nat → (Nat → Bool) → Bool
  | 0, _ => false
  | n + 1, f => xor (sum n f) (f n)
theorem sum_xor (n : Nat) (f g : Nat → Bool) : sum n (fun i => xor (f i) (g i)) = xor (sum n f) (sum n g) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sum, ih]; cases sum n f <;> cases sum n g <;> cases f n <;> cases g n <;> rfl
theorem sum_congr (n : Nat) (f g : Nat → Bool) (h : ∀ i, i < n → f i = g i) : sum n f = sum n g := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sum]; rw [ih fun i l => h i (by omega), h n (by omega)]
theorem sum_false (n : Nat) (f : Nat → Bool) (h : ∀ i, i < n → f i = false) : sum n f = false := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sum]; rw [ih fun i l => h i (by omega), h n (by omega)]; rfl
theorem sum_and (n : Nat) (a : Bool) (f : Nat → Bool) : sum n (fun i => a && f i) = (a && sum n f) := by
  cases a
  · exact sum_false n _ fun _ _ => rfl
  · rfl
theorem sum_swap (n m : Nat) (f : Nat → Nat → Bool) : sum n (fun i => sum m fun j => f i j) = sum m fun j => sum n fun i => f i j := by
  induction n with
  | zero => simp only [sum]; exact (sum_false m _ fun _ _ => rfl).symm
  | succ n ih => simp only [sum]; rw [ih, ← sum_xor]
/-- the rule β carried from start items to sums of them -/
def bil (β : Nat → Nat → Bool) (n : Nat) (p r : Nat → Bool) : Bool := sum n fun i => p i && sum n fun j => r j && β i j
def plus (p r : Nat → Bool) : Nat → Bool := fun i => xor (p i) (r i)
def par : Item → Nat → Bool
  | .start k => fun i => i == k
  | .made u v => plus (par u) (par v)
/-- the sign of a thing by the rule β: the word of its makers, first maker first, brought to normal form -/
def sgn (β : Nat → Nat → Bool) (n : Nat) : Item → Bool
  | .start _ => false
  | .made u v => xor (xor (sgn β n u) (sgn β n v)) (bil β n (par u) (par v))

/-! ## The difference of two rules of one frame sees only what a thing was made from -/
theorem bil_diff (β β' : Nat → Nat → Bool) (n : Nat) (p r : Nat → Bool) :
    xor (bil β n p r) (bil β' n p r) = bil (fun i j => xor (β i j) (β' i j)) n p r := by
  unfold bil; rw [← sum_xor]; refine sum_congr _ _ _ fun i _ => ?_
  have : sum n (fun j => r j && xor (β i j) (β' i j)) = xor (sum n fun j => r j && β i j) (sum n fun j => r j && β' i j) := by
    rw [← sum_xor]; exact sum_congr _ _ _ fun j _ => by cases r j <;> simp
  rw [this]; cases p i <;> simp
def col (γ : Nat → Nat → Bool) (n : Nat) (p : Nat → Bool) (k : Nat) : Bool := sum n fun i => p i && γ i k
def F (γ : Nat → Nat → Bool) : Nat → (Nat → Bool) → Bool
  | 0, _ => false
  | n + 1, p => xor (F γ n p) (p n && col γ n p n)
theorem col_plus (γ : Nat → Nat → Bool) (n : Nat) (p r : Nat → Bool) (k : Nat) : col γ n (plus p r) k = xor (col γ n p k) (col γ n r k) := by
  unfold col plus; rw [← sum_xor]; exact sum_congr _ _ _ fun i _ => by cases p i <;> cases r i <;> cases γ i k <;> rfl
theorem bil_grow (γ : Nat → Nat → Bool) (sy : ∀ i j, γ i j = γ j i) (d : ∀ i, γ i i = false) (n : Nat) (p r : Nat → Bool) :
    bil γ (n + 1) p r = xor (bil γ n p r) (xor (r n && col γ n p n) (p n && col γ n r n)) := by
  have a : sum n (fun i => p i && sum (n + 1) fun j => r j && γ i j) = xor (bil γ n p r) (r n && col γ n p n) := by
    unfold bil col; rw [← sum_and, ← sum_xor]
    exact sum_congr _ _ _ fun i _ => by simp only [sum]; cases p i <;> cases r n <;> simp
  have b : sum (n + 1) (fun j => r j && γ n j) = col γ n r n := by
    simp only [sum, d n]; unfold col; rw [sum_congr n (fun j => r j && γ n j) (fun j => r j && γ j n) fun j _ => by show (r j && γ n j) = (r j && γ j n); rw [sy n j]]; simp
  show xor (sum n fun i => p i && sum (n + 1) fun j => r j && γ i j) (p n && sum (n + 1) fun j => r j && γ n j) = _
  rw [a, b]; cases bil γ n p r <;> cases (r n && col γ n p n) <;> cases (p n && col γ n r n) <;> rfl
theorem F_plus (γ : Nat → Nat → Bool) (sy : ∀ i j, γ i j = γ j i) (d : ∀ i, γ i i = false) (n : Nat) (p r : Nat → Bool) :
    F γ n (plus p r) = xor (xor (F γ n p) (F γ n r)) (bil γ n p r) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [bil_grow γ sy d]; simp only [F, ih, col_plus]
    show xor _ (xor (p n) (r n) && _) = _
    cases F γ n p <;> cases F γ n r <;> cases bil γ n p r <;> cases p n <;> cases r n <;> cases col γ n p n <;> cases col γ n r n <;> rfl
theorem F_start (γ : Nat → Nat → Bool) (n k : Nat) : F γ n (fun i => i == k) = false := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [F, ih]
    by_cases e : n = k
    · subst e
      have : col γ n (fun i => i == n) n = false := sum_false _ _ fun i l => by
        have : (i == n) = false := by simp; omega
        simp [this]
      simp [this]
    · simp [e]
theorem diff_is_F (β β' : Nat → Nat → Bool) (n : Nat) (cmp : ∀ i j, xor (β i j) (β j i) = xor (β' i j) (β' j i)) (sq : ∀ i, β i i = β' i i) (d : Item) :
    xor (sgn β n d) (sgn β' n d) = F (fun i j => xor (β i j) (β' i j)) n (par d) := by
  have sy : ∀ i j, xor (β i j) (β' i j) = xor (β j i) (β' j i) := fun i j => by
    have := cmp i j; revert this; cases β i j <;> cases β j i <;> cases β' i j <;> cases β' j i <;> simp
  have dg : ∀ i, xor (β i i) (β' i i) = false := fun i => by rw [sq i]; cases β' i i <;> rfl
  induction d with
  | start k => simp only [sgn, par]; exact (F_start _ n k).symm
  | made u v iu iv =>
    simp only [par]; rw [F_plus _ sy dg, ← iu, ← iv, ← bil_diff]; simp only [sgn]
    cases sgn β n u <;> cases sgn β n v <;> cases sgn β' n u <;> cases sgn β' n v <;> cases bil β n (par u) (par v) <;> cases bil β' n (par u) (par v) <;> rfl
/-- **1. The sign between two things made from the same start items needs no choice.** Whatever rule is taken, that is, whatever order of the start items,
two such things have the same sign or opposite signs, and which of the two is fixed by how they were made, the comparison, and the start items' squares. -/
theorem no_choice_needed (β β' : Nat → Nat → Bool) (n : Nat) (cmp : ∀ i j, xor (β i j) (β j i) = xor (β' i j) (β' j i)) (sq : ∀ i, β i i = β' i i)
    (d e : Item) (from_same : par d = par e) : xor (sgn β n d) (sgn β n e) = xor (sgn β' n d) (sgn β' n e) := by
  have a := diff_is_F β β' n cmp sq d
  have b := diff_is_F β β' n cmp sq e
  rw [from_same, ← b] at a; revert a
  cases sgn β n d <;> cases sgn β n e <;> cases sgn β' n d <;> cases sgn β' n e <;> simp

/-! ## What it says -/
def cmp (β : Nat → Nat → Bool) (n : Nat) (u v : Item) : Bool := bil (fun i j => xor (β i j) (β j i)) n (par u) (par v)
theorem bil_turned (β : Nat → Nat → Bool) (n : Nat) (p r : Nat → Bool) : bil β n r p = bil (fun i j => β j i) n p r := by
  have e : ∀ (g : Nat → Nat → Bool) (a b : Nat → Bool), bil g n a b = sum n fun i => sum n fun j => a i && (b j && g i j) := fun g a b => by
    unfold bil; exact sum_congr _ _ _ fun i _ => (sum_and n (a i) _).symm
  rw [e, e, sum_swap]
  exact sum_congr _ _ _ fun j _ => sum_congr _ _ _ fun i _ => by cases r i <;> cases p j <;> rfl
/-- **2. [u, v] and [v, u] are opposite exactly when u and v are other.** So for every pair that fires the two are opposite. -/
theorem swap_is_opposite (β : Nat → Nat → Bool) (n : Nat) (u v : Item) : xor (sgn β n (.made u v)) (sgn β n (.made v u)) = cmp β n u v := by
  have c : cmp β n u v = xor (bil β n (par u) (par v)) (bil β n (par v) (par u)) := by
    unfold cmp; rw [bil_turned β n (par u) (par v), bil_diff]
  rw [c]; simp only [sgn]
  cases sgn β n u <;> cases sgn β n v <;> cases bil β n (par u) (par v) <;> cases bil β n (par v) (par u) <;> rfl
theorem bil_plus (β : Nat → Nat → Bool) (n : Nat) (p p' r : Nat → Bool) : bil β n (plus p p') r = xor (bil β n p r) (bil β n p' r) := by
  unfold bil plus; rw [← sum_xor]; exact sum_congr _ _ _ fun i _ => by cases p i <;> cases p' i <;> simp
/-- the charge of a thing: its square, by twos (step 61) -/
def q (β : Nat → Nat → Bool) (n : Nat) (a : Item) : Bool := bil β n (par a) (par a)
/-- **3. A turn done twice.** [[x, a], a] is made from the same start items as x, and it is opposite to x exactly when a is charged (step 26c). -/
theorem twice (β : Nat → Nat → Bool) (n : Nat) (x a : Item) : par (.made (.made x a) a) = par x ∧
    xor (sgn β n (.made (.made x a) a)) (sgn β n x) = q β n a := by
  refine ⟨funext fun i => by simp [par, plus], ?_⟩
  unfold q; simp only [sgn, par]; rw [bil_plus]
  cases sgn β n x <;> cases sgn β n a <;> cases bil β n (par x) (par a) <;> cases bil β n (par a) (par a) <;> rfl
/-- **4. Every frame has such a rule:** from any comparison that is silent on the diagonal and any squares, by some order of the start items. -/
theorem there_is_a_rule (B : Nat → Nat → Bool) (c : Nat → Bool) (sy : ∀ i j, B i j = B j i) (d : ∀ i, B i i = false) :
    ∃ β : Nat → Nat → Bool, (∀ i j, xor (β i j) (β j i) = B i j) ∧ ∀ i, β i i = c i := by
  refine ⟨fun i j => if i < j then B i j else if i = j then c i else false, fun i j => ?_, fun i => by simp⟩
  by_cases a : i < j
  · have h1 : ¬ j < i := by omega
    have h2 : ¬ j = i := by omega
    simp [a, h1, h2]
  · by_cases e : i = j
    · subst e; simp [d]
    · have h1 : j < i := by omega
      simp [a, e, h1, sy i j]
/-- **5. The sign of one thing alone does need a choice.** Two start items, other to each other: by one order [0, 1] has the sign +, by the other −. Both
rules belong to one frame. So the sign is a relation between two things, and no property of one. -/
theorem alone_it_needs_one : ∃ β β' : Nat → Nat → Bool, (∀ i j, xor (β i j) (β j i) = xor (β' i j) (β' j i)) ∧ (∀ i, β i i = β' i i) ∧
    sgn β 2 (.made (.start 0) (.start 1)) ≠ sgn β' 2 (.made (.start 0) (.start 1)) := by
  refine ⟨fun i j => decide (i = 0 ∧ j = 1), fun i j => decide (i = 1 ∧ j = 0), fun i j => ?_, fun i => ?_, by decide⟩
  · simp only [Bool.xor_comm (decide (i = 0 ∧ j = 1))]; congr 1 <;> exact decide_eq_decide.mpr And.comm
  · by_cases h : i = 0 <;> simp [h]
end TheRecordHoldsTheSign
#print axioms TheRecordHoldsTheSign.no_choice_needed
#print axioms TheRecordHoldsTheSign.swap_is_opposite
#print axioms TheRecordHoldsTheSign.twice
#print axioms TheRecordHoldsTheSign.there_is_a_rule
#print axioms TheRecordHoldsTheSign.alone_it_needs_one
