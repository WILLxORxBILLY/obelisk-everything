import Obelisk
open Obelisk
namespace Last105
set_option maxHeartbeats 12000000
set_option maxRecDepth 16000
#print axioms Obelisk.recovery_iff_constant_on_fibres
def par (x : Nat) : Bool :=
  let x := x ^^^ (x >>> 32)
  let x := x ^^^ (x >>> 16)
  let x := x ^^^ (x >>> 8)
  let x := x ^^^ (x >>> 4)
  let x := x ^^^ (x >>> 2)
  (x ^^^ (x >>> 1)) % 2 == 1
def z2 : Nat := 12297829382473034410
def z3 : Nat := 14757395258967641292
def z5 : Nat := 17361641481138401520
def z11 : Nat := 18374966859414961920
def z12 : Nat := 18446462603027742720
def z16 : Nat := 18446744069414584320
def one : Nat := 18446744073709551615
def p : Nat := 0x62a0a0204c000000
def s25 : Nat := 0xc240800020600000
def m := z5 &&& (one ^^^ z3) &&&
  (one ^^^ ((z11 ^^^ z12) &&& (one ^^^ z16)) ^^^ (z2 &&& z16))
def y := z11 &&& z3
def u := z2 ^^^ y ^^^ one
def v := z5 ^^^ y ^^^ one
def V := [z11,z3,u,z16,v,z12,one]
def a := y ^^^ z11 ^^^ z3 ^^^ u ^^^ v ^^^ z12
def b := (u &&& z16) ^^^ z11 ^^^ z3 ^^^ u ^^^ z16 ^^^ v ^^^ z12
def c := (v &&& z12) ^^^ z11 ^^^ u ^^^ z16 ^^^ v ^^^ z12
def G := [b &&& c,c &&& a,a &&& b]
def Z := ([a,b,c,one].flatMap fun t => V.map fun z => t &&& z) ++ G
def rhs := p ^^^ (a &&& b &&& c)
def dual : List Nat := [71305343,0,2336533528852,0,0,2336462227819,0,
  68159520,0,2336547291209,0,0,2336479135849,0,6291567,0,23200366,0,0,16908801,0]
def checks (i j : Nat) : Bool :=
  let d := dual[7*i+j]!
  let h := m &&& V[j]!
  (!par d) && (par (d &&& rhs) == par (h &&& G[i]!)) &&
  (List.range 31).all fun k =>
    (par (d &&& Z[k]!) == (k / 7 == i && par (h &&& V[k%7]!)))
theorem controls : m = 0x1010101030000030 ∧ par (m &&& s25) = true ∧
    par (p &&& y) = true ∧
    V.all (fun x => [one,a,b,c,p].all fun t => !(par (m &&& x &&& t))) = true := by
  decide
#print axioms controls
theorem dualRows :
    (List.range 3).all (fun i => (List.range 7).all (checks i)) = true := by
  decide
#print axioms dualRows
def flat := (z2 ^^^ z3) &&& (z2 ^^^ z5 ^^^ z11 ^^^ z16)
def obs (x : Bool) := par (m &&& (s25 ^^^ (if x then flat else 0)))
theorem separates : obs false = true ∧ obs true = false := by decide
#print axioms separates
theorem needBit {R : Type} (record : Bool → R) (eq : record false = record true) :
    ¬ ∃ d : {r // ∃ x, record x = r} → Bool, ∀ x, d ⟨record x,x,rfl⟩ = obs x := by
  intro hd
  have h := (recovery_iff_constant_on_fibres record obs).mp hd false true eq
  rw [separates.1,separates.2] at h
  contradiction
#print axioms needBit
theorem repair {R : Type} (record : Bool → R) (x : Bool) :
    (record x, obs x).2 = obs x := rfl
#print axioms repair
end Last105
