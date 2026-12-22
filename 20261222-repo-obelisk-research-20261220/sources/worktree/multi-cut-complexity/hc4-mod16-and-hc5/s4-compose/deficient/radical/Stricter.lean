import Obelisk
open Obelisk
namespace ExactLift
set_option maxHeartbeats 9000000
set_option maxRecDepth 16000
#print axioms Obelisk.recovery_iff_constant_on_fibres
def vrank (R : List Nat) : Nat :=
  (R.foldl (fun (bs : List Nat) x =>
    let y := bs.foldl (fun a b => min a (a ^^^ b)) x
    if y = 0 then bs else bs ++ [y]) []).length
def bit (m : Nat) := (m % 2 == 1)
def par (x : Nat) :=
  let x := x ^^^ (x >>> 16)
  let x := x ^^^ (x >>> 8)
  let x := x ^^^ (x >>> 4)
  let x := x ^^^ (x >>> 2)
  bit (x ^^^ (x >>> 1))
def ev (M : List Nat) (u v : Nat) : Bool :=
  (M.zipIdx).foldl (fun t p => t ^^ BinarySign.crossing (u.testBit p.2) (par (v &&& p.1))) false
theorem rowBit (x y : Bool) : BinarySign.crossing x y = (x && y) :=
  BinarySign.crossing_eq_and x y
#print axioms rowBit
def lifts (j : Nat) := [4 + j % 4, 8 + (j / 4) % 4, 16 + (j / 16) % 4]
def X : List Nat := [8,4,2,1,0]
def Y (b : Bool) : List Nat := if b then [28,20,3,1,3] else [28,20,27,5,7]
def Z : List Nat := [24,0,0,1,1]
def add (v w : List Nat) := List.zipWith (fun i j => i ^^^ j) v w
def family (b : Bool) := [X,Y b,add X (Y b),Z,add X Z,add (Y b) Z,add (add X (Y b)) Z]
def seen (b : Bool) :=
  let G := X ++ Y b ++ Z
  let V := X.take 2 ++ (Y b).take 2 ++ Z.take 2
  let H := [((Y b)[0]?.getD 0 <<< 5) ||| 8 ||| (24 <<< 10), ((Y b)[1]?.getD 0 <<< 5) ||| 4]
  ((family b).map (fun M => (vrank M,vrank (M.take 2))), vrank G,vrank V,vrank H)
theorem agree : seen false = seen true ∧ seen true =
    ([(4,2),(4,2),(4,2),(2,1),(4,2),(4,2),(4,2)],5,3,2) := by decide +kernel
#print axioms agree
def hit (b : Bool) := (List.range 64).any (fun j =>
  [X,Y b,Z].all (fun M => (lifts j).all (fun u => (lifts j).all (fun v => !(ev M u v)))))
theorem exact : hit false = false ∧ hit true = true := by decide +kernel
#print axioms exact
theorem miss : ¬ ∃ d : {r // ∃ g, seen g = r} → Bool,
    ∀ g, d ⟨seen g,g,rfl⟩ = hit g := by
  intro h
  have hh := (recovery_iff_constant_on_fibres seen hit).mp h false true agree.1
  rw [exact.1,exact.2] at hh
  contradiction
#print axioms miss
theorem decode (b : Bool) : ((Y b)[2]?.getD 0 == 3) = hit b := by
  cases b
  · rw [exact.1]; decide
  · rw [exact.2]; decide
#print axioms decode
end ExactLift
