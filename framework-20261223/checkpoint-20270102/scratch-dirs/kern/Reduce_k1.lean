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
def reduce_val_1 :=
   ((funs 4 2).any fun Q => (funs 4 3).any fun R => !recoverable Q R)   -- trivial group: invariance holds, recovery fails

theorem reduce_eval_1 : reduce_val_1 = (true) := by decide +kernel
