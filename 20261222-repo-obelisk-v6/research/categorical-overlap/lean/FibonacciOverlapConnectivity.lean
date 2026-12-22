import Mathlib.Data.Finset.Card

/-!
# Fibonacci overlap connectivity

The type α indexes active columns only. A finset records which of these columns
carry τ. The other r columns carry τ automatically. A vertex is admissible iff
the number of τ charges is different from one. The edges below describe only
the nonzero blocks forced by the residue argument. Additional complex blocks
can join the two parity classes when r = 0.

The proofs concern this graph. The passage from categorical projectors to the
three edge types is a separate mathematical input.
-/

namespace FibonacciOverlapConnectivity

open Finset

variable {α : Type*} [DecidableEq α]

/-- A vacuum fusion space exists for the specified column charges. -/
def Valid (r : ℕ) (S : Finset α) : Prop := r + S.card ≠ 1

/-- Paths in the undirected graph of certified transitions.
For a pair creation the spectators must fuse to vacuum, for a swap to τ.
The one-column change uses exactly one other active τ and at least one
inactive column. -/
inductive Reach (r : ℕ) : Finset α → Finset α → Prop
  | stay {S} (valid : Valid r S) : Reach r S S
  | pair {S i j} (hi : i ∉ S) (hj : j ∉ S) (hne : i ≠ j)
      (vacuum : Valid r S) : Reach r S (insert i (insert j S))
  | swap {S i j} (hi : i ∉ S) (hj : j ∉ S) (hne : i ≠ j)
      (tau : 0 < r + S.card) : Reach r (insert i S) (insert j S)
  | single {i j} (inactive : 0 < r) (hne : i ≠ j) : Reach r {i} {i, j}
  | symm {S T} (path : Reach r S T) : Reach r T S
  | trans {S T U} (first : Reach r S T) (second : Reach r T U) : Reach r S U

variable {r : ℕ} {S T : Finset α}

/-- No certified move changes parity when every upper position is active. -/
theorem Reach.invariants (h : Reach r S T) :
    Valid r S ∧ Valid r T ∧ (0 < r ∨ S.card % 2 = T.card % 2) := by
  induction h with
  | stay h => exact ⟨h, h, Or.inr rfl⟩
  | @pair S i j hi hj hne hv =>
    have h : i ∉ insert j S := by simp [hne, hi]
    unfold Valid at *
    rw [card_insert_of_notMem h, card_insert_of_notMem hj]
    omega
  | swap hi hj _ h =>
    unfold Valid
    rw [card_insert_of_notMem hi, card_insert_of_notMem hj]
    omega
  | single hr hne =>
    unfold Valid
    rw [card_singleton, card_pair hne]
    omega
  | symm _ ih => exact ⟨ih.2.1, ih.1, ih.2.2.imp_right Eq.symm⟩
  | trans _ _ ih₁ ih₂ =>
    refine ⟨ih₁.1, ih₂.2.1, ?_⟩
    rcases ih₁.2.2 with h | h
    · exact Or.inl h
    · exact ih₂.2.2.imp_right h.trans

/-- Swap a misplaced τ with a missing one, decreasing the set difference. -/
theorem reach_same_card {S : Finset α} (hs : Valid r S) (hc : S.card = T.card) : Reach r S T := by
  by_cases sub : S ⊆ T
  · rw [← eq_of_subset_of_card_le sub hc.ge]
    exact .stay hs
  obtain ⟨i, hi⟩ := sdiff_nonempty.mpr sub
  have hrev : ¬ T ⊆ S := fun h => sub (eq_of_subset_of_card_le h hc.le).ge
  obtain ⟨j, hj⟩ := sdiff_nonempty.mpr hrev
  have ⟨his, hit⟩ := mem_sdiff.mp hi
  have ⟨hjt, hjs⟩ := mem_sdiff.mp hj
  have hj' : j ∉ S.erase i := fun h => hjs (mem_erase.mp h).2
  have hij : i ≠ j := fun h => hit (h ▸ hjt)
  have he := card_erase_of_mem his
  have hp := card_pos.mpr ⟨i, his⟩
  have edge : Reach r S (insert j (S.erase i)) := by
    have tau : 0 < r + (S.erase i).card := by unfold Valid at hs; omega
    have e := Reach.swap (notMem_erase i S) hj' hij tau
    rwa [insert_erase his] at e
  apply edge.trans
  have hc' : (insert j (S.erase i)).card = T.card := by
    rw [card_insert_of_notMem hj']
    omega
  refine reach_same_card ?_ hc'
  unfold Valid at *
  rwa [hc', ← hc]
termination_by (S \ T).card
decreasing_by
  rw [insert_sdiff_of_mem _ hjt, erase_sdiff_comm, card_erase_of_mem hi]
  have hp' := card_pos.mpr ⟨i, hi⟩
  omega

/-- Grow the smaller set by two positions from the larger set until the
two levels agree. This also works for r = 0 and r = 1 where one level is absent. -/
theorem reach_le {S : Finset α} (hs : Valid r S) (hle : S.card ≤ T.card)
    (hp : S.card % 2 = T.card % 2) : Reach r S T := by
  by_cases he : S.card = T.card
  · exact reach_same_card hs he
  have diff : 1 < (T \ S).card := by
    have := card_sdiff_add_card_inter T S
    have := card_le_card (inter_subset_right (s₁ := T) (s₂ := S))
    omega
  obtain ⟨i, hi, j, hj, hij⟩ := one_lt_card.mp diff
  have his := (mem_sdiff.mp hi).2
  have hjs := (mem_sdiff.mp hj).2
  have h' : i ∉ insert j S := by simp [hij, his]
  have hc : (insert i (insert j S)).card = S.card + 2 := by
    rw [card_insert_of_notMem h', card_insert_of_notMem hjs]
  exact (Reach.pair his hjs hij hs).trans (reach_le (by unfold Valid; omega)
    (by omega) (by omega))
termination_by T.card - S.card
decreasing_by omega

theorem reach_same_parity (hs : Valid r S) (ht : Valid r T)
    (hp : S.card % 2 = T.card % 2) : Reach r S T := by
  rcases le_total S.card T.card with h | h
  · exact reach_le hs h hp
  · exact (reach_le ht h hp.symm).symm

/-- In a partially active sector with at least two active columns the single
edge from a singleton to a doubleton connects the two parity classes. -/
theorem partial_connected [Nontrivial α] (hr : 0 < r)
    (hs : Valid r S) (ht : Valid r T) : Reach r S T := by
  obtain ⟨i, j, hij⟩ := exists_pair_ne α
  have h₁ : Valid r {i} := by unfold Valid; rw [card_singleton]; omega
  have h₂ : Valid r {i, j} := by unfold Valid; rw [card_pair hij]; omega
  have connect (U : Finset α) (hu : Valid r U) : Reach r U {i, j} := by
    by_cases even : U.card % 2 = 0
    · exact reach_same_parity hu h₂ (by rw [card_pair hij]; omega)
    · exact (reach_same_parity hu h₁ (by rw [card_singleton]; omega)).trans
        (.single hr hij)
  exact (connect S hs).trans (connect T ht).symm

/-- In a fully active sector the guaranteed moves give precisely the nonempty
parity classes. This is a statement about the certified subgraph only. -/
theorem fully_active_iff : Reach 0 S T ↔
    Valid 0 S ∧ Valid 0 T ∧ S.card % 2 = T.card % 2 := by
  constructor
  · intro h
    simpa using h.invariants
  · rintro ⟨hs, ht, hp⟩
    exact reach_same_parity hs ht hp

/-! To compare different active sets, put them inside one ambient column type.
The active columns carrying τ have type `Finset ↥A`. Every other active column
carries vacuum. Inactive columns can never carry vacuum. -/

variable {A B : Finset α}

/-- The union of the vacuum positions over the certified component of X. -/
def VacuumAt (r : ℕ) (A : Finset α) (X : Finset ↥A) (i : α) : Prop :=
  ∃ hi : i ∈ A, ∃ Y : Finset ↥A, Reach r X Y ∧ (⟨i, hi⟩ : ↥A) ∉ Y

/-- An active column can be left in vacuum by choosing a different active τ
in the partial sector. In the fully active sector choose the empty set for even
parity, or three other columns for odd parity. -/
theorem vacuumAt_iff {X : Finset ↥A} {i : α} (hv : Valid r X)
    (hw : 2 ≤ A.card) (ho : r = 0 → X.card % 2 = 1 → 4 ≤ A.card) :
    VacuumAt r A X i ↔ i ∈ A := by
  refine ⟨fun h => h.choose, fun hi => ?_⟩
  let j : ↥A := ⟨i, hi⟩
  have hsize : (A.attach.erase j).card = A.card - 1 := by
    rw [card_erase_of_mem (mem_attach A j), card_attach]
  refine ⟨hi, ?_⟩
  by_cases hr : 0 < r
  · obtain ⟨u, hu, v, hv', huv⟩ := one_lt_card.mp hw
    let _ : Nontrivial ↥A := ⟨⟨⟨u, hu⟩, ⟨v, hv'⟩, fun e => huv (congrArg Subtype.val e)⟩⟩
    obtain ⟨Y, hY, hc⟩ := exists_subset_card_eq
      (show 1 ≤ (A.attach.erase j).card by omega)
    exact ⟨Y, partial_connected hr hv (by unfold Valid; omega),
      fun h => notMem_erase j A.attach (hY h)⟩
  by_cases he : X.card % 2 = 0
  · exact ⟨∅, reach_same_parity hv (by unfold Valid; rw [card_empty]; omega)
        (by rw [card_empty]; exact he), notMem_empty j⟩
  · have hfour := ho (by omega) (by omega)
    obtain ⟨Y, hY, hc⟩ := exists_subset_card_eq
      (show 3 ≤ (A.attach.erase j).card by omega)
    exact ⟨Y, reach_same_parity hv (by unfold Valid; omega) (by omega),
      fun h => notMem_erase j A.attach (hY h)⟩

/-- In these regimes the vacuum positions distinguish the active set from
every other such set, even when the full sector has two components. -/
theorem support_separates {s : ℕ} {X : Finset ↥A} {Y : Finset ↥B}
    (hx : Valid r X) (hy : Valid s Y) (ha : 2 ≤ A.card) (hb : 2 ≤ B.card)
    (ha' : r = 0 → X.card % 2 = 1 → 4 ≤ A.card)
    (hb' : s = 0 → Y.card % 2 = 1 → 4 ≤ B.card)
    (same : ∀ i, VacuumAt r A X i ↔ VacuumAt s B Y i) : A = B := by
  ext i
  exact (vacuumAt_iff hx ha ha').symm.trans ((same i).trans (vacuumAt_iff hy hb hb'))

/-- The three-column odd class is exceptional. It has no vacuum position. -/
theorem three_odd {X : Finset ↥A} (h : A.card = 3)
    (ho : X.card % 2 = 1) (i : α) : ¬ VacuumAt 0 A X i := by
  rintro ⟨hi, Y, path, hmiss⟩
  have ⟨_, hy, hp⟩ := fully_active_iff.mp path
  have hsub : Y ⊆ A.attach.erase ⟨i, hi⟩ := by
    intro j hj
    exact mem_erase.mpr ⟨fun e => hmiss (e ▸ hj), mem_attach A j⟩
  have hc := card_le_card hsub
  rw [card_erase_of_mem (mem_attach A _), card_attach] at hc
  unfold Valid at hy
  omega

end FibonacciOverlapConnectivity
