import Obelisk
import ObeliskV6.Analysis.Record.Born
-- BEGIN unmodified 01a26d68/purity/Reduction.lean
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
A real binary response as a function of signed time. No operator, complex
amplitudes, continuity, or probability interpretation is assumed here.
The result concerns a fixed preparation, one family of continuations,
and one binary test. Clock selection and physical implementation are separate.
-/
namespace ExchangeReduction
noncomputable section

variable (c : ℝ → ℝ) (a : ℝ)

/-- A certain initial answer, a balanced tick and invariance under reversal. -/
structure Calibration : Prop where
  init : c 0 = 1
  tick : c a = 0
  rev : ∀ x, c (-x) = c x

/-- Every translate lies in the span of two specific translates.
Under Calibration these two are linearly independent. -/
def Two : Prop :=
  ∀ y, ∃ u v : ℝ, ∀ x, c (x-y) = u*c x + v*c (x-a)

/-- The classical d'Alembert cosine equation. -/
def Law : Prop :=
  ∀ x y, c (x+y) + c (x-y) = 2*c x*c y

def Pairing : Prop :=
  ∀ x y, c (x-y) = c x*c y + c (x-a)*c (y-a)

theorem independent (h : Calibration c a) (u v : ℝ)
    (rel : ∀ x, u*c x + v*c (x-a) = 0) : u = 0 ∧ v = 0 := by
  constructor
  · simpa [h.init, h.rev, h.tick] using rel 0
  · simpa [h.init, h.tick] using rel a

theorem coordinates (h : Calibration c a) : Two c a ↔ Pairing c a := by
  constructor
  · intro two x y
    obtain ⟨u,v,eq⟩ := two y
    have hu : c y = u := by simpa [h.init, h.rev, h.tick] using eq 0
    have hv : c (y-a) = v := by
      have r := eq a
      rw [show a-y = -(y-a) by ring, h.rev] at r
      simpa [h.init,h.tick] using r
    rw [eq x, hu, hv]
    ring
  · intro p y
    refine ⟨c y, c (y-a), fun x => ?_⟩
    rw [p x y]
    ring

/-- Two translates force the cosine equation. The half-shift is used
only to rule out an even second coordinate. -/
theorem to_law (h : Calibration c a) (two : Two c a) : Law c := by
  have p := (coordinates c a h).mp two
  have half : c (a/2-a) = c (a/2) := by
    rw [show a/2-a = -(a/2) by ring, h.rev]
  have unit := p (a/2) (a/2)
  rw [sub_self,h.init,half] at unit
  have hn : c (a/2) ≠ 0 := by intro e; rw [e] at unit; norm_num at unit
  have odd (y : ℝ) : c (-y-a) = -c (y-a) := by
    have u := p (a/2) (-y)
    have v := p (a/2+y) (a/2)
    rw [sub_neg_eq_add,h.rev,half] at u
    rw [show a/2+y-a/2 = y by ring,show a/2+y-a = -(a/2-y) by ring,h.rev,half] at v
    have w := p (a/2) y
    rw [half] at w
    have id : c (a/2)^2 * (c (-y-a) + c (y-a)) = 0 := by
      rw [u,w] at v
      linear_combination -v + c y * unit
    have z := (mul_eq_zero.mp id).resolve_left (pow_ne_zero 2 hn)
    linarith
  intro x y
  have u := p x (-y)
  rw [sub_neg_eq_add,h.rev,odd] at u
  rw [u,p x y]
  ring

theorem shift (h : Calibration c a) (f : Law c) (x : ℝ) :
    c (x+a) = -c (x-a) := by
  have u := f x a
  rw [h.tick] at u
  linarith

theorem comp (h : Calibration c a) (f : Law c) (x y : ℝ) :
    c (x+y) = c x*c y - c (x-a)*c (y-a) ∧
    c (x+y-a) = c (x-a)*c y + c x*c (y-a) := by
  have twice (t : ℝ) : c (t-a-a) = -c t := by
    have d := shift c a h f (t-a)
    rw [sub_add_cancel] at d
    linarith
  have add (r s : ℝ) : c (r+s) = c r*c s - c (r-a)*c (s-a) := by
    have u := f (r-a) (s-a)
    rw [show r-a+(s-a) = r+s-a-a by ring, twice, show r-a-(s-a) = r-s by ring] at u
    linarith [f r s]
  refine ⟨add x y, ?_⟩
  rw [show x+y-a = x+(y-a) by ring, add x (y-a), twice]
  ring

theorem reduction (h : Calibration c a) : Two c a ↔ Law c := by
  refine ⟨to_law c a h, fun f => (coordinates c a h).mpr ?_⟩
  intro x y
  linarith [f x y, (comp c a h f x y).1]

theorem circle (h : Calibration c a) (f : Law c) (x : ℝ) :
    c x ^ 2 + c (x-a) ^ 2 = 1 := by
  have p := (coordinates c a h).mp ((reduction c a h).mpr f) x x
  rw [sub_self,h.init] at p
  linarith

theorem future (h : Calibration c a) (f : Law c) (x y : ℝ) :
    (∀ t, c (x+t) = c (y+t)) ↔ (c x = c y ∧ c (x+a) = c (y+a)) := by
  constructor
  · intro u
    exact ⟨by simpa using u 0, u a⟩
  · rintro ⟨u,v⟩ t
    rw [shift c a h f, shift c a h f, neg_inj] at v
    rw [(comp c a h f x t).1,(comp c a h f y t).1,u,v]

theorem now_insufficient (h : Calibration c a) (f : Law c) :
    c a = c (-a) ∧ c (a+a) ≠ c (-a+a) := by
  rw [h.rev, shift c a h f, sub_self, neg_add_cancel, h.init]
  norm_num

theorem half (h : Calibration c a) (f : Law c) : 2*c (a/2)^2 = 1 := by
  have u := f (a/2) (a/2)
  rw [add_halves, h.tick, sub_self, h.init] at u
  linarith

/-- Forgetting whether one runs the second interval forward or backward
has the same return fraction as agreement in two independent binary runs. -/
def Agreement (p : ℝ → ℝ) : Prop := ∀ x y,
    (p (x+y) + p (x-y))/2 = p x*p y + (1-p x)*(1-p y)

theorem agreement :
    Agreement (fun x => (1+c x)/2) ↔ Law c := by
  unfold Agreement Law
  constructor <;> intro h x y <;> linarith [h x y]

/-- The scalar rule alone and c(0)=1 imply time reversal. -/
theorem reversal (init : c 0 = 1) (f : Law c) (x : ℝ) : c (-x) = c x := by
  have e := f 0 x
  rw [zero_add, zero_sub, init] at e
  linarith

/-- A real amplitude pair. In the complex convention the column is
(u, i v); both coordinates are read from the response at half time. -/
def amp (t : ℝ) := (c (t/2), c (t/2-a))

def product (r s : ℝ × ℝ) :=
    (r.1*s.1 - r.2*s.2, r.2*s.1 + r.1*s.2)

theorem lift_composes (h : Calibration c a) (f : Law c) (x y : ℝ) :
    amp c a (x+y) = product (amp c a x) (amp c a y) := by
  unfold amp product
  rw [add_div]
  exact Prod.ext (comp c a h f (x/2) (y/2)).1 (comp c a h f (x/2) (y/2)).2

theorem squared_readout (h : Calibration c a) (f : Law c) (t : ℝ) :
    (amp c a t).1 ^ 2 = (1 + c t)/2 ∧
    (amp c a t).2 ^ 2 = (1 - c t)/2 := by
  have u := f (t/2) (t/2)
  rw [add_halves, sub_self, h.init] at u
  change c (t/2)^2 = _ ∧ c (t/2-a)^2 = _
  constructor <;> linarith [circle c a h f (t/2)]

/-- Form of the autonomous evolution assuming differentiability
of the two real coordinates at zero, without specifying their rates. -/
theorem generator (h : Calibration c a) (f : Law c)
    {v w : ℝ} (dc : HasDerivAt c v 0)
    (ds : HasDerivAt (fun t => c (t-a)) w 0) (t : ℝ) :
    v = 0 ∧
    HasDerivAt (fun x => (amp c a x).1) (-(w/2)*(amp c a t).2) t ∧
    HasDerivAt (fun x => (amp c a x).2) ((w/2)*(amp c a t).1) t := by
  have dv : v = 0 := by
    have hneg : HasDerivAt (fun x => c (-x)) (-v) 0 := by
      have n : HasDerivAt (fun x : ℝ => -x) (-1) 0 := (hasDerivAt_id' (0:ℝ)).neg
      have r := dc.comp_of_eq (0:ℝ) n (neg_zero.symm)
      rw [mul_neg_one] at r
      exact r
    rw [show (fun x => c (-x)) = c from funext h.rev] at hneg
    linarith [dc.unique hneg]
  subst v
  have lin : HasDerivAt (fun x : ℝ => x/2 - t/2) (1/2) t :=
    ((hasDerivAt_id' t).div_const 2).sub_const (t/2)
  have co := dc.comp_of_eq t lin (sub_self _).symm
  have si := ds.comp_of_eq t lin (sub_self _).symm
  refine ⟨rfl, ?_, ?_⟩
  · convert (co.const_mul (c (t/2))).sub (si.const_mul (c (t/2-a))) using 1
    · funext x
      change c (x/2) = c (t/2)*c (x/2-t/2) - c (t/2-a)*c (x/2-t/2-a)
      rw [← (comp c a h f _ _).1]
      ring_nf
    · change -(w/2)*c (t/2-a) = _
      ring
  · convert (co.const_mul (c (t/2-a))).add (si.const_mul (c (t/2))) using 1
    · funext x
      change c (x/2-a) = c (t/2-a)*c (x/2-t/2) + c (t/2)*c (x/2-t/2-a)
      rw [← (comp c a h f _ _).2]
      ring_nf
    · change w/2*c (t/2) = _
      ring

/-- A concrete solution, with the balanced tick at pi/2. -/
theorem example_cos : Calibration Real.cos (Real.pi/2) ∧ Law Real.cos := by
  refine ⟨⟨Real.cos_zero, Real.cos_pi_div_two, Real.cos_neg⟩, ?_⟩
  intro x y
  rw [Real.cos_add, Real.cos_sub]
  ring

theorem antisymmetry (h : Calibration c a) (f : Law c) (x : ℝ) :
    c (x+2*a) = -c x := by
  rw [show x+2*a=x+a+a by ring, shift c a h f (x+a), add_sub_cancel_right]

/-- Cubing preserves reversal, the calibration and every whole tick.
It destroys the scalar law, as witnessed by the half-tick alone. -/
theorem rival (h : Calibration c a) (f : Law c) :
    Calibration (fun x => (c x)^3) a ∧
    (∀ x, c (x+2*a)^3 = -(c x)^3) ∧
    ¬ Two (fun x => (c x)^3) a := by
  have cal : Calibration (fun x => (c x)^3) a := by
    constructor
    · simp [h.init]
    · simp [h.tick]
    · intro x
      rw [h.rev]
  refine ⟨cal, ?_, ?_⟩
  · intro x
    rw [antisymmetry c a h f]
    ring
  · intro two
    have one := half c a h f
    have three := half _ a cal (to_law _ a cal two)
    change 2*(c (a/2)^3)^2 = 1 at three
    have aux : (2*c (a/2)^2)^3 = 1 := by rw [one]; norm_num
    linarith

end
end ExchangeReduction
#print axioms ExchangeReduction.independent
#print axioms ExchangeReduction.coordinates
#print axioms ExchangeReduction.reduction
#print axioms ExchangeReduction.comp
#print axioms ExchangeReduction.circle
#print axioms ExchangeReduction.future
#print axioms ExchangeReduction.now_insufficient
#print axioms ExchangeReduction.half
#print axioms ExchangeReduction.agreement
#print axioms ExchangeReduction.reversal
#print axioms ExchangeReduction.lift_composes
#print axioms ExchangeReduction.squared_readout
#print axioms ExchangeReduction.generator
#print axioms ExchangeReduction.example_cos
#print axioms ExchangeReduction.antisymmetry
#print axioms ExchangeReduction.rival
#print axioms ExchangeReduction.to_law
#print axioms ExchangeReduction.shift
-- END Reduction.lean
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Pooled.overlap
namespace Tie
open ExchangeReduction
noncomputable section

/-- Boundedness alone rules out repeated doubling of any positive excess. -/
theorem amplify {X : Type} (D : X → ℝ) (K ε : ℝ) (bd : ∀ x, D x ≤ K)
    (step : ∀ x, ∃ r, 2*D x - ε ≤ D r) (x : X) : D x ≤ ε := by
  by_contra! bad
  have inc (n : ℕ) : ∃ r, D x + n * (D x - ε) ≤ D r := by
    induction n with
    | zero => exact ⟨x,by simp⟩
    | succ n ih =>
      obtain ⟨y,hy⟩ := ih
      obtain ⟨r,hr⟩ := step y
      refine ⟨r,?_⟩
      push_cast
      nlinarith [mul_nonneg (Nat.cast_nonneg (α := ℝ) n) (sub_nonneg.mpr bad.le)]
  obtain ⟨n,hn⟩ := exists_nat_gt ((K-D x)/(D x-ε))
  obtain ⟨r,hr⟩ := inc n
  linarith [(div_lt_iff₀ (sub_pos.mpr bad)).mp hn, bd r]

/-- These are the only binary ingredients for the two-column comparison. -/
def available {X : Type} (u : X → ℝ) :=
  ∀ x, ∃ b : ℝ, ∃ r, (b = 1 ∨ b = -1) ∧ 2*u x = b + u r

def respected {X : Type} (u v : X → ℝ) (k ε : ℝ) :=
  ∀ x b r, (b = 1 ∨ b = -1) → 2*u x = b + u r → |2*v x - (b*k + v r)| ≤ ε

theorem force {X : Type} (u v : X → ℝ) (k ε K : ℝ)
    (bd : ∀ x, |v x - u x*k| ≤ K) (avail : available u)
    (test : respected u v k ε) (x : X) : |v x-u x*k| ≤ ε := by
  apply amplify (fun t => |v t-u t*k|) K ε bd _ x
  intro t
  obtain ⟨b,r,hb,eq⟩ := avail t
  refine ⟨r,?_⟩
  have bound := test t b r hb eq
  have e : 2*(v t-u t*k) = (2*v t-(b*k+v r)) + (v r-u r*k) := by
    linear_combination -k * eq
  have tri := abs_add_le (2*v t-(b*k+v r)) (v r-u r*k)
  rw [← e,abs_mul,abs_of_pos (by norm_num : (0:ℝ)<2)] at tri
  linarith

def mean (c : ℝ → ℝ) (h x : ℝ) := (c (x+h)+c (x-h))/2

theorem bounded {c : ℝ → ℝ} (bd : ∀ x, |c x| ≤ 1) (h x : ℝ) :
    |mean c h x - c x*c h| ≤ 2 := by
  have m : |mean c h x| ≤ 1 := by
    unfold mean
    rw [abs_div,abs_of_pos (by norm_num : (0:ℝ)<2)]
    linarith [abs_add_le (c (x+h)) (c (x-h)),bd (x+h),bd (x-h)]
  have p : |c x*c h| ≤ 1 := by
    rw [abs_mul]
    simpa using mul_le_mul (bd x) (bd h) (abs_nonneg _) zero_le_one
  linarith [abs_sub (mean c h x) (c x*c h)]

theorem sharp {c : ℝ → ℝ} (bd : ∀ x, |c x| ≤ 1) (avail : available c) :
    (∀ h, respected c (mean c h) (c h) 0) ↔ Agreement (fun x => (1+c x)/2) := by
  rw [agreement]
  constructor
  · intro tests x y
    have w := abs_nonpos_iff.mp (force _ _ _ _ _ (bounded bd y) avail (tests y) x)
    unfold mean at w
    linarith
  · intro law h x b r _ eq
    have u : mean c h x = c x*c h := by unfold mean; linarith [law x h]
    have v : mean c h r = c r*c h := by unfold mean; linarith [law r h]
    rw [u,v,← mul_assoc,eq,add_mul,sub_self,abs_zero]

theorem attainable {c : ℝ → ℝ} (bd : ∀ x, |c x| ≤ 1)
    (onto : ∀ a : ℝ, |a| ≤ 1 → ∃ r, c r = a) : available c := by
  intro x
  obtain ⟨l,u⟩ := abs_le.mp (bd x)
  by_cases pos : 0 ≤ c x
  · obtain ⟨r,e⟩ := onto (2*c x-1) (abs_le.mpr ⟨by linarith,by linarith⟩)
    exact ⟨1,r,Or.inl rfl,by linarith⟩
  · obtain ⟨r,e⟩ := onto (2*c x+1) (abs_le.mpr ⟨by linarith,by linarith⟩)
    exact ⟨-1,r,Or.inr rfl,by linarith⟩

/-- No range assumption. The simultaneous continuation of two admissible
readings requires a common choice of endpoint at every further subdivision. -/
def survives (k u v : ℝ) : Prop :=
  ∃ R : ℝ × ℝ → Prop, R (u,v) ∧ ∀ x y, R (x,y) →
    |x| ≤ 1 ∧ |y| ≤ 1 ∧ ∃ b : ℝ, (b = 1 ∨ b = -1) ∧ R (2*x-b,2*y-b*k)

theorem exact_survival {k u v : ℝ} (hk : |k| ≤ 1) (hu : |u| ≤ 1) :
    survives k u v ↔ v = u*k := by
  constructor
  · rintro ⟨R,start,step⟩
    let X := {p : ℝ × ℝ // R p}
    let D (p : X) := |p.val.2-p.val.1*k|
    have bd : ∀ p, D p ≤ 2 := by
      rintro ⟨⟨x,y⟩,h⟩
      obtain ⟨l,r,_⟩ := step _ _ h
      change |y-x*k| ≤ 2
      have w : |x*k| ≤ 1 := by
        rw [abs_mul]
        simpa using mul_le_mul l hk (abs_nonneg _) zero_le_one
      linarith [abs_sub y (x*k)]
    have grow : ∀ p, ∃ r, 2*D p - 0 ≤ D r := by
      rintro ⟨⟨x,y⟩,h⟩
      obtain ⟨b,_,hit⟩ := (step x y h).2.2
      refine ⟨⟨_,hit⟩,?_⟩
      change 2*|y-x*k|-0 ≤ |2*y-b*k-(2*x-b)*k|
      rw [show 2*y-b*k-(2*x-b)*k=2*(y-x*k) by ring,abs_mul,abs_of_pos (by norm_num : (0:ℝ)<2),sub_zero]
    exact sub_eq_zero.mp (abs_nonpos_iff.mp (amplify D 2 0 bd grow ⟨_,start⟩))
  · intro eq
    refine ⟨fun p => |p.1| ≤ 1 ∧ p.2 = p.1*k,⟨hu,eq⟩,?_⟩
    rintro x y ⟨hx,hy⟩
    change |x| ≤ 1 at hx
    change y = x*k at hy
    subst y
    refine ⟨hx,?_,?_⟩
    · rw [abs_mul]
      simpa using mul_le_mul hx hk (abs_nonneg _) zero_le_one
    · obtain ⟨l,r⟩ := abs_le.mp hx
      by_cases pos : 0 ≤ x
      · exact ⟨1,Or.inl rfl,abs_le.mpr ⟨by dsimp; linarith,by dsimp; linarith⟩,by dsimp;ring⟩
      · exact ⟨-1,Or.inr rfl,abs_le.mpr ⟨by dsimp; linarith,by dsimp; linarith⟩,by dsimp;ring⟩

theorem strip {c : ℝ → ℝ} (bd : ∀ x, |c x| ≤ 1) :
    (∀ x h, survives (c h) (c x) (mean c h x)) ↔ Agreement (fun x => (1+c x)/2) := by
  rw [agreement]
  simp only [exact_survival (bd _) (bd _),mean,Law]
  exact forall_congr' fun x => forall_congr' fun h => by constructor <;> intro e <;> linarith
end
end Tie
#print axioms Tie.amplify
#print axioms Tie.force
#print axioms Tie.bounded
#print axioms Tie.sharp
#print axioms Tie.attainable
#print axioms Tie.exact_survival
#print axioms Tie.strip

namespace Tie
open ExchangeReduction Real
noncomputable section
def third (x : ℝ) := 4*x^3-3*x
def mix (x y : ℝ) := (184*x*y+5*third x*third y)/189
def rival (t : ℝ) := (184*cos t+5*cos (3*t))/189

theorem form (t : ℝ) : rival t = mix (cos t) 1 := by
  unfold rival mix third
  rw [cos_three_mul]
  ring

theorem shifted (h x : ℝ) : mean rival h x = mix (cos x) (cos h) := by
  unfold mean rival mix third
  rw [mul_add,show 3*(x-h) = 3*x-3*h by ring,cos_add,cos_sub,cos_add,cos_sub,
    cos_three_mul,cos_three_mul]
  ring

theorem bounds (x : ℝ) : |rival x| ≤ 1 := by
  rw [abs_le]
  unfold rival
  constructor <;> linarith [cos_le_one x,neg_one_le_cos x,cos_le_one (3*x),neg_one_le_cos (3*x)]

theorem calibration : Calibration rival (π/2) := by
  constructor
  · norm_num [rival]
  · rw [form,cos_pi_div_two]
    norm_num [mix,third]
  · intro x
    rw [form,form,cos_neg]

theorem coverage : ∀ a : ℝ, |a| ≤ 1 → ∃ r, rival r = a := by
  intro a ha
  have u : Continuous rival := by unfold rival; fun_prop
  have l : rival π = -1 := by rw [form,cos_pi]; norm_num [mix,third]
  have m : a ∈ Set.Icc (rival π) (rival 0) := by rw [l,calibration.init]; exact abs_le.mp ha
  obtain ⟨r,_,e⟩ := intermediate_value_Icc' pi_pos.le u.continuousOn m
  exact ⟨r,e⟩

theorem factor {u v w : ℝ} (hu : |u| ≤ 1) (hv : |v| ≤ 1) (hw : |w| ≤ 1) :
    ∃ k : ℝ, 0 < k ∧ mix u w - mix v w = (u*w - v*w)*k := by
  let s := 4*(u^2+u*v+v^2)-3
  let t := 4*w^2-3
  have square {a : ℝ} (h : |a| ≤ 1) : a^2 ≤ 1 := by
    obtain ⟨lo,hi⟩ := abs_le.mp h
    nlinarith
  have a : |s| ≤ 9 := by
    unfold s
    rw [abs_le]
    constructor <;> nlinarith [square hu,square hv,sq_nonneg (u-v),sq_nonneg (u+v)]
  have b : |t| ≤ 3 := by
    unfold t
    rw [abs_le]
    constructor <;> nlinarith [square hw]
  have bound : |s*t| ≤ 9*3 := by
    rw [abs_mul]
    exact mul_le_mul a b (abs_nonneg _) (by norm_num)
  refine ⟨(184 + 5*s*t)/189, by linarith [(abs_le.mp bound).1],?_⟩
  unfold s t mix third
  ring

/-- Same ranking, including ties, for each possible common hidden shift. -/
theorem ordinal (x y h : ℝ) :
    mean rival h x ≤ mean rival h y ↔ mean cos h x ≤ mean cos h y := by
  obtain ⟨k,pos,e⟩ := factor (abs_cos_le_one x) (abs_cos_le_one y) (abs_cos_le_one h)
  rw [shifted,shifted,← sub_nonpos,e,← zero_mul k, mul_le_mul_iff_left₀ pos,sub_nonpos]
  have p (a : ℝ) : mean cos h a = cos a*cos h := by
    unfold mean
    rw [cos_add,cos_sub]
    ring
  rw [p,p]

theorem split_tie : ∃ x r h, 2*rival x = 1 + rival r ∧
    2*mean rival h x - (rival h + mean rival h r) = 46/315 := by
  obtain ⟨x,hx⟩ : (2/5:ℝ) ∈ Set.range cos := by rw [range_cos]; norm_num
  obtain ⟨r,hr⟩ : (-3/10:ℝ) ∈ Set.range cos := by rw [range_cos]; norm_num
  refine ⟨x,r,π/3,?_⟩
  rw [form,form,form,shifted,shifted,cos_pi_div_three,hx,hr]
  norm_num [mix,third]

theorem fails : ¬ Agreement (fun t => (1+rival t)/2) := by
  intro h
  obtain ⟨x,r,y,tie,d⟩ := split_tie
  have t := (sharp bounds (attainable bounds coverage)).mpr h y x 1 r (Or.inl rfl) tie
  rw [one_mul,d] at t
  norm_num at t

def world (b : Bool) : ℝ → ℝ := if b then rival else cos
def sees (b : Bool) (h x y : ℝ) := mean (world b) h x ≤ mean (world b) h y
def answer (b : Bool) := Agreement (fun t => (1+world b t)/2)

theorem collision : sees true = sees false ∧ answer false ∧ ¬answer true := by
  refine ⟨?_,(agreement cos).mpr example_cos.2,fails⟩
  funext h x y
  exact propext (ordinal x y h)

theorem no_decoder : ¬ ∃ D : {r // ∃ b, sees b = r} → Prop,
    ∀ b, D ⟨sees b,b,rfl⟩ = answer b := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro f
  exact collision.2.2 ((f false true collision.1.symm) ▸ collision.2.1)

end
end Tie
#print axioms Tie.form
#print axioms Tie.shifted
#print axioms Tie.bounds
#print axioms Tie.calibration
#print axioms Tie.coverage
#print axioms Tie.factor
#print axioms Tie.ordinal
#print axioms Tie.split_tie
#print axioms Tie.fails
#print axioms Tie.collision
#print axioms Tie.no_decoder

namespace Tie
open ExchangeReduction Real Obelisk
noncomputable section

def scene (t : ℝ) : Pt ℝ ℝ := ofPair ((2+cos t)/4) ((2+cos t)/4) t

theorem same_scene (t : ℝ) : IsCell (scene t) ∧
    radialSetpoint (scene t) = verticalSetpoint (scene t) ∧
    4*(scene t).r - 2 = cos t ∧ mix (4*(scene t).r - 2) 1 = rival t := by
  have a : 4*(scene t).r-2 = cos t := by unfold scene ofPair; dsimp; ring
  refine ⟨?_,?_,a,by rw [a,form]⟩
  · rw [scene, isCell_ofPair_iff]
    exact ⟨by linarith [neg_one_le_cos t],le_rfl,by linarith [cos_le_one t]⟩
  · unfold scene
    rw [(setpoints_ofPair _ _ _).1,(setpoints_ofPair _ _ _).2]

def mode (x : ℝ) : Pooled.Ball :=
  ⟨cos x,sin x,0,1,by norm_num,le_rfl,by linarith [sin_sq_add_cos_sq x]⟩
def observed (t : ℝ) := 3-6*Pooled.comparePair Pooled.fair (mode t) (mode 0)
theorem mode_value (t : ℝ) : observed t = cos t := by
  unfold observed
  rw [Pooled.overlap]
  simp [mode]

theorem mixture :
    Agreement (fun x => (1+observed x)/2) ∧
    Agreement (fun x => (1+observed (3*x))/2) ∧
    ¬Agreement (fun x => (1+(184*observed x+5*observed (3*x))/189)/2) := by
  simp only [mode_value]
  refine ⟨(agreement cos).mpr example_cos.2,?_,fails⟩
  apply (agreement (fun t => cos (3*t))).mpr
  intro x y
  dsimp
  rw [mul_add,mul_sub]
  exact example_cos.2 _ _

theorem two_world_repair :
    ∃ D : {r // ∃ b, (sees b, mean (world b) (π/3) (π/3) = world b (π/3)^2) = r} → Prop,
      ∀ b, D ⟨(sees b, mean (world b) (π/3) (π/3) = world b (π/3)^2),b,rfl⟩ = answer b := by
  let D := fun p : {r // ∃ b, (sees b, mean (world b) (π/3) (π/3) = world b (π/3)^2) = r} =>
    p.val.2
  refine ⟨D,?_⟩
  intro b
  change (mean (world b) (π/3) (π/3) = world b (π/3)^2) = answer b
  apply propext
  cases b
  · refine iff_of_true ?_ collision.2.1
    change mean cos _ _ = cos _ ^ 2
    unfold mean
    rw [cos_add,cos_sub]
    ring
  · refine iff_of_false ?_ collision.2.2
    change ¬ mean rival _ _ = rival _ ^ 2
    rw [shifted,form,cos_pi_div_three]
    norm_num [mix,third]

/-- A concrete joint inhabitant for the midpoint test, including both endpoints. -/
theorem yes :
    available cos ∧ (∀ h, respected cos (mean cos h) (cos h) 0) ∧
    ∀ x y, survives (cos y) (cos x) (mean cos y x) := by
  have a : available cos := attainable abs_cos_le_one (by
    intro u hu
    show u ∈ Set.range cos
    rw [range_cos]
    exact abs_le.mp hu)
  have b := (agreement cos).mpr example_cos.2
  exact ⟨a,(sharp abs_cos_le_one a).mpr b,(strip abs_cos_le_one).mpr b⟩
end
end Tie
#print axioms Tie.same_scene
#print axioms Tie.mode_value
#print axioms Tie.mixture
#print axioms Tie.two_world_repair
#print axioms Tie.yes

namespace Tie
open Obelisk ExchangeReduction
noncomputable section
/-- A supplied chart. The two setpoint depths are respectively the two probabilities. -/
def site (u v : ℝ) : Pt ℝ Unit := ⟨(1+v)/2,(),(1-u)/2⟩

theorem chart (u v : ℝ) :
    TwoSetpointAdmissible (site u v) ↔ |u| ≤ 1 ∧ |v| ≤ 1 := by
  simp only [TwoSetpointAdmissible,site,InCone,radialSetpoint,verticalSetpoint,abs_le]
  constructor
  · rintro ⟨⟨a,b,_,_⟩,⟨d,_,f,_⟩⟩
    exact ⟨⟨by linarith,by linarith⟩,⟨by linarith,by linarith⟩⟩
  · rintro ⟨⟨a,b⟩,⟨d,e⟩⟩
    repeat' first | apply And.intro | linarith

def invariant (k u v : ℝ) : Prop :=
  ∃ R : ℝ × ℝ → Prop, R (u,v) ∧ ∀ x y, R (x,y) →
    TwoSetpointAdmissible (site x y) ∧
    (R (x+x-1,y+y-k) ∨ R (x+x+1,y+y+k))

theorem bridge (k u v : ℝ) : invariant k u v ↔ survives k u v := by
  constructor
  · rintro ⟨R,h,s⟩
    refine ⟨R,h,fun x y q => ?_⟩
    obtain ⟨g,p⟩ := s x y q
    obtain ⟨a,b⟩ := (chart x y).mp g
    refine ⟨a,b,?_⟩
    rcases p with p|p
    · exact ⟨1,Or.inl rfl,by simpa [two_mul] using p⟩
    · exact ⟨-1,Or.inr rfl,by simpa [two_mul] using p⟩
  · rintro ⟨R,h,s⟩
    refine ⟨R,h,fun x y q => ?_⟩
    obtain ⟨a,b,d,e,p⟩ := s x y q
    refine ⟨(chart x y).mpr ⟨a,b⟩,?_⟩
    rcases e with rfl|rfl
    · exact Or.inl (by simpa [two_mul] using p)
    · exact Or.inr (by simpa [two_mul] using p)

theorem criterion {c : ℝ → ℝ} (bd : ∀ x, |c x| ≤ 1) :
    (∀ x h, invariant (c h) (c x) (mean c h x)) ↔ Agreement (fun x => (1+c x)/2) := by
  simp only [bridge]
  exact strip bd

theorem static_only {c : ℝ → ℝ} (bd : ∀ x, |c x| ≤ 1) (x h : ℝ) :
    TwoSetpointAdmissible (site (c x) (mean c h x)) := by
  rw [chart]
  refine ⟨bd x,?_⟩
  unfold mean
  rw [abs_div,abs_of_pos (by norm_num : (0:ℝ)<2)]
  linarith [abs_add_le (c (x+h)) (c (x-h)),bd (x+h),bd (x-h)]

theorem separation :
    (∀ x h, TwoSetpointAdmissible (site (rival x) (mean rival h x))) ∧
    ¬(∀ x h, invariant (rival h) (rival x) (mean rival h x)) ∧
    (∀ x h, invariant (Real.cos h) (Real.cos x) (mean Real.cos h x)) :=
  ⟨static_only bounds,fun k => fails ((criterion bounds).mp k),
    (criterion Real.abs_cos_le_one).mpr collision.2.1⟩

end
end Tie
#print axioms Tie.chart
#print axioms Tie.bridge
#print axioms Tie.criterion
#print axioms Tie.static_only
#print axioms Tie.separation

namespace Tie
open Obelisk
noncomputable section

/-- Finite survival, allowing either branch at each test. -/
def lasts (k : ℝ) : ℕ → ℝ → ℝ → Prop
  | 0, u, v => TwoSetpointAdmissible (site u v)
  | n+1, u, v => TwoSetpointAdmissible (site u v) ∧
    ∃ b : ℝ, (b=1 ∨ b= -1) ∧ lasts k n (2*u-b) (2*v-b*k)

theorem depth_bound {k : ℝ} (hk : |k| ≤ 1) (n : ℕ) (u v : ℝ)
    (h : lasts k n u v) : 2^n * |v-u*k| ≤ 2 := by
  induction n generalizing u v with
  | zero =>
    obtain ⟨a,b⟩ := (chart u v).mp h
    have q : |u*k| ≤ 1 := by
      rw [abs_mul]
      simpa using mul_le_mul a hk (abs_nonneg _) zero_le_one
    rw [pow_zero,one_mul]
    linarith [abs_sub v (u*k)]
  | succ n ih =>
    obtain ⟨_,b,_,r⟩ := h
    have q := ih _ _ r
    rw [show 2*v-b*k-(2*u-b)*k=2*(v-u*k) by ring,abs_mul,
      abs_of_pos (by norm_num : (0:ℝ)<2),← mul_assoc,← pow_succ] at q
    exact q

theorem depth_room {k : ℝ} (n : ℕ) (u v : ℝ)
    (hu : |u| ≤ 1) (room : 2^n*|v-u*k| ≤ 1-|k|) : lasts k n u v := by
  have ok : TwoSetpointAdmissible (site u v) := by
    apply (chart u v).mpr
    refine ⟨hu,?_⟩
    have a : |v-u*k| ≤ 1-|k| := le_trans
      (le_mul_of_one_le_left (abs_nonneg _) (one_le_pow₀ (by norm_num : (1:ℝ) ≤ 2))) room
    have p := abs_add_le (v-u*k) (u*k)
    rw [sub_add_cancel,abs_mul u] at p
    nlinarith [abs_nonneg k]
  induction n generalizing u v with
  | zero => exact ok
  | succ n ih =>
    obtain ⟨l,r⟩ := abs_le.mp hu
    have split : ∃ b : ℝ, (b=1 ∨ b= -1) ∧ |2*u-b| ≤ 1 := by
      by_cases p : 0 ≤ u
      · exact ⟨1,Or.inl rfl,abs_le.mpr ⟨by linarith,by linarith⟩⟩
      · exact ⟨-1,Or.inr rfl,abs_le.mpr ⟨by linarith,by linarith⟩⟩
    obtain ⟨b,hb,w⟩ := split
    refine ⟨ok,b,hb,?_⟩
    have t : 2^n*|2*v-b*k-(2*u-b)*k| ≤ 1-|k| := by
      rw [show 2*v-b*k-(2*u-b)*k=2*(v-u*k) by ring,abs_mul,
        abs_of_pos (by norm_num : (0:ℝ)<2),← mul_assoc,← pow_succ]
      exact room
    apply ih _ _ w t
    apply (chart _ _).mpr
    refine ⟨w,?_⟩
    have a : |2*v-b*k-(2*u-b)*k| ≤ 1-|k| := le_trans
      (le_mul_of_one_le_left (abs_nonneg _) (one_le_pow₀ (by norm_num : (1:ℝ) ≤ 2))) t
    have p := abs_add_le (2*v-b*k-(2*u-b)*k) ((2*u-b)*k)
    rw [sub_add_cancel,abs_mul (2*u-b)] at p
    nlinarith [abs_nonneg k]
end
end Tie
#print axioms Tie.depth_bound
#print axioms Tie.depth_room

namespace Threshold
open Real Tie ExchangeReduction
noncomputable section

def walk (c : ℝ → ℝ) (h : ℝ) : ℕ → ℝ → ℝ
  | 0 => c
  | n+1 => mean (walk c h n) h

structure Test (c : ℝ → ℝ) (a : ℝ) : Prop where
  width : 0 < a
  ref : c 0 = 1
  right : ∀ h, mean c h a = 0
  left : ∀ h, mean c h (-a) = 0
  once : ∀ x h, |x| ≤ a → |h| ≤ a → 0 ≤ mean c h x

def inspect (c : ℝ → ℝ) (a : ℝ) (m : ℕ) :=
  ∀ x, |x| ≤ a → ∀ n, 0 ≤ walk c ((4*a/m)/2) (2*n) x

variable {c : ℝ → ℝ} {a : ℝ}

theorem mirrors (T : Test c a) (x : ℝ) :
    c (2*a-x) = -c x ∧ c (-2*a-x) = -c x := by
  have r := T.right (a-x)
  have l := T.left (-a-x)
  unfold mean at r l
  rw [show a+(a-x) = 2*a-x by ring,show a-(a-x) = x by ring] at r
  rw [show -a+(-a-x) = -2*a-x by ring,show -a-(-a-x) = x by ring] at l
  constructor <;> linarith

theorem period (T : Test c a) (x : ℝ) : c (x+4*a) = c x := by
  rw [show x+4*a = 2*a-(-2*a-x) by ring,(mirrors T _).1,(mirrors T _).2,neg_neg]

theorem ordered (T : Test c a) (u v : ℝ) (l : 0 ≤ u) (p : u ≤ v) (q : v ≤ a) :
    c v ≤ c u ∧ c (-v) ≤ c (-u) := by
  have r := T.once (a+(u-v)/2) (a-(u+v)/2)
    (abs_le.mpr ⟨by linarith,by linarith⟩) (abs_le.mpr ⟨by linarith,by linarith⟩)
  have s := T.once (-(a+(u-v)/2)) (-(a-(u+v)/2))
    (abs_le.mpr ⟨by linarith,by linarith⟩) (abs_le.mpr ⟨by linarith,by linarith⟩)
  unfold mean at r s
  rw [show a+(u-v)/2+(a-(u+v)/2) = 2*a-v by ring,
      show a+(u-v)/2-(a-(u+v)/2) = u by ring,(mirrors T v).1] at r
  rw [show -(a+(u-v)/2)+ -(a-(u+v)/2) = -2*a-(-v) by ring,
      show -(a+(u-v)/2)- -(a-(u+v)/2) = -u by ring,(mirrors T (-v)).2] at s
  constructor <;> linarith

theorem solution_walk (law : Law c) (h : ℝ) (n : ℕ) (x : ℝ) :
    walk c h n x = c x * c h ^ n := by
  induction n generalizing x with
  | zero => simp [walk]
  | succ n ih =>
    rw [walk,mean,ih,ih,← add_mul,law x h,pow_succ]
    ring

theorem cosine_test : Test cos (π/2) := by
  have law := example_cos.2
  have m (h x : ℝ) : mean cos h x = cos x*cos h := by unfold mean; linarith [law x h]
  have pos (x : ℝ) (hx : |x| ≤ π/2) : 0 ≤ cos x := by
    obtain ⟨l,u⟩ := abs_le.mp hx
    exact cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith) u
  refine ⟨by positivity,cos_zero,?_,?_,?_⟩
  · intro h; rw [m,cos_pi_div_two,zero_mul]
  · intro h; rw [m,cos_neg,cos_pi_div_two,zero_mul]
  · intro x h hx hh; rw [m]; exact mul_nonneg (pos x hx) (pos h hh)

theorem cosine_inspect (m : ℕ) : inspect cos (π/2) m := by
  intro x hx n
  rw [solution_walk example_cos.2,pow_mul]
  exact mul_nonneg (cos_nonneg_of_mem_Icc (abs_le.mp hx)) (pow_nonneg (sq_nonneg _) _)

theorem mixed_walk (h : ℝ) (n : ℕ) (x : ℝ) :
    walk Tie.rival h n x =
       (184*cos x*cos h^n+5*cos (3*x)*cos (3*h)^n)/189 := by
  induction n generalizing x with
  | zero => simp [walk,Tie.rival]
  | succ n ih =>
    rw [walk,mean,ih,ih,show 3*(x+h) = 3*x+3*h by ring,
      show 3*(x-h) = 3*x-3*h by ring,cos_add,cos_sub,cos_add,cos_sub,pow_succ,pow_succ]
    ring

/-- Up to three shifts even the signs at all starting points agree. -/
theorem low_pow {z : ℝ} (hz : |z| ≤ 1) (n : ℕ) (hn : n ≤ 3) :
    -27 ≤ (4*z^2-3)^n ∧ (4*z^2-3)^n ≤ 9 := by
  obtain ⟨l,r⟩ := abs_le.mp hz
  have lo : -3 ≤ 4*z^2-3 := by nlinarith
  have hi : 4*z^2-3 ≤ 1 := by nlinarith
  generalize 4*z^2-3 = b at *
  have m : b^2 ≤ 9 := by nlinarith
  interval_cases n <;> constructor <;> nlinarith [mul_nonneg (sq_nonneg b) (sub_nonneg.mpr lo),
    mul_nonneg (sq_nonneg b) (sub_nonneg.mpr hi)]

theorem first_three (x h : ℝ) (n : ℕ) (hn : n ≤ 3) :
    ∃ k : ℝ, 0 < k ∧ walk Tie.rival h n x = walk cos h n x * k := by
  let z := 4*cos x^2-3
  let b := (4*cos h^2-3)^n
  have l : -3 ≤ z := by unfold z; nlinarith
  have u : z ≤ 1 := by unfold z; nlinarith [cos_le_one x,neg_one_le_cos x]
  have d : -27 ≤ b ∧ b ≤ 9 := low_pow (abs_cos_le_one h) n hn
  have q : -27 ≤ z*b := by
    by_cases e : 0 ≤ b
    · nlinarith [mul_nonneg (sub_nonneg.mpr l) e]
    · nlinarith [mul_nonneg (sub_nonneg.mpr u) (neg_nonneg.mpr (le_of_not_ge e))]
  refine ⟨(184+5*z*b)/189,by linarith,?_⟩
  rw [mixed_walk,solution_walk example_cos.2,cos_three_mul,cos_three_mul,
      show 4*cos h^3-3*cos h = cos h*(4*cos h^2-3) by ring,mul_pow]
  unfold z b
  ring

theorem fourth {t : ℝ} (ht : cos t = 1/4) :
    walk cos t 4 t = 1/1024 ∧ walk Tie.rival t 4 t = -205613/66060288 := by
  rw [solution_walk example_cos.2,mixed_walk,cos_three_mul,ht]
  norm_num
end
end Threshold
#print axioms Threshold.mirrors
#print axioms Threshold.period
#print axioms Threshold.ordered
#print axioms Threshold.solution_walk
#print axioms Threshold.cosine_test
#print axioms Threshold.mixed_walk
#print axioms Threshold.low_pow
#print axioms Threshold.first_three
#print axioms Threshold.fourth

namespace Threshold
open Real Tie Finset
noncomputable section

def acc (c : ℝ → ℝ) (h : ℝ) (N : ℕ) (x : ℝ) :=
  ∑ n ∈ range N, walk c h (2*n) x
def orbit (f : ℝ → ℝ) (d : ℝ) (m : ℕ) (x : ℝ) :=
  ∑ j ∈ range m, f (x+j*d)

variable {c : ℝ → ℝ} {a : ℝ}

theorem twice (c : ℝ → ℝ) (h x : ℝ) (n : ℕ) :
    4*walk c h (2*(n+1)) x =
    walk c h (2*n) (x+2*h) + 2*walk c h (2*n) x + walk c h (2*n) (x-2*h) := by
  rw [show 2*(n+1)=2*n+1+1 by omega,walk,mean,walk,mean,mean]
  rw [show x+h+h=x+2*h by ring, add_sub_cancel_right,sub_add_cancel,
      show x-h-h=x-2*h by ring]
  ring

theorem laplace (c : ℝ → ℝ) (h x : ℝ) (N : ℕ) :
    acc c h N (x+2*h) + acc c h N (x-2*h) - 2*acc c h N x =
      4*(walk c h (2*N) x-c x) := by
  induction N with
  | zero => simp [acc,walk]
  | succ N ih =>
    unfold acc at *
    simp only [sum_range_succ]
    linarith [twice c h x N]

theorem walk_bd (bd : ∀ x, |c x| ≤ 1) (h x : ℝ) (n : ℕ) :
    |walk c h n x| ≤ 1 := by
  induction n generalizing x with
  | zero => exact bd x
  | succ n ih =>
    rw [walk,mean,abs_div,abs_of_pos (by norm_num : (0:ℝ)<2)]
    linarith [abs_add_le (walk c h n (x+h)) (walk c h n (x-h)),ih (x+h),ih (x-h)]

/-- A bound independent of the number of repetitions. -/
theorem quadratic (f : ℝ → ℝ) (x d : ℝ)
    (curv : ∀ y, -8 ≤ f (y+d)+f (y-d)-2*f y) (j : ℕ) :
    2*f x-8*j^2 ≤ f (x+j*d)+f (x-j*d) := by
  let g (i : ℕ) := f (x+i*d) + f (x-i*d)
  have step (i : ℕ) : -16 ≤ g (i+2) + g i - 2*g (i+1) := by
    have l := curv (x+((i:ℝ)+1)*d)
    have r := curv (x-((i:ℝ)+1)*d)
    rw [show x+(↑i+1)*d+d=x+(↑i+2)*d by ring,show x+(↑i+1)*d-d=x+↑i*d by ring] at l
    rw [show x-(↑i+1)*d+d=x-↑i*d by ring,show x-(↑i+1)*d-d=x-(↑i+2)*d by ring] at r
    unfold g
    push_cast
    linarith
  have stronger : 2*f x-8*j^2 ≤ g j ∧ -16*(j:ℝ)-8 ≤ g (j+1) - g j := by
    induction j with
    | zero =>
      simp only [g,Nat.cast_zero,Nat.cast_one,zero_add,one_mul,zero_mul,add_zero,sub_zero]
      constructor <;> linarith [curv x]
    | succ j ih =>
      push_cast
      constructor <;> linarith [ih.1,ih.2,step j]
  exact stronger.1

theorem rotate {f : ℝ → ℝ} {d : ℝ} {m : ℕ}
    (per : ∀ y, f (y+m*d) = f y) (x : ℝ) : orbit f d m (x+d) = orbit f d m x := by
  let g (i : ℕ) := f (x+i*d)
  have e : (∑ j ∈ range m, (g (j+1)-g j)) = 0 := by
    rw [sum_range_sub]
    simp [g,per]
  rw [sum_sub_distrib,sub_eq_zero] at e
  unfold orbit
  refine Eq.trans (sum_congr rfl (fun j _ => ?_)) e
  unfold g
  push_cast
  congr 1
  ring

theorem conserved {d : ℝ} {m : ℕ} (per : ∀ y, c (y+m*d) = c y)
    (x : ℝ) (n : ℕ) :
    orbit (walk c (d/2) (2*n)) d m x = orbit c d m x := by
  induction n with
  | zero => simp [walk]
  | succ n ih =>
    have pp (l : ℕ) (y : ℝ) : walk c (d/2) l (y+m*d) = walk c (d/2) l y := by
      induction l generalizing y with
      | zero => exact per y
      | succ l h =>
        rw [walk,mean,mean,show y+m*d+d/2=y+d/2+m*d by ring,
          show y+m*d-d/2=y-d/2+m*d by ring,h,h]
    let f := walk c (d/2) (2*n)
    have r := rotate (pp (2*n)) x
    have s := rotate (pp (2*n)) (x-d)
    rw [sub_add_cancel] at s
    have t : 4 * orbit (walk c (d/2) (2*(n+1))) d m x =
        orbit f d m (x+d) + 2*orbit f d m x + orbit f d m (x-d) := by
      unfold orbit
      rw [mul_sum,mul_sum,← sum_add_distrib,← sum_add_distrib]
      apply sum_congr rfl
      intro j _
      rw [twice,mul_div_cancel₀ _ (by norm_num : (2:ℝ) ≠ 0),
        show x+↑j*d+d=x+d+↑j*d by ring,show x+↑j*d-d=x-d+↑j*d by ring]
    unfold f at t
    linarith

theorem acc_sum {d : ℝ} {m : ℕ} (per : ∀ y, c (y+m*d) = c y)
    (x : ℝ) (N : ℕ) :
    orbit (acc c (d/2) N) d m x = N*orbit c d m x := by
  unfold orbit acc
  rw [sum_comm]
  change (∑ n ∈ range N, orbit (walk c (d/2) (2*n)) d m x) = N * orbit c d m x
  simp_rw [conserved per]
  simp

end
end Threshold
#print axioms Threshold.twice
#print axioms Threshold.laplace
#print axioms Threshold.walk_bd
#print axioms Threshold.quadratic
#print axioms Threshold.rotate
#print axioms Threshold.conserved
#print axioms Threshold.acc_sum

namespace Threshold
open Real Tie Finset
noncomputable section
variable {c : ℝ → ℝ} {a d : ℝ} {m : ℕ}

theorem backward {f : ℝ → ℝ} (per : ∀ y, f (y+m*d) = f y) (x : ℝ) :
    (∑ i ∈ range m, f (x-i*d)) = orbit f d m x := by
  cases m with
  | zero => simp [orbit]
  | succ n =>
    rw [← sum_range_reflect,← rotate per x]
    unfold orbit
    apply sum_congr rfl
    intro i hi
    have h : i ≤ n := by simp at hi; omega
    rw [show n+1-1-i=n-i by omega,Nat.cast_sub h,← per (x- _)]
    push_cast
    congr 1
    ring

theorem grid_positive (bd : ∀ t, |c t| ≤ 1) (per : ∀ y, c (y+m*d) = c y)
    (x : ℝ) (sign : ∀ n, 0 ≤ walk c (d/2) (2*n) x) :
    0 ≤ orbit c d m x := by
  let K : ℝ := ∑ j ∈ range m, 8*(j:ℝ)^2
  have bound (N : ℕ) : -K ≤ 2*(N:ℝ)*orbit c d m x := by
    let f := acc c (d/2) N
    have pos : 0 ≤ f x := sum_nonneg fun i _ => sign i
    have perF (y : ℝ) : f (y+m*d) = f y := by
      have u (n : ℕ) (z : ℝ) : walk c (d/2) n (z+m*d) = walk c (d/2) n z := by
        induction n generalizing z with
        | zero => exact per z
        | succ n e =>
          rw [walk,mean,mean,show z+m*d+d/2=z+d/2+m*d by ring,show z+m*d-d/2=z-d/2+m*d by ring,e,e]
      unfold f acc
      simp_rw [u]
    have curv (y : ℝ) : -8 ≤ f (y+d)+f (y-d)-2*f y := by
      have q := laplace c (d/2) y N
      rw [mul_div_cancel₀ _ (by norm_num : (2:ℝ) ≠ 0)] at q
      unfold f
      linarith [(abs_le.mp (walk_bd bd (d/2) y (2*N))).1,(abs_le.mp (bd y)).2]
    have eq : orbit f d m x = N*orbit c d m x := acc_sum per x N
    have b : (∑ j ∈ range m, -(8*(j:ℝ)^2)) ≤
        ∑ j ∈ range m, (f (x+j*d)+f (x-j*d)) := by
      apply sum_le_sum
      intro j _
      linarith [quadratic f x d curv j]
    rw [sum_neg_distrib,sum_add_distrib,backward perF] at b
    change -K ≤ orbit f d m x + orbit f d m x at b
    rw [eq] at b
    linarith
  by_contra! h
  obtain ⟨N,p⟩ := exists_nat_gt (K / (-2*orbit c d m x))
  linarith [(div_lt_iff₀ (by linarith : 0 < -2*orbit c d m x)).mp p,bound N]

/-- No Fourier assumption. Each inspected spacing erases its whole cyclic average. -/
theorem cancel (T : Test c a) (bd : ∀ t, |c t| ≤ 1)
    (dm : (m:ℝ)*d = 4*a) (dp : 0 < d) (ds : d ≤ 2*a)
    (positive : ∀ u, |u| ≤ a → ∀ n, 0 ≤ walk c (d/2) (2*n) u) (x : ℝ) :
    orbit c d m x = 0 := by
  have per (y : ℝ) : c (y+m*d) = c y := by rw [dm,period T]
  have cyc : Function.Periodic (orbit c d m) d := rotate per
  have pos (y : ℝ) : 0 ≤ orbit c d m y := by
    let j := ⌊(y+a)/d⌋
    have l : (j:ℝ)*d ≤ y+a := (le_div_iff₀ dp).mp (Int.floor_le _)
    have r : y+a < ((j:ℝ)+1)*d := (div_lt_iff₀ dp).mp (Int.lt_floor_add_one _)
    have t : |y-j*d| ≤ a := abs_le.mpr ⟨by linarith,by linarith⟩
    have z := grid_positive bd per _ (positive _ t)
    have e := cyc.zsmul j (y-j*d)
    rw [zsmul_eq_mul,sub_add_cancel] at e
    rwa [e]
  have rev : orbit c d m (2*a-x) = -orbit c d m x := by
    rw [← backward per x,← sum_neg_distrib]
    unfold orbit
    apply sum_congr rfl
    intro i _
    rw [show 2*a-x+↑i*d=2*a-(x-↑i*d) by ring,(mirrors T _).1]
  linarith [pos x,pos (2*a-x)]

theorem grid_all (T : Test c a) (bd : ∀ t, |c t| ≤ 1) (probe : inspect c a m)
    (hm : 2 ≤ m) (x : ℝ) : orbit c (4*a/m) m x = 0 := by
  have hm' : 2 ≤ (m:ℝ) := by exact_mod_cast hm
  have h : 0 < (m:ℝ) := by linarith
  have hp := T.width
  have u : 0 < 4*a/m := by positivity
  have l : 4*a/m ≤ 2*a := (div_le_iff₀ h).mpr (by nlinarith)
  exact cancel T bd (mul_div_cancel₀ _ h.ne') u l
    probe x

end
end Threshold
#print axioms Threshold.backward
#print axioms Threshold.grid_positive
#print axioms Threshold.cancel
#print axioms Threshold.grid_all
#print axioms Threshold.cosine_inspect

namespace Threshold
open Real Tie Finset
noncomputable section
variable {c : ℝ → ℝ} {a : ℝ}

theorem inside (T : Test c a) {x : ℝ} (hx : |x| ≤ a) :
    c (x+a) = -c (x-a) := by
  have p := T.once x a hx (by rw [abs_of_pos T.width])
  have q := T.once (-x) a (by rwa [abs_neg]) (by rw [abs_of_pos T.width])
  unfold mean at p q
  rw [show -x+a=2*a-(x+a) by ring,show -x-a= -2*a-(x-a) by ring,
    (mirrors T _).1,(mirrors T _).2] at q
  linarith

theorem half_turn (T : Test c a) (x : ℝ) : c (x+2*a) = -c x := by
  have hp := T.width
  have localHalf (z : ℝ) (l : -2*a ≤ z) (u : z ≤ 0) : c (z+2*a) = -c z := by
    have e := inside T (show |z+a| ≤ a by rw [abs_le]; constructor <;> linarith)
    rwa [show z+a+a=z+2*a by ring,add_sub_cancel_right] at e
  have both (z : ℝ) (l : -2*a ≤ z) (u : z ≤ 2*a) : c (z+2*a) = -c z := by
    by_cases z0 : z ≤ 0
    · exact localHalf z l z0
    have b := localHalf (z-2*a) (by linarith) (by linarith)
    rw [sub_add_cancel] at b
    rw [show z+2*a=z-2*a+4*a by ring,period T,b,neg_neg]
  let j := ⌊(x+2*a)/(4*a)⌋
  have l : (j:ℝ)*(4*a) ≤ x+2*a := (le_div_iff₀ (by positivity : 0 < 4*a)).mp (Int.floor_le _)
  have u : x+2*a < ((j:ℝ)+1)*(4*a) :=
    (div_lt_iff₀ (by positivity : 0 < 4*a)).mp (Int.lt_floor_add_one _)
  have e := both (x-j*(4*a)) (by linarith) (by linarith)
  have per : Function.Periodic c (4*a) := period T
  have sub (y : ℝ) : c (y-j*(4*a)) = c y := by
    rw [← zsmul_eq_mul]
    exact per.sub_zsmul_eq j
  rwa [show x-j*(4*a)+2*a=x+2*a-j*(4*a) by ring,sub,sub] at e

theorem inferred_even (T : Test c a) (x : ℝ) : c (-x) = c x := by
  have h := half_turn T (-x)
  rw [show -x+2*a=2*a-x by ring,(mirrors T _).1] at h
  linarith

theorem inferred_bound (T : Test c a) (x : ℝ) : |c x| ≤ 1 := by
  have hp := T.width
  let j := ⌊(x+a)/(2*a)⌋
  have l : (j:ℝ)*(2*a) ≤ x+a := (le_div_iff₀ (by positivity : 0 < 2*a)).mp (Int.floor_le _)
  have u : x+a < ((j:ℝ)+1)*(2*a) :=
    (div_lt_iff₀ (by positivity : 0 < 2*a)).mp (Int.lt_floor_add_one _)
  have per : Function.Periodic (fun t => |c t|) (2*a) := by
    intro y
    simp only [half_turn T,abs_neg]
  have r : |c (x-j*(2*a))| = |c x| := by
    rw [← zsmul_eq_mul]
    exact per.sub_zsmul_eq j
  rw [← r]
  let z := x-j*(2*a)
  have hz : |z| ≤ a := abs_le.mpr ⟨by unfold z;linarith,by unfold z;linarith⟩
  have pos := T.once z 0 hz (by rw [abs_zero];exact hp.le)
  rw [mean,add_zero,sub_zero] at pos
  have b := (ordered T 0 |z| le_rfl (abs_nonneg _) hz).1
  rw [T.ref] at b
  have e : c |z| = c z := by rcases le_total 0 z with w|w
                             · rw [abs_of_nonneg w]
                             · rw [abs_of_nonpos w,inferred_even T]
  rw [e] at b
  change |c z| ≤ 1
  exact abs_le.mpr ⟨by linarith,b⟩

theorem cancel_selected (T : Test c a) {m : ℕ} (hm : 2 ≤ m)
    (probe : inspect c a m) (x : ℝ) : orbit c (4*a/m) m x = 0 :=
  grid_all T (inferred_bound T) probe hm x

/-- Exact obstruction and decoder for the two archived detector choices. -/
def above (b : Bool) (n : ℕ) (x h : ℝ) := 0 < walk (world b) h n x
def shortRead (b : Bool) (n : Fin 4) (x h : ℝ) := above b n.val x h
theorem same_short : shortRead true = shortRead false := by
  funext n x h
  obtain ⟨k,p,e⟩ := first_three x h n (by omega)
  apply propext
  change 0 < walk Tie.rival h n x ↔ 0 < walk cos h n x
  rw [e,← zero_mul k,mul_lt_mul_iff_left₀ p,zero_mul]

theorem short_fails : ¬ ∃ D : {r // ∃ b, shortRead b = r} → Prop,
    ∀ b, D ⟨shortRead b,b,rfl⟩ = answer b := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro f
  exact collision.2.2 ((f false true same_short.symm) ▸ collision.2.1)

theorem repair : ∃ t, cos t = 1/4 ∧ ∀ b, above b 4 t t ↔ answer b := by
  obtain ⟨t,e⟩ : (1/4:ℝ) ∈ Set.range cos := by rw [range_cos]; norm_num
  refine ⟨t,e,?_⟩
  intro b
  cases b
  · apply iff_of_true _ collision.2.1
    change 0 < walk cos t 4 t
    rw [(fourth e).1]
    norm_num
  · apply iff_of_false _ collision.2.2
    change ¬ 0 < walk Tie.rival t 4 t
    rw [(fourth e).2]
    norm_num
end
end Threshold
#print axioms Threshold.inside
#print axioms Threshold.half_turn
#print axioms Threshold.inferred_even
#print axioms Threshold.inferred_bound
#print axioms Threshold.cancel_selected
#print axioms Threshold.same_short
#print axioms Threshold.short_fails
#print axioms Threshold.repair

namespace Identity
open Real Threshold Tie
noncomputable section

/-- No preferred sign occurs in this condition. -/
def Alive (c : ℝ → ℝ) (a : ℝ) : Prop :=
  ∀ x h, |x| < a → |h| < a → ∀ n, walk c h n x ≠ 0

variable {c : ℝ → ℝ} {a : ℝ}

theorem deformation (cc : Continuous c) (x h : ℝ) (n : ℕ) :
    Continuous (fun t => walk c (t*h) n (t*x)) := by
  induction n generalizing x with
  | zero => simpa only [walk,Function.comp_def] using cc.comp (continuous_id'.mul_const x)
  | succ n ih =>
    have k := ((ih (x+h)).add (ih (x-h))).div_const 2
    simp only [mul_add,mul_sub] at k
    exact k

theorem at_origin (c : ℝ → ℝ) (n : ℕ) (x : ℝ) : walk c 0 n x = c x := by
  induction n with
  | zero => rfl
  | succ n ih => rw [walk,mean,add_zero,sub_zero,ih]; ring

theorem orient (cc : Continuous c) (ref : c 0 = 1) (live : Alive c a)
    (x h : ℝ) (hx : |x| < a) (hh : |h| < a) (n : ℕ) :
    0 < walk c h n x := by
  let f (t : ℝ) := walk c (t*h) n (t*x)
  have z : f 0 = 1 := by simp [f,at_origin,ref]
  have o : f 1 = walk c h n x := by simp [f]
  by_contra! neg
  have value : 0 ∈ Set.Icc (f 1) (f 0) := ⟨by linarith,by linarith⟩
  obtain ⟨t,ht,eq⟩ := intermediate_value_Icc' zero_le_one
    (show Continuous f from deformation cc x h n).continuousOn value
  have less (u : ℝ) (p : |u| < a) : |t*u| < a := by
    rw [abs_mul,abs_of_nonneg ht.1]
    exact lt_of_le_of_lt (mul_le_of_le_one_left (abs_nonneg u) ht.2) p
  exact live _ _ (less x hx) (less h hh) n eq

theorem closed_sign (cc : Continuous c) (ref : c 0 = 1) (live : Alive c a)
    (ha : 0 < a) (x h : ℝ) (hx : |x| ≤ a) (hh : |h| ≤ a) (n : ℕ) :
    0 ≤ walk c h n x := by
  let f (t : ℝ) := walk c (t*h) n (t*x)
  have z : f 0 = 1 := by simp [f,at_origin,ref]
  have o : f 1 = walk c h n x := by simp [f]
  by_contra! neg
  have value : 0 ∈ Set.Icc (f 1) (f 0) := ⟨by linarith,by linarith⟩
  obtain ⟨t,ht,eq⟩ := intermediate_value_Icc' zero_le_one
    (show Continuous f from deformation cc x h n).continuousOn value
  have small : t < 1 := lt_of_le_of_ne ht.2 (by intro e; subst t; linarith)
  have less (u : ℝ) (p : |u| ≤ a) : |t*u| < a := by
    rw [abs_mul,abs_of_nonneg ht.1]
    exact lt_of_le_of_lt (mul_le_mul_of_nonneg_left p ht.1) (by nlinarith)
  exact live _ _ (less x hx) (less h hh) n eq

theorem from_identity (cc : Continuous c) (ref : c 0 = 1) (live : Alive c a)
    (ha : 0 < a) (left : ∀ h, mean c h (-a) = 0) (right : ∀ h, mean c h a = 0) :
    Test c a ∧ ∀ m : ℕ, 2 ≤ m → ∀ x, orbit c (4*a/m) m x = 0 := by
  have base : Test c a := ⟨ha,ref,right,left,fun x h hx hh =>
    closed_sign cc ref live ha x h hx hh 1⟩
  refine ⟨base,?_⟩
  intro m hm x
  have mp : (2:ℝ) ≤ m := by exact_mod_cast hm
  have p : 0 < (m:ℝ) := by linarith
  have l : 4*a/m ≤ 2*a := (div_le_iff₀ p).mpr (by nlinarith)
  apply cancel_selected base hm _ x
  intro y hy n
  apply closed_sign cc ref live ha _ _ hy
  rw [abs_of_pos (by positivity : 0 < 4*a/(m:ℝ)/2)]
  linarith

theorem witness : Alive cos (π/2) := by
  intro x h hx hh n
  rw [solution_walk ExchangeReduction.example_cos.2]
  have p (t : ℝ) (e : |t| < π/2) : 0 < cos t :=
    cos_pos_of_mem_Ioo (abs_lt.mp e)
  exact (mul_pos (p x hx) (pow_pos (p h hh) n)).ne'

/-- Independently hidden directions can have different magnitudes. -/
def word (f : ℝ → ℝ) : List ℝ → ℝ → ℝ
  | [] => f
  | h::hs => mean (word f hs) h

def leaves (f : ℝ → ℝ) : List ℝ → ℝ → List ℝ
  | [], x => [f x]
  | h::hs, x => leaves f hs (x+h) ++ leaves f hs (x-h)

theorem branches (F : ℝ → ℝ) (l : List ℝ) (x : ℝ) :
    ((leaves cos l x).map F).sum = 2^l.length * word (fun t => F (cos t)) l x := by
  induction l generalizing x with
  | nil => simp [leaves,word]
  | cons h l ih =>
    rw [leaves,List.map_append,List.sum_append,ih,ih,List.length_cons,pow_succ,word,mean]
    ring

theorem cosine_word (l : List ℝ) (x : ℝ) :
    word cos l x = cos x * (l.map cos).prod := by
  induction l generalizing x with
  | nil => simp [word]
  | cons h l ih =>
    rw [word,mean,ih,ih,List.map_cons,List.prod_cons,cos_add,cos_sub]
    ring

theorem zero_input (f : ℝ → ℝ) (even : ∀ x, f (-x) = f x)
    (anti : ∀ x, f (x+π) = -f x) (l : List ℝ) :
    (∀ x, word f l (-x) = word f l x) ∧
    (∀ x, word f l (x+π) = -word f l x) := by
  induction l with
  | nil => exact ⟨even,anti⟩
  | cons h l ih =>
    constructor
    · intro x
      rw [word,mean,mean,show -x+h= -(x-h) by ring,show -x-h= -(x+h) by ring,ih.1,ih.1]
      ring
    · intro x
      rw [word,mean,mean,show x+π+h=x+h+π by ring,show x+π-h=x-h+π by ring,ih.2,ih.2]
      ring

theorem first_reversal (F : ℝ → ℝ) (one : F 1 = 1) (odd : ∀ u, F (-u) = -F u) :
    walk (fun x => F (cos x)) (π/3) 2 (π/3) = (3*F (1/2)-1)/4 := by
  have e := twice (fun x => F (cos x)) (π/3) (π/3) 0
  norm_num [walk,show π/3+2*(π/3)=π by ring,show π/3-2*(π/3)= -(π/3) by ring,
    cos_pi_div_three,odd,one] at e
  norm_num [walk,mean,show π/3+π/3+π/3=π by ring,cos_pi_div_three,odd,one] at *
  linarith
end
end Identity
#print axioms Identity.deformation
#print axioms Identity.at_origin
#print axioms Identity.orient
#print axioms Identity.closed_sign
#print axioms Identity.from_identity
#print axioms Identity.witness
#print axioms Identity.branches
#print axioms Identity.cosine_word
#print axioms Identity.zero_input
#print axioms Identity.first_reversal

namespace Identity
open Real Threshold Tie
noncomputable section

/-- Only a scalar bound on clustered lists is needed once their one-sided limits are taken. -/
theorem no_jump {J L : ℝ} (l : 0 ≤ L) (j : 0 ≤ J)
    (test : ∀ n : ℕ, 0 < n →
      0 ≤ (3-2*L)*(n:ℝ)^2 - 2*n^3*J) : J = 0 := by
  by_contra! ne
  have jp := lt_of_le_of_ne j (Ne.symm ne)
  obtain ⟨n,hn⟩ := exists_nat_gt (3/(2*J))
  have np : (0:ℝ) < n := lt_trans (by positivity) hn
  have bad : (3-2*L)-2*n*J < 0 := by
    linarith [(div_lt_iff₀ (by positivity : 0 < 2*J)).mp hn]
  have neg := mul_neg_of_neg_of_pos bad (sq_pos_of_pos np)
  linarith [test n (by exact_mod_cast np)]

def Detects (F : ℝ → ℝ) : Prop := ∀ l : List ℝ, (l.map F).sum = 0 → l.sum = 0

theorem no_loss {F : ℝ → ℝ} (detect : Detects F) (l : List ℝ) (x : ℝ)
    (hx : cos x ≠ 0) (steps : ∀ h ∈ l, cos h ≠ 0) :
    word (fun t => F (cos t)) l x ≠ 0 := by
  have prod : (l.map cos).prod ≠ 0 := by
    induction l with
    | nil => simp
    | cons h tl ih =>
      rw [List.map_cons,List.prod_cons]
      exact mul_ne_zero (steps h (by simp)) (ih (fun t ht => steps t (by simp [ht])))
  intro z
  have e := branches F l x
  rw [z,mul_zero] at e
  have orig := detect _ e
  have base : (leaves cos l x).sum = 2^l.length * word cos l x := by
    have b := branches id l x
    rw [List.map_id] at b
    exact b
  rw [base,cosine_word] at orig
  exact (mul_ne_zero (by positivity : (2:ℝ)^l.length ≠ 0) (mul_ne_zero hx prod)) orig

def eqRecord (F : ℝ → ℝ) (xs ys : List ℝ) := (xs.map F).sum = (ys.map F).sum
def win (F : ℝ → ℝ) := 0 < walk (fun t => F (cos t)) (π/3) 2 (π/3)

theorem identity_collision {F G : ℝ → ℝ}
    (ff : F 1 = 1) (gg : G 1 = 1)
    (fo : ∀ u, F (-u) = -F u) (go : ∀ u, G (-u) = -G u)
    (high : 1 < 3*F (1/2)) (low : 3*G (1/2) < 1)
    (same : eqRecord F = eqRecord G) :
    ¬∃ D : {r // ∃ b : Bool, eqRecord (if b then F else G) = r} → Prop,
      ∀ b : Bool, D ⟨eqRecord (if b then F else G),b,rfl⟩ = win (if b then F else G) := by
  rw [Obelisk.recovery_iff_constant_on_fibres (fun b : Bool => eqRecord (if b then F else G))
     (fun b : Bool => win (if b then F else G))]
  intro f
  have e : win F = win G := f true false same
  have p : win F := by unfold win; rw [first_reversal _ ff fo]; linarith
  rw [e] at p
  unfold win at p
  rw [first_reversal _ gg go] at p
  linarith

end
end Identity
#print axioms Identity.no_jump
#print axioms Identity.no_loss
#print axioms Identity.identity_collision

namespace Identity
open Real Threshold Tie
noncomputable section

def KeepsPair (c : ℝ → ℝ) (r : ℝ) : Prop :=
  ∀ n : ℕ, 2 * walk c r n r = walk c r n 0 - walk c r n r

theorem symmetric_walk {c : ℝ → ℝ} (ev : ∀ x, c (-x) = c x) (r : ℝ) (n : ℕ) :
    ∀ x, walk c r n (-x) = walk c r n x := by
  induction n with
  | zero => exact ev
  | succ n ih =>
    intro x
    rw [walk,mean,mean,show -x+r= -(x-r) by ring,show -x-r= -(x+r) by ring,ih,ih]
    ring

theorem one_pair_orbit {c : ℝ → ℝ} {r θ : ℝ} (ref : c 0 = 1)
    (ev : ∀ x, c (-x) = c x) (keep : KeepsPair c r) (third : cos θ = 1/3) :
    ∀ k n : ℕ, walk c r n (k*r) = walk cos θ n (k*θ) := by
  let P (k : ℕ) := ∀ n : ℕ, walk c r n (k*r) = walk cos θ n (k*θ)
  have trig (n : ℕ) : 3 * walk cos θ n θ = walk cos θ n 0 := by
    rw [solution_walk ExchangeReduction.example_cos.2,solution_walk ExchangeReduction.example_cos.2,
      cos_zero,third]
    ring
  have at0 (f : ℝ → ℝ) (s : ℝ) (even : ∀ x, f (-x) = f x) (n : ℕ) :
      walk f s (n+1) 0 = walk f s n s := by
    rw [walk,mean,zero_add,zero_sub,symmetric_walk even]
    ring
  have base (n : ℕ) : walk c r n 0 = walk cos θ n 0 := by
    induction n with
    | zero => simp [walk,ref]
    | succ n ih =>
      rw [at0 c r ev,at0 cos θ cos_neg]
      linarith [trig n,keep n]
  have p0 : P 0 := by
    intro n
    simpa only [Nat.cast_zero,zero_mul] using base n
  have p1 : P 1 := by
    intro n
    simp only [Nat.cast_one,one_mul]
    linarith [trig n,keep n,base n]
  have step (f : ℝ → ℝ) (s : ℝ) (k n : ℕ) :
      walk f s n (((k+2 : ℕ) : ℝ)*s) =
      2 * walk f s (n+1) (((k+1 : ℕ) : ℝ)*s) - walk f s n (k*s) := by
    rw [walk,mean,show ((k+1 : ℕ) : ℝ)*s+s=((k+2 : ℕ) : ℝ)*s by push_cast; ring,
      show ((k+1 : ℕ) : ℝ)*s-s=k*s by push_cast; ring]
    ring
  have pairs (k : ℕ) : P k ∧ P (k+1) := by
    induction k with
    | zero => exact ⟨p0,p1⟩
    | succ k ih =>
      refine ⟨ih.2,?_⟩
      intro n
      change walk c r n (((k+2 : ℕ) : ℝ)*r) = walk cos θ n (((k+2 : ℕ) : ℝ)*θ)
      rw [step c r k n,step cos θ k n]
      exact congrArg₂ (fun x y : ℝ => 2*x-y) (ih.2 (n+1)) (ih.1 n)
  exact fun k => (pairs k).1

end
end Identity
#print axioms Identity.symmetric_walk
#print axioms Identity.one_pair_orbit

namespace Identity
theorem four_sites {D b : ℝ} (tie : D = 0)
    (tests : ∀ m : ℤ, 0 ≤ 2 * (m:ℝ)^2 * D + 1 + 2*m*b) : b = 0 := by
  subst D
  have aux (z : ℝ) (hh : ∀ m : ℤ, 0 ≤ 1 - 2*m*z) : z ≤ 0 := by
    by_contra! hz
    obtain ⟨m,hm⟩ := exists_int_gt (1 / (2*z))
    linarith [(div_lt_iff₀ (by positivity : 0 < 2*z)).mp hm,hh m]
  apply le_antisymm
  · apply aux
    intro m
    have q := tests (-m)
    rw [Int.cast_neg] at q
    linarith
  · have u : -b ≤ 0 := aux (-b) (by intro m; linarith [tests m])
    linarith
end Identity
#print axioms Identity.four_sites
