import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Module.LinearMap.Basic

open Finset
set_option autoImplicit false
namespace PacketIsolation
abbrev Bit := ZMod 2
variable {C V : Type} [DecidableEq C] [Fintype C] [AddCommGroup V] [Module Bit V]

/-- A read of the retained coordinates, allowing a constant, isolates s. -/
def Isolates (r : C → V) (s : C) : Prop :=
  ∃ l : V →ₗ[Bit] Bit, ∃ b : Bit, ∀ x, l (r x) = b + if x = s then 1 else 0

omit [Fintype C] in
/-- Pull a named flat indicator back along a total injective word.
    The possibly much larger charged space does not enter the bound. -/
theorem pullback {X W : Type} [DecidableEq X] [AddCommGroup W] [Module Bit W]
    (r : C → V) (curve : C → X) (embed : Function.Injective curve)
    (u : X → X) (inj : Function.Injective u)
    (bank : X → W) (f : X) (s : C) (hit : u (curve s) = f)
    (flat : W →ₗ[Bit] Bit) (read : ∀ x, flat (bank x) = if x = f then 1 else 0)
    (A : V →ₗ[Bit] W) (a : W) (word : ∀ t, bank (u (curve t)) = a + A (r t)) :
    Isolates r s := by
  refine ⟨flat.comp A, -flat a, ?_⟩
  intro t
  have h := read (u (curve t))
  simp only [word, map_add, ← hit, inj.eq_iff, embed.eq_iff] at h
  change flat (A (r t)) = _
  rw [← h, ← add_assoc, neg_add_cancel, zero_add]

/-- Each independently named point contributes a full bit of disjoint
    translates of the remaining points. This holds for every record size. -/
theorem packing [Fintype V] (r : C → V) (inj : Function.Injective r)
    (S : Finset C) (iso : ∀ s ∈ S, Isolates r s) :
    2^S.card * (Fintype.card C - S.card) ≤ Fintype.card V := by
  by_cases emp : (Sᶜ : Finset C).Nonempty
  · obtain ⟨z,hz⟩ := emp
    let h (s : S) := iso s s.property
    choose l b hl using h
    let shift (u : S → Bit) := ∑ j : S, u j • (r j - r z)
    let code (p : (S → Bit) × ↥(Sᶜ : Finset C)) := shift p.1 + r p.2
    have result (p : (S → Bit) × ↥(Sᶜ : Finset C)) (i : S) :
        l i (code p) = p.1 i + b i := by
      have aux (x : C) (hx : x ∈ Sᶜ) : l i (r x) = b i := by
        have ne : x ≠ (i:C) := fun eq => mem_compl.mp hx (eq.symm ▸ i.property)
        simp [hl i x, ne]
      have one (j : S) : l i (r j - r z) = if j = i then 1 else 0 := by
        rw [map_sub, aux z hz,hl,add_sub_cancel_left]
        by_cases he : j = i
        · subst j; simp
        · have hn : (j:C) ≠ (i:C) := fun e => he (Subtype.ext e)
          simp [hn,he]
      dsimp only [code, shift]
      rw [map_add, aux p.2 p.2.property, map_sum]
      simp_rw [map_smul, one]
      simp [smul_eq_mul, mul_ite]
    have ok : Function.Injective code := by
      rintro ⟨u,x⟩ ⟨v,y⟩ eq
      have uv : u = v := by
        funext i
        exact add_right_cancel ((result (u,x) i).symm.trans (eq ▸ result (v,y) i))
      subst v
      exact Prod.ext rfl (Subtype.ext (inj (add_left_cancel
        (show shift u + r x = shift u + r y from eq))))
    have n := Fintype.card_le_of_injective code ok
    simpa [Fintype.card_fun, Bit, ZMod.card, card_compl] using n
  · have hz := not_nonempty_iff_eq_empty.mp emp
    rw [← card_compl,hz,card_empty,mul_zero]
    exact Nat.zero_le _

/-- An upper bound for any set of curved records that can reach a flat.
    k counts retained outputs of change, including shared intermediate gates. -/
theorem ceiling {k : ℕ} (r : Fin 8 → Fin (3+k) → Bit) (inj : Function.Injective r)
    (S : Finset (Fin 8)) (iso : ∀ s ∈ S, Isolates r s) :
    (k = 2 → S.card ≤ 2) ∧ (k = 3 → S.card ≤ 4) ∧ (k ≤ 3 → S.card < 8) := by
  have h (m : ℕ) (hm : m ≤ S.card) :
      2^m * (8-m) ≤ 2^(3+k) := by
    obtain ⟨t,ht,e⟩ := exists_subset_card_eq hm
    simpa [Fintype.card_fun, Bit, ZMod.card, e] using
      packing r inj t (fun i hi => iso i (ht hi))
  refine ⟨?_, ?_, ?_⟩
  · rintro rfl
    by_contra! bad
    exact (by decide : ¬ 2^3 * (8-3:ℕ) ≤ 2^(3+2)) (h 3 bad)
  · rintro rfl
    by_contra! bad
    exact (by decide : ¬ 2^5 * (8-5:ℕ) ≤ 2^(3+3)) (h 5 bad)
  · intro le
    by_contra! bad
    have h7 := h 7 (by omega)
    have high : 2^(3+k) ≤ (2:ℕ)^6 := Nat.pow_le_pow_right (by decide) (by omega)
    exact (by decide : ¬ 2^7 * (8-7:ℕ) ≤ 2^6) (h7.trans high)

#print axioms pullback
#print axioms packing
#print axioms ceiling

/-- The first three rows are sign parities, the last is one on the curve. -/
def coord (i : Fin 4) (x : Fin 8) : Bit :=
  if i.val = 3 ∨ x.val / 2^i.val % 2 = 1 then 1 else 0

private theorem evenProducts : ∀ i j : Fin 4, ∑ x, coord i x * coord j x = 0 := by
  decide +kernel

def affine (c : Fin 4 → Bit) (x : Fin 8) := ∑ i, c i * coord i x

theorem productSum (a b : Fin 4 → Bit) : ∑ x, affine a x * affine b x = 0 := by
  unfold affine
  simp_rw [sum_mul, mul_sum]
  rw [sum_comm]
  apply sum_eq_zero
  intro i _
  rw [sum_comm]
  apply sum_eq_zero
  intro j _
  simp_rw [mul_mul_mul_comm (a i) _ (b j), ← mul_sum, evenProducts,mul_zero]

/-- Even after one product and any XOR readout, no delta is available. -/
theorem noSingleton (a b c : Fin 4 → Bit) (d : Bit) (s : Fin 8) :
    ¬ ∀ x, affine c x + d * (affine a x * affine b x) = if x = s then 1 else 0 := by
  intro eq
  have ha : ∑ x, affine c x = 0 := by
    have e : ∀ x, coord 3 x = 1 := by intro x; simp [coord]
    unfold affine
    rw [sum_comm]
    apply sum_eq_zero
    intro i _
    have hi := evenProducts i 3
    simp_rw [e, mul_one] at hi
    rw [← mul_sum, hi, mul_zero]
  have h := congrArg (fun f : Fin 8 → Bit => ∑ x, f x) (funext eq)
  simp only [sum_add_distrib, ha, ← mul_sum, productSum, mul_zero, add_zero] at h
  simp at h

#print axioms productSum
#print axioms noSingleton
end PacketIsolation
