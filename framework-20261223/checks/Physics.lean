/-! Chain steps 25–28: physics forced through the test. Exact Gaussian integers. -/
structure G where (re im : Int) deriving BEq, Repr
instance : Inhabited G := ⟨⟨0, 0⟩⟩
instance : Add G := ⟨fun a b => ⟨a.re+b.re, a.im+b.im⟩⟩
instance : Mul G := ⟨fun a b => ⟨a.re*b.re - a.im*b.im, a.re*b.im + a.im*b.re⟩⟩
def g (r : Int) : G := ⟨r, 0⟩
def iu : G := ⟨0, 1⟩
def conj (a : G) : G := ⟨a.re, -a.im⟩
abbrev M := List (List G)
def mmul (A B : M) : M := A.map fun row => (List.range (B.head!.length)).map fun j =>
  (row.zip (B.map (·.get! j))).foldl (fun s (x, y) => s + x*y) (g 0)
def madd (A B : M) : M := (A.zip B).map fun (r, s) => (r.zip s).map fun (x, y) => x + y
def msc (k : G) (A : M) : M := A.map (·.map (k * ·))
def dag (A : M) : M := (List.range A.length).map fun j => A.map fun r => conj (r.get! j)
def kron (A B : M) : M := A.flatMap fun ra => B.map fun rb => ra.flatMap fun x => rb.map (x * ·)
def I2 : M := [[g 1, g 0],[g 0, g 1]]
def X : M := [[g 0, g 1],[g 1, g 0]]
def Z : M := [[g 1, g 0],[g 0, g (-1)]]
def Y : M := [[g 0, ⟨0,-1⟩],[iu, g 0]]
/-- Hermitian Pauli word of a one-qubit profile (x,z): I, X, Z, Y -/
def h1 (x z : Bool) : M := match x, z with
  | false, false => I2 | true, false => X | false, true => Z | true, true => Y
def hw (p : Nat) : M := kron (h1 (p.testBit 0) (p.testBit 1)) (h1 (p.testBit 2) (p.testBit 3))
def Bf (a b : Nat) : Bool := (List.range 2).foldl (fun acc i =>
  xor acc (xor (a.testBit (2*i) && b.testBit (2*i+1)) (a.testBit (2*i+1) && b.testBit (2*i)))) false
def turn (a x : Nat) : Nat := if Bf a x then x ^^^ a else x
/-- is M a nonzero scalar multiple of the word W? -/
def propTo (Mx W : M) : Bool :=
  let flat := (Mx.zip W).flatMap fun (r, s) => r.zip s
  match flat.find? (fun (_, w) => !(w == g 0)) with
  | none => false
  | some (m, w) => let c := m * conj w     -- w is a unit, so m = c·w with c = m·w̄
    !(c == g 0) && flat.all fun (m', w') => m' == c * w'

/-! STEP 25. The turn is a quantum gate. With U_a = I + i·H(a), conjugation U P U† sends the word
of profile p to (a multiple of) the word of profile T_a(p), for every pair of two-qubit words.
So the profile turn of F18 is the Clifford action, exactly. -/
def I4 : M := kron I2 I2
#eval ((List.range 16).drop 1).all fun a => (List.range 16).all fun p =>
  let U := madd I4 (msc iu (hw a))
  propTo (mmul (mmul U (hw p)) (dag U)) (hw (turn a p))

/-! STEP 26. Otherness is anticommutation, and the trace rule gives one half.
H(a)H(b) = −H(b)H(a) exactly when B(a,b) = 1. For other words, tr(PQ) = tr(P)/2 with
P = (I+H(a))/2, Q = (I+H(b))/2: the half law, so a fair answer (step 13). -/
def tr (A : M) : G := (List.range A.length).foldl (fun s i => s + (A.get! i).get! i) (g 0)
#eval ((List.range 16).drop 1).all fun a => ((List.range 16).drop 1).all fun b =>
  (mmul (hw a) (hw b) == msc (g (-1)) (mmul (hw b) (hw a))) == Bf a b
#eval ((List.range 16).drop 1).all fun a => ((List.range 16).drop 1).all fun b => !Bf a b ||
  -- 4·tr(PQ) = tr((I+A)(I+B)), 4·tr(P)/2 = tr(I+A): half law tr(PQ) = tr(P)/2
  tr (mmul (madd I4 (hw a)) (madd I4 (hw b))) == tr (madd I4 (hw a))

/-! STEP 27. The light cone. det(tI + xX + yY + zZ) = t² − x² − y² − z². The pooled counts of
step 9 give the real slice y = 0; the complex scalar adds y. The matrix is ≥ 0 exactly on the
future cone. Checked for all integers in [−3, 3]⁴. -/
def det2 (A : M) : G := (A.get! 0).get! 0 * (A.get! 1).get! 1 + g (-1) * ((A.get! 0).get! 1 * (A.get! 1).get! 0)
def rng : List Int := [-3,-2,-1,0,1,2,3]
#eval rng.all fun t => rng.all fun x => rng.all fun y => rng.all fun z =>
  det2 (madd (madd (msc (g t) I2) (msc (g x) X)) (madd (msc (g y) Y) (msc (g z) Z))) == g (t*t - x*x - y*y - z*z)

/-! STEP 28. The free sign. Two other tests A = Z, B = X. Real lifts generate 8 elements with
squares +,+,− on the three axes (dihedral). Multiply by i: 8 elements, all six non-central
square to −I (quaternion). Same projective action, different central sign: the math leaves
this bit free, and comparing XY with YX against a shared sign reference decides it. -/
def closure (gens : List M) : List M :=
  let rec go (fuel : Nat) (seen frontier : List M) : List M :=
    match fuel with
    | 0 => seen
    | f + 1 => let new := (frontier.flatMap fun p => gens.map fun q => mmul q p).eraseDups.filter (!seen.contains ·)
               if new.isEmpty then seen else go f (seen ++ new) new
  go 20 [I2] [I2]
def minusI : M := msc (g (-1)) I2
def stats (gens : List M) : Nat × Nat := let G := closure gens
  (G.length, (G.filter fun m => mmul m m == minusI).length)
#eval (stats [Z, X], stats [msc iu Z, msc iu X])
