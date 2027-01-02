import Obelisk.Recovery
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.BigOperators.Ring.Finset

namespace Channels
open Complex
set_option maxHeartbeats 2000000
-- z = 1 - c, where c is a sector coherence factor (or conjugate).
def disk (z : ℂ) : Prop := (1-z.re)^2 + z.im^2 ≤ 1
theorem strict {z : ℂ} (h : disk z) (nz : z ≠ 0) : 0 < z.re := by
  unfold disk at h
  by_contra! g
  apply nz
  apply Complex.ext
  · simp only [zero_re]; nlinarith [sq_nonneg z.im]
  · simp only [zero_im]; nlinarith [sq_nonneg z.re]
def power (z : ℂ) := z.re^2 + z.im^2
theorem live {z : ℂ} (h : disk z) (nz : z ≠ 0) : 0 < power z := by
  unfold power
  have k := strict h nz
  positivity
def strength (z : ℂ) := 2*z.re
-- In the (I,P) expansion the normalized Gram diagonal is 1 and 2 Re z.
-- The two complementary masks have two P factors each.
def score (l r : ℂ) (t : Bool) : ℝ :=
  2*(strength l)^2*(strength r)^2 +
    (if t then -2 else 2) * (power l)^2 * (power r)^2
theorem diff (l r : ℂ) :
    score l r false - score l r true = 4 * (power l)^2 * (power r)^2 := by
  simp [score]; ring
def decoded {Y : Type} (f : Bool → Y) :=
  ∃ d : {y // ∃ x, f x = y} → Bool, ∀ x, d ⟨f x,x,rfl⟩ = id x
theorem criterion {Y : Type} (f : Bool → Y) :
    decoded f ↔ f false ≠ f true := by
  rw [decoded,Obelisk.recovery_iff_constant_on_fibres f id]
  constructor
  · exact fun h e => Bool.false_ne_true (h false true e)
  · intro h x y e
    cases x <;> cases y <;> simp_all
theorem exact (l r : ℂ) (a : disk l) (b : disk r) :
    decoded (score l r) ↔ l ≠ 0 ∧ r ≠ 0 := by
  rw [criterion]
  constructor
  · intro h
    constructor <;> intro k <;> simp [k,score,power] at h
  · rintro ⟨x,y⟩
    have i := live a x
    have j := live b y
    have d : 0 < score l r false - score l r true := by
      rw [diff]; positivity
    exact ne_of_gt (sub_pos.mp d)
theorem dark {l r : ℂ} (a : (1-l.re)^2+l.im^2 = 1)
    (b : (1-r.re)^2+r.im^2 = 1) : score l r true = 0 := by
  have i : power l = strength l := by unfold strength power; linarith
  have j : power r = strength r := by unfold strength power; linarith
  simp [score,i,j]
-- The product is over distinct memoryless uses, not one common environment.
abbrev I8 := Fin 8
def amp (z : I8 → ℂ) := ∏ i, z i
def twice (z : ℂ) := 1-(1-z)^2
theorem repeatFactor (z : ℂ) : twice z = z*(2-z) := by unfold twice; ring
def extra (z : I8 → ℂ) (i : I8) := (amp z * (2-z i)).re
def works (base : Prop) (s : Finset I8) (z : I8 → ℂ) :=
  (base ∧ (amp z).re ≠ 0) ∨ ∃ i ∈ s, extra z i ≠ 0
def universal (base : Prop) (s : Finset I8) :=
  ∀ z, (∀ i, disk (z i)) → (∀ i, z i ≠ 0) → works base s z
theorem witness (z : I8 → ℂ) (n : ∀ i, z i ≠ 0)
    (h : (amp z).re = 0) (i : I8) (e : extra z i = 0) : (z i).im = 0 := by
  have a : amp z ≠ 0 := Finset.prod_ne_zero_iff.mpr (fun j _ => n j)
  have b : (amp z).im ≠ 0 := fun k => a (Complex.ext h k)
  simp [extra,mul_re,h] at e
  exact e.resolve_left b
theorem sufficient (s : Finset I8) (k : I8) (covers : ∀ i, i ≠ k → i ∈ s) :
    universal True s := by
  intro z d n
  by_contra h
  have hh : (amp z).re = 0 := by
    by_contra e
    exact h (Or.inl ⟨trivial,e⟩)
  have e : ∀ i ∈ s, extra z i = 0 := by
    intro i j
    by_contra g
    exact h (Or.inr ⟨i,j,g⟩)
  have rr : ∀ i ∈ Finset.univ.erase k, z i = ((z i).re : ℂ) := by
    intro i hi
    have hi' := covers i (Finset.mem_erase.mp hi).1
    exact Complex.ext rfl (witness z n hh i (e i hi'))
  have eq : amp z = z k * ((∏ i ∈ Finset.univ.erase k, (z i).re : ℝ) : ℂ) := by
    unfold amp
    change _ = z k * Complex.ofRealHom (∏ i ∈ Finset.univ.erase k, (z i).re)
    rw [← Finset.mul_prod_erase _ _ (Finset.mem_univ k),map_prod]
    exact congrArg (z k * ·) (Finset.prod_congr rfl rr)
  have p : 0 < ∏ i ∈ Finset.univ.erase k, (z i).re :=
    Finset.prod_pos (fun i _ => strict (d i) (n i))
  rw [eq,mul_re,ofReal_im,ofReal_re,mul_zero,sub_zero] at hh
  exact (mul_pos (strict (d k) (n k)) p).ne' hh

def bad (i j k : I8) : ℂ := if k=i ∨ k=j then ⟨1,1⟩ else 1
theorem pairMiss (s : Finset I8) (i j : I8) (ij : i ≠ j) (a : i ∉ s) (b : j ∉ s) :
    ¬ universal True s := by
  have h : amp (bad i j) = (⟨1,1⟩:ℂ) * ⟨1,1⟩ := by
    unfold amp
    rw [← Finset.prod_subset (s₁ := {i,j}) (Finset.subset_univ _) (by
      intro k _ e
      simp only [Finset.mem_insert,Finset.mem_singleton] at e
      simp [bad,e])]
    simp [bad,ij]
  intro u
  have d : ∀ k, disk (bad i j k) := by
    intro k; unfold disk bad; split <;> norm_num
  have n : ∀ k, bad i j k ≠ 0 := by
    intro k; unfold bad; split
    · intro e
      have := congrArg Complex.re e
      simp at this
    · exact one_ne_zero
  rcases u _ d n with ⟨_,e⟩|⟨k,hk,e⟩
  · apply e; rw [h]; simp [mul_re]
  · have ne : ¬ (k=i ∨ k=j) := by grind
    apply e
    simp [extra,h,bad,ne,mul_re,mul_im]
theorem mustBase (s : Finset I8) : ¬ universal False s := by
  intro u
  rcases u (fun _ => 2) (by intro i; norm_num [disk]) (by intro i; norm_num) with
    ⟨h,_⟩|⟨i,_,e⟩
  · exact h
  · simp [extra] at e
theorem minimal (base : Prop) (s : Finset I8) :
    universal base s ↔ base ∧ ∃ k, ∀ i, i ≠ k → i ∈ s := by
  constructor
  · intro u
    have b : base := by
      by_contra h
      exact mustBase s (by simpa [h] using u)
    refine ⟨b,?_⟩
    by_cases e : ∃ k, k ∉ s
    · obtain ⟨k,hk⟩ := e
      refine ⟨k,fun i ne => ?_⟩
      by_contra hi
      exact pairMiss s i k ne hi hk (by simpa [b] using u)
    · push Not at e
      exact ⟨0,fun i _ => e i⟩
  · rintro ⟨b,k,hk⟩
    simpa [b] using sufficient s k hk

-- Recursive fair-coin wrapper. x is the old coherence and y the new one.
-- A leaf runs the old procedure. A fork independently runs two copies.
def coin (x y : ℂ) := 2*y = x+y^2
theorem extinction (q : ℝ) (h : 2*q=1+q^2) : q=1 := by nlinarith
theorem noFiniteMean (m : ℝ) : 2*m ≠ 1+(m+m) := by linarith
theorem halve {x y : ℂ} (e : coin x y) : (1-y)^2=1-x := by
  have h : x=2*y-y^2 := by unfold coin at e; rw [e]; ring
  rw [h]; ring
def cone (n : Nat) (z : ℂ) : Prop := ∀ j : Nat, j ≤ n → 0 < (z^(2^j)).re
theorem fork {x y : ℂ} {n : Nat} (e : coin x y) (d : disk (1-y))
    (h : cone n (1-x)) : cone (n+1) (1-y) := by
  have p : 0 < (1-x).re := by simpa using h 0 (by omega)
  have nz : 1-y ≠ 0 := by
    intro k
    rw [← halve e,k] at p
    simp at p
  intro j hj
  cases j with
  | zero => simpa using strict d nz
  | succ j =>
    rw [pow_succ',pow_mul,halve e]
    exact h j (by omega)
def triple (a b c d : ℂ) : Prop :=
  disk (1-a) ∧ a ≠ 1 ∧ disk (1-b) ∧ disk (1-c) ∧ disk (1-d) ∧
    coin a b ∧ coin b c ∧ coin c d
theorem sector {a b c d : ℂ} (h : triple a b c d) : cone 3 (1-d) := by
  obtain ⟨da,n,db,dc,dd,p,q,r⟩ := h
  apply fork r dd
  apply fork q dc
  apply fork p db
  intro j hj
  have e : j=0 := by omega
  have u : 1-a ≠ 0 := sub_ne_zero.mpr (Ne.symm n)
  simpa [e] using strict da u
theorem bounds {x : ℂ} (p : 0 < x.re) (q : 0 < (x^2).re) :
    0 < x.re + x.im ∧ 0 < x.re - x.im := by
  rw [pow_two,mul_re] at q
  constructor
  · by_contra! k
    nlinarith [mul_nonneg (neg_nonneg.mpr k) (show 0 ≤ x.re-x.im by linarith)]
  · by_contra! k
    nlinarith [mul_nonneg (neg_nonneg.mpr k) (show 0 ≤ x.re+x.im by linarith)]
theorem combine {n : Nat} {x y : ℂ} (a : cone (n+1) x) (b : cone (n+1) y) :
    cone n (x*y) := by
  intro j h
  have a' := a (j+1) (by omega)
  have b' := b (j+1) (by omega)
  rw [pow_succ 2 j,pow_mul] at a' b'
  obtain ⟨u,v⟩ := bounds (a j (by omega)) a'
  obtain ⟨r,s⟩ := bounds (b j (by omega)) b'
  rw [mul_pow,mul_re]
  nlinarith [mul_pos u s,mul_pos v r]
theorem eight {a b c d e f g h : ℂ}
    (a1 : cone 3 a) (b1 : cone 3 b) (c1 : cone 3 c) (d1 : cone 3 d)
    (e1 : cone 3 e) (f1 : cone 3 f) (g1 : cone 3 g) (h1 : cone 3 h) :
    0 < ((a*b*(c*d))*(e*f*(g*h))).re := by
  have t := combine (combine (combine a1 b1) (combine c1 d1))
      (combine (combine e1 f1) (combine g1 h1))
  simpa using t 0 (by omega)
theorem selfCalibrating (u : ℝ) (hu : 0 < u) :
    decoded (fun t => if t then u else 0) := by
  rw [criterion]; exact hu.ne

-- Vacuum-selective removal. The loss channel exits the eight-wire space.
-- s is the amplitude retained on vacuum, and p is the removal probability.
def Loss (s p : ℝ) := 0 ≤ s ∧ s ≤ 1 ∧ s^2+p=1
theorem forced {s p : ℝ} (h : Loss s p) :
    0 ≤ 1-s ∧ (0 < 1-s ↔ 0 < p) ∧ p = 2*(1-s)-(1-s)^2 := by
  obtain ⟨a,b,c⟩ := h
  refine ⟨by linarith,?_,by linarith⟩
  constructor <;> intro e <;> nlinarith
theorem positiveUnique {s r p : ℝ} (a : Loss s p) (b : Loss r p) : s=r := by
  obtain ⟨h,_,l⟩ := a
  obtain ⟨g,_,k⟩ := b
  nlinarith
-- D and N use complementary subsets of the eight locations.
def event (d n : ℝ) (t : Bool) := (d + if t then -n else n)^2
theorem gap (d n : ℝ) : event d n false - event d n true = 4*d*n := by
  simp [event]; ring
theorem lossMinimum (s p : I8 → ℝ) (h : ∀ i, Loss (s i) (p i))
    (d n : ℝ) (e : d*n=∏ i, (1-s i)) :
    decoded (event d n) ↔ ∀ i, 0 < p i := by
  rw [criterion,← sub_ne_zero,gap,mul_assoc,e]
  constructor
  · intro hx i
    apply (forced (h i)).2.1.mp
    have ne : (∏ j, (1-s j)) ≠ 0 := by
      intro k; rw [k,mul_zero] at hx; exact hx rfl
    exact lt_of_le_of_ne (forced (h i)).1
      (Ne.symm (Finset.prod_ne_zero_iff.mp ne i (Finset.mem_univ i)))
  · intro hp
    have u : 0 < ∏ i, (1-s i) :=
      Finset.prod_pos (fun i _ => (forced (h i)).2.1.mpr (hp i))
    positivity
theorem darkLoss (d : ℝ) (h : 0 < d) :
    event d d true = 0 ∧ 0 < event d d false := by
  simp [event]; positivity
-- Complete dephasing and a perfect sink have the same off-diagonal deficit.
-- Surviving vacuum and dark paths can have arbitrary relative phase.
theorem dissipative (z : ℂ) (p : ℝ) (hp : 0 < p)
    (bound : (1-z.re)^2+z.im^2 ≤ 1-p) : disk z ∧ z ≠ 0 := by
  refine ⟨by unfold disk; linarith,?_⟩
  intro k; rw [k,zero_re,zero_im] at bound; linarith
end Channels
-- Axiom audit
#print axioms Channels.strict
#print axioms Channels.live
#print axioms Channels.diff
#print axioms Channels.criterion
#print axioms Channels.exact
#print axioms Channels.dark
#print axioms Channels.repeatFactor
#print axioms Channels.witness
#print axioms Channels.sufficient
#print axioms Channels.pairMiss
#print axioms Channels.mustBase
#print axioms Channels.minimal
#print axioms Channels.extinction
#print axioms Channels.noFiniteMean
#print axioms Channels.halve
#print axioms Channels.fork
#print axioms Channels.sector
#print axioms Channels.bounds
#print axioms Channels.combine
#print axioms Channels.eight
#print axioms Channels.selfCalibrating
#print axioms Channels.forced
#print axioms Channels.positiveUnique
#print axioms Channels.gap
#print axioms Channels.lossMinimum
#print axioms Channels.darkLoss
#print axioms Channels.dissipative
