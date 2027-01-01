import Init
set_option maxRecDepth 100000
/-!
Lane claude/charming-lamport-jwhw0a, 1 January 2027: the finite reversible excursion on the actual E bank with
admitted axis h = 96 (SIMULTANEOUS-AXIS-INSTALLATION-20270101.md: comparison rows 22 41 73 134 97 146 148 104,
E = 1 2 4 8 16 32 64 128, install turns (1,0) (8,0) (8,2) (0,5) (2,6)), checked by the kernel.
Signed residents (supplied convention): i^k e_x in the charge algebra with e_x e_y = (-1)^beta(x,y) e_(x xor y);
a signed turn writes G_j <- eps * i * G_i * G_j.
-/
namespace ExcursionSigns

def rows : List Nat := [22, 41, 73, 134, 97, 146, 148, 104]
def par (x : Nat) : Bool := ((List.range 8).foldl (fun acc i => acc + (if x.testBit i then 1 else 0)) 0) % 2 == 1
def bz (x : Nat) : Nat := (List.range 8).foldl (fun acc i => if x.testBit i then acc ^^^ rows.getD i 0 else acc) 0
def b (x y : Nat) : Bool := par (bz x &&& y)
def beta (x y : Nat) : Nat :=
  (List.range 8).foldl (fun acc i =>
    (List.range i).foldl (fun acc2 j => if x.testBit i && y.testBit j && (rows.getD i 0).testBit j then acc2 + 1 else acc2) acc) 0

abbrev Sgn := Nat × Nat        -- (k, x): i^k e_x
def mul (a c : Sgn) : Sgn := ((a.1 + c.1 + 2 * beta a.2 c.2) % 4, a.2 ^^^ c.2)
def startSigned (R : List Nat) : List Sgn := R.map fun x => (beta x x % 2, x)
def turn (G : List Sgn) (i j : Nat) (neg : Bool) : List Sgn :=
  let p := mul (1, 0) (mul (G.getD i (0, 0)) (G.getD j (0, 0)))
  G.set j ((p.1 + (if neg then 2 else 0)) % 4, p.2)
def run (G : List Sgn) (w : List (Nat × Nat)) (neg : Bool) : List Sgn :=
  w.foldl (fun G t => turn G t.1 t.2 neg) G
def grades (G : List Sgn) : List Nat := G.map (·.2)
def legal (G : List Sgn) (w : List (Nat × Nat)) : Bool :=
  (w.foldl (fun (acc : Bool × List Sgn) t => (acc.1 && b (acc.2.getD t.1 (0,0)).2 (acc.2.getD t.2 (0,0)).2, turn acc.2 t.1 t.2 false)) (true, G)).1

def E96 : List Nat := [1, 2, 4, 8, 16, 32, 64, 128, 96]
def G0 : List Sgn := startSigned E96
def inst : List (Nat × Nat) := [(1,0), (8,0), (8,2), (0,5), (2,6)]
def H : List Nat := [36, 67, 96, 99, 100]
def volume (G : List Sgn) : Sgn :=
  H.foldl (fun acc h => mul acc ((G.find? (·.2 == h)).getD (0, 0))) (0, 0)

/-- every install turn is a positive comparison, and the install reaches the stated bank with all five axes -/
theorem install_legal : legal G0 inst = true := by decide +kernel
theorem install_bank : grades (run G0 inst false) = [99, 2, 100, 8, 16, 67, 36, 128, 96] := by decide +kernel
theorem all_axes : H.all (fun h => (grades (run G0 inst false)).contains h) = true := by decide +kernel
/-- at the hold point the five-axis volume is the scalar -1 (grade 0, phase 2) -/
theorem hold_volume : volume (run G0 inst false) = (2, 0) := by decide +kernel
/-- flipping the supplied sign of the last install turn: same grades, volume +1 (the same-image replacement) -/
theorem flipped_volume :
    grades (run (run G0 (inst.take 4) false) [(2,6)] true) = grades (run G0 inst false) ∧
    volume (run (run G0 (inst.take 4) false) [(2,6)] true) = (0, 0) := by decide +kernel
/-- convention B (undo turns carry the inverse sign): the exact reverse restores every grade and every sign -/
theorem reverse_B : run (run G0 inst false) inst.reverse true = G0 := by decide +kernel
/-- convention A (one uniform signed turn): the exact reverse restores every grade but not every sign -/
theorem reverse_A : grades (run (run G0 inst false) inst.reverse false) = E96 ∧
    run (run G0 inst false) inst.reverse false ≠ G0 := by decide +kernel

end ExcursionSigns
#print axioms ExcursionSigns.reverse_A
#print axioms ExcursionSigns.hold_volume
