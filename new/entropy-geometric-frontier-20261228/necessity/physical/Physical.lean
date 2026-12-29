import Force
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Data.Fintype.Sum

/-! A flat answer needs a distinct preceding profile tick. The policy is
    the one from execution/Force.lean. No counts on starts are used. -/
set_option autoImplicit false
namespace Physical
open Function ObeliskReturn
variable {F C K A B : Type} [AddCommGroup A] [AddCommGroup B]
variable (p : Policy (F ⊕ C) K A) (e : A →+ B)

def Requests : Prop :=
  ∀ (f : F) z, ∃ n : ℕ, (p.step^[n] z).1.1 = Sum.inl f ∧ e (p.step^[n] z).2 = 0

/-- Ticks ending at a flat that also started at a flat preserve name and rank. -/
def Holds : Prop :=
  ∀ z (f g : F), z.1.1 = Sum.inl f → (p.step z).1.1 = Sum.inl g →
    (p.step z).1.1 = z.1.1 ∧ (p.step z).2 = z.2

theorem entry (asks : Requests p e) (idle : Holds p) (onto : Surjective e)
    (c : C) (k : K) (f : F) (b : B) :
    let z := ((Sum.inr c, k), (0 : A))
    ∃ (n : ℕ) (i : C), (p.step^[n] z).1.1 = Sum.inr i ∧
      (p.step (p.step^[n] z)).1.1 = Sum.inl f ∧ e (p.step (p.step^[n] z)).2 = b := by
  let x : (F ⊕ C) × K := (Sum.inr c, k)
  let z := (x, (0 : A))
  obtain ⟨u,hu⟩ := onto (-b)
  obtain ⟨n,h,a⟩ := asks f (x,u)
  rw [p.iter] at h a
  have name : (p.step^[n] z).1.1 = Sum.inl f := by
    unfold z
    rw [p.iter]
    exact h
  change e (u + (p.step^[n] z).2) = 0 at a
  rw [map_add,hu,neg_add_eq_zero] at a
  replace a := a.symm
  clear h
  induction n with
  | zero => simp [z,x] at name
  | succ n ih =>
    rw [iterate_succ_apply'] at name a
    cases hh : (p.step^[n] z).1.1 with
    | inl g =>
      obtain ⟨hn,hr⟩ := idle _ g f hh name
      exact ih (hn.symm.trans name) ((congrArg e hr.symm).trans a)
    | inr i => exact ⟨n,i,hh,name,a⟩

variable [Fintype F] [Fintype C] [Fintype K] [Fintype B]

theorem blocks (reverse : Injective p.step) (asks : Requests p e)
    (idle : Holds p) (onto : Surjective e) (c : C) (k : K) :
    Fintype.card F * Fintype.card B ≤ Fintype.card C * (Fintype.card K * 2) := by
  classical
  let x : (F ⊕ C) × K := (Sum.inr c, k)
  have witnesses : ∀ y : F × B, ∃ (i : C) (d : p.At (Sum.inr i) x),
      (p.step (p.value 0 d.val)).1.1 = Sum.inl y.1 ∧
      e (p.step (p.value 0 d.val)).2 = y.2 := by
    intro y
    obtain ⟨n,i,h,a,b⟩ := entry p e asks idle onto c k y.1 y.2
    obtain ⟨d,hd⟩ := p.index reverse x 0 n
    have hi : (p.point d).1 = Sum.inr i := by
      rw [← p.visit (0 : A),hd]
      exact h
    exact ⟨i,⟨d,hi⟩, by simpa only [hd] using a, by simpa only [hd] using b⟩
  choose i d hd using witnesses
  let addr (y : F × B) := (i y, p.slot (d y))
  have inj : Injective addr := by
    intro y v h
    have ei : i y = i v := congrArg Prod.fst h
    let dv : p.At (Sum.inr (i y)) x :=
      ⟨(d v).val, (d v).property.trans (congrArg Sum.inr ei.symm)⟩
    have ed : (d y).val = (d v).val :=
      congrArg Subtype.val (p.slot_inj (show p.slot (d y) = p.slot dv from congrArg Prod.snd h))
    obtain ⟨f,b⟩ := hd y
    rw [ed] at f b
    exact Prod.ext (Sum.inl.inj (f.symm.trans (hd v).1)) (b.symm.trans (hd v).2)
  simpa [Fintype.card_prod] using Fintype.card_le_of_injective _ inj

/-- Minimum full pad inspection plus signed weight divisibility costs
    at least 64 more slots than the coverage lower bound alone. -/
theorem budget (reverse : Injective p.step) (asks : Requests p e)
    (idle : Holds p) (onto : Surjective e) (c : C) (k : K)
    (ff : Fintype.card F = 286) (cc : Fintype.card C = 8)
    (bb : Fintype.card B = 512) :
    9152 ≤ Fintype.card K ∧ (256 ∣ Fintype.card K → 9216 ≤ Fintype.card K) := by
  have h := blocks p e reverse asks idle onto c k
  rw [ff,cc,bb] at h
  omega

open Finset
/-- Sharp largest count on a rank pair, given full support and the total. -/
theorem peak (n : Fin 256 → ℕ) (pos : ∀ i, 0 < n i) (total : ∑ i, n i = 9152)
    (r : Fin 256) : n r ≤ 8897 := by
  have low : ∑ i ∈ univ.erase r, 1 ≤ ∑ i ∈ univ.erase r, n i :=
    sum_le_sum (fun i _ => pos i)
  have s := add_sum_erase univ n (mem_univ r)
  have card : (univ.erase r).card = 255 := by
    rw [card_erase_of_mem (mem_univ _),card_univ,Fintype.card_fin]
  simp only [sum_const,smul_eq_mul,mul_one,card] at low
  omega

#print axioms entry
#print axioms blocks
#print axioms budget
#print axioms peak
end Physical
