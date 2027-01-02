import Mathlib
/-! # Time can be copied, space can not. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 2, 2027. Ellis session, run 100.
B u v = 1: other, 0: silent. A cell of a record, beside what is kept and its time, has three open ways x, y, x + y, each two other (run 98). S: all that is sure. A group of others holds a way p if it has a q, silent to the cell, with p + q sure: then p and q agree. -/
open Finset
set_option linter.unusedSectionVars false
namespace Rest
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
theorem bit (z : ZMod 2) : z = 0 ∨ z = 1 := by revert z; decide
theorem twice (v : V) : v + v = 0 := by
  have h : (2 : ZMod 2) • v = 0 := by rw [show (2 : ZMod 2) = 0 from rfl, zero_smul]
  rwa [two_smul] at h
/-- **1. Who holds all three leaves nothing for others.** Some group holds x by a and y by b, so it holds the third way by a + b. Let r be anything silent to the cell and to what that group has of it. Then no way of the cell, a x + b y with a, b not both 0, agrees with r. So a third cell, or any group apart, holds nothing of this space: not even one way. -/
theorem nothing_for_others (sym : ∀ u v, B u v = B v u) (self : ∀ v, B v v = 0) (S : Submodule (ZMod 2) V) (iso : ∀ u ∈ S, ∀ v ∈ S, B u v = 0) (x y a b : V) (o : B x y = 1) (hx : x + a ∈ S) (hy : y + b ∈ S) (ax : B x a = 0) (ay : B y a = 0) (bx : B x b = 0) (by' : B y b = 0) (r : V) (rx : B r x = 0) (ry : B r y = 0) (ra : B r a = 0) (rb : B r b = 0) (α β : ZMod 2) (h : α • x + β • y + r ∈ S) : α = 0 ∧ β = 0 := by
  have h1 := iso _ h _ hx
  have h2 := iso _ h _ hy
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, self, sym y x, o, ax, ay, rx, ra] at h1
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, self, o, bx, by', ry, rb] at h2
  constructor
  · simpa using h2
  · simpa using h1
/-- **2. Space can not be copied.** Two groups apart, silent to each other, can not both hold x and y. -/
theorem space_can_not_be_copied (sym : ∀ u v, B u v = B v u) (self : ∀ v, B v v = 0) (S : Submodule (ZMod 2) V) (iso : ∀ u ∈ S, ∀ v ∈ S, B u v = 0) (x y a b a' : V) (o : B x y = 1) (hx : x + a ∈ S) (hy : y + b ∈ S) (hx' : x + a' ∈ S) (ax : B x a = 0) (ay : B y a = 0) (bx : B x b = 0) (by' : B y b = 0) (ax' : B a' x = 0) (ay' : B a' y = 0) (aa : B a' a = 0) (ab : B a' b = 0) : False := by
  have := (nothing_for_others B sym self S iso x y a b o hx hy ax ay bx by' a' ax' ay' aa ab 1 0 (by simpa using hx')).1
  exact one_ne_zero this
/-- **3. Time can be copied.** w is sure. Any number of others, t i, that are made and sure as well, all agree with it: each w + t i is sure. And none of them stands in the way of another. -/
theorem time_can_be_copied {ι : Type*} (S : Submodule (ZMod 2) V) (iso : ∀ u ∈ S, ∀ v ∈ S, B u v = 0) (w : V) (t : ι → V) (hw : w ∈ S) (ht : ∀ i, t i ∈ S) : (∀ i, w + t i ∈ S) ∧ ∀ i j, B (t i) (t j) = 0 := ⟨fun i => S.add_mem hw (ht i), fun i j => iso _ (ht i) _ (ht j)⟩
/-- **4. One way at a time.** A cell agrees by p with something in one place, q, and by p' with something in another, q', with the three places silent to each other. Then p and p' are silent, so they are one and the same way. So a cell that shares with two others shares one way with both. Then nothing sure speaks against calling it x everywhere. -/
theorem one_way_at_a_time (S : Submodule (ZMod 2) V) (iso : ∀ u ∈ S, ∀ v ∈ S, B u v = 0) (p p' q q' : V) (h : p + q ∈ S) (h' : p' + q' ∈ S) (f₁ : B p q' = 0) (f₂ : B q p' = 0) (f₃ : B q q' = 0) : B p p' = 0 := by
  have := iso _ h _ h'
  simpa [map_add, LinearMap.add_apply, f₁, f₂, f₃] using this
/-- **5. One single way can be shared by any number.** Cells i, each with a way x i, silent to each other. All the sums x i + x j are silent to each other, so all of them can be sure together. And each cell's other way y i is open then. -/
theorem one_way_for_any_number {ι : Type*} (x y : ι → V) (sil : ∀ i j, B (x i) (x j) = 0) (own : ∀ i, B (x i) (y i) = 1) (far : ∀ i j, i ≠ j → B (x j) (y i) = 0) : (∀ i j k l, B (x i + x j) (x k + x l) = 0) ∧ ∀ i j, i ≠ j → B (x i + x j) (y i) = 1 :=
  ⟨fun i j k l => by simp [map_add, LinearMap.add_apply, sil], fun i j n => by rw [map_add, LinearMap.add_apply, own, far i j n, add_zero]⟩
/-- what is silent to the cell: the rest of the world -/
def rest (x y : V) : Set V := {v | B v x = 0 ∧ B v y = 0}
/-- **6. The space of a cell is the rest of the world.** Let the world be settled: what is silent to all that is sure is sure. (So nothing is left that could be settled without loss.) Take a cell with ways x, y, x + y, none of them sure. Then for each way α x + β y there is something in the rest of the world that agrees with it. So the rest holds all three. Any world, of any size. -/
theorem the_rest_holds_it (sym : ∀ u v, B u v = B v u) (self : ∀ v, B v v = 0) (S : Submodule (ZMod 2) V) (settled : ∀ v, (∀ s ∈ S, B v s = 0) → v ∈ S) (x y : V) (o : B x y = 1) (nx : x ∉ S) (ny : y ∉ S) (nz : x + y ∉ S) (α β : ZMod 2) : ∃ q ∈ rest B x y, α • x + β • y + q ∈ S := by
  let φ : S →ₗ[ZMod 2] (ZMod 2 × ZMod 2) := ((B.flip x).comp S.subtype).prod ((B.flip y).comp S.subtype)
  have onto : LinearMap.range φ = ⊤ := by
    by_contra no
    obtain ⟨f, f0, hf⟩ := Submodule.exists_le_ker_of_lt_top _ (lt_top_iff_ne_top.2 no)
    have ev : ∀ g : ZMod 2 × ZMod 2, f g = g.1 * f (1, 0) + g.2 * f (0, 1) := fun g => by
      conv_lhs => rw [show g = g.1 • ((1 : ZMod 2), (0 : ZMod 2)) + g.2 • ((0 : ZMod 2), (1 : ZMod 2)) by ext <;> simp]
      rw [map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul]
    have z : ∀ s ∈ S, B s x * f (1, 0) + B s y * f (0, 1) = 0 := fun s hs => by
      have : f (φ ⟨s, hs⟩) = 0 := hf ⟨⟨s, hs⟩, rfl⟩
      rwa [ev] at this
    have inS : f (1, 0) • x + f (0, 1) • y ∈ S := settled _ fun s hs => by
      rw [map_add, map_smul, map_smul, LinearMap.add_apply, LinearMap.smul_apply, LinearMap.smul_apply, smul_eq_mul, smul_eq_mul, sym x s, sym y s]
      linear_combination z s hs
    rcases bit (f (1, 0)) with a | a <;> rcases bit (f (0, 1)) with b | b <;> rw [a, b] at inS
    · exact f0 (LinearMap.ext fun g => by rw [ev, a, b]; simp)
    · exact ny (by simpa using inS)
    · exact nx (by simpa using inS)
    · exact nz (by simpa using inS)
  obtain ⟨⟨s, hs⟩, h⟩ := LinearMap.range_eq_top.1 onto (β, α)
  have h1 : B s x = β := congrArg Prod.fst h
  have h2 : B s y = α := congrArg Prod.snd h
  have two : (2 : ZMod 2) = 0 := rfl
  refine ⟨s + (α • x + β • y), ⟨?_, ?_⟩, ?_⟩
  · simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, self, h1, sym y x, o]
    linear_combination β * two
  · simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, self, h2, o]
    linear_combination α * two
  · rwa [add_left_comm, twice, add_zero]
/-- **7. And it holds it truly, and once.** If q agrees with p and q' with p', both in the rest, then q and q' are other just when p and p' are. And two things in the rest that agree with the same way agree with each other. So the rest has a true picture of the cell's three ways, and only one. -/
theorem a_true_picture (S : Submodule (ZMod 2) V) (iso : ∀ u ∈ S, ∀ v ∈ S, B u v = 0) (p p' q q' : V) (h : p + q ∈ S) (h' : p' + q' ∈ S) (f₁ : B p q' = 0) (f₂ : B q p' = 0) : B q q' = B p p' ∧ (p = p' → q + q' ∈ S) := by
  constructor
  · have := iso _ h _ h'
    simp only [map_add, LinearMap.add_apply, f₁, f₂, add_zero, zero_add] at this
    rcases bit (B p p') with a | a <;> rcases bit (B q q') with b | b <;> rw [a, b] at this ⊢ <;> simp at this
  · rintro rfl
    have := S.add_mem h h'
    rwa [show p + q + (p + q') = (p + p) + (q + q') by abel, twice, zero_add] at this
end Rest
#print axioms Rest.nothing_for_others
#print axioms Rest.space_can_not_be_copied
#print axioms Rest.time_can_be_copied
#print axioms Rest.one_way_at_a_time
#print axioms Rest.one_way_for_any_number
#print axioms Rest.the_rest_holds_it
#print axioms Rest.a_true_picture
