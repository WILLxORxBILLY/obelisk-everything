
/-! ## 54. Exactly 128 → 56 → 1. The seven-bit rules are turn-respecting and pairwise different, and a rule produces
    exactly when one pair kind has both bits set: 56 of the 128. -/
namespace Comparison
variable {V : Type} (C : Comparison V)
open Classical in
/-- The rule with bits α, β, γ (edges) and (p0, q0), (p1, q1) (silent and active independent pairs). -/
noncomputable def rule7 (al be ga p0 q0 p1 q1 : Bool) (x y : V) : V :=
  if x = C.zero then (if y = C.zero then C.zero else C.sm be y)
  else if y = C.zero then C.sm al x
  else if x = y then C.sm ga x
  else if C.B x y = true then C.add (C.sm p1 x) (C.sm q1 y) else C.add (C.sm p0 x) (C.sm q0 y)
theorem T_eq_zero_iff (a x : V) : C.T a x = C.zero ↔ x = C.zero :=
  ⟨fun h => Classical.byContradiction fun hx => C.T_ne_zero a x hx h, fun h => by rw [h, C.T_zero]⟩
theorem T_eq_iff (a x y : V) : C.T a x = C.T a y ↔ x = y :=
  ⟨fun h => by have := congrArg (C.T a) h; rwa [C.T_invol, C.T_invol] at this, fun h => by rw [h]⟩
/-- Every seven-bit rule respects every turn. -/
theorem rule7_turns (al be ga p0 q0 p1 q1 : Bool) (a x y : V) :
    C.rule7 al be ga p0 q0 p1 q1 (C.T a x) (C.T a y) = C.T a (C.rule7 al be ga p0 q0 p1 q1 x y) := by
  unfold rule7
  by_cases hx : x = C.zero
  · rw [if_pos ((C.T_eq_zero_iff a x).mpr hx), if_pos hx]
    by_cases hy : y = C.zero
    · rw [if_pos ((C.T_eq_zero_iff a y).mpr hy), if_pos hy, C.T_zero]
    · rw [if_neg (fun h => hy ((C.T_eq_zero_iff a y).mp h)), if_neg hy, C.T_sm]
  rw [if_neg (fun h => hx ((C.T_eq_zero_iff a x).mp h)), if_neg hx]
  by_cases hy : y = C.zero
  · rw [if_pos ((C.T_eq_zero_iff a y).mpr hy), if_pos hy, C.T_sm]
  rw [if_neg (fun h => hy ((C.T_eq_zero_iff a y).mp h)), if_neg hy]
  by_cases hxy : x = y
  · rw [if_pos ((C.T_eq_iff a x y).mpr hxy), if_pos hxy, C.T_sm]
  rw [if_neg (fun h => hxy ((C.T_eq_iff a x y).mp h)), if_neg hxy, C.T_preserves_B]
  cases C.B x y
  · simp only [Bool.false_eq_true, if_false]; rw [C.T_linear, C.T_sm, C.T_sm]
  · simp only [if_true]; rw [C.T_linear, C.T_sm, C.T_sm]
theorem sm_inj (b b' : Bool) (v : V) (hv : v ≠ C.zero) (h : C.sm b v = C.sm b' v) : b = b' := by
  cases b <;> cases b'
  · rfl
  · exact absurd h.symm hv
  · exact absurd h hv
  · rfl
theorem lin2_zero (u v : V) (i : C.Ind2 u v) (c1 c2 : Bool) (h : C.add (C.sm c1 u) (C.sm c2 v) = C.zero) :
    c1 = false ∧ c2 = false := by
  cases c1 <;> cases c2
  · exact ⟨rfl, rfl⟩
  · exfalso; apply i.2.1; rw [← h]; show v = C.add C.zero v; rw [C.zero_add']
  · exfalso; apply i.1; rw [← h]; show u = C.add u C.zero; rw [C.add_zero]
  · exfalso; exact i.2.2 (C.eq_of_add_zero u v h)
theorem coeff_unique (u v : V) (i : C.Ind2 u v) (p q p' q' : Bool)
    (h : C.add (C.sm p u) (C.sm q v) = C.add (C.sm p' u) (C.sm q' v)) : p = p' ∧ q = q' := by
  have : Std.Associative C.add := ⟨C.add_assoc⟩
  have : Std.Commutative C.add := ⟨C.add_comm⟩
  have z : C.add (C.sm (xor p p') u) (C.sm (xor q q') v) = C.zero := by
    rw [C.sm_xor, C.sm_xor]
    have e : C.add (C.add (C.sm p u) (C.sm p' u)) (C.add (C.sm q v) (C.sm q' v)) =
        C.add (C.add (C.sm p u) (C.sm q v)) (C.add (C.sm p' u) (C.sm q' v)) := by ac_rfl
    rw [e, h, C.add_self]
  obtain ⟨h1, h2⟩ := C.lin2_zero u v i _ _ z
  constructor
  · revert h1; cases p <;> cases p' <;> simp
  · revert h2; cases q <;> cases q' <;> simp
/-- The 128 rules are pairwise different once the space has a silent and an active independent pair. -/
theorem rule7_inj (u v u' v' : V) (i0 : C.Ind2 u v) (b0 : C.B u v = false) (i1 : C.Ind2 u' v') (b1 : C.B u' v' = true)
    (al be ga p0 q0 p1 q1 al' be' ga' p0' q0' p1' q1' : Bool)
    (h : ∀ x y, C.rule7 al be ga p0 q0 p1 q1 x y = C.rule7 al' be' ga' p0' q0' p1' q1' x y) :
    al = al' ∧ be = be' ∧ ga = ga' ∧ p0 = p0' ∧ q0 = q0' ∧ p1 = p1' ∧ q1 = q1' := by
  have hu := i0.1
  have ea := h u C.zero; have eb := h C.zero u; have eg := h u u; have e0 := h u v; have e1 := h u' v'
  simp only [rule7, if_pos rfl, if_neg hu, if_true, if_neg i0.2.1, if_neg i0.2.2, b0, if_neg i1.1,
    if_neg i1.2.1, if_neg i1.2.2, b1, Bool.false_eq_true, if_false] at ea eb eg e0 e1
  obtain ⟨r1, r2⟩ := C.coeff_unique u v i0 _ _ _ _ e0
  obtain ⟨r3, r4⟩ := C.coeff_unique u' v' i1 _ _ _ _ e1
  exact ⟨C.sm_inj _ _ u hu ea, C.sm_inj _ _ u hu eb, C.sm_inj _ _ u hu eg, r1, r2, r3, r4⟩
/-- A rule produces exactly when a pair kind that occurs has both bits set. -/
theorem rule7_productive (al be ga p0 q0 p1 q1 : Bool) :
    (∃ a b, C.rule7 al be ga p0 q0 p1 q1 a b ≠ C.zero ∧ C.rule7 al be ga p0 q0 p1 q1 a b ≠ a ∧
      C.rule7 al be ga p0 q0 p1 q1 a b ≠ b) ↔
    ((p0 && q0) = true ∧ ∃ u v, C.Ind2 u v ∧ C.B u v = false) ∨ ((p1 && q1) = true ∧ ∃ u v, C.Ind2 u v ∧ C.B u v = true) := by
  have sumok : ∀ u v, C.Ind2 u v → C.add u v ≠ C.zero ∧ C.add u v ≠ u ∧ C.add u v ≠ v := fun u v i =>
    (C.sum_survives_but_fails u v i).2.1
  constructor
  · intro ⟨a, b, h1, h2, h3⟩
    unfold rule7 at h1 h2 h3
    by_cases ha : a = C.zero
    · rw [if_pos ha] at h1 h3; exfalso
      by_cases hb : b = C.zero
      · rw [if_pos hb] at h1; exact h1 rfl
      · rw [if_neg hb] at h1 h3; cases be
        · exact h1 rfl
        · exact h3 rfl
    rw [if_neg ha] at h1 h2 h3
    by_cases hb : b = C.zero
    · rw [if_pos hb] at h1 h2; exfalso; cases al
      · exact h1 rfl
      · exact h2 rfl
    rw [if_neg hb] at h1 h2 h3
    by_cases hab : a = b
    · rw [if_pos hab] at h1 h2; exfalso; cases ga
      · exact h1 rfl
      · exact h2 rfl
    rw [if_neg hab] at h1 h2 h3
    have i : C.Ind2 a b := ⟨ha, hb, hab⟩
    have both : ∀ p q : Bool, C.add (C.sm p a) (C.sm q b) ≠ C.zero → C.add (C.sm p a) (C.sm q b) ≠ a →
        C.add (C.sm p a) (C.sm q b) ≠ b → (p && q) = true := fun p q k1 k2 k3 => by
      cases p <;> cases q
      · exact absurd (by show C.add C.zero C.zero = C.zero; rw [C.add_zero]) k1
      · exact absurd (by show C.add C.zero b = b; rw [C.zero_add']) k3
      · exact absurd (by show C.add a C.zero = a; rw [C.add_zero]) k2
      · rfl
    cases e : C.B a b
    · rw [e] at h1 h2 h3; simp only [Bool.false_eq_true, if_false] at h1 h2 h3
      exact Or.inl ⟨both p0 q0 h1 h2 h3, a, b, i, e⟩
    · rw [e] at h1 h2 h3; simp only [if_true] at h1 h2 h3
      exact Or.inr ⟨both p1 q1 h1 h2 h3, a, b, i, e⟩
  · intro h
    rcases h with ⟨hpq, u, v, i, e⟩ | ⟨hpq, u, v, i, e⟩
    all_goals
      have hp : _ := Bool.and_eq_true _ _ ▸ hpq
      refine ⟨u, v, ?_⟩
      have val : C.rule7 al be ga p0 q0 p1 q1 u v = C.add u v := by
        unfold rule7
        rw [if_neg i.1, if_neg i.2.1, if_neg i.2.2, e]
        first
        | (simp only [Bool.false_eq_true, if_false]; rw [hp.1, hp.2]; rfl)
        | (simp only [if_true]; rw [hp.1, hp.2]; rfl)
      rw [val]; exact sumok u v i
/-- And every turn-respecting operation is one of them, at every point. -/
theorem rule7_complete (F : V → V → V) (hF : ∀ a x y, F (C.T a x) (C.T a y) = C.T a (F x y))
    (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) :
    ∃ al be ga p0 q0 p1 q1 : Bool, ∀ x y, F x y = C.rule7 al be ga p0 q0 p1 q1 x y := by
  obtain ⟨h00, ⟨al, hal⟩, ⟨be, hbe⟩, ⟨ga, hga⟩, ⟨p0, q0, h0⟩, ⟨p1, q1, h1⟩⟩ := C.seven_bits F hF nondeg
  refine ⟨al, be, ga, p0, q0, p1, q1, fun x y => ?_⟩
  unfold rule7
  by_cases hx : x = C.zero
  · rw [if_pos hx]
    by_cases hy : y = C.zero
    · rw [if_pos hy, hx, hy, h00]
    · rw [if_neg hy, hx, hbe y hy]
  · rw [if_neg hx]
    by_cases hy : y = C.zero
    · rw [if_pos hy, hy, hal x hx]
    · rw [if_neg hy]
      by_cases hxy : x = y
      · rw [if_pos hxy, ← hxy, hga x hx]
      · rw [if_neg hxy]
        cases e : C.B x y
        · simp only [Bool.false_eq_true, if_false]; exact h0 x y ⟨hx, hy, hxy⟩ e
        · simp only [if_true]; exact h1 x y ⟨hx, hy, hxy⟩ e
end Comparison
namespace Count7
def bits7 : List (Bool × Bool × Bool × Bool × Bool × Bool × Bool) :=
  [false, true].flatMap fun a => [false, true].flatMap fun b => [false, true].flatMap fun c =>
  [false, true].flatMap fun d => [false, true].flatMap fun e => [false, true].flatMap fun f =>
  [false, true].map fun g => (a, b, c, d, e, f, g)
set_option maxRecDepth 20000 in
/-- 128 patterns, of which 56 have a pair kind with both bits set. -/
theorem count : bits7.length = 128 ∧
    (bits7.filter fun P => (P.2.2.2.1 && P.2.2.2.2.1) || (P.2.2.2.2.2.1 && P.2.2.2.2.2.2)).length = 56 := by decide
end Count7
