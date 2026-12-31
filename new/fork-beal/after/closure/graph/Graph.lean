import Std

namespace ResponseCut
set_option autoImplicit false

abbrev C := Fin 3
def rot : C → C := fun i => if i = 0 then 1 else if i = 1 then 2 else 0
theorem rotInj : ∀ i j, rot i = rot j → i = j := by decide

abbrev Test := List C → Bool
def cov (R : Test) := ∀ w, R (w.map rot) = R w
def det (a b c d e f g h i : Bool) : Int :=
  let I : Bool → Int := fun x => x.toNat
  I a * (I e * I i - I f * I h) - I b * (I d * I i - I f * I g)
    + I c * (I d * I h - I e * I g)

theorem cyclic (a b c : Bool) :
    det a c b b a c c b a = 0 ↔ a = b ∧ b = c := by
  cases a <;> cases b <;> cases c <;> decide

-- Rows are p++[0],p++[1],p++[2]. Columns are s, rot s, rot² s.
def minor (R : Test) (p s : List C) :=
  let v := fun i t => R (p ++ (i :: t))
  let b := s.map rot
  let c := b.map rot
  det (v 0 s) (v 0 b) (v 0 c) (v 1 s) (v 1 b) (v 1 c) (v 2 s) (v 2 b) (v 2 c)

def tiny (R : Test) (n : Nat) :=
  ∀ p s : List C, p.length + 1 + s.length = n → minor R p s = 0

theorem first (R : Test) (h : cov R) (s : List C) (m : minor R [] s = 0) (i : C) :
    R (i :: s) = R (0 :: s) := by
  have h0 : ∀ t, R (1 :: t.map rot) = R (0 :: t) := fun t => h (0 :: t)
  have h1 : ∀ t, R (2 :: t.map rot) = R (1 :: t) := fun t => h (1 :: t)
  have h2 : ∀ t, R (0 :: t.map rot) = R (2 :: t) := fun t => h (2 :: t)
  simp only [minor, List.nil_append, h0, h1, h2, cyclic] at m
  have hi : i = 0 ∨ i = 1 ∨ i = 2 := by revert i; decide
  rcases hi with rfl | rfl | rfl
  · rfl
  · exact m.left.symm
  · exact (m.left.trans m.right).symm

-- Hiding one independent leading digit preserves the hypotheses at shorter length.
theorem collapse (n : Nat) (R : Test)
    (h : ∀ w : List C, w.length = n → R (w.map rot) = R w) (m : tiny R n)
    (x y : List C) (a : x.length = n) (b : y.length = n) : R x = R y := by
  induction n generalizing R x y with
  | zero => simp [List.length_eq_zero_iff.mp a, List.length_eq_zero_iff.mp b]
  | succ n ih =>
    have first' (s : List C) (e : s.length = n) (i : C) : R (i :: s) = R (0 :: s) := by
      let Z := fun t : List C => if t.length = n+1 then R t else false
      have hz : cov Z := by
        intro t
        simp only [Z, List.length_map]
        split
        · exact h t (by assumption)
        · rfl
      have hm : minor Z [] s = 0 := by
        have u := m [] s (by simp [e, Nat.add_comm])
        simpa [minor,Z,e] using u
      simpa [Z,e] using first Z hz s hm i
    let R' := fun t => R (0 :: t)
    have hx : ∀ t : List C, t.length = n → R' (t.map rot) = R' t := by
      intro t v
      exact (first' (t.map rot) (by simp [v]) 1).symm.trans (h (0 :: t) (by simp [v]))
    have hy : tiny R' n := by
      intro p s e
      exact m (0 :: p) s (by simp; omega)
    cases x with
    | nil => contradiction
    | cons i x =>
      cases y with
      | nil => contradiction
      | cons j y =>
        simp only [List.length_cons, Nat.add_right_cancel_iff] at a b
        exact (first' x a i).trans ((ih R' hx hy x y a b).trans (first' y b j).symm)

-- Compact switch boundary on vertices 0 and 3.
theorem switchLaw (hasSat : Bool) :
    det true hasSat hasSat hasSat true hasSat hasSat hasSat true =
      if hasSat then 0 else 1 := by cases hasSat <;> decide

theorem freeProjection (d r s l : Nat) (hr : r ≥ l) (hs : s = d) :
    r + s - d ≥ l := by omega

theorem cutRate (k q t a b : Nat) (h1 : 16*t = k*q) (h2 : t ≤ 2*a) (h3 : a ≤ 2*b) :
    2*k*q ≤ 128*b := by
  rw [Nat.mul_assoc, ← h1]
  omega

#print axioms rotInj
#print axioms cyclic
#print axioms first
#print axioms collapse
#print axioms switchLaw
#print axioms freeProjection
#print axioms cutRate
end ResponseCut
