import Std
namespace Geometry
-- Cyclic vertices. X starts at edge (0,1) and advances by 3.
-- The occupied set {1,4} goes to {4,0} under that swap.
abbrev V := Fin 7
def has (r v : V) := decide (v = 1+3*r ∨ v = 4+3*r)
def crossB (r s : V) := (has s (1+3*r) ^^ has s (4+3*r))
def swap (i v : V) : V :=
  if v = i then i+1 else if v = i+1 then i else v
def swapP (r v : V) : V :=
  if v = 1+3*r then 4+3*r else if v = 4+3*r then 1+3*r else v
def run (n : Nat) (r v : V) (reverse : Bool) : V :=
  Nat.rec v (fun j u =>
    let shift : V := ⟨j%7, Nat.mod_lt _ (by decide)⟩
    swap (3 * (if reverse then r-shift-1 else r+shift)) u) n
set_option maxRecDepth 4096
set_option maxHeartbeats 24000000
theorem motion : ∀ r v : V, has (r+1) (swap (3*r) v) = has r v := by decide +kernel
theorem first : ∀ v : V, run 35 0 v false = swapP 0 v := by decide +kernel
theorem second : ∀ v : V, decide (run 14 0 v true = v) = has 0 v := by decide +kernel
theorem five : ∀ v : V, run 70 0 v true = v := by decide +kernel
theorem grant : ∀ r s : V, crossB r s = decide (r-s=1 ∨ r-s=6) := by decide +kernel
theorem preserves : ∀ r s : V, crossB r s = false ↔
    ∀ v : V, has s (swapP r v) = has s v := by decide +kernel
#print axioms motion
#print axioms first
#print axioms second
#print axioms five
#print axioms grant
#print axioms preserves
end Geometry
