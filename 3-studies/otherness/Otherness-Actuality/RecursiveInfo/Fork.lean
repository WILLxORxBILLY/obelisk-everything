import Info
set_option autoImplicit false
namespace Otherness.Info
/-- The six surviving marks carry a degree-parity vector. A mask is an
edge on the two omitted marks. An edge test returns endpoint disagreement. -/
abbrev Six := Fin 6 → Bool
def inside (u : Six) (i j : Fin 6) := u i ^^ u j
theorem closedSix (u : Six) :
    (∀ i j, inside u i j = false) ↔ ∃ c, ∀ i, u i = c := by
  constructor
  · intro k
    refine ⟨u 0,fun i => ?_⟩
    have e := k i 0
    unfold inside at e
    cases h : u i <;> cases l : u 0 <;> simp_all
  rintro ⟨c,h⟩ i j
  simp [inside,h]
/-- The two bits record the common incidence and the isolated slot.
true means the triangle was removed last. -/
abbrev Bits := Bool × Bool
def liftPair (triangleLast : Bool) (x : Bits) : Bits :=
  if triangleLast then x else (x.1 ^^ x.2,false)

theorem twoPossible : ∀ y : Bits, (∃ x, liftPair false x = y) ↔ y.2 = false := by
  decide +kernel
theorem fourPossible : ∀ y : Bits, ∃ x, liftPair true x = y := by
  decide +kernel
theorem fork (input : Bits) :
    Rec (fun _ : Bool => input) (fun b => liftPair b input) ↔ input.2 = false := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  rcases input with ⟨a,b⟩
  cases a <;> cases b <;> decide +kernel

theorem routeRepair {Y : Type} (r : Bool → Y) :
    Rec r (fun b => liftPair b (true,true)) ↔ r false ≠ r true := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    exact (by decide : liftPair false (true,true) ≠ liftPair true (true,true)) (h false true e)
  intro h x y k
  cases x <;> cases y <;> first | rfl | exact (h k).elim | exact (h k.symm).elim

/-- A one-step image of a silent aggregate is zero or the masking row.
This coset law applies also when old radical values remain. -/
theorem transfer {V : Type} [AddCommGroup V] (old new : V → Prop) (a : V)
    (lift : ∀ z, new z → old z ∨ old (z-a))
    (diff : ∀ x y, old x → old y → old (x-y))
    (sub : ∀ x y, new x → new y → new (x-y))
    {w : V} (nw : new w) (ow : ¬old w) (v : V) (nv : new v) :
    (new v ∧ old v) ∨ (new (v-w) ∧ old (v-w)) := by
  rcases lift v nv with k|k
  · exact Or.inl ⟨nv,k⟩
  have d := diff _ _ k ((lift w nw).resolve_left ow)
  rw [sub_sub_sub_cancel_right] at d
  exact Or.inr ⟨sub v w nv nw,d⟩
end Otherness.Info

namespace Otherness.Info
/-- Half-rank budget m. r active bits, s independent isolated bits,
p indicates a returned zero slot. -/
def budget (m k p r s : Nat) : Prop :=
  k + 2*r ≤ m ∧ r+s ≤ k ∧ s ≤ p ∧ p ≤ r+s

theorem spectrum (m k p h : Nat) (km : k ≤ m) :
    (∃ r s, budget m k p r s ∧ h = r+s) ↔
      p ≤ h ∧ h ≤ min k ((m-k)/2+p) := by
  constructor
  · rintro ⟨r,s,⟨_,_,_,_⟩,rfl⟩
    omega
  intro u
  refine ⟨h-p,p,?_,?_⟩
  · unfold budget
    omega
  omega
end Otherness.Info
