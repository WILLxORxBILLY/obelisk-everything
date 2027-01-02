/-! Chain steps 40–44: generation, probability and time through the test. Dec 24. -/

/-! STEP 40. Running reversibly costs the growth of histories. A deterministic non-injective
update must emit a transcript (step 37). Over T steps the transcripts are the distinct histories,
counted by the powers of the predecessor matrix A, so the reversible rate is log₂ ρ(A).
Fibonacci example (no two marks in a row): D_T = F(T+2), and log₂ D_T / T → log₂ φ ≈ 0.694,
while the current state has only 2 classes. Generating the current state costs 1 bit; running it
reversibly costs 0.694 bits per update, without bound. -/
def A : List (List Nat) := [[1, 1], [1, 0]]
def step (v : List Nat) : List Nat := A.map fun row => (row.zip v).foldl (fun s (a, b) => s + a*b) 0
def histories (T : Nat) : Nat := ((List.range T).foldl (fun v _ => step v) [1, 1]).foldl (· + ·) 0
def fib (n : Nat) : Nat := ((List.range n).foldl (fun (a, b) _ => (b, a + b)) (0, 1)).1
-- words of length T with no "11": count directly
def noTwo (T : Nat) : Nat := ((List.range (2^T)).filter fun w => (List.range (T - 1)).all fun i => !(w.testBit i && w.testBit (i+1))).length
def genprobtime_val_1 :=
   ((List.range 30).drop 1).all fun T => histories (T - 1) == fib (T + 2)

theorem genprobtime_eval_1 : genprobtime_val_1 = (true) := by decide +kernel
