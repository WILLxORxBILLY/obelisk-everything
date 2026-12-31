import Mathlib.Data.Finset.Prod
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic
/-! # Others hold each other. Lean 4.15.0, Mathlib. Agent-written, Dec 31, 2026. (CHAIN step 266)
At each place is one thing at most: x, y or x + y, the meanings of one pair, by odd and even. Nobody: 0. A link joins two places. What is kept: the number of links whose two ends are other to each other.
1. `only_the_swap`: let what is at the two ends of a link change so that the number and the whole of the two stay, with no names. Then nothing happens, or the two change places. That is the register's turn by the link (step 170, `turn_is_swap`).
2. `parted_has_few`, `never_parts`: things, and between some of them R ("side by side and other"). If the number of things and the number of such pairs stay, and there are more pairs than n - 1 things can have among themselves, the things never fall into two parts with no such pair between them. 3. `some_group_is_large`: if every group has at most k things, there are at most n (k - 1) / 2 pairs. 4. `way_back`: a swap that keeps the count is undone by the same swap, and that keeps it too. -/
open Finset
namespace OthersHold
/-- 0 nobody, 1 x, 2 y, 3 x + y -/
abbrev Kind := Fin 4
def there (a : Kind) : ℕ := if a = 0 then 0 else 1
/-- the sum by odd and even -/
def plus (a b : Kind) : Kind := ![![0, 1, 2, 3], ![1, 0, 3, 2], ![2, 3, 0, 1], ![3, 2, 1, 0]] a b
/-- the six ways to rename x, y and x + y -/
def names : List (Kind → Kind) := [![0, 1, 2, 3], ![0, 1, 3, 2], ![0, 2, 1, 3], ![0, 2, 3, 1], ![0, 3, 1, 2], ![0, 3, 2, 1]]
theorem names_keep_sums : ∀ r ∈ names, ∀ a b, r (plus a b) = plus (r a) (r b) := by decide +kernel
theorem only_the_swap : ∀ a b a' b' : Kind, there a' + there b' = there a + there b → plus a' b' = plus a b →
    (∀ r ∈ names, r a = a → r b = b → r a' = a' ∧ r b' = b') → (a' = a ∧ b' = b) ∨ (a' = b ∧ b' = a) := by decide +kernel
section
variable {T : Type*} [DecidableEq T] (R : T → T → Prop) [DecidableRel R]
/-- how many ordered pairs of things of s are in R; each pair counts twice -/
def pairs (s : Finset T) : ℕ := ((s ×ˢ s).filter fun p => R p.1 p.2).card
def Parted (s : Finset T) : Prop := ∃ A B, A.Nonempty ∧ B.Nonempty ∧ Disjoint A B ∧ A ∪ B = s ∧ ∀ a ∈ A, ∀ b ∈ B, ¬R a b ∧ ¬R b a
theorem parted_has_few (irr : ∀ a, ¬R a a) (s : Finset T) (h : Parted R s) : pairs R s ≤ (s.card - 1) * (s.card - 2) := by
  obtain ⟨A, B, ⟨a, ha⟩, ⟨b, hb⟩, dis, rfl, no⟩ := h
  have sub : ((A ∪ B) ×ˢ (A ∪ B)).filter (fun p => R p.1 p.2) ⊆ A.offDiag ∪ B.offDiag := by
    intro p hp
    obtain ⟨h1, h2⟩ := mem_filter.1 hp
    obtain ⟨m1, m2⟩ := mem_product.1 h1
    have ne : p.1 ≠ p.2 := fun e => irr p.2 (by rw [← e]; rw [e]; rwa [e] at h2)
    rcases mem_union.1 m1 with x | x <;> rcases mem_union.1 m2 with y | y
    · exact mem_union_left _ (mem_offDiag.2 ⟨x, y, ne⟩)
    · exact absurd h2 (no _ x _ y).1
    · exact absurd h2 (no _ y _ x).2
    · exact mem_union_right _ (mem_offDiag.2 ⟨x, y, ne⟩)
  have c := (card_le_card sub).trans (card_union_le _ _)
  rw [offDiag_card, offDiag_card] at c
  unfold pairs
  rw [card_union_of_disjoint dis]
  obtain ⟨m, hm⟩ : ∃ m, A.card = m + 1 := ⟨A.card - 1, by have := card_pos.2 ⟨a, ha⟩; omega⟩
  obtain ⟨n, hn⟩ : ∃ n, B.card = n + 1 := ⟨B.card - 1, by have := card_pos.2 ⟨b, hb⟩; omega⟩
  rw [hm, hn] at c ⊢
  have e1 : (m + 1) * (m + 1) - (m + 1) = m * (m + 1) := by rw [Nat.sub_eq_iff_eq_add (by nlinarith)]; ring
  have e2 : (n + 1) * (n + 1) - (n + 1) = n * (n + 1) := by rw [Nat.sub_eq_iff_eq_add (by nlinarith)]; ring
  rw [e1, e2] at c
  rw [show m + 1 + (n + 1) - 1 = m + n + 1 by omega, show m + 1 + (n + 1) - 2 = m + n by omega]; nlinarith
/-- **Enough pairs hold for ever**, whatever the law does, in whatever order, if it keeps the number of things and of pairs -/
theorem never_parts (irr : ∀ a, ¬R a a) (law : ℕ → Finset T) (number : ∀ t, (law t).card = (law 0).card) (kept : ∀ t, pairs R (law t) = pairs R (law 0))
    (enough : ((law 0).card - 1) * ((law 0).card - 2) < pairs R (law 0)) (t : ℕ) : ¬Parted R (law t) := fun h => by
  have := parted_has_few R irr _ h
  rw [number, kept] at this; omega
/-- groups g: things in R are in one group. If no group has more than k things, there are at most n (k - 1) ordered pairs. So with more pairs than that, some group is larger than k, whatever else is about -/
theorem some_group_is_large {G : Type*} [DecidableEq G] (irr : ∀ a, ¬R a a) (s : Finset T) (g : T → G) (inside : ∀ a b, R a b → g a = g b) (k : ℕ) (many : s.card * (k - 1) < pairs R s) : ∃ a ∈ s, k < (s.filter fun b => g b = g a).card := by
  by_contra no
  push_neg at no
  have : pairs R s ≤ s.card * (k - 1) := by
    unfold pairs
    rw [card_filter, sum_product]
    refine (sum_le_card_nsmul s _ (k - 1) fun a ha => ?_).trans_eq (by rw [smul_eq_mul])
    rw [← card_filter]
    show (s.filter fun b => R a b).card ≤ k - 1
    have sub : (s.filter fun b => R a b) ⊆ (s.filter fun b => g b = g a).erase a := fun b hb => by
      obtain ⟨h1, h2⟩ := mem_filter.1 hb
      exact mem_erase.2 ⟨fun e => irr a (e ▸ h2), mem_filter.2 ⟨h1, (inside a b h2).symm⟩⟩
    have := card_le_card sub
    have mem : a ∈ s.filter fun b => g b = g a := mem_filter.2 ⟨ha, rfl⟩
    rw [card_erase_of_mem mem] at this
    have := no a ha
    omega
  omega
end
/-- m: what is at each place. The two ends p, q of a link change places if the count stays -/
def swapped {P : Type*} [DecidableEq P] (m : P → Kind) (p q : P) : P → Kind := m ∘ Equiv.swap p q
def act {P : Type*} [DecidableEq P] (count : (P → Kind) → ℕ) (p q : P) (m : P → Kind) : P → Kind := if count (swapped m p q) = count m then swapped m p q else m
theorem way_back {P : Type*} [DecidableEq P] (count : (P → Kind) → ℕ) (p q : P) (m : P → Kind) : act count p q (act count p q m) = m ∧ count (act count p q m) = count m := by
  have ss : swapped (swapped m p q) p q = m := by funext r; simp [swapped]
  unfold act
  by_cases h : count (swapped m p q) = count m
  · simp [h, ss]
  · simp [h]
end OthersHold
#print axioms OthersHold.only_the_swap
#print axioms OthersHold.parted_has_few
#print axioms OthersHold.never_parts
#print axioms OthersHold.some_group_is_large
#print axioms OthersHold.way_back
