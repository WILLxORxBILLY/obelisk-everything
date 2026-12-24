/-! Chain steps 12–18: orthogonality, entropy, recovery, cone chart, metric, temperature.
Framework session, Dec 24. Lean 4 core, exact integer/fraction arithmetic. -/

/-! STEP 12. Otherness is orthogonality, and gives the half law.
Real signed Pauli words on two qubits (built from X, Z). For symmetric words a, b with
a² = b² = I: they anticommute (B(a,b) = 1) iff the compression E b E = 0 with E = (I+a)/2,
iff (I+a)(I+b)(I+a) = 2(I+a), i.e. PQP = P/2 for P = (I+a)/2, Q = (I+b)/2. -/
abbrev Mat := List (List Int)
def mmul (A B : Mat) : Mat := A.map fun row => (List.range (B.head!.length)).map fun j =>
  (row.zip (B.map (·.get! j))).foldl (fun s (x, y) => s + x*y) 0
def madd (A B : Mat) : Mat := (A.zip B).map fun (r, s) => (r.zip s).map fun (x, y) => x + y
def msc (k : Int) (A : Mat) : Mat := A.map (·.map (k * ·))
def kron (A B : Mat) : Mat := A.flatMap fun ra => B.map fun rb => ra.flatMap fun x => rb.map (x * ·)
def tr (A : Mat) : Mat := (List.range A.length).map fun j => A.map (·.get! j)
def I2 : Mat := [[1,0],[0,1]]
def X : Mat := [[0,1],[1,0]]
def Z : Mat := [[1,0],[0,-1]]
def XZ : Mat := mmul X Z
def one : List Mat := [I2, X, Z, XZ]
def words : List Mat := one.flatMap fun a => one.map fun b => kron a b
def I4 : Mat := kron I2 I2
def symm (A : Mat) : Bool := tr A == A
def sq1 (A : Mat) : Bool := mmul A A == I4
def anti (A B : Mat) : Bool := mmul A B == msc (-1) (mmul B A)
def comm (A B : Mat) : Bool := mmul A B == mmul B A
def zero4 : Mat := List.replicate 4 (List.replicate 4 0)
def halfLaw (A B : Mat) : Bool :=
  let P2 := madd I4 A; let Q2 := madd I4 B
  mmul (mmul P2 Q2) P2 == msc 2 P2          -- (2P)(2Q)(2P) = 2(2P)  ⇔  PQP = P/2
def compressionZero (A B : Mat) : Bool :=
  let P2 := madd I4 A; mmul (mmul P2 B) P2 == zero4
def sw : List Mat := words.filter fun a => symm a && sq1 a && a != I4
-- every symmetric pair: anticommute ⇔ compression zero ⇔ half law; commuting distinct pairs fail both
#eval (sw.length, sw.all fun a => sw.all fun b =>
  (anti a b == compressionZero a b) && (anti a b == halfLaw a b) && (anti a b || comm a b))

/-! A tiny exact fraction type. -/
structure Q where (n : Int) (d : Int) deriving Repr
def Q.mk' (n d : Int) : Q := ⟨n, d⟩
instance : Add Q := ⟨fun a b => ⟨a.n*b.d + b.n*a.d, a.d*b.d⟩⟩
instance : Sub Q := ⟨fun a b => ⟨a.n*b.d - b.n*a.d, a.d*b.d⟩⟩
instance : Mul Q := ⟨fun a b => ⟨a.n*b.n, a.d*b.d⟩⟩
def Q.div (a b : Q) : Q := ⟨a.n*b.d, a.d*b.n⟩
def Q.eq (a b : Q) : Bool := a.n*b.d == b.n*a.d
def qi (k : Int) : Q := ⟨k, 1⟩

/-! STEP 13. Orthogonality is maximal entropy. For an answer with probability p = k/N,
m = 1 − 2p and δ = 4p(1−p) = 1 − m². δ = 0 iff forced (p ∈ {0,1}); δ = 1 iff p = 1/2 iff m = 0
(the compared signs are uncorrelated: orthogonal). On an eigenstate of a, an anticommuting b
reads m = 0 (step 12: E b E = 0), so δ = 1: a fair coin, one full bit. -/
def deltaOK (N k : Int) : Bool :=
  let p : Q := ⟨k, N⟩; let m := qi 1 - qi 2 * p; let δ := qi 4 * p * (qi 1 - p)
  (δ.eq (qi 1 - m*m)) && ((δ.eq (qi 0)) == (k == 0 || k == N)) && ((δ.eq (qi 1)) == (2*k == N))
#eval ((List.range 64).drop 1).all fun N => (List.range (N+1)).all fun k => deltaOK N k

/-! STEP 14. Entropy is recovery. Fair pair {x,y} with Q(x) ≠ Q(y): the conditional entropy
of Q given R on the pair is 1 bit if R(x) = R(y), else 0. So the maximum is 0 exactly when Q
is constant on R's fibres (recoverable), and 1 otherwise. Checked for all Q, R on 4 points
with values in {0,1} and {0,1,2}. -/
def funs (n k : Nat) : List (List Nat) := (List.range (k^n)).map fun c => (List.range n).map fun i => (c / k^i) % k
def maxEnt (Qf Rf : List Nat) : Nat :=
  ((List.range Qf.length).flatMap fun x => (List.range Qf.length).map fun y =>
    if Qf[x]! != Qf[y]! && Rf[x]! == Rf[y]! then 1 else 0).foldl max 0
def recoverable (Qf Rf : List Nat) : Bool :=
  (List.range Qf.length).all fun x => (List.range Qf.length).all fun y => Rf[x]! != Rf[y]! || Qf[x]! == Qf[y]!
#eval (funs 4 2).all fun Qf => (funs 4 3).all fun Rf => (maxEnt Qf Rf == 0) == recoverable Qf Rf

/-! STEP 15. The cone chart is the law of total variance on a signed bit.
Joint weights w(r, x) for record value r and answer x = ±1. d = E[X], V = Var(E[X|R]),
U = E[Var(X|R)]. Then 1 = d² + V + U, and with r² = d² + U, 0 ≤ d² ≤ r² ≤ 1.
On the cone (r = |d|, i.e. U = 0) exactly when every attained record value forces the answer. -/
def chartOK (w : List (Nat × Nat)) : Bool :=   -- per record value: (count of +1, count of −1)
  let N : Int := w.foldl (fun s (a, b) => s + a + b) 0
  if N == 0 then true else
  let d : Q := ⟨w.foldl (fun s (a, b) => s + (a:Int) - b) 0, N⟩
  let cond := fun (a b : Nat) => (⟨(a:Int) - b, (a:Int) + b⟩ : Q)
  let V := w.foldl (fun s (a, b) => if a + b == 0 then s else
    s + (⟨(a:Int)+b, N⟩ : Q) * (cond a b - d) * (cond a b - d)) (qi 0)
  let U := w.foldl (fun s (a, b) => if a + b == 0 then s else
    s + (⟨(a:Int)+b, N⟩ : Q) * (qi 1 - cond a b * cond a b)) (qi 0)
  let forcedAll := w.all fun (a, b) => a == 0 || b == 0
  (qi 1).eq (d*d + V + U) && (U.eq (qi 0) == forcedAll)
def weights3 : List (List (Nat × Nat)) :=
  let c := (List.range 4).flatMap fun a => (List.range 4).map fun b => (a, b)
  c.flatMap fun p => c.flatMap fun q => c.map fun r => [p, q, r]
#eval (weights3.length, weights3.all chartOK)

/-! STEP 16. The metric's first coefficient is the binary Fisher information, and equals 1/δ.
For X = ±1 with mean m: I(m) = Σ (∂_m P)²/P = (1/4)/((1+m)/2) + (1/4)/((1−m)/2) = 1/(1 − m²). -/
def fisherOK (N k : Int) : Bool :=          -- m = k/N with |k| < N
  let m : Q := ⟨k, N⟩
  let I := Q.div (⟨1,4⟩) (Q.div (qi 1 + m) (qi 2)) + Q.div (⟨1,4⟩) (Q.div (qi 1 - m) (qi 2))
  I.eq (Q.div (qi 1) (qi 1 - m*m))
#eval ((List.range 40).drop 2).all fun (N : Nat) => ((List.range (2*N - 1)).map (fun (j : Nat) => (j:Int) - ((N:Int) - 1))).all fun k => fisherOK (N:Int) k

/-! STEP 17. Temperature is Hilbert distance from the centre.
Gibbs weights e^{±β/2} on the two answers give m = tanh(β/2), so β = log((1+m)/(1−m)),
the Hilbert distance from 0 to m on (−1, 1). Float check. -/
def tempOK (β : Float) : Bool :=
  let m := (Float.exp (β/2) - Float.exp (-β/2)) / (Float.exp (β/2) + Float.exp (-β/2))
  Float.abs (Float.log ((1 + m)/(1 - m)) - β) < 1e-9
#eval ((List.range 60).map fun i => (i.toFloat - 30) / 10).all tempOK

/-! STEP 18. Equal entropy, opposite energy: p and 1−p have the same δ and opposite m. -/
#eval ((List.range 64).drop 1).all fun N => (List.range (N+1)).all fun k =>
  let p : Q := ⟨k, N⟩; let p' := qi 1 - p
  (qi 4 * p * (qi 1 - p)).eq (qi 4 * p' * (qi 1 - p')) && (qi 1 - qi 2 * p).eq (qi 0 - (qi 1 - qi 2 * p'))

/-! STEP 15b. One distinction, two places. A fair bit (d = 0): if the record recovers it,
U = 0 and r = 0 (centre); if the record is blind to it, U = 1 and r = 1 (perimeter). -/
def rsq (w : List (Nat × Nat)) : Q :=
  let N : Int := w.foldl (fun s (a, b) => s + a + b) 0
  let d : Q := ⟨w.foldl (fun s (a, b) => s + (a:Int) - b) 0, N⟩
  let U := w.foldl (fun s (a, b) => if a + b == 0 then s else
    s + (⟨(a:Int)+b, N⟩ : Q) * (qi 1 - (⟨(a:Int)-b,(a:Int)+b⟩ : Q) * ⟨(a:Int)-b,(a:Int)+b⟩)) (qi 0)
  d*d + U
#eval ((rsq [(2,0),(0,2)]).eq (qi 0), (rsq [(1,1)]).eq (qi 1), (rsq [(1,1),(1,1)]).eq (qi 1))
