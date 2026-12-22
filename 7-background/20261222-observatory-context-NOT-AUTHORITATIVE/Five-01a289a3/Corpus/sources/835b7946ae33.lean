import AxisMotion

/-! Sliding a single fixed factor between the two transport outputs. All probes are allowed, including the identity and any noncentral preparation. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
variable {m : Return.Machine} {x : Point} {c e : Kit} {k : Bool} {A : Dec}
variable {P : Chart} {i : Fin 4} {j : Key} {b : Bool}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}

def slideE (p : E) := checkE (.seq .first (.fixed p)) (.seq (.fixed p) .second)
def probeAt (i : Fin 4) : E := ([0,4,1,5] : List E)[i.val]!

theorem slide_eq (p : E) (k : Bool) (g : G) :
    signal k (slideE p) g = 0 ↔ H (project k g) p = H p (project (!k) g) :=
  test_eq _ _ _ _

theorem probe_graph (i : Fin 4) (k : Bool) (g : G) :
    signal k (slideE (probeAt i)) g = 0 ↔ Graph i g := by
  rw [slide_eq]
  revert i k g; unfold Graph; decide +kernel

theorem every_probe (p : E) : ∃ i, ∀ k g, signal k (slideE p) g = 0 ↔ Graph i g := by
  obtain ⟨i,h⟩ := (by unfold Graph; decide +kernel : ∀ p, ∃ i, ∀ k g,
    H (project k g) p = H p (project (!k) g) ↔ Graph i g) p
  exact ⟨i,fun k g => (slide_eq p k g).trans (h k g)⟩

theorem detects_probe (h : Shape P i) (k : Bool) : Detects P k (slideE (probeAt i)) :=
  fun w => (together P w).trans ((h w).trans (probe_graph i k _).symm)

theorem cert_probe (h : Shape P i) (k : Bool) : Certificate P k := by
  have d := detects_probe h k
  exact ⟨_,fun w => (d w).mpr,[],(d []).mp ((together _ _).mpr (graph_idle h))⟩

theorem raw_transport (p : E) (k : Bool) (s : Label) (b : Bool) (j : Key) :
    ∃ n, n ≤ 5 ∧ H (project k (spot s b n)) p = H p (project (!k) (spot s b n)) ∧
      Context.visible (spot s b n) = Context.visible (mark j) := by
  obtain ⟨i,h⟩ := every_probe p
  obtain ⟨t,v⟩ := (visits s b).1 j
  by_cases a : Graph i (spot s b t.val)
  · exact ⟨_,by exact Nat.le_trans (Nat.le_of_lt t.isLt) (by decide),
      (slide_eq _ _ _).mp ((h _ _).mpr a),v⟩
  have flip : ∀ i g, ¬ Graph i g → ∀ l, l = gmul tt g ∨ l = gmul z (gmul tt g) →
      Graph i l ∧ Context.visible l = Context.visible g := by
    intro i g n l h
    rcases h with rfl | rfl <;> revert i g <;> unfold Graph <;> decide +kernel
  obtain ⟨u,r⟩ := flip _ _ a _ (repeated s b t)
  exact ⟨t.val+3,by omega,(slide_eq _ _ _).mp ((h _ _).mpr u),r.trans v⟩

#print axioms slide_eq
#print axioms probe_graph
#print axioms every_probe
#print axioms detects_probe
#print axioms cert_probe
#print axioms raw_transport
end TwistStudy.Memory.React.Formation.Handoff.Meridian
