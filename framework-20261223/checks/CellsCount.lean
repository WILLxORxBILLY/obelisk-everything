/-! # Step 65, finite part (framework session, Dec 26). Lean 4.15.0 core, kernel checked.
Words on two cells are pairs of 2-bit masks (x, z). A plane is {a, b, a+b} with a, b other.
* `twenty_planes`: there are 20 planes, so 10 ways to split two cells (Lincoln's count).
* `complement_unique`: for every plane, the nonzero words silent to all of it are exactly 3,
  and they form a plane. So one named cell forces the other.
* `ledger_is_forced`: in step 59's world (u = X1, v = Z1, t = Y1X2, W = Z2, as in `Cuts.lean`),
  what is silent to the start pair {u, v} is exactly {t+u+v, W, t+u+v+W}: the ledger cell. -/
namespace CellsCount
abbrev Wd := Nat × Nat
def par (n : Nat) : Bool := (List.range 4).foldl (fun b i => b ^^ n.testBit i) false
def B (a b : Wd) : Bool := par (a.1 &&& b.2) ^^ par (a.2 &&& b.1)
def mul (a b : Wd) : Wd := (a.1 ^^^ b.1, a.2 ^^^ b.2)
def all : List Wd := ((List.range 4).flatMap fun x => (List.range 4).map fun z => (x, z)).filter (· != (0, 0))
def key (a b : Wd) : List Nat := ([a, b, mul a b].map fun w => 4 * w.1 + w.2).mergeSort (· ≤ ·)
def planes : List (List Nat) :=
  ((all.flatMap fun a => all.filterMap fun b => if B a b then some (key a b) else none)).eraseDups
theorem twenty_planes : planes.length = 20 := by decide +kernel
def dec (n : Nat) : Wd := (n / 4, n % 4)
def silentTo (p : List Nat) : List Wd := all.filter fun w => p.all fun n => !B (dec n) w
theorem complement_unique : (planes.all fun p =>
    let c := silentTo p
    c.length == 3 && (match c with
      | [a, b, d] => B a b && mul a b == d
      | _ => false)) = true := by decide +kernel
def u : Wd := (1, 0)
def v : Wd := (0, 1)
def t : Wd := (3, 1)
def w : Wd := (0, 2)
theorem ledger_is_forced :
    key (mul t (mul u v)) w = ((silentTo (key u v)).map (fun x => 4 * x.1 + x.2)).mergeSort (· ≤ ·) := by
  decide +kernel
end CellsCount
#print axioms CellsCount.twenty_planes
#print axioms CellsCount.complement_unique
#print axioms CellsCount.ledger_is_forced
