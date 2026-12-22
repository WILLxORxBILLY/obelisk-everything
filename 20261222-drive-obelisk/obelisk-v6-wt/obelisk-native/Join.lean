import Endpoint
import Triality
import Phase

/-!
A single relation of triples. The meridian records use the actual Obelisk
geometry. The two-word tests use the actual two-cell triality. No equality of
the underlying physical realizations is assumed. Only feasibility is equated.
-/
namespace NativeJoin
open ObeliskV6.Bridges.EmergentTriality
set_option autoImplicit false
variable {X : Type} {H : X → X → X → Prop}

theorem joined (hc : TrialityNetwork.connected H) : Phase.Joined H := by
  intro p hex h
  apply hc p hex
  intro i j k t
  obtain ⟨a,b⟩ := h i j k t
  simp only [a,b,or_self,and_self]
  exact id

theorem used (hc : TrialityNetwork.connected H) (hn : ∃ i j k, H i j k) :
    Endpoint.Used H := by
  obtain ⟨x,y,z,t⟩ := hn
  refine hc (fun i => ∃ j k, H i j k ∨ H k i j ∨ H j k i) ⟨x,y,z,Or.inl t⟩ ?_
  intro i j k h _
  exact ⟨⟨j,k,Or.inl h⟩,⟨k,i,Or.inr (Or.inl h)⟩,⟨i,j,Or.inr (Or.inr h)⟩⟩

def reads (p q r : W2) : Prop :=
  p ≠ zeroW2 ∧ q ≠ zeroW2 ∧ r ≠ zeroW2 ∧ addW2 p q = r ∧
  P2 p q = false ∧ P2 (J2 p) (J2 q) = false

theorem endpoint_iff_turn {a b : Rat} (ha : 0 < a) (hab : a < b) (hb : b ≤ 1)
    (hc : TrialityNetwork.connected H) (hn : ∃ i j k, H i j k) :
    (∃ f, Endpoint.Realizes () a b H f) ↔
      (∃ w : X → W2, ∀ x y z, H x y z → reads (w x) (w y) (w z)) := by
  have hu := used hc hn
  obtain ⟨i,j,k,_⟩ := hn
  rw [Endpoint.native_iff_three () ha hab hb hu, ← TrialityNetwork.coloring_iff hc i]
  simp only [TrialityNetwork.two_reads,reads]

theorem endpoint_iff_phase {a b : Rat} (ha : 0 < a) (hab : a < b) (hb : b ≤ 1)
    (hc : TrialityNetwork.connected H) (hn : ∃ i j k, H i j k) :
    (∃ f, Endpoint.Realizes () a b H f) ↔ (∃ z, Phase.Flat H z) :=
  (Endpoint.native_iff_cover () ha hab hb (used hc hn)).trans
    (Phase.phase_iff_two_markings (joined hc) hn).symm

theorem turn_iff_phase (hc : TrialityNetwork.connected H) (hn : ∃ i j k, H i j k) :
    (∃ w : X → W2, ∀ x y z, H x y z → reads (w x) (w y) (w z)) ↔
    (∃ z, Phase.Flat H z) := by
  have ha : (0 : Rat) < 1/2 := by decide +kernel
  have hab : (1/2 : Rat) < 3/4 := by decide +kernel
  have hb : (3/4 : Rat) ≤ 1 := by decide +kernel
  exact (endpoint_iff_turn ha hab hb hc hn).symm.trans (endpoint_iff_phase ha hab hb hc hn)

#print axioms endpoint_iff_turn
#print axioms endpoint_iff_phase
#print axioms turn_iff_phase
end NativeJoin
