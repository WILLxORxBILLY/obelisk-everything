import LocalCert

namespace LocalRows
open Cert_Local ObeliskDictionary
set_option autoImplicit false
abbrev P := Fin 2 → Bool
abbrev S := Nat × Nat
def code (p : P) := (p 0).toNat + 2*(p 1).toNat
def decode (ps : List P) (b : List Nat) := (ps.map code).zip b
def X : S := (1,1)
def Y : S := (2,1)
def node (s t : S) : S :=
  let k := 6 - s.1 - t.1
  (k, if k == 3 then s.2*t.2 else 0)
def turn (left : Bool) (c s : S) :=
  if s.1 == c.1 then s else if left then node c s else node s c
def a := node X Y
def b := node Y X
def bank := [X,Y,a,node Y a,node X a,node (node X a) (node Y a)]
def actors := [X,Y,a,b]

theorem reached :
    bank = decode case_bank read_mark ∧
    bank = [(1,1),(2,1),(3,1),(1,0),(2,0),(3,0)] ∧
    actors.map Prod.fst = case_actors.map code := by decide +kernel

def pairs := bank.flatMap fun u => (bank.filter fun v => u.1 != v.1).map fun v => (u,v)
def profile (s : S) : P := case_bank.getD (s.1-1) alg_A

theorem dictionary : pairs.length = 24 ∧
    (pairs.all fun (s,t) =>
      bank.contains (node s t) && pairD modelD (profile s) (profile t) &&
      code (turnProfile modelD (profile t) (profile s)) == (node s t).1) = true :=
  by decide +kernel

def prior (l : Bool) (c u v : S) := turn l c (node u v)
def later (l : Bool) (c u v : S) := node (turn l c u) (turn l c v)
theorem nativeRows : ∀ l : Bool,
    (actors.map fun c => turn l c X) = decode case_fromX read_first ∧
    (actors.map fun c => turn l c Y) = decode case_fromY read_second ∧
    (actors.map fun c => prior l c X Y) = decode case_target read_before ∧
    (actors.map fun c => later l c X Y) = decode case_joined read_after :=
  by decide +kernel

def carries (l : Bool) (c : S) :=
  pairs.all fun (u,v) => prior l c u v == later l c u v

theorem tests : ∀ l : Bool,
    carries l X = true ∧ carries l Y = true ∧
    prior l a X Y = (3,1) ∧ later l a X Y = (3,0) ∧
    bank.map (carries l) = [true,true,false,true,true,false] := by decide +kernel

#print axioms reached
#print axioms dictionary
#print axioms nativeRows
#print axioms tests
end LocalRows
