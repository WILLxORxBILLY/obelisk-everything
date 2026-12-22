import Ceiling
open Finset Cube.Both
open scoped InnerProductSpace ComplexConjugate
noncomputable section
namespace Cube.Walk
variable {k : ℕ}
abbrev Cfg (k : ℕ) := Bits (Fin k)
abbrev Dir (k : ℕ) := X (Fin k)

lemma maskSign (w : Cfg k) (x : Dir k) : signZ (mask w x) = bit w x := by
  rcases bitSign w x with h|h <;> norm_num [mask,h,signZ]

lemma maskInjective (o : Odd (Fintype.card (Fin k))) : Function.Injective (mask (k := k)) := by
  intro x y e
  have h (w : Cfg k) : kernel w x = kernel w y := by
    have t (i) : bit x i = bit y i := by rw [← maskSign,e,maskSign]
    simp only [kernel,t]
  by_contra ne
  have a := deltaK o x y
  rw [ite_eq_right ne] at a
  have q : (∑ w, kernel x w * kernel w y) = (Fintype.card (Cfg k) : ℂ) := by
    simp only [kernelSym x,← h,kSq,sum_const,card_univ,nsmul_eq_mul,mul_one]
  rw [q] at a
  exact (Nat.cast_ne_zero.mpr Fintype.card_pos.ne' : (Fintype.card (Cfg k) : ℂ) ≠ 0) a

lemma starChange (w : Cfg k) (y i : Dir k) : bit (flip w y) i =
    (if y ∈ hood i then -1 else 1)*bit w i := by
  have h (j) : signZ (flip w y j) = (if j = y then -1 else 1) * signZ (w j) := by
    by_cases a : j=y
    · subst j; simp [flip,phaseBool]
    · simp [flip,a,Ne.symm a]
  simp only [bit,h,prod_mul_distrib,prod_ite_eq']

lemma maskChange (w : Cfg k) (y : Dir k) : mask (flip w y) = shift y (mask w) := by
  funext i
  have h := starChange w y i
  rw [← maskSign,← maskSign w] at h
  by_cases z : i ∈ hood y
  · rw [ite_eq_left (revH z)] at h
    rw [shift,ite_eq_left z]
    cases a : mask (flip w y) i <;> cases b : mask w i <;> norm_num [signZ,a,b] at h
    all_goals rfl
  · rw [ite_eq_right (show y ∉ hood i from fun t => z (revH t))] at h
    rw [shift,ite_eq_right z]
    cases a : mask (flip w y) i <;> cases b : mask w i <;> norm_num [signZ,a,b] at h
    all_goals rfl

def twist (w : Cfg k) := ∏ i, if w i then Complex.I else 1
lemma twistChange (w : Cfg k) (i : Dir k) :
    twist (flip w i) = Complex.I * signZ (w i) * twist w := by
  have h (j) : (if flip w i j then Complex.I else 1) =
      (if j=i then Complex.I * signZ (w i) else 1) * (if w j then Complex.I else 1) := by
    by_cases z : j=i
    · subst j; cases a : w i <;> simp [flip,signZ,a]
    · simp [flip,z,Ne.symm z]
  simp only [twist,h,prod_mul_distrib,Fintype.prod_ite_eq']
lemma twistUnit (w : Cfg k) : ‖twist w‖ = 1 := by
  rw [twist,norm_prod]
  exact prod_eq_one fun i _ => by split <;> simp

def wave (v : Ket (Fin k)) (x : Cfg k) := twist x * v (mask x)
def weight (b : Edge (Fin k) → ℂ) (y : Dir k) (x : Cfg k) :=
  ∑ j, b (y,j) * (-Complex.I) * signZ (x y) * bit x (flip y j)

lemma unchangedFlip (b : Edge (Fin k) → ℂ) (y : Dir k) (x : Cfg k) :
    weight b y (flip x y) = weight b y x := by
  refine sum_congr rfl fun j _ => ?_
  have e : y ∈ hood (flip y j) := revH (mem_image.mpr ⟨j,mem_univ _,rfl⟩)
  rw [starChange,ite_eq_left e,show flip x y y = !(x y) by simp [flip],phaseBool]; ring

lemma weightReal (b : Edge (Fin k) → ℂ) (h : ∀ e, conj (b e) = -b e)
    (y : Dir k) (x : Cfg k) : conj (weight b y x) = weight b y x := by
  rw [weight,map_sum]
  refine sum_congr rfl fun j _ => ?_
  rcases bitSign x (flip y j) with a|a <;> cases e : x y <;> simp [a,signZ,h]

theorem recurrence (b : Edge (Fin k) → ℂ) (u : Ket (Fin k)) (x : Cfg k) :
    wave (H b u) x = ∑ y, weight b y x * wave u (flip x y) := by
  let ev : Ket (Fin k) →ₗ[ℂ] ℂ := ⟨⟨fun v => v (mask x),fun _ _ => rfl⟩,fun _ _ => rfl⟩
  change twist x * ev (H b u) = _
  rw [H,LinearMap.sum_apply,map_sum,Fintype.sum_prod_type]
  simp only [mul_sum,weight,sum_mul,wave]
  refine sum_congr rfl fun y _ => sum_congr rfl fun j _ => ?_
  change twist x * (b (y,j) * (signZ (mask x (flip y j)) * u (shift y (mask x)))) = _
  rw [maskSign,maskChange,twistChange]
  have q := phaseSq (x y)
  linear_combination -b (y,j) * bit x (flip y j) * twist x * u (shift y (mask x)) * q +
    b (y,j) * (signZ (x y))^2 * bit x (flip y j) * twist x * u (shift y (mask x)) * Complex.I_sq

theorem extremalEquation (n : ℕ) (o : Odd (Fintype.card (Dim n))) :
    ∃ (b : Edge (Dim n) → ℂ) (z : ℂ) (f : Cfg (n+1) → ℂ),
      (∀ e, ‖b e‖ = 1) ∧ (∀ e, conj (b e) = -b e) ∧
      ‖z‖ = count (Dim n) * uniform n ∧ (∃ x, f x ≠ 0) ∧
      ∀ x, z * f x = ∑ y, weight b y x * f (flip x y) := by
  obtain ⟨v,hv⟩ := attained n
  obtain ⟨b,hb,h,z,hz,e⟩ := peakEigen n v hv
  refine ⟨b,z,wave v,hb,h,by rw [hz,total,hv.2],?_,?_⟩
  · by_contra! all
    have a : v = 0 := by
      ext w
      obtain ⟨t,rfl⟩ := (Finite.surjective_of_injective (maskInjective o)) w
      exact (mul_eq_zero.mp (all t)).resolve_left (norm_ne_zero_iff.mp (by rw [twistUnit];norm_num))
    have := hv.1
    simp [a] at this
  · intro x
    rw [← recurrence,e]
    simp [wave,mul_left_comm]
end Cube.Walk
