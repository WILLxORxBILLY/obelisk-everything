/-! # Which places? An attack on CHAIN step 91. Lean 4.15.0, core only. Agent-written, Dec 28, 2026.
Step 91: an edge is a charged item other to exactly two places, and the places are all the charged members of a full silent set. Then the number of
planes is three. Here the places are only those the start gives: x on one plane, one for each plane. The start is part of the record (steps 56, 58, 85).
An item is written as a function: its meaning on each plane. n = neither. Two meanings on one plane are other when they differ and neither is n. -/
namespace WhichPlaces
inductive M | n | x | j | y deriving DecidableEq
def Item := Nat → M
/-- other on one plane -/
def ot (a b : M) : Bool := a != .n && b != .n && a != b
/-- the comparison and the charge on r planes: added up by twos -/
def B : Nat → Item → Item → Bool
  | 0, _, _ => false
  | r + 1, u, v => xor (B r u v) (ot (u r) (v r))
def q : Nat → Item → Bool
  | 0, _ => false
  | r + 1, u => xor (q r u) (u r != .n)
/-- the place that the start gives on plane i -/
def place (i : Nat) : Item := fun k => if k = i then .x else .n
/-- j on planes a and b, x on plane c -/
def edge (a b c : Nat) : Item := fun k => if k = a ∨ k = b then .j else if k = c then .x else .n
theorem B_place (r i : Nat) (u : Item) : B r u (place i) = (decide (i < r) && ot (u i) .x) := by
  induction r with
  | zero => simp [B]
  | succ r ih =>
    simp only [B, ih]
    by_cases h : r = i
    · subst h; simp [place]
    · have e : place i r = .n := by simp [place, h]
      have o : ot (u r) .n = false := by simp [ot]
      rw [e, o, Bool.xor_false]
      have : decide (i < r + 1) = decide (i < r) := by congr 1; exact propext ⟨fun l => by omega, fun l => by omega⟩
      rw [this]
/-- **1. On any number of planes, j on a and b with x on c is other to the places of a and b, and to no other place that the start gives.** -/
theorem exactly_two (r a b c i : Nat) (hac : c ≠ a) (hbc : c ≠ b) (hi : i < r) :
    B r (edge a b c) (place i) = true ↔ i = a ∨ i = b := by
  rw [B_place]
  by_cases h : i = a ∨ i = b
  · simp [edge, h, hi, ot]
  · by_cases k : i = c
    · subst k; simp [edge, h, ot]
    · simp [edge, h, k, ot]
/-- the number of planes on which an item is not neither, by twos, is its charge; the edge is there on three -/
theorem charge_edge (a b c : Nat) (hab : a ≠ b) (hac : c ≠ a) (hbc : c ≠ b) (r : Nat) :
    q r (edge a b c) = xor (xor (decide (a < r)) (decide (b < r))) (decide (c < r)) := by
  induction r with
  | zero => simp [q]
  | succ r ih =>
    simp only [q, ih]
    have s : ∀ t : Nat, decide (t < r + 1) = xor (decide (t < r)) (decide (t = r)) := by
      intro t; by_cases h : t < r
      · have : ¬ t = r := by omega
        have : t < r + 1 := by omega
        simp [*]
      · by_cases k : t = r
        · subst k; simp
        · have : ¬ t < r + 1 := by omega
          simp [*]
    rw [s a, s b, s c]
    have e : (edge a b c r != .n) = xor (xor (decide (a = r)) (decide (b = r))) (decide (c = r)) := by
      by_cases ka : a = r
      · subst ka; simp [edge, hab.symm, hac]
      · by_cases kb : b = r
        · subst kb; simp [edge, ka, hbc]
        · by_cases kc : c = r
          · subst kc; simp [edge, hac, hbc, ka, kb]
          · have : ¬ r = a := fun h => ka h.symm
            have : ¬ r = b := fun h => kb h.symm
            have : ¬ r = c := fun h => kc h.symm
            simp [edge, *]
    rw [e]
    cases decide (a < r) <;> cases decide (b < r) <;> cases decide (c < r) <;> cases decide (a = r) <;> cases decide (b = r) <;> cases decide (c = r) <;> rfl
/-- **2. So on every number of planes from three up, any two places that the start gives are joined by a charged item with exactly two ends.**
Three is the least number, not the only one. -/
theorem from_three_up (r a b : Nat) (three : 3 ≤ r) (ha : a < r) (hb : b < r) (ab : a ≠ b) :
    ∃ e : Item, q r e = true ∧ ∀ i, i < r → (B r e (place i) = true ↔ i = a ∨ i = b) := by
  obtain ⟨c, hc, ca, cb⟩ : ∃ c, c < r ∧ c ≠ a ∧ c ≠ b := by
    by_cases h0 : 0 ≠ a ∧ 0 ≠ b
    · exact ⟨0, by omega, h0.1, h0.2⟩
    · by_cases h1 : 1 ≠ a ∧ 1 ≠ b
      · exact ⟨1, by omega, h1.1, h1.2⟩
      · exact ⟨2, by omega, by omega, by omega⟩
  exact ⟨edge a b c, by rw [charge_edge a b c ab ca cb]; simp [ha, hb, hc], fun i hi => exactly_two r a b c i ca cb hi⟩
/-! ## The joint item counted as a place too -/
/-- x on every plane: the joint item -/
def joint : Item := fun _ => .x
/-- j on one plane -/
def step (a : Nat) : Item := fun k => if k = a then .j else .n
theorem lt_succ (r t : Nat) : decide (t < r + 1) = xor (decide (t < r)) (decide (t = r)) := by
  by_cases h : t < r
  · have : ¬ t = r := by omega
    have : t < r + 1 := by omega
    simp [*]
  · by_cases k : t = r
    · subst k; simp
    · have : ¬ t < r + 1 := by omega
      simp [*]
theorem edge_joint (a b c : Nat) (hab : a ≠ b) (r : Nat) : B r (edge a b c) joint = xor (decide (a < r)) (decide (b < r)) := by
  induction r with
  | zero => simp [B]
  | succ r ih =>
    simp only [B, ih]; rw [lt_succ r a, lt_succ r b]
    have e : ot (edge a b c r) (joint r) = xor (decide (a = r)) (decide (b = r)) := by
      by_cases ka : a = r
      · subst ka; simp [edge, joint, ot, hab.symm]
      · by_cases kb : b = r
        · subst kb; simp [edge, joint, ot, ka]
        · have h1 : ¬ r = a := fun h => ka h.symm
          have h2 : ¬ r = b := fun h => kb h.symm
          by_cases kc : r = c
          · subst kc; simp [edge, joint, ot, h1, h2, ka, kb]
          · simp [edge, joint, ot, h1, h2, ka, kb, kc]
    rw [e]; cases decide (a < r) <;> cases decide (b < r) <;> cases decide (a = r) <;> cases decide (b = r) <;> rfl
theorem step_joint (a r : Nat) : B r (step a) joint = decide (a < r) := by
  induction r with
  | zero => simp [B]
  | succ r ih =>
    simp only [B, ih]; rw [lt_succ r a]
    by_cases k : a = r
    · subst k; simp [step, joint, ot]
    · have h : ¬ r = a := fun h => k h.symm
      simp [step, joint, ot, h, k]
/-- **3. With the joint item as one more place, any two places are still joined by an item with exactly two ends.** Two places on single planes:
the edge above is silent to the joint item. A place and the joint item: j on that one plane. -/
theorem joint_as_a_place (r a b c : Nat) (ha : a < r) (hb : b < r) (ab : a ≠ b) :
    B r (edge a b c) joint = false ∧ B r (step a) joint = true ∧ ∀ i, i < r → (B r (step a) (place i) = true ↔ i = a) := by
  refine ⟨by rw [edge_joint a b c ab]; simp [ha, hb], by rw [step_joint]; simp [ha], fun i hi => ?_⟩
  rw [B_place]; by_cases h : i = a <;> simp [step, ot, h, hi, ha]
/-- **4. On two planes there is none:** an item other to both places is there on both planes, so it is uncharged. -/
theorem none_on_two (e : Item) (h0 : B 2 e (place 0) = true) (h1 : B 2 e (place 1) = true) : q 2 e = false := by
  rw [B_place] at h0 h1
  simp only [q]
  revert h0 h1; cases e 0 <;> cases e 1 <;> decide
end WhichPlaces
#print axioms WhichPlaces.exactly_two
#print axioms WhichPlaces.charge_edge
#print axioms WhichPlaces.from_three_up
#print axioms WhichPlaces.joint_as_a_place
#print axioms WhichPlaces.none_on_two
