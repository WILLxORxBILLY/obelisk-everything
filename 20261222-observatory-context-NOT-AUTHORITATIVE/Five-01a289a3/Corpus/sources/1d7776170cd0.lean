import Address
namespace ClassEncounter
open ReturnTest Address Obelisk
set_option autoImplicit false
variable {X S : Type}

-- For an actual participation predicate E, class saturation is exactly
-- recoverability from the signature. It says nothing about nonemptiness.
theorem saturation (s : X → S) (E : X → Bool) :
    Recovers s E ↔ ∀ x y, s x = s y → E x = true → E y = true := by
  rw [Recovers,recovery_iff_constant_on_fibres]
  constructor
  · intro h x y e a
    exact (h x y e).symm.trans a
  · intro h x y e
    have l := h x y e
    have r := h y x e.symm
    cases a : E x <;> cases b : E y <;> simp_all

-- Two symmetric laws on the same static data: an entire class is off or on.
theorem static_collision (s : X → S) (x : X) :
    ¬ Recovers (fun _ : Bool => s x) id := by
  rw [Recovers,recovery_iff_constant_on_fibres]
  intro h
  exact Bool.false_ne_true (h false true rfl)

theorem activation_cost {M : Type} (s : X → S) (x : X) (m : Bool → M) :
    Recovers (fun b => (s x,m b)) id ↔ m false ≠ m true := by
  rw [Recovers,recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    exact Bool.false_ne_true (h false true (Prod.ext rfl e))
  · intro sep a b e
    have t : m a = m b := (Prod.mk.inj e).2
    cases a <;> cases b
    · rfl
    · exact False.elim (sep t)
    · exact False.elim (sep t.symm)
    · rfl

def shift (t : V) (x : State) : State :=
  if dot x.2.1 t then (x.1,x.2.1,add x.2.2 t) else x

theorem invol (t : V) (x : State) : shift t (shift t x) = x := by
  cases e : dot x.2.1 t <;> simp [shift,e,cancel]

theorem point (t v : V) : shift t (backAt v) = backAt v := by
  simp [shift,returned,dz]

theorem preserves (t : V) (x y : State) : B (shift t x) (shift t y) = B x y := by
  have law (u v : V) : dot u (add v t) = (dot u v ^^ dot u t) := by
    rw [sym,distribute,sym v u,sym t u]
  cases a : dot x.2.1 t <;> cases b : dot y.2.1 t <;>
    simp [shift,a,b,B,law]

theorem keep (t : V) (p : State) : signature (shift t p) = signature p := by
  rw [calibrated,calibrated]
  cases h : dot p.2.1 t <;> simp [shift,h,q]

theorem partner (r : V) (n : r ≠ zero) : ∃ t, dot r t = true := by
  apply Classical.byContradiction
  intro h
  have z (v : V) : dot v r = false := by
    rw [sym]
    cases e : dot r v
    · rfl
    · exact False.elim (h ⟨v,e⟩)
  apply n
  rw [← basis r]
  simp [four,z,zero]

theorem add_cancel (v w : V) : add v (add v w) = w := by
  simp [add]

-- Insist on symmetry only for this small family of reference-fixing relabelings.
def stable (E : State → Bool) := ∀ t p, E (shift t p) = E p

theorem orbit (E : State → Bool) (h : stable E)
    (c : Bool) (r v w : V) (n : r ≠ zero) :
    E (c,r,v) = E (c,r,w) := by
  have step (a b : V) (d : dot r (add a b) = true) :
      E (c,r,a) = E (c,r,b) := by
    have t := h (add a b) (c,r,a)
    simpa [shift,d,add_cancel] using t.symm
  cases e : dot r (add v w)
  · obtain ⟨t,ht⟩ := partner r n
    have s := h t (c,r,v)
    have l : E (c,r,add v t) = E (c,r,v) := by simpa [shift,ht] using s
    apply l.symm.trans
    apply step
    rw [sym,distribute,distribute,sym t r,ht]
    rw [sym,distribute] at e
    cases a : dot v r <;> cases b : dot w r <;> simp_all
  · exact step v w e

theorem orbit_read (E : State → Bool) (h : stable E) (c : Bool)
    (r : V) (n : r ≠ zero) :
    Recovers (fun _ : V => (c,r)) (fun v => E (c,r,v)) := by
  rw [Recovers,recovery_iff_constant_on_fibres]
  exact fun v w _ => orbit E h c r v w n

theorem all_or_none (E : State → Bool) (h : stable E)
    (c : Bool) (r : V) (n : r ≠ zero) :
    (∃ v, E (c,r,v) = true) ↔ ∀ v, E (c,r,v) = true := by
  constructor
  · rintro ⟨v,e⟩ w
    exact (orbit E h c r v w n).symm.trans e
  · exact fun y => ⟨zero,y zero⟩

-- Relative answers descend even if neither of the two absolute answers does.
theorem relative (b c : Bool) (u v w r t : V) :
    (B (b,u,v) (c,r,t) ^^ B (b,u,w) (c,r,t)) = dot r (add v w) := by
  unfold B
  simp only
  rw [sym r (add v w),distribute,sym v r,sym w r]
  generalize (b ^^ c ^^ dot u t) = a, dot r v = d, dot r w = e
  cases a <;> cases d <;> cases e <;> rfl

theorem relative_read (b : Bool) (u v w : V) :
    Recovers signature (fun p => B (b,u,v) p ^^ B (b,u,w) p) := by
  rw [Recovers,recovery_iff_constant_on_fibres]
  rintro ⟨c,r,t⟩ ⟨d,s,z⟩ e
  rw [calibrated,calibrated] at e
  have eq : r = s := (Prod.mk.inj e).2
  rw [relative,relative,eq]

end ClassEncounter
#print axioms ClassEncounter.saturation
#print axioms ClassEncounter.activation_cost
#print axioms ClassEncounter.preserves
#print axioms ClassEncounter.invol
#print axioms ClassEncounter.keep
#print axioms ClassEncounter.point
#print axioms ClassEncounter.orbit_read
#print axioms ClassEncounter.all_or_none
#print axioms ClassEncounter.relative_read

namespace ClassEncounter
open Obelisk ReturnTest Address
set_option autoImplicit false
variable {X S : Type}

theorem rectangles (D : X → X → Bool) (s : X → S) :
    (∀ x y, s x = s y → Recovers s (fun p => D x p ^^ D y p)) ↔
    (∀ x y p q, s x = s y → s p = s q →
     ((D x p ^^ D y p) ^^ (D x q ^^ D y q)) = false) := by
  have z (a b : Bool) : (a ^^ b) = false ↔ a = b := by cases a <;> cases b <;> decide
  constructor
  · intro h x y p q a b
    exact (z _ _).mpr ((recovery_iff_constant_on_fibres s _).mp (h x y a) p q b)
  · intro h x y a
    rw [Recovers,recovery_iff_constant_on_fibres]
    exact fun p q b => (z _ _).mp (h x y p q a b)

-- The two activation policies are invariant under every reference-preserving shift.
theorem both_policies (flag : Bool) : stable (fun _ => flag) := fun _ _ => rfl

-- A symmetry of the distribution need not fix the actual chosen participant.
theorem singleton_breaks (t : V) (p : State) (moved : shift t p ≠ p)
    (E : State → Bool) (one : ∀ x, E x = true ↔ x = p) : ¬ stable E := by
  intro h
  exact moved ((one _).mp ((h t p).trans ((one p).mpr rfl)))

end ClassEncounter
#print axioms ClassEncounter.rectangles
#print axioms ClassEncounter.both_policies
#print axioms ClassEncounter.singleton_breaks
#print axioms ClassEncounter.static_collision
