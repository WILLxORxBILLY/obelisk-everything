import Return
open Return
namespace CoreRows
variable {X Y : Type} (F : X → Y → Prop)
def covers (x z : X) := ∀ t, F x t → F z t
def higher (x z : X) := covers F x z ∧ ¬ covers F z x
def generates (A : X → Prop) :=
  ∀ x, ∃ S : X → Prop, (∀ z, S z → A z) ∧ ∀ t, common F S t ↔ F x t
def needed (x : X) := ∀ S, (∀ t, common F S t ↔ F x t) →
  ∃ z, S z ∧ covers F x z ∧ covers F z x

theorem criterion (x : X) :
    needed F x ↔ ∃ t, ¬ F x t ∧ ∀ z, higher F x z → F z t := by
  constructor
  · intro n
    apply Classical.byContradiction
    intro h
    have e (t : Y) : common F (higher F x) t ↔ F x t :=
      ⟨fun p => Classical.byContradiction fun m => h ⟨t,m,p⟩,fun p _ k => k.1 t p⟩
    obtain ⟨_,g,_,r⟩ := n _ e
    exact g.2 r
  · rintro ⟨t,p,h⟩ S e
    apply Classical.byContradiction
    intro n
    apply p
    apply (e t).mp
    intro z k
    have c : covers F x z := fun u a => (e u).mpr a z k
    exact h z ⟨c,fun r => n ⟨z,k,c,r⟩⟩

theorem sep (A : X → Prop) : generates F A ↔
    ∀ x t, ¬ F x t → ∃ z, A z ∧ covers F x z ∧ ¬ F z t := by
  constructor
  · intro g x t n
    obtain ⟨S,k,h⟩ := g x
    apply Classical.byContradiction
    intro m
    apply n
    apply (h t).mp
    intro z p
    exact Classical.byContradiction fun v =>
      m ⟨z,k z p,fun u l => (h u).mpr l z p,v⟩
  · intro h x
    refine ⟨fun z => A z ∧ covers F x z,fun _ p => p.1,fun t => ⟨?_,fun e _ p => p.2 t e⟩⟩
    intro k
    apply Classical.byContradiction
    intro n
    obtain ⟨z,a,c,m⟩ := h x t n
    exact m (k z ⟨a,c⟩)

-- Even from an arbitrary sufficient subfamily every unneeded row can be dropped.
theorem erase {A : X → Prop} (g : generates F A) {y : X} (u : ¬ needed F y) :
    generates F (fun z => A z ∧ z ≠ y) := by
  have h := (sep F A).mp g
  apply (sep F _).mpr
  intro x t n
  obtain ⟨z,a,c,m⟩ := h x t n
  by_cases e : z = y
  · subst z
    have p : ∃ w, higher F y w ∧ ¬ F w t := by
      apply Classical.byContradiction
      intro b
      exact u ((criterion F y).mpr ⟨t,m,fun w r => Classical.byContradiction fun f => b ⟨w,r,f⟩⟩)
    obtain ⟨w,k,v⟩ := p
    obtain ⟨j,l,r,o⟩ := h w t v
    have ne : j ≠ y := fun eq => k.2 (eq ▸ r)
    exact ⟨j,⟨l,ne⟩,fun i f => r i (k.1 i (c i f)),o⟩
  · exact ⟨z,⟨a,e⟩,c,m⟩
end CoreRows
#print axioms CoreRows.criterion
#print axioms CoreRows.erase
