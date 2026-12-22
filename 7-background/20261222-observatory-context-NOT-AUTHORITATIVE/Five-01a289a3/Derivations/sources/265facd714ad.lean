import LiveOrbits

/-! Include all four choices of routing for a pair of productive
devices with different responses. A crossed output preserves the
orientation of the participant pair. An uncrossed output reverses it.
Derive what is knowable in every case. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096
open Privilege
variable {m : Return.Machine} {x y : Point} {s i j k : Label} {b d : Bool}

variable {g : Moves} {u v : Full}

abbrev Routing := Bool → Bool
def flipBit (w : Routing) (c d : Bool) := if w d then c else !c
def route (w : Routing) (g : Moves) (d : Bool) (u : Full) : Full :=
  ((push g d u).1,flipBit w u.2 d)

theorem routed_pair : ∀ (i : Label) c d (w : Routing),
    pair (answer i c d) (flipBit w c d) =
      if w d then (write i c d).swap else write i c d := by
  intro i c d w
  unfold flipBit
  rw [transition]
  cases w d <;> simp [reverse_pair]

inductive Routed (w : Routing) (g : Moves) (u : Full) : Full → Prop where
  | start : Routed w g u u
  | next {v : Full} (p : Routed w g u v) (d : Bool) : Routed w g u (route w g d v)

def straight : Routing := fun _ => false
def crossed : Routing := fun _ => true
def Mixed (w : Routing) := w false ≠ w true

theorem routes (w : Routing) : w = straight ∨ w = crossed ∨ Mixed w := by
  by_cases h : Mixed w
  · exact .inr (.inr h)
  have l : w false = w true := Classical.byContradiction h
  cases e : w false
  · exact .inl (funext fun d => by cases d; exact e; exact l.symm.trans e)
  · exact .inr (.inl (funext fun d => by cases d; exact e; exact l.symm.trans e))

theorem strict_route : Routed straight g u v ↔ Reach g u v := by
  constructor
  · intro h
    induction h with
    | start => exact .start
    | next _ d ih => exact .next ih d
  · intro h
    induction h with
    | start => exact .start
    | next _ d ih => exact .next ih d

theorem constant_route (h : Routed crossed g u v) : u.2 = v.2 := by
  induction h with
  | start => rfl
  | next _ _ ih => exact ih

theorem any_path (w : Routing) (g : Moves) (x : Point) (b : Bool) (h : Hist s) :
    ∃ c, Routed w g (origin g x s b) (edge g x h,c) := by
  rcases h with ⟨i,t,p⟩
  induction p with
  | beginAt => exact ⟨b,.start⟩
  | @append i t p j n ih =>
    obtain ⟨c,q⟩ := ih
    obtain ⟨d,rfl⟩ := (options i c j).mpr n
    exact ⟨_,.next q d⟩

theorem routed_covers (w : Routing) (r : Reuse m x) (u : Full) (e : Point × Label) :
    ∃ c, Routed w (moves m) u (e,c) := by
  obtain ⟨y,s,b,p,rfl⟩ := reset r u
  obtain ⟨h,l⟩ := all_edges (abc p) s e.1 e.2
  obtain ⟨c,a⟩ := any_path w (moves m) y b h
  exact ⟨c,by rw [← Prod.eta e,← l]; exact a⟩

-- For mixed routing a penultimate label fixes the final orientation
-- independently of the orientation on arrival at that label.
theorem penultimate (w : Routing) (a : Mixed w) (i : Label) (b : Bool) :
    ∃ j, ∀ c, ∃ d, answer j c d = i ∧ flipBit w c d = b := by
  have e : w = (fun d => d) ∨ w = (fun d => !d) := by
    unfold Mixed at a
    cases l : w false <;> cases h : w true
    · exact False.elim (a (l.trans h.symm))
    · exact .inl (funext fun d => by cases d; exact l; exact h)
    · exact .inr (funext fun d => by cases d; exact l; exact h)
    · exact False.elim (a (l.trans h.symm))
  rcases e with rfl|rfl <;> revert i b <;> decide +kernel

theorem mixed_full (w : Routing) (a : Mixed w) (r : Reuse m x) (u v : Full) :
    Routed w (moves m) u v := by
  rcases v with ⟨⟨z,i⟩,b⟩
  obtain ⟨n,l⟩ := periodic (moves m i) ((abc r).cancel i) z
  let y := power (moves m i) z n
  obtain ⟨j,p⟩ := penultimate w a i b
  obtain ⟨c,q⟩ := routed_covers w r u (y,j)
  obtain ⟨d,e,h⟩ := p c
  have t := Routed.next q d
  change Routed _ _ _ ((moves m (answer j c d) y,answer j c d),flipBit w c d) at t
  rw [e,h,show moves m i y = z from l] at t
  exact t

-- A single field request on a single observed write, with arbitrary
-- legal past in the orbit. The test is independent of source and edge.
def Determines (w : Routing) (g : Moves) (u : Full) (e : Point × Label) (d : Bool) :=
  ∀ b c, Routed w g u (e,b) → Routed w g u (e,c) → answer e.2 b d = answer e.2 c d

theorem routing_test (w : Routing) (r : Reuse m x) (u : Full) (e : Point × Label) (d : Bool) :
    Determines w (moves m) u e d ↔ w = crossed ∨ (w = straight ∧ m.Regular) := by
  have impossible (q : ∀ v, Routed w (moves m) u v) (h : Determines w (moves m) u e d) :=
    Bool.false_ne_true ((unique_color e.2 false true d).mp (h _ _ (q _) (q _)))
  constructor
  · intro h
    rcases routes w with p|p|p
    · subst w
      exact .inr ⟨rfl,Classical.byContradiction fun bad =>
        impossible (fun v => strict_route.mpr (transitive r bad u v)) h⟩
    · exact .inl p
    · exact False.elim (impossible (mixed_full w p r u) h)
  · rintro (rfl|⟨rfl,a⟩) b c l k <;> apply (unique_color _ _ _ _).mpr
    · exact (constant_route l).symm.trans (constant_route k)
    · exact unique_lift r a u e b c (strict_route.mp l) (strict_route.mp k)

def returnsLabel (w : Routing) (d : Bool) (i : Label) (b : Bool) :=
  answer (answer i b d) (flipBit w b d) d = i

theorem local_test (w : Routing) (d : Bool) (i : Label) (b : Bool) :
    returnsLabel w d i b ↔ w d = false := by
  unfold returnsLabel flipBit
  generalize w d = c
  revert d i b c; decide +kernel

theorem single_overlap (w : Routing) (d : Bool) (i : Label) (b : Bool) :
    let q := pair (answer i b d) (flipBit w b d)
    (q.1 = (pair i b).1 ∨ q.2 = (pair i b).2) ↔ w d = false := by
  unfold flipBit
  generalize w d = c
  revert d i b c; decide +kernel

#print axioms routed_pair
#print axioms routes
#print axioms strict_route
#print axioms constant_route
#print axioms any_path
#print axioms routed_covers
#print axioms penultimate
#print axioms mixed_full
#print axioms routing_test
#print axioms local_test
#print axioms single_overlap
end TwistStudy.Memory.React.Formation.Handoff
