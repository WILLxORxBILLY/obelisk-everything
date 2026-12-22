import ChargeCircuit

/-! Fan-out has a relational implementation, so each subsequent
use can have a distinct port carrying the same active charge. -/
namespace Obelisk.Computation
open ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable

theorem room_iff : ∀ x : G, x ≠ zero ↔ ∃ u v, frame x u v = true := by
  decide

private theorem last : ∀ x u v : G, frame x u v = true →
    ∀ y : G, frame y u v = true ↔ y = x := by decide

/-- Two auxiliary ports suffice for any number of outputs, without
preselecting the labels of the auxiliaries. -/
def Fan {I : Type} (x : G) (out : I → G) : Prop :=
  ∃ u v, frame x u v = true ∧ ∀ i, frame (out i) u v = true

theorem fan_iff {I : Type} (x : G) (out : I → G) :
    Fan x out ↔ x ≠ zero ∧ ∀ i, out i = x := by
  constructor
  · rintro ⟨u,v,h,g⟩
    exact ⟨(room_iff x).mpr ⟨u,v,h⟩, fun i => (last x u v h _).mp (g i)⟩
  · rintro ⟨h,g⟩
    obtain ⟨u,v,hv⟩ := (room_iff x).mp h
    exact ⟨u,v,hv,fun i => by rw [g i]; exact hv⟩

private theorem bit_active : ∀ f t s : G, frame f t s = true → ∀ b, bit f t b ≠ zero := by
  decide

/-- One common reference frame can serve every output formula. -/
theorem truth_table (n m : ℕ) (g : (Fin n → Bool) → Fin m → Bool) :
    ∃ circuit : Fin m → Wire (Fin n), ∀ f t s : G, frame f t s = true →
      ∀ (x : Fin n → Bool) (out : Fin m → G),
      (∀ i, Wire.admits f t s (bit f t ∘ x) (circuit i) (out i)) ↔
        out = bit f t ∘ g x := by
  refine ⟨fun i => Wire.compile n (fun x => g x i),?_⟩
  intro f t s h x out
  simp only [Wire.exact_output h,Wire.correct]
  exact ⟨fun a => funext a,fun e i => congrFun e i⟩

/-- Independent copies can be wired without fusing their charges. -/
theorem distribute {I : Type} {f t s : G} (h : frame f t s = true) (x : Bool)
    (out : I → G) : Fan (bit f t x) out ↔ ∀ i, out i = bit f t x :=
  (fan_iff _ out).trans (and_iff_right (bit_active f t s h x))

theorem fusion_forgets : ∀ x : G, add x x = zero := by decide

end Obelisk.Computation
#print axioms Obelisk.Computation.fan_iff
#print axioms Obelisk.Computation.truth_table
#print axioms Obelisk.Computation.distribute
#print axioms Obelisk.Computation.fusion_forgets
