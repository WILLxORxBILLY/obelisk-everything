import NeverStops

/- A separate check by this session. The hypotheses of step 93 allow a path
   on which one enabled comparison is never chosen. The Nat index counts
   prefixes in a mathematical witness. It supplies no execution law. -/
namespace NeverStops
namespace PathExample
open Item
def anyPair : ℕ → ℕ → ℕ → Prop := fun _ _ _ => True
def u : ℕ → Item
  | 0 => y0
  | n+1 => made x0 (u n)
def record : ℕ → Finset Item
  | 0 => {x0,y0}
  | n+1 => insert (u (n+1)) (record n)
def depth : Item → ℕ
  | x0 | y0 => 0
  | made _ v => depth v + 1

theorem depth_u (n : ℕ) : depth (u n) = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [u, depth, ih]

theorem u_ne_x (n : ℕ) : mean x0 ≠ mean (u n) := by
  have d : ∀ z : Fin 3, mean x0 ≠ z → mean x0 ≠ -(mean x0 + z) := by decide
  induction n with
  | zero => decide
  | succ n ih => exact d _ ih

theorem marked (n : ℕ) :
    x0 ∈ record n ∧ u n ∈ record n ∧ made y0 x0 ∉ record n ∧
    ∀ a ∈ record n, depth a ≤ n := by
  induction n with
  | zero => simp [record, u, depth]
  | succ n ih =>
    refine ⟨Finset.mem_insert_of_mem ih.1, Finset.mem_insert_self _ _, ?_, ?_⟩
    · intro h
      rcases Finset.mem_insert.mp h with h | h
      · cases h
      · exact ih.2.2.1 h
    · intro a h
      rcases Finset.mem_insert.mp h with h | h
      · rw [h, depth_u]
      · exact Nat.le_succ_of_le (ih.2.2.2 _ h)

theorem fresh (n : ℕ) : (x0,u n) ∈ und (record n) (mean x0) (mean (u n)) := by
  obtain ⟨a,b,_,bound⟩ := marked n
  refine mem_und.mpr ⟨⟨⟨a,rfl⟩, b, rfl⟩, ?_⟩
  intro h
  have r := bound (u (n+1)) h
  rw [depth_u] at r
  exact Nat.not_succ_le_self n r

theorem reached (n : ℕ) : Reach anyPair (record n) := by
  induction n with
  | zero => exact Reach.start
  | succ n ih => exact Reach.act ih ⟨u_ne_x n, trivial⟩ (fresh n)

/-- Each prefix can be extended by [y,x] immediately. The displayed path always
    takes a different permitted step, adding a genuinely fresh item each time. -/
theorem allowed_path_omits_possible :
    anyPair 1 1 0 ∧ NoneShutOut anyPair ∧ Makeable anyPair (made y0 x0) ∧
    ∀ n, Reach anyPair (record n) ∧ Later anyPair (record n) (record (n+1)) ∧
      u (n+1) ∉ record n ∧ u (n+1) ∈ record (n+1) ∧
      Allows anyPair (record n) (mean y0) (mean x0) ∧
      (y0,x0) ∈ und (record n) (mean y0) (mean x0) ∧ made y0 x0 ∉ record n := by
  have ok : NoneShutOut anyPair := chains_law_qualifies
  refine ⟨trivial, ok, everything_is_made (f := anyPair) trivial ok _ ⟨trivial,trivial,by decide⟩, ?_⟩
  intro n
  have r := reached n
  have absent := (marked n).2.2.1
  have closed := closed_of_reach r
  exact ⟨r, Later.act Later.refl ⟨u_ne_x n, trivial⟩ (fresh n),
    (mem_und.mp (fresh n)).2, (marked (n+1)).2.1, ⟨by decide, trivial⟩,
    mem_und.mpr ⟨⟨⟨closed.2.1, rfl⟩, closed.1, rfl⟩, absent⟩, absent⟩
#print axioms allowed_path_omits_possible
end PathExample
end NeverStops
