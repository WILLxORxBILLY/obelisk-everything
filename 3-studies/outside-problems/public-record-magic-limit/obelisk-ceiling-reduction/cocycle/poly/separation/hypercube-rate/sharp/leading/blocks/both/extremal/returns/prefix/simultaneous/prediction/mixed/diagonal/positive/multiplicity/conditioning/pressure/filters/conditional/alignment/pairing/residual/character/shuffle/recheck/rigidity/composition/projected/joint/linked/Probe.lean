import Obelisk
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.compiled_action
open Finset
noncomputable section
namespace Linked
set_option maxHeartbeats 1000000

-- Algebraic stationarity. No trace or common eigenbasis hypothesis on individual letters.
variable {A : Type} [Ring A]
def br (x y : A) := x*y-y*x

theorem three (a b c : A) (aa : a*a=1) (cc : c*c=1)
    (ab : a*b=b*a) (cb : c*b=b*c) (ac : a*c= -(c*a)) :
    br (a+b+c) (c*a*b) = (a*b-c*b)+(a*b-c*b) := by
  have ha : a*(c*a*b) = -(c*b) := by
    rw [← mul_assoc, ← mul_assoc, ac, neg_mul, mul_assoc c a a, aa, mul_one, neg_mul]
  have hb : b*(c*a*b) = c*a*b*b := by
    rw [← mul_assoc, ← mul_assoc, ← cb, mul_assoc c b a, ← ab, ← mul_assoc]
  have hc : c*(c*a*b) = a*b := by
    rw [← mul_assoc, ← mul_assoc, cc, one_mul]
  have da : c*a*b*a = c*b := by
    rw [mul_assoc (c*a) b a, ← ab, ← mul_assoc, mul_assoc c a a, aa, mul_one]
  have dc : c*a*b*c = -(a*b) := by
    rw [mul_assoc (c*a) b c, ← cb, ← mul_assoc, mul_assoc c a c, ac,
      mul_neg, ← mul_assoc, cc, one_mul, neg_mul]
  unfold br
  rw [add_mul, add_mul, mul_add, mul_add, ha, hb, hc, da, dc]
  abel

theorem closeLetter (g w : A) (h : g*w=w*g) : br g w = 0 := by
  exact sub_eq_zero.mpr h

theorem chargeLetter (g w : A) (h : g*w= -(w*g)) : br g w = g*w+g*w := by
  unfold br
  rw [show w*g= -(g*w) by rw [h, neg_neg]]
  abel

theorem transport (a b c t : A) (aa : a*a=1) (cc : c*c=1)
    (ab : a*b=b*a) (cb : c*b=b*c) (ac : a*c= -(c*a))
    (f : A →+ ℝ) (stat : f (br (a+b+c+t) (c*a*b))=0) :
    2*(f (a*b)-f (c*b)) = -f (br t (c*a*b)) := by
  rw [show br (a+b+c+t) (c*a*b) = br (a+b+c) (c*a*b) + br t (c*a*b) by
       unfold br
       rw [add_mul, mul_add]
       abel, three a b c aa cc ab cb ac, map_add, map_add, map_sub] at stat
  linarith

-- Exact local-to-global separation. This models a common reference weight and
-- positive star projectors, with subtraction on doubly represented edges.
theorem starBudget (x y m n t : ℝ) (hx : 0 ≤ x) (hy : -n ≤ y)
    (ht : 0 ≤ t) (budget : t*(m+n) ≤ 1) :
    0 ≤ 1+t*(x-m+y) := by
  nlinarith [mul_nonneg ht hx, mul_le_mul_of_nonneg_left hy ht]

theorem cliqueObstruction (k q : ℝ) (test : 2 < q*k*(k-1)) :
    1 - q * (k*(k-1)/2) < 0 := by nlinarith

theorem noStationary (x y m : ℝ) (hm : 0 < m) (hx : x=m) (hy : y=0)
    (h : 2*(x-y) = 0) : False := by linarith

theorem coverage (k outside inner shared : ℕ)
    (h1 : outside ≤ k*(k-1)) (h2 : inner ≤ k*k)
    (h3 : shared ≤ 2*(k*(k-1))) :
    k + outside + inner + shared ≤ 4*k*k := by
  cases k with
  | zero => simp at *; omega
  | succ k => simp only [Nat.add_sub_cancel] at *; nlinarith

theorem linkedLoss :
    ¬ ∃ d : {y // ∃ _x : Bool, () = y} → Bool, ∀ x : Bool, d ⟨(),x,rfl⟩ = x := by
  intro h
  have e := (Obelisk.recovery_iff_constant_on_fibres (fun _ : Bool => ())
    (fun x => x)).mp h false true rfl
  exact Bool.noConfusion e

theorem sameCross (x y a : Bool) :
    ((x ^^ a) ^^ (y ^^ a)) = (x ^^ y) := by cases x <;> cases y <;> cases a <;> rfl

-- One-position overlap of two likelihoods averaged under uniform bits.
theorem likelihood (x y : ℝ) :
    ((1+x)*(1+y)+(1-x)*(1-y))/2 = 1+x*y := by ring

theorem panelNorm (a b c : ℝ) :
    (a-b)^2 = (a*a - c) - 2*(a*b - c) + (b*b - c) := by ring

-- H and L denote the means on one hub and its ordered outer legs.
-- The test vector is (H-H') + 4(L-L'), divided in square by two.
theorem hubTest (hh hh' ll ll' hl hl' m w r n : ℝ)
    (pos : 0 ≤ (hh-hh') + 16*(ll-ll') + 8*(hl-hl'))
    (h : hh ≤ 1/r + m+w) (l : ll ≤ 1/n + m+w)
    (c : hl ≤ 2*(m+w)/r) (x : m ≤ hh') (y : m ≤ ll') (z : m ≤ hl') :
    8*m ≤ 1/r+16/n+17*w+16*(m+w)/r := by
  simp only [div_eq_mul_inv] at *
  linarith

theorem transferBound (r J m w d : ℝ) (hr : 2 ≤ r) (hw : w ≤ 12*d)
    (gram : J/r ≤ m+w+1/(r*(r-1)))
    (test : 8*m ≤ 1/r+16/(r*(r-1))+17*w+16*(m+w)/r) :
    (8-16/r)*J ≤ 1 + (24-16/r)/(r-1) + 300*r*d := by
  have rp : 0 < r := by linarith
  have rs : 0 < r-1 := by linarith
  have h0 : 0 ≤ 8*r-16 := by linarith
  have l := mul_le_mul_of_nonneg_left gram h0
  have t := mul_le_mul_of_nonneg_left test rp.le
  have e : (8*r-16)*(J/r) = (8-16/r)*J := by field_simp
  have f : (8*r-16)*(m+w+1/(r*(r-1))) =
      (8*r-16)*(m+w)+(8-16/r)/(r-1) := by field_simp
  have g : r*(1/r+16/(r*(r-1))+17*w+16*(m+w)/r) =
      1+16/(r-1)+17*r*w+16*(m+w) := by field_simp
  have k : (24-16/r)/(r-1) = 16/(r-1)+(8-16/r)/(r-1) := by ring
  rw [e,f] at l
  rw [g] at t
  rw [k]
  linarith [mul_le_mul_of_nonneg_left hw rp.le]

theorem concrete (r J d : ℝ) (hr : 1000 ≤ r) (hJ : 36/100 ≤ J)
    (h : (8-16/r)*J ≤ 1 + (24-16/r)/(r-1) + 300*r*d) :
    6/1000 ≤ r*d := by
  have rp : 0 < r := by linarith
  have rs : 0 < r-1 := by linarith
  have a : 16/r ≤ 16/1000 := (div_le_div_iff₀ rp (by norm_num : (0:ℝ)<1000)).mpr (by linarith)
  have b : (24-16/r)/(r-1) ≤ 25/1000 :=
    (div_le_iff₀ rs).mpr (by linarith [show (0:ℝ) ≤ 16/r by positivity])
  have c := mul_le_mul (show (7.98:ℝ) ≤ 8-16/r by linarith) hJ (by norm_num) (by linarith)
  linarith

theorem variance (x t a : ℝ) (var : 0 ≤ x-2*t*a+t^2) (eq : a=t) :
    t^2 ≤ x := by rw [eq] at var; linarith

theorem commuteProduct (x y z : Bool) :
    ((x ^^ y) ^^ z) = (x ^^ (y ^^ z)) := by cases x <;> cases y <;> cases z <;> rfl
end Linked
#print axioms Linked.three
#print axioms Linked.closeLetter
#print axioms Linked.chargeLetter
#print axioms Linked.transport
#print axioms Linked.starBudget
#print axioms Linked.cliqueObstruction
#print axioms Linked.noStationary
#print axioms Linked.coverage
#print axioms Linked.linkedLoss
#print axioms Linked.sameCross
#print axioms Linked.likelihood
#print axioms Linked.panelNorm
#print axioms Linked.hubTest
#print axioms Linked.transferBound
#print axioms Linked.concrete
#print axioms Linked.variance
#print axioms Linked.commuteProduct
