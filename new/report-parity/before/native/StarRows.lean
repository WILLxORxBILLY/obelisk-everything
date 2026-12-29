import StarCert

/- The same four old probes, then three new ones. Only the
   old-to-new column matters for a query with old leaves. -/
namespace StarRows
open ObeliskDictionary Cert_Star
set_option autoImplicit false

def bit (n i : Nat) := n.testBit i
def p (n : Nat) := bit n 0 ^^ bit n 1
def q (n : Nat) := bit n 0 ^^ bit n 2
def f (n : Nat) := p n && q n
def oldCols := [8,8,8,7]
def fits (cols : List Nat) :=
  [(fun _ : Nat => false),p,q].any fun g => cols.all fun c => g c == f c

theorem anyTwo :
    ((List.range 16).all fun a => (List.range 16).all fun b =>
      fits (oldCols ++ [a,b])) = true := by decide +kernel

def col (j : Fin 7) :=
  (modelD 0 j).toNat + 2*(modelD 1 j).toNat +
  4*(modelD 2 j).toNat + 8*(modelD 3 j).toNat
def cols := List.ofFn col

theorem nativeColumns :
    cols = oldCols ++ [2,4,6] ∧
    cols.map (fun n => (p n).toNat) = read_p ∧
    cols.map (fun n => (q n).toNat) = read_q ∧
    cols.map (fun n => (f n).toNat) = read_f ∧
    read_f = [0,0,0,0,0,0,1] ∧ fits cols = false := by decide +kernel

def mask (n : Nat) (i : Fin 7) := bit n i.val
def row (n : Nat) := profileAt modelD (mask n)
def even (r : Fin 7 → Bool) := !(r 4 ^^ r 5 ^^ r 6)
theorem obstruction :
    ((List.finRange 7).all fun i => even (modelD i)) = true ∧
    read_even = [0,0,0,0,0,0,0] ∧
    ((List.range 128).all fun n => even (row n) &&
      (List.ofFn (row n)).map Bool.toNat != read_f) = true :=
  by decide +kernel

#print axioms anyTwo
#print axioms nativeColumns
#print axioms obstruction
end StarRows
