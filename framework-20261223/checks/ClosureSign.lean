import Mathlib
/-! # ClosureSign: the relative sign of two contact words, from the order record and one comparison
Framework session, Jan 1, 2027. Lean 4.15.0, Mathlib v4.15.0. For `closure/PRIMITIVE-CLOSURE-AUDIT.md`.
Part A (any ring, no Hilbert space, no numbers beyond integer coefficients):
  `const_cross`  if every cross pair of parents obeys x z = s z x with one and the same s (s need not even be central), then
                 (a x + b y)(c z + d w) = s (c z + d w)(a x + b y).
  `swap_adj`     in a word of such contact elements, swapping two neighbours multiplies by their sign;
                 so any two orders of one multiset of calls differ by the signs of the pairs whose order differs.
Part B (the register: profiles over ZMod 2, turn x ↦ x + B p x • p, as in F18):
  `silent_turns_commute`  turns by two silent actors commute.
  `register_blind`        with every cross comparison equal to one value c, the turns by x + y and z + w
                          swap their own parents, fix the others and commute, whatever c is.
So the register turns cannot tell c = 0 from c = 1, while part A gives the literal sign (-1)^c,
and c itself is one ordinary comparison of two retained parents. -/
namespace ClosureSign
section A
variable {R : Type*} [Ring R]
/-- one cross pair, with integer coefficients -/
theorem one_pair (s p q : R) (hpq : p * q = s * (q * p)) (a c : ℤ) :
    (a : R) * (p * ((c : R) * q)) = s * ((c : R) * (q * ((a : R) * p))) := by
  rw [← (Int.cast_commute c p).left_comm, hpq, (Int.cast_commute c s).left_comm, (Int.cast_commute a s).left_comm,
    ← (Int.cast_commute a q).left_comm, (Int.cast_commute a (c : R)).left_comm]
/-- **const_cross** -/
theorem const_cross (x y z w s : R)
    (hxz : x * z = s * (z * x)) (hxw : x * w = s * (w * x)) (hyz : y * z = s * (z * y)) (hyw : y * w = s * (w * y))
    (a b c d : ℤ) : ((a : R) * x + (b : R) * y) * ((c : R) * z + (d : R) * w) = s * (((c : R) * z + (d : R) * w) * ((a : R) * x + (b : R) * y)) := by
  simp only [add_mul, mul_add, mul_assoc]
  rw [one_pair s x z hxz a c, one_pair s x w hxw a d, one_pair s y z hyz b c, one_pair s y w hyw b d]
  abel
variable {ι : Type*} (u : ι → R) (ε : ι → ι → R)
/-- the product of a word -/
def prod (L : List ι) : R := (L.map u).prod
/-- **swap_adj**: in any word, swapping two neighbouring calls multiplies the literal product by their sign.
Every reordering of a word is a chain of such swaps, so the relative sign of two words with one multiset of calls
is the product of the signs of the pairs whose order differs (checked for all words up to length 6 in `cross_sign.py`). -/
theorem swap_adj (hc : ∀ i j (r : R), ε i j * r = r * ε i j) (h : ∀ i j, u i * u j = ε i j * (u j * u i))
    (A B : List ι) (i j : ι) : prod u (A ++ i :: j :: B) = ε i j * prod u (A ++ j :: i :: B) := by
  simp only [prod, List.map_append, List.map_cons, List.prod_append, List.prod_cons]
  rw [← mul_assoc (u i), h i j, mul_assoc (ε i j), ← mul_assoc _ (ε i j), ← hc i j, mul_assoc]
  simp only [mul_assoc]
end A
section B
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
/-- the register turn of F18 -/
def turn (p x : V) : V := x + B p x • p
theorem two (c : ZMod 2) : c + c = 0 := by fin_cases c <;> rfl
/-- **silent_turns_commute** -/
theorem silent_turns_commute (sym : ∀ u v, B u v = B v u) (p q x : V) (h : B p q = 0) :
    turn B p (turn B q x) = turn B q (turn B p x) := by
  unfold turn
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, h, sym q p, mul_zero, add_zero]
  abel
/-- **register_blind**: with one cross value c for all four cross pairs, the turns do the same, whatever c is. -/
theorem register_blind (sym : ∀ u v, B u v = B v u) (self : ∀ p, B p p = 0) (x y z w : V) (c : ZMod 2)
    (hxy : B x y = 1) (hzw : B z w = 1) (hxz : B x z = c) (hxw : B x w = c) (hyz : B y z = c) (hyw : B y w = c) :
    turn B (x + y) x = y ∧ turn B (x + y) y = x ∧ turn B (x + y) z = z ∧ turn B (x + y) w = w ∧
    turn B (z + w) z = w ∧ turn B (z + w) w = z ∧ turn B (z + w) x = x ∧ turn B (z + w) y = y ∧
    ∀ v, turn B (x + y) (turn B (z + w) v) = turn B (z + w) (turn B (x + y) v) := by
  have xx : ∀ v : V, v + v = 0 := fun v => by rw [← two_smul (ZMod 2) v, show (2 : ZMod 2) = 0 from rfl, zero_smul]
  have b1 : B (x + y) x = 1 := by rw [map_add, LinearMap.add_apply, self, sym y x, hxy, zero_add]
  have b2 : B (x + y) y = 1 := by rw [map_add, LinearMap.add_apply, self, hxy, add_zero]
  have b3 : B (x + y) z = 0 := by rw [map_add, LinearMap.add_apply, hxz, hyz, two]
  have b4 : B (x + y) w = 0 := by rw [map_add, LinearMap.add_apply, hxw, hyw, two]
  have b5 : B (z + w) z = 1 := by rw [map_add, LinearMap.add_apply, self, sym w z, hzw, zero_add]
  have b6 : B (z + w) w = 1 := by rw [map_add, LinearMap.add_apply, self, hzw, add_zero]
  have b7 : B (z + w) x = 0 := by rw [map_add, LinearMap.add_apply, sym z x, sym w x, hxz, hxw, two]
  have b8 : B (z + w) y = 0 := by rw [map_add, LinearMap.add_apply, sym z y, sym w y, hyz, hyw, two]
  have bef : B (x + y) (z + w) = 0 := by rw [map_add, b3, b4, add_zero]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, fun v => silent_turns_commute B sym _ _ v bef⟩ <;> unfold turn
  · rw [b1, one_smul, ← add_assoc, xx, zero_add]
  · rw [b2, one_smul, add_comm x y, ← add_assoc, xx, zero_add]
  · rw [b3, zero_smul, add_zero]
  · rw [b4, zero_smul, add_zero]
  · rw [b5, one_smul, ← add_assoc, xx, zero_add]
  · rw [b6, one_smul, add_comm z w, ← add_assoc, xx, zero_add]
  · rw [b7, zero_smul, add_zero]
  · rw [b8, zero_smul, add_zero]
end B
end ClosureSign
#print axioms ClosureSign.const_cross
#print axioms ClosureSign.swap_adj
#print axioms ClosureSign.silent_turns_commute
#print axioms ClosureSign.register_blind
