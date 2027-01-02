import Mathlib
/-! # Plus or minus. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 2, 2027. Ellis session, run 93.
T: the things. A round is a set of things that are silent to each other and cancel. A rule says for each round what its answers add up to, by twos: 0 is plus, 1 is minus. A table gives each thing its answer beforehand. -/
open Finset
set_option linter.unusedSectionVars false
namespace Minus
section rules
variable {T R : Type*} [Fintype T] [DecidableEq T] [Fintype R] [DecidableEq R] (r : R → Finset T)
def table (f : T → ZMod 2) (s : R → ZMod 2) : Prop := ∀ c, ∑ t ∈ r c, f t = s c
/-- a closed set of rounds: each thing is in an even number of them -/
def closed (C : Finset R) : Prop := ∀ t, ((C.filter fun c => t ∈ r c).card : ZMod 2) = 0
theorem over (C : Finset R) (f : T → ZMod 2) : ∑ c ∈ C, ∑ t ∈ r c, f t = ∑ t, ((C.filter fun c => t ∈ r c).card : ZMod 2) * f t := by
  have : ∀ c ∈ C, ∑ t ∈ r c, f t = ∑ t, if t ∈ r c then f t else 0 := fun c _ => by rw [sum_ite_mem, univ_inter]
  rw [sum_congr rfl this, sum_comm]; refine sum_congr rfl fun t _ => ?_
  rw [← sum_filter, sum_const, nsmul_eq_mul]
/-- **1. Round a closed set a table says plus.** -/
theorem table_says_plus (f : T → ZMod 2) (s : R → ZMod 2) (h : table r f s) (C : Finset R) (c : closed r C) : ∑ x ∈ C, s x = 0 := by
  rw [← sum_congr rfl fun x _ => h x, over]; exact sum_eq_zero fun t _ => by rw [c t, zero_mul]
/-- **2. And that is all there is to tell.** If a rule says plus round each closed set, it has a table. So beyond the names of things, the only facts are the signs of closed sets. (For space: run 87, one thing to tell round a ring.) -/
theorem only_closed_sets_tell (s : R → ZMod 2) (h : ∀ C : Finset R, closed r C → ∑ x ∈ C, s x = 0) : ∃ f, table r f s := by
  let M : (T → ZMod 2) →ₗ[ZMod 2] (R → ZMod 2) := { toFun := fun f c => ∑ t ∈ r c, f t, map_add' := fun f g => by ext c; simp [sum_add_distrib], map_smul' := fun a f => by ext c; simp [mul_sum] }
  by_contra no
  have out : s ∉ LinearMap.range M := fun ⟨f, hf⟩ => no ⟨f, fun c => congrFun hf c⟩
  rw [← Subspace.dualAnnihilator_dualCoannihilator_eq (W := LinearMap.range M), Submodule.mem_dualCoannihilator] at out; push_neg at out
  obtain ⟨φ, hφ, ne⟩ := out
  have bit : ∀ x : ZMod 2, x = 0 ∨ x = 1 := by decide
  let C := univ.filter fun c => φ (Pi.single c 1) = 1
  have ev : ∀ g : R → ZMod 2, φ g = ∑ c ∈ C, g c := fun g => by
    have e : g = ∑ c, g c • (Pi.single c 1 : R → ZMod 2) := by ext x; simp [Finset.sum_apply, Pi.single_apply]
    conv_lhs => rw [e]
    rw [map_sum, sum_filter]; refine sum_congr rfl fun c _ => ?_
    rw [map_smul, smul_eq_mul]; rcases bit (φ (Pi.single c 1)) with z | z <;> simp [z]
  have hC : closed r C := fun t => by
    have := (Submodule.mem_dualAnnihilator φ).1 hφ (M (Pi.single t 1)) ⟨_, rfl⟩
    rw [ev, show ∑ c ∈ C, M (Pi.single t 1) c = ∑ c ∈ C, ∑ x ∈ r c, (Pi.single t 1 : T → ZMod 2) x from rfl, over] at this
    simpa [Pi.single_apply] using this
  exact ne (by rw [ev]; exact h C hC)
/-- **3. An odd closed set.** If each thing is in an even number of its rounds, and the rule says minus an odd number of times, nobody can hold the answers beforehand. -/
theorem nobody_holds (s : R → ZMod 2) (C : Finset R) (c : closed r C) (odd : ∑ x ∈ C, s x = 1) : ¬ ∃ f, table r f s := fun ⟨f, h⟩ => by
  rw [table_says_plus r f s h C c] at odd; exact zero_ne_one odd
end rules
/-- **4. Six silent things asked together.** Whatever they answer: a b c d, c d e f and a b e f together say plus. So a rule that says minus for every round can not be answered. -/
theorem asked_together (a b c d e f : ZMod 2) : (a + b + c + d) + (c + d + e + f) + (a + b + e + f) = 0 := by
  have h : (2 : ZMod 2) = 0 := rfl
  linear_combination (a + b + c + d + e + f) * h
/-! ## The star of three places -/
/-- a letter: nothing, x, y, or what the two make; and words of three places with a sign, where start things square to minus -/
abbrev L := Fin 4
/-- the product of two letters, and its sign: the order counts -/
def mul1 (a b : L) : L × Bool := match a, b with
  | 0, b => (b, false) | a, 0 => (a, false)
  | 1, 1 => (0, true) | 2, 2 => (0, true) | 3, 3 => (0, true)
  | 1, 2 => (3, false) | 2, 1 => (3, true) | 2, 3 => (1, false) | 3, 2 => (1, true) | 3, 1 => (2, false) | 1, 3 => (2, true) | _, _ => (0, false)
abbrev Word := L × L × L
def mul (u v : Word × Bool) : Word × Bool := ((( mul1 u.1.1 v.1.1).1, (mul1 u.1.2.1 v.1.2.1).1, (mul1 u.1.2.2 v.1.2.2).1), xor (xor u.2 v.2) (xor (mul1 u.1.1 v.1.1).2 (xor (mul1 u.1.2.1 v.1.2.1).2 (mul1 u.1.2.2 v.1.2.2).2)))
def silent (u v : Word) : Bool := (mul (u, false) (v, false)).2 == (mul (v, false) (u, false)).2
/-- the ten things: x or y at each place, and four that join all three -/
def thing : Fin 10 → Word := ![(1,0,0), (0,1,0), (0,0,1), (2,0,0), (0,2,0), (0,0,2), (1,2,2), (2,1,2), (2,2,1), (1,1,1)]
/-- the five rounds -/
def star : Fin 5 → Fin 4 → Fin 10 := ![![0, 4, 5, 6], ![3, 1, 5, 7], ![3, 4, 2, 8], ![0, 1, 2, 9], ![6, 7, 8, 9]]
def product (c : Fin 5) : Word × Bool := mul (mul (mul (thing (star c 0), false) (thing (star c 1), false)) (thing (star c 2), false)) (thing (star c 3), false)
/-- **5. Each of the five is a round:** its things are silent to each other and cancel. Each thing is in just two of them. And the words say minus five times. -/
theorem star_is_closed : (∀ c, (∀ i j, silent (thing (star c i)) (thing (star c j)) = true) ∧ (product c).1 = (0, 0, 0)) ∧ (∀ t, (univ.filter fun c => ∃ i, star c i = t).card = 2) ∧ ∀ c, (product c).2 = true := by decide
/-- **6. So no table.** Whatever answers one gives the ten things beforehand, they can not say minus in all five rounds. -/
theorem no_answers_beforehand : ¬ ∃ f : Fin 10 → ZMod 2, ∀ c, ∑ i, f (star c i) = 1 := by
  rintro ⟨f, h⟩
  have h0 := h 0; have h1 := h 1; have h2 := h 2; have h3 := h 3; have h4 := h 4
  simp only [star, Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons, Matrix.cons_val_two, Matrix.tail_cons, Matrix.cons_val_three, Matrix.cons_val_four] at h0 h1 h2 h3 h4
  have t : (2 : ZMod 2) = 0 := rfl
  have : (1 : ZMod 2) = 0 := by linear_combination (f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7 + f 8 + f 9 - 2) * t - h0 - h1 - h2 - h3 - h4
  exact one_ne_zero this
/-! ## A world of links has no rounds -/
/-- **7.** Links that are silent to each other have no point in common. So some point is in just one of them, and they never cancel, however many they are. -/
theorem links_have_none {X : Type*} [DecidableEq X] (S : Finset (Finset X)) (two : ∀ v ∈ S, v.card = 2) (sil : ∀ v ∈ S, ∀ w ∈ S, (v ∩ w).card ≠ 1) (ne : S.Nonempty) : ∃ p, (S.filter fun v => p ∈ v).card = 1 := by
  obtain ⟨a, ha⟩ := ne
  obtain ⟨p, hp⟩ : a.Nonempty := card_pos.1 (by rw [two a ha]; exact two_pos)
  refine ⟨p, card_eq_one.2 ⟨a, ?_⟩⟩
  ext v; rw [mem_filter, mem_singleton]
  constructor
  · rintro ⟨hv, pv⟩
    have pos : 0 < (a ∩ v).card := card_pos.2 ⟨p, mem_inter.2 ⟨hp, pv⟩⟩
    have n := sil a ha v hv
    have ca := two a ha; have cv := two v hv
    have le := card_le_card (inter_subset_left (s₁ := a) (s₂ := v))
    have e1 : a ∩ v = a := eq_of_subset_of_card_le inter_subset_left (by omega)
    have e2 : a ∩ v = v := eq_of_subset_of_card_le inter_subset_right (by omega)
    rw [← e1, e2]
  · rintro rfl; exact ⟨ha, hp⟩
/-! ## The minus of the star is the minus between x y and y x. Words in any group -/
section order
variable {G : Type*} [Group G] (e x₁ y₁ x₂ y₂ x₃ y₃ : G)
/-- **8.** Let swapping two others bring e, at each of three places: y x = e x y. And let it be that e swaps freely, that twice e is nothing, and that things at different places swap freely. Then the round of q, p, r and z brings e too: once, and the squares of the y. -/
theorem star_is_order (ee : e * e = 1) (c1 : x₁ * e = e * x₁) (c2 : y₁ * e = e * y₁) (c3 : x₂ * e = e * x₂) (c4 : y₂ * e = e * y₂) (c6 : y₃ * e = e * y₃)
    (o1 : y₁ * x₁ = e * (x₁ * y₁)) (o2 : y₂ * x₂ = e * (x₂ * y₂)) (o3 : y₃ * x₃ = e * (x₃ * y₃))
    (a2 : x₂ * y₁ = y₁ * x₂) (a3 : y₂ * x₁ = x₁ * y₂) (a4 : y₂ * y₁ = y₁ * y₂)
    (b3 : y₃ * x₁ = x₁ * y₃) (b4 : y₃ * y₁ = y₁ * y₃)
    (d3 : y₃ * x₂ = x₂ * y₃) (d4 : y₃ * y₂ = y₂ * y₃) :
    (x₁ * y₂ * y₃) * (y₁ * x₂ * y₃) * (y₁ * y₂ * x₃) = e * ((y₁ * y₁) * (y₂ * y₂) * (y₃ * y₃)) * (x₁ * x₂ * x₃) := by
  have up : ∀ {a b c : G}, a * b = c → ∀ d, a * (b * d) = c * d := fun h d => by rw [← mul_assoc, h]
  simp only [mul_assoc, ee, c1, c2, c3, c4, c6, o1, o2, o3, a2, a3, a4, b3, b4, d3, d4, up ee, up c1, up c2, up c3, up c4, up c6, up o1, up o2, up o3, up a2, up a3, up a4, up b3, up b4, up d3, up d4, one_mul, mul_one]
/-- **9. So a table fits only if order makes no difference.** Let the ten things have answers beforehand, in any numbers that swap, and let each round hold. Then the answer to e is 1: x y and y x are told apart nowhere. -/
theorem table_only_without_order {A : Type*} [CommGroup A] (E a₁ b₁ a₂ b₂ a₃ b₃ q p r z : A) (h1 : q = a₁ * b₂ * b₃) (h2 : p = b₁ * a₂ * b₃) (h3 : r = b₁ * b₂ * a₃) (h4 : z = a₁ * a₂ * a₃) (h5 : q * p * r = E * ((b₁ * b₁) * (b₂ * b₂) * (b₃ * b₃)) * z) : E = 1 := by
  subst h1 h2 h3 h4
  have k : a₁ * b₂ * b₃ * (b₁ * a₂ * b₃) * (b₁ * b₂ * a₃) = b₁ * b₁ * (b₂ * b₂) * (b₃ * b₃) * (a₁ * a₂ * a₃) := by
    simp only [mul_assoc, mul_comm, mul_left_comm]
  rw [k, mul_assoc E] at h5
  exact mul_left_eq_self.1 h5.symm
/-- **10. In two goes two places are enough.** v: an answer for each word, such that words that swap are answered by the product. Ask x₁y₂ and y₁x₂, then x₁x₂ and y₁y₂. Again the answer to e is 1. -/
theorem two_goes {A : Type*} [CommGroup A] (v : G → A) (m : ∀ a b : G, a * b = b * a → v (a * b) = v a * v b) (ee : e * e = 1) (c : ∀ g : G, e * g = g * e)
    (o1 : y₁ * x₁ = e * (x₁ * y₁)) (o2 : y₂ * x₂ = e * (x₂ * y₂)) (a1 : x₂ * x₁ = x₁ * x₂) (a2 : x₂ * y₁ = y₁ * x₂) (a3 : y₂ * x₁ = x₁ * y₂) (a4 : y₂ * y₁ = y₁ * y₂) : v e = 1 := by
  have up : ∀ {a b c : G}, a * b = c → ∀ d, a * (b * d) = c * d := fun h d => by rw [← mul_assoc, h]
  have c1 := (c x₁).symm; have c2 := (c y₁).symm; have c3 := (c x₂).symm; have c4 := (c y₂).symm
  have one : (x₁ * y₂) * (y₁ * x₂) = e * ((x₁ * x₂) * (y₁ * y₂)) := by
    simp only [mul_assoc, c1, c2, c3, c4, o1, o2, a1, a2, a3, a4, up c1, up c2, up c3, up c4, up o1, up o2, up a1, up a2, up a3, up a4]
  have s1 : (x₁ * y₂) * (y₁ * x₂) = (y₁ * x₂) * (x₁ * y₂) := by
    simp only [mul_assoc, c1, c2, c3, c4, o1, o2, a1, a2, a3, a4, up c1, up c2, up c3, up c4, up o1, up o2, up a1, up a2, up a3, up a4]
  have s2 : (x₁ * x₂) * (y₁ * y₂) = (y₁ * y₂) * (x₁ * x₂) := by
    simp only [mul_assoc, ee, up ee, c1, c2, c3, c4, o1, o2, a1, a2, a3, a4, up c1, up c2, up c3, up c4, up o1, up o2, up a1, up a2, up a3, up a4, one_mul]
  have l := m _ _ s1
  rw [one, m _ _ (c _), m _ _ s2, m _ _ a1.symm, m _ _ a4.symm, m _ _ a3.symm, m _ _ a2.symm] at l
  have k : v x₁ * v y₂ * (v y₁ * v x₂) = v x₁ * v x₂ * (v y₁ * v y₂) := by simp only [mul_assoc, mul_comm, mul_left_comm]
  rw [k] at l; exact mul_left_eq_self.1 l
end order
end Minus
#print axioms Minus.table_says_plus
#print axioms Minus.only_closed_sets_tell
#print axioms Minus.nobody_holds
#print axioms Minus.asked_together
#print axioms Minus.star_is_closed
#print axioms Minus.no_answers_beforehand
#print axioms Minus.links_have_none
#print axioms Minus.star_is_order
#print axioms Minus.table_only_without_order
#print axioms Minus.two_goes
