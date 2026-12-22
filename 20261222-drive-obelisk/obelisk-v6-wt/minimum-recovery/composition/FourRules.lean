import Rules

/-!
All four Boolean rules are compared by inequality. The only obligation on
a report of an ordered pair is that two reports sharing the middle argument
suffice to decide equality of the outside arguments. In particular we do
not require the report itself as output, a group action or symmetric inputs.
-/
namespace StaticComposition
open ObeliskV6.Cocycles.Z2xZ2
open ObeliskV6.Bridges.DistinctionGroup (Name toG)
open Otherness.Rules (nameOf code_inverse name_inverse)

abbrev Rule := Bool × Bool
variable {V : Type} {R : Rule → Rule → V}

def Sufficient (R : Rule → Rule → V) : Prop :=
  ∃ read : V → V → Prop, ∀ x y z, read (R x y) (R y z) ↔ x ≠ z

/-- A permutation may permute the report values. It must respect all ties. -/
def RespectsNames (R : Rule → Rule → V) : Prop :=
  ∀ (e : Equiv.Perm Rule) a b c d, R a b = R c d → R (e a) (e b) = R (e c) (e d)

/-- Four distinct reports are necessary, even for an oriented report. -/
theorem row (h : Sufficient R) (a : Rule) : Function.Injective (R a) := by
  obtain ⟨read,k⟩ := h
  intro b c e
  by_contra ne
  have wrong := (k b a c).mpr ne
  rw [←e] at wrong
  exact (k b a b).mp wrong rfl

theorem col (h : Sufficient R) (b : Rule) : Function.Injective (fun a => R a b) := by
  obtain ⟨read,k⟩ := h
  intro a c e
  by_contra ne
  have wrong := (k a b c).mpr ne
  change R a b = R c b at e
  rw [e] at wrong
  exact (k c b c).mp wrong rfl

/-- Coordinates for equality and the three unordered pairings. -/
def report (a b : Rule) : G := add a b

theorem compose (a b c : Rule) : add (report a b) (report b c) = report a c := by
  rcases a with ⟨_|_,_|_⟩ <;> rcases b with ⟨_|_,_|_⟩ <;> rcases c with ⟨_|_,_|_⟩ <;> rfl

theorem detects (a b : Rule) : report a b = zero ↔ a = b := by
  rcases a with ⟨_|_,_|_⟩ <;> rcases b with ⟨_|_,_|_⟩ <;> decide

theorem enough : Sufficient report := by
  refine ⟨fun p q => add p q ≠ zero, fun x y z => ?_⟩
  simp only [compose,ne_eq,detects]

def samePairing (a b c d : Rule) : Prop :=
  (a = b ∧ c = d) ∨ (a = c ∧ b = d) ∨ (a = d ∧ b = c) ∨
  (a ≠ b ∧ c ≠ d ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d)

theorem pairings (a b c d : Rule) : report a b = report c d ↔ samePairing a b c d := by
  unfold samePairing
  revert a b c d
  simp only [Rule,Prod.forall]
  decide +kernel

theorem anonymous : RespectsNames report := by
  intro e a b c d eq
  rw [pairings] at eq ⊢
  simpa only [samePairing,ne_eq,e.injective.eq_iff] using eq

/-- One endpoint occurs only once and there is a spare name. -/
def loose (a b c d : Rule) : Prop :=
  d ≠ a ∧ d ≠ b ∧ d ≠ c ∧ ∃ t : Rule, t ≠ a ∧ t ≠ b ∧ t ≠ c ∧ t ≠ d

set_option synthInstance.maxSize 5000 in
set_option maxHeartbeats 2500000 in
theorem obstruction (a b c d : Rule) (ne : report a b ≠ report c d) :
    loose a b c d ∨ loose a b d c ∨ loose c d a b ∨ loose c d b a := by
  unfold loose
  revert a b c d
  simp only [Rule,Prod.forall,Prod.exists]
  decide +kernel

theorem rigid (h : Sufficient R) (n : RespectsNames R)
    {a b c d : Rule} (eq : R a b = R c d) : ¬loose a b c d ∧ ¬loose a b d c := by
  have fix (e : Equiv.Perm Rule) (ha : e a = a) (hb : e b = b) :
      e c = c ↔ e d = d := by
    have q := n e a b c d eq
    rw [ha,hb,eq] at q
    constructor
    · intro hc
      rw [hc] at q
      exact (row h c q).symm
    · intro hd
      rw [hd] at q
      exact (col h d q).symm
  constructor
  · rintro ⟨da,db,dc,t,ta,tb,tc,td⟩
    have q := (fix (Equiv.swap d t) (Equiv.swap_apply_of_ne_of_ne da.symm ta.symm)
      (Equiv.swap_apply_of_ne_of_ne db.symm tb.symm)).mp
      (Equiv.swap_apply_of_ne_of_ne dc.symm tc.symm)
    rw [Equiv.swap_apply_left] at q
    exact td q
  · rintro ⟨ca,cb,cd,t,ta,tb,td,tc⟩
    have q := (fix (Equiv.swap c t) (Equiv.swap_apply_of_ne_of_ne ca.symm ta.symm)
      (Equiv.swap_apply_of_ne_of_ne cb.symm tb.symm)).mpr
      (Equiv.swap_apply_of_ne_of_ne cd.symm td.symm)
    rw [Equiv.swap_apply_left] at q
    exact tc q

theorem coarsest (h : Sufficient R) (n : RespectsNames R)
    {a b c d : Rule} (eq : R a b = R c d) : report a b = report c d := by
  by_contra ne
  rcases obstruction a b c d ne with w|w|w|w
  · exact (rigid h n eq).1 w
  · exact (rigid h n eq).2 w
  · exact (rigid h n eq.symm).1 w
  · exact (rigid h n eq.symm).2 w

theorem all_inputs (p q : G) : ∃ a b c, report a b = p ∧ report b c = q := by
  refine ⟨p,zero,q,?_⟩
  rcases p with ⟨_|_,_|_⟩ <;> rcases q with ⟨_|_,_|_⟩ <;> decide

theorem unique_join {f : G → G → G}
    (h : ∀ x y z, f (report x y) (report y z) = report x z) : f = add := by
  funext p q
  obtain ⟨x,y,z,rfl,rfl⟩ := all_inputs p q
  exact (h x y z).trans (compose x y z).symm

theorem actual_names (a b : Name) :
    nameOf (toG a) = a ∧ nameOf (toG b) = b ∧
    toG (nameOf (report (toG a) (toG b))) = add (toG a) (toG b) :=
  ⟨name_inverse a, name_inverse b, code_inverse _⟩

end StaticComposition
#print axioms Otherness.Rules.exactly_four
#print axioms StaticComposition.row
#print axioms StaticComposition.col
#print axioms StaticComposition.pairings
#print axioms StaticComposition.enough
#print axioms StaticComposition.anonymous
#print axioms StaticComposition.coarsest
#print axioms StaticComposition.compose
#print axioms StaticComposition.unique_join
#print axioms StaticComposition.actual_names
