import Weyl
/- Weyl algebra in Euler coordinates, denominators cleared by 10.
This calculation acts on vectors, so the product rule cannot lose terms. -/
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 1800000
namespace Weyl
open Finset
variable {R V : Type} [CommRing R] [AddCommGroup V] [Module R V] [Module ℚ V]
abbrev Diff (V : Type) [AddCommGroup V] [Module ℚ V] := Module.End ℚ V
def free (X : Diff V) (f : V) := (25:ℕ) • X (X f) - (15:ℕ) • X f + (2:ℕ) • f
def pole (r : R) (Y : Diff V) (f : V) := (2:ℕ) • r • r • f - (10:ℕ) • r • Y f
def two (r : R) (X Y : Diff V) (f : V) := free X f + pole r Y f
def kernel (r : R) (f : V) := (20:ℕ) • (r • f - r • r • f)
def leftRule (X : Diff V) (r : R) : Prop :=
  ∀ f, X (r • f) = r • X f + (r • f - r • r • f)
def rightRule (X : Diff V) (r : R) : Prop :=
  ∀ f, X (r • f) = r • X f - (r • f - r • r • f)
def inert (X : Diff V) (r : R) : Prop :=
  ∀ f, X (r • f) = r • X f

theorem pairAction (X Y : Diff V) (r : R) (xy : ∀ f, Y (X f) = X (Y f))
    (xr : leftRule X r) (yr : rightRule Y r) (f : V) :
    two r X Y (two (1-r) Y X f) - two (1-r) Y X (two r X Y f) =
    kernel r (two r X Y f - two (1-r) Y X f) := by
  unfold leftRule at xr
  unfold rightRule at yr
  simp only [two,free,pole,kernel,sub_smul,one_smul,map_add,map_sub,map_nsmul,xr,yr,xy]
  module


theorem oneMore (X Y Z : Diff V) (r u v : R)
    (xz : ∀ f, Z (X f) = X (Z f)) (yz : ∀ f, Z (Y f) = Y (Z f))
    (xv : inert X v) (yu : inert Y u) (zr : inert Z r)
    (xu : leftRule X u) (yv : leftRule Y v) (zu : rightRule Z u) (zv : rightRule Z v)
    (tr : r*u-r*v+u*v-u = 0) (f : V) :
    (two r X Y (pole v Z f) - pole v Z (two r X Y f)) +
    (pole u Z (two (1-r) Y X f) - two (1-r) Y X (pole u Z f)) +
    (pole u Z (pole v Z f) - pole v Z (pole u Z f)) =
    kernel r (pole u Z f - pole v Z f) := by
  unfold inert at xv yu zr
  unfold leftRule at xu yv
  unfold rightRule at zu zv
  let err := (r*u-r*v+u*v-u) • ((40*r*u+40*r*v+40*u^2-40*u-40*v^2) • f +
    (100-200*r-100*u+100*v) • Z f)
  have zero : err = 0 := by unfold err; rw [tr,zero_smul]
  rw [← add_zero (kernel r _),← zero]
  simp only [err,two,free,pole,kernel,sub_smul,one_smul,map_add,map_sub,map_nsmul,
    xv,yu,zr,xu,yv,zu,zv,xz,yz]
  module

theorem disjoint (X Y : Diff V) (r u : R) (xy : ∀ f, Y (X f) = X (Y f))
    (xu : inert X u) (yr : inert Y r) (f : V) :
    pole r X (pole u Y f) - pole u Y (pole r X f) = 0 := by
  unfold inert at xu yr
  simp only [pole,map_sub,map_nsmul,xu,yr,xy]
  module

theorem twoSum {I : Type} (X Y : Diff V) (r : R) (s : Finset I) (g : I → V) (x : V) :
    two r X Y (x + ∑ i ∈ s, g i) = two r X Y x + ∑ i ∈ s, two r X Y (g i) := by
  simp only [two,free,pole,map_add,map_sum,smul_add,Finset.smul_sum,
    sum_add_distrib,sum_sub_distrib]
  abel

theorem poleSum {I : Type} (X : Diff V) (r : R) (s : Finset I) (g : I → V) (x : V) :
    pole r X (x + ∑ i ∈ s, g i) = pole r X x + ∑ i ∈ s, pole r X (g i) := by
  simp only [pole,map_add,map_sum,smul_add,Finset.smul_sum,sum_sub_distrib]
  abel

variable {I : Type} [DecidableEq I]

structure Euler (I R V : Type) [CommRing R] [AddCommGroup V] [Module R V] [Module ℚ V] where
  E : I → Diff V
  r : I → I → R
  commute : ∀ i j f, E i (E j f) = E j (E i f)
  flip : ∀ {i j}, i ≠ j → r j i = 1 - r i j
  triangle : ∀ {i j k}, i ≠ j → i ≠ k → j ≠ k →
    r i j*r i k - r i j*r j k + r i k*r j k - r i k = 0
  left : ∀ {i j}, i ≠ j → leftRule (E i) (r i j)
  right : ∀ {i j}, i ≠ j → rightRule (E j) (r i j)
  other : ∀ {i j k}, i ≠ j → k ≠ i → k ≠ j → inert (E k) (r i j)

namespace Euler
variable (w : Euler I R V)
def term (i k : I) := pole (w.r i k) (w.E k)
def withSites (i j : I) (s : Finset I) (f : V) :=
  two (w.r i j) (w.E i) (w.E j) f + ∑ k ∈ s, w.term i k f

omit [DecidableEq I] in
theorem splitAction (i j : I) (s : Finset I) (f : V) :
    w.withSites i j s (w.withSites j i s f) =
    two (w.r i j) (w.E i) (w.E j) (two (w.r j i) (w.E j) (w.E i) f) +
    (∑ k ∈ s, two (w.r i j) (w.E i) (w.E j) (w.term j k f)) +
    (∑ k ∈ s, w.term i k (two (w.r j i) (w.E j) (w.E i) f)) +
    ∑ k ∈ s, ∑ l ∈ s, w.term i k (w.term j l f) := by
  simp only [withSites,term,twoSum,poleSum,sum_add_distrib,add_assoc]

omit [DecidableEq I] in
theorem sitesBracket (i j : I) (ne : i ≠ j) (s : Finset I) (hi : i ∉ s) (hj : j ∉ s)
    (f : V) :
    w.withSites i j s (w.withSites j i s f) - w.withSites j i s (w.withSites i j s f) =
    kernel (w.r i j) (w.withSites i j s f - w.withSites j i s f) := by
  have ik (k : I) (h : k ∈ s) : i ≠ k := fun e => hi (e.symm ▸ h)
  have jk (k : I) (h : k ∈ s) : j ≠ k := fun e => hj (e.symm ▸ h)
  have diag :
      (∑ k ∈ s, ∑ l ∈ s, w.term i k (w.term j l f)) -
      (∑ l ∈ s, ∑ k ∈ s, w.term j l (w.term i k f)) =
      ∑ k ∈ s, (w.term i k (w.term j k f) - w.term j k (w.term i k f)) := by
    rw [sum_comm (f := fun l k => w.term j l (w.term i k f)),← sum_sub_distrib]
    apply sum_congr rfl
    intro k hk
    rw [← sum_sub_distrib,sum_eq_single k]
    · intro l hl lk
      exact disjoint _ _ _ _ (w.commute l k) (w.other (jk l hl) (jk k hk).symm lk.symm)
        (w.other (ik k hk) (ik l hl).symm lk) f
    · exact fun a => (a hk).elim
  have base := pairAction (w.E i) (w.E j) (w.r i j) (w.commute j i) (w.left ne) (w.right ne) f
  rw [← w.flip ne] at base
  have h := sum_congr (s₁:=s) rfl fun k hk =>
    oneMore (w.E i) (w.E j) (w.E k) (w.r i j) (w.r i k) (w.r j k)
      (w.commute k i) (w.commute k j) (w.other (jk k hk) ne (ik k hk))
      (w.other (ik k hk) ne.symm (jk k hk)) (w.other ne (ik k hk).symm (jk k hk).symm)
      (w.left (ik k hk)) (w.left (jk k hk)) (w.right (ik k hk)) (w.right (jk k hk))
      (w.triangle ne (ik k hk) (jk k hk)) f
  rw [← w.flip ne] at h
  rw [splitAction,splitAction]
  have hh := congrArg₂ (· + ·) base h
  simp only [sum_add_distrib,sum_sub_distrib,kernel,smul_sub] at hh
  unfold withSites kernel
  unfold term at diag ⊢
  rw [sum_sub_distrib] at diag
  simp only [smul_add,smul_sub,smul_sum]
  suffices combine : ∀ a b c d e g : V, c = d → e = g →
      a-b = (c-d)+(e-g) → a = b by
    apply combine _ _ _ _ _ _ hh diag
    abel
  intro a b c d e g h1 h2 h3
  rw [h1,h2,sub_self,sub_self,add_zero] at h3
  exact sub_eq_zero.mp h3


variable [Fintype I]
def scaledD (i : I) (f : V) := free (w.E i) f + ∑ k ∈ univ.erase i, w.term i k f

theorem regroup (i j : I) (h : j ≠ i) :
    w.scaledD i = w.withSites i j ((univ.erase i).erase j) := by
  funext x
  unfold scaledD withSites two
  rw [← sum_erase_add _ _ (show j ∈ (univ : Finset I).erase i by simp [h])]
  unfold term
  abel

theorem actual (i j : I) (ne : i ≠ j) (f : V) :
    w.scaledD i (w.scaledD j f) - w.scaledD j (w.scaledD i f) =
      kernel (w.r i j) (w.scaledD i f - w.scaledD j f) := by
  rw [w.regroup i j ne.symm,w.regroup j i ne,show ((univ : Finset I).erase j).erase i = (univ.erase i).erase j from erase_right_comm]
  exact w.sitesBracket _ _ ne _ (by simp) (by simp) _
end Euler

#print axioms pairAction
#print axioms oneMore
#print axioms disjoint
#print axioms Euler.actual
end Weyl
