import Line

namespace PortPairs.Line
open Universal.Models Obelisk.One
noncomputable section

theorem finite_sample (t : ℚ) (p : Pt)
    (hp : sample table none (some 0) F (G t) p) :
    ∃ u : ℚ, p = some u ∧ Probe (2*t) u := by
  rcases hp with rfl | ⟨pn,r,hr,r0,rp⟩
  · exact ⟨0,rfl,probe_zero _⟩
  obtain ⟨u,rfl⟩ : ∃ u, p = some u := by cases p <;> simp_all
  cases r with
  | none => contradiction
  | some x =>
    have nx : x ≠ 0 := by simpa using r0
    have neq : (some x : Pt) ≠ some (-x) := by
      simp only [ne_eq,Option.some.injEq]
      intro e
      exact nx (by linarith)
    rw [image_zero] at rp
    change s table (some x) (some (-x)) (some (2*t)) = some u at rp
    have h := (spec neq _ _).mp rp
    simp only [Harm,d] at h
    have key : u * (2*t) = x^2 := by linarith
    have dt : 2*t ≠ 0 := by
      intro bad
      rw [bad,mul_zero] at key
      exact nx (sq_eq_zero_iff.mp key.symm)
    exact ⟨u,rfl,.inr ⟨dt,x,(eq_div_iff dt).mpr key⟩⟩

theorem center_eval {u : ℚ} (nz : u ≠ 0) :
    s table (some 0) (some u) none = some (u/2) := by
  apply (spec (by simp [Ne.symm nz] : (some 0 : Pt) ≠ some u) _ _).mpr
  simp only [Harm,d]
  ring

theorem shifts (u : ℚ) (z : Pt) :
    pull table none (some 0) (some u) z = subtract u z ∧
    push table none (some 0) (some u) z = add u z := by
  by_cases h : u = 0
  · subst u
    cases z <;> simp [pull,push,subtract,add]
  simp only [pull,push,Option.some.injEq,ite_eq_right h,center_eval h,reflect_zero]
  simp only [reflect]
  exact ⟨(via_center u z).1.symm,(via_center u z).2.symm⟩

theorem normal (t : ℚ) (p q x y z : Pt)
    (hp : sample table none (some 0) F (G t) p)
    (hq : sample table none (some 0) F (G t) q) :
    F (s table x y (G t (pull table none (some 0) p z))) =
      s table (F x) (F y) (push table none (some 0) q z) ↔
        (some (0 : ℚ) = some t ∨ z = none) := by
  obtain ⟨u,rfl,hu⟩ := finite_sample t p hp
  obtain ⟨v,rfl,hv⟩ := finite_sample t q hq
  have fi : Function.Injective (F (K := ℚ)) := by
    rw [← reflect_zero]; exact (invol _ _).injective
  rw [(shifts u z).1,(shifts v z).2,Option.some.injEq,eq_comm (a := (0 : ℚ))]
  exact test (s table) x y z hu hv (commute neg_pres fi x y) (invol _ _)

theorem transport {f : Pt ≃ Pt} (hf : Pres f) {a b c p : Pt}
    (k : sample table a b (s table a b) (s table a c) p) :
    sample table (f a) (f b) (s table (f a) (f b)) (s table (f a) (f c)) (f p) := by
  rcases k with rfl | ⟨pa,t,ta,tb,rfl⟩
  · exact .inl rfl
  · exact .inr ⟨f.injective.ne pa,f t,f.injective.ne ta,f.injective.ne tb,
      by simp only [commute hf f.injective]⟩

theorem rational_model : Axiom table := by
  apply (axiom_iff _).mpr
  intro a b c ab ac f g hf hg p q hp hq x y z
  have order {a b : Pt} {u} (k : atPair table a b u) : u = s table a b :=
    k.elim id fun v => v.trans (swap b a)
  obtain rfl := order hf
  obtain rfl := order hg
  obtain ⟨e,he,ea,eb⟩ := frame ab
  obtain ⟨t,ec⟩ : ∃ t, e c = some t := by
    cases h : e c with
    | none => exact (ac (e.injective (ea.trans h.symm))).elim
    | some t => exact ⟨t,rfl⟩
  have lp := transport he hp
  have lq := transport he hq
  rw [ea,eb,ec,reflect_zero,reflect] at lp lq
  have l : e (pull table a b p z) = pull table (e a) (e b) (e p) (e z) := by
    by_cases d : p = b <;> simp [pull,d,commute he e.injective]
  have r : e (push table a b q z) = push table (e a) (e b) (e q) (e z) := by
    by_cases d : q = b <;> simp [push,d,commute he e.injective]
  rw [← e.injective.eq_iff,← e.injective.eq_iff (a := b) (b := c),
    ← e.injective.eq_iff (a := z) (b := a)]
  simp only [commute he e.injective,l,r,ea,eb,ec,reflect_zero]
  simp only [reflect]
  exact normal t _ _ _ _ _ lp lq
end
end PortPairs.Line
-- AUDIT
#print axioms PortPairs.Line.finite_sample
#print axioms PortPairs.Line.center_eval
#print axioms PortPairs.Line.shifts
#print axioms PortPairs.Line.normal
#print axioms PortPairs.Line.transport
#print axioms PortPairs.Line.rational_model
