import Obelisk.Recovery
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
namespace ClosedTest
noncomputable section
open Real
def f (x : ℝ) := ((1+x*x)*log (1+x*x) - x*x*log (x*x))/x

theorem slope (x : ℝ) (h : 0 < x) :
    HasDerivAt f (((x*x-1)*log (1+x*x) - x*x*log (x*x))/(x*x)) x := by
  have u := (hasDerivAt_id' x).mul (hasDerivAt_id' x)
  have v := u.const_add 1
  have k := ((v.mul (v.log (by change 1+x*x ≠ 0; nlinarith))).sub
    (u.mul (u.log (by change x*x ≠ 0; nlinarith)))).div (hasDerivAt_id' x) h.ne'
  convert k using 1 <;> first | rfl | simp only [Pi.mul_apply, Pi.sub_apply]
  have h1 : 1+x*x ≠ 0 := by nlinarith
  field_simp
  ring

theorem increasing : MonotoneOn f (Set.Ioc 0 1) := by
  apply monotoneOn_of_deriv_nonneg (convex_Ioc 0 1)
  · exact fun x hx => (slope x hx.1).continuousAt.continuousWithinAt
  · exact fun x hx => (slope x (interior_subset hx).1).differentiableAt.differentiableWithinAt
  intro x hx
  obtain ⟨h,g⟩ := interior_subset hx
  rw [(slope x h).deriv]
  have a := mul_pos h h
  have b : x*x-1 ≤ 0 := by nlinarith
  have c := mul_le_mul_of_nonpos_left (log_le_sub_one_of_pos (show 0 < 1+x*x by linarith)) b
  have d := mul_le_mul_of_nonneg_left (log_le_sub_one_of_pos a) a.le
  exact div_nonneg (by nlinarith) a.le

theorem entropyRatio (t : ℝ) (h : 0 < t) (g : t ≤ 1) :
    (1+t*t)*log (1+t*t)-t*t*log (t*t) ≤ 2*log 2*t := by
  have q := increasing (show t ∈ Set.Ioc (0:ℝ) 1 from ⟨h,g⟩) (show (1:ℝ) ∈ Set.Ioc 0 1 by norm_num) g
  unfold f at q
  norm_num at q
  exact (div_le_iff₀ h).mp q

def mix (x y : ℝ) := (x+y)*log (x+y) - x*log x - y*log y

theorem scaled (a t : ℝ) (ha : 0 < a) (ht : 0 < t) (u : t ≤ 1) :
    mix a (a*(t*t)) ≤ 2*log 2*(a*t) := by
  have g := mul_le_mul_of_nonneg_left (entropyRatio t ht u) ha.le
  unfold mix
  rw [show a+a*(t*t)=a*(1+t*t) by ring,log_mul ha.ne' (by nlinarith : 1+t*t ≠ 0),
    log_mul ha.ne' (mul_pos ht ht).ne']
  linarith

theorem ordered (a b : ℝ) (hb : 0 ≤ b) (h : b ≤ a) :
    mix a b ≤ 2*log 2*sqrt (a*b) := by
  rcases hb.eq_or_lt with e|p
  · subst b; simp [mix]
  have ha := p.trans_le h
  let t := sqrt (b/a)
  have ht : 0 < t := sqrt_pos.2 (div_pos p ha)
  have t2 : t*t = b/a := mul_self_sqrt (div_pos p ha).le
  have e : a*(t*t)=b := by rw [t2]; field_simp
  have u : t ≤ 1 := by nlinarith [(div_le_one ha).mpr h]
  have d : sqrt (a*b)=a*t := by
    rw [← show (a*t)^2=a*b by nlinarith [congrArg (fun v => a*v) e], sqrt_sq (mul_pos ha ht).le]
  have z := scaled a t ha ht u
  rwa [e,← d] at z

theorem overlap (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    mix a b ≤ 2*log 2*sqrt (a*b) := by
  rcases le_total b a with h|h
  · exact ordered a b hb h
  · rw [show mix a b=mix b a by unfold mix; rw [add_comm a b]; ring, mul_comm a b]
    exact ordered b a ha h

theorem finiteOverlap {ι : Type} [Fintype ι] (x b e : ι → ℝ)
    (hx : ∀ i, 0 ≤ x i) (hb : ∀ i, 0 ≤ b i) (he : ∀ i, 0 ≤ e i)
    (norm : ∑ i, b i = 1) :
    (∑ i, mix (x i) (e i*b i)) ≤ 2*log 2*sqrt (∑ i, x i*e i) := by
  have h := Finset.sum_mul_sq_le_sq_mul_sq Finset.univ
    (fun i => sqrt (x i*e i)) (fun i => sqrt (b i))
  have hx' (i : ι) : (sqrt (x i*e i))^2 = x i*e i := sq_sqrt (mul_nonneg (hx i) (he i))
  have hb' (i : ι) : (sqrt (b i))^2 = b i := sq_sqrt (hb i)
  simp only [hx',hb',norm,mul_one] at h
  apply le_trans _ (mul_le_mul_of_nonneg_left (le_sqrt_of_sq_le h)
    (show 0 ≤ 2*log 2 by exact mul_nonneg (by norm_num) (log_nonneg (by norm_num))))
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i _
  rw [← sqrt_mul (mul_nonneg (hx i) (he i)),mul_assoc (x i)]
  exact overlap _ _ (hx i) (mul_nonneg (he i) (hb i))

theorem closedPeak {ι : Type} [Fintype ι] (x b e : ι → ℝ)
    (hx : ∀ i, 0 ≤ x i) (hb : ∀ i, 0 ≤ b i) (he : ∀ i, 0 ≤ e i)
    (norm : ∑ i, b i = 1) (P X Y V overhead : ℝ)
    (ratio : sqrt (∑ i, x i*e i) ≤ V) (ha : X ≤ P) (hd : Y ≤ P)
    (entropy : 2*log 2*(1+overhead-(X+Y)/2) ≤ ∑ i, mix (x i) (e i*b i)) :
    1 + overhead - V ≤ P := by
  have pos : 0 < 2*log 2 := mul_pos (by norm_num) (log_pos (by norm_num))
  have h := (le_of_mul_le_mul_left (entropy.trans (finiteOverlap x b e hx hb he norm)) pos)
  linarith

theorem jointCharge (d r sm se sj : ℝ) :
    d + r - sj = (d - sm) + (r - se) + (sm + se - sj) := by ring

theorem mixedBill (d r sm sj sf : ℝ) (subadd : sj ≤ sf+r) :
    (d-sm)+(sm-sf) ≤ d+r-sj := by linarith

theorem pureBill (d r sm sf : ℝ) (bound : sm ≤ sf+r) :
    d-sm + 2*(sm-sf) ≤ d+r-sf := by linarith

theorem missing (D B K L V δ : ℝ) (dark : D ≤ 1-δ) (bright : B ≤ 1-δ)
    (full : 2*(1-V) ≤ (D+K)+(B+L)) : 2*(δ-V) ≤ K+L := by linarith

end
end ClosedTest
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ClosedTest.slope
#print axioms ClosedTest.increasing
#print axioms ClosedTest.entropyRatio
#print axioms ClosedTest.scaled
#print axioms ClosedTest.ordered
#print axioms ClosedTest.overlap
#print axioms ClosedTest.finiteOverlap
#print axioms ClosedTest.closedPeak
#print axioms ClosedTest.jointCharge
#print axioms ClosedTest.mixedBill
#print axioms ClosedTest.pureBill
#print axioms ClosedTest.missing
