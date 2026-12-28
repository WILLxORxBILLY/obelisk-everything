import Partner
import ObeliskV6.Bridges.DistinctionGroup

/-!
Every fixed-point-free involution J gives an action on ordered pairs of ports.
Its two generators commute up to reversing both entries. A finite version
on the named frame realizes both of the repository's exchanges.
-/
namespace Obelisk.Paired
open Function
variable {P : Type} (j : P → P)

def X (u : P × P) : P × P := (u.2,u.1)
def Z (u : P × P) : P × P := (u.1,j u.2)
def C (u : P × P) : P × P := (j u.1,j u.2)
def R (u : P × P) : P × P := X (Z j u)

theorem calculus (inv : Involutive j) (u : P × P) :
    X (X u) = u ∧ Z j (Z j u) = u ∧
    X (Z j u) = C j (Z j (X u)) ∧
    R j (R j u) = C j u ∧ R j (R j (R j (R j u))) = u := by
  simp [X,Z,C,R,inv _]

theorem order_four (inv : Involutive j) (free : ∀ x, j x ≠ x) (u : P × P) :
    R j (R j u) ≠ u ∧ R j (R j (R j (R j u))) = u := by
  exact ⟨fun h => free u.1 (congrArg Prod.fst h),(calculus j inv u).2.2.2.2⟩

open Obelisk.One
theorem from_axiom {H : Op P} (h : Axiom H) {a b t : P}
    (ab : a ≠ b) (at' : a ≠ t) (bt : b ≠ t) (u : P × P) :
    let k := J H a b t
    X (Z k u) = C k (Z k (X u)) ∧ R k (R k u) ≠ u ∧ R k (R k (R k (R k u))) = u :=
  ⟨(calculus _ (h.square a b t) u).2.2.1,
   order_four _ (h.square a b t) (h.no_fixed ab at' bt) u⟩

open ObeliskV6.Bridges.DistinctionGroup (Name onIs onBoth)

/-- On a paired set {x,Jx}, the three nonempty subsets are a single
endpoint, its partner, and the entire pair. Reversal fixes the entire pair. -/
inductive Mark
| here | there | pair
deriving DecidableEq

def rev : Mark → Mark
  | .here => .there
  | .there => .here
  | .pair => .pair

def read : Mark × Mark → Option Name
  | (.pair, .pair) => none
  | (.pair, _) => some .isNot
  | (_, .pair) => some .is
  | (.here,.here) | (.there,.there) => some .both
  | _ => some .neither

theorem frame (u : Mark × Mark) :
    read (X u) = (read u).map onIs ∧
    read (Z rev u) = (read u).map onBoth ∧
    read (C rev u) = read u ∧
    (read u ≠ none → R rev (R rev u) ≠ u ∧ R rev (R rev (R rev (R rev u))) = u) := by
  rcases u with ⟨x,y⟩; cases x <;> cases y <;> decide

theorem fibres (u v : Mark × Mark) :
    read u = read v ↔ u = v ∨ C rev u = v := by
  rcases u with ⟨x,y⟩; rcases v with ⟨p,q⟩
  cases x <;> cases y <;> cases p <;> cases q <;> decide

theorem covers (n : Name) : ∃ u, read u = some n := by
  cases n with
  | is => exact ⟨(.here,.pair),rfl⟩
  | isNot => exact ⟨(.pair,.here),rfl⟩
  | both => exact ⟨(.here,.here),rfl⟩
  | neither => exact ⟨(.here,.there),rfl⟩

/-- Any realization with a visible half-turn downstairs and a free
half-turn squared upstairs requires distinct states over each name. -/
theorem minimal {A : Type} (report : A → Name) (r : A → A)
    (onto : Surjective report) (acts : ∀ u, report (r u) = onIs (onBoth (report u)))
    (free : ∀ u, r (r u) ≠ u) (n : Name) :
    ∃ u v, u ≠ v ∧ report u = n ∧ report v = n := by
  obtain ⟨u,e⟩ := onto n
  refine ⟨u,r (r u),(free u).symm,e,?_⟩
  rw [acts,acts,e]
  cases n <;> rfl

end Obelisk.Paired
#print axioms Obelisk.Paired.from_axiom
#print axioms Obelisk.Paired.frame
#print axioms Obelisk.Paired.fibres
#print axioms Obelisk.Paired.minimal
