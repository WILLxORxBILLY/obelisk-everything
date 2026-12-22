import CellOffers

/-! The geometry is on a fixed meridian. Crossing is required to keep
the two setpoints as an unordered pair and to change field. No choice
of topological label enters these statements. -/
namespace Cross
open Obelisk Contact
abbrev Point := Pt Rat Unit
def reverse (p : Point) : Point := ofPair (pairY p) (pairX p) ()
def paired (p q : Point) :=
  (pairX p = pairX q ∧ pairY p = pairY q) ∨
  (pairX p = pairY q ∧ pairY p = pairX q)

theorem coordinates (p : Point) :
    pairX (reverse p) = pairY p ∧ pairY (reverse p) = pairX p ∧
    reverse (reverse p) = p := by
  obtain ⟨a,b,_⟩ := pair_ofPair (pairY p) (pairX p) ()
  refine ⟨a,b,?_⟩
  unfold reverse at *
  rw [a,b]
  exact ofPair_pair p

theorem exclusive (p : Point) (x : IsCell p) : ¬ InStrictInterior p := by
  intro y
  have k := x.1
  simp only [IsExteriorSite,InStrictInterior] at k y
  grind

theorem unique (p q : Point) (a : IsCell p) (b : InStrictInterior q) :
    paired p q ↔ q = reverse p := by
  constructor
  · rintro (h|h)
    · have e := pair_injective p q h.1 h.2 rfl
      exact (exclusive p a (e ▸ b)).elim
    · exact pair_injective q (reverse p) (h.2.symm.trans (coordinates p).1.symm)
        (h.1.symm.trans (coordinates p).2.1.symm) rfl
  · rintro rfl
    exact Or.inr ⟨(coordinates p).2.1.symm,(coordinates p).1.symm⟩

variable (w : Window)
def field (s : Bool) : Point := if s then ofPair w.b w.a () else cell w
def foot (r : Bool) : Point := if r then high w else low w

theorem sides :
    IsCell (field w false) ∧ ¬ InStrictInterior (field w false) ∧
    InStrictInterior (field w true) ∧ ¬ IsCell (field w true) ∧
    field w true ≠ field w false := by
  obtain ⟨c,_,_,_,_,q,n⟩ := sites w
  exact ⟨c,exclusive _ c,q,n,fun e => n (e.symm ▸ c : IsCell (field w true))⟩

theorem paths (s : Bool) :
    reverse (field w s) = field w (!s) ∧
    radialSetpoint (field w s) = foot w s ∧ verticalSetpoint (field w s) = foot w (!s) ∧
    (∀ r, radialSetpoint (foot w r) = foot w r ∧ verticalSetpoint (foot w r) = foot w r) := by
  cases s <;> simp only [field,foot,Bool.not_true,Bool.not_false,ite_true,Bool.false_eq_true,
    ite_false,reverse,cell,low,high,(pair_ofPair ..).1,(pair_ofPair ..).2.1,
    (setpoints_ofPair ..).1,(setpoints_ofPair ..).2] <;>
    exact ⟨trivial,trivial,trivial,by intro r; cases r <;> simp [setpoints_ofPair]⟩

/-- A crossing through either foot is a projection followed by an inverse
relation. The other point is uniquely determined by the unordered pair. -/
def reaches (p q : Point) := radialSetpoint p = q ∨ verticalSetpoint p = q
theorem via (s r : Bool) :
    reaches (field w s) (foot w r) ∧ reaches (field w (!s)) (foot w r) := by
  have h (d : Bool) : reaches (field w d) (foot w r) := by
    rw [reaches,(paths w d).2.1,(paths w d).2.2.1]
    cases d <;> cases r <;> simp
  exact ⟨h s,h (!s)⟩

def walk (s : Bool) : List Bool → Bool
  | [] => s
  | _ :: rest => walk (!s) rest

theorem bare (s : Bool) (u v : List Bool) :
    walk s (u ++ v) = walk (walk s u) v ∧
    walk s u = (if u.length % 2 = 0 then s else !s) := by
  induction u generalizing s with
  | nil => simp [walk]
  | cons a u ih =>
    simp only [List.cons_append,walk,List.length_cons,(ih (!s)).1,(ih (!s)).2]
    split <;> split <;> simp_all <;> omega
end Cross
#print axioms Cross.coordinates
#print axioms Cross.exclusive
#print axioms Cross.unique
#print axioms Cross.sides
#print axioms Cross.paths
#print axioms Cross.via
#print axioms Cross.bare
