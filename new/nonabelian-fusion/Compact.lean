import Charts
import Cluster
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp

/- Ordered affine configurations modulo Aff(1) in the product
of projective anchored ratio lines. The last marking is infinity. -/
set_option autoImplicit false
open Filter Topology Set
noncomputable section
namespace Stable

abbrev P := ℂ × ℝ
def pack (z : ℂ) : P := (z / ((1 + ‖z‖ : ℝ) : ℂ)^2, (1 + ‖z‖)⁻¹)
def read (p : P) : ℂ := p.1 / (p.2 : ℂ)^2

theorem unpack (z : ℂ) : read (pack z) = z := by
  have h : ((1 + ‖z‖ : ℝ) : ℂ) ≠ 0 := by exact_mod_cast (by positivity : 1 + ‖z‖ ≠ 0)
  simp only [read, pack, Complex.ofReal_inv, inv_pow, div_inv_eq_mul]
  exact div_mul_cancel₀ _ (pow_ne_zero 2 h)

theorem bounded (z : ℂ) : pack z ∈ Metric.closedBall (0:P) 1 := by
  rw [Metric.mem_closedBall, Prod.dist_eq, max_le_iff]
  simp only [pack, Prod.fst_zero, Prod.snd_zero,dist_zero_right,norm_div,norm_pow,
    Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity : 0 < 1 + ‖z‖),norm_inv]
  constructor
  · rw [div_le_iff₀ (by positivity)]
    nlinarith [norm_nonneg z]
  · exact inv_le_one_of_one_le₀ (by simp)

variable {I : Type}
abbrev Ambient (I : Type) := I → I → I → P
abbrev Conf (I : Type) := {z : I → ℂ // Function.Injective z}
def delta (z : Conf I) (a b : I) := z.val b - z.val a
theorem nz (z : Conf I) {a b : I} (h : b ≠ a) : delta z a b ≠ 0 :=
  sub_ne_zero.mpr (z.property.ne h)
def embed (z : Conf I) : Ambient I := fun a i k => pack (delta z a i / delta z a k)
def base (I : Type) := closure (range (embed (I := I)))
theorem compact (I : Type) : IsCompact (base I) := by
  apply (isCompact_pi_infinite (fun _ : I => isCompact_pi_infinite (fun _ : I =>
    isCompact_pi_infinite (fun _ : I => isCompact_closedBall (0:P) 1)))).closure_of_subset
  rintro _ ⟨z,rfl⟩ a i k
  exact bounded _

theorem identifies (z w : Conf I) {a k : I} (h : k ≠ a) :
    embed z = embed w ↔ ∃ b c : ℂ, c ≠ 0 ∧ ∀ i, w.val i = b + c * z.val i := by
  constructor
  · intro e
    refine ⟨w.val a - delta w a k / delta z a k * z.val a,
      delta w a k / delta z a k,div_ne_zero (nz w h) (nz z h),fun i => ?_⟩
    have r := congrArg (fun x : Ambient I => read (x a i k)) e
    simp only [embed, unpack] at r
    have hz := nz z h
    have hw := nz w h
    rw [div_eq_div_iff hz hw] at r
    unfold delta at r hz ⊢
    field_simp
    linear_combination -r
  · rintro ⟨b,c,hc,f⟩
    funext a i k
    have eq (j : I) : delta w a j = c * delta z a j := by
      simp only [delta,f]; ring
    simp only [embed,eq,mul_div_mul_left _ _ hc]

variable {x : Ambient I}
def r (a i k : I) (x : Ambient I) := read (x a i k)
def ok (a i k : I) (x : Ambient I) := 0 < (x a i k).2
theorem cv (a i k : I) : Continuous (fun x : Ambient I => (x a i k).2) := by fun_prop
theorem stays {a i k : I} (h : ok a i k x) : ∀ᶠ y in 𝓝 x, ok a i k y :=
  (cv a i k).continuousAt.eventually (lt_mem_nhds h)
theorem cr {a i k : I} (h : ok a i k x) : ContinuousAt (r a i k) x := by
  unfold r read
  have c : ContinuousAt (fun x : Ambient I => (x a i k).1) x := (show Continuous (fun x : Ambient I => (x a i k).1) by fun_prop).continuousAt
  exact c.div ((Complex.continuous_ofReal.comp (cv a i k)).continuousAt.pow 2)
    (pow_ne_zero 2 (Complex.ofReal_ne_zero.mpr (ne_of_gt h)))

@[simp] theorem re (a i k : I) (z : Conf I) :
    r a i k (embed z) = delta z a i / delta z a k := unpack _

theorem extend (hx : x ∈ base I) {f g : Ambient I → ℂ}
    (cf : ContinuousAt f x) (cg : ContinuousAt g x)
    (e : ∀ z : Conf I, f (embed z) = g (embed z)) : f x = g x := by
  apply tendsto_nhds_unique_of_frequently_eq cf cg
  exact (mem_closure_iff_frequently.mp hx).mono (by rintro _ ⟨z,rfl⟩; exact e z)

theorem weight (hx : x ∈ base I) {a i k : I} (h : ok a i k x) :
    (x a i k).2 * (1 + ‖r a i k x‖) = 1 := by
  apply tendsto_nhds_unique_of_frequently_eq
    ((cv a i k).continuousAt.mul (continuousAt_const.add (cr h).norm))
    (continuousAt_const (y := (1:ℝ)))
  apply (mem_closure_iff_frequently.mp hx).mono
  rintro _ ⟨z,rfl⟩
  change (embed z a i k).2 * (1 + ‖r a i k (embed z)‖) = 1
  rw [re]; exact inv_mul_cancel₀ (by positivity : 1 + ‖delta z a i / delta z a k‖ ≠ 0)

theorem reverse (hx : x ∈ base I) {a i k : I} (hi : i ≠ a) (hk : k ≠ a) :
    (x a i k).2 + (x a k i).2 = 1 := by
  apply tendsto_nhds_unique_of_frequently_eq
    ((cv a i k).continuousAt.add (cv a k i).continuousAt) (continuousAt_const (y := (1:ℝ)))
  apply (mem_closure_iff_frequently.mp hx).mono
  rintro _ ⟨z,rfl⟩
  change (embed z a i k).2 + (embed z a k i).2 = 1
  simp only [embed,pack,norm_div]
  have b := norm_pos_iff.mpr (nz z hi)
  have c := norm_pos_iff.mpr (nz z hk)
  field_simp
  ring

theorem small {z : Conf I} {a i k : I} (hk : k ≠ a)
    (h : ‖delta z a i‖ ≤ ‖delta z a k‖) : 1/2 ≤ (embed z a i k).2 := by
  simp only [embed,pack,norm_div]
  rw [one_div,inv_le_inv₀ (by norm_num) (by positivity)]
  linarith [(div_le_one (norm_pos_iff.mpr (nz z hk))).mpr h]

structure Edge (I : Type) where
  S : Finset I
  large : 1 < S.card
  proper : ∃ k : I, k ∉ S

namespace Edge
variable (e : Edge I)
def a : I := (Finset.one_lt_card.mp e.large).choose
theorem inside : e.a ∈ e.S := (Finset.one_lt_card.mp e.large).choose_spec.1
abbrev Inner := {i : I // i ∈ e.S ∧ i ≠ e.a}
abbrev Outer := {k : I // k ∉ e.S}
abbrev Pair := e.Inner × e.Outer
instance : Nonempty e.Inner := by
  obtain ⟨i,h,ne⟩ := (Finset.one_lt_card.mp e.large).choose_spec.2
  exact ⟨⟨i,h,Ne.symm ne⟩⟩
instance : Nonempty e.Outer := by obtain ⟨k,h⟩ := e.proper; exact ⟨⟨k,h⟩⟩
theorem out (k : e.Outer) : k.val ≠ e.a := fun h => k.property (h ▸ e.inside)

def node (x : Ambient I) := ∀ (i : e.Inner) (k : e.Outer), (x e.a i k).2 = 1
def eqn (p : e.Pair) := r e.a p.1 p.2
structure Good (p : e.Pair) (x : Ambient I) : Prop where
  inn : ∀ i : e.Inner, ok e.a i p.1 x
  ext : ∀ k : e.Outer, ok e.a p.2 k x
  mid : ok e.a p.1 p.2 x

variable [Finite I]
theorem covers (hx : x ∈ base I) (h : e.node x) : ∃ p, e.Good p x := by
  have f : ∃ᶠ y in 𝓝 x, ∃ p : e.Pair, (∀ i : e.Inner, 1/2 ≤ (y e.a i p.1).2) ∧
      (∀ k : e.Outer, 1/2 ≤ (y e.a p.2 k).2) := by
    apply (mem_closure_iff_frequently.mp hx).mono
    rintro _ ⟨z,rfl⟩
    obtain ⟨i,hi⟩ := Finite.exists_max (fun i : e.Inner => ‖delta z e.a i‖)
    obtain ⟨k,hk⟩ := Finite.exists_min (fun k : e.Outer => ‖delta z e.a k‖)
    exact ⟨(i,k),fun j => small i.property.2 (hi j),fun l => small (e.out l) (hk l)⟩
  obtain ⟨p,hp⟩ := frequently_exists.mp f
  refine ⟨p,fun i => lt_of_lt_of_le (by norm_num : (0:ℝ) < 1/2) ?_,
    fun k => lt_of_lt_of_le (by norm_num : (0:ℝ) < 1/2) ?_, ?_⟩
  · exact le_of_tendsto_of_tendsto_of_frequently tendsto_const_nhds
      (cv _ _ _).continuousAt (hp.mono fun _ h => h.1 i)
  · exact le_of_tendsto_of_tendsto_of_frequently tendsto_const_nhds
      (cv _ _ _).continuousAt (hp.mono fun _ h => h.2 k)
  · unfold ok; rw [h]; norm_num

omit [Finite I] in
theorem divisor (hx : x ∈ base I) (p : e.Pair) (h : e.Good p x) :
    e.eqn p x = 0 ↔ e.node x := by
  constructor
  · intro hz i k
    let f := fun y => r e.a i p.1 y * e.eqn p y * r e.a p.2 k y
    have c : ContinuousAt f x := ((cr (h.inn i)).mul (cr h.mid)).mul (cr (h.ext k))
    have w : (x e.a i k).2 * (1 + ‖f x‖) = 1 := by
      apply tendsto_nhds_unique_of_frequently_eq
        ((cv e.a i k).continuousAt.mul (continuousAt_const.add c.norm))
        (continuousAt_const (y := (1:ℝ)))
      apply (mem_closure_iff_frequently.mp hx).mono
      rintro _ ⟨z,rfl⟩
      change (embed z e.a i k).2 * (1 + ‖f (embed z)‖) = 1
      have eq : f (embed z) = r e.a i k (embed z) := by
        simp only [f,eqn,re]
        have := nz z p.1.property.2
        have := nz z (e.out p.2)
        have := nz z (e.out k)
        field_simp
      rw [eq,re]
      exact inv_mul_cancel₀ (by positivity : 1 + ‖delta z e.a i / delta z e.a k‖ ≠ 0)
    simpa [f,hz] using w
  · intro H
    have w := weight hx h.mid
    rw [H p.1 p.2] at w
    simpa [eqn] using w

abbrev Frame := Option e.Pair
def valid (p : e.Frame) (x : Ambient I) : Prop :=
  match p with
  | none => ¬e.node x
  | some i => e.Good i x
def t (p : e.Frame) : Ambient I → ℂ :=
  match p with
  | none => fun _ => 1
  | some i => e.eqn i

def u (p q : e.Frame) (x : Ambient I) : ℂ :=
  match p,q with
  | none,_ => e.t q x
  | some i,none => (e.eqn i x)⁻¹
  | some i,some j => r e.a j.1 i.1 x * r e.a i.2 j.2 x

theorem openFrame (p : e.Frame) (h : e.valid p x) : ∀ᶠ y in 𝓝 x, e.valid p y := by
  cases p with
  | none =>
    change ¬∀ (i : e.Inner) (k : e.Outer), (x e.a i k).2 = 1 at h
    push Not at h
    obtain ⟨i,k,ne⟩ := h
    filter_upwards [(cv e.a i k).continuousAt.eventually_ne ne] with y hy
    exact fun g => hy (g i k)
  | some p =>
    change e.Good p x at h
    filter_upwards [eventually_all.mpr (fun i => stays (h.inn i)),
      eventually_all.mpr (fun k => stays (h.ext k)),stays h.mid] with y a b c
    exact (show e.Good p y from ⟨a,b,c⟩)

variable {e}
omit [Finite I] in
theorem zero {p : e.Frame} (hx : x ∈ base I) (h : e.valid p x) :
    e.t p x = 0 ↔ e.node x := by
  cases p with
  | none => exact iff_of_false one_ne_zero h
  | some p => exact e.divisor hx p h

omit [Finite I] in
theorem ct {p : e.Frame} (h : e.valid p x) : ContinuousAt (e.t p) x := by
  cases p with
  | none => exact continuousAt_const
  | some p => exact cr (show e.Good p x from h).mid

omit [Finite I] in
theorem cu {p q : e.Frame} (hx : x ∈ base I) (h : e.valid p x) (g : e.valid q x) :
    ContinuousAt (e.u p q) x := by
  cases p with
  | none => exact ct g
  | some i =>
    change e.Good i x at h
    cases q with
    | none => exact (cr h.mid).inv₀ (mt (e.divisor hx i h).mp g)
    | some j => exact (cr (h.inn j.1)).mul (cr (h.ext j.2))

omit [Finite I] in
theorem regular (p : e.Frame) (z : Conf I) : e.t p (embed z) ≠ 0 := by
  cases p with
  | none => exact one_ne_zero
  | some i =>
    simp only [t,eqn,re]
    exact div_ne_zero (nz z i.1.property.2) (nz z (e.out i.2))

omit [Finite I] in
theorem onConf (p q : e.Frame) (z : Conf I) :
    e.u p q (embed z) = e.t q (embed z) / e.t p (embed z) := by
  cases p with
  | none => simp [u,t]
  | some i =>
    cases q with
    | none => simp [u,t]
    | some j =>
      simp only [u,t,eqn,re]
      have := nz z i.1.property.2
      have := nz z (e.out j.2)
      have := nz z (e.out i.2)
      field_simp

variable {p q b : e.Frame}
omit [Finite I] in
theorem transition (hx : x ∈ base I) (h : e.valid p x) (g : e.valid q x) :
    e.u p q x * e.t p x = e.t q x := by
  apply extend hx ((cu hx h g).mul (ct h)) (ct g)
  intro z
  rw [Pi.mul_apply,onConf,div_mul_cancel₀ _ (regular p z)]

omit [Finite I] in
theorem cocycle (hx : x ∈ base I) (h : e.valid p x) (g : e.valid q x) (l : e.valid b x) :
    e.u q b x * e.u p q x = e.u p b x := by
  apply extend hx ((cu hx g l).mul (cu hx h g)) (cu hx h l)
  intro z
  rw [Pi.mul_apply,onConf,onConf,onConf,← mul_div_assoc,div_mul_cancel₀ _ (regular q z)]

omit [Finite I] in
theorem unit (hx : x ∈ base I) (h : e.valid p x) : e.u p p x = 1 := by
  apply extend hx (cu hx h h) (continuousAt_const (y := (1:ℂ)))
  intro z
  rw [onConf,div_self (regular p z)]

omit [Finite I] in
theorem invertible (hx : x ∈ base I) (h : e.valid p x) (g : e.valid q x) :
    e.u p q x ≠ 0 := by
  intro he
  have r := cocycle hx h g h
  rw [he,mul_zero,unit hx h] at r
  exact zero_ne_one r

end Edge
#print axioms compact
#print axioms identifies
#print axioms Edge.covers
#print axioms Edge.zero
#print axioms Edge.openFrame
#print axioms Edge.cu
#print axioms Edge.transition
#print axioms Edge.cocycle
#print axioms Edge.invertible
end Stable
