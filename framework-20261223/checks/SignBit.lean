/-! # One bit, then i, then which menus are classical (steps 26a, 26b, 28). Lean 4.15.0 core, no Mathlib.
From the second pass of the Pusey session, Dec 26, 2026; see `related/PUSEY.md`. -/

/-! ## 1. The sign is one global bit -/
section OneBit
variable {V : Type} (add : V → V → V) (B w : V → V → Bool)

/-- The turn by a. -/
def T (a x : V) : V := if B x a then add x a else x

/-- Any order-trace `w` that is additive, silent on itself, and looks the same after every turn,
is either nothing or exactly the comparison B. Every size, finite or not. -/
theorem sign_is_one_bit
    (Bsymm : ∀ x y, B x y = B y x) (Badd : ∀ x y z, B (add x y) z = xor (B x z) (B y z))
    (wsymm : ∀ x y, w x y = w y x) (wadd : ∀ x y z, w (add x y) z = xor (w x z) (w y z))
    (wself : ∀ x, w x x = false)
    (inv : ∀ a x y, w (T add B a x) (T add B a y) = w x y)
    (nondeg : ∀ a, (∀ y, B y a = false) → ∀ x, w x a = false) :
    (∀ x y, w x y = false) ∨ (∀ x y, w x y = B x y) := by
  have wadd' : ∀ x y z, w x (add y z) = xor (w x y) (w x z) := by
    intro x y z; rw [wsymm, wadd, wsymm y, wsymm z]
  have s1 : ∀ a x y, B y a = true → w x a = (w y a && B x a) := by
    intro a x y hy
    have h := inv a x y
    unfold T at h
    rw [if_pos hy] at h
    cases hx : B x a
    · rw [hx, if_neg (by decide), wadd'] at h
      revert h; cases w x y <;> cases w x a <;> simp
    · rw [hx, if_pos rfl, wadd, wadd', wadd', wself, wsymm a y] at h
      revert h; cases w x y <;> cases w x a <;> cases w y a <;> simp
  have common : ∀ a b p r, B p a = true → B r b = true → ∃ z, B z a = true ∧ B z b = true := by
    intro a b p r hp hr
    cases h1 : B p b
    · cases h2 : B r a
      · exact ⟨add p r, by rw [Badd, hp, h2]; rfl, by rw [Badd, h1, hr]; rfl⟩
      · exact ⟨r, h2, hr⟩
    · exact ⟨p, hp, h1⟩
  have const : ∀ a b x y, B x a = true → B y b = true → w x a = w y b := by
    intro a b x y hx hy
    obtain ⟨z, za, zb⟩ := common a b x y hx hy
    have e1 := s1 a x z za
    have e2 := s1 z a b (by rw [Bsymm]; exact zb)
    have e3 := s1 b y z zb
    rw [hx, Bool.and_true] at e1
    rw [Bsymm a z, za, Bool.and_true] at e2
    rw [hy, Bool.and_true] at e3
    rw [e1, wsymm, e2, wsymm, e3]
  by_cases hex : ∃ x a, B x a = true ∧ w x a = true
  · right
    obtain ⟨p, q, hB, hw⟩ := hex
    intro x a
    cases hx : B x a
    · by_cases hy : ∃ y, B y a = true
      · obtain ⟨y, hy⟩ := hy
        rw [s1 a x y hy, hx, Bool.and_false]
      · exact nondeg a (fun y => by cases h : B y a; rfl; exact absurd ⟨y, h⟩ hy) x
    · rw [const a q x p hx hB, hw]
  · left
    intro x a
    by_cases hy : ∃ y, B y a = true
    · obtain ⟨y, hy⟩ := hy
      rw [s1 a x y hy]
      cases h : w y a
      · rfl
      · exact absurd ⟨y, a, hy, h⟩ hex
    · exact nondeg a (fun y => by cases h : B y a; rfl; exact absurd ⟨y, h⟩ hy) x
end OneBit

/-! ## 2. From two cells on, all turns can act on signed words only if the centre holds i, i² = −1 -/
section ForcedI
variable {E : Type} (mul : E → E → E) (one : E) (inv : E → E) (C : E → Prop) (m : E)

/-- `C` is the centre (label zero). `reach`: some symmetry fixing the centre carries any charged word
onto any other, up to a central factor. `x,y`: two different silent charged words. `p,q`: two other words. -/
theorem i_is_forced
    (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c))
    (one_mul : ∀ a, mul one a = a) (mul_one : ∀ a, mul a one = a)
    (inv_mul : ∀ a, mul (inv a) a = one)
    (Cmul : ∀ a b, C a → C b → C (mul a b)) (Cinv : ∀ a, C a → C (inv a))
    (Ccomm : ∀ z g, C z → mul z g = mul g z)
    (sq : ∀ g, C (mul g g)) (mC : C m)
    (reach : ∀ g h, ¬ C g → ¬ C h → ∃ φ : E → E, (∀ a b, φ (mul a b) = mul (φ a) (φ b)) ∧
        (∀ z, C z → φ z = z) ∧ ∃ k, C k ∧ φ g = mul k h)
    (x y : E) (hx : ¬ C x) (hy : ¬ C y) (hxy : ¬ C (mul x y)) (silent : mul x y = mul y x)
    (p q : E) (hp : ¬ C p) (hq : ¬ C q) (hpq : ¬ C (mul p q)) (other : mul q p = mul m (mul p q)) :
    ∃ i, C i ∧ mul i i = m := by
  have mul_inv : ∀ a, mul a (inv a) = one := by
    intro a
    have h : mul (inv (inv a)) (mul (inv a) (mul a (inv a))) = mul a (inv a) := by
      rw [← assoc, inv_mul, one_mul]
    have h2 : mul (inv a) (mul a (inv a)) = inv a := by rw [← assoc, inv_mul, one_mul]
    rw [h2, inv_mul] at h; exact h.symm
  have cancel : ∀ a b c, mul a b = mul a c → b = c := by
    intro a b c h
    have := congrArg (mul (inv a)) h
    rwa [← assoc, ← assoc, inv_mul, one_mul, one_mul] at this
  -- (k h)² = k² h² for central k
  have sqk : ∀ k h, C k → mul (mul k h) (mul k h) = mul (mul k k) (mul h h) := by
    intro k h hk
    rw [assoc, ← assoc h, ← Ccomm k h hk, assoc k h h, ← assoc]
  -- all charged squares agree up to a central square
  have same : ∀ g h, ¬ C g → ¬ C h → ∃ k, C k ∧ mul g g = mul (mul k k) (mul h h) := by
    intro g h hg hh
    obtain ⟨φ, hom, fix, k, hk, e⟩ := reach g h hg hh
    exact ⟨k, hk, by rw [← fix _ (sq g), hom, e, sqk k h hk]⟩
  -- y² is a central square
  have ysq : ∃ k, C k ∧ mul y y = mul k k := by
    obtain ⟨k, hk, e⟩ := same (mul x y) x hxy hx
    refine ⟨k, hk, cancel (mul x x) _ _ ?_⟩
    rw [← Ccomm (mul k k) (mul x x) (Cmul k k hk hk), ← e, assoc, assoc, ← assoc y x y, ← silent, assoc x y y]
  -- hence every charged square is a central square
  have all : ∀ g, ¬ C g → ∃ k, C k ∧ mul g g = mul k k := by
    intro g hg
    obtain ⟨k, hk, e⟩ := ysq
    obtain ⟨l, hl, e'⟩ := same g y hg hy
    exact ⟨mul l k, Cmul l k hl hk, by rw [e', e, sqk l k hl]⟩
  obtain ⟨a, ha, ea⟩ := all p hp
  obtain ⟨b, hb, eb⟩ := all q hq
  obtain ⟨c, hc, ec⟩ := all (mul p q) hpq
  have hab := Cmul a b ha hb
  -- (pq)² = m p² q² = m (ab)²
  have key : mul c c = mul m (mul (mul a b) (mul a b)) := by
    rw [← ec, sqk a b ha, ← ea, ← eb, assoc p q, ← assoc q p q, other, assoc m, ← assoc p m,
      ← Ccomm m p mC, assoc m p, assoc p q q, ← assoc p p]
  refine ⟨mul c (inv (mul a b)), Cmul _ _ hc (Cinv _ hab), ?_⟩
  have hi := Cinv _ hab
  rw [sqk c _ hc, key, assoc, ← sqk (mul a b) _ hab, mul_inv, one_mul, mul_one]

/-- With only ±1 in the centre it cannot be done. -/
theorem no_real_only (one_mul : ∀ a, mul one a = a) (mm : mul m m = one) (ne : one ≠ m)
    (only : ∀ z, C z → z = one ∨ z = m) : ¬ ∃ i, C i ∧ mul i i = m := by
  rintro ⟨i, hi, e⟩
  rcases only i hi with h | h
  · rw [h, one_mul] at e; exact ne e
  · rw [h, mm] at e; exact ne e
end ForcedI

/-! ## 3. A menu of words is quantum as soon as silence fails to be transitive on it -/
section Menus
variable {E : Type} (mul : E → E → E) (neg : E → E)

theorem square_on_menu
    (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c))
    (neg_mul : ∀ a b, mul (neg a) b = neg (mul a b)) (mul_neg : ∀ a b, mul a (neg b) = neg (mul a b))
    (nn : ∀ a, neg (neg a) = a)
    (S : E → Prop) (cl : ∀ g h, S g → S h → mul g h = mul h g → S (mul g h))
    (v : E → Int) (vneg : ∀ g, S g → v (neg g) = - v g) (v0 : ∀ g, S g → v g ≠ 0)
    (vmul : ∀ g h, S g → S h → mul g h = mul h g → v (mul g h) = v g * v h)
    (A₁ A₂ B₁ B₂ : E) (sA₁ : S A₁) (sA₂ : S A₂) (sB₁ : S B₁) (sB₂ : S B₂)
    (h1 : mul A₁ B₁ = neg (mul B₁ A₁)) (h2 : mul A₂ B₂ = neg (mul B₂ A₂))
    (cAA : mul A₁ A₂ = mul A₂ A₁) (cBB : mul B₁ B₂ = mul B₂ B₁)
    (c12 : mul A₁ B₂ = mul B₂ A₁) (c21 : mul A₂ B₁ = mul B₁ A₂) : False := by
  have one : ∀ A A' B B' : E, mul A' B' = neg (mul B' A') → mul A' B = mul B A' → mul B B' = mul B' B →
      mul (mul A A') (mul B B') = neg (mul (mul A B') (mul B A')) := by
    intro A A' B B' h c cb
    have e1 : mul A' (mul B B') = neg (mul B' (mul B A')) := by
      rw [← assoc, c, assoc, h, mul_neg, ← assoc, cb, assoc]
    rw [assoc, e1, mul_neg, assoc]
  have key := one A₁ A₂ B₁ B₂ h2 c21 cBB
  have key' : mul (mul B₁ B₂) (mul A₁ A₂) = neg (mul (mul B₁ A₂) (mul A₁ B₂)) :=
    one B₁ B₂ A₁ A₂ (by rw [h2, nn]) c12.symm cAA
  have x1 : mul (mul A₁ B₂) (mul B₁ A₂) = mul (mul B₁ A₂) (mul A₁ B₂) := by
    have l : mul (mul A₁ B₂) (mul B₁ A₂) = mul (mul A₁ B₁) (mul B₂ A₂) := by
      rw [assoc, ← assoc B₂, ← cBB, assoc B₁, ← assoc]
    have r : mul (mul B₁ A₂) (mul A₁ B₂) = mul (mul B₁ A₁) (mul A₂ B₂) := by
      rw [assoc, ← assoc A₂, ← cAA, assoc A₁, ← assoc]
    rw [l, r, h1, h2, neg_mul, mul_neg]
  have x2 : mul (mul A₁ A₂) (mul B₁ B₂) = mul (mul B₁ B₂) (mul A₁ A₂) := by rw [key, key', x1]
  have sAA := cl _ _ sA₁ sA₂ cAA
  have sBB := cl _ _ sB₁ sB₂ cBB
  have s12 := cl _ _ sA₁ sB₂ c12
  have s21 := cl _ _ sB₁ sA₂ c21.symm
  have a := vmul _ _ sAA sBB x2
  have b := vmul _ _ s12 s21 x1
  rw [key, vneg _ (cl _ _ s12 s21 x1), b, vmul _ _ sA₁ sB₂ c12, vmul _ _ sB₁ sA₂ c21.symm,
    vmul _ _ sA₁ sA₂ cAA, vmul _ _ sB₁ sB₂ cBB] at a
  have e : v A₁ * v A₂ * (v B₁ * v B₂) = v A₁ * v B₂ * (v B₁ * v A₂) := by
    simp only [Int.mul_comm, Int.mul_left_comm, Int.mul_assoc]
  rw [e] at a
  have nz : v A₁ * v B₂ * (v B₁ * v A₂) ≠ 0 :=
    Int.mul_ne_zero (Int.mul_ne_zero (v0 _ sA₁) (v0 _ sB₂)) (Int.mul_ne_zero (v0 _ sB₁) (v0 _ sA₂))
  omega

/-- a is silent to b and to c, b and c are other, and a is not silent to everything (d). Then no table. -/
theorem menu_has_no_table
    (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c))
    (neg_mul : ∀ a b, mul (neg a) b = neg (mul a b)) (mul_neg : ∀ a b, mul a (neg b) = neg (mul a b))
    (nn : ∀ a, neg (neg a) = a)
    (S : E → Prop) (cl : ∀ g h, S g → S h → mul g h = mul h g → S (mul g h))
    (v : E → Int) (vneg : ∀ g, S g → v (neg g) = - v g) (v0 : ∀ g, S g → v g ≠ 0)
    (vmul : ∀ g h, S g → S h → mul g h = mul h g → v (mul g h) = v g * v h)
    (a b c d : E) (sa : S a) (sb : S b) (sc : S c) (sd : S d)
    (ab : mul a b = mul b a) (ac : mul a c = mul c a) (bc : mul b c = neg (mul c b))
    (ad : mul a d = neg (mul d a))
    (db : mul d b = mul b d ∨ mul d b = neg (mul b d)) (dc : mul d c = mul c d ∨ mul d c = neg (mul c d)) :
    False := by
  have go : ∀ e, S e → mul a e = neg (mul e a) → mul e b = mul b e → mul e c = mul c e → False := by
    intro e se ae eb ec
    exact square_on_menu mul neg assoc neg_mul mul_neg nn S cl v vneg v0 vmul a b e c sa sb se sc
      ae bc ab ec ac eb.symm
  -- e other to b, silent to c: use e·c
  have go2 : ∀ e, S e → mul a e = neg (mul e a) → mul e b = neg (mul b e) → mul e c = mul c e → False := by
    intro e se ae eb ec
    refine go (mul e c) (cl _ _ se sc ec) ?_ ?_ ?_
    · rw [← assoc, ae, neg_mul, assoc, ac, assoc]
    · rw [assoc, show mul c b = neg (mul b c) by rw [bc, nn], mul_neg, ← assoc, eb, neg_mul, nn, assoc]
    · rw [ec, assoc, ec]
  have go3 : ∀ e, S e → mul a e = neg (mul e a) → mul e b = mul b e → mul e c = neg (mul c e) → False := by
    intro e se ae eb ec
    refine go (mul e b) (cl _ _ se sb eb) ?_ ?_ ?_
    · rw [← assoc, ae, neg_mul, assoc, ab, assoc]
    · rw [eb, assoc, eb]
    · rw [assoc, bc, mul_neg, ← assoc, ec, neg_mul, nn, assoc]
  rcases db with hb | hb <;> rcases dc with hc | hc
  · exact go d sd ad hb hc
  · exact go3 d sd ad hb hc
  · exact go2 d sd ad hb hc
  · -- d other to a, b, c: use d·(a·b), other to a and b, silent to c
    have sab := cl _ _ sa sb ab
    have dab : mul d (mul a b) = mul (mul a b) d := by
      rw [← assoc, show mul d a = neg (mul a d) by rw [ad, nn], neg_mul, assoc, hb, mul_neg, nn, assoc]
    have wa : mul (mul a b) a = mul a (mul a b) := by rw [assoc, ab]
    have wb : mul (mul a b) b = mul b (mul a b) := by rw [← assoc b a b, ← ab]
    have wc : mul (mul a b) c = neg (mul c (mul a b)) := by
      rw [assoc, bc, mul_neg, ← assoc a c b, ac, assoc c a b]
    refine go2 (mul d (mul a b)) (cl _ _ sd sab dab) ?_ ?_ ?_
    · rw [← assoc a d, ad, neg_mul, assoc d a, assoc d (mul a b) a, wa]
    · rw [assoc d (mul a b) b, wb, ← assoc d b, hb, neg_mul, assoc b d]
    · rw [assoc d (mul a b) c, wc, mul_neg, ← assoc d c, hc, neg_mul, nn, assoc c d]
end Menus

#print axioms sign_is_one_bit
#print axioms i_is_forced
#print axioms no_real_only
#print axioms square_on_menu
#print axioms menu_has_no_table
