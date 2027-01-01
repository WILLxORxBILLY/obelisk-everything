import Mathlib
/-!
ChainRound -- the exact price of one-at-a-time making, for any finite symmetry. Lean 4.15.0, Mathlib v4.15.0.
G: the symmetries of the unnamed start (the maps that keep every law). A history is a list of acts, the last first.
`stabL h`: the symmetries that keep every act of the history.
`chain`: |stabL h| = (number of acts the present symmetry cannot tell from a) * |stabL (a :: h)|.
`total`: |G| = (product, over the acts of the history, of those numbers) * |stabL h|.
`all_made`: if for every symmetry other than 1 some act of the history is moved by it, then the product is |G|.
So a law written in the constructions only can fix each act only up to these numbers; what is left is a choice among
that many alternatives at each step, log2 of the product in all: log2 |G| bits for a run that makes everything.
-/
namespace ChainRound
open MulAction
variable {G α : Type*} [Group G] [MulAction G α]
def stabL : List α → Subgroup G
  | [] => ⊤
  | a :: l => stabL l ⊓ stabilizer G a
/-- the number of acts the symmetry left by h cannot tell from a -/
noncomputable def alts (h : List α) (a : α) : ℕ := Nat.card (orbit (stabL (G := G) h) a)
theorem stab_in (h : List α) (a : α) :
    Nat.card (stabilizer (stabL (G := G) h) a) = Nat.card (stabL (G := G) (a :: h)) := by
  apply Nat.card_congr
  exact {
    toFun := fun g => ⟨g.1.1, g.1.2, mem_stabilizer_iff.2 (mem_stabilizer_iff.1 g.2)⟩
    invFun := fun g => ⟨⟨g.1, (Subgroup.mem_inf.1 g.2).1⟩, mem_stabilizer_iff.2 (mem_stabilizer_iff.1 (Subgroup.mem_inf.1 g.2).2)⟩
    left_inv := fun g => rfl
    right_inv := fun g => rfl }
/-- **One step of the chain.** -/
theorem chain [Finite G] (h : List α) (a : α) :
    Nat.card (stabL (G := G) h) = alts (G := G) h a * Nat.card (stabL (G := G) (a :: h)) := by
  rw [alts, ← stab_in, Set.Nat.card_coe_set_eq, ← index_stabilizer, mul_comm]
  exact (Subgroup.card_mul_index (stabilizer (stabL (G := G) h) a)).symm
/-- the product of the alternatives along a history, first act first -/
noncomputable def price : List α → ℕ
  | [] => 1
  | a :: l => price l * alts (G := G) l a
/-- **The whole run.** -/
theorem total [Finite G] : ∀ h : List α, Nat.card G = price (G := G) h * Nat.card (stabL (G := G) h)
  | [] => by rw [price, stabL, Subgroup.card_top, one_mul]
  | a :: l => by rw [total l, chain l a, price]; ring
theorem stabL_mem {g : G} : ∀ {h : List α}, g ∈ stabL h ↔ ∀ a ∈ h, g • a = a
  | [] => by simp [stabL]
  | a :: l => by simp [stabL, Subgroup.mem_inf, stabL_mem (h := l), mem_stabilizer_iff, and_comm]
/-- **A run that leaves no symmetry pays exactly |G|.** -/
theorem all_made [Finite G] (h : List α) (moved : ∀ g : G, g ≠ 1 → ∃ a ∈ h, g • a ≠ a) : price (G := G) h = Nat.card G := by
  have : stabL (G := G) h = ⊥ := by
    rw [eq_bot_iff]; intro g hg; by_contra ne
    obtain ⟨a, ha, hm⟩ := moved g ne; exact hm (stabL_mem.1 hg a ha)
  rw [total h, this, Subgroup.card_bot, mul_one]
end ChainRound
#print axioms ChainRound.total
#print axioms ChainRound.all_made
