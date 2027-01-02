/-
Audit12.lean -- the auditor's checks on Remember.lean. Lean 4.15.0 core only. No `sorry`. Any size unless said.
-/
import Remember
namespace Audit12
open Remember
variable {V : Type} [Inhabited V] [DecidableEq V] {add : V → V → V} {B : V → V → Bool} {first : List V}

/-! ## A. `Allowed` lists are exactly the reorderings of real runs -/
/-- a real run: each act is on a pair of items already there, and is not a repeat -/
inductive Runs (add : V → V → V) (B : V → V → Bool) (first : List V) : List (Item × Item) → Prop where
  | nil : Runs add B first []
  | act {l : List (Item × Item)} {p : Item × Item} : Runs add B first l → p ∈ pairs add B first l → p ∉ l → Runs add B first (l ++ [p])

theorem mem_world {l : List (Item × Item)} {x : Item} : x ∈ world first l ↔ (∃ i, i < first.length ∧ x = .start i) ∨ (∃ p, p ∈ l ∧ x = .made p.1 p.2) := by
  unfold world starts; rw [List.mem_append]
  constructor
  · rintro (h | h)
    · obtain ⟨i, hi, e⟩ := List.mem_map.mp h; exact .inl ⟨i, List.mem_range.mp hi, e.symm⟩
    · obtain ⟨p, hp, e⟩ := List.mem_map.mp h; exact .inr ⟨p, hp, e.symm⟩
  · rintro (⟨i, hi, e⟩ | ⟨p, hp, e⟩)
    · exact .inl (List.mem_map.mpr ⟨i, List.mem_range.mpr hi, e.symm⟩)
    · exact .inr (List.mem_map.mpr ⟨p, hp, e.symm⟩)
theorem mem_pairs {l : List (Item × Item)} {p : Item × Item} : p ∈ pairs add B first l ↔ p.1 ∈ world first l ∧ p.2 ∈ world first l ∧ B (mean add first p.1) (mean add first p.2) = true := by
  unfold pairs; constructor
  · intro h
    obtain ⟨u, hu, h2⟩ := List.mem_flatMap.mp h
    obtain ⟨v, hv, e⟩ := List.mem_map.mp h2
    have hv := List.mem_filter.mp hv
    rw [← e]; exact ⟨hu, hv.1, hv.2⟩
  · rintro ⟨h1, h2, h3⟩
    exact List.mem_flatMap.mpr ⟨p.1, h1, List.mem_map.mpr ⟨p.2, List.mem_filter.mpr ⟨h2, h3⟩, rfl⟩⟩
theorem world_mono {l m : List (Item × Item)} (h : ∀ p, p ∈ l → p ∈ m) {x : Item} (hx : x ∈ world first l) : x ∈ world first m := by
  rcases mem_world.mp hx with a | ⟨p, hp, e⟩
  · exact mem_world.mpr (.inl a)
  · exact mem_world.mpr (.inr ⟨p, h p hp, e⟩)
theorem pairs_mono {l m : List (Item × Item)} (h : ∀ p, p ∈ l → p ∈ m) {p : Item × Item} (hp : p ∈ pairs add B first l) : p ∈ pairs add B first m := by
  have k := mem_pairs.mp hp
  exact mem_pairs.mpr ⟨world_mono h k.1, world_mono h k.2.1, k.2.2⟩
/-- every real run satisfies the hypotheses of `balance` -/
theorem run_allowed {l : List (Item × Item)} (h : Runs add B first l) : l.Nodup ∧ Allowed add B first l := by
  induction h with
  | nil => exact ⟨List.nodup_nil, fun p h => by cases h⟩
  | @act l p r hp np ih =>
    refine ⟨?_, ?_⟩
    · unfold List.Nodup; rw [List.pairwise_append]
      refine ⟨ih.1, List.pairwise_singleton _ _, fun a ha b hb e => np ?_⟩
      rw [List.mem_singleton] at hb; rw [← hb, ← e]; exact ha
    · intro q hq
      have mono : ∀ r, r ∈ l → r ∈ l ++ [p] := fun r h => List.mem_append.mpr (.inl h)
      rcases List.mem_append.mp hq with h | h
      · exact pairs_mono mono (ih.2 q h)
      · rw [List.mem_singleton] at h; rw [h]; exact pairs_mono mono hp

def sz (p : Item × Item) : Nat := size p.1 + size p.2
theorem exists_max : ∀ l : List (Item × Item), l ≠ [] → ∃ p, p ∈ l ∧ ∀ q, q ∈ l → sz q ≤ sz p
  | [], h => absurd rfl h
  | [p], _ => ⟨p, List.mem_singleton.mpr rfl, fun q h => by rw [List.mem_singleton.mp h]; exact Nat.le_refl _⟩
  | p :: q :: l, _ => by
    obtain ⟨m, hm, h⟩ := exists_max (q :: l) (by intro e; cases e)
    by_cases k : sz m ≤ sz p
    · refine ⟨p, List.mem_cons_self _ _, fun r hr => ?_⟩
      rcases List.mem_cons.mp hr with e | e
      · rw [e]; exact Nat.le_refl _
      · exact Nat.le_trans (h r e) k
    · refine ⟨m, List.mem_cons_of_mem _ hm, fun r hr => ?_⟩
      rcases List.mem_cons.mp hr with e | e
      · rw [e]; omega
      · exact h r e
theorem take_out {α : Type} [DecidableEq α] (l : List α) (nd : l.Nodup) (p : α) (hp : p ∈ l) : ∃ m : List α, l.Perm (p :: m) ∧ m.Nodup ∧ p ∉ m := by
  have pm := List.perm_cons_erase hp
  have k := List.nodup_cons.mp (pm.nodup nd)
  exact ⟨_, pm, k.2, k.1⟩
/-- **Every list that `balance` accepts is a reordering of a real run.** So `Allowed` lets in no impossible set of acts. -/
theorem allowed_is_a_run : ∀ (n : Nat) (l : List (Item × Item)), l.length = n → l.Nodup → Allowed add B first l → ∃ r, Runs add B first r ∧ r.Perm l
  | 0, l, e, _, _ => ⟨[], .nil, by rw [List.length_eq_zero.mp e]⟩
  | n+1, l, e, nd, ok => by
    obtain ⟨p, hp, mx⟩ := exists_max l (by intro k; rw [k] at e; cases e)
    obtain ⟨m, pm, nd', np⟩ := take_out l nd p hp
    have sub : ∀ q, q ∈ m → q ∈ l := fun q h => pm.symm.subset (List.mem_cons_of_mem _ h)
    have keep : ∀ x, x ∈ world first l → x ≠ .made p.1 p.2 → x ∈ world first m := by
      intro x hx ne
      rcases mem_world.mp hx with a | ⟨q, hq, eq⟩
      · exact mem_world.mpr (.inl a)
      · refine mem_world.mpr (.inr ⟨q, ?_, eq⟩)
        rcases List.mem_cons.mp (pm.subset hq) with k | k
        · exact absurd (by rw [eq, k]) ne
        · exact k
    have back : ∀ q, q ∈ l → q ∈ pairs add B first m := by
      intro q hq
      have le := mx q hq
      have k := mem_pairs.mp (ok q hq)
      have s1 := size_pos q.1; have s2 := size_pos q.2
      have ne : ∀ x : Item, size x < sz p → x ≠ .made p.1 p.2 := fun x h e => by rw [e] at h; simp only [size, sz] at h; omega
      unfold sz at le
      exact mem_pairs.mpr ⟨keep _ k.1 (ne _ (by unfold sz; omega)), keep _ k.2.1 (ne _ (by unfold sz; omega)), k.2.2⟩
    have len : m.length = n := by have := pm.length_eq; rw [e, List.length_cons] at this; omega
    obtain ⟨r, hr, rp⟩ := allowed_is_a_run n m len nd' (fun q hq => back q (sub q hq))
    refine ⟨r ++ [p], .act hr (pairs_mono (fun q h => rp.symm.subset h) (back p hp)) (fun h => np (rp.subset h)), ?_⟩
    exact (List.perm_append_singleton p r).trans ((List.Perm.cons p rp).trans pm.symm)

#print axioms run_allowed
#print axioms allowed_is_a_run
end Audit12
