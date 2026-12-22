import Obelisk
import ObeliskV6.Analysis.Record.PanelEntropy
open Finset
open scoped Classical
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Asymptotic.pair_bits
#print axioms ObeliskSearch.memory_iff
namespace Escape
noncomputable section
variable {X A : Type} [Fintype A] [DecidableEq A] [Zero A]

/-- The sign sum on any fixed history attains every designated output
when its DC term dominates all nonconstant characters together. -/
theorem hit (S : Finset X) (f : X → A) (C : A → A → ℤ)
    (zero : ∀ y, C 0 y = 1)
    (orth : ∀ y z, y ≠ z → ∑ i, C i y * C i z = 0)
    (K : ℤ) (small : ((univ.erase (0:A)).card : ℤ) * K < S.card)
    (bias : ∀ i ≠ 0, ∀ z, -K ≤ ∑ x ∈ S, C i (f x) * C i z)
    (z : A) : ∃ x ∈ S, f x = z := by
  by_contra h
  have ne (x : X) (hx : x ∈ S) : f x ≠ z := fun e => h ⟨x,hx,e⟩
  let a (i : A) := ∑ x ∈ S, C i (f x) * C i z
  have total : ∑ i, a i = 0 := by
    unfold a
    rw [sum_comm]
    exact sum_eq_zero fun x hx => orth _ _ (ne x hx)
  have dc : a 0 = S.card := by simp [a,zero]
  have lb : ∑ _i ∈ univ.erase (0:A), -K ≤ ∑ i ∈ univ.erase (0:A), a i :=
    sum_le_sum fun i hi => bias i (mem_erase.mp hi).1 z
  rw [sum_const,nsmul_eq_mul,mul_neg] at lb
  rw [← sum_erase_add _ _ (mem_univ (0:A)),dc] at total
  omega

theorem defeat (S : Finset X) (f : X → A) (C : A → A → ℤ)
    (zero : ∀ y, C 0 y = 1)
    (orth : ∀ y z, y ≠ z → ∑ i, C i y * C i z = 0)
    (K : ℤ) (small : ((univ.erase (0:A)).card : ℤ) * K < S.card)
    (bias : ∀ i ≠ 0, ∀ z, -K ≤ ∑ x ∈ S, C i (f x) * C i z)
    (L : Finset A) (budget : L.card < Fintype.card A) :
    ∃ x ∈ S, f x ∉ L := by
  rw [← card_univ] at budget
  obtain ⟨z,_,hz⟩ := exists_mem_notMem_of_card_lt_card budget
  obtain ⟨x,hx,rfl⟩ := hit S f C zero orth K small bias z
  exact ⟨x,hx,hz⟩

open Asymptotic
theorem lost {P : Set (Perp.Question X)} (panel : List P)
    (v : Perp.Question X) (cand keep : Finset X)
    (live : ∃ x ∈ cand, v x = true)
    (dead : ∀ y ∈ keep, v y = false)
    (rep : ∀ x ∈ cand, ∃ y ∈ keep, row panel x = row panel y) :
    ∃ x ∈ cand, ∃ y ∈ keep, v x ≠ v y ∧ conditional panel v x y = 1 := by
  obtain ⟨x,hx,h1⟩ := live
  obtain ⟨y,hy,eq⟩ := rep x hx
  have ne : v x ≠ v y := by rw [h1,dead y hy]; decide +kernel
  exact ⟨x,hx,y,hy,ne,by rw [pair_bits panel v ne,ite_eq_left eq]⟩

theorem noDecode {R : Type} (read : X → R) (v : X → Bool)
    (x y : X) (same : read x = read y) (ne : v x ≠ v y) :
    ¬ ∃ d : {r // ∃ x, read x = r} → Bool, ∀ x, d ⟨read x,x,rfl⟩ = v x := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => ne (h x y same)

def low : Perp.Question (Fin 4) := fun i => decide (i.val % 2 = 1)
def live2 : Perp.Question (Fin 4) := fun i => decide (i.val = 2)
def P4 : Set (Perp.Question (Fin 4)) := {low}
def panel4 : List P4 := [⟨low,Set.mem_singleton _⟩]
theorem fatal : conditional panel4 live2 2 0 = 1 := by
  have ne : live2 2 ≠ live2 0 := by decide +kernel
  have same : row panel4 2 = row panel4 0 := by rfl
  rw [pair_bits panel4 live2 ne,ite_eq_left same]

theorem continuation (s t : (Fin 2 × Bool) → Prop)
    (h : ObeliskSearch.SameFuture ObeliskSearch.pairs s t) :
    ∀ i, ObeliskSearch.Hit (ObeliskSearch.pairs i) s ↔
      ObeliskSearch.Hit (ObeliskSearch.pairs i) t := by
  apply (ObeliskSearch.memory_iff _ s t).mp h
  intro i j ne
  exact ⟨(j,true),rfl,fun e => ne (Eq.symm e)⟩
end
#print axioms hit
#print axioms defeat
#print axioms lost
#print axioms noDecode
#print axioms fatal
#print axioms continuation
end Escape

namespace Splice
variable {X : Type}

inductive Tree (X : Type) where
  | stop (v : Bool)
  | askX (q : X → Bool) (child : Bool → Tree X)
  | askY (q : X → Bool) (child : Bool → Tree X)

def run : Tree X → X → X → List Bool × Bool
  | .stop v, _, _ => ([], v)
  | .askX q child, x, y =>
    let r := run (child (q x)) x y
    (q x :: r.1, r.2)
  | .askY q child, x, y =>
    let r := run (child (q y)) x y
    (q y :: r.1, r.2)

theorem cross (t : Tree X) (x y : X) (same : run t x x = run t y y) :
    run t x y = run t x x := by
  induction t with
  | stop => rfl
  | askX q child ih =>
    simp only [run, Prod.mk.injEq, List.cons.injEq] at same
    obtain ⟨⟨h, e⟩, f⟩ := same
    rw [← h] at e f
    have g := ih (q x) (Prod.ext e f)
    simp only [run, g]
  | askY q child ih =>
    simp only [run, Prod.mk.injEq, List.cons.injEq] at same
    obtain ⟨⟨h, e⟩, f⟩ := same
    rw [← h] at e f
    have g := ih (q x) (Prod.ext e f)
    simp only [run, ← h, g]

theorem wrong (t : Tree X) (x y : X) (ne : x ≠ y)
    (same : run t x x = run t y y) :
    (run t x x).2 = true ∨ (x ≠ y ∧ (run t x y).2 = false) := by
  rw [cross t x y same]
  cases (run t x x).2 <;> simp [ne]

theorem pigeon [Fintype X] (t : Tree X)
    (budget : (univ.image fun x => run t x x).card < Fintype.card X) :
    ∃ x y : X, (run t x x).2 = true ∨ (x ≠ y ∧ (run t x y).2 = false) := by
  have h : ¬ Function.Injective (fun x => run t x x) := by
    intro inj
    rw [card_image_of_injective _ inj, card_univ] at budget
    exact (lt_irrefl _) budget
  unfold Function.Injective at h
  push Not at h
  obtain ⟨x,y,e,ne⟩ := h
  exact ⟨x,y,wrong t x y ne e⟩

#print axioms cross
#print axioms wrong
#print axioms pigeon
end Splice
