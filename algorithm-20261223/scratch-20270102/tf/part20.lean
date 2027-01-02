
/-! ## 63. The record's comparison of signed words is an interaction term. With the dictionary's product (row 05),
    w·w' and w'·w agree except for the sign 2·B(w, w'), where B(w, w') = ⟨z, u⟩ ⊕ ⟨v, x⟩ is the commutation form.
    That form is exactly the interaction term of the reading ⟨x, z⟩, which counts the cells holding both X and Z
    (the J and Y letters) and pays one `change` per cell. So row 76's reading of `compare` is the record's own. -/
namespace SignedComm
/-- The commutation form of two signed words. -/
def comm (n : Nat) (a b : SW) : Bool := xor (sdot n a.z b.x) (sdot n b.z a.x)
/-- w·w' and w'·w differ only in the sign 2·B(w, w'). -/
theorem commute (n : Nat) (a b : SW) :
    (∀ i, (swmul n a b).x i = (swmul n b a).x i) ∧ (∀ i, (swmul n a b).z i = (swmul n b a).z i) ∧
    (swmul n a b).p = ((swmul n b a).p + two (comm n a b)) % 4 := by
  refine ⟨fun i => ?_, fun i => ?_, ?_⟩
  · show xor (a.x i) (b.x i) = xor (b.x i) (a.x i); cases a.x i <;> cases b.x i <;> rfl
  · show xor (a.z i) (b.z i) = xor (b.z i) (a.z i); cases a.z i <;> cases b.z i <;> rfl
  · show (a.p + b.p + two (sdot n a.z b.x)) % 4 = ((b.p + a.p + two (sdot n b.z a.x)) % 4 + two (comm n a b)) % 4
    unfold comm
    cases sdot n a.z b.x <;> cases sdot n b.z a.x <;> simp [two] <;> omega
/-- The Y-count reading ⟨x, z⟩: one `change` (x_i ∧ z_i) per cell. -/
def ycount (n : Nat) (x z : Nat → Bool) : Bool := sdot n x z
/-- Its interaction term over componentwise fusion is the commutation form. -/
theorem comm_is_interaction (n : Nat) (a b : SW) :
    xor (xor (ycount n (fun i => xor (a.x i) (b.x i)) (fun i => xor (a.z i) (b.z i))) (ycount n a.x a.z))
      (xor (ycount n b.x b.z) (ycount n (fun _ => false) (fun _ => false))) = comm n a b := by
  unfold ycount comm
  rw [sdot_xor_left, sdot_xor_right, sdot_xor_right]
  have z0 : sdot n (fun _ => false) (fun _ => false) = false := xs_zero _ _ (fun i _ => rfl)
  rw [z0, sdot_comm n a.x b.z, sdot_comm n b.x a.z]
  generalize sdot n a.x a.z = d1; generalize sdot n b.z a.x = d2; generalize sdot n a.z b.x = d3
  generalize sdot n b.x b.z = d4
  cases d1 <;> cases d2 <;> cases d3 <;> cases d4 <;> rfl
/-- F9's product as a special case: on one cell, X^p against Z^q has commutation form p ∧ q. -/
theorem f9_product (p q : Bool) :
    comm 1 ⟨fun _ => p, fun _ => false, 0⟩ ⟨fun _ => false, fun _ => q, 0⟩ = (p && q) := by
  cases p <;> cases q <;> rfl
end SignedComm
