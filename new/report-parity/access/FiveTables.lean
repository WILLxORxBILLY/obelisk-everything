import Init
namespace FiveTables
set_option autoImplicit false

-- First four positions have six arbitrary comparisons. The entries to
-- position four are then forced by even degree. Rows are five-bit masks.
def row (a b c d : Nat) := a + 2*b + 4*c + 8*d + 16*(a^^^b^^^c^^^d)

def table (m : Nat) :=
  let a := (m.testBit 0).toNat
  let b := (m.testBit 1).toNat
  let c := (m.testBit 2).toNat
  let d := (m.testBit 3).toNat
  let e := (m.testBit 4).toNat
  let f := (m.testBit 5).toNat
  let p := row 0 a b c
  let q := row a 0 d e
  let r := row b d 0 f
  let s := row c e f 0
  [p,q,r,s,p^^^q^^^r^^^s]

def tables := ((List.range 64).map table).filter fun r => r.all (· != 0)
def distinct := tables.filter fun r => r.eraseDups.length == 5

def answer (r : List Nat) :=
  ((1 + ((r.map fun t => ((List.range 5).filter t.testBit).length).sum / 2)) % 2) == 1

def run (word r : List Nat) :=
  let v := word.foldl (fun v i => if v.testBit i then v ^^^ r[i]?.getD 0 else v)
    (r[0]?.getD 0)
  v.testBit 0

def short := [1,0,2,3,4,1,4,3,2,0,1,0,2,3,4]
def full := [1,0,2,3,2,4,3,2,4,2,0,1,2,3,2,4,3,2,4,2]

set_option maxHeartbeats 2000000

theorem counts : tables.length = 38 ∧ distinct.length = 28 ∧
    (tables.filter answer).length = 16 := by decide +kernel

theorem uniform : (tables.all fun r => run full r == answer r) = true := by decide +kernel

theorem smaller : (distinct.all fun r => run short r == answer r) = true := by decide +kernel

#print axioms counts
#print axioms uniform
#print axioms smaller
end FiveTables
