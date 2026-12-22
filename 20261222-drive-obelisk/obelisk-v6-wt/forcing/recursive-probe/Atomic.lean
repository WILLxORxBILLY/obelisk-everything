import Separation

/-! The extra operation in this file is the actual join of histories. -/
namespace Obelisk.RecProbe
open Obelisk.Grouping.CountFromContrast Obelisk.Frontier Obelisk.Continuation
open Obelisk.Grouping.Orbit (H)

inductive Word where
  | point (x : Bag)
  | join (x y : Word)
  | rev (x : Word)
  | step (x : Word)
open Word

noncomputable def eval (k : ℤ) : Word → Bag
  | point x => x
  | join x y => next k (eval k x) (eval k y)
  | rev x => -(eval k x)
  | step x => H (eval k x)

def line (x : Bag) (u v k : ℤ) : Bag :=
  ![x 0,x 1 + k*u,x 2 - k*v,x 3 + k*v]

theorem affine (w : Word) :
    ∃ (x : Bag) (u v : ℤ), ∀ k : ℤ, chart k (eval k w) = line x u v k := by
  induction w with
  | point x =>
    by_cases p : band x
    · refine ⟨x,x 2 + x 3,x 0,fun k => ?_⟩
      change turn k x = _
      rw [turn,ite_eq_left p]
      rfl
    · refine ⟨x,0,0,fun k => ?_⟩
      change turn k x = _
      rw [turn,ite_eq_right p]
      funext i
      fin_cases i <;> simp [line]
  | join x y ix iy =>
    obtain ⟨a,u,v,p⟩ := ix
    obtain ⟨b,r,s,q⟩ := iy
    refine ⟨a+b,u+r,v+s,fun k => ?_⟩
    rw [eval,plus_chart,p,q]
    funext i
    fin_cases i <;> simp [line] <;> ring
  | rev x ix =>
    obtain ⟨a,u,v,p⟩ := ix
    refine ⟨-a,-u,-v,fun k => ?_⟩
    rw [eval,neg_chart,p]
    funext i
    fin_cases i <;> simp [line] <;> ring
  | step x ix =>
    obtain ⟨a,u,v,p⟩ := ix
    refine ⟨H a,2*v,-u,fun k => ?_⟩
    have h (z : Bag) : chart k (H z) = H (chart k z) := turn_H _ _
    rw [eval,h,p]
    funext i
    fin_cases i <;> simp [line,H] <;> ring

def test (x y : Word) (k : ℤ) := dark (eval k x) (eval k y)

theorem linear_test (x y : Word) :
    ∃ a b c d : ℤ, ∀ k, test x y k ↔ a + k*b = 0 ∧ c + k*d = 0 := by
  obtain ⟨z,u,v,p⟩ := affine x
  obtain ⟨w,r,s,q⟩ := affine y
  let f (l m : Bag) := dot_raw (flipPair l) m
  let g (l m : Bag) := dot_raw (H (flipPair l)) m
  let h := line 0 u v 1
  let j := line 0 r s 1
  refine ⟨f z w, f h w + f z j, g z w, g h w + g z j, fun k => ?_⟩
  rw [test,← silence k,p,q,dark_iff]
  have e : f (line z u v k) (line w r s k) = f z w + k*(f h w + f z j) := by
    simp [f,h,j,line,dot_raw,flipPair]; ring
  have e' : g (line z u v k) (line w r s k) = g z w + k*(g h w + g z j) := by
    simp [g,h,j,line,dot_raw,flipPair,H]; ring
  exact and_congr (iff_of_eq (congrArg (· = 0) e)) (iff_of_eq (congrArg (· = 0) e'))

theorem rigidity {x y : Word} {i j : ℤ} (ne : i ≠ j)
    (p : test x y i) (q : test x y j) : ∀ k, test x y k := by
  obtain ⟨a,b,c,d,h⟩ := linear_test x y
  rw [h] at p q
  have zero (u v : ℤ) (e : u + i*v = 0) (f : u + j*v = 0) : v = 0 := by
    have t : (i-j)*v = 0 := by rw [sub_mul]; omega
    exact (mul_eq_zero.mp t).resolve_left (sub_ne_zero.mpr ne)
  have hb := zero a b p.1 q.1
  have hd := zero c d p.2 q.2
  intro k
  rw [h]
  simpa only [hb,hd,mul_zero] using p

def trial (n : ℤ) := join (point (V (-n))) (point T)

theorem calibrate (n k : ℤ) : test (point A) (trial n) k ↔ k = n := by
  change dark A (next k (V (-n)) T) ↔ _
  rw [← silence k, plus_chart]
  change dark (turn k A) (turn k (V (-n)) + turn k T) ↔ _
  rw [turn_A,turn_T,turn_V,dark_iff]
  simp [A,V,T,dot_raw,flipPair,H]
  omega

theorem pointwise (x y : Word) :
    (∀ k, test x y k) ∨ (∀ k, ¬ test x y k) ∨ ∃ n, ∀ k, test x y k ↔ k = n := by
  by_cases all : ∀ k, test x y k
  · exact .inl all
  by_cases some : ∃ n, test x y n
  · obtain ⟨n,p⟩ := some
    exact .inr (.inr ⟨n,fun k => ⟨fun q => by
      by_contra h
      exact all (rigidity h q p), fun e => e.symm ▸ p⟩⟩)
  · exact .inr (.inl (not_exists.mp some))
end Obelisk.RecProbe
#print axioms Obelisk.RecProbe.affine
#print axioms Obelisk.RecProbe.pointwise
#print axioms Obelisk.RecProbe.calibrate
