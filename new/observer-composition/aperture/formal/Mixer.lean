import Std
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 2400000
namespace CleanMixer

-- Nonzero plane projection has three values. Tail records which two radical
-- directions actually occur, in a fixed order. No quotient identification.
inductive C | z | d | t deriving DecidableEq, Repr
open C
def num : C → Nat | z => 0 | d => 1 | t => 2
def col (n : Nat) : C := match n % 3 with | 0 => z | 1 => d | _ => t
def third : C → C → C
| z,d | d,z => t
| d,t | t,d => z
| z,t | t,z => d
| a,_ => a
theorem affine (a b : C) : third a b = col (2*(num a + num b)) := by
 cases a <;> cases b <;> decide

abbrev Rail := C × Bool × Bool
abbrev Pair := Rail × Rail
def act (a x : Rail) : Rail :=
 if a.1 = x.1 then x else (third a.1 x.1, a.2.1 ^^ x.2.1, a.2.2 ^^ x.2.2)
inductive Gate | A | B | Cg | D | X | Y
open Gate
def run (p : Pair) : Gate → Pair
| A => (act (z,false,false) p.1,p.2)
| B => (act (d,false,false) p.1,p.2)
| Cg => (p.1,act (z,false,false) p.2)
| D => (p.1,act (d,false,false) p.2)
| X => (act p.2 p.1,p.2)
| Y => (p.1,act p.1 p.2)
def enc (x y : C) : Pair := ((x,true,false),(y,false,true))
def mix : List Gate := [X,B,A,X,A,D,X,A,Y,A,B,Y,B,A,Y,A]
def path (p : Pair) (w : List Gate) := w.foldl run p
theorem clean (x y : C) :
 path (enc x y) mix = enc (col (num x + num y)) (col (num x + 2*num y)) := by
 cases x <;> cases y <;> decide
theorem visible_shorter :
 (path (enc z d) [A,Y,A,X]).1.1 = d ∧
 (path (enc z d) [A,Y,A,X]).2.1 = t ∧ path (enc z d) [A,Y,A,X] ≠ enc d t := by decide
theorem phase_swap (x y : C) :
 path (run (path (enc x y) mix) Cg) mix.reverse = enc y x := by
 cases x <;> cases y <;> decide
theorem unchanged (x y : C) :
 path (path (enc x y) mix) mix.reverse = enc x y := by
 cases x <;> cases y <;> decide

-- Gram entries uv, zu, zv and the incoming comparisons yu, yv, yz.
-- Coefficients count the three changes to the recipient Y in characteristic 2.
inductive Letter | u | v | base
open Letter
abbrev Delta := Bool × Bool × Bool
def update (uv zu zv yu yv yz : Bool) (w : Delta) : Letter → Delta
| u => (w.1 ^^ yu ^^ (w.2.1 && uv) ^^ (w.2.2 && zu),w.2.1,w.2.2)
| v => (w.1,w.2.1 ^^ yv ^^ (w.1 && uv) ^^ (w.2.2 && zv),w.2.2)
| base => (w.1,w.2.1,w.2.2 ^^ yz ^^ (w.1 && zu) ^^ (w.2.1 && zv))
def ten (uv zu zv yu yv yz : Bool) :=
 [v,u,base,v,u,v,u,base,v,u].foldl (update uv zu zv yu yv yz) (false,false,false)
theorem gate (uv zu zv yu yv yz : Bool) :
 (uv = true → (zu || zv) = true ∧ ((zu && yv) ^^ (zv && yu)) = false) →
 ten uv zu zv yu yv yz = (false,false,uv && yz) := by
 cases uv <;> cases zu <;> cases zv <;> cases yu <;> cases yv <;> cases yz <;> decide
#print axioms affine
#print axioms clean
#print axioms visible_shorter
#print axioms phase_swap
#print axioms unchanged
#print axioms gate
end CleanMixer
