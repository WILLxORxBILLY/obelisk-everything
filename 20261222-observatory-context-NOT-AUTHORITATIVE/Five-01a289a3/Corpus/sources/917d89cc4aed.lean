import Obelisk.Recovery

namespace Externality
def Recovers {X Y Z : Type} (read : X → Y) (target : X → Z) :=
  ∃ decode : {y // ∃ x, read x = y} → Z, ∀ x, decode ⟨read x, x, rfl⟩ = target x

section
variable {X U E Z : Type} (inside : X → E) (outside : U → E)
def World := {p : X × U // inside p.1 = outside p.2}

theorem contribution :
    Recovers (fun w : World inside outside => w.val.1)
      (fun w => outside w.val.2) := by
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro a b same
  exact a.property.symm.trans ((congrArg inside same).trans b.property)

theorem effect (u v : U) (hu : ∃ x, inside x = outside u) :
    (∀ x, inside x = outside u ↔ inside x = outside v) ↔ outside u = outside v := by
  constructor
  · obtain ⟨x,hx⟩ := hu
    intro h
    exact hx.symm.trans ((h x).mp hx)
  · intro eq x
    rw [eq]

theorem sourcePrice (tag : U → Z) :
    Recovers (fun w : World inside outside => (w.val.1,tag w.val.2))
      (fun w => w.val.2) ↔ ∀ u v, (∃ x, inside x = outside u) →
        outside u = outside v → tag u = tag v → u = v := by
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · rintro h u v ⟨x,hx⟩ e eq
    exact h ⟨(x,u),hx⟩ ⟨(x,v),hx.trans e⟩ (Prod.ext rfl eq)
  · intro h a b e
    have s : a.val.1 = b.val.1 := congrArg (@Prod.fst X Z) e
    exact h _ _ ⟨_,a.property⟩
      (a.property.symm.trans ((congrArg inside s).trans b.property)) (congrArg Prod.snd e)
end

-- A four-site closed generator. Its final three equations determine the
-- hidden sites uniquely for either value of the visible port.
def aux (a b c d : Bool) :=
  b = (a != c) ∧ c = (a != d) ∧ d = (b != c)

theorem uniqueAux : ∀ a b c d : Bool, aux a b c d ↔
    b = a ∧ c = false ∧ d = a := by
  unfold aux
  decide

theorem forcedGate {a b c d} (h : aux a b c d) : a = (b != c) := by
  obtain ⟨rfl,rfl,rfl⟩ := (uniqueAux a b c d).mp h
  cases d <;> rfl

-- Clamp values, effects downstream, and auxiliary constraints on the visible
-- system are all included in the arbitrary test context.
theorem eliminate {X : Type} (test : X → Bool → Prop) (clamped : Bool) (x : X) (a : Bool) :
    test x a ↔ ∃ b c d, test x a ∧ aux a b c d ∧ (clamped = false → a = (b != c)) := by
  constructor
  · intro h
    have ok := (uniqueAux a a false a).mpr ⟨rfl,rfl,rfl⟩
    exact ⟨a,false,a,h,ok,fun _ => forcedGate ok⟩
  · rintro ⟨_,_,_,h,_⟩
    exact h

-- Residual description of arbitrary interventions.
section
variable {V : Type} (law : V → (V → Bool) → Prop) (p : V)
def permits (free : Bool) (pin : V → Prop) (x : V → Bool) :=
  ∀ i, ¬ pin i → ¬ (free = true ∧ i = p) → law i x

theorem exposes (pin : V → Prop) (x : V → Bool) :
    (permits law p true pin x ∧ ¬ permits law p false pin x) ↔
    ¬ pin p ∧ ¬ law p x ∧ ∀ i, i ≠ p → ¬ law i x → pin i := by
  classical
  constructor
  · rintro ⟨h,bad⟩
    have other : ∀ i, i ≠ p → ¬ pin i → law i x :=
      fun i ne live => h i live (fun eq => ne eq.2)
    refine ⟨?_,?_,?_⟩
    · intro pp
      exact bad (fun i live _ => other i (fun eq => live (eq.symm ▸ pp)) live)
    · intro hp
      apply bad
      intro i live _
      by_cases eq : i = p
      · exact eq.symm ▸ hp
      · exact other i eq live
    · intro i ne fail
      exact Classical.byContradiction fun live => fail (other i ne live)
  · rintro ⟨unpin,fail,rest⟩
    constructor
    · intro i live active
      exact Classical.byContradiction fun bad =>
        live (rest i (fun e => active ⟨rfl,e⟩) bad)
    · exact fun h => fail (h p unpin (by simp))
end

theorem twoWorlds {Y : Type} (read : Bool → Y) :
    Recovers read id ↔ read false ≠ read true := by
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    have bad := h false true e
    contradiction
  · intro h x y eq
    cases x <;> cases y <;> first | rfl | exact False.elim (h eq) | exact False.elim (h eq.symm)
end Externality

namespace Externality

-- One external equation cannot be exposed while this entire check is active.
theorem ringCheck : ∀ a b c u v w : Bool,
    u = (v != a) → v = (w != b) → w = (u != c) → a = (b != c) := by
  decide

theorem pairCheck : ∀ a b c : Bool, c = (a != b) →
    a = (b != c) ∧ b = (a != c) := by
  decide

-- Clamping at most one of three identical parity equations cannot detect
-- whether the A equation is absent, even reading all three sites.
def parityWorld (free : Bool) (pins : Bool × Bool × Bool) (x : Bool × Bool × Bool) :=
  let a := x.1
  let b := x.2.1
  let c := x.2.2
  (free = true ∨ pins.1 = true ∨ a = (b != c)) ∧
  (pins.2.1 = true ∨ b = (a != c)) ∧
  (pins.2.2 = true ∨ c = (a != b))

theorem masked : ∀ i j k a b c : Bool, (j = false ∨ k = false) →
   (parityWorld true (i,j,k) (a,b,c) ↔ parityWorld false (i,j,k) (a,b,c)) := by
  unfold parityWorld
  decide

theorem twoClamps :
    Recovers (fun free => parityWorld free (false,true,true) (true,false,false)) id := by
  rw [twoWorlds]
  intro e
  have h : parityWorld true (false,true,true) (true,false,false) := by unfold parityWorld; decide
  rw [← e] at h
  simp [parityWorld] at h
end Externality
