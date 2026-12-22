import Reality
namespace Mediation
open Reality Obelisk
set_option autoImplicit false
variable {X M : Type}

-- The target E is symmetric. A supported edge sits in a triangle whose other
-- two edges are themselves supported by that same triangle.
theorem legs (E : Rel X) (s : ∀ x y, E x y → E y x)
    {a b z : X} (ab : E a b) (az : E a z) (bz : E b z) :
    ordinary E a z ∧ ordinary E b z :=
  ⟨⟨az,b,ab,s _ _ bz⟩,⟨bz,a,s _ _ ab,s _ _ az⟩⟩

theorem stable (E : Rel X) (s : ∀ x y, E x y → E y x) :
    ordinary (ordinary E) = ordinary E := by
  funext a b
  apply propext
  constructor
  · exact fun h => h.1
  · rintro ⟨ab,z,az,bz⟩
    exact ⟨⟨ab,z,az,bz⟩,z,legs E s ab az bz⟩

-- Finite derivation by either a direct encounter or two prior links to a mediator.
inductive Built (E seed : Rel X) : X → X → Prop where
  | direct {a b} : E a b → seed a b → Built E seed a b
  | mediated {a b z} : E a b → Built E seed a z → Built E seed b z → Built E seed a b

variable {E seed : Rel X}
theorem allowed {a b : X} (h : Built E seed a b) : E a b := by
  cases h with
  | direct ab _ => exact ab
  | mediated ab _ _ => exact ab

theorem no_start {a b : X} (h : Built E seed a b) : ∃ x y, seed x y := by
  induction h with
  | direct _ d => exact ⟨_,_,d⟩
  | mediated _ _ _ l _ => exact l

theorem forced {a b : X} (h : Built E seed a b) (p : special E a b) : seed a b := by
  cases h with
  | direct _ d => exact d
  | mediated _ l r => exact False.elim (p.2 ⟨_,allowed l,allowed r⟩)

-- If the endpoints of every allowed seed have the same label, no finite
-- derivation can introduce an edge between different labels.
theorem cuts (f : X → M) (d : ∀ a b, E a b → seed a b → f a = f b)
    {a b : X} (h : Built E seed a b) : f a = f b := by
  induction h with
  | direct p q => exact d _ _ p q
  | mediated _ _ _ l r => exact l.trans r.symm

-- A stronger cut bound: nontriangle seeds are useless for triangle edges.
theorem core_cuts (s : ∀ x y, E x y → E y x)
    (f : X → M) (d : ∀ a b, ordinary E a b → seed a b → f a = f b)
    {a b : X} (h : Built E seed a b) : ordinary E a b → f a = f b := by
  induction h with
  | direct _ q => exact fun p => d _ _ p q
  | mediated ab l r ih jh =>
    have k := legs E s ab (allowed l) (allowed r)
    exact fun _ => (ih k.1).trans (jh k.2).symm

-- Any supported edge can be left until last. Delete both orientations.
def excludePair (a b : X) (x y : X) := ¬ ((x = a ∧ y = b) ∨ (x = b ∧ y = a))

theorem optional (silent : ∀ x, ¬ E x x) {a b : X} (p : ordinary E a b) :
    Built E (excludePair a b) a b := by
  obtain ⟨ab,z,az,bz⟩ := p
  have za : z ≠ a := fun h => silent a (h ▸ az)
  have zb : z ≠ b := fun h => silent b (h ▸ bz)
  exact .mediated ab (.direct az (by simp [excludePair,za,zb])) (.direct bz (by simp [excludePair,za,zb]))

-- For a specified supported edge the same final E allows either direct or
-- mediated provenance. In these two histories the Boolean names the first cause.
def mode (a b : X) (i : Bool) : Rel X := if i then fun _ _ => True else excludePair a b

theorem alternatives (silent : ∀ x, ¬ E x x) {a b : X} (p : ordinary E a b) (i : Bool) :
    Built E (mode a b i) a b ∧ (mode a b i a b ↔ i = true) := by
  cases i
  · exact ⟨optional silent p,by simp [mode,excludePair]⟩
  · exact ⟨.direct p.1 trivial,by simp [mode]⟩

theorem provenance (E : Rel X) (a b : X) (m : Bool → M) :
    Recovers (fun i => (E,m i)) (fun i => mode a b i a b) ↔ m false ≠ m true := by
  rw [Recovers,recovery_iff_constant_on_fibres]
  constructor
  · intro h eq
    have k := h false true (Prod.ext rfl eq)
    simp [mode,excludePair] at k
  · intro sep i j eq
    have h := (recovery_iff_constant_on_fibres _ _).mp ((Reality.static E m).mpr sep) i j eq
    change i = j at h
    rw [h]
end Mediation
#print axioms Mediation.stable
#print axioms Mediation.no_start
#print axioms Mediation.forced
#print axioms Mediation.cuts
#print axioms Mediation.core_cuts
#print axioms Mediation.optional
#print axioms Mediation.alternatives
#print axioms Mediation.provenance
