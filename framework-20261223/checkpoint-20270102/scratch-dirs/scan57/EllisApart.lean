import Mathlib
/-! # Near and never. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 28, 2026.
V = the profiles, B = the comparison. Any start, any number of planes, no lists of cases. -/
open Finset
namespace Apart
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] {B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2}
/-- what firing makes from the start S, items kept -/
inductive Made (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (S : Set V) : V → Prop
  | start {u} : u ∈ S → Made B S u
  | fire {u v} : Made B S u → Made B S v → B u v = 1 → Made B S (u + v)
theorem bit (z : ZMod 2) : z = 0 ∨ z = 1 := by revert z; decide
/-- u and v are near: the same, or other, or one made item is other to both -/
def Near (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (S : Set V) (u v : V) : Prop := u = v ∨ B u v = 1 ∨ ∃ w, Made B S w ∧ B u w = 1 ∧ B w v = 1
/-- one link between two made items -/
def Link (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (S : Set V) (u v : V) : Prop := Made B S u ∧ Made B S v ∧ B u v = 1
/-- **1. Whatever is linked is near.** If any chain of links leads from u to v, however long, then in the end they are near. -/
theorem linked_is_near (S : Set V) (u v : V) (h : Relation.ReflTransGen (Link B S) u v) : Near B S u v := by
  induction h with
  | refl => exact Or.inl rfl
  | @tail x v _ s ih =>
    obtain ⟨mx, _, xv⟩ := s
    rcases ih with rfl | ux | ⟨w, mw, uw, wx⟩
    · exact Or.inr (Or.inl xv)
    · exact Or.inr (Or.inr ⟨x, mx, ux, xv⟩)
    · rcases bit (B u x) with a | a
      · rcases bit (B w v) with b | b
        · exact Or.inr (Or.inr ⟨w + x, .fire mw mx wx, by rw [map_add, uw, a, add_zero], by rw [map_add, LinearMap.add_apply, b, xv, zero_add]⟩)
        · exact Or.inr (Or.inr ⟨w, mw, uw, b⟩)
      · exact Or.inr (Or.inr ⟨x, mx, a, xv⟩)
/-- **2. Whatever is not linked is never joined.** Let the start be two pieces P and Q with no link between them. Then each made item is made in one piece, and items of different pieces are silent for ever. -/
theorem never (P Q : Set V) (sym : ∀ u v, B u v = B v u) (gap : ∀ p ∈ P, ∀ q ∈ Q, B p q = 0) :
    (∀ u v, Made B P u → Made B Q v → B u v = 0) ∧ ∀ w, Made B (P ∪ Q) w → Made B P w ∨ Made B Q w := by
  have a : ∀ u v, Made B P u → Made B Q v → B u v = 0 := by
    intro u v hu hv
    induction hu with
    | start hp => induction hv with
      | start hq => exact gap _ hp _ hq
      | fire _ _ _ ix iy => rw [map_add, ix, iy, add_zero]
    | fire _ _ _ ix iy => rw [map_add, LinearMap.add_apply, ix, iy, add_zero]
  refine ⟨a, fun w hw => ?_⟩
  induction hw with
  | start h => exact h.imp .start .start
  | @fire u v _ _ b iu iv =>
    rcases iu with pu | qu <;> rcases iv with pv | qv
    · exact Or.inl (.fire pu pv b)
    · rw [a u v pu qv] at b; exact absurd b (by decide)
    · rw [sym, a v u pv qu] at b; exact absurd b (by decide)
    · exact Or.inr (.fire qu qv b)
/-! ## A limit on size -/
variable {S : Type*} {m : S → V}
/-- a derivation (F13), as in `Speed.lean` -/
inductive D (S : Type*) | item : S → D S | fire : D S → D S → D S
def mean (m : S → V) : D S → V | .item s => m s | .fire u v => mean m u + mean m v
def From (s : S) : D S → Prop | .item t => s = t | .fire u v => From s u ∨ From s v
theorem link (u v : D S) (h : B (mean m u) (mean m v) = 1) : ∃ s t, From s u ∧ From t v ∧ B (m s) (m t) = 1 := by
  by_contra k; push_neg at k
  have z : ∀ s t, From s u → From t v → B (m s) (m t) = 0 := fun s t hs ht => (bit _).resolve_right (k s t hs ht)
  have one : ∀ (v : D S) (x : V), (∀ t, From t v → B x (m t) = 0) → B x (mean m v) = 0 := by
    intro v; induction v with
    | item t => intro x hx; exact hx t rfl
    | fire a b ia ib => intro x hx; simp only [mean, map_add]; rw [ia x fun t ht => hx t (Or.inl ht), ib x fun t ht => hx t (Or.inr ht), add_zero]
  have all : ∀ u : D S, (∀ s, From s u → B (m s) (mean m v) = 0) → B (mean m u) (mean m v) = 0 := by
    intro u; induction u with
    | item s => intro hs; exact hs s rfl
    | fire a b ia ib => intro hs; simp only [mean, map_add, LinearMap.add_apply]; rw [ia fun s h => hs s (Or.inl h), ib fun s h => hs s (Or.inr h), add_zero]
  rw [all u fun s hs => one v (m s) fun t ht => z s t hs ht] at h
  exact absurd h (by decide)
/-- f counts links in the start: it changes by at most one along a link -/
def Counts (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (m : S → V) (f : S → ℕ) : Prop := ∀ s t, B (m s) (m t) = 1 → f s ≤ f t + 1 ∧ f t ≤ f s + 1
/-- an item of size at most L: no two of its start items are more than L links apart -/
def Size (f : S → ℕ) (L : ℕ) (w : D S) : Prop := ∀ s t, From s w → From t w → f s ≤ f t + L
/-- k links from u to v, by way of items of size at most L -/
inductive Steps (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (m : S → V) (f : S → ℕ) (L : ℕ) : ℕ → D S → D S → Prop
  | none {u} : Size f L u → Steps B m f L 0 u u
  | more {k u v w} : Steps B m f L k u v → Size f L w → B (mean m v) (mean m w) = 1 → Steps B m f L (k + 1) u w
/-- **3. With a limit on size, far stays far.** Two start items d links apart need at least k links by way of items of size at most L, with d ≤ k + (k + 1) · L. This holds at every depth. -/
theorem limit_keeps_far (f : S → ℕ) (hf : Counts B m f) (L k : ℕ) (u v : D S) (h : Steps B m f L k u v) : ∀ s t, From s u → From t v → f s ≤ f t + k + (k + 1) * L ∧ f t ≤ f s + k + (k + 1) * L := by
  induction h with
  | none hu => intro s t hs ht; have := hu s t hs ht; have := hu t s ht hs; constructor <;> omega
  | @more k u v w st hw b ih =>
    intro s t hs ht
    obtain ⟨x, y, hx, hy, l⟩ := link v w b
    have ⟨l1, l2⟩ := hf x y l
    have ⟨i1, i2⟩ := ih s x hs hx
    have a := hw y t hy ht; have c := hw t y ht hy
    have e : (k + 1 + 1) * L = (k + 1) * L + L := by ring
    constructor <;> omega
/-- a row, as in `Speed.lean` -/
def Row (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (m : S → V) (r : ℕ → S) (N : ℕ) : Prop := ∀ i j, i < N → j < N → B (m (r i)) (m (r j)) = if i = j + 1 ∨ j = i + 1 then 1 else 0
/-- **4. "Only start items act" does not keep things apart.** Each firing has a start item on one side; after d firings the whole row of d + 1 items is joined all the same. -/
inductive CarriedBy (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (m : S → V) : ℕ → V → Prop
  | item (s : S) : CarriedBy B m 0 (m s)
  | act {n u} (s : S) : CarriedBy B m n u → B u (m s) = 1 → CarriedBy B m (n + 1) (u + m s)
theorem carried_joins_too (r : ℕ → S) (N : ℕ) (hr : Row B m r N) : ∀ d, d < N → CarriedBy B m d (∑ k ∈ range (d + 1), m (r k)) := by
  intro d; induction d with
  | zero => intro _; simpa using CarriedBy.item (r 0)
  | succ d ih =>
    intro h; rw [sum_range_succ]
    refine .act _ (ih (by omega)) ?_
    simp only [map_sum, LinearMap.sum_apply]
    rw [sum_eq_single d]
    · rw [hr _ _ (by omega) h, if_pos (by omega)]
    · intro b hb hn; rw [mem_range] at hb; rw [hr _ _ (by omega) h, if_neg (by omega)]
    · intro hn; exact absurd (mem_range.2 (by omega)) hn
end Apart
#print axioms Apart.linked_is_near
#print axioms Apart.never
#print axioms Apart.limit_keeps_far
#print axioms Apart.carried_joins_too
