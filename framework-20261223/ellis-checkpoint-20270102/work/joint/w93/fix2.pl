# the theorem on links for any number of links; and the star in words of any group
s{/-- \*\*7\.\*\* Four links.*?\nend Minus\n}{<<'X'}se or die 1;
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
theorem star_is_order (ee : e * e = 1) (c1 : x₁ * e = e * x₁) (c2 : y₁ * e = e * y₁) (c3 : x₂ * e = e * x₂) (c4 : y₂ * e = e * y₂) (c5 : x₃ * e = e * x₃) (c6 : y₃ * e = e * y₃)
    (o1 : y₁ * x₁ = e * (x₁ * y₁)) (o2 : y₂ * x₂ = e * (x₂ * y₂)) (o3 : y₃ * x₃ = e * (x₃ * y₃))
    (a1 : x₂ * x₁ = x₁ * x₂) (a2 : x₂ * y₁ = y₁ * x₂) (a3 : y₂ * x₁ = x₁ * y₂) (a4 : y₂ * y₁ = y₁ * y₂)
    (b1 : x₃ * x₁ = x₁ * x₃) (b2 : x₃ * y₁ = y₁ * x₃) (b3 : y₃ * x₁ = x₁ * y₃) (b4 : y₃ * y₁ = y₁ * y₃)
    (d1 : x₃ * x₂ = x₂ * x₃) (d2 : x₃ * y₂ = y₂ * x₃) (d3 : y₃ * x₂ = x₂ * y₃) (d4 : y₃ * y₂ = y₂ * y₃) :
    (x₁ * y₂ * y₃) * (y₁ * x₂ * y₃) * (y₁ * y₂ * x₃) = e * ((y₁ * y₁) * (y₂ * y₂) * (y₃ * y₃)) * (x₁ * x₂ * x₃) := by
  have up : ∀ {a b c : G}, a * b = c → ∀ d, a * (b * d) = c * d := fun h d => by rw [← mul_assoc, h]
  simp only [mul_assoc, ee, c1, c2, c3, c4, c5, c6, o1, o2, o3, a1, a2, a3, a4, b1, b2, b3, b4, d1, d2, d3, d4, up ee, up c1, up c2, up c3, up c4, up c5, up c6, up o1, up o2, up o3, up a1, up a2, up a3, up a4, up b1, up b2, up b3, up b4, up d1, up d2, up d3, up d4, one_mul, mul_one]
/-- **9. So a table fits only if order makes no difference.** Let the ten things have answers beforehand, in any numbers that swap, and let each round hold. Then the answer to e is 1: x y and y x are told apart nowhere. -/
theorem table_only_without_order {A : Type*} [CommGroup A] (E a₁ b₁ a₂ b₂ a₃ b₃ q p r z : A) (h1 : q = a₁ * b₂ * b₃) (h2 : p = b₁ * a₂ * b₃) (h3 : r = b₁ * b₂ * a₃) (h4 : z = a₁ * a₂ * a₃) (h5 : q * p * r = E * ((b₁ * b₁) * (b₂ * b₂) * (b₃ * b₃)) * z) : E = 1 := by
  subst h1 h2 h3 h4
  have k : a₁ * b₂ * b₃ * (b₁ * a₂ * b₃) * (b₁ * b₂ * a₃) = b₁ * b₁ * (b₂ * b₂) * (b₃ * b₃) * (a₁ * a₂ * a₃) := by
    simp only [mul_assoc, mul_comm, mul_left_comm]
  rw [k, mul_assoc E] at h5
  exact (mul_eq_right.1 h5.symm)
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
  rw [k] at l; exact mul_eq_right.1 l
end order
end Minus
X
s/#print axioms Minus\.links_have_none/#print axioms Minus.links_have_none\n#print axioms Minus.star_is_order\n#print axioms Minus.table_only_without_order\n#print axioms Minus.two_goes/ or die 2;
