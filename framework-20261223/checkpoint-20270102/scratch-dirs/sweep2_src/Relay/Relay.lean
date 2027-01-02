import Std
namespace Contact
abbrev V := Fin 10
abbrev G := List Nat
def vertices := List.finRange 10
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
def g0 : G := [8, 304, 344, 101, 230, 730, 444, 624, 582, 416]
def g1 : G := [8, 304, 336, 465, 238, 722, 444, 632, 590, 416]
def g2 : G := [8, 312, 344, 311, 238, 730, 436, 624, 590, 416]
def g3 : G := [8, 304, 344, 997, 230, 730, 444, 632, 590, 424]
def g4 : G := [8, 304, 344, 405, 238, 722, 436, 632, 590, 416]
def g5 : G := [8, 312, 336, 979, 238, 722, 444, 632, 590, 424]
def g6 : G := [8, 312, 336, 419, 230, 730, 436, 632, 590, 416]
theorem step0 : uniqueMove g0 6 = true ∧ update g0 g1 6 = true := by decide +kernel
theorem step1 : uniqueMove g1 4 = true ∧ update g1 g2 4 = true := by decide +kernel
theorem step2 : uniqueMove g2 5 = true ∧ update g2 g3 5 = true := by decide +kernel
theorem step3 : uniqueMove g3 7 = true ∧ update g3 g4 7 = true := by decide +kernel
theorem step4 : uniqueMove g4 8 = true ∧ update g4 g5 8 = true := by decide +kernel
theorem step5 : uniqueMove g5 7 = true ∧ update g5 g6 7 = true := by decide +kernel
theorem step6 : uniqueMove g6 8 = true ∧ update g6 g3 8 = true := by decide +kernel
theorem indist : (vertices.take 7).all (fun i => (vertices.take 7).all fun j => e g0 i j == e g3 i j) = true ∧ ready g0 7 3 = false ∧ ready g3 7 3 = true := by decide +kernel
#print axioms step0
#print axioms step1
#print axioms step2
#print axioms step3
#print axioms step4
#print axioms step5
#print axioms step6
#print axioms indist
end Contact
