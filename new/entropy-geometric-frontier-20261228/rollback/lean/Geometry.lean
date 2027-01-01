import Undo
import Mathlib.Analysis.SpecialFunctions.BinaryEntropy

namespace Slot
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 1200000

def G (p : ℝ) := Real.binEntropy p / Real.log 2
def R (p : ℝ) := 4*p*(1-p)
def bits (a b : ℝ) := (a+b)*G (a/(a+b))
def loss (a b : ℝ) := 4*a*b/(a+b)

theorem projected (p : ℝ) (x : Nine.Reading) :
    Nine.defect p x = Nine.adj p (Nine.L p x) ∧
    Nine.defect p x = Nine.scl (R p) (Nine.P p x) := by
  have h : 1 - Nine.μ p ^ 2 = R p := by unfold Nine.μ R; ring
  rw [← h]
  exact Nine.residual_output _ _

theorem loss_of_counts (p n : ℝ) (h : 0 < p+n) :
    loss p n = (p+n)*R (p/(p+n)) := by
  unfold loss R; field_simp; ring

theorem fairness (p : ℝ) :
    G p = 1 ↔ R p = 1 := by
  have h : 0 < Real.log 2 := Real.log_pos (by norm_num)
  rw [G,div_eq_iff h.ne',one_mul,Real.binEntropy_eq_log_two]
  unfold R
  constructor
  · intro a; rw [a]; norm_num
  · intro a
    have sq : (p-2⁻¹)^2 = 0 := by nlinarith
    exact sub_eq_zero.mp (sq_eq_zero_iff.mp sq)

theorem extremes :
    G 0 = 0 ∧ G 1 = 0 ∧ G (1/2) = 1 ∧ R 0 = 0 ∧ R 1 = 0 ∧ R (1/2) = 1 := by
  have h := (fairness (1/2)).mpr (by unfold R; norm_num)
  exact ⟨by simp [G],by simp [G],h,by norm_num [R],by norm_num [R],by norm_num [R]⟩

theorem two_letters (p : ℝ) :
    G (1-p) = G p ∧ R (1-p) = R p ∧
    1 - (p^2+(1-p)^2) = R p / 2 := by
  exact ⟨by simp [G],by unfold R;ring,by unfold R;ring⟩

theorem disclosing (a b x y : ℝ)
    (ha : 0 < a+b) (hx : 0 < x+y) (hy : 0 < a-x+(b-y)) :
    loss a b - loss x y - loss (a-x) (b-y) =
      4*(b*x-a*y)^2/((a+b)*(x+y)*(a-x+(b-y))) := by
  unfold loss; field_simp; ring

theorem visible_switch_iff (a b x y : ℝ)
    (ha : 0 < a+b) (x0 : 0 ≤ x) (y0 : 0 ≤ y) (xa : x ≤ a) (yb : y ≤ b) :
    loss a b = loss x y + loss (a-x) (b-y) ↔ b*x = a*y := by
  by_cases hx : x+y = 0
  · have z : x = 0 := by linarith
    have w : y = 0 := by linarith
    simp [z,w,loss]
  by_cases hy : a-x+(b-y) = 0
  · have z : x = a := by linarith
    have w : y = b := by linarith
    simp [z,w,loss,mul_comm]
  have h := disclosing a b x y ha (lt_of_le_of_ne (by linarith) (Ne.symm hx)) (lt_of_le_of_ne (by linarith) (Ne.symm hy))
  rw [← sub_eq_zero, ← sub_sub, h]
  simp [div_eq_zero_iff,hx,hy,ha.ne',sub_eq_zero]

def historical (f : ℝ → ℝ → ℝ) : ℝ :=
   (f 38 34 + f 32 36 + f 30 26 + f 28 32)/256

def fold (u : ℝ) := (6/7)^2 + 4/147*u
def shell (u : ℝ) := 3*(fold u)^2 - 64*(4/147*u)

theorem historical_six :
    historical loss = 42671/42840 ∧ fold (historical loss) = 1199351/1574370 ∧
    shell (historical loss) = 5270719441/826213632300 ∧
    fold 1 = 16/21 ∧ fold 0 = 36/49 ∧ shell 1 = 0 := by
  norm_num [historical,loss,shell,fold]

theorem measured (a b : ℝ) (ha : 0 < a) (hb : 0 < b) (neq : a ≠ b) :
    0 < bits a b ∧ bits a b < a+b := by
  have s := add_pos ha hb
  have z : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have l := div_pos ha s
  have u : a/(a+b) < 1 := (div_lt_one s).mpr (by linarith)
  have n : a/(a+b) ≠ 2⁻¹ := fun bad =>
    neq (by have := (div_eq_iff s.ne').mp bad; linarith)
  exact ⟨mul_pos s (div_pos (Real.binEntropy_pos l u) z),
    mul_lt_of_lt_one_right s ((div_lt_one z).mpr (Real.binEntropy_lt_log_two.mpr n))⟩

theorem historical_entropy : 0 < historical bits ∧ historical bits < 1 := by
  have h1 := measured 38 34 (by norm_num) (by norm_num) (by norm_num)
  have h2 := measured 32 36 (by norm_num) (by norm_num) (by norm_num)
  have h3 := measured 30 26 (by norm_num) (by norm_num) (by norm_num)
  have h4 := measured 28 32 (by norm_num) (by norm_num) (by norm_num)
  unfold historical; constructor <;> linarith

def pos (N t : ℝ) := N*((1+t)/2)
def neg (N t : ℝ) := N*((1-t)/2)
def g (t : ℝ) := G ((1+t)/2)

theorem admissible_split (N t : ℝ) (hn : 0 < N) (lt : -1 ≤ t) (ht : t ≤ 1) :
    0 ≤ pos N t ∧ 0 ≤ neg N t ∧ pos N t + neg N t = N ∧
    loss (pos N t) (neg N t) = N*(1-t^2) ∧
    bits (pos N t) (neg N t) = N*g t ∧
    bits (neg N t) (pos N t) = N*g t := by
  have hh : pos N t + neg N t = N := by unfold pos neg; ring
  refine ⟨mul_nonneg hn.le (by linarith),mul_nonneg hn.le (by linarith),hh,?_,?_,?_⟩
  · rw [loss,hh]; unfold pos neg;field_simp;ring
  · rw [bits,hh,pos,mul_div_cancel_left₀ _ hn.ne'];rfl
  · rw [bits,add_comm,hh,neg,mul_div_cancel_left₀ _ hn.ne']
    rw [show (1-t)/2 = 1-(1+t)/2 by ring,(two_letters _).1];rfl

theorem half_radius (t : ℝ) (lt : -1 ≤ t) (ht : t ≤ 1) (hs : t^2 = 1/2) :
    let U := (loss (pos 70 t) (neg 70 t) + loss (pos 58 t) (neg 58 t))/128
    let C := (bits (pos 70 t) (neg 70 t) + bits (pos 58 t) (neg 58 t))/128
    U = 1/2 ∧ C = g t ∧ fold U ≠ 1/2 ∧ shell U ≠ 0 := by
  have h := (admissible_split 70 t (by norm_num) lt ht).2.2.2
  have k := (admissible_split 58 t (by norm_num) lt ht).2.2.2
  dsimp only
  rw [h.1,k.1,h.2.1,k.2.1,hs]
  norm_num [fold,shell]
  ring

end
end Slot

namespace Slot
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 1000000

/-- In a fixed rollback-six fibre the first coordinate is formal sign, the
    second measured sign. The retrospective read is a separate event.
    Effects on the F09 residual of the formal sign and on the measured
    sign have a common determinant, but different normalizations. -/
theorem fork_receipt (a b c d : ℝ) (l : 0 < a+b) (r : 0 < c+d)
    (u : 0 < a+c) (v : 0 < b+d) :
    let f := loss (a+b) (c+d) - loss a c - loss b d
    let m := loss (a+c) (b+d) - loss a b - loss c d
    let sq := 4*(a*d-b*c)^2/(a+b+c+d)
    f*((a+c)*(b+d)) = sq ∧ m*((a+b)*(c+d)) = sq := by
  have e : 0 < a+b+c+d := by linarith
  have f := disclosing (a+b) (c+d) a c (by linarith) u (by linarith)
  have m := disclosing (a+c) (b+d) a b (by linarith) l (by linarith)
  rw [add_sub_cancel_left, add_sub_cancel_left] at f m
  dsimp only
  rw [f,m,show a+b+(c+d)=a+b+c+d by ring,show a+c+(b+d)=a+b+c+d by ring]
  constructor <;> field_simp <;> ring

theorem bit_chain (a b : ℝ) (ha : 0 < a) (hb : 0 < b) :
    bits a b = ((a+b)*Real.log (a+b) - a*Real.log a - b*Real.log b)/Real.log 2 := by
  have h := add_pos ha hb
  have r : 1-a/(a+b) = b/(a+b) := by field_simp; ring
  rw [bits,G,Real.binEntropy,r,Real.log_inv,Real.log_inv,Real.log_div ha.ne' h.ne',Real.log_div hb.ne' h.ne']
  have z : 0 < Real.log 2 := Real.log_pos (by norm_num)
  field_simp
  ring

theorem entropy_exchange (a b c d : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) :
    bits (a+b) (c+d) - bits a c - bits b d =
      bits (a+c) (b+d) - bits a b - bits c d := by
  rw [bit_chain _ _ (add_pos ha hb) (add_pos hc hd),bit_chain _ _ ha hc,bit_chain _ _ hb hd,
      bit_chain _ _ (add_pos ha hc) (add_pos hb hd),bit_chain _ _ ha hb,bit_chain _ _ hc hd,
      show a+c+(b+d)=a+b+(c+d) by ring]
  ring
end
end Slot

#print axioms Slot.projected
#print axioms Slot.loss_of_counts
#print axioms Slot.fairness
#print axioms Slot.extremes
#print axioms Slot.two_letters
#print axioms Slot.disclosing
#print axioms Slot.visible_switch_iff
#print axioms Slot.historical_six
#print axioms Slot.measured
#print axioms Slot.historical_entropy
#print axioms Slot.admissible_split
#print axioms Slot.half_radius
#print axioms Slot.fork_receipt
#print axioms Slot.bit_chain
#print axioms Slot.entropy_exchange
