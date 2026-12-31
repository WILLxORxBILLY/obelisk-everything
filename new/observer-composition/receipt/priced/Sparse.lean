import Std
namespace Sparse
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 8000

abbrev Cases := List (Nat × Nat)
def population : Cases := [(0,0),(1,1),(5,5),(13,13)]
def bank := [2,6,10]
def bit (x j : Nat) := x / 2^j % 2
def turn (a x : Nat) :=
  let b := (bit a 0*bit x 1 + bit a 1*bit x 0 + bit a 2*bit x 3 + bit a 3*bit x 2)%2
  x ^^^ (b*a)
def split (a : Nat) (s : Cases) :=
  let u := s.map (fun p => (p.1,turn a p.2))
  [u.filter (fun p => bit p.2 1 == 0),u.filter (fun p => bit p.2 1 == 1)].filter
    (fun v => !v.isEmpty)
def done (r : Bool) (s : Cases) := s.length ≤ 1 && (!r || s.all (fun p => p.1 == p.2))
def adaptive (r : Bool) : Nat → Cases → Bool
  | 0, s => done r s
  | n+1, s => done r s || bank.any (fun a => (split a s).all (adaptive r n))
def fixed (r : Bool) : Nat → List Cases → Bool
  | 0, cells => cells.all (done r)
  | n+1, cells =>
    cells.all (done r) || bank.any (fun a => fixed r n (cells.flatMap (split a)))

theorem sensorCommon : population.all (fun p => bit p.1 1 == 0) = true := by decide +kernel
theorem ordinary : fixed false 2 [population] = false ∧ fixed false 3 [population] = true ∧
    adaptive false 1 population = false ∧ adaptive false 2 population = true := by decide +kernel
theorem returned : fixed true 5 [population] = false ∧ fixed true 6 [population] = true ∧
    adaptive true 3 population = false ∧ adaptive true 4 population = true := by decide +kernel
#print axioms sensorCommon
#print axioms ordinary
#print axioms returned
end Sparse
