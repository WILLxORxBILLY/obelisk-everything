import StabilizerCeiling
import Obelisk.Recovery

/-! Exact readback in the row normal form. Each supported input is
assigned a level, with an exact decoder on the attained levels. -/
namespace Reduction
open Finset RecordFuture.Histogram
noncomputable section
open scoped Classical

def Recovers {A B C : Type} (f : A → B) (g : A → C) :=
  ∃ d : {b // ∃ a, f a = b} → C, ∀ a, d ⟨f a,a,rfl⟩ = g a

theorem collision {A B : Type} (f : A → B) {a b : A}
    (eq : f a = f b) (ne : a ≠ b) : ¬ Recovers f id := by
  intro h
  exact ne ((Obelisk.recovery_iff_constant_on_fibres f id).mp h a b eq)

theorem capacity {A B : Type} [Fintype B] (S : Finset A)
    (f : S → B) (h : Recovers f id) : S.card ≤ Fintype.card B := by
  have inj : Function.Injective f :=
    fun a b eq => (Obelisk.recovery_iff_constant_on_fibres f id).mp h a b eq
  simpa using Fintype.card_le_of_injective f inj

variable {m : ℕ}
def supp (v : Row m) := univ.filter (fun x => power (v x) ≠ 0)
def Readable (v : Row m) := ∃ f : supp v → Qub m, Recovers f id
lemma small (v : Row m) (hr : Readable v) : (supp v).card ≤ 2^m := by
  obtain ⟨f,h⟩ := hr
  simpa [Qub,Bit,ZMod.card] using capacity _ f h

abbrev P := I × I
def go (x : X) (p : P) := x + swap p.1 p.2
lemma back (x : X) (p : P) : go (go x p) p = x := by simp [go,add_assoc,twice]
lemma diff (x : X) (p : P) (h : p.1 ≠ p.2) : go x p ≠ x := by
  intro he
  have hh : swap p.1 p.2 = 0 := add_left_cancel (he.trans (add_zero x).symm)
  have t := congrFun hh p.1
  simp [swap,e,h] at t

lemma endpoints (x : X) (p q : P) (hp : p.1 ≠ p.2)
    (same : go x p = go x q) :
    (p.1 = q.1 ∨ p.1 = q.2) ∧ (p.2 = q.1 ∨ p.2 = q.2) := by
  have he : swap p.1 p.2 = swap q.1 q.2 := add_left_cancel same
  constructor
  · by_contra! h
    have := congrFun he p.1
    simp [swap,e,h.1,h.2,hp] at this
  · by_contra! h
    have := congrFun he p.2
    simp [swap,e,h.1,h.2,Ne.symm hp] at this

def live (S : Finset X) (x : X) := univ.filter fun p : P => p.1 ≠ p.2 ∧ go x p ∈ S

lemma degree (S : Finset X) (x : X) (hx : x ∈ S) :
    (live S x).card ≤ (S.card-1)*2 := by
  let f : P → X × Bool := fun p => (go x p, decide (p.1 < p.2))
  have h : Set.MapsTo f ↑(live S x) ↑((S.erase x) ×ˢ (univ : Finset Bool)) := by
    intro p hp
    obtain ⟨a,b⟩ := (mem_filter.mp hp).2
    exact mem_product.mpr ⟨mem_erase.mpr ⟨diff x p a,b⟩,mem_univ _⟩
  have hi : Set.InjOn f ↑(live S x) := by
    intro p hp q _ eq
    have ne := (mem_filter.mp hp).2.1
    have t := endpoints x p q ne (congrArg Prod.fst eq)
    have u : decide (p.1 < p.2) = decide (q.1 < q.2) := congrArg Prod.snd eq
    apply Prod.ext <;> grind
  simpa [card_erase_of_mem hx] using card_le_card_of_injOn f h hi

def load (v : Row m) (x : X) (p : P) :=
  if p ∈ live (supp v) x then power (v x) else 0

lemma splitEntry (v : Row m) (H : I → I → Reader m) (x : X) (p : P) :
    2 * term v H x p.1 p.2 ≤ load v x p + load v (go x p) p := by
  have h := (H p.1 p.2).contract (v x) (v (go x p))
  have a := ppos (v x)
  have b := ppos (v (go x p))
  simp only [load,live,mem_filter,mem_univ,true_and,back,supp,term]
  by_cases ne : p.1 = p.2
  · simp [ne]
  simp only [ne,↓reduceIte]
  change 2 * (H p.1 p.2).entry (v x) (v (go x p)) ≤ _
  by_cases a0 : power (v x) = 0
  · simp [a0] at h; simp [h,a0]
  by_cases b0 : power (v (go x p)) = 0
  · simp [b0] at h; simp [h,b0]
  simp [ne,a0,b0]
  nlinarith [sq_nonneg (power (v x) - power (v (go x p)))]

lemma rowBound (v : Row m) (H : I → I → Reader m) (hr : Readable v) :
    contrast v H ≤ ((2:ℝ)^m - 1)*2 * ∑ x, power (v x) := by
  have each (x : X) : ∑ p, load v x p ≤ ((2:ℝ)^m-1)*2 * power (v x) := by
    by_cases hx : power (v x) = 0
    · simp [load,hx]
    have hs : x ∈ supp v := mem_filter.mpr ⟨mem_univ _,hx⟩
    have hn := card_pos.mpr (show (supp v).Nonempty from ⟨x,hs⟩)
    have c := degree (supp v) x hs
    have h := small v hr
    have r : ((live (supp v) x).card : ℝ) ≤ (2^m-1:ℝ)*2 := by
      have b : (((live (supp v) x).card : ℝ) + 2) ≤ (2:ℝ)^m*2 := by
        exact_mod_cast (show (live (supp v) x).card + 2 ≤ 2^m*2 by omega)
      linarith
    simpa [load,← sum_filter] using mul_le_mul_of_nonneg_right r (ppos (v x))
  have h := sum_le_sum (s := univ) fun x _ =>
    sum_le_sum (s := univ) fun p _ => splitEntry v H x p
  have rev : ∑ x, ∑ p, load v (go x p) p = ∑ x, ∑ p, load v x p := by
    rw [sum_comm,sum_comm (f := fun x p => load v x p)]
    apply sum_congr rfl
    intro p _
    exact Equiv.sum_comp (Equiv.addRight (swap p.1 p.2)) (fun x => load v x p)
  simp only [← mul_sum,sum_add_distrib,rev] at h
  have e' := sum_le_sum (s := univ) fun x _ => each x
  rw [← mul_sum] at e'
  simp only [P,Fintype.sum_prod_type] at h e'
  unfold contrast
  linarith

theorem thresholdEight {F : Type} [Fintype F]
    (v : F → Row m) (H : F → I → I → Reader m)
    (read : ∀ a, Readable (v a))
    (normal : ∑ a, ∑ x, power (v a x) = 1) (low : m < 3) :
    (∑ a, contrast (v a) (H a)) / 56 ≤ (3:ℝ)/28 ∧
    (3:ℝ)/28 < 13148/78125 ∧
    ∀ x i j, i ≠ j → (13148:ℝ)/78125 <
       (↑(orient x i j + orient x j i) : ℝ) / 62500000^2 := by
  have h := sum_le_sum (s := univ) fun a _ => rowBound (v a) (H a) (read a)
  rw [← mul_sum,normal] at h
  refine ⟨?_,by norm_num,?_⟩
  · interval_cases m <;> norm_num at h <;> linarith
  · intro x i j ne
    obtain ⟨_,_,_,h1,h2⟩ := threeQubit x i j ne
    exact h1.trans h2

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms collision
#print axioms capacity
#print axioms rowBound
#print axioms thresholdEight
#print axioms RecordFuture.Histogram.publicCeiling
#print axioms RecordFuture.Histogram.attained
#print axioms RecordFuture.Histogram.threeQubit

/-! Two inputs in the even frame. A report is a fibre of refined flags.
The stabilizer bound below uses the actual joint Pauli equations, without
postulating equality of the two probabilities on a common branch. -/
theorem shared {v : Row m} (hv : PureStabilizer v) (x y : X)
    (hx : power (v x) ≠ 0) (hy : power (v y) ≠ 0) : power (v x) = power (v y) := by
  have ht : Stabilized v := by simpa using translated hv 0
  have h := affine ht x hx y
  split at h <;> grind

theorem commonPart {F : Type} [Fintype F] (A : F → Row m) (H : F → Reader m)
    (stab : ∀ f, PureStabilizer (A f)) (x y : X) :
    ∑ f, (H f).entry (A f x) (A f y) ≤
      min (∑ f, power (A f x)) (∑ f, power (A f y)) := by
  have h (f : F) : (H f).entry (A f x) (A f y) ≤ power (A f x) ∧
      (H f).entry (A f x) (A f y) ≤ power (A f y) := by
    have k := (H f).contract (A f x) (A f y)
    have a := ppos (A f x)
    have b := ppos (A f y)
    by_cases hx : power (A f x) = 0
    · simp [hx] at k; simp [k,a,b]
    by_cases hy : power (A f y) = 0
    · simp [hy] at k; simp [k,a,b]
    have t := shared (stab f) x y hx hy
    rw [t] at k
    constructor <;> nlinarith
  exact le_min (sum_le_sum fun f _ => (h f).1) (sum_le_sum fun f _ => (h f).2)

theorem zeroMemory (v : Row 0) (read : Readable v) (x y : X) (ne : x ≠ y)
    (H : Reader 0) : H.entry (v x) (v y) = 0 := by
  have h := H.contract (v x) (v y)
  by_cases hx : power (v x) = 0
  · simpa [hx] using h
  by_cases hy : power (v y) = 0
  · simpa [hy] using h
  have a : ({x,y} : Finset X) ⊆ supp v := by
    intro z hz
    simp only [mem_insert, mem_singleton] at hz
    rcases hz with rfl|rfl <;> simp [supp] <;> assumption
  have c := (card_le_card a).trans (small v read)
  simp [ne] at c

theorem emulator (p q : ℝ) (hp : 0 ≤ p) (hq : 0 ≤ q) :
    0 ≤ min p q ∧ 0 ≤ p-min p q ∧ 0 ≤ q-min p q ∧
    min p q+(p-min p q) = p ∧ min p q+(q-min p q) = q := by
  exact ⟨le_min hp hq,sub_nonneg.mpr (min_le_left ..),sub_nonneg.mpr (min_le_right ..),
    by ring,by ring⟩

def bits (b : Bool) : Qub 1 := fun _ => if b then 1 else 0
theorem oneLevelBit : Recovers bits id := by
  apply (Obelisk.recovery_iff_constant_on_fibres bits id).mpr
  intro a b h
  have t := congrFun h 0
  cases a <;> cases b <;> simp_all [bits]

/-- Any two-column public law. A per-report diagonal square-root filter
uses two orthogonal levels. The score is its pullback on the level swap. -/
theorem binaryFilter (p q : ℝ) (hp : 0 ≤ p) (hq : 0 ≤ q) :
    (Real.sqrt p)^2 = p ∧ (Real.sqrt q)^2 = q ∧
    min p q ≤ Real.sqrt p * Real.sqrt q ∧
    (min p q < Real.sqrt p * Real.sqrt q ↔ 0 < p ∧ 0 < q ∧ p ≠ q) := by
  have t := Real.sq_sqrt hp
  have u := Real.sq_sqrt hq
  have a := Real.sqrt_nonneg p
  have b := Real.sqrt_nonneg q
  have h : (Real.sqrt p * Real.sqrt q)^2 = p*q := by rw [mul_pow,t,u]
  have nn := mul_nonneg a b
  refine ⟨t,u,?_,?_⟩
  · rcases le_total p q with l|l
    · rw [min_eq_left l]; nlinarith [mul_le_mul_of_nonneg_left l hp]
    · rw [min_eq_right l]; nlinarith [mul_le_mul_of_nonneg_right l hq]
  · constructor
    · intro lt
      refine ⟨?_,?_,?_⟩
      · by_contra! l
        have := le_antisymm l hp
        simp [this,min_eq_left hq] at lt
      · by_contra! l
        have := le_antisymm l hq
        simp [this,min_eq_right hp] at lt
      · rintro rfl
        simp [← sq,t] at lt
    · rintro ⟨l,r,d⟩
      rcases lt_or_gt_of_ne d with g|g
      · rw [min_eq_left g.le]; nlinarith [mul_lt_mul_of_pos_left g l]
      · rw [min_eq_right g.le]; nlinarith [mul_lt_mul_of_pos_right g r]

/-- Reports in order 00,01,10,11. The two columns are reversals. -/
theorem twoCharges (t : ℝ) (ht : 0 < t) (hu : t < 1/2) :
    let a := (1-t)^2
    let b := (1-t)*t
    let c := t^2
    a+b+b+c = 1 ∧
    min a c + min b b + min b b + min c a = 2*t ∧
    Real.sqrt a * Real.sqrt c + Real.sqrt b * Real.sqrt b +
      Real.sqrt b * Real.sqrt b + Real.sqrt c * Real.sqrt a = 4*t*(1-t) ∧
    2*t < 4*t*(1-t) ∧ Recovers bits id := by
  have h : 0 ≤ 1-t := by linarith
  have d : t^2 ≤ (1-t)^2 := by nlinarith
  dsimp only
  refine ⟨by ring,?_,?_,by nlinarith,oneLevelBit⟩
  · rw [min_eq_right d,min_self,min_eq_left d]; ring
  · rw [Real.sqrt_sq h,Real.sqrt_sq ht.le,← sq (Real.sqrt ((1-t)*t)),
      Real.sq_sqrt (mul_nonneg h ht.le)]
    ring

#print axioms commonPart
#print axioms zeroMemory
#print axioms emulator
#print axioms binaryFilter
#print axioms twoCharges

theorem grouped {G F : Type} [Fintype F] [Fintype G] (A : G → F → Row m)
    (H : G → F → Reader m) (stab : ∀ g f, PureStabilizer (A g f))
    (x y : X) (p q : G → ℝ)
    (px : ∀ g, ∑ f, power (A g f x) = p g) (py : ∀ g, ∑ f, power (A g f y) = q g) :
    (∑ g, ∑ f, (H g f).entry (A g f x) (A g f y)) ≤ ∑ g, min (p g) (q g) := by
  apply sum_le_sum
  intro g _
  rw [← px,← py]
  exact commonPart _ _ (stab g) x y

theorem filterSharp {G F : Type} [Fintype F] [Fintype G] (u v : G → F → ℝ) :
    (∑ g, ∑ f, u g f * v g f) ≤
    ∑ g, Real.sqrt (∑ f, u g f ^ 2) * Real.sqrt (∑ f, v g f ^ 2) := by
  apply sum_le_sum
  intro g _
  have h := sum_mul_sq_le_sq_mul_sq univ (u g) (v g)
  rw [← Real.sqrt_mul (sum_nonneg fun i _ => sq_nonneg _)]
  exact le_trans (le_abs_self _) (by rw [← Real.sqrt_sq_eq_abs]; exact Real.sqrt_le_sqrt h)

theorem crowded (f : I → Qub 2) : ∃ i j, f i = f j ∧ i ≠ j := by
  by_contra! h
  have hi : Function.Injective f := fun i j e => h i j e
  have t := Fintype.card_le_of_injective f hi
  simp [I,Qub,Bit,ZMod.card] at t

theorem strictExample :
    (2:ℝ)*(1/5) = 2/5 ∧ 4*(1/5:ℝ)*(1-1/5) = 16/25 ∧
    (2:ℝ)/5 < 16/25 ∧ ¬ Recovers (fun _ : Bool => ()) id ∧ Recovers bits id := by
  exact ⟨by norm_num,by norm_num,by norm_num,
    collision _ (a := false) (b := true) rfl (by decide),oneLevelBit⟩

#print axioms grouped
#print axioms filterSharp
#print axioms crowded
#print axioms strictExample
#print axioms RecordFuture.Histogram.Twist.obstruction
#print axioms RecordFuture.Histogram.Twist.gauge
end
end Reduction

namespace Reduction
open Finset RecordFuture.Histogram
noncomputable section
open scoped Classical
variable {m : ℕ} {J : Type} [Fintype J]

/-- Readout as an isometric amplitude table. Stack all the Kraus rows of
the decoding measurement by guessed input x and residual index j.
Only unit column lengths and perfect success on the actual row are used. -/
def Perfect (v : Row m) (B : X → J → Qub m → ℂ) :=
  (∀ y, ∑ x, ∑ j, ‖B x j y‖ ^ 2 = 1) ∧
  (∀ x, ∑ j, ‖∑ y, B x j y * v x y‖ ^ 2 = power (v x))

theorem physicalRead {v : Row m} {B : X → J → Qub m → ℂ} (ok : Perfect v B) :
    Readable v := by
  let tr := fun x => ∑ j, ∑ y, ‖B x j y‖^2
  have total : ∑ x, tr x = (Fintype.card (Qub m) : ℝ) := by
    unfold tr
    simp_rw [sum_comm (s := (univ : Finset J)) (t := (univ : Finset (Qub m)))]
    rw [sum_comm]
    simp [ok.1]
  have one (x : X) (hx : x ∈ supp v) : 1 ≤ tr x := by
    have hp := lt_of_le_of_ne (ppos (v x)) (mem_filter.mp hx).2.symm
    apply le_of_mul_le_mul_right _ hp
    rw [one_mul]
    calc
      _ = ∑ j, ‖∑ y, B x j y * v x y‖^2 := (ok.2 x).symm
      _ ≤ tr x * power (v x) := by
        unfold tr
        rw [sum_mul]
        apply sum_le_sum
        intro j _
        have t : ‖∑ y, B x j y * v x y‖ ≤ ∑ y, ‖B x j y‖ * ‖v x y‖ := by
          simpa only [Complex.norm_mul] using norm_sum_le univ (fun y => B x j y * v x y)
        exact (pow_le_pow_left₀ (norm_nonneg _) t 2).trans
          (sum_mul_sq_le_sq_mul_sq univ (fun y => ‖B x j y‖) (fun y => ‖v x y‖))
  have h : ((supp v).card : ℝ) ≤ (Fintype.card (Qub m) : ℝ) := by
    calc
      _ = ∑ _x ∈ supp v, (1:ℝ) := by simp
      _ ≤ ∑ x ∈ supp v, tr x := sum_le_sum one
      _ ≤ ∑ x, tr x := sum_le_sum_of_subset_of_nonneg (subset_univ _)
          (fun _ _ _ => sum_nonneg fun _ _ => sum_nonneg fun _ _ => sq_nonneg _)
      _ = _ := total
  have hc : Fintype.card (supp v) ≤ Fintype.card (Qub m) := by
    rw [Fintype.card_coe]
    exact_mod_cast h
  obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le hc
  exact ⟨f,(Obelisk.recovery_iff_constant_on_fibres f id).mpr fun _ _ e => f.injective e⟩

theorem physicalEight {F : Type} [Fintype F] (v : F → Row m)
    (H : F → I → I → Reader m) (B : F → X → J → Qub m → ℂ)
    (perfect : ∀ a, Perfect (v a) (B a))
    (norm : ∑ a, ∑ x, power (v a x) = 1) (low : m < 3) :
    (∑ a, contrast (v a) (H a)) / 56 < (13148:ℝ)/78125 := by
  obtain ⟨a,b,_⟩ := thresholdEight v H (fun i => physicalRead (perfect i)) norm low
  exact a.trans_lt b

#print axioms physicalRead
#print axioms physicalEight
end
end Reduction
