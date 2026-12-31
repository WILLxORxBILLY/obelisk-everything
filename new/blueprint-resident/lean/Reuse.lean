import Echo

namespace Resident
set_option autoImplicit false
variable {V : Type}

/-- Precompose a returned row with a public inverse on probes. -/
def through (B : V → V → Bool) (base : List V) (D : V → V) (x : V) (m : Profile V) :
    Profile V := fun z => measured B base x m (D z)

theorem unitParity [DecidableEq V] (base : List V) (f : V) (u : V → Bool)
    (nd : base.Nodup) (loc : ∀ w ∈ base, u w = true ↔ f = w) (g : V → Bool) :
    parity base (fun w => g w && u w) = if f ∈ base then g f else false := by
  induction base with
  | nil => simp [parity]
  | cons w ws ih =>
    have sub : ∀ v ∈ ws, u v = true ↔ f = v := by
      intro v hv
      exact loc v (by simp [hv])
    have hh := List.nodup_cons.mp nd
    change ((g w && u w) ^^ parity ws (fun w => g w && u w)) = _
    rw [ih hh.2 sub]
    by_cases e : f = w
    · subst w
      have hu : u f = true := (loc f (by simp)).mpr rfl
      simp [hu,hh.1]
    · have hu : u w = false := by
        cases h : u w
        · rfl
        · exact False.elim (e ((loc w (by simp)).mp h))
      simp [hu,e]

theorem through_bit (B : V → V → Bool) (base : List V) [DecidableEq V]
    (D : V → V) (nd : base.Nodup)
    (dual : ∀ f ∈ base, ∀ v ∈ base, B (D f) v = true ↔ f = v)
    (x : V) (m : Profile V) (f : V) (hf : f ∈ base) :
    through B base D x m f = (B f x && m f) := by
  unfold through measured
  rw [unitParity base f (B (D f)) nd (dual f hf) (fun v => B v x && m v)]
  simp [hf]

theorem diagonal (B : V → V → Bool) (base : List V) (x z : V) :
    measured B base x (fun w => B w x) z = parity base (fun v => B v x && B z v) := by
  simp [measured]

private theorem parity_congr (base : List V) (u v : V → Bool) (h : ∀ w ∈ base, u w = v w) :
    parity base u = parity base v := by
  induction base with
  | nil => rfl
  | cons w ws ih =>
    change (u w ^^ parity ws u) = (v w ^^ parity ws v)
    rw [h w (by simp),ih (by intro x hx; exact h x (by simp [hx]))]

/-- A second physical call at the same first input, feeding the corrected
first return through D, gives exactly the same output at every reader. -/
theorem repeated (B : V → V → Bool) (base : List V) [DecidableEq V]
    (D : V → V) (nd : base.Nodup)
    (dual : ∀ f ∈ base, ∀ v ∈ base, B (D f) v = true ↔ f = v)
    (x : V) (m : Profile V) :
    measured B base x (through B base D x m) = measured B base x m := by
  funext z
  apply parity_congr
  intro w hw
  rw [through_bit B base D nd dual x m w hw]
  cases B w x <;> rfl

theorem symmetric (B : V → V → Bool) (sym : ∀ i j, B i j = B j i)
    (base : List V) (x y z : V) :
    measured B base x (fun w => B w y) z = measured B base z (fun w => B w x) y := by
  apply parity_congr
  intro w _
  rw [sym z w,sym y w]
  exact (by decide : ∀ a b c : Bool, (a && b && c) = (c && a && b)) _ _ _

#print axioms through_bit
#print axioms diagonal
#print axioms repeated
#print axioms symmetric
end Resident
