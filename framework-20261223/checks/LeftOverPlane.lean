/-! # What is silent to a full silent set (step 70). Lean 4.15.0 core, no Mathlib.
Words used: a *charge plane* is one started other pair with is, isn't, both and neither (F5, F8). A profile is *charged* or *uncharged* (chain step 23). A *silent
set* is a set of uncharged profiles, all silent to each other; it is *full* when no other can be added.
Here x is silent to every member and is not one of them; profiles that differ by a member count as one. `z` is neither. -/
set_option autoImplicit false
set_option linter.unusedVariables false
namespace LeftOverPlane
variable {V : Type} (add : V → V → V) (z : V) (B : V → V → Bool) (q : V → Bool)
/-- What the profiles left over obey: fusion, the comparison, and the charge. -/
structure Frame : Prop where
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  zadd : ∀ a, add z a = a
  self : ∀ a, add a a = z
  Bsymm : ∀ x y, B x y = B y x
  Badd : ∀ x y w, B (add x y) w = xor (B x w) (B y w)
  Bself : ∀ x, B x x = false
  charge : ∀ x y, q (add x y) = xor (xor (q x) (q y)) (B x y)
variable {add z B q}

theorem Frame.same (W : Frame add z B q) {a b : V} (h : add a b = z) : a = b := by
  have : add a (add a b) = add a z := by rw [h]
  rw [← W.assoc, W.self, W.zadd, W.comm, W.zadd] at this; exact this.symm

/-- **None can be added** means: every profile left over is charged. -/
def NoneCanBeAdded (z : V) (q : V → Bool) : Prop := ∀ x, x ≠ z → q x = true

/-- **1.** Two different profiles left over are other. If they were silent, their sum would be uncharged and silent to every member. -/
theorem all_left_are_other (W : Frame add z B q) (full : NoneCanBeAdded z q) (a b : V) (ha : a ≠ z) (hb : b ≠ z) (ab : a ≠ b) :
    B a b = true := by
  have h := full (add a b) (fun e => ab (W.same e))
  rw [W.charge, full a ha, full b hb] at h
  cases hB : B a b
  · rw [hB] at h; cases h
  · rfl

/-- **2. At most one plane is left.** If a and b are two different profiles left over, the only other one is a + b. So what is left is nothing, or
the three charges of one plane. Any size. -/
theorem at_most_one_plane_is_left (W : Frame add z B q) (full : NoneCanBeAdded z q) (a b c : V) (ha : a ≠ z) (hb : b ≠ z)
    (hc : c ≠ z) (ab : a ≠ b) (ca : c ≠ a) (cb : c ≠ b) : c = add a b := by
  apply Classical.byContradiction; intro h
  have e1 := all_left_are_other W full c b hc hb cb
  have e2 := all_left_are_other W full a b ha hb ab
  have n1 : add c a ≠ z := fun e => ca (W.same e)
  have n2 : add c a ≠ b := by
    intro e; apply h
    rw [← e, W.comm c a, ← W.assoc, W.self, W.zadd]
  have e3 := all_left_are_other W full (add c a) b n1 hb n2
  rw [W.Badd, e1, e2] at e3; cases e3

/-- **3.** If one profile is left, then in a frame where nothing is silent to everything there is one other to it, so a whole plane is left. -/
theorem if_anything_a_whole_plane (W : Frame add z B q) (full : NoneCanBeAdded z q) (nothingHidden : ∀ x, x ≠ z → ∃ y, B x y = true)
    (a : V) (ha : a ≠ z) : ∃ b, b ≠ z ∧ b ≠ a ∧ add a b ≠ z ∧ B a b = true ∧ q a = true ∧ q b = true ∧ q (add a b) = true := by
  obtain ⟨b, hb⟩ := nothingHidden a ha
  have bz : b ≠ z := by
    intro e; rw [e] at hb
    have : B z a = false := by
      have h := W.Badd a a a; rw [W.self] at h; rw [h, W.Bself]; rfl
    rw [W.Bsymm, this] at hb; cases hb
  have ba : b ≠ a := by intro e; rw [e, W.Bself] at hb; cases hb
  have s : add a b ≠ z := fun e => ba (W.same e).symm
  exact ⟨b, bz, ba, s, hb, full a ha, full b bz, full _ s⟩

/-! **4. Which of the two, and how many members.** Count each profile as +1 if it is uncharged and −1 if it is charged, and add up.
One plane gives 1 − 3 = −2, each further plane multiplies the sum by −2, and a disclosure multiplies it by 2 (step 62). A member f halves
the sum exactly: profiles other to f cancel in pairs x, x + f, and profiles silent to f are counted twice. What is left at the end gives +1
(nothing) or −2 (one plane). So with n planes and k disclosures, (−2)^n · 2^k = 2^(members) · (+1 or −2). -/
/-- Profiles other to a member cancel in pairs. -/
theorem others_cancel (W : Frame add z B q) (f x : V) (hf : q f = false) (h : B x f = true) : q (add x f) = !(q x) := by
  rw [W.charge, hf, h]; cases q x <;> rfl
/-- Words silent to it come in like pairs, so dividing it out halves the sum. -/
theorem silent_come_in_like_pairs (W : Frame add z B q) (f x : V) (hf : q f = false) (h : B x f = false) : q (add x f) = q x := by
  rw [W.charge, hf, h]; cases q x <;> rfl
/-- The sum for n planes. -/
def weight : Nat → Int
  | 0 => 1
  | n + 1 => -2 * weight n
/-- Its sign: + for an even number of planes, − for an odd number. So an odd number leaves one plane, and an even number leaves none. -/
theorem odd_leaves_one_even_leaves_none : ∀ n, (0 < weight (2 * n)) ∧ (weight (2 * n + 1) < 0)
  | 0 => by decide
  | n + 1 => by
      have ih := odd_leaves_one_even_leaves_none n
      have e : weight (2 * (n + 1)) = -2 * weight (2 * n + 1) := rfl
      have e2 : weight (2 * (n + 1) + 1) = -2 * weight (2 * (n + 1)) := rfl
      constructor
      · rw [e]; omega
      · rw [e2, e]; omega
/-- Every full silent set has the same number of independent members. If 2^(n+k) = 2^members · 2^(what is left: 0 or 1), then members = n + k or
n + k − 1. -/
theorem number_of_members (m members left : Nat) (h : 2 ^ m = 2 ^ members * 2 ^ left) : members + left = m := by
  rw [← Nat.pow_add] at h
  rcases Nat.lt_trichotomy (members + left) m with g | g | g
  · have := (Nat.pow_lt_pow_iff_right (a := 2) (by decide)).2 g; omega
  · exact g
  · have := (Nat.pow_lt_pow_iff_right (a := 2) (by decide)).2 g; omega
end LeftOverPlane
#print axioms LeftOverPlane.Frame.same
#print axioms LeftOverPlane.all_left_are_other
#print axioms LeftOverPlane.at_most_one_plane_is_left
#print axioms LeftOverPlane.if_anything_a_whole_plane
#print axioms LeftOverPlane.odd_leaves_one_even_leaves_none
#print axioms LeftOverPlane.others_cancel
#print axioms LeftOverPlane.silent_come_in_like_pairs
#print axioms LeftOverPlane.number_of_members
