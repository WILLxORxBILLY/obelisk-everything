/-! Chain steps 19–21: symmetry, composition and cost, each reduced to the recovery test.
Framework session, Dec 24. Lean 4 core. -/

def funs (n k : Nat) : List (List Nat) :=
  (List.range (k^n)).map fun c => (List.range n).map fun i => (c / k^i) % k
def recoverable (Q R : List Nat) : Bool :=
  (List.range Q.length).all fun x => (List.range Q.length).all fun y => R[x]! != R[y]! || Q[x]! == Q[y]!
def permsF : Nat → List Nat → List (List Nat)
  | _, [] => [[]]
  | 0, _ => []
  | f + 1, l => l.flatMap fun a => (permsF f (l.erase a)).map (a :: ·)
def perms (l : List Nat) : List (List Nat) := permsF l.length l
def compose (f : List Nat) (g : List Nat) : List Nat := g.map fun i => f[i]!

/-! STEP 19. Symmetry is recovery. On a finite set, Q is recoverable from R exactly when
Q is unchanged by every permutation that leaves R unchanged. (R's fibres are the orbits of
the group of R-preserving permutations.) Checked for all Q (2 values) and R (3 values) on
4 and 5 points. A smaller group gives only one direction: the trivial group fixes every Q. -/
def invariantUnderAut (n : Nat) (Q R : List Nat) : Bool :=
  (perms (List.range n)).all fun g => compose R g != R || compose Q g == Q

/-! STEP 20. Composition is recovery of the future. The crossing B(a,b) = (2a − b, a) mod 4
acts on the left pair (x,y) and the right pair (y,z) of a triple. The sensor is x = y.
The least memory for every composed continuation is the coarsest partition that refines the
sensor and is respected by every crossing and its inverse: two triples share a state exactly
when every continuation gives the same reply (recovery of the whole future row). -/
abbrev Tr := Nat × Nat × Nat
def Bx (a b : Nat) : Nat × Nat := ((2*a + 8 - b) % 4, a)
def Binv (c d : Nat) : Nat × Nat := (d, (2*d + 8 - c) % 4)   -- Bx a b = (c,d)  ⇒  a = d, b = 2d − c
def L (t : Tr) : Tr := let (x, y, z) := t; let (x', y') := Bx x y; (x', y', z)
def Li (t : Tr) : Tr := let (x, y, z) := t; let (x', y') := Binv x y; (x', y', z)
def Rt (t : Tr) : Tr := let (x, y, z) := t; let (y', z') := Bx y z; (x, y', z')
def Ri (t : Tr) : Tr := let (x, y, z) := t; let (y', z') := Binv y z; (x, y', z')
def triples : List Tr := (List.range 4).flatMap fun x => (List.range 4).flatMap fun y => (List.range 4).map fun z => (x, y, z)
def mixedT : List Tr := triples.filter fun (x, y, z) => let p := [x%2, y%2, z%2]; p.contains 0 && p.contains 1
/-- coarsest partition refining `sensor` and stable under `gens`: label = index of class -/
def quotient (dom : List Tr) (gens : List (Tr → Tr)) (sensor : Tr → Nat) : Nat :=
  let step := fun (lab : Tr → Nat) => fun t => (lab t, gens.map fun g => lab (g t))
  let rec go (fuel : Nat) (lab : Tr → Nat) (k : Nat) : Nat :=
    match fuel with
    | 0 => k
    | f + 1 =>
      let sig := dom.map (step lab)
      let keys := sig.eraseDups
      let lab' := fun t => keys.findIdx (· == step lab t)
      if keys.length == k then k else go f lab' keys.length
  go 64 sensor (dom.map sensor).eraseDups.length
def eqSensor (t : Tr) : Nat := let (x, y, _) := t; if x == y then 1 else 0
def reduce_val_4 :=
   quotient triples [L, Li, Rt, Ri] eqSensor         -- source: all 64 triples, both crossings: 10

theorem reduce_eval_4 : reduce_val_4 = (10) := by decide +kernel
