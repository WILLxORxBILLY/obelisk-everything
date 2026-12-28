import Terms
import Readings

/-! The same expression evaluated at one probe. A general two-point
test for recursion rules that respect positive-edge substitutions. -/
set_option autoImplicit false
namespace Recursive
open Term
variable {A : Type}

def asReading : Term A → ReadingsCounter.Term A
  | atom a => .atom a
  | diff x y => .compare (asReading x) (asReading y)

theorem at_probe (D : A → A → Bool) (s : Term A) (a : A) :
    pair D s (atom a) = ReadingsCounter.eval false (fun x => D x a) (asReading s) := by
  induction s with
  | atom x => rfl
  | diff x y ix iy =>
    rw [left,ix,iy,asReading,ReadingsCounter.eval,ReadingsCounter.compareBit]
    simp

/-- Every positive derived edge can be separated by *some* original
probe, even when neither endpoint is itself primitive. -/
theorem distinguish {D : A → A → Bool} (s : Sym D) (z : Diag D)
    {x y : Term A} (edge : pair D x y = true) :
    ∃ a, pair D x (atom a) ≠ pair D y (atom a) := by
  apply Classical.byContradiction
  intro bad
  have e : Same D x y := by
    intro a
    apply Classical.byContradiction
    exact fun ne => bad ⟨a,ne⟩
  have k := (complete x y).mp e y
  rw [edge,alternating s z] at k
  contradiction

theorem no_fixed_probe {D : A → A → Bool} (s : Sym D) (z : Diag D)
    {a b : A} (edge : D a b = true) (probe : A) :
    ¬∀ x y, pair D x y = true → pair D x (atom probe) ≠ pair D y (atom probe) :=
  no_cut s z edge _

end Recursive

namespace Substitution
structure Graph where
  V : Type
  E : V → V → Prop

def Into (G H : Graph) := ∃ f : G.V → H.V, ∀ x y, G.E x y → H.E (f x) (f y)
def two : Graph := ⟨Bool,fun a b => a ≠ b⟩
def Binary (G : Graph) := Into G two

theorem trans {G H K : Graph} (u : Into G H) (v : Into H K) : Into G K := by
  obtain ⟨f,hf⟩ := u
  obtain ⟨g,hg⟩ := v
  exact ⟨fun x => g (f x),fun x y e => hg _ _ (hf x y e)⟩

theorem include_edge {G : Graph} {x y : G.V} (e : G.E x y) (r : G.E y x) : Into two G := by
  refine ⟨fun b : Bool => if b then y else x, ?_⟩
  intro a b ne
  change a ≠ b at ne
  cases a <;> cases b
  · exact (ne rfl).elim
  · exact e
  · exact r
  · exact (ne rfl).elim

/-- This property of a construction must be checked. It is not a
consequence of symmetry under bijective renaming. -/
def Respects (F : Graph → Graph) := ∀ G H, Into G H → Into (F G) (F H)

theorem test (F : Graph → Graph) (h : Respects F)
    {G : Graph} (bin : Binary G) {x y : G.V} (e : G.E x y) (r : G.E y x) :
    Binary (F G) ↔ Binary (F two) :=
  ⟨fun t => trans (h _ _ (include_edge e r)) t,fun t => trans (h _ _ bin) t⟩

def iterate (F : Graph → Graph) (G : Graph) : Nat → Graph
  | 0 => G
  | n + 1 => F (iterate F G n)

theorem no_delayed_break (F : Graph → Graph) (h : Respects F)
    (once : Binary (F two)) {G : Graph} (bin : Binary G) (n : Nat) :
    Binary (iterate F G n) := by
  induction n with
  | zero => exact bin
  | succ n ih => exact trans (h _ two ih) once
end Substitution
#print axioms Recursive.at_probe
#print axioms Recursive.distinguish
#print axioms Recursive.no_fixed_probe
#print axioms Substitution.test
#print axioms Substitution.no_delayed_break
