import Growth
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace Ledger
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {a b u v : P n}
local notation "B" => pairD D
local notation "T" => turnProfile D
local infixl:65 " +ₒ " => otherProfile
local notation "Z" => (fun _ : Fin n => false)
variable {U V N : P n → P n} {x y z : P n}
local notation "W" => Space D
local notation "K" => Fixed D

-- The initial transformations in a fibre may be arbitrary. Their common
-- observation N is either unchanged or follows one unknown turn.
def Fibre (N : P n → P n) (C : (P n → P n) → Prop) :=
  C N ∧ ∀ U, C U → Neighbor D N U

-- Collision test on supports, without reconstructing any direction bits.
def Compatible (C : (P n → P n) → Prop) :=
  ∀ U V, C U → C V → EqualSpace D U V → Rich D U → Same D U V

theorem stop (N : P n → P n) : Neighbor D N N := by
  refine ⟨Z,fun x z => ?_⟩
  have l : N x +ₒ Z = N x := by funext; simp [otherProfile]
  simp [turnProfile,l]

theorem empty_queries (e : ¬ Rich D U) : Agree D U V :=
  fun a x _ i _ _ g => False.elim (e ⟨a,_,i,mem D U x,g⟩)

include sym diag
theorem oneSide (k : Keeps D N) (step : Neighbor D N U)
    (same : EqualSpace D U N → Rich D U → Same D U N) : Agree D U N := by
  obtain ⟨a,s⟩ := step
  have l := kept D sym diag k s
  have back := reverse D sym diag s
  by_cases t : W N a
  · by_cases w : W U a
    · have e : EqualSpace D U N := fun _ => ⟨small D sym k s t _,small D sym l back w _⟩
      by_cases q : Rich D U
      · exact agreeSame D sym l (same e q)
      · exact empty_queries D q
    · exact (grow D sym l back w).2
  · exact mirror D (grow D sym k s t).2

-- Two different larger supports can meet only inside the observed support.
theorem common (k : Keeps D N) (i : Neighbor D N U) (j : Neighbor D N V)
    (m : W U x) (g : W V x) (outside : ¬ W N x) : sub D U V := by
  obtain ⟨a,s⟩ := i
  obtain ⟨b,t⟩ := j
  have fresh : ¬ W N b := fun h => outside (small D sym k t h _ g)
  have up := (extend_one D sym k t fresh).1
  intro w q
  rcases span_one D sym k s m outside _ q with h|h
  · exact up _ h
  · have e := closed D sym (kept D sym diag k t) g (up _ h)
    rwa [Activity.cancel] at e

theorem one_turn (k : Keeps D N) {C : (P n → P n) → Prop} (obs : Fibre D N C) :
    Recover D C ↔ Compatible D C := by
  have valid (U) (m : C U) : Keeps D U := by
    obtain ⟨_,s⟩ := obs.2 U m
    exact kept D sym diag k s
  rw [fibres]
  constructor
  · intro f U V i j s r
    exact (determine D sym (valid U i) (valid V j) s r).mp (f U V i j)
  · intro f U V i j
    by_cases s : EqualSpace D U V
    · by_cases r : Rich D U
      · exact agreeSame D sym (valid U i) (f U V i j s r)
      · exact empty_queries D r
    apply via D (oneSide D sym diag k (obs.2 U i) (f U N i obs.1))
      (oneSide D sym diag k (obs.2 V j) (f V N j obs.1))
    intro w a b
    apply Classical.byContradiction
    intro bad
    exact s (fun _ => ⟨common D sym diag k (obs.2 _ i) (obs.2 _ j) a b bad _,
      common D sym diag k (obs.2 _ j) (obs.2 _ i) b a bad _⟩)

-- If a mark is used to refine a fibre the new parts may not contain N.
-- Requiring that every part contain its own no-step history is essential
-- to the preceding unlabelled test. This separate result uses only the
-- precise support and equality of observations on each part.
omit diag in
theorem fixed_domain {C : (P n → P n) → Prop}
    (valid : ∀ U, C U → Keeps D U)
    (support : ∀ U V, C U → C V → EqualSpace D U V)
    (rich : ∀ U, C U → Rich D U) :
    Recover D C ↔ ∀ U V, C U → C V → Same D U V := by
  rw [fibres]
  exact ⟨fun f U V i j => (determine D sym (valid U i) (valid V j)
    (support U V i j) (rich U i)).mp (f U V i j),
    fun f U V i j => agreeSame D sym (valid U i) (f U V i j)⟩
end Ledger
#print axioms Ledger.stop
#print axioms Ledger.empty_queries
#print axioms Ledger.oneSide
#print axioms Ledger.common
#print axioms Ledger.one_turn
#print axioms Ledger.fixed_domain
