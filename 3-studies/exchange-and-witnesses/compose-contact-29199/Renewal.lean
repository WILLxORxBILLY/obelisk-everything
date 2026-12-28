import Std
namespace Renewal
abbrev V := Fin 8
abbrev G := List Nat
def vertices := List.finRange 8
def e (g : G) (i j : V) := (g[i.val]!).testBit j.val
def degree (g : G) (i : V) := (vertices.filter (e g i)).length
def ready (g : G) (a b : V) :=
  e g a b && vertices.any (fun i => e g b i && degree g i == 1) &&
  ((vertices.filter (fun i => e g a i && e g b i && decide (degree g i < degree g a))).length == 1)
def uniqueMove (g : G) (a : V) := vertices.all fun i => vertices.all fun j =>
  ready g i j == (i == a && j == 3)
def update (g h : G) (a : V) := vertices.all fun i => vertices.all fun j =>
  e h i j == (e g i j ^^ (i == 3 && j != 3 && e g a j) ^^ (j == 3 && i != 3 && e g a i))
set_option maxHeartbeats 12000000
set_option maxRecDepth 8192

def swap (i : V) : V := if i == 4 then 7 else if i == 7 then 4 else i
def twin (g : G) := vertices.all fun i => vertices.all fun j => e g i j == e g (swap i) (swap j)
def pairReady (g : G) := vertices.all fun i => vertices.all fun j =>
  ready g i j == ((i == 4 || i == 7) && j == 3)
def chosen (g old : G) (pulse : Bool) (a : V) := vertices.all fun i => vertices.all fun j =>
  (ready g i j && (pulse ^^ e old i j)) == (i == a && j == 3)
theorem anonymous (select : V → Bool) (h : ∀ i, select (swap i) = select i) :
    select 4 = select 7 := (h 4).symm
theorem repeat_or_switch (prior pulse : Bool) :
    ((prior ^^ pulse) == prior) = !pulse := by cases prior <;> cases pulse <;> rfl
def branches : G := [8, 176, 208, 209, 238, 210, 188, 126]
theorem forkMenu : pairReady branches = true ∧ twin branches = true := by decide +kernel
def s00 : G := [8, 176, 216, 229, 230, 218, 188, 126]
def s01 : G := [8, 176, 208, 81, 238, 210, 188, 118]
def s02 : G := [8, 184, 216, 183, 238, 218, 180, 126]
def s03 : G := [8, 176, 216, 101, 230, 218, 188, 118]
theorem edge00 : uniqueMove s00 6 = true ∧ update s00 s01 6 = true := by decide +kernel
theorem edge01 : uniqueMove s01 4 = true ∧ update s01 s02 4 = true := by decide +kernel
theorem edge02 : uniqueMove s02 5 = true ∧ update s02 s03 5 = true := by decide +kernel
theorem edge03 : uniqueMove s03 6 = true ∧ update s03 branches 6 = true := by decide +kernel
theorem lag0 : twin s03 = true ∧ twin s02 = true ∧ chosen branches s01 false 4 = true ∧ chosen branches s01 true 7 = true := by decide +kernel
def s10 : G := [8, 176, 208, 209, 238, 210, 188, 126]
def s11 : G := [8, 184, 216, 55, 238, 218, 180, 118]
def s12 : G := [8, 176, 216, 229, 230, 218, 188, 126]
def s13 : G := [8, 176, 208, 81, 238, 210, 188, 118]
def s14 : G := [8, 184, 216, 183, 238, 218, 180, 126]
def s15 : G := [8, 176, 216, 101, 230, 218, 188, 118]
theorem edge10 : pairReady s10 = true ∧ update s10 s11 4 = true := by decide +kernel
theorem edge11 : uniqueMove s11 5 = true ∧ update s11 s12 5 = true := by decide +kernel
theorem edge12 : uniqueMove s12 6 = true ∧ update s12 s13 6 = true := by decide +kernel
theorem edge13 : uniqueMove s13 4 = true ∧ update s13 s14 4 = true := by decide +kernel
theorem edge14 : uniqueMove s14 5 = true ∧ update s14 s15 5 = true := by decide +kernel
theorem edge15 : uniqueMove s15 6 = true ∧ update s15 branches 6 = true := by decide +kernel
theorem lag1 : twin s15 = true ∧ twin s14 = true ∧ chosen branches s13 false 4 = true ∧ chosen branches s13 true 7 = true := by decide +kernel
def s20 : G := [8, 176, 208, 209, 238, 210, 188, 126]
def s21 : G := [8, 184, 216, 167, 230, 218, 180, 126]
def s22 : G := [8, 176, 216, 117, 238, 218, 188, 118]
def s23 : G := [8, 176, 208, 193, 230, 210, 188, 126]
def s24 : G := [8, 184, 216, 183, 238, 218, 180, 126]
def s25 : G := [8, 176, 216, 101, 230, 218, 188, 118]
theorem edge20 : pairReady s20 = true ∧ update s20 s21 7 = true := by decide +kernel
theorem edge21 : uniqueMove s21 5 = true ∧ update s21 s22 5 = true := by decide +kernel
theorem edge22 : uniqueMove s22 6 = true ∧ update s22 s23 6 = true := by decide +kernel
theorem edge23 : uniqueMove s23 7 = true ∧ update s23 s24 7 = true := by decide +kernel
theorem edge24 : uniqueMove s24 5 = true ∧ update s24 s25 5 = true := by decide +kernel
theorem edge25 : uniqueMove s25 6 = true ∧ update s25 branches 6 = true := by decide +kernel
theorem lag2 : twin s25 = true ∧ twin s24 = true ∧ chosen branches s23 false 7 = true ∧ chosen branches s23 true 4 = true := by decide +kernel
#print axioms anonymous
#print axioms repeat_or_switch
#print axioms forkMenu
#print axioms edge00
#print axioms edge01
#print axioms edge02
#print axioms edge03
#print axioms lag0
#print axioms edge10
#print axioms edge11
#print axioms edge12
#print axioms edge13
#print axioms edge14
#print axioms edge15
#print axioms lag1
#print axioms edge20
#print axioms edge21
#print axioms edge22
#print axioms edge23
#print axioms edge24
#print axioms edge25
#print axioms lag2
end Renewal
