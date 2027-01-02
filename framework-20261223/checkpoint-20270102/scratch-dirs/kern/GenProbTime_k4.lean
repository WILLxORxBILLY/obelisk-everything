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

/-! A tiny exact fraction type. -/
structure Q where (n : Int) (d : Int)
def Q.eq (a b : Q) : Bool := a.n*b.d == b.n*a.d
instance : Add Q := ⟨fun a b => ⟨a.n*b.d + b.n*a.d, a.d*b.d⟩⟩
instance : Mul Q := ⟨fun a b => ⟨a.n*b.n, a.d*b.d⟩⟩
def qi (k : Int) : Q := ⟨k, 1⟩

/-! STEP 41. Probability: what is forced and what is free.
(a) Invariance forces the uniform table. A table (tI + xX + zZ)/2 is fixed by conjugation with both
X and Z exactly when x = z = 0: with trace one, I/2. (b) For other tests, the trace rule forces 1/2
(steps 12, 26). (c) At other angles it is not forced: f(t) = (1+t)/2 and g(t) = (1+t³)/2 both give
1 at t = 1, 0 at t = −1, 1/2 at t = 0 and f(t) + f(−t) = 1, yet differ at t = 1/2 (3/4 vs 9/16).
So the weight is supplied exactly away from 0 and ±1. -/
-- conjugation by X sends (t,x,z) to (t,x,−z); by Z to (t,−x,z)
def f (t : Q) : Q := ⟨t.n + t.d, 2*t.d⟩
def g (t : Q) : Q := ⟨t.n*t.n*t.n + t.d*t.d*t.d, 2*t.d*t.d*t.d⟩
def checks (h : Q → Q) : Bool :=
  (h (qi 1)).eq (qi 1) && (h (qi (-1))).eq (qi 0) && (h (qi 0)).eq ⟨1,2⟩ &&
  ((List.range 21).all fun k => let t : Q := ⟨(k:Int) - 10, 10⟩; (h t + h ⟨-t.n, t.d⟩).eq (qi 1))
def genprobtime_val_4 :=
   (checks f, checks g, (f ⟨1,2⟩).eq ⟨3,4⟩, (g ⟨1,2⟩).eq ⟨9,16⟩)

theorem genprobtime_eval_4 : genprobtime_val_4 = ((true, true, true, true)) := by decide +kernel
