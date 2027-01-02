
/-! ## 70. The One Bit Witness Theorem, concrete part: the standard symplectic space on 2m cells, as bit lists. -/
namespace OneBit
open RankCount
/-- The symplectic pairing on consecutive pairs (x₀, z₀, x₁, z₁, ...). -/
def sp : List Bool → List Bool → Bool
  | a :: b :: l, c :: d :: l' => xor (xor (a && d) (b && c)) (sp l l')
  | _, _ => false
theorem two_cons (l : List Bool) (m : Nat) (h : l.length = 2 * (m + 1)) :
    ∃ a b l', l = a :: b :: l' ∧ l'.length = 2 * m := by
  match l, h with
  | a :: b :: l', h => exact ⟨a, b, l', rfl, by simp at h; omega⟩
  | [], h => simp only [List.length_nil] at h; omega
  | [_], h => simp only [List.length_singleton] at h; omega
theorem nil_of (l : List Bool) (h : l.length = 2 * 0) : l = [] := List.eq_nil_of_length_eq_zero (by simpa using h)
theorem sp_xor_right : ∀ m (x y z : List Bool), x.length = 2 * m → y.length = 2 * m → z.length = 2 * m →
    sp x (xorL y z) = xor (sp x y) (sp x z)
  | 0, x, y, z, hx, hy, hz => by rw [nil_of x hx, nil_of y hy, nil_of z hz]; rfl
  | m + 1, x, y, z, hx, hy, hz => by
    obtain ⟨a, b, x', rfl, hx'⟩ := two_cons x m hx
    obtain ⟨c, d, y', rfl, hy'⟩ := two_cons y m hy
    obtain ⟨e, f, z', rfl, hz'⟩ := two_cons z m hz
    simp only [xorL, sp]
    rw [sp_xor_right m x' y' z' hx' hy' hz']
    cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> simp
theorem sp_symm : ∀ m (x y : List Bool), x.length = 2 * m → y.length = 2 * m → sp x y = sp y x
  | 0, x, y, hx, hy => by rw [nil_of x hx, nil_of y hy]
  | m + 1, x, y, hx, hy => by
    obtain ⟨a, b, x', rfl, hx'⟩ := two_cons x m hx
    obtain ⟨c, d, y', rfl, hy'⟩ := two_cons y m hy
    simp only [sp]; rw [sp_symm m x' y' hx' hy']
    cases a <;> cases b <;> cases c <;> cases d <;> rfl
theorem sp_self : ∀ m (x : List Bool), x.length = 2 * m → sp x x = false
  | 0, x, hx => by rw [nil_of x hx]; rfl
  | m + 1, x, hx => by
    obtain ⟨a, b, x', rfl, hx'⟩ := two_cons x m hx
    simp only [sp]; rw [sp_self m x' hx']
    cases a <;> cases b <;> rfl
theorem sp_zeros : ∀ m (x : List Bool), x.length = 2 * m → sp x (zeros (2 * m)) = false
  | 0, x, hx => by rw [nil_of x hx]; rfl
  | m + 1, x, hx => by
    obtain ⟨a, b, x', rfl, hx'⟩ := two_cons x m hx
    show sp (a :: b :: x') (false :: false :: zeros (2 * m)) = false
    simp only [sp]; rw [sp_zeros m x' hx']; cases a <;> cases b <;> rfl
/-- Nondegenerate: only the zero vector is silent with every vector. -/
theorem sp_nondeg : ∀ m (r : List Bool), r.length = 2 * m →
    (∀ z, z.length = 2 * m → sp r z = false) → r = zeros (2 * m)
  | 0, r, hr, _ => by rw [nil_of r hr]; rfl
  | m + 1, r, hr, h => by
    obtain ⟨a, b, r', rfl, hr'⟩ := two_cons r m hr
    have zl : (zeros (2 * m)).length = 2 * m := by simp [zeros]
    have ha := h (false :: true :: zeros (2 * m)) (by simp [zl]; omega)
    have hb := h (true :: false :: zeros (2 * m)) (by simp [zl]; omega)
    simp only [sp, sp_zeros m r' hr'] at ha hb
    have a0 : a = false := by revert ha; cases a <;> cases b <;> simp
    have b0 : b = false := by revert hb; cases a <;> cases b <;> simp
    subst a0; subst b0
    have rest := sp_nondeg m r' hr' fun z hz => by
      have := h (false :: false :: z) (by simp [hz]; omega); simpa [sp] using this
    rw [rest]; rfl
/-- Vectors of length n, with componentwise XOR. -/
abbrev Vec (n : Nat) := {l : List Bool // l.length = n}
/-- The comparison space on 2m cells. -/
def space (m : Nat) : Comparison (Vec (2 * m)) where
  add x y := ⟨xorL x.1 y.1, by rw [xorL_length _ _ (by rw [x.2, y.2]), x.2]⟩
  zero := ⟨zeros (2 * m), by simp [zeros]⟩
  add_comm x y := Subtype.ext (xorL_comm x.1 y.1)
  add_assoc x y z := Subtype.ext (xorL_assoc x.1 y.1 z.1 (by rw [x.2, y.2]) (by rw [y.2, z.2]))
  add_zero x := Subtype.ext (xorL_zeros' x.1 _ x.2)
  add_self x := Subtype.ext (by show xorL x.1 x.1 = zeros (2 * m); rw [xorL_self, x.2])
  B x y := sp x.1 y.1
  B_add_left x y z := by
    show sp (xorL x.1 y.1) z.1 = xor (sp x.1 z.1) (sp y.1 z.1)
    have lxy : (xorL x.1 y.1).length = 2 * m := by rw [xorL_length _ _ (by rw [x.2, y.2]), x.2]
    rw [sp_symm m _ _ lxy z.2, sp_xor_right m z.1 x.1 y.1 z.2 x.2 y.2, sp_symm m z.1 x.1 z.2 x.2,
      sp_symm m z.1 y.1 z.2 y.2]
  B_symm x y := sp_symm m x.1 y.1 x.2 y.2
  B_self x := sp_self m x.1 x.2
theorem space_nondeg (m : Nat) : ∀ v : Vec (2 * m), v ≠ (space m).zero → ∃ y, (space m).B y v = true := by
  intro v hv
  apply Classical.byContradiction; intro hno
  apply hv; apply Subtype.ext
  show v.1 = zeros (2 * m)
  apply sp_nondeg m v.1 v.2; intro z hz
  cases e : sp v.1 z
  · rfl
  · exfalso; apply hno; refine ⟨⟨z, hz⟩, ?_⟩
    show sp z v.1 = true; rw [sp_symm m z v.1 hz v.2]; exact e
end OneBit
