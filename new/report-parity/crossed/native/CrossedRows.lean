import CrossedCert

/- Read the archived dictionary directly on the exported plane. -/
namespace CrossedRows
open Cert_Crossed ObeliskDictionary
set_option autoImplicit false

abbrev P := Fin 2 → Bool
abbrev B := pairD modelD
abbrev T := turnProfile modelD

def bits (p : P) := [p 0, p 1]

theorem plane : case_starts.map bits =
    [[false,false],[true,false],[false,true],[true,true]] := by decide +kernel

def trials := case_starts.flatMap fun x =>
  case_starts.flatMap fun y => case_starts.map fun a => (x,y,a)

def comparisons (x y a : P) := (B y x, B a (T y x))
def parity (r : Bool × Bool) := r.1 ^^ r.2
def anyHit (r : Bool × Bool) := r.1 || r.2

def gap (t : P × P × P) :=
  let (x,y,a) := t
  parity (comparisons x y a) ^^ parity (comparisons x a (T a y))

theorem census :
    trials.length = 64 ∧
    (trials.filter gap).length = 12 ∧
    (trials.all fun t =>
      let (x,y,a) := t
      bits (T a (T y x)) == bits (T (T a y) (T a x)) &&
      gap t == (B y x && B a y) &&
      anyHit (comparisons x y a) == anyHit (comparisons x a (T a y))) = true := by
  decide +kernel

theorem sameSuffix :
    case_finalAtZ.map bits = [[true,false],[true,false]] ∧
    read_mark = [0,1] ∧ read_shown = [0,0] ∧
    case_extended.map bits = [[true,true],[true,true]] ∧
    read_markPlus = [1,0] ∧ read_shownPlus = [1,0] := by decide +kernel

#print axioms plane
#print axioms census
#print axioms sameSuffix
end CrossedRows
