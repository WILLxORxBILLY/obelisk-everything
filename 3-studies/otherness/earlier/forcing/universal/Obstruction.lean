import Colours
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Obstruction on real ports
Only three families of harmonic evaluations are needed. A compatible
charge on an initial rational family need not be assumed on all reals.
-/
namespace Universal.Exchange
open ObeliskV6.Bridges.DistinctionGroup (Name)

variable {L : Exchange (Option ℝ)} {c : Option ℝ → Name}

structure RealFrame (L : Exchange (Option ℝ)) (c : Option ℝ → Name)
    : Prop extends Frame L c 1 where
  affine : ∀ x y : ℝ, L.s none (some x) (some y) = some (2*x-y)
  midpoint : ∀ x y : ℝ, x ≠ y → L.s (some x) (some y) none = some ((x+y)/2)
  crossing : ∀ x : ℝ, x ≠ 0 → L.s (some 1) (some (-1)) (some x) = some x⁻¹

namespace RealFrame

theorem reflect (f : L.RealFrame c) {x y : ℝ} {a b d : Name}
    (p : c (some x) = a) (q : c (some y) = b)
    (ha : Name.isNot ≠ a) (hb : Name.isNot ≠ b) (hab : a ≠ b)
    (hd : Native.s .isNot a b = d) : c (some (2*x-y)) = d := by
  rw [← f.affine, f.respects _ _ _ (by rwa [f.top,p])
    (by rwa [f.top,q]) (by rwa [p,q]), f.top,p,q,hd]

theorem avg (f : L.RealFrame c) {x y : ℝ} {a b d : Name}
    (p : c (some x) = a) (q : c (some y) = b)
    (ha : a ≠ Name.isNot) (hb : b ≠ Name.isNot) (hab : a ≠ b)
    (hd : Native.s a b .isNot = d) : c (some ((x+y)/2)) = d := by
  have xy : x ≠ y := by rintro rfl; exact hab (p.symm.trans q)
  rw [← f.midpoint x y xy, f.respects _ _ _ (by rwa [p,q])
    (by rwa [p,f.top]) (by rwa [q,f.top]), p,q,f.top,hd]


theorem minus (f : L.RealFrame c) : c (some (-1)) = .neither := by
  simpa using f.reflect (d := .neither) f.origin f.unit (by decide) (by decide) (by decide) (by decide)

theorem cross (f : L.RealFrame c) {x : ℝ} (ne : x ≠ 0) {a d : Name}
    (p : c (some x) = a) (ha : Name.both ≠ a) (hb : Name.neither ≠ a)
    (hd : Native.s .both .neither a = d) : c (some x⁻¹) = d := by
  rw [← f.crossing x ne, f.respects _ _ _ (by rw [f.unit,f.minus]; decide)
    (by rwa [f.unit,p]) (by rwa [f.minus,p]), f.unit,f.minus,p,hd]

theorem twice_zero (f : L.RealFrame c) {z : ℝ} (h : c (some z) = .is) :
    c (some (2*z)) = .is := by
  have a := f.reflect (d := .neither) h f.unit (by decide) (by decide) (by decide) (by decide)
  have b := f.reflect (d := .both) h f.minus (by decide) (by decide) (by decide) (by decide)
  have k := f.avg (d := .is) a b (by decide) (by decide) (by decide) (by decide)
  rwa [show (2*z-1+(2*z - -1))/2 = 2*z by ring] at k

theorem half_zero (f : L.RealFrame c) {z : ℝ} (h : c (some z) = .is) :
    c (some (z/2)) = .is := by
  have a := f.avg (d := .neither) h f.unit (by decide) (by decide) (by decide) (by decide)
  have b := f.avg (d := .both) h f.minus (by decide) (by decide) (by decide) (by decide)
  have k := f.avg (d := .is) a b (by decide) (by decide) (by decide) (by decide)
  rwa [show ((z+1)/2+(z + -1)/2)/2 = z/2 by ring] at k

theorem unit_impossible (f : L.RealFrame c) {x : ℝ} (hx : x^2 = 2)
    (h : c (some x) = .both) : False := by
  have a := f.avg (d := .is) h f.minus (by decide) (by decide) (by decide) (by decide)
  have b := f.twice_zero a
  rw [show 2*((x + -1)/2)=x-1 by ring] at b
  have ne : x-1 ≠ 0 := by intro e; rw [sub_eq_zero.mp e] at hx; norm_num at hx
  have inv := f.cross (d := .isNot) ne b (by decide) (by decide) (by decide)
  have neg := f.reflect (d := .both) f.minus f.origin (by decide) (by decide) (by decide) (by decide)
  have k := f.reflect (d := .neither) a neg (by decide) (by decide) (by decide) (by decide)
  have eq : (x-1)⁻¹ = 2*((x + -1)/2)-(2*(-1)-0) := by
    field_simp
    linarith
  rw [eq,k] at inv
  contradiction

theorem obstruction (f : L.RealFrame c) : False := by
  let x := Real.sqrt 2
  have e : x^2 = 2 := Real.sq_sqrt (by norm_num)
  have ne : x ≠ 0 := by intro h; rw [h] at e; norm_num at e
  have inv : x⁻¹ = x/2 := by field_simp; linarith
  cases h : c (some x) with
  | is =>
    have k := f.cross (d := .isNot) ne h (by decide) (by decide) (by decide)
    rw [inv,f.half_zero h] at k
    contradiction
  | isNot =>
    have k := f.cross (d := .is) ne h (by decide) (by decide) (by decide)
    rw [inv] at k
    have t := f.twice_zero k
    rw [show 2*(x/2)=x by ring,h] at t
    contradiction
  | both => exact f.unit_impossible e h
  | neither =>
    have k := f.reflect (d := .both) f.origin h (by decide) (by decide) (by decide) (by decide)
    exact f.unit_impossible (by simpa using e : (2*0-x)^2=2) k
end RealFrame
end Universal.Exchange
#print axioms Universal.Exchange.RealFrame.obstruction
