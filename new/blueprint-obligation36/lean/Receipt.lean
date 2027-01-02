import Std

namespace Receipt36

-- On a hot set, F18 fixes equal pairs and adds unequal grades.
def turn (B : Nat → Nat → Bool) (v u : Nat) := if B v u then v ^^^ u else u

variable (B : Nat → Nat → Bool)
def Line (v u : Nat) : Prop :=
  (v = u ∧ B v u = false) ∨
  (B v u = true ∧ B (v ^^^ u) v = true ∧ B u (v ^^^ u) = true)

theorem addcancel (u v : Nat) : (v ^^^ u) ^^^ v = u ∧ u ^^^ (v ^^^ u) = v := by
  constructor
  · rw [Nat.xor_comm v u, Nat.xor_assoc, Nat.xor_self, Nat.xor_zero]
  · rw [Nat.xor_comm v u, ← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor]

theorem overwrite (v u : Nat) (h : Line B v u) :
    turn B (turn B v u) v = u ∧ turn B u (turn B v u) = v := by
  rcases h with ⟨rfl, silent⟩ | ⟨vu,rv,ur⟩
  · simp [turn,silent]
  · simp only [turn,vu,rv,ur,ite_true]
    exact addcancel u v

variable {K : Type} [DecidableEq K]
-- p i maps the requested name to the physical block present at installation.
-- prev i b is the last 1-based position that touched b before index i.
def prev (p : Nat → K) : Nat → K → Nat
  | 0, _ => 0
  | i+1, b => if b = p i then i+1 else prev p i b

variable (p : Nat → K) (code : Nat → Nat)

def resident : Nat → K → Nat
  | 0, _ => code 0
  | i+1, b =>
    let old := resident i (p i)
    let slip := turn B old (code (i+1))
    if b = p i then turn B slip old else resident i b

variable (legal : ∀ i j, Line B (code i) (code j))

include legal in
theorem carried (i : Nat) (b : K) :
    resident B p code i b = code (prev p i b) := by
  induction i generalizing b with
  | zero => rfl
  | succ i ih =>
    by_cases h : b = p i
    · simp only [resident,prev,h,ite_true,ih]
      exact (overwrite B _ _ (legal _ _)).1
    · simp only [resident,prev,ite_eq_right h,ih]

-- The reader uses only the fixed tag and the written scratch.
def returned (i : Nat) :=
  turn B (code (i+1)) (turn B (resident B p code i (p i)) (code (i+1)))

include legal in
theorem predecessor (i : Nat) :
    returned B p code i = code (prev p i (p i)) := by
  rw [returned, carried B p code legal]
  exact (overwrite B _ _ (legal _ _)).2

theorem lastLe (i : Nat) (b : K) : prev p i b ≤ i := by
  induction i with
  | zero => exact Nat.le_refl _
  | succ i ih =>
    rw [prev]
    split <;> omega

theorem lastSound (i : Nat) (b : K) (j : Nat) (h : prev p i b = j+1) :
    p j = b ∧ j < i := by
  induction i with
  | zero => simp [prev] at h
  | succ i ih =>
    by_cases e : b = p i
    · rw [prev,ite_eq_left e] at h
      exact ⟨by rw [← Nat.succ.inj h,e], by omega⟩
    · rw [prev,ite_eq_right e] at h
      exact ⟨(ih h).1, Nat.lt_succ_of_lt (ih h).2⟩

theorem lastDominates (i : Nat) (b : K) (j : Nat) (h : j < i) (e : p j = b) :
    j < prev p i b := by
  induction i with
  | zero => omega
  | succ i ih =>
    rw [prev]
    split
    · exact h
    · rename_i missing
      apply ih
      have : j ≠ i := by rintro rfl; exact missing e.symm
      omega

-- Identical predecessor sequences entail the same equivalence relation,
-- even when the two installations use unrelated physical label types.
theorem identifies {J : Type} [DecidableEq J] (q : Nat → J) (n : Nat)
    (same : ∀ i, i < n → prev p i (p i) = prev q i (q i)) (i j : Nat)
    (hi : i < n) (hj : j < i) : p j = p i ↔ q j = q i := by
  induction i using Nat.strongRecOn with
  | ind i ih =>
    have s := same i hi
    cases z : prev p i (p i) with
    | zero =>
      rw [z] at s
      constructor
      · intro h
        have := lastDominates p i (p i) j hj h
        omega
      · intro h
        have := lastDominates q i (q i) j hj h
        omega
    | succ k =>
      have a := lastSound p i (p i) k z
      have w := s.symm.trans z
      have b := lastSound q i (q i) k w
      by_cases h : j < k
      · rw [←a.1,←b.1]
        exact ih k a.2 (by omega) h
      · constructor
        · intro e
          have := lastDominates p i (p i) j hj e
          rw [show j = k by omega,b.1]
        · intro e
          have := lastDominates q i (q i) j hj e
          rw [show j = k by omega,a.1]

#print axioms overwrite
#print axioms carried
#print axioms predecessor
#print axioms lastLe
#print axioms lastSound
#print axioms lastDominates
#print axioms identifies
end Receipt36
