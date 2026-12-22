import Obelisk
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Basic
namespace Register
abbrev Idx := Bool × Bool
abbrev Mat := Idx → Idx → Int
def id4 (x y : Idx) : Int := if x = y then 1 else 0
def sign (s t b : Bool) : Int := if t && (s != b) then -1 else 1
-- A is sqrt(2) times the branch. R is four times the joint state.
def A (s j : Bool) (x y : Idx) : Int :=
  if (y.1 == j) && (x.2 == y.2) then sign s x.1 x.2 else 0
def R (s : Bool) (x y : Idx) : Int :=
  if x.2 == y.2 then sign s x.1 x.2 * sign s y.1 y.2 else 0
def tr (a : Mat) (x y : Idx) : Int := a y x
def mm (a b : Mat) (x y : Idx) : Int :=
  a x (false,false)*b (false,false) y + a x (false,true)*b (false,true) y +
  a x (true,false)*b (true,false) y + a x (true,true)*b (true,true) y
def step (s j : Bool) (a : Mat) : Mat := mm (mm (A s j) a) (tr (A s j))

theorem effect : ∀ s j : Bool, ∀ x y : Idx,
    mm (tr (A s j)) (A s j) x y = if x = y ∧ x.1 = j then 2 else 0 := by decide
theorem complete : ∀ s : Bool, ∀ x y : Idx,
    mm (tr (A s false)) (A s false) x y + mm (tr (A s true)) (A s true) x y =
      2 * id4 x y := by decide
theorem first : ∀ s j : Bool, ∀ x y : Idx, step s j id4 x y = R s x y := by decide
theorem again : ∀ s j : Bool, ∀ x y : Idx, step s j (R s) x y = R s x y := by decide
theorem projector : ∀ s : Bool, ∀ x y : Idx, mm (R s) (R s) x y = 2*R s x y := by decide
theorem orthogonal : ∀ x y : Idx, mm (R false) (R true) x y = 0 := by decide
theorem complementary : ∀ x y : Idx, R false x y + R true x y = 2 * id4 x y := by decide
theorem margins : ∀ s i k : Bool,
    (R s (i,false) (k,false) + R s (i,true) (k,true) = if i = k then 2 else 0) ∧
    (R s (false,i) (false,k) + R s (true,i) (true,k) = if i = k then 2 else 0) := by decide

def run (s : Bool) : List Bool → Mat
  | [] => id4
  | j :: rest => step s j (run s rest)

theorem allReports (s j : Bool) (rest : List Bool) : run s (j::rest) = R s := by
  induction rest generalizing j with
  | nil => exact funext (fun x => funext (first s j x))
  | cons a l ih =>
    rw [run, ih a]
    exact funext (fun x => funext (again s j x))
end Register
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Register.effect
#print axioms Register.complete
#print axioms Register.first
#print axioms Register.again
#print axioms Register.projector
#print axioms Register.orthogonal
#print axioms Register.complementary
#print axioms Register.margins
#print axioms Register.allReports
