import Bridge
import PacketSpectrum

/-! Relate the packet archive's fair walk and prediction to a comparison on the
same early glides. The particular intervention toggles one named glide if present. -/
noncomputable section
set_option autoImplicit false
namespace PacketConnection
open PacketSpectrum GravityCover GravityThreePorts GravityEarly GravityProjection GravityBridge

/-- The pushforward of the word law is exactly the archived path law. -/
theorem walk (n : ℕ) (f : ℝ → ℝ) :
    avg n (fun w => f (raw w)) = GravityWalk.expect n f := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih =>
    rw [avg, GravityWalk.expect, ← ih]
    simp only [raw, sign, Bool.false_eq_true, ite_false, ite_true]
    have e (w : Word) :
        (f (raw w + 1) + f (raw w - 1))/2 =
          (2:ℝ)⁻¹ * (f (1 + raw w) + f (-1 + raw w)) := by
      rw [add_comm (raw w) 1, sub_eq_add_neg, add_comm (raw w) (-1)]
      ring
    simp_rw [e]
    rw [avg_scale,avg_add]
    ring

def flip : Word → Word
  | [] => []
  | b :: w => (!b) :: w

theorem signed_flip (w : Word) :
    parity (flip w) = (if w.length = 0 then 1 else -1) * parity w := by
  cases w with
  | nil => norm_num [parity,flip]
  | cons b w => cases b <;> simp [flip,parity,sign]

def pivot (w : Word) : ℝ := (1 - parity w * parity (flip w))/2

theorem pivot_eq (w : Word) : pivot w = if w.length = 0 then 0 else 1 := by
  rw [pivot,signed_flip]
  split <;> nlinarith [parity_square w]

variable {q n : ℕ} {C : Family (3*q) n} {S : Finset (Fin n)}
  {z b : Bits (3*q)} {c : Bits q}

theorem packet (hq : 0 < q) (ht : triples C) (h : observed C S z b c)
    (j : Fin q) (w : Word) (hw : w.length = early z c)
    (x : Prediction 3 (6*q)) (hx : optimal x (early z c)) (i : Fin (6*q)) :
    pivot w = (c j:ℝ) ∧
    leakage (early z c) parity parity = pivot w ∧
    leakage (early z c) raw raw / (4*q:ℝ) = pivot w ∧
    leakage (early z c) raw parity = 0 ∧
    curvature x i = (16/3:ℝ) * pivot w ∧
    Complex.exp ((((Real.pi/2:ℝ):ℂ) * raw w) * Complex.I) = parity w := by
  rw [reading (by omega) _ _ hx]
  have hc : c j = 0 ∨ c j = 1 := by
    have t := h.2 j 0
    omega
  have hk := GravityEarly.one_bit hq ht h j
  rw [hk] at hw ⊢
  rcases hc with hc | hc
  · rw [hc,mul_zero] at hw ⊢
    have hzero := packet_grams q hq false
    have hp : pivot w = 0 := by rw [pivot_eq,hw,ite_eq_left rfl]
    refine ⟨by simp [hp],hzero.2.1.trans hp.symm,hzero.1.trans hp.symm,
      hzero.2.2,by simp [hp],packet_phase w q false hw⟩
  · rw [hc,mul_one] at hw ⊢
    have hone := packet_grams q hq true
    have hp : pivot w = 1 := by rw [pivot_eq,hw,ite_eq_right (by omega)]
    refine ⟨by simp [hp],hone.2.1.trans hp.symm,hone.1.trans hp.symm,
      hone.2.2,?_,packet_phase w q true hw⟩
    have pos : (q:ℝ) ≠ 0 := by positivity
    rw [hp]
    push_cast
    field_simp
    ring

#print axioms walk
#print axioms signed_flip
#print axioms pivot_eq
#print axioms packet
end PacketConnection
