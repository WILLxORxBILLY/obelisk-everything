
/-! ## 47. Production forcing, part 2: turn sequences, pair transitivity, and the coefficient form of any
    turn-respecting operation. -/
namespace Comparison
variable {V : Type} (C : Comparison V)
/-- Apply a list of turns, the last one first. -/
def turns : List V → V → V
  | [], v => v
  | a :: l, v => C.T a (turns l v)
theorem turns_append (l1 l2 : List V) (v : V) : C.turns (l1 ++ l2) v = C.turns l1 (C.turns l2 v) := by
  induction l1 with
  | nil => rfl
  | cons a l ih => show C.T a (C.turns (l ++ l2) v) = C.T a (C.turns l (C.turns l2 v)); rw [ih]
theorem turns_add (l : List V) (u v : V) : C.turns l (C.add u v) = C.add (C.turns l u) (C.turns l v) := by
  induction l with
  | nil => rfl
  | cons a l ih => show C.T a _ = C.add (C.T a _) (C.T a _); rw [ih, C.T_linear]
theorem turns_sm (l : List V) (b : Bool) (v : V) : C.turns l (C.sm b v) = C.sm b (C.turns l v) := by
  induction l with
  | nil => rfl
  | cons a l ih => show C.T a _ = C.sm b (C.T a _); rw [ih, C.T_sm]
theorem turns_B (l : List V) (u v : V) : C.B (C.turns l u) (C.turns l v) = C.B u v := by
  induction l with
  | nil => rfl
  | cons a l ih => show C.B (C.T a _) (C.T a _) = _; rw [C.T_preserves_B, ih]
theorem turns_inj (l : List V) (u v : V) (h : C.turns l u = C.turns l v) : u = v := by
  induction l with
  | nil => exact h
  | cons a l ih =>
    apply ih
    have := congrArg (C.T a) h
    simp only [turns] at this
    rwa [C.T_invol, C.T_invol] at this
theorem turns_zero (l : List V) : C.turns l C.zero = C.zero := by
  induction l with
  | nil => rfl
  | cons a l ih => show C.T a _ = _; rw [ih, C.T_zero]
/-- An operation that respects every turn respects every turn sequence. -/
theorem turns_equiv (F : V → V → V) (hF : ∀ a x y, F (C.T a x) (C.T a y) = C.T a (F x y)) (l : List V) (x y : V) :
    F (C.turns l x) (C.turns l y) = C.turns l (F x y) := by
  induction l with
  | nil => rfl
  | cons a l ih => show F (C.T a _) (C.T a _) = C.T a _; rw [hF, ih]
/-- x and y are nonzero and distinct. -/
def Ind2 (x y : V) : Prop := x ≠ C.zero ∧ y ≠ C.zero ∧ x ≠ y
theorem vec_trans_l (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) (x x' : V) (hx : x ≠ C.zero)
    (hx' : x' ≠ C.zero) : ∃ l, C.turns l x = x' := by
  obtain ⟨a, b, h⟩ := C.vec_trans nondeg x x' hx hx'
  exact ⟨[a, b], h⟩
/-- Turns that fix x' carry y1 to y' whenever both pairs are independent with the same comparison. -/
theorem fix_move (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) (x' y1 y' : V) (h1 : C.Ind2 x' y1)
    (h2 : C.Ind2 x' y') (hb : C.B x' y1 = C.B x' y') : ∃ l, C.turns l x' = x' ∧ C.turns l y1 = y' := by
  by_cases e : y1 = y'
  · exact ⟨[], rfl, e⟩
  cases hyy : C.B y1 y'
  · -- two steps through a vector z
    obtain ⟨z0, hz1, hz2⟩ := C.prescribe nondeg x' y1 h1.1 h1.2.1 h1.2.2 (C.B x' y1) true
    have getz : ∃ z, C.B z x' = C.B x' y1 ∧ C.B z y1 = true ∧ C.B z y' = true := by
      cases hz3 : C.B z0 y'
      · by_cases hs : ∃ c1 c2 : Bool, C.add (C.sm c1 x') (C.sm c2 y1) = y'
        · exfalso
          obtain ⟨c1, c2, hc⟩ := hs
          cases c1 <;> cases c2
          · exact h2.2.1 (by rw [← hc, sm_false, sm_false, C.add_self])
          · exact e (by rw [← hc, sm_false, sm_true, C.zero_add'])
          · exact h2.2.2 (by rw [← hc, sm_false, sm_true, C.add_zero])
          · rw [← hc, sm_true, sm_true] at hz3 hyy
            rw [C.B_add_right, C.B_self, C.B_symm y1 x'] at hyy
            rw [C.B_add_right, hz1, hz2] at hz3
            revert hyy hz3; cases C.B x' y1 <;> simp
        · obtain ⟨w, hw1, hw2, hw3⟩ := C.prescribe3 nondeg x' y1 y' h1.1 h1.2.1 h1.2.2
            (fun c1 c2 hc => hs ⟨c1, c2, hc⟩)
          refine ⟨C.add z0 w, ?_, ?_, ?_⟩
          · rw [C.B_add_left, hz1, hw1]; cases C.B x' y1 <;> rfl
          · rw [C.B_add_left, hz2, hw2]; rfl
          · rw [C.B_add_left, hz3, hw3]; rfl
      · exact ⟨z0, hz1, hz2, hz3⟩
    obtain ⟨z, hzx, hzy1, hzy'⟩ := getz
    refine ⟨[C.add z y', C.add y1 z], ?_, ?_⟩
    · show C.T (C.add z y') (C.T (C.add y1 z) x') = x'
      rw [C.turn_keeps (C.add y1 z) x' (by rw [C.B_add_left, C.B_symm y1, hzx]; cases C.B x' y1 <;> rfl),
        C.turn_keeps (C.add z y') x' (by rw [C.B_add_left, hzx, C.B_symm y', ← hb]; cases C.B x' y1 <;> rfl)]
    · show C.T (C.add z y') (C.T (C.add y1 z) y1) = y'
      rw [C.turn_moves y1 z (by rw [C.B_symm]; exact hzy1), C.turn_moves z y' hzy']
  · refine ⟨[C.add y1 y'], ?_, ?_⟩
    · show C.T (C.add y1 y') x' = x'
      exact C.turn_keeps _ x' (by rw [C.B_add_left, C.B_symm y1, C.B_symm y', hb]; cases C.B x' y' <;> rfl)
    · exact C.turn_moves y1 y' hyy
/-- Turn sequences act transitively on independent ordered pairs with the same comparison. -/
theorem pair_trans (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) (x y x' y' : V) (h1 : C.Ind2 x y)
    (h2 : C.Ind2 x' y') (hb : C.B x y = C.B x' y') : ∃ l, C.turns l x = x' ∧ C.turns l y = y' := by
  obtain ⟨l0, hl0⟩ := C.vec_trans_l nondeg x x' h1.1 h2.1
  have i1 : C.Ind2 x' (C.turns l0 y) := by
    refine ⟨h2.1, fun e => h1.2.1 ?_, fun e => h1.2.2 ?_⟩
    · exact C.turns_inj l0 _ _ (by rw [e, C.turns_zero])
    · exact C.turns_inj l0 _ _ (by rw [hl0, e])
  obtain ⟨l1, hf, hm⟩ := C.fix_move nondeg x' (C.turns l0 y) y' i1 h2 (by rw [← hl0, C.turns_B, hl0]; exact hb)
  exact ⟨l1 ++ l0, by rw [C.turns_append, hl0, hf], by rw [C.turns_append, hm]⟩
theorem fixed_perp (a v : V) (h : C.T a v = v) : C.B a v = false := by
  by_cases ha : a = C.zero
  · rw [ha]; exact C.B_zero_left v
  · exact C.turn_fixes a v ha h
section Forms
variable (F : V → V → V) (hF : ∀ a x y, F (C.T a x) (C.T a y) = C.T a (F x y))
  (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true)
include hF nondeg
theorem form00 : F C.zero C.zero = C.zero :=
  C.zero_of_perp nondeg _ fun a => C.fixed_perp a _ (by have := hF a C.zero C.zero; rw [C.T_zero] at this; exact this.symm)
theorem form_x0 (x : V) (hx : x ≠ C.zero) : F x C.zero = C.zero ∨ F x C.zero = x :=
  C.perp_perp nondeg x _ hx fun y hy => by
    rw [C.B_symm]; apply C.fixed_perp
    have := hF y x C.zero
    rw [C.turn_keeps y x (by rw [C.B_symm]; exact hy), C.T_zero] at this; exact this.symm
theorem form_0y (y : V) (hy : y ≠ C.zero) : F C.zero y = C.zero ∨ F C.zero y = y :=
  C.perp_perp nondeg y _ hy fun z hz => by
    rw [C.B_symm]; apply C.fixed_perp
    have := hF z C.zero y
    rw [C.turn_keeps z y (by rw [C.B_symm]; exact hz), C.T_zero] at this; exact this.symm
theorem form_xx (x : V) (hx : x ≠ C.zero) : F x x = C.zero ∨ F x x = x :=
  C.perp_perp nondeg x _ hx fun y hy => by
    rw [C.B_symm]; apply C.fixed_perp
    have := hF y x x
    rw [C.turn_keeps y x (by rw [C.B_symm]; exact hy)] at this; exact this.symm
theorem form_pair (x y : V) (h : C.Ind2 x y) : ∃ c1 c2 : Bool, F x y = C.add (C.sm c1 x) (C.sm c2 y) :=
  C.span2 nondeg x y _ h.1 h.2.1 h.2.2 fun a ha1 ha2 => C.fixed_perp a _ (by
    have := hF a x y; rw [C.turn_keeps a x ha1, C.turn_keeps a y ha2] at this; exact this.symm)
/-- The coefficients are the same on every independent pair with the same comparison. -/
theorem pair_invariant (x y x' y' : V) (h1 : C.Ind2 x y) (h2 : C.Ind2 x' y') (hb : C.B x y = C.B x' y')
    (c1 c2 : Bool) (hc : F x y = C.add (C.sm c1 x) (C.sm c2 y)) : F x' y' = C.add (C.sm c1 x') (C.sm c2 y') := by
  obtain ⟨l, hl1, hl2⟩ := C.pair_trans nondeg x y x' y' h1 h2 hb
  rw [← hl1, ← hl2, C.turns_equiv F hF, hc, C.turns_add, C.turns_sm, C.turns_sm]
theorem x0_invariant (x x' : V) (hx : x ≠ C.zero) (hx' : x' ≠ C.zero) (c : Bool) (hc : F x C.zero = C.sm c x) :
    F x' C.zero = C.sm c x' := by
  obtain ⟨l, hl⟩ := C.vec_trans_l nondeg x x' hx hx'
  rw [← hl, ← C.turns_zero l, C.turns_equiv F hF, hc, C.turns_sm]
theorem y0_invariant (x x' : V) (hx : x ≠ C.zero) (hx' : x' ≠ C.zero) (c : Bool) (hc : F C.zero x = C.sm c x) :
    F C.zero x' = C.sm c x' := by
  obtain ⟨l, hl⟩ := C.vec_trans_l nondeg x x' hx hx'
  rw [← hl, ← C.turns_zero l, C.turns_equiv F hF, hc, C.turns_sm]
theorem xx_invariant (x x' : V) (hx : x ≠ C.zero) (hx' : x' ≠ C.zero) (c : Bool) (hc : F x x = C.sm c x) :
    F x' x' = C.sm c x' := by
  obtain ⟨l, hl⟩ := C.vec_trans_l nondeg x x' hx hx'
  rw [← hl, C.turns_equiv F hF, hc, C.turns_sm]
end Forms
end Comparison
