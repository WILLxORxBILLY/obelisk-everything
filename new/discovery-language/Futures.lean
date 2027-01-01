import Exchange
namespace Discovery
open ObeliskChain ForceDiscovery
variable {X : Type}
abbrev History (X : Type) := List (Wire X)
-- Retain primitive counts separately. Each constructor spends one node.
inductive Future : Nat → Nat → History X → History X → Prop where
  | now {V T} : (∀ t ∈ T, t ∈ V) → Future 0 0 V T
  | other {i j V T a b} : a ∈ V → b ∈ V →
      Future i j ((fun x => xor (a x) (b x)) :: V) T → Future (i+1) j V T
  | change {i j V T a b} : a ∈ V → b ∈ V →
      Future i j ((fun x => a x && b x) :: V) T → Future i (j+1) V T

theorem replay {i j : Nat} {V W T : History X}
    (H : Future i j V T) (sub : ∀ v ∈ V, v ∈ W) : Future i j W T := by
  induction H generalizing W with
  | now h => exact .now (fun t ht => sub t (h t ht))
  | other ha hb _ ih =>
    refine .other (sub _ ha) (sub _ hb) (ih ?_)
    intro v hv
    rcases List.mem_cons.mp hv with h|h
    · exact List.mem_cons.mpr (.inl h)
    · exact List.mem_cons_of_mem _ (sub v h)
  | change ha hb _ ih =>
    refine .change (sub _ ha) (sub _ hb) (ih ?_)
    intro v hv
    rcases List.mem_cons.mp hv with h|h
    · exact List.mem_cons.mpr (.inl h)
    · exact List.mem_cons_of_mem _ (sub v h)

theorem counted (V W : History X) :
    (∀ i j T, Future i j V T → Future i j W T) ↔ (∀ v ∈ V, v ∈ W) := by
  constructor
  · intro h v hv
    have k := h 0 0 [v] (.now (by simpa using hv))
    cases k with
    | now p => exact p v (by simp)
  · exact fun h _ _ _ a => replay a h

theorem priced (V W : History X) :
    (∀ k T, Build k V T → Build k W T) ↔ (∀ v ∈ V, Aff W v) := by
  constructor
  · intro h v hv
    have k := h 0 [v] (by simpa [Build] using raw hv)
    rw [Build] at k
    exact k v (by simp)
  · exact fun h k T => simulate k V W T h

theorem semantic (V W : History X) :
    (∀ f, PCovers V f → PCovers W f) ↔ (∀ v ∈ V, PCovers W v) := by
  constructor
  · intro h v hv
    apply h
    intro x y e
    have eq := List.map_eq_map_iff.mp e v hv
    exact eq
  · intro h f hf x y e
    apply hf
    exact List.map_eq_map_iff.mpr (fun v hv => h v hv x y e)
end Discovery
#print axioms Discovery.counted
#print axioms Discovery.priced
#print axioms Discovery.semantic
