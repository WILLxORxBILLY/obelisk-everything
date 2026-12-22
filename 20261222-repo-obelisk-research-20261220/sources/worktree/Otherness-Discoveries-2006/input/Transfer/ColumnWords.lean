import Words
import Channels

/-!
A finite compiler for two columns. The compiler uses only letter lookup,
sign comparison and list concatenation. Integer coordinates enter the
proof of its meaning. Words denote products, with the rightmost step
acting first.
-/
namespace Obelisk.Transfer.ColumnWords
open Obelisk.Grouping Obelisk.Grouping.Orbit Obelisk.Transfer.Shears
open Obelisk.Grouping.CountFromContrast (Column response flipPair dot_raw count)
open Obelisk.Transfer.Words (Word bag)
open Obelisk.Transfer.Channels (column)

inductive Gate where
  | control | advance | undoControl | undoAdvance
  deriving DecidableEq

abbrev Plan := List Gate × List Gate

open Gate

/-- Five possible emissions. The row is a reference letter. -/
def unsigned : Basis → Basis → Plan
  | .a, .b | .s, .t => ([control], [advance, advance])
  | .b, .a | .t, .s => ([undoControl], [undoAdvance, undoAdvance])
  | .a, .s | .t, .a | .s, .b | .t, .b => ([advance], [undoControl])
  | .s, .a | .a, .t | .b, .s | .b, .t => ([undoAdvance], [control])
  | _, _ => ([], [])

def entry (i j : Atom) : Plan :=
  if i.2 == j.2 then unsigned i.1 j.1 else unsigned j.1 i.1

def join (x y : Plan) : Plan := (x.1 ++ y.1, x.2 ++ y.2)

def row (i : Atom) : Word → Plan
  | [] => ([], [])
  | j :: w => join (entry i j) (row i w)

def compile : Word → Word → Plan
  | [], _ => ([], [])
  | i :: p, w => join (row i w) (compile p w)

def undo : Gate → Gate
  | .control => undoControl
  | .advance => undoAdvance
  | .undoControl => Gate.control
  | .undoAdvance => advance

def inverse (xs : List Gate) := xs.reverse.map undo

def loop (p w : Word) : List Gate :=
  let (xs, ys) := compile p w
  xs ++ ys ++ inverse xs ++ inverse ys

/- Semantics of the finite gate lists. -/
def step : Gate → Form
  | .control => u
  | .advance => v
  | .undoControl => u⁻¹
  | .undoAdvance => v⁻¹

def run : List Gate → Form
  | [] => 1
  | g :: gs => step g * run gs

def execute (P : Plan) := (run P.1, run P.2)

def programs (p w : Word) := execute (compile p w)

theorem append (xs ys : List Gate) : run (xs ++ ys) = run xs * run ys := by
  induction xs with
  | nil => simp [run]
  | cons g gs ih => simp [run, ih, mul_assoc]

theorem run_inverse (xs : List Gate) : run (inverse xs) = (run xs)⁻¹ := by
  have reversed (g : Gate) : step (undo g) = (step g)⁻¹ := by
    cases g <;> simp [step, undo]
  induction xs with
  | nil => simp [inverse, run]
  | cons g gs ih =>
    unfold inverse at *
    simp only [List.reverse_cons, List.map_append, List.map_cons, List.map_nil,
      append, run, reversed, ih, mul_one, mul_inv_rev]

theorem commands (i j : Atom) :
    let r := response (flipPair (Bags.record i)) (Bags.record j)
    execute (entry i j) = (u ^ r.1 * v ^ r.2, u ^ (-r.2) * v ^ (2*r.1)) := by
  dsimp only
  rw [(steps _).1, (steps _).2, (steps _).1, (steps _).2]
  obtain ⟨m,k⟩ := i
  obtain ⟨n,l⟩ := j
  cases m <;> cases n <;> cases k <;> cases l <;> rfl

def project (P : Form × Form) : Column × Column := ((P.1.a, P.1.b), (P.2.a, P.2.b))

private theorem project_join (P Q : Plan) :
    project (execute (join P Q)) = project (execute P) + project (execute Q) := by
  simp only [join, execute, append]
  rfl

private def expected (z x : Bags.Bag) :=
  (response (flipPair z) x, response (flipPair z) (H x))

private theorem project_entry (i j : Atom) :
    project (execute (entry i j)) = expected (Bags.record i) (Bags.record j) := by
  rw [commands, expected, CountFromContrast.response_matrix]
  rw [(steps _).1, (steps _).2, (steps _).1, (steps _).2]
  simp [project, mul_def]

private theorem right_add (z x y : Bags.Bag) :
    expected z (x+y) = expected z x + expected z y := by
  simp [expected, response, dot_raw, H]
  repeat' first | constructor | ring

private theorem left_add (x y z : Bags.Bag) :
    expected (x+y) z = expected x z + expected y z := by
  simp [expected, response, dot_raw, H, flipPair]
  repeat' first | constructor | ring

private theorem project_row (i : Atom) (w : Word) :
    project (execute (row i w)) = expected (Bags.record i) (bag w) := by
  induction w with
  | nil => simp [row, bag, expected, response, dot_raw, H]; rfl
  | cons j w ih => rw [row, project_join, project_entry, ih, bag, right_add]

theorem projected (p w : Word) :
    project (programs p w) =
      (response (flipPair (bag p)) (bag w), response (flipPair (bag p)) (H (bag w))) := by
  change project (execute (compile p w)) = expected (bag p) (bag w)
  induction p with
  | nil => simp [compile, bag, expected, response, dot_raw, H, flipPair]; rfl
  | cons i p ih => rw [compile, project_join, project_row, ih, bag, left_add]

theorem columns (p w : Word) : ∃ c d : ℤ, programs p w =
    (column (response (flipPair (bag p)) (bag w)) c,
     column (response (flipPair (bag p)) (H (bag w))) d) := by
  refine ⟨(programs p w).1.c, (programs p w).2.c, ?_⟩
  have h := projected p w
  unfold project at h
  rw [← (Prod.mk.inj h).1, ← (Prod.mk.inj h).2]
  rfl

theorem quadratic (p w : Word) :
    K (programs p w).1 (programs p w).2 = central (count (bag p) (bag w)) := by
  obtain ⟨c,d,h⟩ := columns p w
  rw [h]
  exact Channels.quadratic _ _ c d

theorem loop_count (p w : Word) : run (loop p w) = central (count (bag p) (bag w)) := by
  simp only [loop, append, run_inverse]
  exact quadratic p w

end Obelisk.Transfer.ColumnWords
#print axioms Obelisk.Transfer.ColumnWords.commands
#print axioms Obelisk.Transfer.ColumnWords.columns
#print axioms Obelisk.Transfer.ColumnWords.quadratic
#print axioms Obelisk.Transfer.ColumnWords.loop_count
