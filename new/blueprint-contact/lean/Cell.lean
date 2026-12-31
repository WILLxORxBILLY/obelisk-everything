import Init
namespace Cell
set_option autoImplicit false
-- The unknown component lies on a single line after the mixed turn.
-- While reading the mark its self-pairing is zero. Third bit is its tag.
structure Z where
  i : Bool
  j : Bool
  r : Bool
deriving DecidableEq

def turn (a x : Z) : Z :=
  let b := (a.i && x.j) ^^ (a.j && x.i)
  ⟨x.i ^^ (b && a.i), x.j ^^ (b && a.j), x.r ^^ (b && a.r)⟩
def one : Z := ⟨true,false,false⟩
def three : Z := ⟨true,true,false⟩
def bit (b : Bool) : Z := ⟨!b,b,false⟩
def mark (b : Bool) : Z := ⟨false,b,true⟩
def write (w : Z) := turn three (turn w (turn three (turn w one)))

theorem install (b : Bool) : write (mark b) = bit b := by cases b <;> decide
theorem write_back (b : Bool) :
    turn (mark b) (turn three (turn (mark b) (turn three (bit b)))) = one := by
  cases b <;> decide
theorem late (b : Bool) : turn three (bit b) = bit (!b) := by cases b <;> decide

-- Every coordinate of the borrowed recipient is restored on the second query.
theorem borrow (b x y : Bool) : ((x ^^ (b && y)) ^^ (b && y)) = x := by
  cases b <;> cases x <;> cases y <;> decide
theorem sameHit (b : Bool) : (b ^^ (b && false)) = b := by cases b <;> decide
theorem zero_coupling : write (mark false) = one := by decide

-- Coefficient extraction charges both alternating orientations.
theorem update (p q a c b : Bool) :
    ((a && (q ^^ (b && c))) ^^ (c && (p ^^ (b && a)))) =
    ((a && q) ^^ (c && p)) := by
  cases p <;> cases q <;> cases a <;> cases c <;> cases b <;> decide
-- F18 on (zero command, a) x (silent point, hitting point) violates even parity.
theorem rectangle (x y : Bool) : ¬((x ^^ y) = (x ^^ (!y))) := by
  cases x <;> cases y <;> decide
#print axioms install
#print axioms write_back
#print axioms late
#print axioms borrow
#print axioms sameHit
#print axioms zero_coupling
#print axioms update
#print axioms rectangle
end Cell
