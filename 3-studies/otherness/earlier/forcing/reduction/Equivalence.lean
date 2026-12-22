import Copies
import Control

namespace Forcing.Reconstruction.Copies
noncomputable section
open Pooling

theorem add (u v : Bag) : realize (u+v) = plus (realize u) (realize v) := by
  ext <;> simp [realize,align,plus] <;> ring

theorem sub (u v : Bag) : realize (u-v) = minus (realize u) (realize v) := by
  ext <;> simp [realize,align,minus] <;> ring

theorem flipped (v : Bag) : realize (flipPair v) = antipode (realize v) := by
  ext <;> simp [realize,align,flipPair,antipode] <;> ring_nf; simp

theorem scaled_K (v : Bag) : realize (H v) = scale (2*k) (K (realize v)) := by
  ext <;> simp [realize,align,scale,H,K]
  · linear_combination 2*((v 2:ℝ)+(v 3:ℝ))*kk
  · linear_combination 2*((v 2:ℝ)-(v 3:ℝ))*kk
  · ring
  · ring

theorem double_score (p q x y : ℝ) (v : Bag) :
    score (obs p q x y) (realize (H v)) = 2 * score (obs p q x y) (realize v) := by
  rw [scaled_K]
  have u (r : V) : score (obs p q x y) (scale (2*k) (K r)) =
      2 * score (obs p q x y) r := by
    have d : (2*k)^2 = 2 := by linear_combination 4*kk
    calc
      _ = (2*k)^2 * score (obs p q x y) r := by simp only [score,obs,dot,scale,K]; ring
      _ = _ := by rw [d]
  exact u _

theorem iff_form {w : Bag → ℝ} :
    Balance w ↔ ∃ p q x y, ∀ v, w v - w 0 = score (obs p q x y) (realize v) := by
  refine ⟨form,?_⟩
  rintro ⟨p,q,x,y,e⟩ a b
  have t := e (a+b)
  have u := e (a-b)
  have r := e (H a)
  have s := e (H b)
  rw [add] at t
  rw [sub] at u
  rw [double_score] at r s
  have pool (a b : V) : score (obs p q x y) (plus a b) + score (obs p q x y) (minus a b)
      = 2 * score (obs p q x y) a + 2 * score (obs p q x y) b := by
    simp only [score,dot,obs,plus,minus]; ring
  linarith only [pool (realize a) (realize b),t,u,r,s]

theorem unique {w : Bag → ℝ} (h : Balance w) :
    ∃! f : V → ℝ, (∃ p q x y, f = score (obs p q x y)) ∧
      ∀ v, w v - w 0 = f (realize v) := by
  obtain ⟨p,q,x,y,e⟩ := form h
  refine ⟨_,⟨⟨p,q,x,y,rfl⟩,e⟩,?_⟩
  rintro _ ⟨⟨r,s,t,u,rfl⟩,f⟩
  exact integer_restrict fun a b c d => (f ![a,b,c,d]).symm.trans (e ![a,b,c,d])

/-- A nontrivial nonlinear control preserves the original exchanges but fails balance. -/
theorem control : ¬ Balance (fun r => Control.w e₁ (realize r)) := by
  intro h
  have e := pooling h ![1,0,0,0] ![0,2,0,0]
  norm_num [realize,align,Control.w,Control.h,transition,n,dot,K,e₁] at e

end
end Forcing.Reconstruction.Copies
#print axioms Forcing.Reconstruction.Copies.scaled_K
#print axioms Forcing.Reconstruction.Copies.iff_form
#print axioms Forcing.Reconstruction.Copies.unique
#print axioms Forcing.Reconstruction.Copies.control
