import Init
set_option autoImplicit false
/-!
Section 8d for every binary reading, periodic or not (`quarter_turn_law`).

A reading is any sequence `s : Nat → Bool`. At step i the previous reading is `s i`, the current
one `s (i+1)`, the next one `s (i+2)`.
* `Covered` (F15, one added reading): the current and the previous reading fix the next.
* `FreeEach` (F16 fibre by fibre): every attained value of the current reading leaves the next
  one free (both next values occur after it).
Theorem: then `s (i+2) = !(s i)` for every i: the reading is 0011 up to rotation, and the
step is the quarter turn T(a, b) = (b, 1 + a) on (previous, current).
Proof: the two conditions give next = previous XOR h(current) with all four states occurring;
each of the three other choices of h keeps the sequence inside at most three states.
-/
namespace QuarterTurn
variable (s : Nat → Bool)

def Covered : Prop := ∀ i j, s i = s j → s (i+1) = s (j+1) → s (i+2) = s (j+2)
def FreeEach : Prop := ∀ v, (∃ i, s (i+1) = v) →
  (∃ i, s (i+1) = v ∧ s (i+2) = false) ∧ (∃ i, s (i+1) = v ∧ s (i+2) = true)

theorem bool_cases (a b : Bool) (h : a ≠ b) (c : Bool) : c = a ∨ c = b := by
  cases a <;> cases b <;> cases c <;> simp_all

variable {s}

/-- for a fixed current value, different previous values give different next values -/
theorem split (cov : Covered s) (fr : FreeEach s) (i j : Nat) (hij : s (i+1) = s (j+1))
    (hne : s i ≠ s j) : s (i+2) ≠ s (j+2) := by
  obtain ⟨⟨j1, h1, n1⟩, ⟨j2, h2, n2⟩⟩ := fr (s (i+1)) ⟨i, rfl⟩
  have d : s j1 ≠ s j2 := by
    intro e
    have := cov j1 j2 e (by rw [h1, h2])
    rw [n1, n2] at this; exact Bool.noConfusion this
  rcases bool_cases _ _ d (s i) with hi | hi
  · have ni := cov i j1 hi h1.symm
    have hj : s j = s j2 := by
      rcases bool_cases _ _ d (s j) with hj | hj
      · exact absurd (hi.trans hj.symm) hne
      · exact hj
    have nj := cov j j2 hj (by rw [← hij, h2])
    rw [ni, nj, n1, n2]; decide
  · have ni := cov i j2 hi h2.symm
    have hj : s j = s j1 := by
      rcases bool_cases _ _ d (s j) with hj | hj
      · exact hj
      · exact absurd (hi.trans hj.symm) hne
    have nj := cov j j1 hj (by rw [← hij, h1])
    rw [ni, nj, n1, n2]; decide

/-- next XOR previous depends only on the current value -/
theorem xor_const (cov : Covered s) (fr : FreeEach s) (i j : Nat) (hij : s (i+1) = s (j+1)) :
    (s (i+2) ^^ s i) = (s (j+2) ^^ s j) := by
  by_cases e : s i = s j
  · rw [cov i j e hij, e]
  · have n := split cov fr i j hij e
    revert e n
    cases s i <;> cases s j <;> cases s (i+2) <;> cases s (j+2) <;> simp

/-- every (previous, current) state occurs -/
theorem all_states (cov : Covered s) (fr : FreeEach s) (b v : Bool) : ∃ i, s i = b ∧ s (i+1) = v := by
  -- both values occur as the current reading
  have cur : ∀ w, ∃ i, s (i+1) = w := by
    intro w
    obtain ⟨⟨i0, _, n0⟩, ⟨i1, _, n1⟩⟩ := fr (s 1) ⟨0, rfl⟩
    cases w
    · exact ⟨i0 + 1, n0⟩
    · exact ⟨i1 + 1, n1⟩
  obtain ⟨⟨j1, h1, n1⟩, ⟨j2, h2, n2⟩⟩ := fr v (cur v)
  have d : s j1 ≠ s j2 := by
    intro e
    have := cov j1 j2 e (by rw [h1, h2])
    rw [n1, n2] at this; exact Bool.noConfusion this
  rcases bool_cases _ _ d b with hb | hb
  · exact ⟨j1, hb.symm, h1⟩
  · exact ⟨j2, hb.symm, h2⟩

theorem quarter_turn_law (cov : Covered s) (fr : FreeEach s) : ∀ i, s (i+2) = !(s i) := by
  -- h v = next XOR previous at any step whose current value is v
  have law : ∀ i, s (i+2) = (s i ^^ (s (i+2) ^^ s i)) := by intro i; cases s i <;> cases s (i+2) <;> rfl
  obtain ⟨i0, _, c0⟩ := all_states cov fr false false
  obtain ⟨i1, _, c1⟩ := all_states cov fr false true
  have hdef : ∀ i, (s (i+2) ^^ s i) = (if s (i+1) then (s (i1+2) ^^ s i1) else (s (i0+2) ^^ s i0)) := by
    intro i
    cases hc : s (i+1)
    · exact xor_const cov fr i i0 (by rw [hc, c0])
    · exact xor_const cov fr i i1 (by rw [hc, c1])
  generalize hH0 : (s (i0+2) ^^ s i0) = H0 at hdef
  generalize hH1 : (s (i1+2) ^^ s i1) = H1 at hdef
  have step : ∀ i, s (i+2) = (s i ^^ (if s (i+1) then H1 else H0)) := by
    intro i; rw [← hdef i]; exact law i
  obtain ⟨a00, b00, v00⟩ := all_states cov fr false false
  obtain ⟨a11, b11, v11⟩ := all_states cov fr true true
  obtain ⟨a01, b01, v01⟩ := all_states cov fr false true
  cases H0 <;> cases H1
  · -- next = previous: only the two states (s 0, s 1), (s 1, s 0) occur
    exfalso
    have inv : ∀ i, (s i = s 0 ∧ s (i+1) = s 1) ∨ (s i = s 1 ∧ s (i+1) = s 0) := by
      intro i
      induction i with
      | zero => exact Or.inl ⟨rfl, rfl⟩
      | succ k ih =>
        have st := step k
        simp at st
        rcases ih with ⟨p, q⟩ | ⟨p, q⟩
        · exact Or.inr ⟨q, by rw [st, p]⟩
        · exact Or.inl ⟨q, by rw [st, p]⟩
    rcases inv a00 with ⟨p, q⟩ | ⟨p, q⟩ <;> rcases inv a11 with ⟨p', q'⟩ | ⟨p', q'⟩ <;>
      simp_all
  · -- next = previous XOR current: the state (false, false) is never entered from another
    exfalso
    by_cases z : s 0 = false ∧ s 1 = false
    · have all0 : ∀ i, s i = false ∧ s (i+1) = false := by
        intro i
        induction i with
        | zero => exact z
        | succ k ih =>
          have st := step k
          exact ⟨ih.2, by rw [st, ih.1, ih.2]; rfl⟩
      have := all0 a11; rw [b11] at this; exact Bool.noConfusion this.1
    · have inv : ∀ i, ¬ (s i = false ∧ s (i+1) = false) := by
        intro i
        induction i with
        | zero => exact z
        | succ k ih =>
          intro ⟨p, q⟩
          have st := step k
          rw [p] at st
          apply ih
          refine ⟨?_, p⟩
          revert st q; cases s k <;> simp
      exact inv a00 ⟨b00, v00⟩
  · -- next = previous XOR not current: the state (true, true) is never entered from another
    exfalso
    by_cases z : s 0 = true ∧ s 1 = true
    · have all1 : ∀ i, s i = true ∧ s (i+1) = true := by
        intro i
        induction i with
        | zero => exact z
        | succ k ih =>
          have st := step k
          exact ⟨ih.2, by rw [st, ih.1, ih.2]; rfl⟩
      have := all1 a00; rw [b00] at this; exact Bool.noConfusion this.1
    · have inv : ∀ i, ¬ (s i = true ∧ s (i+1) = true) := by
        intro i
        induction i with
        | zero => exact z
        | succ k ih =>
          intro ⟨p, q⟩
          have st := step k
          rw [p] at st
          apply ih
          refine ⟨?_, p⟩
          revert st q; cases s k <;> simp
      exact inv a11 ⟨b11, v11⟩
  · intro i; rw [step i]; cases s (i+1) <;> cases s i <;> rfl

/-- The hypotheses are met: 0011 repeated satisfies both. -/
def q0011 (i : Nat) : Bool := decide (i % 4 ≥ 2)

theorem q_step (i : Nat) : q0011 (i+2) = !(q0011 i) := by
  unfold q0011
  have h := Nat.mod_lt i (show 4 > 0 by decide)
  have e : (i + 2) % 4 = (i % 4 + 2) % 4 := by omega
  rw [e]
  rcases (show i % 4 = 0 ∨ i % 4 = 1 ∨ i % 4 = 2 ∨ i % 4 = 3 by omega) with r | r | r | r <;>
    rw [r] <;> decide

theorem q_covered : Covered q0011 := by
  intro i j h _
  rw [q_step, q_step, h]

theorem q_free : FreeEach q0011 := by
  intro v _
  cases v
  · exact ⟨⟨3, by decide, by decide⟩, ⟨0, by decide, by decide⟩⟩
  · exact ⟨⟨2, by decide, by decide⟩, ⟨1, by decide, by decide⟩⟩

/-- The converse: every sequence obeying the law meets both conditions.  So for any binary
reading, (Covered and FreeEach) iff s (i+2) = not s i for every i. -/
theorem conditions_of_law {s : Nat → Bool} (law : ∀ i, s (i+2) = !(s i)) : Covered s ∧ FreeEach s := by
  have p4 : ∀ i, s (i+4) = s i := by
    intro i; rw [show i + 4 = (i + 2) + 2 by omega, law (i+2), law i]; cases s i <;> rfl
  constructor
  · intro i j h _
    rw [law i, law j, h]
  · intro v ⟨i, hi⟩
    cases hv : (s i == v)
    · -- s i ≠ v, so s (i+2) = v: after v at i+1 comes s (i+2) = v; after v at i+2 comes not v
      have h2 : s (i+2) = v := by
        rw [law i]; revert hv; cases s i <;> cases v <;> simp
      have nexts : (s (i+2) = false ∧ s (i+3) = true) ∨ (s (i+2) = true ∧ s (i+3) = false) := by
        rw [show i + 3 = (i + 1) + 2 by omega, law (i+1), hi, h2]; cases v <;> simp
      rcases nexts with ⟨a, b⟩ | ⟨a, b⟩
      · exact ⟨⟨i, hi, a⟩, ⟨i+1, h2, b⟩⟩
      · exact ⟨⟨i+1, h2, b⟩, ⟨i, hi, a⟩⟩
    · -- s i = v: after v at i+1 comes s (i+2) = not v; v also sits at i+4 and i+5
      have h0 : s i = v := by simpa using hv
      have h4 : s (i+4) = v := by rw [p4, h0]
      have h5 : s (i+5) = v := by rw [show i + 5 = (i + 1) + 4 by omega, p4, hi]
      have n2 : s (i+2) = !v := by rw [law i, h0]
      cases v
      · exact ⟨⟨i+3, by rw [show i + 3 + 1 = i + 4 by omega]; exact h4,
                       by rw [show i + 3 + 2 = i + 5 by omega]; exact h5⟩, ⟨i, hi, n2⟩⟩
      · exact ⟨⟨i, hi, n2⟩, ⟨i+3, by rw [show i + 3 + 1 = i + 4 by omega]; exact h4,
                       by rw [show i + 3 + 2 = i + 5 by omega]; exact h5⟩⟩

end QuarterTurn
#print axioms QuarterTurn.quarter_turn_law
#print axioms QuarterTurn.q_covered
#print axioms QuarterTurn.q_free
#print axioms QuarterTurn.conditions_of_law
