import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Finset.Lattice
import Mathlib.Tactic
namespace Counts
/-- A thread, its things numbered as they come. Act n joins thing n, the last there is, with an older one, e n. `Joined e a b`: one act has joined a and b, in either order. -/
def Joined (e : ℕ → ℕ) (a b : ℕ) : Prop := (b = e a ∧ b < a) ∨ (a = e b ∧ a < b)
/-- **Never both twins.** Two acts of a thread with the same two makers are one act. -/
theorem no_twins (e : ℕ → ℕ) (old : ∀ n, e n < n ∨ n = 0) (n m : ℕ) (hn : 0 < n) (hm : 0 < m) (same : (n = m ∧ e n = e m) ∨ (n = e m ∧ e n = m)) : n = m := by
  rcases same with ⟨h, _⟩ | ⟨h, h'⟩
  · exact h
  · have a := (old n).resolve_right hn.ne'; have b := (old m).resolve_right hm.ne'; omega
/-- **Never a ring.** No three or more things of a thread are joined round in a ring. -/
theorem no_ring (e : ℕ → ℕ) (k : ℕ) (p : ZMod (k + 3) → ℕ) (inj : Function.Injective p) (ring : ∀ i, Joined e (p i) (p (i + 1))) : False := by
  obtain ⟨i, -, top⟩ := Finset.exists_max_image (Finset.univ : Finset (ZMod (k + 3))) p ⟨0, Finset.mem_univ 0⟩
  have up : p (i + 1) = e (p i) := by
    rcases ring i with ⟨h, _⟩ | ⟨_, h⟩
    · exact h
    · exact absurd (top (i + 1) (Finset.mem_univ _)) (not_le.2 h)
  have down : p (i - 1) = e (p i) := by
    have r := ring (i - 1); rw [sub_add_cancel] at r
    rcases r with ⟨_, h⟩ | ⟨h, _⟩
    · exact absurd (top (i - 1) (Finset.mem_univ _)) (not_le.2 h)
    · exact h
  have q : i + 1 = i - 1 := inj (up.trans down.symm)
  have two : ((2 : ℕ) : ZMod (k + 3)) = 0 := by
    have : (1 : ZMod (k + 3)) + 1 = 0 := by linear_combination q
    push_cast; rw [← this]; norm_num
  have d := (ZMod.natCast_zmod_eq_zero_iff_dvd 2 (k + 3)).1 two
  have := Nat.le_of_dvd (by norm_num) d; omega
end Counts
#print axioms Counts.no_twins
#print axioms Counts.no_ring
