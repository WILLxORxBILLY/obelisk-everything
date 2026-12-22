import ObeliskV6.Bridges.QuaternionFourClass
open ObeliskV6.Bridges.QuaternionFourClass
namespace Profiles
set_option maxHeartbeats 10000000
set_option maxRecDepth 4000

def proj (g : G) : Nat := g.val % 4 + 4 * aa g
theorem project : ∀ g h : G, proj (gmul g h) = (proj g ^^^ proj h) := by decide +kernel
theorem lifts : gmul 9 10 = 3 ∧ gmul 11 7 = 8 ∧ gmul 9 9 = 4 ∧ gmul 10 9 = 7 ∧
    proj 3 = 3 ∧ proj 11 = 7 ∧ proj 9 = 5 ∧ proj 10 = 6 := by decide +kernel

-- A mask has bit i set precisely when vector i belongs to the subspace.
def vs := List.range 8
def mem (m i : Nat) := (m >>> i) % 2 == 1
def space (m : Nat) := mem m 0 && vs.all fun i =>
  !mem m i || vs.all fun j => !mem m j || mem m (i ^^^ j)
def spaces := (List.range 256).filter space
def sumFull (m n : Nat) := vs.all fun i => vs.any fun j => mem m j && mem n (i ^^^ j)
-- spans of subsets of [5,6,7] in binary mask notation
def two := [1,33,65,105]
def three := two ++ [129,165,195,255]
def count (starts menus : List Nat) :=
  (starts.map fun m => menus.map (sumFull m)).eraseDups.length
theorem sizes : spaces.length = 16 ∧ three.all (fun s => spaces.contains s) = true ∧
    count spaces spaces = 16 ∧ count spaces three = 16 ∧ count spaces two = 6 ∧
    count three three = 8 ∧ count two two = 1 := by decide +kernel
#print axioms project
#print axioms lifts
#print axioms sizes
end Profiles
