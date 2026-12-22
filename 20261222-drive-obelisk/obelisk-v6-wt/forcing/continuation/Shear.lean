import Profiles

/-! Two continuation laws can agree on all silent pairs and on a full
two-letter sublanguage. Their intrinsic return counts can be arbitrarily far apart. -/
namespace Obelisk.Continuation
open Obelisk.Frontier Obelisk.Grouping.CountFromContrast Obelisk.Grouping.Orbit
noncomputable section
open Classical
def plane (x : Bag) := x 0 = 0 ∧ x 3 = 0
def band (x : Bag) := ∃ u, plane u ∧ u ≠ 0 ∧ dark x u
def sh (k : ℤ) (x : Bag) : Bag :=
  ![x 0, x 1 + k * (x 2 + x 3), x 2 - k*x 0, x 3 + k*x 0]
def turn (k : ℤ) (x : Bag) := if band x then sh k x else x

theorem sh_inv (k : ℤ) (x : Bag) : sh (-k) (sh k x) = x := by
  funext i
  fin_cases i <;> simp [sh]

theorem sh_zero (k : ℤ) : sh k 0 = 0 := by
  funext i
  fin_cases i <;> simp [sh]

theorem sh_dark (k : ℤ) (x y : Bag) : dark (sh k x) (sh k y) ↔ dark x y := by
  have e : count (sh k x) (sh k y) = count x y := by
    simp [count, dot_raw, flipPair, H, sh]
    ring
  unfold dark
  rw [e]

theorem sh_band (k : ℤ) {x : Bag} (h : band x) : band (sh k x) := by
  obtain ⟨u, ⟨p,q⟩, n, d⟩ := h
  refine ⟨sh k u, by simp [plane, sh, p, q], ?_, (sh_dark k x u).mpr d⟩
  intro e
  apply n
  rw [← sh_inv k u,e,sh_zero]

theorem undo (k : ℤ) (x : Bag) : turn (-k) (turn k x) = x := by
  by_cases h : band x
  · simp only [turn, ite_eq_left h, ite_eq_left (sh_band k h), sh_inv]
  · simp [turn, h]

def chart (k : ℤ) : Bag ≃ Bag where
  toFun := turn k
  invFun := turn (-k)
  left_inv := undo k
  right_inv := by intro x; simpa only [neg_neg] using undo (-k) x

theorem through {x y : Bag} (h : dark x y) (n : x ≠ 0) (p : band x) : band y := by
  obtain ⟨u, a, b, d⟩ := p
  refine ⟨u,a,b,?_⟩
  by_contra e
  exact n (independent e (dark_law.swap h) (dark_law.swap d))

theorem turn_zero (k : ℤ) : turn k 0 = 0 := by simp [turn, sh_zero]

theorem forward (k : ℤ) {x y : Bag} (h : dark x y) : dark (turn k x) (turn k y) := by
  by_cases nx : x = 0
  · rw [nx,turn_zero]; exact dark_law.swap (dark_law.zero _)
  by_cases ny : y = 0
  · rw [ny,turn_zero]; exact dark_law.zero _
  have e : band x ↔ band y := ⟨through h nx, through (dark_law.swap h) ny⟩
  by_cases p : band x
  · simpa only [turn,ite_eq_left p,ite_eq_left (e.mp p)] using (sh_dark k x y).mpr h
  · simpa only [turn,ite_eq_right p,ite_eq_right (mt e.mpr p)] using h

theorem silence (k : ℤ) (x y : Bag) : dark (chart k x) (chart k y) ↔ dark x y :=
  by
    change dark (turn k x) (turn k y) ↔ dark x y
    refine ⟨?_,forward k⟩
    intro h
    simpa only [undo] using forward (-k) h

theorem turn_H (k : ℤ) (x : Bag) : turn k (H x) = H (turn k x) := by
  have e : band (H x) ↔ band x := by
    unfold band
    have he (u : Bag) : dark (H x) u ↔ dark x u := by
      unfold dark
      rw [dark_swap, doubling, dark_swap]
      simp
    simp only [he]
  simp only [turn, e]
  split
  · funext i
    fin_cases i <;> simp [sh,H] <;> ring
  · rfl

def next (k : ℤ) (x y : Bag) := (chart k).symm (chart k x + chart k y)

theorem match_add (k : ℤ) {x y : Bag} (h : dark x y ∨ (plane x ∧ plane y)) :
    next k x y = x + y := by
  apply (chart k).injective
  rw [next, Equiv.apply_symm_apply]
  change turn k x + turn k y = turn k (x+y)
  rcases h with d|⟨p,q⟩
  · by_cases nx : x = 0
    · simp [nx,turn_zero]
    by_cases ny : y = 0
    · simp [ny,turn_zero]
    have dx := dark_law.add (dark_law.self x) d
    have a : band x ↔ band y := ⟨through d nx,through (dark_law.swap d) ny⟩
    by_cases b : band x
    · simp only [turn, ite_eq_left b, ite_eq_left (a.mp b), ite_eq_left (through dx nx b)]
      funext i
      fin_cases i <;> simp [sh] <;> ring
    · have r : turn k (x+y) = x+y := by
        by_cases z : x+y = 0
        · rw [z, turn_zero]
        · exact ite_eq_right (mt (through (dark_law.swap dx) z) b)
      rw [r, show turn k x = x from ite_eq_right b, show turn k y = y from ite_eq_right (mt a.mpr b)]
  · have f (u : Bag) (hu : plane u) : turn k u = sh k u := by
      by_cases n : u = 0
      · rw [n,turn_zero,sh_zero]
      · exact ite_eq_left ⟨u,hu,n,dark_law.self u⟩
    rw [f _ p, f _ q, f _ (by simp [plane,p.1,p.2,q.1,q.2])]
    funext i
    fin_cases i <;> simp [sh] <;> ring

def A : Bag := ![1,0,0,0]
def V (n : ℤ) : Bag := ![0,n,1,0]
theorem turn_A (k : ℤ) : turn k A = A := by
  apply ite_eq_right
  rintro ⟨u, ⟨p,q⟩, n, d⟩
  have e := (dark_iff A u).mp d
  simp [A,dot_raw,flipPair,H,p,q] at e
  apply n
  funext i
  fin_cases i <;> simp_all

theorem turn_V (k n : ℤ) : turn k (V n) = V (n+k) := by
  have h : band (V n) := ⟨V n, by simp [plane,V], by
    intro h
    have := congrFun h 2
    simp [V] at this, dark_law.self _⟩
  rw [turn,ite_eq_left h]
  simp [sh,V]

/-- Observable in the chart for the transported law. Profiles are reindexed
by the same bijection on all suffixes, preserving their number. -/
theorem spectrum (k : ℤ) :
    (Nat.card (Observable dark (chart k A) (chart k (V 2))) : ℤ) = 1+2*(2+k)^2 := by
  rw [observable_count]
  change count (turn k A) (turn k (V 2)) = _
  rw [turn_A, turn_V]
  simp [count,dot_raw,flipPair,H,A,V]
  ring

end
end Obelisk.Continuation
#print axioms Obelisk.Continuation.silence
#print axioms Obelisk.Continuation.turn_H
#print axioms Obelisk.Continuation.match_add
#print axioms Obelisk.Continuation.spectrum
