import FourthCert

/- A reading of the original ordered nodes. The profile uses only
   the archived comparison and turn terms, never either added bit. -/
namespace FourthRows
open Cert_Fourth ObeliskDictionary SignedWord
set_option autoImplicit false
abbrev P := Fin 2 → Bool
abbrev S := P × Bool × Bool
abbrev T := turnProfile modelD
abbrev B := pairD modelD
def x : S := (atomProfile 0,false,false)
def y : S := (atomProfile 1,false,false)
def code (p : P) := (p 0).toNat + 2*(p 1).toNat
def bits (s : S) := (code s.1,s.2.1.toNat,s.2.2.toNat)

def node (a b : S) : S :=
  let e := B (T x.1 (T y.1 a.1)) b.1
  (T b.1 a.1, a.2.1 ^^ b.2.1 ^^ e, a.2.2 ^^ b.2.2 ^^ a.2.1 ^^ e)
def R (c a : S) := if B a.1 c.1 then node a c else a
def L (c a : S) := if B a.1 c.1 then node c a else a
def out (ps : List P) (u a : List Nat) := (ps.map code).zip (u.zip a)

def roots := [node (node y x) y, node y (node x y)]
def returns := [node y (node (node y x) y), node (node y (node x y)) y]
theorem nativeRows :
    roots.map bits = out case_roots read_sign read_extra ∧
    returns.map bits = out case_returns read_afterSign read_afterExtra ∧
    roots.map bits = [(1,0,1),(1,0,0)] ∧ returns.map bits = [(3,1,0),(3,0,0)] :=
  by decide +kernel

theorem splits :
    bits (R y (node y x)) ≠ bits (node (R y y) (R y x)) ∧
    bits (L y (node x y)) ≠ bits (node (L y x) (L y y)) ∧
    bits (node y (node (node y x) y)) ≠ bits (node y x) ∧
    bits (node y x) = (3,1,1) := by decide +kernel

def times (f : S → S) : Nat → S | 0 => x | n+1 => f (times f n)
def stages (n : Nat) := [bits (times (L y) n),bits (times (R y) n)]
def test (n : Nat) (u a : List Nat) :=
  stages n == out (List.replicate 2 (case_path.getD (n-1) alg_I)) u a

theorem nativePeriods :
    test 1 [1,0] [1,0] && test 2 read_s2 read_t2 &&
    test 3 read_s3 read_t3 && test 4 read_s4 read_t4 := by decide +kernel

def signed (s : S) : SignedWord 1 :=
  let q := [alg_qX,alg_qY,alg_qZ].getD (code s.1 - 1) (one 1)
  if s.2.1 then mul (⟨fun _ => false,fun _ => false,2⟩ : SignedWord 1) q else q
def states := [x.1,y.1,alg_A].flatMap fun p =>
  [false,true].flatMap fun u => [false,true].map fun a => (p,u,a)
def pairs := states.flatMap fun s => (states.filter fun t => B s.1 t.1).map fun t => (s,t)
def four (f : S → S) (s : S) :=
  let d := f (f s)
  bits d != bits s && bits (f (f d)) == bits s

theorem periods : pairs.length = 96 ∧
    (pairs.all fun (s,t) => four (R t) s && four (L t) s) = true := by decide +kernel

theorem signProjection : (pairs.all fun (s,t) =>
    eqWord (signed (node s t)) (mul (signed s) (signed t)) &&
    bits (node s t) != bits (node t s)) = true := by decide +kernel

theorem cyclicFailures :
    (pairs.filter fun (s,t) => bits (node t (node s t)) != bits s).length = 48 :=
  by decide +kernel

def generated :=
  let z00 := R y x
  let z11 := R x y
  let y11 := R z00 x
  let x11 := R z11 y
  let y10 := R x z11
  let x01 := R y z11
  let z10 := R y10 x
  let y01 := R x01 z00
  let x10 := R y11 z11
  let z01 := R x y11
  [x,x01,x10,x11,y,y01,y10,y11,z00,z01,z10,z11]

theorem reached : generated.map bits = states.map bits ∧
    (generated.map bits).Nodup := by decide +kernel

-- For any fixed actor c one other reading v suffices to refute both
-- carrying equations. The two trees switch places on reversing sides.
theorem everyActor :
    (states.all fun c => states.any fun v =>
      B c.1 v.1 &&
      bits (R c (node c v)) != bits (node (R c c) (R c v)) &&
      bits (L c (node v c)) != bits (node (L c v) (L c c))) = true := by decide +kernel

#print axioms reached
#print axioms everyActor
#print axioms nativeRows
#print axioms splits
#print axioms nativePeriods
#print axioms periods
#print axioms signProjection
#print axioms cyclicFailures
end FourthRows
