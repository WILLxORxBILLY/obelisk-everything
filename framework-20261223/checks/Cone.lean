/-! STEP 7 (settles C4). The cone is the shape of pooled comparison counts. -/
-- Net counts (a,b) at the two inputs. X swaps, Z flips the second sign (axiom-return-1220 §3).
def X (v : Int × Int) : Int × Int := (v.2, v.1)
def Z (v : Int × Int) : Int × Int := (v.1, -v.2)
def neg (v : Int × Int) : Int × Int := (-v.1, -v.2)
def small : List Int := [-3,-2,-1,0,1,2,3]
def pairs : List (Int × Int) := small.flatMap fun a => small.map fun b => (a, b)
#eval pairs.all fun v => X (X v) == v && Z (Z v) == v && X (Z v) == neg (Z (X v)) && X (Z (X (Z v))) == neg v
-- Pooling: A = Σa², B = Σab, D = Σb²; t = A+D, x = 2B, z = A−D.
-- Claims: t² − x² − z² = 4(AD − B²) and AD − B² = Σ_{i<j} (a_i b_j − a_j b_i)² ≥ 0 (Lagrange).
def pool (vs : List (Int × Int)) : Int × Int × Int :=
  vs.foldl (fun (A, B, D) (a, b) => (A + a*a, B + a*b, D + b*b)) (0, 0, 0)
def lagrange : List (Int × Int) → Int
  | [] => 0
  | p :: rest => (rest.map fun q => (p.1*q.2 - q.1*p.2)^2).foldl (· + ·) 0 + lagrange rest
def check (vs : List (Int × Int)) : Bool :=
  let (A, B, D) := pool vs
  let t := A + D; let x := 2*B; let z := A - D
  t*t - x*x - z*z == 4*(A*D - B*B) && A*D - B*B == lagrange vs && t*t ≥ x*x + z*z && t ≥ 0
def lists3 : List (List (Int × Int)) :=
  [[]] ++ pairs.map ([·]) ++ (pairs.flatMap fun p => pairs.map fun q => [p, q]) ++
  ((pairs.take 25).flatMap fun p => (pairs.take 25).flatMap fun q => (pairs.take 25).map fun r => [p, q, r])
#eval (lists3.length, lists3.all check)
-- The apex: the zero record. The boundary t = r (r² = x² + z²) is reached exactly when
-- all nonzero replies lie on one line (AD = B²): rank one.
#eval lists3.all fun vs => let (A, B, D) := pool vs;
  (A*D - B*B == 0) == (lagrange vs == 0)
