import Std
namespace Magnetic

abbrev Word := Bool × Bool × Bool

def write (e : Word) (p t : Bool) : Word :=
  let n := p ^^ e.1
  let d := n ^^ t ^^ e.2.1
  (n,d,n ^^ d ^^ e.2.2)

def scan (w : Word) : Word :=
  (w.1,w.1 ^^ w.2.1,w.1 ^^ w.2.1 ^^ w.2.2)

theorem diagnosis (e : Word) (p t : Bool) :
    scan (write e p t) = (p ^^ e.1,t ^^ e.2.1,e.2.2) := by rcases e with ⟨a,b,c⟩; decide +revert

theorem inverse (n d r : Bool) :
    (scan (n,d,r)).2.2 = false ↔ (n = (d ^^ r) ∧ d = (r ^^ n) ∧ r = (n ^^ d)) := by
  decide +revert

theorem native (x y t : Bool) :
    write (false,false,false) (x && y) t = (x && y,(t ^^ (x && y)),t) := by
  decide +revert

-- A closed three-edge tour exercises both directions of all cells.
def changes (a b c : Bool) := a != b || b != c
def covers (a b c : Word) : Bool :=
  changes a.1 b.1 c.1 && changes a.2.1 b.2.1 c.2.1 && changes a.2.2 b.2.2 c.2.2

theorem tour (e : Word) :
    covers (write e false false) (write e true false) (write e false true) = true := by
  rcases e with ⟨a,b,c⟩; decide +revert

-- No consecutive two transactions complement all three cells.
set_option maxRecDepth 8000 in
theorem obstruction (e : Word) (p t q u : Bool) :
    covers (write e p t) (write e q u) (write e p t) = false := by rcases e with ⟨a,b,c⟩; decide +revert

-- General n-stage chain with arbitrary precomputed input offsets.
def program (s : Bool) : List (Bool × Bool) → List Bool
  | [] => []
  | (q,e)::tail =>
    let b := s ^^ q ^^ e
    b :: program (s ^^ b) tail

def taps (s : Bool) : List Bool → List Bool
  | [] => []
  | x::xs => (s ^^ x) :: taps (s ^^ x) xs

theorem cancellation (x y z : Bool) : (x ^^ (x ^^ y ^^ z)) = (y ^^ z) := by
  decide +revert

theorem scale (xs : List (Bool × Bool)) (s : Bool) :
    taps s (program s xs) = xs.map (fun a => a.1 ^^ a.2) := by
  induction xs generalizing s with
  | nil => rfl
  | cons h t ih =>
    rcases h with ⟨q,e⟩
    simp only [program,taps,List.map,ih,cancellation]

#print axioms diagnosis
#print axioms inverse
#print axioms native
#print axioms tour
#print axioms obstruction
#print axioms scale
end Magnetic
