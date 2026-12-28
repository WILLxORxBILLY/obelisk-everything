import Mathlib.Tactic.LinearCombination
import Obelisk
import Conjugate
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Group
namespace Conditions
open Obelisk.Transfer
open Obelisk.Grouping.Replies
variable {G : Type} [Group G]
def d (f : G → ℤ) (a x : G) := f (x*a) - f x
def One (f : G → ℤ) := ∀ a x y, d f a x = d f a y
def Two (f : G → ℤ) := ∀ a, One (d f a)
def Three (f : G → ℤ) := ∀ a, Two (d f a)
def gap (f : G → ℤ) (a b x : G) := f (x*a*b) - f (x*b*a)
theorem linear_swap {f : G → ℤ} (h : One f) (a b x : G) :
    f (x*a*b) = f (x*b*a) := by
  have e := h b (x*a) x
  have u := h a (x*b) x
  unfold d at *
  omega

theorem flat {f : G → ℤ} (h : Two f) (a b x y : G) :
    gap f a b x = gap f a b y := by
  have e := h b a x y
  have u := h a b x y
  unfold gap
  unfold d at *
  omega

theorem late {f : G → ℤ} (h : Two f) (a b x z : G) :
    f (x*a*b*z) - f (x*b*a*z) = gap f a b x := by
  have e := linear_swap (h z) a b x
  unfold gap
  unfold d at *
  omega

theorem move {f : G → ℤ} (h : Two f) (a b x : G) :
    d f (K a b) x = gap f a b x := by
  have e := late h a b x (a⁻¹*b⁻¹)
  rw [show x*a*b*(a⁻¹*b⁻¹)=x*K a b by unfold K; group,
      show x*b*a*(a⁻¹*b⁻¹)=x by group] at e
  exact e

theorem signed_transfer {I : Type} (f : I → G → ℤ) (h : ∀ i, Two (f i))
    (sep : ∀ x y, (∀ i, f i x = f i y) → x = y) (r : G) :
    Transfers (K (G := G)) 1 r := by
  apply transfers
  intro a b t
  change K a b * t = t * K a b
  apply sep
  intro i
  have l := late (h i) a b (1:G) (a⁻¹*b⁻¹*t)
  rw [show (1:G)*a*b*(a⁻¹*b⁻¹*t)=K a b*t by unfold K; group,
      show (1:G)*b*a*(a⁻¹*b⁻¹*t)=t by group, flat (h i) a b 1 t] at l
  have e := move (h i) a b t
  unfold d at e
  omega

theorem delta_swap {f : G → ℤ} (h : Three f) (a b : G) :
    One (gap f a b) := by
  intro z x y
  have e := h b a z x y
  have u := h a b z x y
  unfold d gap at *
  omega

theorem step {f : G → ℤ} (h : Three f) (a b x : G) :
    d f (K a b) (x*K a b) = d f (K a b) x := by
  let k := K a b
  have q : One (fun t => f (t*a*b*(a⁻¹*b⁻¹)) - f (t*b*a*(a⁻¹*b⁻¹))) := by
    intro z u v
    have L := flat (h (a⁻¹*b⁻¹)) a b (u*z) u
    have R := flat (h (a⁻¹*b⁻¹)) a b (v*z) v
    have H := delta_swap h a b z u v
    simp only [d,gap] at L R H ⊢
    omega
  have q' : One (d f k) := by
    have E : (fun t => f (t*a*b*(a⁻¹*b⁻¹)) - f (t*b*a*(a⁻¹*b⁻¹))) = d f k := by
      funext t
      unfold d k K
      rw [show t*a*b*(a⁻¹*b⁻¹)=t*(a*b*a⁻¹*b⁻¹) by group,
        show t*b*a*(a⁻¹*b⁻¹)=t by group]
    rwa [E] at q
  have e := linear_swap q' a b x
  have l := q' (a⁻¹*b⁻¹) (x*a*b) (x*b*a)
  change d f k (x*a*b*(a⁻¹*b⁻¹)) - d f k (x*a*b) =
    d f k (x*b*a*(a⁻¹*b⁻¹)) - d f k (x*b*a) at l
  rw [e,show x*b*a*(a⁻¹*b⁻¹)=x by group,
    show x*a*b*(a⁻¹*b⁻¹)=x*k by unfold k K; group] at l
  exact sub_left_inj.mp l

theorem lowerBound {f : G → ℤ} (pos : ∀ g, 0 ≤ f g) (k : G)
    (st : ∀ x, d f k (x*k) = d f k x) (x : G) : 0 ≤ d f k x := by
  by_contra! e
  have go (n : ℕ) : ∃ y, d f k y = d f k x ∧ f y + (n:ℤ) ≤ f x := by
    induction n with
    | zero => exact ⟨x,rfl,by simp⟩
    | succ n ih =>
      obtain ⟨y,hy,ly⟩ := ih
      refine ⟨y*k,(st y).trans hy,?_⟩
      unfold d at hy e
      omega
  obtain ⟨y,_,ly⟩ := go ((f x).toNat+1)
  have := pos y
  omega

theorem nonnegBlind {f : G → ℤ} (h : Three f) (pos : ∀ g, 0 ≤ f g) (a b x : G) :
    f (x*K a b) = f x := by
  have p := lowerBound pos _ (step h a b) x
  have q := lowerBound pos _ (step h b a) (x*K a b)
  unfold d at p q
  rw [show x*K a b*K b a=x by unfold K; group] at q
  omega

theorem nonnegSwap {f : G → ℤ} (h : Three f) (pos : ∀ g, 0 ≤ f g) (a b : G) :
    f (a*b) = f (b*a) := by
  have z := nonnegBlind h pos (a⁻¹) (b⁻¹) (b*a)
  rw [show b*a*K (a⁻¹) (b⁻¹)=a*b by unfold K; group] at z
  exact z

open Obelisk.Transfer.Shears
theorem signedC : Two (fun g : Form => g.c) := by
  intro x y a b
  simp only [d,mul_def]
  ring

theorem hiddenC : ¬ Three (fun g : Form => g.c^2) := by
  intro h
  have e := nonnegSwap h (fun x => sq_nonneg _) u v
  exact (by decide : (u*v).c^2 ≠ (v*u).c^2) e
theorem fourthC (a b c : Form) : One (d (d (d (fun g : Form => g.c^2) a) b) c) := by
  intro x y z
  simp only [d,mul_def]
  ring
#print axioms linear_swap
#print axioms flat
#print axioms late
#print axioms move
#print axioms signed_transfer
#print axioms delta_swap
#print axioms step
#print axioms lowerBound
#print axioms nonnegBlind
#print axioms nonnegSwap
#print axioms signedC
#print axioms hiddenC
#print axioms fourthC
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.Transfer.Witness.success

def skew (f : G → ℤ) (x y : G) := f (x*y) - f (y*x)
def tilt (f : G → ℤ) (x : G) := f x - f x⁻¹
theorem threeTerm {f : G → ℤ} (h : Two f) (x y z : G) :
    f (x*y*z) = f (x*y)+f (x*z)+f (y*z)-f x-f y-f z+f 1 := by
  have t := h z y x 1
  simp only [d, one_mul] at t
  omega
theorem bil {f : G → ℤ} (h : Two f) (x y z : G) :
    skew f (x*y) z = skew f x z + skew f y z := by
  unfold skew
  rw [← mul_assoc z,threeTerm h x y z,threeTerm h z x y]
  ring
theorem bil' {f : G → ℤ} (h : Two f) (x y z : G) :
    skew f z (x*y) = skew f z x + skew f z y := by
  have e := bil h x y z
  unfold skew at *
  omega
theorem tiltMul {f : G → ℤ} (h : Two f) (x y : G) :
    tilt f (x*y) = tilt f x + tilt f y + skew f x y := by
  have a := threeTerm h y⁻¹ y x
  have b := threeTerm h y⁻¹ x x⁻¹
  rw [inv_mul_cancel,one_mul] at a
  rw [mul_assoc, mul_inv_cancel,mul_one] at b
  unfold tilt skew
  rw [mul_inv_rev]
  omega

structure Rep (f : G → ℤ) (p q g : G) (r : Form) : Prop where
  row : ∀ t, skew f g t = r.a * skew f p t + r.b * skew f q t
  last : tilt f g = r.a * tilt f p + r.b * tilt f q +
    (2*r.c-r.a*r.b)*skew f p q

variable {f : G → ℤ} {p q g j : G} {r s : Form}
theorem Rep.product (h : Two f) (a : Rep f p q g r) (b : Rep f p q j s) :
    Rep f p q (g*j) (r*s) := by
  constructor
  · intro t
    rw [bil h,a.row,b.row,mul_def]
    ring
  · have e : skew f g j = (r.a*s.b-r.b*s.a)*skew f p q := by
      have ep : skew f p j = s.b*skew f p q := by
        have t := b.row p
        unfold skew at *
        linear_combination -t
      have eq : skew f q j = -s.a*skew f p q := by
        have t := b.row q
        unfold skew at *
        linear_combination -t
      rw [a.row,ep,eq]
      ring
    rw [tiltMul h,a.last,b.last,e,mul_def]
    ring
theorem Rep.reverse (h : Two f) (a : Rep f p q g r) : Rep f p q g⁻¹ r⁻¹ := by
  constructor
  · intro t
    have e := bil h g g⁻¹ t
    rw [mul_inv_cancel,show skew f 1 t=0 by simp [skew],a.row] at e
    rw [inv_def]
    simp only [neg_mul]
    omega
  · rw [inv_def,show tilt f g⁻¹ = -tilt f g by simp [tilt],a.last]
    ring
theorem Rep.unique (k : skew f p q ≠ 0) (a : Rep f p q g r) (b : Rep f p q g s) :
    r=s := by
  have i := (a.row q).symm.trans (b.row q)
  have j' := (a.row p).symm.trans (b.row p)
  rw [show skew f q q=0 by simp [skew], mul_zero,mul_zero,add_zero,add_zero] at i
  rw [show skew f p p=0 by simp [skew], mul_zero,mul_zero,zero_add,zero_add] at j'
  have ea := mul_right_cancel₀ k i
  have eb := mul_right_cancel₀ (show skew f q p ≠ 0 by unfold skew at *; omega) j'
  have l := (a.last).symm.trans b.last
  rw [ea,eb] at l
  have ec := mul_right_cancel₀ k (add_left_cancel l)
  cases r; cases s
  simp only at ea eb ec
  congr 1; omega

def Spans {T : Type} [Group T] (x y : T) := ∀ P : T → Prop,
  P x → P y → (∀ a b, P a → P b → P (a*b)) → (∀ a, P a → P a⁻¹) → ∀ a, P a

theorem forceQuotient (h : Two f) (k : skew f p q ≠ 0) (span : Spans p q) :
    ∃ m : G → Form, m p = u ∧ m q = v ∧ Function.Surjective m ∧
       ∀ x y, m (x*y) = m x * m y := by
  have a : Rep f p q p u := by constructor <;> simp [u]
  have b : Rep f p q q v := by constructor <;> simp [v]
  have ex : ∀ x, ∃ t, Rep f p q x t := by
    apply span (fun x => ∃ t, Rep f p q x t) ⟨_,a⟩ ⟨_,b⟩
    · rintro _ _ ⟨_,i⟩ ⟨_,j'⟩
      exact ⟨_,Rep.product h i j'⟩
    · rintro _ ⟨_,i⟩
      exact ⟨_,Rep.reverse h i⟩
  let m := fun x => Classical.choose (ex x)
  have w (x) : Rep f p q x (m x) := Classical.choose_spec (ex x)
  refine ⟨m,Rep.unique k (w p) a,Rep.unique k (w q) b,?_,fun x y =>
    Rep.unique k (w _) (Rep.product h (w x) (w y))⟩
  intro t
  apply Shears.closure (fun t => ∃ x, m x = t) ⟨p,Rep.unique k (w p) a⟩ ⟨q,Rep.unique k (w q) b⟩
  · rintro _ _ ⟨x,rfl⟩ ⟨y,rfl⟩
    exact ⟨x*y,Rep.unique k (w _) (Rep.product h (w x) (w y))⟩
  · rintro _ ⟨x,rfl⟩
    exact ⟨x⁻¹,Rep.unique k (w _) (Rep.reverse h (w x))⟩

#print axioms forceQuotient
theorem bridge (p q : G) (h : Spans p q) :
    (∃ f : G → ℤ, Two f ∧ f (p*q) ≠ f (q*p)) ↔
    (∃ m : G → Form, m p = u ∧ m q = v ∧ Function.Surjective m ∧
      ∀ x y, m (x*y) = m x * m y) := by
  constructor
  · rintro ⟨f,t,e⟩
    exact forceQuotient t (show skew f p q ≠ 0 from sub_ne_zero.mpr e) h
  · rintro ⟨m,e1,e2,_,mul⟩
    refine ⟨fun x => (m x).c, ?_, ?_⟩
    · intro a b x y
      simp only [d,mul]
      exact signedC (m a) (m b) (m x) (m y)
    · simp only [mul,e1,e2]
      decide

theorem threeRead (x y : Form) :
    (x.c = y.c ∧ (x*v).c=(y*v).c ∧ (u*x).c=(u*y).c) ↔ x=y := by
  constructor
  · cases x; cases y
    simp [mul_def,u,v]
    omega
  · rintro rfl; exact ⟨rfl,rfl,rfl⟩
theorem rightOnly (x y : Form) :
    (∀ t, (x*t).c=(y*t).c) ↔ (x.a=y.a ∧ x.c=y.c) := by
  constructor
  · intro h
    have e := h 1
    rw [mul_one,mul_one] at e
    have k := h v
    simp [mul_def,v] at k
    omega
  · rintro ⟨a,c⟩ t
    simp only [mul_def,a,c]

#print axioms threeTerm
#print axioms bil
#print axioms bil'
#print axioms tiltMul
#print axioms Rep.product
#print axioms Rep.reverse
#print axioms Rep.unique
#print axioms bridge
#print axioms threeRead
#print axioms rightOnly
end Conditions
