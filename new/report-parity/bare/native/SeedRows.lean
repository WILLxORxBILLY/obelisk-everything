import SeedCert

/- Trace the two original turns on each side. The only leaves are X and
   Z. Reading a tree never feeds its residue into the dictionary. -/
namespace SeedRows
open ObeliskDictionary Cert_Seed
set_option autoImplicit false

abbrev P := Fin 2 → Bool
abbrev B := pairD modelD
abbrev T := turnProfile modelD
def x : P := atomProfile 0
def z : P := atomProfile 1
def code (p : P) := (p 0).toNat + 2*(p 1).toNat
def rotate (p : P) := T x (T z p)
def back (p q : P) := B (rotate p) q

theorem cycle :
    [x,z,alg_J].map code = [1,2,3] ∧
    [x,z,alg_J].map (code ∘ rotate) = [2,3,1] ∧
    ([x,z,alg_J].all fun a => [x,z,alg_J].all fun b =>
      B a b == (code a != code b) &&
      back a b == (code (rotate a) != code b)) = true := by decide +kernel

structure Reading where
  profile : P
  label : Nat
  nodes : List (Nat × Nat)

def seed (p : P) : Reading := ⟨p,0,[]⟩
def join (u v : Reading) : Reading :=
  let a := u.profile
  let b := v.profile
  let fired := B a b
  let tag := if fired then (u.label + v.label + (if back a b then 2 else 1)) % 3 else u.label
  let log := if fired then u.nodes ++ v.nodes ++ [(code a,code b)] else u.nodes
  ⟨T b a,tag,log⟩

def triples := [(x,z,x),(z,x,z),(x,z,z),(z,x,x)]
def left (t : P × P × P) :=
  let (u,v,c) := t
  join (join (seed u) (seed v)) (seed c)
def right (t : P × P × P) :=
  let (u,v,c) := t
  join (join (seed u) (seed c)) (join (seed v) (seed c))
def rows := triples.map left ++ triples.map right
def inputs := triples ++ triples
def coded (ps qs : List P) := ps.zipWith (fun p q => (code p,code q)) qs
def backwards (ps qs : List P) := ps.zipWith (fun p q => (back p q).toNat) qs

theorem routing :
    case_u.map code = inputs.map (fun t => code t.1) ∧
    case_v.map code = inputs.map (fun t => code t.2.1) ∧
    case_actor.map code = inputs.map (fun t => code t.2.2) ∧
    rows.map Reading.nodes =
      (coded case_p case_q).zipWith (fun a b => [a,b]) (coded case_r case_s) ∧
    case_ends.map code = (case_left ++ case_right).map code ∧
    case_ends.map code = rows.map (fun w => code w.profile) := by decide +kernel

theorem fold :
    read_rev1 = backwards case_p case_q ∧
    read_rev2 = backwards case_r case_s ∧
    read_isZero = rows.map (fun w => (w.label == 0).toNat) ∧
    read_isOne = rows.map (fun w => (w.label == 1).toNat) ∧
    read_isTwo = rows.map (fun w => (w.label == 2).toNat) ∧
    rows.map (fun w => (code w.profile,w.label)) =
      [(2,2),(1,1),(1,0),(2,0),(2,1),(1,2),(1,0),(2,0)] := by decide +kernel

-- Each of the nine readings has a representative using only the two seeds.
def allNine : List Reading :=
  let a := seed x
  let b := seed z
  let j1 := join a b
  let j2 := join b a
  let z2 := join j1 a
  [a,join j2 b,join b j1,b,join a j2,z2,join a z2,j1,j2]

theorem reached :
    allNine.map (fun w => (code w.profile,w.label)) =
    [(1,0),(1,1),(1,2),(2,0),(2,1),(2,2),(3,0),(3,1),(3,2)] := by decide +kernel

#print axioms cycle
#print axioms routing
#print axioms fold
#print axioms reached
end SeedRows
