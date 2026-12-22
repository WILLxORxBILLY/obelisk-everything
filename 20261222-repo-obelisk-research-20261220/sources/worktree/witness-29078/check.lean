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
