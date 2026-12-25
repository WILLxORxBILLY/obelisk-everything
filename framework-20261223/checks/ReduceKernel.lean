/-! Kernel-checked form of `Reduce.lean` (framework session, Dec 25): each `#eval` that the kernel can decide
in 10 minutes is followed by a theorem `… = value := by decide +kernel`. No `native_decide`. -/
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
#eval [4, 5].map fun n => (funs n 2).all fun Q => (funs n 3).all fun R => recoverable Q R == invariantUnderAut n Q R
#eval ((funs 4 2).any fun Q => (funs 4 3).any fun R => !recoverable Q R)   -- trivial group: invariance holds, recovery fails

def reduce_val_1 :=
   ((funs 4 2).any fun Q => (funs 4 3).any fun R => !recoverable Q R)   -- trivial group: invariance holds, recovery fails

theorem reduce_eval_1 : reduce_val_1 = (true) := by decide +kernel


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
#eval quotient mixedT [L, Li, Rt, Ri] eqSensor          -- source: 6

def reduce_val_2 :=
   quotient mixedT [L, Li, Rt, Ri] eqSensor          -- source: 6

theorem reduce_eval_2 : reduce_val_2 = (6) := by decide +kernel

#eval quotient mixedT [Rt, Ri] eqSensor                 -- source: "T alone needs five states"

def reduce_val_3 :=
   quotient mixedT [Rt, Ri] eqSensor                 -- source: "T alone needs five states"

theorem reduce_eval_3 : reduce_val_3 = (5) := by decide +kernel

#eval quotient triples [L, Li, Rt, Ri] eqSensor         -- source: all 64 triples, both crossings: 10

def reduce_val_4 :=
   quotient triples [L, Li, Rt, Ri] eqSensor         -- source: all 64 triples, both crossings: 10

theorem reduce_eval_4 : reduce_val_4 = (10) := by decide +kernel

#eval mixedT.all fun t => Li (L t) == t && Ri (Rt t) == t && L (Li t) == t

def reduce_val_5 :=
   mixedT.all fun t => Li (L t) == t && Ri (Rt t) == t && L (Li t) == t

theorem reduce_eval_5 : reduce_val_5 = (true) := by decide +kernel


/-! STEP 21. Cost is the number of fired crossings. With XOR and constants free (otherness),
the only charged operation is AND (the crossing, step 3). Count functions by the least number
of ANDs: n = 2 gives 8 at cost 0 and 8 at cost 1; n = 3 below. -/
def affine (n : Nat) : List Nat :=     -- truth tables (bit i = value at input i) of affine functions
  let N := 2^n
  let lin := (List.range (2^n)).map fun c => (List.range N).foldl (fun t i =>
    if ((List.range n).foldl (fun acc j => if c.testBit j && i.testBit j then !acc else acc) false) then t ||| (1 <<< i) else t) 0
  lin ++ lin.map (· ^^^ (2^N - 1))
def span (base : List Nat) (gens : List Nat) : List Nat :=
  gens.foldl (fun acc g => (acc ++ acc.map (· ^^^ g)).eraseDups) base
def mc (n : Nat) : List Nat :=
  let A := affine n
  let S1 := (A.flatMap fun a => A.map fun b => a &&& b)
  let lay1 := (A.flatMap fun l => S1.map fun g => l ^^^ g).eraseDups
  let lay2 := (S1.eraseDups.flatMap fun g1 =>
      let A1 := span A [g1]
      (A1.flatMap fun a => A1.map fun b => a &&& b).eraseDups.flatMap fun g2 => A1.map (· ^^^ g2)).eraseDups
  let c0 := A.eraseDups.length
  let c1 := (lay1.filter fun f => !A.contains f).length
  let c2 := (lay2.filter fun f => !lay1.contains f).length
  [c0, c1, c2, 2^(2^n)]
#eval mc 2

def reduce_val_6 :=
   mc 2

theorem reduce_eval_6 : reduce_val_6 = ([8, 8, 0, 16]) := by decide +kernel

#eval mc 3

/-- same refinement, returning the class index of each triple -/
def classesOf (dom : List Tr) (gens : List (Tr → Tr)) (sensor : Tr → Nat) : List Nat :=
  let step := fun (lab : Tr → Nat) => fun t => (lab t, gens.map fun g => lab (g t))
  let rec go (fuel : Nat) (lab : Tr → Nat) (k : Nat) : Tr → Nat :=
    match fuel with
    | 0 => lab
    | f + 1 =>
      let keys := (dom.map (step lab)).eraseDups
      let lab' := fun t => keys.findIdx (· == step lab t)
      if keys.length == k then lab else go f lab' keys.length
  let lab := go 64 sensor (dom.map sensor).eraseDups.length
  let keys := (dom.map lab).eraseDups
  dom.map fun t => keys.findIdx (· == lab t)
def cls : List Nat := classesOf mixedT [L, Li, Rt, Ri] eqSensor
def classOf (t : Tr) : Nat := cls[mixedT.findIdx (· == t)]!
-- every binary sensor on the six classes: how many states survive?
#eval ((List.range 64).map fun s => quotient mixedT [L, Li, Rt, Ri] (fun t => if (s : Nat).testBit (classOf t) then 1 else 0)).foldl
  (fun (h : Nat × Nat × Nat) k => if k == 6 then (h.1+1, h.2.1, h.2.2) else if k == 3 then (h.1, h.2.1+1, h.2.2) else if k == 1 then (h.1, h.2.1, h.2.2+1) else h) (0,0,0)
#print axioms reduce_eval_1
#print axioms reduce_eval_2
#print axioms reduce_eval_3
#print axioms reduce_eval_4
#print axioms reduce_eval_5
#print axioms reduce_eval_6
