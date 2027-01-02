import EulerWeyl
/- Translation to the marked origin. Modes carry a grade as well as
an action on the regular coefficient vector. -/
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 2500000
namespace Weyl
open Finset
variable {R V : Type} [CommRing R] [AddCommGroup V] [Module R V] [Module ℚ V]
def hop (n : ℕ) (x : R) (X : Diff V) (f : V) :=
  x^n • ((5:ℕ) • X f + (n-1) • f)
def mix (n : ℕ) (x : R) (one two three : V) : V :=
  if n = 1 then (10:ℕ) • one else
  if n = 2 then (30:ℕ) • x • one + (20:ℕ) • two else
    (50:ℕ) • x • x • one + (40:ℕ) • x • two + (30:ℕ) • three
def extra (n : ℕ) := if n = 1 then 20 else if n = 2 then 150 else 500
def stepAt (n : ℕ) (x : R) (X X' : Diff V) : Prop :=
  ∀ f, X' (x^n • f) = x^n • (X f - n • f)
def skipAt (n : ℕ) (x : R) (X X' : Diff V) : Prop :=
  ∀ f, X' (x^n • f) = x^n • X f

theorem mainMode (n : ℕ) (hn : n = 1 ∨ n = 2 ∨ n = 3)
    (x : R) (X X' : Diff V) (st : stepAt n x X X') (f : V) :
    free X' (hop n x X f) - hop n x X (free X f) + (10*n) • x^n • free X f =
    mix n x (hop 1 x X f) (hop 2 x X f) (hop 3 x X f) + extra n • x^n • f := by
  unfold stepAt at st
  simp only [free,hop,st,map_sub,map_add,map_nsmul]
  rcases hn with rfl|rfl|rfl <;> norm_num [mix,extra] <;> module

theorem farFree (n : ℕ) (x : R) (X X' Y : Diff V)
    (st : skipAt n x X X') (xy : ∀ f, Y (X f) = X (Y f)) (f : V) :
    free X' (hop n x Y f) - hop n x Y (free X f) = 0 := by
  unfold skipAt at st
  simp only [free,hop,st,map_sub,map_add,map_nsmul,xy]
  module

theorem farPole (n : ℕ) (r x : R) (X X' Y : Diff V)
    (st : skipAt n x X X') (xy : ∀ f, Y (X f) = X (Y f)) (y : inert Y r) (f : V) :
    pole r X' (hop n x Y f) - hop n x Y (pole r X f) = 0 := by
  unfold skipAt at st
  unfold inert at y
  simp only [pole,hop,st,map_sub,map_add,map_nsmul,xy,y]
  module

def factor (n : ℕ) (r x y : R) (p f : V) :=
  if n = 1 then ((50*r+50) • p - (20*r^2) • f) else
  if n = 2 then ((50*r*x+50*r*y+150*x+100*y) • p +
     (-20*r^2*x-20*r^2*y-20*r*x+20*y) • f) else
    ((50*r*x^2+50*r*x*y+50*r*y^2+250*x^2+200*x*y+150*y^2) • p +
     (-20*r^2*x^2-20*r^2*x*y-20*r^2*y^2-40*r*x^2-20*r*x*y+40*x*y+60*y^2) • f)

theorem nearPole (n : ℕ) (hn : n = 1 ∨ n = 2 ∨ n = 3)
    (r x y : R) (X Y Y' : Diff V)
    (xy : ∀ f, Y (X f) = X (Y f)) (xr : leftRule X r) (yr : rightRule Y r)
    (s : skipAt n x Y Y') (t : stepAt n y Y Y')
    (tr : r*(y-x) = y) (f : V) :
    (pole r Y' (hop n x X f) - hop n x X (pole r Y f)) +
    (pole r Y' (hop n y Y f) - hop n y Y (pole r Y f)) +
    (10*n) • x^n • pole r Y f =
    mix n x (hop 1 y Y f) (hop 2 y Y f) (hop 3 y Y f) := by
  unfold skipAt at s
  unfold stepAt at t
  unfold leftRule at xr
  unfold rightRule at yr
  have zero : (r*(y-x)-y) • factor n r x y (Y f) f = 0 := by rw [tr,sub_self,zero_smul]
  rw [← add_zero (mix _ _ _ _ _),← zero]
  simp only [pole,hop,s,t,map_sub,map_add,map_nsmul,xy,xr,yr]
  rcases hn with rfl|rfl|rfl <;> norm_num [mix,factor] <;> module


variable {I : Type} [Fintype I]
namespace Euler
variable (w w' : Euler I R V) (m : I → R)
def Z (n : ℕ) (f : V) := ∑ k, hop n (m k) (w.E k) f
def part (n : ℕ) (i k : I) (f : V) :=
  mix n (m i) (hop 1 (m k) (w.E k) f) (hop 2 (m k) (w.E k) f) (hop 3 (m k) (w.E k) f)

structure Shift (n : ℕ) : Prop where
  same : ∀ i, stepAt n (m i) (w.E i) (w'.E i)
  diff : ∀ i j, i ≠ j → skipAt n (m j) (w.E i) (w'.E i)
  ratio : w'.r = w.r
  coordinate : ∀ i j, i ≠ j → w.r i j * (m j - m i) = m j

variable {w w' m}
theorem freeChange {n : ℕ} (hn : n = 1 ∨ n = 2 ∨ n = 3) (s : w.Shift w' m n)
    (i : I) (f : V) :
    free (w'.E i) (w.Z m n f) - w.Z m n (free (w.E i) f) +
      (10*n) • (m i)^n • free (w.E i) f = w.part m n i i f + extra n • (m i)^n • f := by
  have h : free (w'.E i) (w.Z m n f) = ∑ j, free (w'.E i) (hop n (m j) (w.E j) f) := by
    simp only [free,Z,map_sum,smul_sum,sum_add_distrib,sum_sub_distrib]
  rw [h,Z,← sum_sub_distrib,sum_eq_single i]
  · exact mainMode _ hn _ _ _ (s.same i) _
  · intro j _ ne
    exact farFree _ _ _ _ _ (s.diff i j ne.symm) (w.commute j i) _
  · simp

theorem poleChange {n : ℕ} (hn : n = 1 ∨ n = 2 ∨ n = 3) (s : w.Shift w' m n)
    (i j : I) (hij : i ≠ j) (f : V) :
    w'.term i j (w.Z m n f) - w.Z m n (w.term i j f) +
      (10*n) • (m i)^n • w.term i j f = w.part m n i j f := by
  classical
  have h : w'.term i j (w.Z m n f) =
      ∑ k, pole (w.r i j) (w'.E j) (hop n (m k) (w.E k) f) := by
    simp only [term,pole,Z,s.ratio,map_sum,smul_sum,sum_sub_distrib]
  rw [h,Z,← sum_sub_distrib,← sum_erase_add _ _ (mem_univ i),sum_eq_single j,add_comm _ (_ - _)]
  · exact nearPole _ hn _ _ _ _ _ _ (w.commute j i) (w.left hij) (w.right hij)
      (s.diff j i hij.symm) (s.same j) (s.coordinate i j hij) _
  · intro k hk ne
    exact farPole _ _ _ _ _ _ (s.diff j k ne.symm) (w.commute k j)
      (w.other hij (mem_erase.mp hk).1 ne) _
  · simp [hij.symm]

theorem Zsum (w : Euler I R V) (m : I → R) (n : ℕ) (f : V) (g : I → V) (u : Finset I) :
    w.Z m n (f + ∑ i ∈ u, g i) = w.Z m n f + ∑ i ∈ u, w.Z m n (g i) := by
  simp only [Z,hop,map_add,map_sum,smul_add,smul_sum,sum_add_distrib,add_assoc]
  rw [sum_comm (s := u),sum_comm (s := u)]
  abel

theorem modes [DecidableEq I] {n : ℕ} (hn : n = 1 ∨ n = 2 ∨ n = 3) (s : w.Shift w' m n)
    (i : I) (f : V) :
    w'.scaledD i (w.Z m n f) - w.Z m n (w.scaledD i f) + (10*n) • (m i)^n • w.scaledD i f =
    mix n (m i) (w.Z m 1 f) (w.Z m 2 f) (w.Z m 3 f) + extra n • (m i)^n • f := by
  have h := sum_congr (s₁:=univ.erase i) rfl fun j hj =>
    poleChange hn s i j (mem_erase.mp hj).1.symm f
  rw [sum_add_distrib,sum_sub_distrib,← smul_sum,← smul_sum] at h
  have t : mix n (m i) (w.Z m 1 f) (w.Z m 2 f) (w.Z m 3 f) = ∑ j, w.part m n i j f := by
    unfold Z part mix
    split_ifs <;> simp only [sum_add_distrib,smul_sum]
  rw [t,← sum_erase_add _ (fun j => w.part m n i j f) (mem_univ i)]
  unfold scaledD
  rw [Zsum,smul_add (m i ^ n),smul_add (10*n)]
  rw [add_assoc (∑ j ∈ univ.erase i, w.part m n i j f),← freeChange hn s i f,← h]
  abel

end Euler
#print axioms mainMode
#print axioms nearPole
#print axioms Euler.modes
end Weyl
