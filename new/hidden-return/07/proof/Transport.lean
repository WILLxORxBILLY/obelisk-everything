import Std
namespace Transport

-- A collision would preserve surjectivity even after discarding one source.
theorem no_collision {α : Type} (u : List α) (hu : u.Nodup)
    (T : α → α) (cover : ∀ z ∈ u, ∃ x ∈ u, T x = z)
    {x y} (hx : x ∈ u) (hy : y ∈ u) (he : T x = T y) : x = y := by
  classical
  apply Classical.byContradiction
  intro ne
  have sub : u ⊆ (u.erase x).map T := by
    intro z hz
    obtain ⟨v,hv,eq⟩ := cover z hz
    apply List.mem_map.mpr
    by_cases e : v = x
    · exact ⟨y,(List.mem_erase_of_ne (Ne.symm ne)).mpr hy,he.symm.trans (e ▸ eq)⟩
    · exact ⟨v,(List.mem_erase_of_ne e).mpr hv,eq⟩
  have le := hu.length_le_of_subset sub
  rw [List.length_map, List.length_erase_of_mem hx] at le
  have pos := List.length_pos_of_mem hx
  omega

def incoming {α : Type} [DecidableEq α] (T : α → α) (p : α → Rat) (z : α) :
    List α → Rat
| [] => 0
| x::u => (if T x = z then p x else 0) + incoming T p z u

theorem covered {α : Type} [DecidableEq α] (T : α → α) (p : α → Rat)
    (z : α) (u : List α) (h : incoming T p z u ≠ 0) :
    ∃ x ∈ u, T x = z := by
  induction u with
  | nil => exact False.elim (h rfl)
  | cons a u ih =>
    by_cases e : T a = z
    · exact ⟨a,by simp,e⟩
    · simp [incoming,e,Rat.zero_add] at h
      obtain ⟨v,hv,hz⟩ := ih h
      exact ⟨v,List.mem_cons_of_mem a hv,hz⟩

-- T is the successor on supported prefixes after the last answers are forced.
theorem balanced {α : Type} [DecidableEq α] (T : α → α) (p : α → Rat)
    (u : List α) (hu : u.Nodup) (pos : ∀ z ∈ u, 0 < p z)
    (law : ∀ z ∈ u, incoming T p z u = p z) :
    ∀ z ∈ u, ∃ x, x ∈ u ∧ T x = z ∧ ∀ y ∈ u, T y = z → y = x := by
  have all : ∀ z ∈ u, ∃ x ∈ u, T x = z := by
    intro z hz
    apply covered T p z
    rw [law z hz]
    have := pos z hz; grind
  intro z hz
  obtain ⟨x,hx,e⟩ := all z hz
  exact ⟨x,hx,e,fun y hy a => no_collision u hu T all hy hx (a.trans e.symm)⟩

#print axioms no_collision
#print axioms covered
#print axioms balanced
end Transport
