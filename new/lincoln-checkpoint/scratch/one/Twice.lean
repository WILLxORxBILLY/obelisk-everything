import One
namespace One
open Finite (Item Allowed)
/-! ## 11. Two marks make nothing twice -/
def pl (b i : Nat) : Item := (Past.kept b).getD i Finite.X
theorem origin : ∀ b u v, .made u v ∈ Past.kept b → ∃ i j, i < b ∧ j < b ∧ pl b i = u ∧ pl b j = v := by
  intro b; induction b with
  | zero => intro u v h; simp [Past.kept, Finite.X, Finite.Y] at h
  | succ b ih =>
    intro u v h
    have up : ∀ i, i ≤ b → pl (b+1) i = pl b i := fun i hi => Past.place_kept (Nat.le_succ b) (Nat.lt_of_le_of_lt hi (Past.long b))
    rcases List.mem_append.mp h with h | h
    · obtain ⟨i, j, hi, hj, e1, e2⟩ := ih u v h; exact ⟨i, j, by omega, by omega, by rw [up i (by omega), e1], by rw [up j (by omega), e2]⟩
    · obtain ⟨a, ha, h⟩ := List.mem_flatMap.mp h; have ha := List.mem_range.mp ha
      obtain ⟨_, e | e⟩ := Past.mem_pairs h <;> injection e with e1 e2
      · exact ⟨a, b, by omega, by omega, by rw [up a (by omega), e1]; rfl, by rw [up b (Nat.le_refl b), e2]; rfl⟩
      · exact ⟨b, a, by omega, by omega, by rw [up b (Nat.le_refl b), e1]; rfl, by rw [up a (by omega), e2]; rfl⟩
theorem pl_inj {b i j : Nat} (nd : (Past.kept b).Nodup) (hi : i < (Past.kept b).length) (hj : j < (Past.kept b).length) (e : pl b i = pl b j) : i = j := by
  unfold pl at e; rw [Past.getD_get _ _ hi, Past.getD_get _ _ hj] at e
  have p := List.pairwise_iff_getElem.mp nd
  rcases Nat.lt_trichotomy i j with l | l | l
  · exact absurd e (p i j hi hj l)
  · exact l
  · exact absurd e.symm (p j i hj hi l)
/-- **In the run of the two marks nothing is made twice.** -/
theorem kept_once : ∀ b, (Past.kept b).Nodup := by
  intro b; induction b with
  | zero => decide
  | succ b nd =>
    have lb := Past.long b
    have inj : ∀ i j, i ≤ b → j ≤ b → pl b i = pl b j → i = j := fun i j hi hj e => pl_inj nd (by omega) (by omega) e
    refine List.pairwise_append.mpr ⟨nd, ?_, fun x hx y hy e => ?_⟩
    · have go : ∀ n, n ≤ b → ((List.range n).flatMap (fun a => Past.pairs (Past.kept b) a b)).Nodup := by
        intro n; induction n with
        | zero => intro _; exact List.nodup_nil
        | succ n ih =>
          intro hn; rw [List.range_succ, List.flatMap_append]
          refine List.pairwise_append.mpr ⟨ih (by omega), ?_, fun x hx y hy e => ?_⟩
          · simp only [List.flatMap_cons, List.flatMap_nil, List.append_nil]; unfold Past.pairs; split
            · refine List.nodup_cons.mpr ⟨fun h => ?_, List.nodup_cons.mpr ⟨List.not_mem_nil _, List.nodup_nil⟩⟩
              have h := List.mem_singleton.mp h; injection h with h1 _
              have := inj n b (by omega) (Nat.le_refl b) h1; omega
            · exact List.nodup_nil
          · subst e
            simp only [List.flatMap_cons, List.flatMap_nil, List.append_nil] at hy
            obtain ⟨a, ha, hx⟩ := List.mem_flatMap.mp hx; have ha := List.mem_range.mp ha
            obtain ⟨_, e | e⟩ := Past.mem_pairs hx <;> obtain ⟨_, e' | e'⟩ := Past.mem_pairs hy <;> rw [e] at e' <;> injection e' with h1 h2
            · have := inj a n (by omega) (by omega) h1; omega
            · have := inj a b (by omega) (by omega) h1; omega
            · have := inj a b (by omega) (by omega) h2; omega
            · have := inj a n (by omega) (by omega) h2; omega
      exact go b (Nat.le_refl b)
    · subst e
      obtain ⟨a, ha, hy⟩ := List.mem_flatMap.mp hy; have ha := List.mem_range.mp ha
      obtain ⟨_, e | e⟩ := Past.mem_pairs hy <;> subst e <;> obtain ⟨i, j, hi, hj, h1, h2⟩ := origin b _ _ hx
      · have := inj j b (by omega) (Nat.le_refl b) h2; omega
      · have := inj i b (by omega) (Nat.le_refl b) h1; omega
#print axioms kept_once
end One
