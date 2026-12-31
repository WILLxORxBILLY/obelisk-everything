import ManyQuestions
open Lean.Grind ManyQ
namespace Spin
set_option autoImplicit false
set_option linter.unusedSectionVars false
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R]
variable {δ ι σ : Type}

/-- Projection of a mix with a supplied sum-of-squares gap. The Gram table
is canonical up to scale, with exactly the old normalized leans. -/
theorem canonical [DecidableEq δ] [DecidableEq ι] (L : List δ) (hl : L.Nodup)
    (I : List ι) (hi : I.Nodup) (two : ∃ a b, a ∈ I ∧ b ∈ I ∧ a ≠ b)
    (Q : ι → (δ → R) → (δ → R)) (hq : Questions L I Q)
    (ss : List σ) (f : σ → δ → R) (gs : List R)
    (h : S gs (fun x => x*x) = whole L ss f * whole L ss f -
      S I (fun i => lean L Q ss f i * lean L Q ss f i)) :
    let t := whole L ss f
    let a := lean L Q ss f
    let F := mixT Q I t a
    let K := mixL L gs
    (0 ≤ t*t-S I (fun i => a i*a i)) ∧
    (∀ x y, x ∈ L → y ∈ L →
      S K (fun k => F k x * F k y) =
        2*t*(t*dl y x + S I (fun i => a i*mat Q i x y))) ∧
    (∀ i, i ∈ I → lean L Q K F i * t = a i * whole L K F) := by
  intro t a F K
  obtain ⟨ht,ha⟩ := ball_full L hl I Q hq hi two t a gs h
  constructor
  · have h0 := cone_many L I hi Q hq ss f
    dsimp [t,a]
    grind
  constructor
  · intro x y hx hy
    rw [show S K (fun k => F k x * F k y) = _ from dens_eq L hl I Q hq hi t a gs h x y hx hy]
    grind
  · intro i hmem
    dsimp [K,F]
    rw [ht,ha i hmem]
    grind

-- Recursively defined natural powers and slope = n b^(n-1).
def pw (x : R) : Nat → R | 0 => 1 | n+1 => x*pw x n
def slope (b : R) : Nat → R | 0 => 0 | n+1 => pw b n + b*slope b n

theorem nonneg (b : R) (hb : 0 ≤ b) (n : Nat) : 0 ≤ pw b n ∧ 0 ≤ slope b n := by
  induction n with
  | zero => simp only [pw,slope]; have := OrderedRing.zero_lt_one (R:=R); grind
  | succ n ih =>
    simp only [pw,slope]
    have h1 := OrderedRing.mul_nonneg hb ih.1
    have h2 := OrderedRing.mul_nonneg hb ih.2
    grind

theorem tangent (x b : R) (hx : 0 ≤ x) (hb : 0 ≤ b) (n : Nat) :
    pw b n + slope b n * (x-b) ≤ pw x n := by
  induction n with
  | zero => simp only [pw,slope]; grind
  | succ n ih =>
    have aux : 0 ≤ pw x n - (pw b n + slope b n * (x-b)) := by grind
    have a := OrderedRing.mul_nonneg hx aux
    have d := OrderedRing.mul_nonneg (nonneg b hb n).2 (sq_nn (x-b))
    simp only [pw,slope]
    grind

theorem moments (L : List ι) (p x : ι → R) (hp : ∀ i, i ∈ L → 0 ≤ p i)
    (hx : ∀ i, i ∈ L → 0 ≤ x i) (unit : S L p = 1) (n : Nat) :
    pw (S L fun i => p i * x i) n ≤ S L (fun i => p i * pw (x i) n) := by
  let b := S L (fun i => p i*x i)
  have hb : 0 ≤ b := S_nonneg L _ (fun i hi => OrderedRing.mul_nonneg (hp i hi) (hx i hi))
  have h := S_le L (fun i => (pw b n - slope b n*b)*p i + slope b n*(p i*x i))
      (fun i => p i * pw (x i) n) (by
        intro i hi
        have e := tangent (x i) b (hx i hi) hb n
        have d := OrderedRing.mul_nonneg (hp i hi)
            (show 0 ≤ pw (x i) n - (pw b n + slope b n * (x i - b)) by grind)
        grind)
  rw [S_add,S_mul,S_mul,unit] at h
  dsimp [b] at h
  grind

theorem superadd (b v : R) (hb : 0 ≤ b) (hv : 0 ≤ v) (n : Nat) :
    pw b (n+1) + pw v (n+1) ≤ pw (b+v) (n+1) := by
  induction n with
  | zero => simp only [pw]; grind
  | succ n ih =>
    have h1 := OrderedRing.mul_nonneg hb (nonneg v hv (n+1)).1
    have h2 := OrderedRing.mul_nonneg hv (nonneg b hb (n+1)).1
    have h3 := OrderedRing.mul_nonneg (show 0 ≤ b+v by grind)
      (show 0 ≤ pw (b+v) (n+1) - (pw b (n+1) + pw v (n+1)) by grind)
    simp only [pw] at h1 h2 h3 ⊢
    grind

/-- One entire coefficient of the conditional entropy bound.
Here B = ||b||², x = ||a||² and v is the conditional squared increment. -/
theorem coefficient (L : List ι) (p x : ι → R) (hp : ∀ i, i ∈ L → 0 ≤ p i)
    (hx : ∀ i, i ∈ L → 0 ≤ x i) (unit : S L p = 1) (B v : R)
    (hb : 0 ≤ B) (hv : 0 ≤ v) (h : S L (fun i => p i * x i) = B+v) (n : Nat) :
    pw v (n+1) ≤ pw (B+v) (n+1) - pw B (n+1) ∧
    pw (B+v) (n+1) - pw B (n+1) ≤ S L (fun i => p i * pw (x i) (n+1)) - pw B (n+1) := by
  have h1 := moments L p x hp hx unit (n+1)
  rw [h] at h1
  have h2 := superadd B v hb hv n
  grind
#print axioms canonical
#print axioms coefficient
end Spin

namespace Spin
open Lean.Grind
set_option autoImplicit false
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R]
/-- Final lower-bound step for the odd chirality price.
e = mean trace distance, M = number of axes, L = signal in target sector. -/
theorem sectorPrice (p q z w r M e L d : R)
    (hr : 0 ≤ r) (hu : r ≤ 1) (hm : 2 ≤ M) (hw : z-p ≤ w)
    (hs : M*L ≤ M*z - 2*w)
    (hd : q-z ≤ d) (hd' : z-q ≤ d)
    (ht : r*(q-L)+d ≤ 2*e) : r*(q-p) ≤ M*e := by
  have hz : (0:R) ≤ M := by have := OrderedRing.zero_lt_one (R:=R); grind
  have hd0 : 0 ≤ d := by grind
  have h1 := OrderedRing.mul_nonneg hz (show 0 ≤ 2*e-r*(q-L)-d by grind)
  have h2 := OrderedRing.mul_nonneg hr (show 0 ≤ M*z-2*(z-p)-M*L by grind)
  have h3 := OrderedRing.mul_nonneg (show 0 ≤ M-2 by grind)
    (OrderedRing.mul_nonneg hr (show 0 ≤ q-z+d by grind))
  have h4 := OrderedRing.mul_nonneg hd0
    (show 0 ≤ M-(M-2)*r by
      have := OrderedRing.mul_nonneg hz (show 0 ≤ 1-r by grind)
      grind)
  grind
#print axioms sectorPrice
end Spin
