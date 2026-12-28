/-
OneLaw.lean -- one lifted law forces "no priority" and "present state only" on one other pair.
Lean 4.15.0 core only. No `sorry`, no `native_decide`.
A signed word is a number 0..7: n % 2 is the sign, n / 2 the meaning (0 nothing, 1 is, 2 isn't, 3 both).
-/
set_option maxRecDepth 100000
namespace OneLaw

def mean (n : Fin 8) : Nat := n.val / 2
def mul (p q : Fin 8) : Fin 8 :=
  ⟨(2 * ((p.val / 2) ^^^ (q.val / 2)) + (p.val % 2 + q.val % 2 + (p.val / 4) * (q.val / 2 % 2)) % 2) % 8, Nat.mod_lt _ (by decide)⟩
/-- the size form: is and isn't square to +1, both squares to -1 (Lift.lean, `square_is_size`) -/
def dt (p q : Fin 8) : Int :=
  if mean p = mean q then (if (p.val + q.val) % 2 = 0 then 1 else -1) * (if mean p = 3 then -1 else 1) else 0
def Three (p q r : Fin 8) : Prop := mean p ≠ 0 ∧ mean q ≠ 0 ∧ mean r ≠ 0 ∧ mean p ≠ mean q ∧ mean q ≠ mean r ∧ mean p ≠ mean r
instance (p q r : Fin 8) : Decidable (Three p q r) := by unfold Three; infer_instance

def sum {α : Type} : List α → (α → Int) → Int
  | [], _ => 0
  | x :: xs, g => g x + sum xs g

variable {I : Type} (g : I → Fin 8) (w : I → I → Nat)
/-- total of R, measured along everything P leaves on Q -/
def along (R P Q : List I) : Int :=
  sum P (fun i => sum Q (fun j => (w i j : Int) * sum R (fun k => dt (g k) (mul (g i) (g j)))))
/-- **The lifted law.** What two wholes leave stands at right angles to both makers. -/
def RightAngles : Prop := ∀ P Q : List I, along g w P P Q = 0 ∧ along g w Q P Q = 0

theorem facts1 : ∀ p q r : Fin 8, Three p q r →
    dt p (mul p q) = 0 ∧ dt r (mul r q) = 0 ∧ dt r (mul p q) = - dt p (mul r q) ∧
    (dt r (mul p q) = 1 ∨ dt r (mul p q) = -1) := by decide
theorem facts2 : ∀ p q r : Fin 8, Three p q r →
    dt q (mul p q) = 0 ∧ dt r (mul p r) = 0 ∧ dt r (mul p q) = - dt q (mul p r) ∧
    (dt r (mul p q) = 1 ∨ dt r (mul p q) = -1) := by decide

theorem actor (h : RightAngles g w) (i j k : I) (t : Three (g i) (g j) (g k)) : w i j = w k j := by
  have e := (h [i, k] [j]).1
  obtain ⟨a, b, c, d⟩ := facts1 _ _ _ t
  simp only [along, sum, Int.add_zero, a, b, Int.zero_add, c] at e
  rw [c] at d
  rcases d with d | d
  · rw [show dt (g i) (mul (g k) (g j)) = -1 by omega] at e; omega
  · rw [show dt (g i) (mul (g k) (g j)) = 1 by omega] at e; omega
theorem target (h : RightAngles g w) (i j k : I) (t : Three (g i) (g j) (g k)) : w i j = w i k := by
  have e := (h [i] [j, k]).2
  obtain ⟨a, b, c, d⟩ := facts2 _ _ _ t
  simp only [along, sum, Int.add_zero, a, b, Int.zero_add, c] at e
  rw [c] at d
  rcases d with d | d
  · rw [show dt (g j) (mul (g i) (g k)) = -1 by omega] at e; omega
  · rw [show dt (g j) (mul (g i) (g k)) = 1 by omega] at e; omega

/-- on one pair two things are other exactly when both are something and their meanings differ -/
def Other (p q : Fin 8) : Prop := mean p ≠ 0 ∧ mean q ≠ 0 ∧ mean p ≠ mean q
theorem third_is : ∀ p q : Fin 8, mean p ≠ 0 ∧ mean q ≠ 0 ∧ mean p ≠ mean q →
    (mean p ^^^ mean q) < 4 ∧ (mean p ^^^ mean q) ≠ 0 ∧ (mean p ^^^ mean q) ≠ mean p ∧ (mean p ^^^ mean q) ≠ mean q := by decide
theorem third (p q : Fin 8) (o : Other p q) : ∃ m : Fin 4, m.val ≠ 0 ∧ m.val ≠ mean p ∧ m.val ≠ mean q := by
  obtain ⟨a, b, c, d⟩ := third_is p q o
  exact ⟨⟨mean p ^^^ mean q, a⟩, b, c, d⟩
theorem lt4 (p : Fin 8) : mean p < 4 := by unfold mean; omega

/-- **One law, two choices gone.** Items may carry any history and the law may read it. If every meaning
occurs, the lifted law makes every positive comparison count the same: no pair, no order and no history is favoured. -/
theorem no_priority_no_history (h : RightAngles g w) (all : ∀ m : Fin 4, m.val ≠ 0 → ∃ i, mean (g i) = m.val)
    (i j i' j' : I) (o : Other (g i) (g j)) (o' : Other (g i') (g j')) : w i j = w i' j' := by
  have A : ∀ i i' j, Other (g i) (g j) → Other (g i') (g j) → w i j = w i' j := by
    intro i i' j a b
    by_cases s : mean (g i) = mean (g i')
    · obtain ⟨m, m0, m1, m2⟩ := third _ _ a
      obtain ⟨k, hk⟩ := all m m0
      rw [actor g w h i j k ⟨a.1, a.2.1, by omega, a.2.2, by omega, by omega⟩]
      exact (actor g w h i' j k ⟨b.1, b.2.1, by omega, b.2.2, by omega, by omega⟩).symm
    · exact actor g w h i j i' ⟨a.1, a.2.1, b.1, a.2.2, fun e => b.2.2 e.symm, s⟩
  have T : ∀ i j j', Other (g i) (g j) → Other (g i) (g j') → w i j = w i j' := by
    intro i j j' a b
    by_cases s : mean (g j) = mean (g j')
    · obtain ⟨m, m0, m1, m2⟩ := third _ _ a
      obtain ⟨k, hk⟩ := all m m0
      rw [target g w h i j k ⟨a.1, a.2.1, by omega, a.2.2, by omega, by omega⟩]
      exact (target g w h i j' k ⟨b.1, b.2.1, by omega, b.2.2, by omega, by omega⟩).symm
    · exact target g w h i j j' ⟨a.1, a.2.1, b.2.1, a.2.2, s, b.2.2⟩
  by_cases s : mean (g i') = mean (g j)
  · obtain ⟨m, m0, m1, m2⟩ := third _ _ o
    obtain ⟨k, hk⟩ := all m m0
    have ik : Other (g i) (g k) := ⟨o.1, by omega, by omega⟩
    have i'k : Other (g i') (g k) := ⟨o'.1, by omega, by omega⟩
    rw [T i j k o ik, A i i' k ik i'k, T i' k j' i'k o']
  · have i'j : Other (g i') (g j) := ⟨o'.1, o.2.1, s⟩
    rw [A i i' j o i'j, T i' j j' i'j o']

#print axioms actor
#print axioms target
#print axioms no_priority_no_history
end OneLaw
