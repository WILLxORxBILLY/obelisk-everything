import EulerWeyl
/- 25 X_j^3 H_j. The mixed commutator acts on the same series space. -/
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 5000000
namespace Weyl
open Finset
variable {R V : Type} [CommRing R] [AddCommGroup V] [Module R V] [Module ℚ V]
def third (r : R) (Y Z : Diff V) (f : V) :=
  (25:ℕ) • r • Z (Y f) - (5:ℕ) • r • r • Y f -
  (2:ℕ) • r • r • r • f + (5:ℕ) • (r • Z f + r • r • Z f)
def thirdPair (s : R) (Y X : Diff V) (f : V) := third s Y X f - free Y f
def mixRhs (r s : R) (Y : Diff V) (a b c : V) :=
  (30:ℕ) • (r • r • c - r • c) +
  (50:ℕ) • (s • s • Y a - s • Y a) +
  (20:ℕ) • s • s • s • a - (10:ℕ) • (s • a + s • s • a) -
  (30:ℕ) • r • r • s • b

theorem mixPair (X Y : Diff V) (r : R) (xy : ∀ f, Y (X f) = X (Y f))
    (xr : leftRule X r) (yr : rightRule Y r) (f : V) :
    two r X Y (thirdPair (1-r) Y X f) - thirdPair (1-r) Y X (two r X Y f) =
    mixRhs r (1-r) Y (two r X Y f) (two (1-r) Y X f) (thirdPair (1-r) Y X f) := by
  unfold leftRule at xr
  unfold rightRule at yr
  simp only [mixRhs,thirdPair,third,two,free,pole,sub_smul,one_smul,map_add,map_sub,map_nsmul,xr,yr,xy]
  module

theorem mixOne (X Y Z : Diff V) (r u v : R)
    (xy : ∀ f, Y (X f) = X (Y f)) (xz : ∀ f, Z (X f) = X (Z f)) (yz : ∀ f, Z (Y f) = Y (Z f))
    (yr : rightRule Y r) (xv : inert X v) (yu : inert Y u) (zr : inert Z r)
    (xu : leftRule X u) (yv : leftRule Y v) (zu : rightRule Z u) (zv : rightRule Z v)
    (tr : r*u-r*v+u*v-u = 0) (f : V) :
    (two r X Y (third v Y Z f) - third v Y Z (two r X Y f)) +
    (pole u Z (thirdPair (1-r) Y X f) - thirdPair (1-r) Y X (pole u Z f)) +
    (pole u Z (third v Y Z f) - third v Y Z (pole u Z f)) =
    mixRhs r (1-r) Y (pole u Z f) (pole v Z f) (third v Y Z f) := by
  unfold inert at xv yu zr
  unfold leftRule at xu yv
  unfold rightRule at yr zu zv
  let err := (r*u-r*v+u*v-u) •
    ((40*r^2*u + 40*r^2*v + 20*r*u^2 - 20*r*u*v - 80*r*u - 60*r*v^2 - 40*r*v -
      20*u^2*v - 40*u^2 + 20*u*v + 40*u + 60*v^3) • f +
     (500*r + 250*u - 250*v - 250) • Y (Z f) +
     (100*u + 100*v^2 - 100*r*u - 100*r*v - 100*u^2) • Y f +
     (150*r*v + 350*r + 50*u*v + 100*u - 100*v^2 - 100*v - 100 - 200*r^2 - 50*r*u) • Z f)
  have zero : err = 0 := by unfold err; rw [tr,zero_smul]
  rw [← add_zero (mixRhs _ _ _ _ _ _),← zero]
  simp only [err,mixRhs,thirdPair,third,two,free,pole,sub_smul,one_smul,map_add,map_sub,map_nsmul,
    yr,xv,yu,zr,xu,yv,zu,zv,xz,yz,xy]
  module

theorem mixDisjoint (X Y Z : Diff V) (r u : R)
    (xy : ∀ f, Y (X f) = X (Y f)) (xz : ∀ f, Z (X f) = X (Z f))
    (xu : inert X u) (yr : inert Y r) (zr : inert Z r) (f : V) :
    pole r X (third u Y Z f) - third u Y Z (pole r X f) = 0 := by
  unfold inert at xu yr zr
  simp only [pole,third,map_sub,map_add,map_nsmul,xu,yr,zr,xy,xz]
  module

variable {I : Type}
theorem thirdSum (Y Z : Diff V) (r : R) (s : Finset I) (g : I → V) (x : V) :
    third r Y Z (x + ∑ i ∈ s, g i) = third r Y Z x + ∑ i ∈ s, third r Y Z (g i) := by
  simp only [third,map_add,map_sum,smul_add,Finset.smul_sum,sum_add_distrib,sum_sub_distrib]
  abel

theorem thirdPSum (Y Z : Diff V) (r : R) (s : Finset I) (g : I → V) (x : V) :
    thirdPair r Y Z (x + ∑ i ∈ s, g i) =
      thirdPair r Y Z x + ∑ i ∈ s, thirdPair r Y Z (g i) := by
  simp only [thirdPair,thirdSum,free,map_add,map_sum,smul_add,Finset.smul_sum,
    sum_add_distrib,sum_sub_distrib]
  abel

namespace Euler
variable (w : Euler I R V)
def auxH (j k : I) := third (w.r j k) (w.E j) (w.E k)
def sitesH (j i : I) (s : Finset I) (f : V) :=
  thirdPair (w.r j i) (w.E j) (w.E i) f + ∑ k ∈ s, w.auxH j k f
theorem sitesMixed (i j : I) (ne : i ≠ j) (s : Finset I) (hi : i ∉ s) (hj : j ∉ s)
    (f : V) :
    w.withSites i j s (w.sitesH j i s f) - w.sitesH j i s (w.withSites i j s f) =
    mixRhs (w.r i j) (w.r j i) (w.E j)
      (w.withSites i j s f) (w.withSites j i s f) (w.sitesH j i s f) := by
  have ik (k : I) (h : k ∈ s) : i ≠ k := fun e => hi (e.symm ▸ h)
  have jk (k : I) (h : k ∈ s) : j ≠ k := fun e => hj (e.symm ▸ h)
  have diag :
      (∑ k ∈ s, ∑ l ∈ s, w.term i k (w.auxH j l f)) -
      (∑ l ∈ s, ∑ k ∈ s, w.auxH j l (w.term i k f)) =
      ∑ k ∈ s, (w.term i k (w.auxH j k f) - w.auxH j k (w.term i k f)) := by
    rw [sum_comm (f := fun l k => w.auxH j l (w.term i k f)),← sum_sub_distrib]
    apply sum_congr rfl
    intro k hk
    rw [← sum_sub_distrib,sum_eq_single k]
    · intro l hl lk
      exact mixDisjoint _ _ _ _ _ (w.commute j k) (w.commute l k)
        (w.other (jk l hl) (jk k hk).symm lk.symm) (w.other (ik k hk) ne.symm (jk k hk))
        (w.other (ik k hk) (ik l hl).symm lk) f
    · exact fun a => (a hk).elim
  have base := mixPair (w.E i) (w.E j) (w.r i j) (w.commute j i) (w.left ne) (w.right ne) f
  rw [← w.flip ne] at base
  have h := sum_congr (s₁:=s) rfl fun k hk =>
    mixOne (w.E i) (w.E j) (w.E k) (w.r i j) (w.r i k) (w.r j k)
      (w.commute j i) (w.commute k i) (w.commute k j) (w.right ne)
      (w.other (jk k hk) ne (ik k hk)) (w.other (ik k hk) ne.symm (jk k hk))
      (w.other ne (ik k hk).symm (jk k hk).symm)
      (w.left (ik k hk)) (w.left (jk k hk)) (w.right (ik k hk)) (w.right (jk k hk))
      (w.triangle ne (ik k hk) (jk k hk)) f
  rw [← w.flip ne] at h
  have hh := congrArg₂ (· + ·) base h
  simp only [mixRhs,smul_add,smul_sub,sum_add_distrib,sum_sub_distrib] at hh
  unfold withSites sitesH mixRhs
  unfold term auxH at diag ⊢
  rw [sum_sub_distrib] at diag
  simp only [thirdPSum,twoSum,poleSum,thirdSum,sum_add_distrib,smul_add,smul_sub,smul_sum,
    map_add,map_sum]
  suffices combine : ∀ a b c d e g : V, c = d → e = g →
      a-b = (c-d)+(e-g) → a = b by
    apply combine _ _ _ _ _ _ hh diag
    abel
  intro a b c d e g h1 h2 h3
  rw [h1,h2,sub_self,sub_self,add_zero] at h3
  exact sub_eq_zero.mp h3

variable [DecidableEq I] [Fintype I]
def scaledH (j : I) (f : V) := (∑ k ∈ univ.erase j, w.auxH j k f) - free (w.E j) f

theorem regroupH (j i : I) (h : i ≠ j) :
    w.scaledH j = w.sitesH j i ((univ.erase j).erase i) := by
  funext x
  unfold scaledH sitesH thirdPair
  rw [← sum_erase_add _ _ (show i ∈ (univ : Finset I).erase j by simp [h])]
  unfold auxH
  abel

theorem mixed (i j : I) (ne : i ≠ j) (f : V) :
    w.scaledD i (w.scaledH j f) - w.scaledH j (w.scaledD i f) =
    mixRhs (w.r i j) (w.r j i) (w.E j) (w.scaledD i f) (w.scaledD j f) (w.scaledH j f) := by
  rw [w.regroup i j ne.symm,w.regroup j i ne,w.regroupH j i ne,
    show ((univ : Finset I).erase j).erase i = (univ.erase i).erase j from erase_right_comm]
  exact w.sitesMixed _ _ ne _ (by simp) (by simp) _
end Euler

#print axioms mixPair
#print axioms mixOne
#print axioms mixDisjoint
#print axioms Euler.mixed
end Weyl
