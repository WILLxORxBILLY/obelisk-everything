import Osculation

namespace Anonymous
open Filter Topology Polynomial PortPairs.Line
noncomputable section
variable {a b c : ℚ}

def Good (a b c t s : ℚ) := ∀ e, e = a ∨ e = b ∨ e = c → NS ((t-e)*(s-e))
def Ready (a b c t : ℚ) :=
  0 < (D a b c).eval t ∧ Good a b c t ((N a b c).eval t/(D a b c).eval t)

theorem regular (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    ∀ᶠ t in 𝓝[≠] (0:ℚ), Ready a b c t := by
  have da : (D a b c).eval a ≠ 0 := by
    simp [D,A,U,V,sub_ne_zero.mpr ab,sub_ne_zero.mpr ac]
  have db : (D a b c).eval b ≠ 0 := by
    simp [D,A,U,V,sub_ne_zero.mpr ab.symm,sub_ne_zero.mpr bc]
  have dn : D a b c ≠ 0 := fun e => da (by rw [e,eval_zero])
  have avoid (e : ℚ) : ∀ᶠ t in 𝓝[≠] (0:ℚ), t ≠ e ∧
      (N a b c).eval t ≠ e*(D a b c).eval t := by
    have ne : N a b c - C e * D a b c ≠ 0 := by
      intro eq
      have ea := congrArg (eval a) (sub_eq_zero.mp eq)
      have eb := congrArg (eval b) (sub_eq_zero.mp eq)
      simp [N,U] at ea eb
      exact ab ((ea.resolve_right da).trans (eb.resolve_right db).symm)
    have tn : X - C e ≠ 0 := X_sub_C_ne_zero e
    filter_upwards [near_nonzero tn,near_nonzero ne] with t ht he
    simpa only [eval_sub,eval_X,eval_mul,eval_C,ne_eq,sub_eq_zero] using And.intro ht he
  filter_upwards [near_nonzero dn,avoid a,avoid b,avoid c] with t hd ha hb hc
  refine ⟨lt_of_le_of_ne (by simp only [D,eval_pow]; exact sq_nonneg _) hd.symm,?_⟩
  intro e he
  have k : t ≠ e ∧ (N a b c).eval t ≠ e*(D a b c).eval t := by
    rcases he with rfl|rfl|rfl <;> assumption
  exact root_square a b c t e he k.1 hd k.2

theorem double_root (aa : a ≠ 0) (bb : b ≠ 0) (cc : c ≠ 0) (n : (N a b c).eval 0 = 0) :
    0 < (D a b c).eval 0 ∧ (derivative (N a b c)).eval 0 < 0 := by
  have u : (U a b c).eval 0 ≠ 0 := by simp [U,aa,bb,cc]
  have e : (E a b c).eval 0 = 0 := by simpa [N,u] using n
  have an : (A a b c).eval 0 ≠ 0 := by
    intro eq
    simp [E,eq,u] at e
  have dp : 0 < (D a b c).eval 0 := by simpa only [D,eval_pow] using sq_pos_of_ne_zero an
  refine ⟨dp,?_⟩
  rw [dN]
  simp [e]
  linarith

theorem negative_test (aa : a ≠ 0) (bb : b ≠ 0) (cc : c ≠ 0)
    (reg : ∀ᶠ t in 𝓝[≠] (0:ℚ), Ready a b c t) :
    ∃ t s, Good a b c t s ∧ t*s < 0 := by
  have key : ∃ t, Ready a b c t ∧ t*(N a b c).eval t < 0 := by
    by_cases n : (N a b c).eval 0 = 0
    · exact choose_double _ n (double_root aa bb cc n).2 reg
    · exact choose_side _ n reg
  obtain ⟨t,⟨pos,k⟩,lt⟩ := key
  exact ⟨_,_,k,by rw [← mul_div_assoc]; exact div_neg_of_neg_of_pos lt pos⟩

def factor (q : Pt) (t s : ℚ) := d (some t) q * d (some s) q

theorem bad_distinct (q : Pt) (t : ℚ) : 0 ≤ t*t*factor q t t := by
  unfold factor
  exact mul_nonneg (mul_self_nonneg _) (mul_self_nonneg _)

theorem test_exists (aa : a ≠ 0) (bb : b ≠ 0) (cc : c ≠ 0)
    (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (q : Pt) (nq : q ≠ some 0) :
    ∃ t s, t ≠ s ∧ Good a b c t s ∧ ¬ NS (t*s*factor q t s) := by
  have reg := regular ab ac bc
  have neg := negative_test aa bb cc reg
  suffices step : (∃ t s, Good a b c t s ∧ t*s*factor q t s < 0) ∨
      (∃ s, s ≠ 0 ∧ Good a b c 0 s) by
    rcases step with ⟨t,s,k,lt⟩ | ⟨s,n,k⟩
    · exact ⟨t,s,by rintro rfl; exact (not_lt.mpr (bad_distinct _ _)) lt,
        k,fun e => (not_lt.mpr (ns_pos e).le) lt⟩
    · exact ⟨0,s,n.symm,k,fun e => by simpa using ns_pos e⟩
  cases q with
  | none =>
    obtain ⟨t,s,k,lt⟩ := neg
    exact .inl ⟨_,_,k,by simpa [factor,d] using lt⟩
  | some q =>
    have qn : q ≠ 0 := fun e => nq (congrArg _ e)
    by_cases qr : q = a ∨ q = b ∨ q = c
    · obtain ⟨t,s,k,lt⟩ := neg
      exact .inl ⟨_,_,k,mul_neg_of_neg_of_pos lt (ns_pos (k q qr))⟩
    let n := N a b c
    let w := D a b c
    let f := (X-C q) * (n - C q*w)
    have pick : (∃ t, Ready a b c t ∧ t * (n*f).eval t < 0) ∨
        (n.eval 0 ≠ 0 ∧ n.eval 0 = q*w.eval 0) := by
      by_cases z : n.eval 0 = 0
      · obtain ⟨dp,lt⟩ := double_root aa bb cc z
        have fp : 0 < f.eval 0 := by
          simp only [f,eval_mul,eval_sub,eval_C,eval_X,z,zero_sub,neg_mul_neg]
          rw [← mul_assoc]
          exact mul_pos (mul_self_pos.mpr qn) dp
        left
        apply choose_double _ (by rw [eval_mul,z,zero_mul]) _ reg
        rw [derivative_mul,eval_add,eval_mul,eval_mul (p := n),z,zero_mul,add_zero]
        exact mul_neg_of_neg_of_pos lt fp
      by_cases eq : n.eval 0 = q*w.eval 0
      · exact .inr ⟨z,eq⟩
      left
      apply choose_side _ _ reg
      simp [f,z,qn,sub_ne_zero.mpr eq]
    rcases pick with ⟨t,⟨dp,k⟩,lt⟩|⟨nz,eq⟩
    · left
      refine ⟨_,_,k,?_⟩
      have conv : t*(n.eval t/w.eval t)*factor (some q) t (n.eval t/w.eval t) =
          t*(n*f).eval t/(w.eval t)^2 := by
        have wn : w.eval t ≠ 0 := ne_of_gt dp
        simp only [factor,d,f,eval_mul,eval_sub,eval_X,eval_C]
        field_simp
      rw [conv]
      exact div_neg_of_neg_of_pos lt (sq_pos_of_pos dp)
    · right
      have wn : w.eval 0 ≠ 0 := fun h => nz (by rw [eq,h,mul_zero])
      refine ⟨_,div_ne_zero nz wn,?_⟩
      intro e he
      have en : e ≠ 0 := by rcases he with rfl|rfl|rfl <;> assumption
      apply root_square _ _ _ _ _ he en.symm wn
      intro h
      have qe := mul_right_cancel₀ wn (eq.symm.trans h)
      exact qr (qe.symm ▸ he)
end
end Anonymous
-- AUDIT
#print axioms Anonymous.regular
#print axioms Anonymous.double_root
#print axioms Anonymous.negative_test
#print axioms Anonymous.bad_distinct
#print axioms Anonymous.test_exists
