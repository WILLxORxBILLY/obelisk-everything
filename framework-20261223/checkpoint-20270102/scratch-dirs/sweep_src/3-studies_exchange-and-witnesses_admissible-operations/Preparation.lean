import Extension
namespace Preparation
open Calibration Extension
abbrev Z := D × D × D

def hit (q z : Z) : Z :=
  if (pair q.1 z.1 != pair q.2.1 z.2.1) != pair q.2.2 z.2.2 then
    (add q.1 z.1, add q.2.1 z.2.1, add q.2.2 z.2.2)
  else z

def blank (x : D) : Z := (x,0,0)
def tag (x : D) := (encode x).2
def two (x : D) := hit (4,2,0) (hit (1,3,0) (blank x))
def three (x : D) := hit (5,2,0) (hit (1,1,0) (hit (5,0,0) (blank x)))
def four (x : D) :=
  hit (4,2,2) (hit (4,0,0) (hit (1,1,1) (hit (1,0,0) (blank x))))
def current (z : Z) : E := (z.1,z.2.1)

theorem prepared : ∀ x : D,
    (current (two x) = encode (two x).1 ∧ tag (two x).1 = tag x ∧ (two x).2.2 = 0) ∧
    (current (three x) = encode (three x).1 ∧ tag (three x).1 = tag x ∧
      (three x).2.2 = 0) ∧ four x = (x,tag x,tag x) := by decide +kernel

theorem obstruction : omega (encode 2) (encode 8) ≠ pair 2 8 := by decide

theorem reuse (w : List D) (ok : ∀ a ∈ w, a ≠ 0) (x : D) :
    run (current (two x)) w = encode (visible (two x).1 w) ∧
    run (current (four x)) w = encode (visible x w) := by
  rw [(prepared x).1.1, (prepared x).2.2]
  exact ⟨words w ok _,words w ok _⟩

#print axioms prepared
#print axioms obstruction
#print axioms reuse
end Preparation
