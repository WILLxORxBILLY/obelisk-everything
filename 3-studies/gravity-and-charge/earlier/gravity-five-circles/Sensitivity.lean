import Five
open Filter Topology
namespace GravityIdentity.Five
noncomputable section
set_option maxHeartbeats 1200000

/-- A common detector need only separate opposite signals and be continuous
at zero. No differentiability or strict monotonicity. -/
def Sensitive (r : ℝ → ℝ) : Prop :=
  ContinuousAt r 0 ∧ ∀ t, r t = r (-t) → t = 0

theorem proportional {r f : ℝ → ℝ} (hr : Sensitive r) {p q a b : ℝ}
    (hf : ∀ x y : ℝ, x^2+y^2 = 1 → f (p*x+q*y) = r (a*x+b*y)) :
    ∃ k : ℝ, a = k*p ∧ b = k*q := by
  have orth (x y : ℝ) (unit : x^2+y^2 = 1) (z : p*x+q*y = 0) :
      a*x+b*y = 0 := by
    have t := hf x y unit
    have u := hf (-x) (-y) (by rw [neg_sq,neg_sq,unit])
    rw [z] at t
    rw [show p*(-x)+q*(-y) = 0 by linarith,
        show a*(-x)+b*(-y) = -(a*x+b*y) by ring] at u
    exact hr.2 _ (t.symm.trans u)
  by_cases ne : p^2+q^2 = 0
  · have zp : p = 0 := by nlinarith [sq_nonneg q]
    have zq : q = 0 := by nlinarith [sq_nonneg p]
    have e := orth 1 0 (by norm_num) (by simp [zp])
    have d := orth 0 1 (by norm_num) (by simp [zq])
    exact ⟨0,by linarith,by linarith⟩
  let w := Real.sqrt (p^2+q^2)
  have w2 : w^2 = p^2+q^2 := Real.sq_sqrt (by positivity)
  have wz : w ≠ 0 := fun h => ne (by rw [← w2,h]; norm_num)
  have e := orth (q/w) (-p/w) (by
    rw [div_pow,div_pow,neg_sq,← add_div,w2,add_comm (q^2),div_self ne]) (by ring)
  rw [← mul_div_assoc,← mul_div_assoc,← add_div,div_eq_zero_iff] at e
  have cross := e.resolve_right wz
  refine ⟨(a*p+b*q)/(p^2+q^2),?_,?_⟩
  · field_simp
    linear_combination q*cross
  · field_simp
    linear_combination -p*cross

theorem contracts {r : ℝ → ℝ} (hr : Sensitive r) {d k l : ℝ} (hd : 0 < d)
    (h : ∀ t : ℝ, |t| ≤ d → r (k*t) = r (l*t)) (lt : |l| < |k|) : False := by
  have pk : 0 < |k| := (abs_nonneg l).trans_lt lt
  have nz := abs_pos.mp pk
  let c := l/k
  have hc : |c| < 1 := by
    rw [show c = l/k from rfl,abs_div,div_lt_iff₀ pk,one_mul]
    exact lt
  have flat (x : ℝ) (hx : |x| ≤ d) : r (k*x) = r 0 := by
    have e (n : ℕ) : r (k*(c^n*x)) = r (k*x) := by
      induction n with
      | zero => simp
      | succ n ih =>
        have bd : |c^n*x| ≤ d := by
          rw [abs_mul,abs_pow]
          exact (mul_le_of_le_one_left (abs_nonneg x)
            (pow_le_one₀ (abs_nonneg c) hc.le)).trans hx
        rw [show k*(c^(n+1)*x) = l*(c^n*x) by
              rw [pow_succ]; unfold c; field_simp]
        exact (h _ bd).symm.trans ih
    have lim : Tendsto (fun n : ℕ => k*(c^n*x)) atTop (𝓝 0) := by
      have hc0 := tendsto_pow_atTop_nhds_zero_of_abs_lt_one hc
      simpa using (hc0.mul_const x).const_mul k
    have z : Tendsto (fun n : ℕ => r (k*(c^n*x))) atTop (𝓝 (r 0)) := hr.1.tendsto.comp lim
    simp_rw [e] at z
    exact tendsto_nhds_unique tendsto_const_nhds z
  have z := flat (-d) (by rw [abs_neg,abs_of_pos hd])
  rw [mul_neg] at z
  exact (mul_ne_zero nz hd.ne') (hr.2 (k*d) ((flat d (by rw [abs_of_pos hd])).trans z.symm))

theorem sameSlope {r : ℝ → ℝ} (hr : Sensitive r) {d k l : ℝ} (hd : 0 < d)
    (h : ∀ t : ℝ, |t| ≤ d → r (k*t) = r (l*t)) : k = l := by
  rcases lt_trichotomy |l| |k| with e | e | e
  · exact (contracts hr hd h e).elim
  · rcases abs_eq_abs.mp e with w | w
    · exact w.symm
    have z := h d (by rw [abs_of_pos hd])
    rw [w,neg_mul] at z
    have kz := (mul_eq_zero.mp (hr.2 _ z)).resolve_right hd.ne'
    linarith
  · exact (contracts hr hd (fun t ht => (h t ht).symm) e).elim

#print axioms proportional
#print axioms sameSlope
end
end GravityIdentity.Five

namespace GravityIdentity.Five
noncomputable section

def responds {J : Type} (r : ℝ → ℝ) (p q a b : J → ℝ) :=
  ∃ f : ℝ → ℝ, ∀ j, ∀ x y : ℝ, x^2+y^2 = 1 →
    f (p j*x + q j*y) = r (a j*x + b j*y)

theorem responseLaw {J : Type} (r : ℝ → ℝ) (hr : Sensitive r) (p q a b : J → ℝ) :
    responds r p q a b ↔ batches p q a b := by
  rw [batchLaw]
  constructor
  · rintro ⟨f,h⟩
    choose k e g using fun j => proportional hr (h j)
    have reach (j : J) (live : p j ≠ 0 ∨ q j ≠ 0) :
        ∃ d : ℝ, 0 < d ∧ ∀ t : ℝ, |t| ≤ d → f t = r (k j*t) := by
      obtain ⟨x,y,u,v⟩ : ∃ x y : ℝ, x^2+y^2=1 ∧ p j*x+q j*y ≠ 0 := by
        rcases live with w|w
        · exact ⟨1,0,by norm_num,by simpa using w⟩
        · exact ⟨0,1,by norm_num,by simpa using w⟩
      refine ⟨_,abs_pos.mpr v,?_⟩
      intro t ht
      obtain ⟨i,l,c,w⟩ := segment u ht v
      rw [← w,h j i l c,e j,g j,mul_assoc,mul_assoc,← mul_add]
    by_cases anyLive : ∃ i, p i ≠ 0 ∨ q i ≠ 0
    · obtain ⟨i,hi⟩ := anyLive
      obtain ⟨d,hd,w⟩ := reach i hi
      refine ⟨k i,?_⟩
      intro j
      by_cases live : p j ≠ 0 ∨ q j ≠ 0
      · obtain ⟨z,hz,u⟩ := reach j live
        have eq := sameSlope (k := k j) (l := k i) hr (lt_min hz hd)
          (fun t ht => (u t (le_min_iff.mp ht).1).symm.trans (w t (le_min_iff.mp ht).2))
        rw [e j,g j,eq]
        exact ⟨rfl,rfl⟩
      · push Not at live
        simp [e j,g j,live.1,live.2]
    · push Not at anyLive
      exact ⟨0,fun j => by simp [e j,g j,(anyLive j).1,(anyLive j).2]⟩
  · rintro ⟨k,hk⟩
    refine ⟨fun t => r (k*t),fun j x y _ => ?_⟩
    rw [(hk j).1,(hk j).2]
    ring_nf

theorem localSensitivity {E : Type} (T H : E → Form) (r : ℝ → ℝ) (hr : Sensitive r) :
    responds r (fun j : E × Circle => fstGap (T j.1) j.2)
      (fun j => sndGap (T j.1) j.2) (fun j => fstGap (H j.1) j.2)
      (fun j => sndGap (H j.1) j.2) ↔
    ∃ k : ℝ, ∀ e : E, ∃ c, H e = drift (scale k (T e)) c := by
  rw [responseLaw r hr,fiveCircles]

#print axioms responseLaw
#print axioms localSensitivity
end
end GravityIdentity.Five
