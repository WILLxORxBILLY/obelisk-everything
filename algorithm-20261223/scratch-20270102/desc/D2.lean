structure Comparison (V : Type) where
  add : V → V → V
  zero : V
  add_comm : ∀ x y, add x y = add y x
  add_assoc : ∀ x y z, add (add x y) z = add x (add y z)
  add_zero : ∀ x, add x zero = x
  add_self : ∀ x, add x x = zero
  B : V → V → Bool
  B_add_left : ∀ x y z, B (add x y) z = xor (B x z) (B y z)
  B_symm : ∀ x y, B x y = B y x
  B_self : ∀ x, B x x = false

namespace Comparison
variable {V : Type} (C : Comparison V)
def T (a x : V) : V := if C.B a x then C.add x a else x
theorem B_add_right (x y z : V) : C.B z (C.add x y) = xor (C.B z x) (C.B z y) := by
  rw [C.B_symm, C.B_add_left, C.B_symm x, C.B_symm y]
theorem B_T (a x y : V) : C.B y (C.T a x) = xor (C.B y x) (C.B a x && C.B y a) := by
  unfold T; cases h : C.B a x <;> simp [B_add_right]
theorem T_invol (a x : V) : C.T a (C.T a x) = x := by
  unfold T
  cases h : C.B a x
  · simp [h]
  · have : C.B a (C.add x a) = true := by rw [B_add_right, h, C.B_self]; rfl
    simp [this, C.add_assoc, C.add_self, C.add_zero]
theorem B_T_left (a x y : V) : C.B (C.T a x) y = xor (C.B x y) (C.B a x && C.B a y) := by
  unfold T; cases h : C.B a x <;> simp [C.B_add_left]
theorem add_left_comm (x y z : V) : C.add x (C.add y z) = C.add y (C.add x z) := by
  rw [← C.add_assoc, C.add_comm x y, C.add_assoc]
theorem add_cancel_left (a z : V) : C.add a (C.add a z) = z := by
  rw [← C.add_assoc, C.add_self, C.add_comm, C.add_zero]
theorem crossing (a x y : V) : C.T a (C.T x y) = C.T (C.T a x) (C.T a y) := by
  have hxa : C.B x a = C.B a x := C.B_symm x a
  have hya : C.B y a = C.B a y := C.B_symm y a
  have hyx : C.B y x = C.B x y := C.B_symm y x
  cases p : C.B a x <;> cases q : C.B x y <;> cases r : C.B a y
  all_goals
    simp only [T, p, q, r, hxa, hya, hyx, B_add_right, C.B_add_left, C.B_self, Bool.xor_false, Bool.false_xor,
      Bool.xor_true, Bool.true_xor, Bool.not_false, Bool.not_true, ite_true, ite_false, if_true, if_false,
      Bool.false_eq_true]
  all_goals simp [C.add_assoc, C.add_self, C.add_zero, C.add_comm, add_left_comm, add_cancel_left]
theorem conj (a w y : V) : C.T a (C.T w (C.T a y)) = C.T (C.T a w) y := by
  rw [crossing, T_invol]
/-- witness-scalar/Reduction.md: with a common witness a (B(a,v) = 1), T_v = T_a T_(a+v) T_a. -/
theorem witness_flip (a v y : V) (hav : C.B a v = true) :
    C.T a (C.T (C.add a v) (C.T a y)) = C.T v y := by
  rw [conj]
  have : C.T a (C.add a v) = v := by
    unfold T
    have hb : C.B a (C.add a v) = true := by rw [B_add_right, C.B_self, hav]; rfl
    rw [if_pos hb, C.add_comm a v, C.add_assoc, C.add_self, C.add_zero]
  rw [this]
/-- OBL DERIVATION step 12 (one direction of `order_matters_iff`): silent turns commute. -/
theorem silent_commute (a x y : V) (h : C.B a x = false) : C.T a (C.T x y) = C.T x (C.T a y) := by
  rw [crossing]
  have : C.T a x = x := by unfold T; rw [h]; rfl
  rw [this]
/-- witness-scalar/Reduction.md: "This is a relabeling of profiles that preserves every comparison." -/
theorem T_preserves_B (a x y : V) : C.B (C.T a x) (C.T a y) = C.B x y := by
  rw [B_T_left, B_T]
  have hxa : C.B x a = C.B a x := C.B_symm x a
  have hya : C.B y a = C.B a y := C.B_symm y a
  have hxy : C.B y x = C.B x y := C.B_symm y x
  unfold T
  cases p : C.B a x <;> cases q : C.B a y <;> cases r : C.B x y <;>
    simp [p, q, r, hxa, hya, hxy, B_add_right, C.B_add_left, C.B_self]
/-- witness-composition/REPORT.md (Four-Name Theorem): x' = x + B(x,p) d + B(x,d) p removes the readings of d and p. -/
def sm (b : Bool) (a : V) : V := if b then a else C.zero
def resid (d p x : V) : V := C.add x (C.add (C.sm (C.B x p) d) (C.sm (C.B x d) p))
theorem B_zero_left (w : V) : C.B C.zero w = false := by
  have h := C.B_add_left w w w
  rw [C.add_self] at h
  rw [h]; cases C.B w w <;> rfl
theorem B_zero_right (z : V) : C.B z C.zero = false := by
  rw [C.B_symm]; exact B_zero_left C z
theorem resid_silent (d p x : V) (hdp : C.B d p = true) :
    C.B d (C.resid d p x) = false ∧ C.B p (C.resid d p x) = false := by
  have hpd : C.B p d = true := by rw [C.B_symm]; exact hdp
  have hxd : C.B d x = C.B x d := C.B_symm d x
  have hxp : C.B p x = C.B x p := C.B_symm p x
  unfold resid sm
  cases e1 : C.B x p <;> cases e2 : C.B x d <;>
    simp [B_add_right, B_zero_right, B_zero_left, C.B_self, hdp, hpd, hxd, hxp, e1, e2]
theorem four_name_identity (d p x y : V) (hdp : C.B d p = true) :
    C.B (C.resid d p x) (C.resid d p y) = xor (C.B x y) (xor (C.B x d && C.B p y) (C.B x p && C.B d y)) := by
  have hpd : C.B p d = true := by rw [C.B_symm]; exact hdp
  have s1 : C.B d x = C.B x d := C.B_symm d x
  have s2 : C.B p x = C.B x p := C.B_symm p x
  have s3 : C.B d y = C.B y d := C.B_symm d y
  have s4 : C.B p y = C.B y p := C.B_symm p y
  have s5 : C.B y x = C.B x y := C.B_symm y x
  unfold resid sm
  cases e1 : C.B x p <;> cases e2 : C.B x d <;> cases e3 : C.B y p <;> cases e4 : C.B y d <;>
    simp [B_add_right, C.B_add_left, B_zero_right, B_zero_left, C.B_self, hdp, hpd, s1, s2, s3, s4, s5, e1, e2, e3, e4]
/-- spec/F18: "`T_a` linear (`T_a(x+y) = T_a x + T_a y`)", verified there on 448 random D; here for every space. -/
theorem T_linear (a x y : V) : C.T a (C.add x y) = C.add (C.T a x) (C.T a y) := by
  unfold T
  rw [B_add_right]
  cases p : C.B a x <;> cases q : C.B a y <;>
    simp [C.add_assoc, C.add_comm, add_left_comm, add_cancel_left]
/-- Section 1.12, the "two structures" identity, general part 1: two elements have the same commutation record
    exactly when they differ by an element of the radical. So the fibres of the record are the radical's cosets. -/
namespace Descent
variable {V : Type} (C : Comparison V)
/-- **Descent of a turn** (Fork transcript F0131): for a subspace K, the turn by a respects the cosets of K
    (T_a(x + k) − T_a(x) ∈ K for every x and every k ∈ K) exactly when a ∈ K or a is silent to all of K. -/
theorem descends_iff (K : V → Prop) (hadd : ∀ u v, K u → K v → K (C.add u v)) (a : V) :
    (∀ x k, K k → K (C.add (C.T a (C.add x k)) (C.T a x))) ↔ (K a ∨ ∀ k, K k → C.B a k = false) := by
  have diff : ∀ x k, C.add (C.T a (C.add x k)) (C.T a x) = C.T a k := by
    intro x k
    rw [C.T_linear, C.add_comm (C.T a x) (C.T a k), C.add_assoc, C.add_self, C.add_zero]
  simp only [diff]
  constructor
  · intro h
    by_cases hKa : K a
    · exact Or.inl hKa
    · right
      intro k hk
      cases hb : C.B a k
      · rfl
      · exfalso
        have hTk := h C.zero k hk
        unfold T at hTk
        rw [hb] at hTk
        simp only [if_true] at hTk
        have := hadd _ _ hk hTk
        rw [← C.add_assoc, C.add_self, C.add_comm, C.add_zero] at this
        exact hKa this
  · intro h x k hk
    unfold T
    rcases h with hKa | hperp
    · cases C.B a k
      · exact hk
      · exact hadd _ _ hk hKa
    · rw [hperp k hk]; exact hk
end Descent
end Comparison
