import Partner
-- Optional interpretation. None of these definitions is imported by Partner.
namespace Incidence.Net
variable (N : Net)
def coherent (S : N.Point → Prop) := ∀ a b, S a → S b → N.links a b → False
def blocked (S : N.Point → Prop) (x : N.Point) := ∃ a, S a ∧ N.links x a

theorem availability (d : N.clean) (x y : N.Point) : N.partner x y ↔
    N.links x y ∧ ∀ S, N.coherent S → N.blocked S x → ¬ N.blocked S y := by
  constructor
  · rintro h
    refine ⟨h.1,?_⟩
    rintro S k ⟨a,p,u⟩ ⟨b,q,v⟩
    exact k a b p q (h.2 a b u v)
  · rintro ⟨p,h⟩
    refine ⟨p,?_⟩
    intro a b u v
    apply Classical.byContradiction
    intro missing
    have k : N.coherent (fun t => t = a ∨ t = b) := by
      rintro i j (rfl|rfl) (rfl|rfl) g
      · exact N.silent d _ g
      · exact missing g
      · exact missing (N.flip g)
      · exact N.silent d _ g
    exact h _ k ⟨a,.inl rfl,u⟩ ⟨b,.inr rfl,v⟩

-- No occupancy assumption. If a blocker forces y, every blocker is y.
theorem actual (d : N.clean) (x y : N.Point) :
    (∀ S, N.coherent S → N.blocked S x → S y) ↔
    (∀ a, N.links x a → a = y) := by
  constructor
  · intro h a p
    have k : N.coherent (fun t => t = a) := by
      rintro i j rfl rfl g
      exact N.silent d _ g
    exact (h _ k ⟨a,rfl,p⟩).symm
  · rintro h S _ ⟨a,u,v⟩
    exact h a v ▸ u

theorem empty (x y : N.Point) :
    ¬ (∀ S, N.coherent S → ¬ S x → S y) := by
  intro h
  exact h (fun _ => False) (fun _ _ p => p.elim) (fun p => p)

-- This final premise supplies the additional demand explicitly, and locally.
theorem withDemand (d : N.clean) {x y : N.Point} (p : N.partner x y)
    {S} (k : N.coherent S) (b : N.blocked S x) (demand : S y ∨ N.blocked S y) :
    S y := demand.resolve_right (((N.availability d x y).mp p).2 S k b)
end Incidence.Net
#print axioms Incidence.Net.availability
#print axioms Incidence.Net.actual
#print axioms Incidence.Net.empty
#print axioms Incidence.Net.withDemand

namespace Incidence.Net
variable (N : Net)
theorem isolatedPair (d : N.clean) (x y : N.Point) (h : N.links x y) :
    ((∀ S, N.coherent S → N.blocked S x → S y) ∧
     (∀ S, N.coherent S → N.blocked S y → S x)) ↔
    (∀ a, N.links x a ↔ a = y) ∧ (∀ a, N.links y a ↔ a = x) := by
  rw [N.actual d x y,N.actual d y x]
  constructor
  · intro k
    exact ⟨fun a => ⟨k.1 a,fun e => e.symm ▸ h⟩,
      fun a => ⟨k.2 a,fun e => e.symm ▸ N.flip h⟩⟩
  · intro k
    exact ⟨fun a => (k.1 a).mp,fun a => (k.2 a).mp⟩
end Incidence.Net
#print axioms Incidence.Net.isolatedPair
