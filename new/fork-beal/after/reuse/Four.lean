import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Finset.Card

/-!
Four-frame fourth moments over F₂. A local comparison of three sets
of hits at a first-frame atom rules out odd incidence. The argument
works directly with a symmetric incidence table satisfying resolution.
-/
open Finset
set_option autoImplicit false

namespace FourFrames

abbrev Bit := ZMod 2
variable {ι : Type}

structure Table (ι : Type) where
  g : ι → ι → Bit
  symm : ∀ x y, g x y = g y x

variable {T : Table ι} {v : ι} {A B C : Finset ι}

structure Ortho (T : Table ι) (A : Finset ι) : Prop where
  norm : ∀ a ∈ A, T.g a a = 1
  sep : ∀ a ∈ A, ∀ b ∈ A, a ≠ b → T.g a b = 0

structure Many (T : Table ι) (v : ι) (A : Finset ι) : Prop extends Ortho T A where
  hit : ∀ a ∈ A, T.g v a = 1
  large : 1 < A.card

def m (T : Table ι) (A : Finset ι) (x y z : ι) : Bit :=
  ∑ i ∈ A, T.g x i * T.g y i * T.g z i

structure Local (T : Table ι) (v : ι) (A B C : Finset ι) : Prop where
  self : T.g v v = 1
  left : Many T v A
  mid : Many T v B
  right : Many T v C
  law : ∀ x y z, m T A x y z + m T B x y z + m T C x y z = T.g x v * T.g y v * T.g z v

theorem Local.swap (h : Local T v A B C) : Local T v B A C :=
  ⟨h.self, h.mid, h.left, h.right, fun x y z => by rw [add_comm (m T B _ _ _), h.law]⟩

theorem Local.cycle (h : Local T v A B C) : Local T v B C A :=
  ⟨h.self, h.mid, h.right, h.left, fun x y z => by rw [add_comm, ← add_assoc, h.law]⟩

theorem Ortho.first (h : Ortho T A) {a : ι} (ha : a ∈ A) (y z : ι) :
    m T A a y z = T.g a y * T.g a z := by
  unfold m
  rw [sum_eq_single_of_mem a ha, h.norm _ ha, one_mul, T.symm y a, T.symm z a]
  intro b hb ne
  rw [h.sep _ ha _ hb ne.symm, zero_mul, zero_mul]

theorem Ortho.second (h : Ortho T A) {a : ι} (ha : a ∈ A) (x z : ι) :
    m T A x a z = T.g a x * T.g a z := by
  unfold m
  rw [sum_eq_single_of_mem a ha, h.norm _ ha, mul_one, T.symm x a, T.symm z a]
  intro b hb ne
  rw [h.sep _ ha _ hb ne.symm, mul_zero, zero_mul]

theorem Ortho.third (h : Ortho T A) {a : ι} (ha : a ∈ A) (x y : ι) :
    m T A x y a = T.g a x * T.g a y := by
  unfold m
  rw [sum_eq_single_of_mem a ha, h.norm _ ha, mul_one, T.symm x a, T.symm y a]
  intro b hb ne
  rw [h.sep _ ha _ hb ne.symm, mul_zero]

theorem Many.forward (h : Many T v A) {a : ι} (ha : a ∈ A) : T.g a v = 1 :=
  (T.symm _ _).trans (h.hit _ ha)

theorem Local.triangle (h : Local T v A B C) {a b c : ι}
    (ha : a ∈ A) (hb : b ∈ B) (hc : c ∈ C) :
    T.g a b * T.g a c + T.g a b * T.g b c + T.g a c * T.g b c = 1 := by
  have e := h.law a b c
  rwa [h.left.first ha, h.mid.second hb, h.right.third hc,
      T.symm b a, T.symm c a, T.symm c b, h.left.forward ha, h.mid.forward hb, h.right.forward hc,
      one_mul, one_mul] at e

theorem Many.pick (h : Many T v A) : ∃ a, a ∈ A :=
  card_pos.mp (by have t := h.large; omega)

theorem Many.other (h : Many T v A) (c : ι) : ∃ d ∈ A, d ≠ c := by
  obtain ⟨a,ha,b,hb,ne⟩ := one_lt_card.mp h.large
  by_cases e : a = c
  · exact ⟨b,hb,e ▸ ne.symm⟩
  exact ⟨a,ha,e⟩

-- The middle contribution is unchanged when its every hit sees c.
-- The left and right contributions force opposite replies.
theorem Local.no_chain (h : Local T v A B C) {a c : ι}
    (ha : a ∈ A) (hc : c ∈ C)
    (aC : ∀ d ∈ C, T.g a d = 1) (cB : ∀ b ∈ B, T.g c b = 1) : False := by
  obtain ⟨d,hd,ne⟩ := h.right.other c
  have fixed : m T B a c d = m T B a v d := by
    apply sum_congr rfl
    intro b hb
    rw [cB b hb, h.mid.hit b hb]
  have lo := h.law a c d
  have hi := h.law a v d
  rw [h.left.first ha, fixed, h.right.third hd, h.right.sep d hd c hc ne,
      aC c hc, aC d hd, mul_zero, h.left.forward ha, h.right.forward hc, h.right.forward hd] at lo
  rw [h.left.first ha, h.right.third hd, T.symm a v, T.symm d v, T.symm d a,
      h.left.hit a ha, h.right.hit d hd, aC d hd, h.self] at hi
  have e := add_left_cancel (lo.trans hi.symm)
  simp at e

theorem Local.no_miss (h : Local T v A B C) {a b : ι}
    (ha : a ∈ A) (hb : b ∈ B) : T.g a b = 1 := by
  by_contra miss
  have prod : ∀ c ∈ C, T.g a c = 1 ∧ T.g b c = 1 := by
    intro c hc
    exact (show ∀ i j k : Bit,
      i*j + i*k + j*k = 1 → i ≠ 1 → j = 1 ∧ k = 1 by decide)
      _ _ _ (h.triangle ha hb hc) miss
  obtain ⟨c,hc⟩ := h.right.pick
  have nc : ¬∀ y ∈ B, T.g c y = 1 :=
    h.no_chain ha hc (fun d hd => (prod d hd).1)
  have nd : ¬∀ x ∈ A, T.g c x = 1 :=
    h.swap.no_chain hb hc (fun d hd => (prod d hd).2)
  obtain ⟨y,hy,ny⟩ := not_forall.mp nc |>.imp fun _ e => not_imp.mp e
  obtain ⟨x,hx,nx⟩ := not_forall.mp nd |>.imp fun _ e => not_imp.mp e
  rw [T.symm] at nx ny
  exact (show ∀ i j k : Bit,
    i*j + i*k + j*k = 1 → j ≠ 1 → k ≠ 1 → False by decide)
    _ _ _ (h.triangle hx hy hc) nx ny

theorem Local.impossible (h : Local T v A B C) : False := by
  obtain ⟨a,ha⟩ := h.left.pick
  obtain ⟨c,hc⟩ := h.right.pick
  exact h.no_chain ha hc
    (fun _ hd => h.cycle.cycle.swap.no_miss ha hd)
    (fun _ hb => h.cycle.swap.no_miss hc hb)

-- If one set is large and each other set is just {v}, two different
-- orthogonal hits already contradict the localized equation.
theorem single_large (h : Many T v A)
    (law : ∀ x y z, m T A x y z = T.g x v * T.g y v * T.g z v)
    (vv : T.g v v = 1) : False := by
  obtain ⟨c,hc,d,hd,ne⟩ := one_lt_card.mp h.large
  have e := law v c d
  rw [h.second hc, h.sep c hc d hd ne, mul_zero, T.symm c v, T.symm d v,
      h.hit c hc, h.hit d hd, vv] at e
  simp at e

-- The global frame interface makes no reference to an ordering.
structure Frame (T : Table ι) (A : Finset ι) : Prop extends Ortho T A where
  resolve : ∀ x y, ∑ a ∈ A, T.g x a * T.g y a = T.g x y

def Separated (T : Table ι) : Prop :=
  ∀ x y, (∀ z, T.g z x = T.g z y) → x = y

def hitSet (T : Table ι) (v : ι) (A : Finset ι) := A.filter fun a => T.g v a = 1

def moment (T : Table ι) (A : Finset ι) (v x y z : ι) : Bit :=
  ∑ i ∈ A, T.g v i * T.g x i * T.g y i * T.g z i

theorem reduce (T : Table ι) (A : Finset ι) (v x y z : ι) :
    moment T A v x y z = m T (hitSet T v A) x y z := by
  unfold moment m hitSet
  rw [sum_filter]
  apply sum_congr rfl
  intro i _
  by_cases h : T.g v i = 1
  · rw [ite_eq_left h, h, one_mul]
  have h0 : T.g v i = 0 := (show ∀ a : Bit, a ≠ 1 → a = 0 by decide) _ h
  rw [ite_eq_right h, h0, zero_mul, zero_mul, zero_mul]

theorem Frame.inside (h : Frame T A) (hv : v ∈ A) (x y z : ι) :
    moment T A v x y z = T.g x v * T.g y v * T.g z v := by
  unfold moment
  rw [sum_eq_single_of_mem v hv,h.norm _ hv,one_mul]
  intro a ha ne
  rw [h.sep _ hv _ ha ne.symm,zero_mul,zero_mul,zero_mul]

theorem Frame.sum_hits (h : Frame T A) (v y : ι) :
    ∑ a ∈ hitSet T v A, T.g y a = T.g y v := by
  rw [T.symm y v, ← h.resolve]
  unfold hitSet
  rw [sum_filter]
  apply sum_congr rfl
  intro a _
  by_cases e : T.g v a = 1
  · rw [ite_eq_left e,e,one_mul]
  have h0 : T.g v a = 0 := (show ∀ b : Bit, b ≠ 1 → b = 0 by decide) _ e
  rw [ite_eq_right e,h0,zero_mul]

theorem Frame.outside (h : Frame T A) (sep : Separated T)
    (vv : T.g v v = 1) (hv : v ∉ A) :
    Many T v (hitSet T v A) := by
  have sub : hitSet T v A ⊆ A := filter_subset _ _
  refine ⟨⟨fun a ha => h.norm a (sub ha),
    fun a ha b hb => h.sep a (sub ha) b (sub hb)⟩,fun _ e => (mem_filter.mp e).2,?_⟩
  have pos : 0 < (hitSet T v A).card := by
    by_contra! h0
    have e := h.sum_hits v v
    rw [card_eq_zero.mp (Nat.eq_zero_of_le_zero h0),sum_empty,vv] at e
    exact zero_ne_one e
  by_contra! le
  obtain ⟨a,ha⟩ := card_eq_one.mp (show (hitSet T v A).card = 1 by omega)
  have av : a = v := sep _ _ (fun y => by
    have e := h.sum_hits v y
    rwa [ha,sum_singleton] at e)
  exact hv (sub (by rw [ha,av]; exact mem_singleton_self _))

variable {D : Finset ι}

structure Zero (T : Table ι) (A B C D : Finset ι) : Prop where
  f1 : Frame T A
  f2 : Frame T B
  f3 : Frame T C
  f4 : Frame T D
  same : ∀ v x y z, moment T A v x y z + moment T B v x y z +
    moment T C v x y z + moment T D v x y z = 0

theorem Zero.cycle (e : Zero T A B C D) : Zero T B C D A := by
  refine ⟨e.f2,e.f3,e.f4,e.f1,?_⟩
  intro v x y z
  rw [add_comm, ← add_assoc, ← add_assoc, e.same]

theorem Zero.swap (e : Zero T A B C D) : Zero T B A C D :=
  ⟨e.f2,e.f1,e.f3,e.f4,fun v x y z => by
    rw [add_comm (moment T B _ _ _ _) (moment T A _ _ _ _), e.same]⟩

theorem Zero.no_singleton (e : Zero T A B C D) (sep : Separated T)
    (a : v ∈ A) (b : v ∉ B) (c : v ∉ C) (d : v ∉ D) : False := by
  have vv := e.f1.norm v a
  apply Local.impossible (A := hitSet T v B) (B := hitSet T v C) (C := hitSet T v D)
    (T := T) (v := v)
  refine ⟨vv,e.f2.outside sep vv b,e.f3.outside sep vv c,e.f4.outside sep vv d,?_⟩
  intro x y z
  have h := e.same v x y z
  rw [e.f1.inside a, reduce T B, reduce T C, reduce T D, add_assoc, add_assoc (T.g x v * _ * _),
      CharTwo.add_eq_zero] at h
  rw [add_assoc]
  exact h.symm

theorem Zero.no_triple (e : Zero T A B C D) (sep : Separated T)
    (a : v ∈ A) (b : v ∈ B) (c : v ∈ C) (d : v ∉ D) : False := by
  have vv := e.f1.norm v a
  apply single_large (e.f4.outside sep vv d) _ vv
  intro x y z
  have h := e.same v x y z
  rw [e.f1.inside a, e.f2.inside b, e.f3.inside c, reduce T D, CharTwo.add_self_eq_zero,
      zero_add, CharTwo.add_eq_zero] at h
  exact h.symm

variable [DecidableEq ι]
def indicator (S : Finset ι) (v : ι) : Bit := if v ∈ S then 1 else 0
def parity (A B C D : Finset ι) (v : ι) : Bit :=
  indicator A v + indicator B v + indicator C v + indicator D v

theorem parity_cycle (A B C D : Finset ι) (v : ι) :
    parity A B C D v = parity B C D A v := by
  unfold parity
  ac_rfl

theorem Zero.present (e : Zero T A B C D) (sep : Separated T) (a : v ∈ A) :
    parity A B C D v = 0 := by
  by_cases b : v ∈ B <;> by_cases c : v ∈ C <;> by_cases d : v ∈ D
  · simp [parity,indicator,a,b,c,d,CharTwo.add_self_eq_zero]
  · exact (e.no_triple sep a b c d).elim
  · exact (e.cycle.cycle.cycle.no_triple sep d a b c).elim
  · simp [parity,indicator,a,b,c,d,CharTwo.add_self_eq_zero]
  · exact (e.cycle.cycle.no_triple sep c d a b).elim
  · simp [parity,indicator,a,b,c,d,CharTwo.add_self_eq_zero]
  · simp [parity,indicator,a,b,c,d,CharTwo.add_self_eq_zero]
  · exact (e.no_singleton sep a b c d).elim

theorem four_frame (e : Zero T A B C D) (sep : Separated T) (v : ι) :
    parity A B C D v = 0 := by
  by_cases a : v ∈ A
  · exact e.present sep a
  rw [parity_cycle]
  by_cases b : v ∈ B
  · exact e.cycle.present sep b
  rw [parity_cycle]
  by_cases c : v ∈ C
  · exact e.cycle.cycle.present sep c
  rw [parity_cycle]
  by_cases d : v ∈ D
  · exact e.cycle.cycle.cycle.present sep d
  simp [parity,indicator,a,b,c,d]

theorem extend (U S : Finset ι) (h : S ⊆ U) (f : ι → Bit) :
    ∑ x ∈ U, indicator S x * f x = ∑ x ∈ S, f x := by
  have e : U.filter (fun x => x ∈ S) = S := by
    ext x
    exact mem_filter.trans ⟨fun p => p.2, fun t => ⟨h t,t⟩⟩
  have g := sum_filter (s := U) (p := fun x => x ∈ S) (f := f)
  rw [e] at g
  simp [indicator, ite_mul, g]

theorem all_weights (p : ∀ v, parity A B C D v = 0) (f : ι → Bit) :
    ∑ x ∈ A, f x + ∑ x ∈ B, f x + ∑ x ∈ C, f x + ∑ x ∈ D, f x = 0 := by
  let U := A ∪ B ∪ C ∪ D
  have hA : A ⊆ U := fun x h => by simp [U,h]
  have hB : B ⊆ U := fun x h => by simp [U,h]
  have hC : C ⊆ U := fun x h => by simp [U,h]
  have hD : D ⊆ U := fun x h => by simp [U,h]
  rw [← extend _ _ hA, ← extend _ _ hB, ← extend _ _ hC, ← extend _ _ hD,
      ← sum_add_distrib, ← sum_add_distrib, ← sum_add_distrib]
  apply sum_eq_zero
  intro x _
  rw [← add_mul, ← add_mul, ← add_mul, ← parity, p, zero_mul]

theorem four_iff (a : Frame T A) (b : Frame T B) (c : Frame T C) (d : Frame T D)
    (sep : Separated T) : Zero T A B C D ↔ ∀ v, parity A B C D v = 0 := by
  refine ⟨fun e => four_frame e sep, fun p => ⟨a,b,c,d,?_⟩⟩
  intro v x y z
  exact all_weights p (fun i => T.g v i * T.g x i * T.g y i * T.g z i)

#print axioms Local.swap
#print axioms Local.cycle
#print axioms Ortho.first
#print axioms Ortho.second
#print axioms Ortho.third
#print axioms Many.forward
#print axioms Local.triangle
#print axioms Many.pick
#print axioms Many.other
#print axioms Local.no_chain
#print axioms Local.no_miss
#print axioms Local.impossible
#print axioms single_large
#print axioms reduce
#print axioms Frame.inside
#print axioms Frame.sum_hits
#print axioms Frame.outside
#print axioms Zero.cycle
#print axioms Zero.swap
#print axioms Zero.no_singleton
#print axioms Zero.no_triple
#print axioms parity_cycle
#print axioms Zero.present
#print axioms four_frame
#print axioms extend
#print axioms all_weights
#print axioms four_iff

end FourFrames
