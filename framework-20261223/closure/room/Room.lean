import Mathlib
/-! # Where the new room comes from. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 2, 2027. Ellis session, run 104.
B u v = 1: other, 0: silent. If u and v are other, acts make u + v, twice: [u, v] and [v, u], twins. A cell holds one fact. To forget nothing each new fact needs a new cell (run 103). -/
open Finset
set_option linter.unusedSectionVars false
namespace Room
section core
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
/-- what acts make from the start things m -/
inductive Made {S : Type*} (m : S → V) : V → Prop
  | start (s : S) : Made m (m s)
  | act {u v : V} : Made m u → Made m v → B u v = 1 → Made m (u + v)
/-- **1. Acts make no room.** All that is ever made is a sum of start things. So with n start things there are never more than n independent ways, however long the acts go on. -/
theorem acts_make_no_room {S : Type*} [Fintype S] (m : S → V) : (∀ v, Made B m v → v ∈ Submodule.span (ZMod 2) (Set.range m)) ∧ Module.finrank (ZMod 2) (Submodule.span (ZMod 2) (Set.range m)) ≤ Fintype.card S := by
  refine ⟨fun v h => ?_, finrank_range_le_card m⟩
  induction h with
  | start s => exact Submodule.subset_span ⟨s, rfl⟩
  | act _ _ _ a b => exact Submodule.add_mem _ a b
/-- **2. Who tells twins apart must be new.** d: the difference of two twins. They mean the same, so d is silent to all that is old. Then nothing old tells them apart. Who does, W, is no sum of old things. -/
theorem who_tells_twins_apart_is_new (Old : Submodule (ZMod 2) V) (d W : V) (same : ∀ v ∈ Old, B v d = 0) (reads : B W d = 1) : W ∉ Old := fun h => by
  rw [same W h] at reads; exact zero_ne_one reads
/-- **3. The twins and their reader are a new cell.** If nothing old but nothing is silent to all that is old, then d and W are both new: no sum of them, but the empty one, is old. And they are other to each other. So there is one more cell, and the acts have brought half of it. -/
theorem twins_and_a_reader_are_a_cell (self : ∀ v, B v v = 0) (Old : Submodule (ZMod 2) V) (full : ∀ v ∈ Old, (∀ u ∈ Old, B u v = 0) → v = 0) (d W : V) (same : ∀ v ∈ Old, B v d = 0) (reads : B W d = 1) (α β : ZMod 2) (h : α • d + β • W ∈ Old) : α = 0 ∧ β = 0 := by
  have b0 : β = 0 := by
    have := same _ h
    simpa [map_add, LinearMap.add_apply, self, reads] using this
  subst b0
  refine ⟨?_, rfl⟩
  rw [zero_smul, add_zero] at h
  have z : α • d = 0 := full _ h fun u hu => by rw [map_smul, same u hu, smul_zero]
  have := congrArg (B W) z
  simpa [reads] using this
/-- **4. One reader, one cell.** However many twins there are, with differences d i: if one and the same W reads them all, then d i + d j is silent to all that is old and to W. So nothing tells d i from d j, and there is one new cell and no more. Each further cell needs a further reader. -/
theorem one_reader_one_cell {ι : Type*} (Old : Submodule (ZMod 2) V) (d : ι → V) (W : V) (same : ∀ i, ∀ v ∈ Old, B v (d i) = 0) (reads : ∀ i, B W (d i) = 1) (i j : ι) : (∀ v ∈ Old, B v (d i + d j) = 0) ∧ B W (d i + d j) = 0 :=
  ⟨fun v h => by rw [map_add, same i v h, same j v h, add_zero], by rw [map_add, reads, reads]; rfl⟩
end core
section count
/-- **5. What a body can keep.** V: its cells. A: the cells of its surface. In each round w facts are written for each cell, and facts can leave by at most s cells of depth. If it never loses one, then in each round it writes no more than can leave by its surface. -/
theorem what_a_body_can_keep (w s V A : ℝ) (keeps : ∀ T : ℝ, 0 ≤ T → w * V * T ≤ V + s * A * T) : w * V ≤ s * A := by
  by_contra h
  push_neg at h
  have d : 0 < w * V - s * A := by linarith
  have V0 : 0 ≤ V := by simpa using keeps 0 le_rfl
  have k := keeps ((V + 1) / (w * V - s * A)) (by positivity)
  have e : (w * V - s * A) * ((V + 1) / (w * V - s * A)) = V + 1 := by field_simp
  nlinarith
/-- **6. So there is a largest size.** A ball of radius R in D directions has a surface of D / R for each cell of its inside. So it can keep its past only up to R = D s / w. -/
theorem the_largest_size (w s D V R : ℝ) (hw : 0 < w) (hV : 0 < V) (hR : 0 < R) (keeps : ∀ T : ℝ, 0 ≤ T → w * V * T ≤ V + s * (D * V / R) * T) : R ≤ D * s / w := by
  have k := what_a_body_can_keep w s V (D * V / R) keeps
  rw [le_div_iff₀ hw]
  have e : s * (D * V / R) = D * s * V / R := by ring
  rw [e, le_div_iff₀ hR] at k
  nlinarith [mul_pos hV hR]
/-- **7. In a world that is filled everywhere the room must come in everywhere.** g: new cells in each round for each cell. Take balls of every size R. What is written in them must find room in them, or leave by the surface. Then g is at least w: one new cell for each fact, at every place. An edge, however far, or a world without end, is of no help. -/
theorem room_must_come_in_everywhere (w g D s : ℝ) (keeps : ∀ R : ℝ, 0 < R → w ≤ g + D * s / R) : w ≤ g := by
  by_contra h
  push_neg at h
  have d : 0 < w - g := by linarith
  have k := keeps ((|D * s| + 1) / (w - g)) (by positivity)
  have e : D * s / ((|D * s| + 1) / (w - g)) = D * s / (|D * s| + 1) * (w - g) := by field_simp
  have l : D * s / (|D * s| + 1) < 1 := by rw [div_lt_one (by positivity)]; linarith [le_abs_self (D * s)]
  rw [e] at k; nlinarith
/-- **8. Nobody catches up.** A fact leaves at the top speed s at time 0. Whoever starts after it from the same place, at a time t₀ > 0, and goes no faster, is always behind it. So what leaves at top speed can not be overwritten from where it came. It is left alone, if nobody is ahead of it. -/
theorem nobody_catches_up (s t₀ t v : ℝ) (hs : 0 < s) (h0 : 0 < t₀) (ht : t₀ ≤ t) (hv : v ≤ s) : v * (t - t₀) < s * t := by nlinarith
end count
end Room
#print axioms Room.acts_make_no_room
#print axioms Room.who_tells_twins_apart_is_new
#print axioms Room.twins_and_a_reader_are_a_cell
#print axioms Room.one_reader_one_cell
#print axioms Room.what_a_body_can_keep
#print axioms Room.the_largest_size
#print axioms Room.room_must_come_in_everywhere
#print axioms Room.nobody_catches_up
