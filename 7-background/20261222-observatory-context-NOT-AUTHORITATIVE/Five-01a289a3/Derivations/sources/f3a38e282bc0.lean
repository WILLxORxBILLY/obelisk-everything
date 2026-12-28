import Probe

namespace Cycle
variable {X Y Z W A B C D' : Type}
def panel (a : X → Y → A) (b : X → W → B) (c : Z → Y → C)
    (d : Z → W → D') (s : X × Y × Z × W) :=
  (a s.1 s.2.1,b s.1 s.2.2.2,c s.2.2.1 s.2.1,d s.2.2.1 s.2.2.2)
def view (b : X → W → B) (x u : X) := ∃ w, b x w = b u w
def blocked (a : X → Y → A) (p : X → X → Prop) (y v : Y) :=
  ∃ x u, p x u ∧ a x y = a u v ∧ (x ≠ u ∨ y ≠ v)
def flip (c : Z → Y → C) (y : Y) (z : Z) := c z y
def safe (a : X → Y → A) (b : X → W → B) (c : Z → Y → C) :=
  ∀ y v, blocked a (view b) y v → ¬ view (flip c) y v

theorem fixed_others (a : X → Y → A) (b : X → W → B) (c : Z → Y → C)
    (d : Z → W → D') (h : Works (panel a b c d)) : safe a b c := by
  rintro y v ⟨x,u,⟨w,e⟩,f,g⟩ ⟨z,t⟩
  have E : panel a b c d (x,y,z,w) = panel a b c d (u,v,z,w) :=
    Prod.ext f (Prod.ext e (Prod.ext t rfl))
  have eq := (criterion _).mp h E
  simp only [Prod.mk.injEq] at eq
  exact g.elim (fun ne => ne eq.1) (fun ne => ne eq.2.1)

theorem propagate {a : X → Y → A} {p q : X → X → Prop} (e : ∀ x u, p x u → q x u)
    {y v : Y} (h : blocked a p y v) : blocked a q y v := by
  obtain ⟨x,u,t,f,g⟩ := h
  exact ⟨x,u,e x u t,f,g⟩

theorem prune {a : X → Y → A} {b : X → W → B} {c : Z → Y → C}
    {p : X → X → Prop} {q : Y → Y → Prop}
    (h : safe a b c) (s : ∀ x u, p x u → view b x u)
    (t : ∀ y v, q y v → view (flip c) y v) :
    ∀ y v, blocked a p y v → ¬q y v :=
  fun y v k l => h y v (propagate s k) (t _ _ l)

theorem one_extra {S R : Type} (r : S → R) (x y : S) (f : S → Bool)
    (hr : r x = r y) (hf : f x ≠ f y) :
    ¬ Works (fun i : Bool => r (if i then x else y)) ∧
    Works (fun i : Bool => (r (if i then x else y), f (if i then x else y))) := by
  rw [criterion,criterion]
  constructor
  · intro h
    have u : true = false := h (a₁ := true) (a₂ := false) hr
    cases u
  · rintro (_|_) (_|_) e <;> first | rfl | exact False.elim (hf (congrArg Prod.snd e)) |
      exact False.elim (hf (congrArg Prod.snd e.symm))
end Cycle
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Cycle.fixed_others
#print axioms Cycle.propagate
#print axioms Cycle.prune
#print axioms Cycle.one_extra
