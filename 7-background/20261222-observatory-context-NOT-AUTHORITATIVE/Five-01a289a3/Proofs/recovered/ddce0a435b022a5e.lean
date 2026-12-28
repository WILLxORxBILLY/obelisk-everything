import Relative
/-! Distinguish direct edge corruption from an erroneous source sign.
The fault occurs before forming all the comparisons. -/
set_option autoImplicit false
namespace Otherness.Network.Graph
open scoped Classical
variable {V E Y : Type} (G : Graph V E)

noncomputable def toggle (a : V) (s : V → Bool) : V → Bool :=
  fun v => if v = a then !(s v) else s v
noncomputable def report (a : V) (p : (V → Bool) × Bool) :=
  G.read (if p.2 then toggle a p.1 else p.1)

theorem hidden (a : V) (f : (V → Bool) → Y) :
    Decodes (G.report a) (fun p => f p.1) ↔
    Decodes G.read f ∧ ∀ s, f s = f (toggle a s) := by
  rw [check,check]
  constructor
  · intro h
    exact ⟨fun s t eq => h (s,false) (t,false) eq,
      fun s => h (s,true) (toggle a s,false) rfl⟩
  · rintro ⟨readable,stable⟩ ⟨s,flag⟩ ⟨t,flag'⟩ e
    have k (u : V → Bool) (b : Bool) : f u = f (if b then toggle a u else u) := by
      cases b
      · rfl
      · exact stable u
    exact (k s flag).trans ((readable _ _ e).trans (k t flag').symm)

theorem no_relative {a b : V} (ne : a ≠ b) :
    ¬ Decodes (G.report a) (fun p => xor (p.1 a) (p.1 b)) := by
  intro h
  have inv := ((G.hidden a (fun s => xor (s a) (s b))).mp h).2 (fun _ => false)
  simp [toggle,ne.symm] at inv

end Otherness.Network.Graph
#print axioms Otherness.Network.Graph.hidden
#print axioms Otherness.Network.Graph.no_relative
