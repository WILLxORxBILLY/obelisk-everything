import Obelisk.Recovery
import Mathlib.Algebra.Module.ZMod
import Mathlib.Algebra.Category.Grp.Injective
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
noncomputable section
namespace Signs
open Module
abbrev Bit := ZMod 2
def Rec {X Y Z : Type} (r : X → Y) (t : X → Z) :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x,x,rfl⟩ = t x

structure Action (B : Type) [AddCommGroup B] where
  f : B →+ B
  twice : ∀ x, f (f x) = x

namespace Action
variable {B : Type} [AddCommGroup B] (T : Action B)
def norm := T.f + AddMonoidHom.id B
abbrev K := T.norm.ker
def diff : B →+ T.K :=
  (T.f - AddMonoidHom.id B).codRestrict T.K (by
    intro x
    change T.f (T.f x - x) + (T.f x - x) = 0
    rw [map_sub,T.twice]
    abel)
abbrev D := T.diff.range
abbrev V := T.K ⧸ T.D
abbrev proj := QuotientAddGroup.mk' T.D

theorem double (x : T.K) : (2 : ℕ) • x ∈ T.D := by
  have h : T.f x + (x : B) = 0 := x.property
  refine ⟨-(x : B),?_⟩
  rw [two_smul]
  apply Subtype.ext
  change T.f (-(x : B)) - (-(x : B)) = (x : B) + x
  rw [map_neg,eq_neg_of_add_eq_zero_left h,neg_neg,sub_neg_eq_add]

instance vec : Module Bit T.V := QuotientAddGroup.zmodModule T.double
variable [Finite B]
abbrev rank := finrank Bit T.V

theorem count : Nat.card T.K = 2 ^ T.rank * Nat.card T.D := by
  let _ := Fintype.ofFinite T.V
  have h : Nat.card T.V = 2 ^ T.rank := by
    rw [Nat.card_eq_fintype_card,Module.card_eq_pow_finrank (K := Bit),ZMod.card]
  rw [← h]
  exact T.D.card_eq_card_quotient_mul_card_addSubgroup

end Action

section Designs
variable {V : Type} [AddCommGroup V] [Module Bit V] [Finite V]
abbrev State (V : Type) [AddCommGroup V] [Module Bit V] := Dual Bit V
def record {n : ℕ} (p : Fin n → V) : State V →ₗ[Bit] (Fin n → Bit) :=
  LinearMap.pi fun i => Dual.eval Bit V (p i)

omit [Finite V] in
theorem lower {n : ℕ} (p : Fin n → V) (h : Rec (record p) id) :
    finrank Bit V ≤ n := by
  have inj : Function.Injective (record p) :=
    (Obelisk.recovery_iff_constant_on_fibres _ id).mp h
  have e := LinearMap.finrank_le_finrank_of_injective inj
  rw [Module.finrank_pi,Fintype.card_fin,Subspace.dual_finrank_eq] at e
  exact e

theorem upper (V : Type) [AddCommGroup V] [Module Bit V] [Finite V] :
    Rec (record (Module.finBasis Bit V)) id := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro a b e
  exact (Module.finBasis Bit V).ext fun i => congrFun e i

-- Restricted lists, optionally with side data. Avoid precisely the conflicting differences.
variable {X Y : Type}
def Avoid (s : X → State V) (r : X → Y) (U : Submodule Bit (State V)) :=
  ∀ x y, r x = r y → s x - s y ∈ U → x = y
def Works (s : X → State V) (r : X → Y) {n : ℕ} (p : Fin n → V) :=
  Rec (fun x => (r x,record p (s x))) id

omit [Finite V] in
theorem criterion (s : X → State V) (r : X → Y) {n : ℕ} (p : Fin n → V) :
    Works s r p ↔ Avoid s r (LinearMap.ker (record p)) := by
  unfold Works Rec Avoid
  rw [Obelisk.recovery_iff_constant_on_fibres]
  simp only [LinearMap.mem_ker,map_sub,sub_eq_zero,Prod.mk.injEq,id_eq,and_imp]

theorem restricted_lower (s : X → State V) (r : X → Y) {n : ℕ} (p : Fin n → V)
    (h : Works s r p) :
    ∃ U, Avoid s r U ∧ finrank Bit V ≤ n + finrank Bit U := by
  refine ⟨LinearMap.ker (record p),(criterion s r p).mp h,?_⟩
  have eq := (record p).finrank_range_add_finrank_ker
  rw [Subspace.dual_finrank_eq] at eq
  have le := Submodule.finrank_le (LinearMap.range (record p))
  rw [Module.finrank_pi,Fintype.card_fin] at le
  exact eq ▸ Nat.add_le_add_right le _

theorem restricted_upper (s : X → State V) (r : X → Y)
    (U : Submodule Bit (State V)) (ok : Avoid s r U) :
    ∃ p : Fin (finrank Bit (State V ⧸ U)) → V, Works s r p := by
  let b := (Module.finBasis Bit (State V ⧸ U)).equivFun
  let l (i : Fin (finrank Bit (State V ⧸ U))) : Dual Bit (State V) :=
    (LinearMap.proj i).comp (b.toLinearMap.comp U.mkQ)
  let p := fun i => (Module.evalEquiv Bit V).symm (l i)
  refine ⟨p,(criterion s r p).mpr ?_⟩
  intro x y hr e
  apply ok x y hr
  rw [← Submodule.Quotient.mk_eq_zero]
  apply b.injective
  rw [map_zero]
  funext i
  have h := congrFun (LinearMap.mem_ker.mp e) i
  change (s x - s y) (p i) = 0 at h
  have eq : Module.evalEquiv Bit V (p i) = l i := LinearEquiv.apply_symm_apply _ _
  change (Module.evalEquiv Bit V (p i)) (s x - s y) = 0 at h
  rw [eq] at h
  exact h
end Designs

namespace Action
variable {B : Type} [AddCommGroup B] (T : Action B) [Finite B]
def Enough (n : ℕ) :=
  ∃ p : Fin n → T.K, Rec (record (fun i => T.proj (p i))) id

theorem minimum : T.Enough T.rank ∧ ∀ n, T.Enough n → T.rank ≤ n := by
  constructor
  · choose p hp using fun i => QuotientAddGroup.mk'_surjective T.D (Module.finBasis Bit T.V i)
    refine ⟨p,?_⟩
    have hh : (fun i => T.proj (p i)) = ⇑(Module.finBasis Bit T.V) := funext hp
    rw [hh]
    exact upper _
  · rintro n ⟨_,h⟩
    exact lower _ h

theorem one : (T.Enough 1 ∧ ¬ T.Enough 0) ↔ T.rank = 1 := by
  obtain ⟨e,h⟩ := T.minimum
  constructor
  · rintro ⟨a,b⟩
    have le := h 1 a
    have ne : T.rank ≠ 0 := fun k => b (k ▸ e)
    omega
  · intro k
    exact ⟨k ▸ e,fun a => by have := h 0 a; omega⟩
end Action
end Signs

namespace Signs
variable {B P : Type} [AddCommGroup B] [AddCommGroup P]

theorem extendPhase [DivisibleBy P ℤ] (H : AddSubgroup B) (h : H →+ P) :
    ∃ q : B →+ P, ∀ x : H, q x = h x := by
  let _ := (Module.Baer.of_divisible P).injective
  obtain ⟨q,hq⟩ := Module.Injective.out H.subtype.toIntLinearMap
    (show Function.Injective H.subtype from Subtype.val_injective) h.toIntLinearMap
  exact ⟨q.toAddMonoidHom,hq⟩

structure SignsIn (P : Type) [AddCommGroup P] where
  inc : Bit →+ P
  faithful : Function.Injective inc
  complete : ∀ p : P, p + p = 0 → ∃ b, inc b = p

namespace Action
variable (T : Action B)
def Fixed (q : B →+ P) := ∀ x, q (T.f x) = q x
def Same (q r : B →+ P) := ∃ a : B →+ P, ∀ x, q x - r x = a (T.norm x)

theorem sign_only (q : B →+ P) (h : T.Fixed q) (c : T.K) : q c + q c = 0 := by
  have hc : T.f c + (c : B) = 0 := c.property
  have e := congrArg q hc
  rw [map_add,h c,map_zero] at e
  exact e

theorem descends (I : SignsIn P) (q : B →+ P) (h : T.Fixed q) :
    ∃ l : State T.V, ∀ c : T.K, I.inc (l (T.proj c)) = q c := by
  choose a ha using fun c : T.K => I.complete _ (T.sign_only q h c)
  let g : T.K →+ Bit :=
    { toFun := a
      map_zero' := by apply I.faithful; rw [ha,map_zero]; exact map_zero q
      map_add' := by
        intro x y
        apply I.faithful
        rw [map_add,ha,ha,ha]
        exact map_add q _ _ }
  have le : T.D ≤ g.ker := by
    rintro c ⟨x,rfl⟩
    change a (T.diff x) = 0
    apply I.faithful
    rw [ha,map_zero]
    change q (T.f x - x) = 0
    rw [map_sub,h x,sub_self]
  exact ⟨(QuotientAddGroup.lift T.D g le).toZModLinearMap 2,ha⟩

theorem realizes [DivisibleBy P ℤ] (I : SignsIn P) (l : State T.V) :
    ∃ q : B →+ P, T.Fixed q ∧ ∀ c : T.K, I.inc (l (T.proj c)) = q c := by
  let g := I.inc.comp (l.toAddMonoidHom.comp T.proj)
  obtain ⟨q,hq⟩ := extendPhase T.K g
  refine ⟨q,?_,fun c => (hq c).symm⟩
  intro x
  apply sub_eq_zero.mp
  rw [← map_sub]
  change q (T.diff x) = 0
  have hh : T.proj (T.diff x) = 0 := (QuotientAddGroup.eq_zero_iff _).mpr ⟨x,rfl⟩
  rw [hq]
  change I.inc (l (T.proj (T.diff x))) = 0
  rw [hh,map_zero,map_zero]

theorem exact_kernel [DivisibleBy P ℤ] (q r : B →+ P) :
    T.Same q r ↔ ∀ c : T.K, q c = r c := by
  constructor
  · rintro ⟨a,h⟩ c
    have e := h c
    rw [show T.norm c = 0 from c.property,map_zero] at e
    exact sub_eq_zero.mp e
  · intro h
    choose t ht using fun y : T.norm.range => y.property
    let δ := q - r
    have same (x y : B) (e : T.norm x = T.norm y) : δ x = δ y := by
      apply sub_eq_zero.mp
      rw [← map_sub]
      have hh : T.norm (x-y) = 0 := by rw [map_sub,e,sub_self]
      exact sub_eq_zero.mpr (h ⟨x-y,hh⟩)
    let g : T.norm.range →+ P :=
      { toFun := fun y => δ (t y)
        map_zero' := by
          exact (same (t 0) 0 ((ht 0).trans (map_zero T.norm).symm)).trans (map_zero δ)
        map_add' := by
          intro x y
          rw [← map_add]
          apply same
          rw [ht,map_add,ht,ht]
          rfl }
    obtain ⟨a,ha⟩ := extendPhase T.norm.range g
    refine ⟨a,fun x => ?_⟩
    let y : T.norm.range := ⟨T.norm x,x,rfl⟩
    exact (same x (t y) (ht y).symm).trans (ha y).symm

theorem classify [DivisibleBy P ℤ] (I : SignsIn P) (q r : B →+ P)
    (u v : State T.V) (hu : ∀ c : T.K, I.inc (u (T.proj c)) = q c)
    (hv : ∀ c : T.K, I.inc (v (T.proj c)) = r c) : T.Same q r ↔ u = v := by
  rw [T.exact_kernel]
  constructor
  · intro he
    apply LinearMap.ext
    intro x
    obtain ⟨c,rfl⟩ := QuotientAddGroup.mk'_surjective T.D x
    apply I.faithful
    exact (hu c).trans ((he c).trans (hv c).symm)
  · rintro rfl c
    exact (hu c).symm.trans (hv c)
end Action
end Signs

namespace Signs
open Module
abbrev integers := AddSubgroup.zmultiples (1 : ℚ)
abbrev Turns := ℚ ⧸ integers
abbrev turn := QuotientAddGroup.mk' integers
instance divisible : DivisibleBy Turns ℤ :=
  Function.Surjective.divisibleBy turn (QuotientAddGroup.mk'_surjective integers)
    (fun x n => map_zsmul turn n x)
def half : Turns := turn (1/2)

theorem double_half : half + half = 0 := by
  unfold half
  rw [← map_add,show (1:ℚ)/2+1/2 = 1 by norm_num]
  exact (QuotientAddGroup.eq_zero_iff _).mpr (AddSubgroup.mem_zmultiples_iff.mpr ⟨1,one_zsmul _⟩)

theorem half_ne : half ≠ 0 := by
  intro e
  obtain ⟨k,h⟩ := AddSubgroup.mem_zmultiples_iff.mp ((QuotientAddGroup.eq_zero_iff _).mp e)
  rw [zsmul_eq_mul,mul_one] at h
  have eq : (2:ℤ)*k = 1 := by
    have he : (2:ℚ)*k = 1 := by linarith
    exact_mod_cast he
  omega

theorem binary (x : Bit) : x = 0 ∨ x = 1 :=
  (by decide +kernel : ∀ y : Bit, y = 0 ∨ y = 1) x

def embed : Bit →+ Turns where
  toFun b := if b = 0 then 0 else half
  map_zero' := by simp
  map_add' := by
    intro x y
    rcases binary x with rfl|rfl <;> rcases binary y with rfl|rfl <;>
      simp [show (1:Bit)+1 = 0 by decide +kernel,double_half]

def phases : SignsIn Turns where
  inc := embed
  faithful := by
    intro x y
    rcases binary x with rfl|rfl <;> rcases binary y with rfl|rfl <;>
      simp [embed,half_ne,Ne.symm half_ne]
  complete := by
    intro p hp
    obtain ⟨x,rfl⟩ := QuotientAddGroup.mk'_surjective integers p
    rw [← map_add] at hp
    obtain ⟨k,h⟩ := AddSubgroup.mem_zmultiples_iff.mp ((QuotientAddGroup.eq_zero_iff _).mp hp)
    rw [zsmul_eq_mul,mul_one] at h
    refine ⟨k • (1 : Bit),?_⟩
    rw [map_zsmul,show embed 1 = half by simp [embed]]
    unfold half
    rw [← map_zsmul,zsmul_eq_mul]
    exact congrArg turn (by linarith : (k:ℚ)*(1/2) = x)

section Restricted
variable {V : Type} [AddCommGroup V] [Module Bit V] [Finite V]
variable {X Y : Type} (s : X → State V) (r : X → Y)

theorem budget (n : ℕ) :
    (∃ k ≤ n, ∃ p : Fin k → V, Works s r p) ↔
    ∃ U, Avoid s r U ∧ finrank Bit (State V ⧸ U) ≤ n := by
  constructor
  · rintro ⟨k,hk,p,hp⟩
    obtain ⟨U,ok,le⟩ := restricted_lower s r p hp
    refine ⟨U,ok,?_⟩
    have eq := U.finrank_quotient_add_finrank
    rw [Subspace.dual_finrank_eq] at eq
    omega
  · rintro ⟨U,ok,h⟩
    exact ⟨_,h,restricted_upper s r U ok⟩

omit [Finite V] in
theorem one_test (c : V) :
    Rec (fun x => (r x,s x c)) id ↔ ∀ x y, r x = r y → x ≠ y → (s x - s y) c = 1 := by
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h x y hr ne
    rcases binary ((s x - s y) c) with e|e
    · exact (ne (h x y (Prod.ext hr (sub_eq_zero.mp e)))).elim
    · exact e
  · intro h x y he
    change x = y
    by_contra ne
    have one := h x y (congrArg Prod.fst he) ne
    have z : s x c = s y c := congrArg Prod.snd he
    rw [LinearMap.sub_apply,z,sub_self] at one
    exact zero_ne_one one
end Restricted
end Signs

namespace Signs.Action
open Module
variable {B : Type} [AddCommGroup B] (T : Action B)

-- The two paths have arbitrary slide, cap and endpoint basis choices.
theorem gauge_cancel {P : Type} [AddCommGroup P] (u v w a b d z : P) :
    ((u+v+z)+(a-b)+b+d) - ((u+v-w)+(w+a)+d) = z := by abel

theorem sign_invariant (q r : B →+ Turns) (h : T.Same q r) (c : T.K)
    (u v w a b d : Turns) :
    ((u+v+q c)+(a-b)+b+d) - ((u+v-w)+(w+a)+d) = r c := by
  rw [gauge_cancel]
  exact (T.exact_kernel q r).mp h c

def Separates {n : ℕ} (p : Fin n → T.K) :=
  ∀ q r : B →+ Turns, T.Fixed q → T.Fixed r →
    (∀ i, q (p i) = r (p i)) → T.Same q r

theorem transport {n : ℕ} (p : Fin n → T.K) :
    T.Separates p ↔ Rec (record (fun i => T.proj (p i))) id := by
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro sep u v e
    obtain ⟨q,hq,uq⟩ := T.realizes phases u
    obtain ⟨r,hr,vr⟩ := T.realizes phases v
    apply (T.classify phases q r u v uq vr).mp
    apply sep q r hq hr
    intro i
    rw [← uq,← vr]
    exact congrArg phases.inc (congrFun e i)
  · intro inj q r hq hr e
    obtain ⟨u,uq⟩ := T.descends phases q hq
    obtain ⟨v,vr⟩ := T.descends phases r hr
    apply (T.classify phases q r u v uq vr).mpr
    apply inj u v
    funext i
    apply phases.faithful
    exact (uq (p i)).trans ((e i).trans (vr (p i)).symm)

variable [Finite B]

theorem exact_minimum :
    (∃ p : Fin T.rank → T.K, T.Separates p) ∧
    (∀ n, ∀ p : Fin n → T.K, T.Separates p → T.rank ≤ n) := by
  obtain ⟨⟨p,h⟩,lb⟩ := T.minimum
  exact ⟨⟨p,(T.transport p).mpr h⟩,fun n a ha => lb n ⟨a,(T.transport a).mp ha⟩⟩

theorem collision {n : ℕ} (p : Fin n → T.K) (small : n < T.rank) :
    ∃ q r : B →+ Turns, T.Fixed q ∧ T.Fixed r ∧ (∀ i, q (p i) = r (p i)) ∧ ¬ T.Same q r := by
  by_contra h
  apply Nat.not_le.mpr small (T.exact_minimum.2 n p ?_)
  intro q r hq hr e
  by_contra ne
  exact h ⟨q,r,hq,hr,e,ne⟩

theorem one_iff :
    ((∃ p : Fin 1 → T.K, T.Separates p) ∧ ¬ ∃ p : Fin 0 → T.K, T.Separates p) ↔
      Nat.card T.K = 2 * Nat.card T.D := by
  have eq (n : ℕ) : (∃ p : Fin n → T.K, T.Separates p) ↔ T.Enough n :=
    exists_congr fun p => T.transport p
  rw [eq,eq,T.one,T.count]
  have pos : 0 < Nat.card T.D := Nat.card_pos
  constructor
  · intro h
    rw [h,pow_one]
  · intro h
    have ht : 2 ^ T.rank = 2 ^ (1 : ℕ) :=
      Nat.eq_of_mul_eq_mul_right pos (by simpa only [pow_one] using h)
    exact Nat.pow_right_injective (by decide +kernel : 2 ≤ 2) ht

theorem state_count : Nat.card (State T.V) = 2 ^ T.rank := by
  have hf : Finite (State T.V) :=
    Finite.of_injective (fun f : State T.V => (f : T.V → Bit))
      (fun _ _ h => LinearMap.ext fun x => congrFun h x)
  let _ := Fintype.ofFinite (State T.V)
  rw [Nat.card_eq_fintype_card,Module.card_eq_pow_finrank (K := Bit),ZMod.card,
      Subspace.dual_finrank_eq]

theorem transcript_bound {n : ℕ} (read : State T.V → Fin n → Bit)
    (h : Rec read id) : T.rank ≤ n := by
  have hi : Function.Injective read := (Obelisk.recovery_iff_constant_on_fibres _ id).mp h
  have le := Nat.card_le_card_of_injective read hi
  rw [T.state_count,Nat.card_eq_fintype_card,Fintype.card_fun,Fintype.card_fin,ZMod.card] at le
  exact (Nat.pow_le_pow_iff_right (by decide +kernel : 1 < 2)).mp le
end Signs.Action

namespace Signs.Action
open Module
variable {B X Y : Type} [AddCommGroup B] [Finite B] (T : Action B)
  (s : X → State T.V) (r : X → Y)

theorem restricted_minimum (n : ℕ) :
    (∃ k ≤ n, ∃ p : Fin k → T.K, Works s r (fun i => T.proj (p i))) ↔
    ∃ U, Avoid s r U ∧ finrank Bit (State T.V ⧸ U) ≤ n := by
  rw [← budget]
  constructor
  · rintro ⟨k,h,p,w⟩
    exact ⟨k,h,_,w⟩
  · rintro ⟨k,h,p,w⟩
    choose a ha using fun i => QuotientAddGroup.mk'_surjective T.D (p i)
    refine ⟨k,h,a,?_⟩
    have e : (fun i => T.proj (a i)) = p := funext ha
    rw [e]
    exact w

omit [Finite B] in
theorem impossible (x y : X) (ne : x ≠ y) (hr : r x = r y) (hs : s x = s y)
    (k : ℕ) (p : Fin k → T.K) :
    ¬ Works s r (fun i => T.proj (p i)) := by
  intro h
  apply ne
  apply (criterion s r _).mp h x y hr
  rw [hs,sub_self]
  exact Submodule.zero_mem _

theorem zero_iff : T.Enough 0 ↔ Nat.card T.K = Nat.card T.D := by
  rw [T.count]
  constructor
  · intro h
    have z := Nat.eq_zero_of_le_zero (T.minimum.2 0 h)
    rw [z,pow_zero,one_mul]
  · intro h
    have eq : 2 ^ T.rank = 2 ^ (0 : ℕ) :=
      Nat.eq_of_mul_eq_mul_right (Nat.card_pos (α := T.D)) (by simpa only [pow_zero,one_mul] using h)
    have k := Nat.pow_right_injective (by decide +kernel : 2 ≤ 2) eq
    exact k ▸ T.minimum.1
end Signs.Action

namespace Signs
open Module
section Single
variable {V : Type} [AddCommGroup V] [Module Bit V] [Finite V]

theorem minimal_single (c : V) :
    (Rec (fun u : State V => u c) id ∧ ¬ Rec (fun _ : State V => ()) id) ↔
    finrank Bit V = 1 ∧ c ≠ 0 := by
  have unique (x y : V) (hx : x ≠ 0) (hy : y ≠ 0) (d : finrank Bit V = 1) :
      x = y := by
    let _ := Fintype.ofFinite V
    have e : Fintype.card V = 2 := by
      rw [Module.card_eq_pow_finrank (K := Bit),ZMod.card,d,pow_one]
    let f := Fintype.equivFinOfCardEq e
    apply f.injective
    exact (by decide +kernel : ∀ a b z : Fin 2, a ≠ z → b ≠ z → a = b)
      _ _ (f 0) (fun e' => hx (f.injective e')) (fun e' => hy (f.injective e'))
  unfold Rec
  simp only [Obelisk.recovery_iff_constant_on_fibres,id_eq]
  constructor
  · rintro ⟨h,f⟩
    have le : finrank Bit V ≤ 1 := by
      apply lower (fun _ : Fin 1 => c)
      apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      exact fun u v eq => h u v (congrFun eq 0)
    have ne : c ≠ 0 := by
      rintro rfl
      exact f fun u v _ => h u v (by rw [map_zero,map_zero])
    have nz : finrank Bit V ≠ 0 := by
      intro e
      apply f
      intro u v _
      apply (Module.finBasis Bit V).ext
      intro i
      have := i.isLt
      omega
    exact ⟨by omega,ne⟩
  · rintro ⟨d,ne⟩
    constructor
    · intro u v eq
      apply LinearMap.ext
      intro x
      by_cases h : x = 0
      · rw [h,map_zero,map_zero]
      · rw [unique x c h ne d,eq]
    · intro h
      have k : finrank Bit V ≤ 0 := by
        apply lower (fun _ : Fin 0 => c)
        apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
        exact fun u v _ => h u v True.intro
      omega
end Single

-- Adaptive choice on a live candidate set. Pad shorter branches with dummy charges.
inductive Plan (C : Type) : ℕ → Type where
  | stop : Plan C 0
  | ask {n : ℕ} (c : C) (next : Bit → Plan C n) : Plan C (n+1)

variable {C X : Type} (out : X → C → Bit)
def trace : {n : ℕ} → Plan C n → X → List Bit
  | _, .stop, _ => []
  | _, .ask c more, x => out x c :: trace (more (out x c)) x

def Fits : ℕ → (X → Prop) → Prop
  | 0, live => ∀ x y, live x → live y → x = y
  | n+1, live => ∃ c, ∀ b, Fits n (fun x => live x ∧ out x c = b)

theorem adaptive (n : ℕ) (live : X → Prop) :
    Fits out n live ↔ ∃ p : Plan C n,
      ∀ x y, live x → live y → trace out p x = trace out p y → x = y := by
  induction n generalizing live with
  | zero =>
    constructor
    · intro h
      exact ⟨.stop,fun x y hx hy _ => h x y hx hy⟩
    · rintro ⟨p,h⟩
      cases p
      exact fun x y hx hy => h x y hx hy rfl
  | succ n ih =>
    rw [Fits]
    constructor
    · rintro ⟨c,h⟩
      choose t ht using fun b => (ih _).mp (h b)
      refine ⟨.ask c t,?_⟩
      intro x y hx hy e
      obtain ⟨a,b⟩ := List.cons.inj e
      apply ht (out x c) x y ⟨hx,rfl⟩ ⟨hy,a.symm⟩
      rw [← a] at b
      exact b
    · rintro ⟨p,h⟩
      cases p with
      | ask c t =>
        refine ⟨c,fun b => (ih _).mpr ⟨t b,?_⟩⟩
        rintro x y ⟨hx,h1⟩ ⟨hy,h2⟩ e
        apply h x y hx hy
        rw [trace,trace,h1,h2,e]
end Signs

namespace Joint
open Signs Module
variable {C E : Type} [AddCommGroup C] [AddCommGroup E]

theorem gauge (d : C →+ E) (q r : C →+ Turns) :
    (∃ a : E →+ Turns, ∀ x, q x - r x = a (d x)) ↔ ∀ c : d.ker, q c = r c := by
  constructor
  · rintro ⟨a,h⟩ c
    have e := h c
    rw [show d c = 0 from c.property,map_zero] at e
    exact sub_eq_zero.mp e
  · intro h
    choose t ht using fun y : d.range => y.property
    let δ := q - r
    have same (x y : C) (e : d x = d y) : δ x = δ y := by
      apply sub_eq_zero.mp
      rw [← map_sub]
      have hh : d (x-y) = 0 := by rw [map_sub,e,sub_self]
      exact sub_eq_zero.mpr (h ⟨x-y,hh⟩)
    let g : d.range →+ Turns :=
      { toFun := fun y => δ (t y)
        map_zero' := by
          exact (same (t 0) 0 ((ht 0).trans (map_zero d).symm)).trans (map_zero δ)
        map_add' := by
          intro x y
          rw [← map_add]
          apply same
          rw [ht,map_add,ht,ht]
          rfl }
    obtain ⟨a,ha⟩ := extendPhase d.range g
    refine ⟨a,fun x => ?_⟩
    let y : d.range := ⟨d x,x,rfl⟩
    exact (same x (t y) (ht y).symm).trans (ha y).symm

-- The unreduced bar complex. F(gh) sends b to F(h)(F(g)b).
structure Transport (H B : Type) [Group H] [AddCommGroup B] where
  F : H → B →+ B
  unit : ∀ b, F 1 b = b
  prod : ∀ g h b, F (g*h) b = F h (F g b)

namespace Transport
variable {H B : Type} [Group H] [Fintype H] [DecidableEq H] [AddCommGroup B]
variable (T : Transport H B)
abbrev Chains (H B : Type) := H × H → B
def edge (g : H) := AddMonoidHom.single (fun _ : H => B) g
def cell (g h : H) := AddMonoidHom.single (fun _ : H × H => B) (g,h)
def face (p : H × H) : B →+ (H → B) :=
  edge p.1 + (edge p.2).comp (T.F p.1) - edge (p.1*p.2)
def d : Chains H B →+ (H → B) :=
  AddMonoidHom.mk' (fun c => ∑ p, T.face p (c p))
    (by intro x y; simp only [Pi.add_apply,map_add,Finset.sum_add_distrib])

theorem boundary (g h : H) (b : B) :
    T.d (cell g h b) = edge g b + edge h (T.F g b) - edge (g*h) b := by
  change (∑ p : H × H, T.face p ((Pi.single (g,h) b : H × H → B) p)) = _
  rw [Finset.sum_eq_single (g,h)]
  · rw [Pi.single_eq_same]
    rfl
  · intro p _ hp
    rw [Pi.single_eq_of_ne hp,map_zero]
  · simp

def assoc (g h k : H) (b : B) :=
  cell g h b + cell (g*h) k b - cell g (h*k) b - cell h k (T.F g b)
theorem closed (g h k : H) (b : B) : T.d (T.assoc g h k b) = 0 := by
  simp only [assoc,map_add,map_sub,boundary,T.prod,mul_assoc]
  abel

def rel : AddSubgroup T.d.ker :=
  AddSubgroup.closure {z | ∃ g h k b, z.val = T.assoc g h k b}
abbrev L := T.d.ker ⧸ T.rel
abbrev cls := QuotientAddGroup.mk' T.rel
def Valid (q : Chains H B →+ Turns) := ∀ g h k b, q (T.assoc g h k b) = 0

theorem descent (q : Chains H B →+ Turns) :
    T.Valid q ↔ ∃ u : T.L →+ Turns, ∀ z : T.d.ker, u (T.cls z) = q z := by
  constructor
  · intro h
    let f := q.comp T.d.ker.subtype
    have le : T.rel ≤ f.ker := by
      apply (AddSubgroup.closure_le _).mpr
      rintro z ⟨i,j,k,b,e⟩
      change q z.val = 0
      rw [e,h]
    exact ⟨QuotientAddGroup.lift T.rel f le,fun _ => rfl⟩
  · rintro ⟨u,e⟩ g h k b
    let z : T.d.ker := ⟨T.assoc g h k b,T.closed g h k b⟩
    have hz : T.cls z = 0 := (QuotientAddGroup.eq_zero_iff _).mpr
      (AddSubgroup.subset_closure ⟨g,h,k,b,rfl⟩)
    exact (e z).symm.trans (by rw [hz,map_zero])

theorem realizes (u : T.L →+ Turns) :
    ∃ q, T.Valid q ∧ ∀ z : T.d.ker, u (T.cls z) = q z := by
  obtain ⟨q,h⟩ := extendPhase T.d.ker (u.comp T.cls)
  exact ⟨q,(T.descent q).mpr ⟨u,fun z => (h z).symm⟩,fun z => (h z).symm⟩

theorem classify (q r : Chains H B →+ Turns) (u v : T.L →+ Turns)
    (hu : ∀ z : T.d.ker, u (T.cls z) = q z) (hv : ∀ z : T.d.ker, v (T.cls z) = r z) :
    (∃ a : (H → B) →+ Turns, ∀ x, q x - r x = a (T.d x)) ↔ u = v := by
  rw [gauge]
  constructor
  · intro e
    apply AddMonoidHom.ext
    intro z
    obtain ⟨x,rfl⟩ := QuotientAddGroup.mk'_surjective T.rel z
    exact (hu x).trans ((e x).trans (hv x).symm)
  · rintro rfl x
    exact (hu x).symm.trans (hv x)

-- A cyclic square embedded in the same chain space. Keep the identity cell.
def localAction (g : H) (hg : g*g=1) : Action B :=
  ⟨T.F g,fun b => by rw [← T.prod,hg,T.unit]⟩
def sq (g : H) : B →+ Chains H B := cell g g + cell 1 1
theorem square_closed (g : H) (hg : g*g=1) (c : (T.localAction g hg).K) :
    T.d (sq g c) = 0 := by
  have hc : T.F g c + (c : B) = 0 := c.property
  change T.d (cell g g c.val + cell 1 1 c.val) = 0
  rw [map_add,boundary,boundary,hg,T.unit,one_mul,eq_neg_of_add_eq_zero_left hc,map_neg]
  abel

-- Sliding a decoration by F-1 gives an associativity boundary.
omit [Fintype H] in
theorem square_relation (g : H) (hg : g*g=1) (b : B) :
    sq g (T.F g b - b) =
      - T.assoc g g g b - T.assoc 1 1 g b - T.assoc g 1 1 b := by
  simp only [sq,AddMonoidHom.add_apply,map_sub,assoc,hg,one_mul,mul_one,T.unit]
  abel
end Transport
end Joint

namespace Joint
open Signs Module
variable {M : Type} [AddCommGroup M]
abbrev trivial (M : Type) [AddCommGroup M] : Action M :=
  ⟨AddMonoidHom.id M,fun _ => rfl⟩
abbrev Two (M : Type) [AddCommGroup M] := (trivial M).K
instance twoModule (M : Type) [AddCommGroup M] : Module Bit (Two M) :=
  AddCommGroup.zmodModule (fun c => by
    rw [two_smul]
    apply Subtype.ext
    exact c.property)

theorem separate [Finite M] (x : M) (ne : x ≠ 0) : ∃ q : M →+ Turns, q x ≠ 0 := by
  let n := addOrderOf x
  have hn : 1 < n := by
    have h : n • x = 0 := addOrderOf_nsmul_eq_zero x
    have p : 0 < n := addOrderOf_pos x
    by_contra! h'
    rw [show n = 1 by omega,one_smul] at h
    exact ne h
  have hn' : 1 < (n : ℚ) := by exact_mod_cast hn
  have pn : (n : ℚ) ≠ 0 := by linarith
  let u := turn (1/(n:ℚ))
  have nz : u ≠ 0 := by
    intro h
    obtain ⟨k,e⟩ := AddSubgroup.mem_zmultiples_iff.mp ((QuotientAddGroup.eq_zero_iff _).mp h)
    rw [zsmul_eq_mul,mul_one] at e
    have h₁ : (0:ℚ) < k := e.symm ▸ one_div_pos.mpr (by linarith)
    have h₂ : (k:ℚ) < 1 := e.symm ▸ (div_lt_one (by linarith)).mpr hn'
    have a : 0 < k := by exact_mod_cast h₁
    have b : k < 1 := by exact_mod_cast h₂
    omega
  have kill : (n:ℤ) • u = 0 := by
    unfold u
    rw [← map_zsmul,zsmul_eq_mul,Int.cast_natCast,mul_one_div_cancel pn]
    exact (QuotientAddGroup.eq_zero_iff _).mpr (AddSubgroup.mem_zmultiples_iff.mpr ⟨1,one_zsmul _⟩)
  obtain ⟨q,hq⟩ := (gauge (zmultiplesHom M x) (zmultiplesHom Turns u) 0).mpr (by
    intro c
    have hc : c.val • x = 0 := c.property
    obtain ⟨k,hk⟩ := addOrderOf_dvd_iff_zsmul_eq_zero.mpr hc
    change c.val • u = 0
    rw [hk,mul_comm,mul_smul,kill,smul_zero])
  have e := hq 1
  simp only [zmultiplesHom_apply,one_zsmul,AddMonoidHom.zero_apply,sub_zero] at e
  exact ⟨q,e ▸ nz⟩

theorem binary_iff [Finite M] (x : M) :
    (∀ q : M →+ Turns, q x + q x = 0) ↔ x + x = 0 := by
  simp only [← map_add]
  constructor
  · intro h
    by_contra ne
    obtain ⟨q,hq⟩ := separate _ ne
    exact hq (h q)
  · intro e q
    rw [e,map_zero]

theorem invisible [Finite M] (x : M) (h : x + x ≠ 0) :
    ∃ q : M →+ Turns, q ≠ 0 ∧ ∀ c : Two M, q c = 0 := by
  obtain ⟨u,hu⟩ := separate _ h
  refine ⟨u+u,?_,?_⟩
  · intro e
    apply hu
    rw [map_add]
    exact DFunLike.congr_fun e x
  · intro c
    change u c + u c = 0
    rw [← map_add,show (c:M)+c = 0 from c.property,map_zero]

theorem signStates (q : M →+ Turns) :
    ∃ l : State (Two M), ∀ c : Two M, phases.inc (l c) = q c := by
  obtain ⟨s,h⟩ := (trivial M).descends phases q (fun _ => rfl)
  exact ⟨s.comp ((trivial M).proj.toZModLinearMap 2),h⟩

theorem allStates (s : State (Two M)) :
    ∃ q : M →+ Turns, ∀ c : Two M, phases.inc (s c) = q c := by
  obtain ⟨q,h⟩ := extendPhase (Two M) (phases.inc.comp s.toAddMonoidHom)
  exact ⟨q,fun c => (h c).symm⟩

def solves {n : ℕ} (p : Fin n → Two M) :=
  ∀ q r : M →+ Turns, (∀ i, q (p i) = r (p i)) → ∀ c : Two M, q c = r c

theorem equivalence {n : ℕ} (p : Fin n → Two M) :
    solves p ↔ Rec (record p) id := by
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h s t e
    obtain ⟨q,hq⟩ := allStates s
    obtain ⟨r,hr⟩ := allStates t
    have eq := h q r (fun i => (hq _).symm.trans ((congrArg phases.inc (congrFun e i)).trans (hr _)))
    exact LinearMap.ext fun c => phases.faithful ((hq c).trans ((eq c).trans (hr c).symm))
  · intro inj q r e
    obtain ⟨s,hs⟩ := signStates q
    obtain ⟨t,ht⟩ := signStates r
    have eq : s = t := inj s t (funext fun i =>
      phases.faithful ((hs _).trans ((e i).trans (ht _).symm)))
    subst t
    exact fun c => (hs c).symm.trans (ht c)

theorem minimum [Finite M] :
    solves (Module.finBasis Bit (Two M)) ∧
    ∀ n, ∀ p : Fin n → Two M, solves p → finrank Bit (Two M) ≤ n :=
  ⟨(equivalence _).mpr (upper _),fun _ p h => lower p ((equivalence p).mp h)⟩
end Joint

namespace Joint.Transport
open Signs Module
variable {H B : Type} [Group H] [Fintype H] [DecidableEq H] [AddCommGroup B]
variable (T : Transport H B)

def sqClass (g : H) (hg : g*g=1) : (T.localAction g hg).K →+ T.L :=
  T.cls.comp (((sq g).comp (T.localAction g hg).K.subtype).codRestrict T.d.ker
    (T.square_closed g hg))

theorem sq_zero (g : H) (hg : g*g=1) :
    (T.localAction g hg).D ≤ (T.sqClass g hg).ker := by
  rintro _ ⟨b,rfl⟩
  let f := fun i j k => (⟨T.assoc i j k b,T.closed i j k b⟩ : T.d.ker)
  have hf (i j k) : f i j k ∈ T.rel :=
    AddSubgroup.subset_closure ⟨i,j,k,b,rfl⟩
  let z := (T.localAction g hg).diff b
  let c : T.d.ker := ⟨sq g z.val,T.square_closed g hg z⟩
  change T.cls c = 0
  apply (QuotientAddGroup.eq_zero_iff _).mpr
  have e : c = - f g g g - f 1 1 g - f g 1 1 := by
    apply Subtype.ext
    exact T.square_relation g hg b
  rw [e]
  exact T.rel.sub_mem (T.rel.sub_mem (T.rel.neg_mem (hf _ _ _)) (hf _ _ _)) (hf _ _ _)

def includeSquare (g : H) (hg : g*g=1) :
    (T.localAction g hg).V →ₗ[Bit] Two T.L :=
  let f := QuotientAddGroup.lift _ (T.sqClass g hg) (T.sq_zero g hg)
  (f.codRestrict (Two T.L) (by
    intro x
    change f x + f x = 0
    rw [← map_add,← two_smul ℕ]
    have h : (2 : ℕ) • x = 0 := by
      obtain ⟨c,rfl⟩ := QuotientAddGroup.mk'_surjective (T.localAction g hg).D x
      rw [← map_nsmul]
      exact (QuotientAddGroup.eq_zero_iff _).mpr ((T.localAction g hg).double c)
    rw [h,map_zero])).toZModLinearMap 2

variable {I : Type} [Fintype I] (g : I → H) (invol : ∀ i, g i * g i = 1)
def combine :
    (∀ i, (T.localAction (g i) (invol i)).V) →ₗ[Bit] Two T.L :=
  ∑ i, (T.includeSquare (g i) (invol i)).comp (LinearMap.proj i)

variable [Finite B]
abbrev sumCost := ∑ i, (T.localAction (g i) (invol i)).rank
abbrev jointCost := finrank Bit (Two T.L)
abbrev overlap := finrank Bit (LinearMap.ker (T.combine g invol))
abbrev extra := finrank Bit (Two T.L ⧸ LinearMap.range (T.combine g invol))

theorem accounting :
    T.jointCost + T.overlap g invol = T.sumCost g invol + T.extra g invol := by
  have h := (T.combine g invol).finrank_range_add_finrank_ker
  rw [Module.finrank_pi_fintype] at h
  have e := (LinearMap.range (T.combine g invol)).finrank_quotient_add_finrank
  unfold jointCost overlap sumCost extra Action.rank
  omega

theorem beats : T.jointCost < T.sumCost g invol ↔ T.extra g invol < T.overlap g invol := by
  have := T.accounting g invol
  omega

theorem joint_minimum :
    solves (Module.finBasis Bit (Two T.L)) ∧
    ∀ n, ∀ p : Fin n → Two T.L, solves p → T.jointCost ≤ n :=
  Joint.minimum

theorem full_iff :
    (∀ q r : T.L →+ Turns, (∀ c : Two T.L, q c = r c) → q = r) ↔
    ∀ x : T.L, x+x = 0 := by
  constructor
  · intro h x
    by_contra ne
    obtain ⟨q,hq,z⟩ := invisible x ne
    exact hq (h q 0 z)
  · intro h q r e
    exact AddMonoidHom.ext fun x => e ⟨x,h x⟩

end Joint.Transport

namespace Unknown
open Signs Module
variable {A Q : Type} (line : Q → A → Bool)
variable (V : A → Type) [∀ a, AddCommGroup (V a)] [∀ a, Module Bit (V a)] [∀ a, Finite (V a)]
abbrev StateAt (a : A) := State (V a)
abbrev cost (a : A) := finrank Bit (V a)

-- A calibrated tree pays the binary dimension in each surviving leaf.
inductive Weighted : ℕ → (A → Prop) → Prop
| finish {n L} (unique : ∀ a b, L a → L b → a = b)
    (budget : ∀ a, L a → cost V a ≤ n) : Weighted n L
| ask {n L} (q : Q)
    (step : ∀ b, Weighted n (fun a => L a ∧ line q a = b)) : Weighted (n+1) L

-- Generous relaxation. Before calibration, a single sign query can even choose
-- a different charge in each hidden action, but must be linear in the state.
abbrev Live := ∀ a, StateAt V a → Prop
inductive Can : ℕ → Live V → Prop
| finish {n} {L : Live V}
    (unique : ∀ a b, (∃ x, L a x) → (∃ x, L b x) → a = b)
    (menu : ∀ a, (∃ x, L a x) → ∃ k ≤ n, ∃ p : Fin k → V a,
      ∀ x y, L a x → L a y → record p x = record p y → x = y) : Can n L
| ask {n} {L : Live V} (q : Q)
    (step : ∀ b, Can n (fun a x => L a x ∧ line q a = b)) : Can (n+1) L
| sign {n} {L : Live V} (p : ∀ a, V a)
    (step : ∀ b, Can n (fun a x => L a x ∧ x (p a) = b)) : Can (n+1) L

theorem attain {n : ℕ} {L : A → Prop} (h : Weighted line V n L) :
    Can line V n (fun a _ => L a) := by
  induction h with
  | finish unique budget =>
    apply Can.finish
    · rintro a b ⟨_,ha⟩ ⟨_,hb⟩
      exact unique a b ha hb
    · rintro a ⟨_,ha⟩
      exact ⟨_,budget a ha,Module.finBasis Bit (V a),
        fun x y _ _ e => (Obelisk.recovery_iff_constant_on_fibres _ id).mp (upper (V a)) x y e⟩
  | ask q _ ih => exact Can.ask q ih

-- Follow all positive signs, retaining the kernels of the already asked probes.
omit [∀ a, Finite (V a)] in
theorem postpone {n : ℕ} {L : Live V} (h : Can line V n L) :
    ∀ (W : Type) [AddCommGroup W] [Module Bit W] [Module.Finite Bit W]
      (past : ∀ a, StateAt V a →ₗ[Bit] W) (S : A → Prop),
      (∀ a, S a → ∀ x, past a x = 0 → L a x) →
      Weighted line V (n + finrank Bit W) S := by
  induction h with
  | @finish n L unique menu =>
    intro W _ _ _ past S sub
    have live (a) (h : S a) : ∃ x, L a x := ⟨0,sub a h 0 (map_zero _)⟩
    apply Weighted.finish
    · exact fun a b ha hb => unique a b (live a ha) (live b hb)
    · intro a ha
      obtain ⟨k,hk,p,hp⟩ := menu a (live a ha)
      have inj : Function.Injective ((record p).prod (past a)) := by
        apply LinearMap.ker_eq_bot.mp
        apply eq_bot_iff.mpr
        intro x hx
        have e := LinearMap.mem_ker.mp hx
        have h1 : record p x = 0 := congrArg Prod.fst e
        have h2 : past a x = 0 := congrArg Prod.snd e
        exact hp x 0 (sub a ha x h2) (sub a ha 0 (map_zero _)) (h1.trans (map_zero _).symm)
      have le := LinearMap.finrank_le_finrank_of_injective inj
      rw [Subspace.dual_finrank_eq,Module.finrank_prod,Module.finrank_pi,Fintype.card_fin] at le
      exact le.trans (Nat.add_le_add_right hk _)
  | ask q _ ih =>
    intro W _ _ _ past S sub
    rw [Nat.succ_add]
    apply Weighted.ask q
    intro b
    apply ih b W past (fun a => S a ∧ line q a = b)
    exact fun a h x hx => ⟨sub a h.1 x hx,h.2⟩
  | sign p _ ih =>
    intro W _ _ _ past S sub
    let next (a : A) := (past a).prod (Dual.eval Bit (V a) (p a))
    have h := ih 0 (W × Bit) next S (by
      intro a ha x hx
      exact ⟨sub a ha x (congrArg Prod.fst hx),congrArg Prod.snd hx⟩)
    rw [Module.finrank_prod,Module.finrank_self,← Nat.add_assoc,← Nat.succ_eq_add_one,
      ← Nat.succ_add] at h
    exact h

theorem exact_unknown (n : ℕ) (L : A → Prop) :
    Can line V n (fun a _ => L a) ↔ Weighted line V n L := by
  refine ⟨fun h => ?_,attain line V⟩
  have k := postpone line V h (Fin 0 → Bit) (fun _ => 0) L (fun _ h _ _ => h)
  simpa only [Module.finrank_pi,Fintype.card_fin,Nat.add_zero] using k

theorem beats_sum (s : ℕ) (L : A → Prop) :
    (∃ n < s, Can line V n (fun a _ => L a)) ↔
      ∃ n < s, Weighted line V n L := by
  simp only [exact_unknown]
end Unknown

namespace Unknown
open Signs Module
variable {A Q : Type} (line : Q → A → Bool)
-- A realizable depth profile for a tree of line tests only.
inductive Profile : (A → Prop) → (A → ℕ) → Prop
| leaf {L : A → Prop} (h : ∀ a b, L a → L b → a = b) : Profile L (fun _ => 0)
| fork {L : A → Prop} (q : Q) (d : Bool → A → ℕ)
    (h : ∀ b, Profile (fun a => L a ∧ line q a = b) (d b)) :
    Profile L (fun a => d (line q a) a + 1)

variable (V : A → Type) [∀ a, AddCommGroup (V a)] [∀ a, Module Bit (V a)]

theorem profile {n : ℕ} {L : A → Prop} :
    Weighted line V n L ↔
      ∃ d, Profile line L d ∧ ∀ a, L a → d a + cost V a ≤ n := by
  constructor
  · intro w
    induction w with
    | finish unique budget =>
      exact ⟨_,Profile.leaf unique,fun a h => by simpa using budget a h⟩
    | ask q _ ih =>
      choose d hd hb using ih
      refine ⟨_,Profile.fork q d hd,?_⟩
      intro a h
      have := hb (line q a) a ⟨h,rfl⟩
      omega
  · rintro ⟨d,t,b⟩
    induction t generalizing n with
    | leaf h => exact Weighted.finish h (fun a ha => by simpa using b a ha)
    | @fork L q d h ih =>
      cases n with
      | zero =>
        apply Weighted.finish
        · intro a _ ha _
          have := b a ha
          dsimp only at this
          omega
        · intro a ha
          have := b a ha
          dsimp only at this
          omega
      | succ n =>
        apply Weighted.ask q
        intro y
        apply ih y
        rintro a ⟨ha,rfl⟩
        have := b a ha
        dsimp only at this
        omega

variable [∀ a, Finite (V a)]
theorem exact_depth (n : ℕ) (L : A → Prop) :
    Can line V n (fun a _ => L a) ↔
      ∃ d, Profile line L d ∧ ∀ a, L a → d a + cost V a ≤ n :=
  (exact_unknown line V n L).trans (profile line V)

theorem strict_saving {I : Type} [Fintype I] (individual : I → ℕ) (L : A → Prop)
    (nonempty : ∃ a, L a) :
    (∃ n < ∑ i, individual i, Can line V n (fun a _ => L a)) ↔
      ∃ d, Profile line L d ∧ ∀ a, L a → d a + cost V a < ∑ i, individual i := by
  constructor
  · rintro ⟨n,h,c⟩
    obtain ⟨d,t,p⟩ := (exact_depth line V n L).mp c
    exact ⟨d,t,fun a ha => lt_of_le_of_lt (p a ha) h⟩
  · rintro ⟨d,t,p⟩
    obtain ⟨a,h⟩ := nonempty
    have := p a h
    refine ⟨(∑ i, individual i)-1,by omega,(exact_depth line V _ L).mpr ⟨d,t,?_⟩⟩
    intro x hx
    have := p x hx
    omega
end Unknown

namespace Joint.Transport
open Unknown
variable {H B : Type} [Group H] [Fintype H] [DecidableEq H]
  [AddCommGroup B] [Finite B] [DecidableEq B]
def lineTest (q : H × B × B) (T : Transport H B) : Bool :=
  decide (T.F q.1 q.2.1 = q.2.2)

omit [Fintype H] [DecidableEq H] [Finite B] in
theorem observed (T S : Transport H B) (h : ∀ q, lineTest q T = lineTest q S) : T = S := by
  have eq : T.F = S.F := by
    funext g
    apply AddMonoidHom.ext
    intro b
    have z := h (g,b,T.F g b)
    simpa [lineTest,eq_comm] using z
  cases T
  cases S
  congr

abbrev Spaces (T : Transport H B) : Type := Two T.L
theorem unknown_minimum (n : ℕ) (L : Transport H B → Prop) :
    Can lineTest Spaces n (fun t _ => L t) ↔
      ∃ d, Profile lineTest L d ∧ ∀ t, L t → d t + t.jointCost ≤ n :=
  exact_depth lineTest Spaces n L

theorem beats_individual {I : Type} [Fintype I] (individual : I → ℕ)
    (L : Transport H B → Prop) (exists_action : ∃ t, L t) :
    (∃ n < ∑ i, individual i, Can lineTest Spaces n (fun t _ => L t)) ↔
      ∃ d, Profile lineTest L d ∧ ∀ t, L t → d t + t.jointCost < ∑ i, individual i :=
  strict_saving lineTest Spaces individual L exists_action
end Joint.Transport
-- Axiom audit
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Signs.Action.double
#print axioms Signs.Action.count
#print axioms Signs.lower
#print axioms Signs.upper
#print axioms Signs.criterion
#print axioms Signs.restricted_lower
#print axioms Signs.restricted_upper
#print axioms Signs.Action.minimum
#print axioms Signs.Action.one
#print axioms Signs.extendPhase
#print axioms Signs.Action.sign_only
#print axioms Signs.Action.descends
#print axioms Signs.Action.realizes
#print axioms Signs.Action.exact_kernel
#print axioms Signs.Action.classify
#print axioms Signs.double_half
#print axioms Signs.half_ne
#print axioms Signs.binary
#print axioms Signs.budget
#print axioms Signs.one_test
#print axioms Signs.Action.gauge_cancel
#print axioms Signs.Action.sign_invariant
#print axioms Signs.Action.transport
#print axioms Signs.Action.exact_minimum
#print axioms Signs.Action.collision
#print axioms Signs.Action.one_iff
#print axioms Signs.Action.state_count
#print axioms Signs.Action.transcript_bound
#print axioms Signs.Action.restricted_minimum
#print axioms Signs.Action.impossible
#print axioms Signs.Action.zero_iff
#print axioms Signs.minimal_single
#print axioms Signs.adaptive
#print axioms Joint.gauge
#print axioms Joint.Transport.boundary
#print axioms Joint.Transport.closed
#print axioms Joint.Transport.descent
#print axioms Joint.Transport.realizes
#print axioms Joint.Transport.classify
#print axioms Joint.Transport.square_closed
#print axioms Joint.Transport.square_relation
#print axioms Joint.separate
#print axioms Joint.binary_iff
#print axioms Joint.invisible
#print axioms Joint.signStates
#print axioms Joint.allStates
#print axioms Joint.equivalence
#print axioms Joint.minimum
#print axioms Joint.Transport.sq_zero
#print axioms Joint.Transport.accounting
#print axioms Joint.Transport.beats
#print axioms Joint.Transport.joint_minimum
#print axioms Joint.Transport.full_iff
#print axioms Unknown.attain
#print axioms Unknown.postpone
#print axioms Unknown.exact_unknown
#print axioms Unknown.beats_sum
#print axioms Unknown.profile
#print axioms Unknown.exact_depth
#print axioms Unknown.strict_saving
#print axioms Joint.Transport.observed
#print axioms Joint.Transport.unknown_minimum
#print axioms Joint.Transport.beats_individual
