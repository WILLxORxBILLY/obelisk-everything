import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Finset.Card
import Mathlib.Data.ZMod.Basic
namespace Archive
variable {X M N H : Type}
def recover (a : X → M) (b : X → N) := ∀ x y, b x = b y → a x = a y
def novel (a : X → M) (h : X → H) := ∃ x y, a x = a y ∧ h x ≠ h y

theorem strict {a : X → M} {b : X → N} {h : X → H}
    (old : recover a b) (recorded : recover h b) (fresh : novel a h) :
    recover a b ∧ ¬recover b a := by
  refine ⟨old, ?_⟩
  obtain ⟨x,y,e,d⟩ := fresh
  exact fun rev => d (recorded x y (rev x y e))

open scoped Classical
noncomputable def pairs [Fintype X] (a : X → M) :=
  Finset.univ.filter (fun p : X × X => a p.1 = a p.2)

theorem decrease [Fintype X] {a : X → M} {b : X → N} {h : X → H}
    (old : recover a b) (recorded : recover h b) (fresh : novel a h) :
    (pairs b).card < (pairs a).card := by
  apply Finset.card_lt_card
  constructor
  · intro p hp
    simp only [pairs,Finset.mem_filter,Finset.mem_univ,true_and] at hp ⊢
    exact old _ _ hp
  · intro sub
    obtain ⟨x,y,e,d⟩ := fresh
    have hp : (x,y) ∈ pairs a := by simp [pairs,e]
    have hq := sub hp
    simp only [pairs,Finset.mem_filter,Finset.mem_univ,true_and] at hq
    exact d (recorded x y hq)

theorem capacity [Fintype M] [Fintype H] [Fintype N]
    (f : M × H → N)
    (old : recover Prod.fst f) (recorded : recover Prod.snd f) :
    Fintype.card M * Fintype.card H ≤ Fintype.card N := by
  rw [← Fintype.card_prod]
  exact Fintype.card_le_of_injective f (fun x y e => Prod.ext (old x y e) (recorded x y e))

theorem bits [Fintype M] [Fintype N] (n : ℕ)
    (f : M × (Fin n → Bool) → N)
    (old : recover Prod.fst f) (recorded : recover Prod.snd f) :
    Fintype.card M * 2^n ≤ Fintype.card N := by
  simpa using capacity f old recorded

theorem swapRead (B : M → M → Bool) (q m x : M) :
    B q (Prod.swap (m,x)).1 = B q x ∧ Prod.swap (Prod.swap (m,x)) = (m,x) :=
  ⟨rfl,rfl⟩
#print axioms strict
#print axioms decrease
#print axioms bits
end Archive

namespace Archive
open scoped Classical
variable {X M N H : Type} [Fintype X]

theorem balance (a : X → M) (b : X → N) :
    (pairs a \ pairs b).card + (pairs b).card =
    (pairs b \ pairs a).card + (pairs a).card := by
  rw [Finset.card_sdiff_add_card, Finset.card_sdiff_add_card,
      Finset.union_comm]

theorem stationary (a : X → M) (b : X → N) (h : X → H)
    (same : (pairs a).card = (pairs b).card)
    (old : recover a b) (recorded : recover h b) : recover h a := by
  intro x y eq
  by_contra d
  exact (Nat.ne_of_lt (decrease old recorded (show novel a h from ⟨x,y,eq,d⟩))) same.symm

theorem permutation (a : X → M) (u : Equiv.Perm X) :
    (pairs a).card = (pairs (a ∘ u)).card := by
  symm
  apply Finset.card_bij (fun p _ => (u p.1,u p.2))
  · intro p hp
    simpa [pairs] using hp
  · intro p _ q _ eq
    exact Prod.ext (u.injective (congrArg (@Prod.fst X X) eq))
      (u.injective (congrArg (@Prod.snd X X) eq))
  · intro p hp
    refine ⟨(u.symm p.1,u.symm p.2), ?_, ?_⟩
    · simpa [pairs] using hp
    · simp

#print axioms permutation
#print axioms balance
#print axioms stationary
end Archive
