
/-! ## 48. Production forcing, part 3: coordinates on an independent triple, and the theorems. -/
namespace ProdCo
abbrev Co := Bool × Bool × Bool
def cz : Co := (false, false, false)
def cx (c d : Co) : Co := (xor c.1 d.1, xor c.2.1 d.2.1, xor c.2.2 d.2.2)
def cs (b : Bool) (c : Co) : Co := (b && c.1, b && c.2.1, b && c.2.2)
/-- The comparison of two coordinate vectors, from the three comparisons B(x,y), B(y,z), B(z,x). -/
def gr (gxy gyz gzx : Bool) (c d : Co) : Bool :=
  xor (xor (xor (c.1 && (d.2.1 && gxy)) (c.2.1 && (d.1 && gxy)))
    (xor (c.2.1 && (d.2.2 && gyz)) (c.2.2 && (d.2.1 && gyz))))
    (xor (c.2.2 && (d.1 && gzx)) (c.1 && (d.2.2 && gzx)))
/-- A seven-bit rule with the three edge bits already zero, read in coordinates. -/
def sF (p0 q0 p1 q1 gxy gyz gzx : Bool) (c d : Co) : Co :=
  if c = cz ∨ d = cz ∨ c = d then cz
  else if gr gxy gyz gzx c d = true then cx (cs p1 c) (cs q1 d) else cx (cs p0 c) (cs q0 d)
def sJ (p0 q0 p1 q1 gxy gyz gzx : Bool) (a b c : Co) : Co :=
  let f := sF p0 q0 p1 q1 gxy gyz gzx
  cx (cx (f (f a b) c) (f (f b c) a)) (f (f c a) b)
def ex : Co := (true, false, false)
def ey : Co := (false, true, false)
def ez : Co := (false, false, true)
def exy : Co := (true, true, false)
theorem cx_eq (c d : Co) (h : cx c d = cz) : c = d := by
  obtain ⟨c1, c2, c3⟩ := c; obtain ⟨d1, d2, d3⟩ := d
  revert h; revert c1 c2 c3 d1 d2 d3; decide
/-- The finite core: on x, y silent and z active with x only, the two triples leave silence and produce. -/
theorem two_triples : ∀ p0 q0 p1 q1 : Bool, sJ p0 q0 p1 q1 false false true ex ey ez = cz →
    sJ p0 q0 p1 q1 false false true ex exy ez = cz → p0 = false ∧ q0 = false ∧ p1 = q1 := by decide
end ProdCo
namespace Comparison
open ProdCo
variable {V : Type} (C : Comparison V)
def L (x y z : V) (c : Co) : V := C.add (C.add (C.sm c.1 x) (C.sm c.2.1 y)) (C.sm c.2.2 z)
theorem sm_xor (a b : Bool) (v : V) : C.sm (xor a b) v = C.add (C.sm a v) (C.sm b v) := by
  cases a <;> cases b
  · show C.zero = C.add C.zero C.zero; rw [C.add_zero]
  · show v = C.add C.zero v; rw [C.zero_add']
  · show v = C.add v C.zero; rw [C.add_zero]
  · show C.zero = C.add v v; rw [C.add_self]
theorem L_cx (x y z : V) (c d : Co) : C.L x y z (cx c d) = C.add (C.L x y z c) (C.L x y z d) := by
  have : Std.Associative C.add := ⟨C.add_assoc⟩
  have : Std.Commutative C.add := ⟨C.add_comm⟩
  simp only [L, cx, C.sm_xor]
  ac_rfl
theorem L_cs (x y z : V) (b : Bool) (c : Co) : C.L x y z (cs b c) = C.sm b (C.L x y z c) := by
  cases b
  · show C.add (C.add C.zero C.zero) C.zero = C.zero; rw [C.add_zero, C.add_zero]
  · rfl
theorem L_cz (x y z : V) : C.L x y z cz = C.zero := by
  show C.add (C.add C.zero C.zero) C.zero = C.zero; rw [C.add_zero, C.add_zero]
theorem B_L (x y z : V) (c d : Co) : C.B (C.L x y z c) (C.L x y z d) = gr (C.B x y) (C.B y z) (C.B z x) c d := by
  obtain ⟨c1, c2, c3⟩ := c; obtain ⟨d1, d2, d3⟩ := d
  simp only [L, gr, C.B_add_left, C.B_add_right, C.B_sm_left, C.B_sm_right, C.B_self]
  rw [C.B_symm y x, C.B_symm z y, C.B_symm x z]
  generalize C.B x y = g1; generalize C.B y z = g2; generalize C.B z x = g3
  revert c1 c2 c3 d1 d2 d3 g1 g2 g3; decide
theorem L_inj (x y z : V) (indep : ∀ c, C.L x y z c = C.zero → c = cz) (c d : Co)
    (h : C.L x y z c = C.L x y z d) : c = d :=
  cx_eq c d (indep _ (by rw [C.L_cx, h, C.add_self]))
/-- In coordinates on an independent triple, a rule with zero edges is the coordinate rule. -/
theorem transfer (F : V → V → V) (x y z : V) (p0 q0 p1 q1 : Bool)
    (indep : ∀ c, C.L x y z c = C.zero → c = cz)
    (h0 : ∀ a, F a C.zero = C.zero) (h0' : ∀ a, F C.zero a = C.zero) (hd : ∀ a, F a a = C.zero)
    (r0 : ∀ a b, C.Ind2 a b → C.B a b = false → F a b = C.add (C.sm p0 a) (C.sm q0 b))
    (r1 : ∀ a b, C.Ind2 a b → C.B a b = true → F a b = C.add (C.sm p1 a) (C.sm q1 b)) (c d : Co) :
    F (C.L x y z c) (C.L x y z d) = C.L x y z (sF p0 q0 p1 q1 (C.B x y) (C.B y z) (C.B z x) c d) := by
  unfold sF
  by_cases h : c = cz ∨ d = cz ∨ c = d
  · rw [if_pos h, C.L_cz]
    rcases h with h | h | h
    · rw [h, C.L_cz, h0']
    · rw [h, C.L_cz, h0]
    · rw [h, hd]
  · rw [if_neg h]
    have hc : c ≠ cz := fun e => h (Or.inl e)
    have hd' : d ≠ cz := fun e => h (Or.inr (Or.inl e))
    have hcd : c ≠ d := fun e => h (Or.inr (Or.inr e))
    have i : C.Ind2 (C.L x y z c) (C.L x y z d) :=
      ⟨fun e => hc (indep c e), fun e => hd' (indep d e), fun e => hcd (C.L_inj x y z indep c d e)⟩
    rw [← C.B_L]
    cases hb : C.B (C.L x y z c) (C.L x y z d)
    · simp only [Bool.false_eq_true, if_false]
      rw [r0 _ _ i hb, C.L_cx, C.L_cs, C.L_cs]
    · simp only [if_true]
      rw [r1 _ _ i hb, C.L_cx, C.L_cs, C.L_cs]
theorem L_ex (x y z : V) : C.L x y z ex = x := by
  show C.add (C.add x C.zero) C.zero = x; rw [C.add_zero, C.add_zero]
section Forcing
variable (F : V → V → V) (hF : ∀ a x y, F (C.T a x) (C.T a y) = C.T a (F x y))
  (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true)
  (hJ : ∀ x y z, C.add (C.add (F (F x y) z) (F (F y z) x)) (F (F z x) y) = C.zero)
include hF nondeg hJ
/-- Cyclic cancellation kills the three edge bits: F(a, 0) = F(0, a) = F(a, a) = 0. -/
theorem edges (a : V) : F a C.zero = C.zero ∧ F C.zero a = C.zero ∧ F a a = C.zero := by
  have h00 := C.form00 F hF nondeg
  by_cases ha : a = C.zero
  · subst ha; exact ⟨h00, h00, h00⟩
  have side : F a C.zero = C.zero ∧ F C.zero a = C.zero := by
    have j := hJ C.zero C.zero a
    rcases C.form_x0 F hF nondeg a ha with h1 | h1 <;> rcases C.form_0y F hF nondeg a ha with h2 | h2
    · exact ⟨h1, h2⟩
    · simp only [h00, h1, h2, C.add_zero, C.zero_add', C.add_self] at j; exact absurd j ha
    · simp only [h00, h1, h2, C.add_zero, C.zero_add', C.add_self] at j; exact absurd j ha
    · simp only [h00, h1, h2, C.add_zero, C.zero_add', C.add_self] at j; exact absurd j ha
  refine ⟨side.1, side.2, ?_⟩
  rcases C.form_xx F hF nondeg a ha with h | h
  · exact h
  · have j := hJ a a a
    simp only [h, C.add_self, C.zero_add'] at j; exact absurd j ha
/-- The Jacobi Dichotomy: in a nondegenerate comparison space with a silent independent pair, an operation that
    respects every turn and cancels cyclically is silence or produce. -/
theorem jacobi_dichotomy (hsil : ∃ x y, C.Ind2 x y ∧ C.B x y = false) :
    (∀ a b, F a b = C.zero) ∨ (∀ a b, F a b = C.prod a b) := by
  obtain ⟨x, y, hxy, hb⟩ := hsil
  obtain ⟨z, hzx, hzy⟩ := C.prescribe nondeg x y hxy.1 hxy.2.1 hxy.2.2 true false
  have izx : C.Ind2 z x := ⟨fun e => (by rw [e, C.B_zero_left] at hzx; cases hzx), hxy.1,
    fun e => (by rw [e, C.B_self] at hzx; cases hzx)⟩
  obtain ⟨p0, q0, hc0⟩ := C.form_pair F hF nondeg x y hxy
  obtain ⟨p1, q1, hc1⟩ := C.form_pair F hF nondeg z x izx
  have r0 : ∀ a b, C.Ind2 a b → C.B a b = false → F a b = C.add (C.sm p0 a) (C.sm q0 b) := fun a b i e =>
    C.pair_invariant F hF nondeg x y a b hxy i (by rw [hb, e]) p0 q0 hc0
  have r1 : ∀ a b, C.Ind2 a b → C.B a b = true → F a b = C.add (C.sm p1 a) (C.sm q1 b) := fun a b i e =>
    C.pair_invariant F hF nondeg z x a b izx i (by rw [hzx, e]) p1 q1 hc1
  have E := C.edges F hF nondeg hJ
  have indep : ∀ c, C.L x y z c = C.zero → c = cz := by
    intro c hc
    obtain ⟨c1, c2, c3⟩ := c
    have k := C.B_L x y z (c1, c2, c3) ex
    rw [hc, C.B_zero_left, hb, C.B_symm y z, hzy, hzx] at k
    have h3 : c3 = false := by revert k; cases c1 <;> cases c2 <;> cases c3 <;> decide
    subst h3
    cases c1 <;> cases c2
    · rfl
    · exfalso; apply hxy.2.1
      have : C.L x y z (false, true, false) = y := by
        show C.add (C.add C.zero y) C.zero = y; rw [C.add_zero, C.zero_add']
      rw [← this, hc]
    · exfalso; apply hxy.1; rw [← C.L_ex x y z, show ex = (true, false, false) from rfl, hc]
    · exfalso; apply hxy.2.2
      apply C.eq_of_add_zero
      have : C.L x y z (true, true, false) = C.add x y := by
        show C.add (C.add x y) C.zero = C.add x y; rw [C.add_zero]
      rw [← this, hc]
  have tr := C.transfer F x y z p0 q0 p1 q1 indep (fun a => (E a).1) (fun a => (E a).2.1) (fun a => (E a).2.2) r0 r1
  have jac : ∀ a b c, sJ p0 q0 p1 q1 (C.B x y) (C.B y z) (C.B z x) a b c = cz := by
    intro a b c
    apply indep
    simp only [sJ, C.L_cx]
    rw [← tr (sF p0 q0 p1 q1 _ _ _ a b) c, ← tr a b, ← tr (sF p0 q0 p1 q1 _ _ _ b c) a, ← tr b c,
      ← tr (sF p0 q0 p1 q1 _ _ _ c a) b, ← tr c a]
    exact hJ _ _ _
  have j1 := jac ex ey ez
  have j2 := jac ex exy ez
  rw [hb, C.B_symm y z, hzy, hzx] at j1 j2
  obtain ⟨e0, e0', e1⟩ := two_triples p0 q0 p1 q1 j1 j2
  subst e0; subst e0'; subst e1
  have pair : ∀ a b, C.Ind2 a b → F a b = C.sm (C.B a b) (C.sm p1 (C.add a b)) := by
    intro a b i
    cases e : C.B a b
    · rw [r0 a b i e]; show C.add C.zero C.zero = C.zero; rw [C.add_zero]
    · rw [r1 a b i e]; cases p1
      · show C.add C.zero C.zero = C.zero; rw [C.add_zero]
      · rfl
  have rest : ∀ a b, ¬ C.Ind2 a b → F a b = C.zero ∧ C.prod a b = C.zero := by
    intro a b ni
    by_cases ea : a = C.zero
    · subst ea; exact ⟨(E b).2.1, by show C.sm (C.B C.zero b) _ = _; rw [C.B_zero_left]; rfl⟩
    by_cases eb : b = C.zero
    · subst eb; exact ⟨(E a).1, by show C.sm (C.B a C.zero) _ = _; rw [C.B_zero_right]; rfl⟩
    by_cases e : a = b
    · subst e; exact ⟨(E a).2.2, by show C.sm (C.B a a) _ = _; rw [C.B_self]; rfl⟩
    exact absurd ⟨ea, eb, e⟩ ni
  cases p1
  · left; intro a b
    by_cases i : C.Ind2 a b
    · rw [pair a b i]; show C.sm _ C.zero = C.zero; cases C.B a b <;> rfl
    · exact (rest a b i).1
  · right; intro a b
    by_cases i : C.Ind2 a b
    · rw [pair a b i]; rfl
    · rw [(rest a b i).1, (rest a b i).2]
/-- The Production Forcing Theorem (DICTIONARY.md row 14). In any nondegenerate comparison space, an operation
    that respects every turn, cancels cyclically and produces at least once a value other than zero and its two
    inputs is produce: F(x, y) = B(x, y)·(x + y). -/
theorem production_forced (hprod : ∃ a b, F a b ≠ C.zero ∧ F a b ≠ a ∧ F a b ≠ b) :
    ∀ a b, F a b = C.prod a b := by
  by_cases hsil : ∃ x y, C.Ind2 x y ∧ C.B x y = false
  · rcases C.jacobi_dichotomy F hF nondeg hJ hsil with h | h
    · obtain ⟨a, b, hab, _, _⟩ := hprod; exact absurd (h a b) hab
    · exact h
  have E := C.edges F hF nondeg hJ
  obtain ⟨u, v, h1, h2, h3⟩ := hprod
  have iuv : C.Ind2 u v := by
    refine ⟨fun e => h1 (by rw [e]; exact (E v).2.1), fun e => h1 (by rw [e]; exact (E u).1),
      fun e => h1 (by rw [e]; exact (E v).2.2)⟩
  have act : ∀ a b, C.Ind2 a b → C.B a b = true := fun a b i => by
    cases e : C.B a b
    · exact absurd ⟨a, b, i, e⟩ hsil
    · rfl
  obtain ⟨c1, c2, hc⟩ := C.form_pair F hF nondeg u v iuv
  have both : c1 = true ∧ c2 = true := by
    cases c1 <;> cases c2
    · exfalso; apply h1; rw [hc]; show C.add C.zero C.zero = C.zero; rw [C.add_zero]
    · exfalso; apply h3; rw [hc]; show C.add C.zero v = v; rw [C.zero_add']
    · exfalso; apply h2; rw [hc]; show C.add u C.zero = u; rw [C.add_zero]
    · exact ⟨rfl, rfl⟩
  obtain ⟨rfl, rfl⟩ := both
  intro a b
  by_cases ea : a = C.zero
  · subst ea; rw [(E b).2.1]; show C.zero = C.sm (C.B C.zero b) _; rw [C.B_zero_left]; rfl
  by_cases eb : b = C.zero
  · subst eb; rw [(E a).1]; show C.zero = C.sm (C.B a C.zero) _; rw [C.B_zero_right]; rfl
  by_cases e : a = b
  · subst e; rw [(E a).2.2]; show C.zero = C.sm (C.B a a) _; rw [C.B_self]; rfl
  have i : C.Ind2 a b := ⟨ea, eb, e⟩
  rw [C.pair_invariant F hF nondeg u v a b iuv i (by rw [act u v iuv, act a b i]) true true hc]
  show C.add a b = C.sm (C.B a b) (C.add a b); rw [act a b i]; rfl
end Forcing
end Comparison
