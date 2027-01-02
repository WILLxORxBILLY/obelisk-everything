import Polynomial
namespace Phantom.Product
open Filter
noncomputable section
set_option maxHeartbeats 1800000
def gaugeBudget (w k r : ℕ) :=
  w + k*((w/2)*(2*r)) + (r+1) + 4 + (2*w + k + 2 + r + 4*w*w) + 2

theorem scale_bounds {c H r k w m n : ℕ} (hr : 1 ≤ r)
    (hw : w ≤ c) (hk : k ≤ c*r) (hm : m ≤ 2^r) (hn : n ≤ m+k*(r*2^r)) :
    let z := (20*(c+H+1))*r
    2 ≤ gaugeBudget w k r ∧
    H*(n+1)*(gaugeBudget w k r)^3 ≤ 2^r*z^12 ∧
    c*r*H ≤ z^12 := by
  let t := (c+H+1)*r
  have ht : 1 ≤ t := Nat.mul_pos (by omega) hr
  have hc : c*r ≤ t := Nat.mul_le_mul_right r (by omega)
  have h1 : c ≤ t := (Nat.le_mul_of_pos_right _ hr).trans hc
  have h2 : H ≤ t := le_trans (Nat.le_mul_of_pos_right H hr)
    (Nat.mul_le_mul_right r (by omega))
  have h3 : r ≤ t := Nat.le_mul_of_pos_left r (by omega)
  have h4 : k ≤ t := hk.trans hc
  have h5 : w ≤ t := hw.trans h1
  have h6 : w/2 ≤ t := by omega
  have h7 : t ≤ t^2 := by nlinarith
  have h8 : t^2 ≤ t^3 := by nlinarith
  have h9 : gaugeBudget w k r ≤ (20*t)^3 := by
    have ha : k*((w/2)*(2*r)) ≤ t*(t*(2*t)) := by gcongr
    have hb : 4*w*w ≤ 4*t*t := by gcongr
    unfold gaugeBudget
    nlinarith only [ht,h5,h3,h4,h7,h8,ha,hb]
  have hh : n+1 ≤ 2^r*(20*t)^2 := by
    have ha : k*(r*2^r) ≤ t*(t*2^r) := by gcongr
    have hb := Nat.mul_le_mul_left (2^r) h7
    have hd := Nat.mul_le_mul_left (2^r) ht
    have he : 0 < (2:ℕ)^r := by positivity
    nlinarith only [ha,hb,hd,he,hm,hn]
  have h0 : 1 ≤ 20*t := by omega
  dsimp only
  rw [mul_assoc 20 (c+H+1) r]
  refine ⟨by unfold gaugeBudget; omega,?_,?_⟩
  · calc
      _ ≤ (20*t)*(2^r*(20*t)^2)*((20*t)^3)^3 := by
        have hx : H ≤ 20*t := by omega
        exact Nat.mul_le_mul (Nat.mul_le_mul hx hh) (Nat.pow_le_pow_left h9 3)
      _ = 2^r*(20*t)^12 := by ring
  · calc
      _ ≤ (20*t)^2 := by rw [sq]; exact Nat.mul_le_mul (by omega) (by omega)
      _ ≤ (20*t)^12 := Nat.pow_le_pow_right h0 (by decide)
end
end Phantom.Product

