namespace Panel
-- 0 is the centre and also means no pending noncentral draw.
-- Count one sign comparison when a pending tag is matched.
def bits (p : Tri) : List Tri → ℕ
  | [] => 0
  | a :: l => if p ≠ 0 ∧ a = p then bits 0 l + 1 else bits a l
def patterns (n : ℕ) (p : Tri) :=
  ∑ v : Fin n → Tri, 2 ^ bits p (List.ofFn v)
theorem next (n : ℕ) (p : Tri) : patterns (n+1) p =
    ∑ a : Tri, if p ≠ 0 ∧ a = p then 2 * patterns n 0 else patterns n a := by
  unfold patterns
  rw [← Equiv.sum_comp (Fin.consEquiv (fun _ : Fin (n+1) => Tri))]
  rw [Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro a _
  change (∑ v : Fin n → Tri, 2 ^ bits p (List.ofFn (Fin.cons a v : Fin (n+1) → Tri))) = _
  by_cases h : p ≠ 0 ∧ a = p
  · simp [List.ofFn_succ,bits,h,Finset.mul_sum,pow_succ,mul_comm]
  · simp [List.ofFn_succ,bits,h]
theorem state (n : ℕ) :
    patterns (n+1) 0 = patterns n 0 + patterns n 1 + patterns n 2 ∧
    patterns (n+1) 1 = 3*patterns n 0 + patterns n 2 ∧
    patterns (n+1) 2 = 3*patterns n 0 + patterns n 1 := by
  rw [next,next n 1,next n 2]
  simp [Tri,Fin.sum_univ_succ]
  omega
theorem recurrence (n : ℕ) :
    patterns (n+2) 0 = 2 * patterns (n+1) 0 + 5 * patterns n 0 := by
  obtain ⟨a,b,c⟩ := state n
  have h := (state (n+1)).1
  rw [h,b,c,a]
  ring
theorem initial : patterns 0 0 = 1 ∧ patterns 1 0 = 3 := by
  rw [(state 0).1]
  simp [patterns,bits]
abbrev Code (n : ℕ) := Σ v : Fin n → Tri, Fin (2 ^ bits 0 (List.ofFn v))
theorem lowerPanel {n : ℕ} {J : Type} [Fintype J] (p : J → Fin n → G)
    (record : (Fin n → G) → Code n) (hits : ∀ s, ∃ j, record (p j) = s) :
    patterns n 0 ≤ Fintype.card J := by
  have h : Function.Surjective (fun j => record (p j)) := hits
  simpa [Code,patterns,Fintype.card_sigma] using Fintype.card_le_of_surjective _ h
-- Each of four coherent two-draw preparations keeps just one sign relation.
def mask (m : ℕ) (g h : G) := m.testBit (8*g.val+h.val)
def rel (a : Tri) (neg : Bool) (g h : G) :=
  mark g == a && mark h == a && g.val % 4 == h.val % 4 &&
    (decide (g.val / 4 ≠ h.val / 4) == neg)
def diff (m k : ℕ) (g h : G) : ℤ :=
  (if mask m g h then 1 else 0) - (if mask k g h then 1 else 0)
theorem signs : ∀ g h,
    diff 35253091566081 68719476737 g h = (if rel 1 false g h then 1 else 0) ∧
    diff 2267742740481 68719476737 g h = (if rel 1 true g h then 1 else 0) ∧
    diff 35253091566081 9241421688590303745 g h = (if rel 2 false g h then -1 else 0) ∧
    diff 2267742740481 577588922104684545 g h = (if rel 2 true g h then -1 else 0) := by
  decide +kernel
end Panel
