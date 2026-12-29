import SevenCert

/- Restrict the archived eight-port table to its old principal block.
   All witnesses below use this same table, including the final probe X. -/
namespace SevenRows
open ObeliskDictionary Cert_Seven
set_option autoImplicit false
abbrev Matrix (n : Nat) := Fin n → Fin n → Bool
abbrev Mask (n : Nat) := Fin n → Bool
variable {n : Nat}

def old : Matrix 7 := fun i j => modelD i.castSucc j.castSucc
def bits (s : Nat) : Mask n := fun i => s.testBit i.val
def pack (s : Mask n) := (List.finRange n).foldl
  (fun a i => if s i then a + 2^i.val else a) 0
def row (d : Matrix n) (s : Nat) := pack (profileAt d (bits s))
def intervals (k : Nat) :=
  (List.range k).flatMap fun w => (List.range (k-w)).map fun i => (2^(w+1)-1)*2^i
def first := case_reached.map pack
def last := case_grown.map pack

-- Construct each interval of length at least two from its left
-- endpoint and the shorter interval remaining to its right.
def steps (k : Nat) := (List.range (k-1)).flatMap fun w =>
  (List.range (k-w-1)).map fun i => (2^i,(2^(w+1)-1)*2^(i+1))
def build (d : Matrix n) (seen : List Nat) : List (Nat × Nat) → List Nat
  | [] => seen
  | (i,j)::todo =>
    if seen.contains i && seen.contains j && pairD d (bits i) (bits j) then
      build d (seen ++ [pack (produceProfile d (bits i) (bits j))]) todo
    else []
def generate (d : Matrix n) := build d
  ((List.finRange n).map fun i => pack (atomProfile i)) (steps n)
def closed (d : Matrix n) (s : List Nat) :=
  s.all fun a => s.all fun b =>
    !pairD d (bits a) (bits b) || s.contains (pack (otherProfile (bits (n := n) a) (bits b)))

theorem oldClosure :
    first.length = 28 ∧ first = intervals 7 ∧ generate old = first ∧
    closed old (intervals 7) = true ∧ (first.map (row old)).Nodup :=
  by decide +kernel

theorem newClosure :
    last.length = 36 ∧ last = intervals 8 ∧ generate modelD = last ∧
    closed modelD (intervals 8) = true := by decide +kernel

theorem collision :
    case_twins.map pack = [1,84] ∧ pack alg_R = 85 ∧
    row old 1 = 2 ∧ row old 84 = 2 ∧
    row modelD 1 = 2 ∧ row modelD 84 = 130 ∧ read_tx = [0,1] ∧
    first.contains 1 = true ∧ first.contains 84 = false := by decide +kernel

theorem separate :
    case_bank.map pack = last ++ [84] ∧
    ((last ++ [84]).map (row modelD)).Nodup ∧
    read_charge = List.replicate 37 1 := by decide +kernel

-- X reads the coefficient of G. The native decoder uses only the
-- four old answer columns D,E,F,G and pointwise Boolean operations.
theorem decoder :
    read_qx = first.map (fun s => (s.testBit 6).toNat) ∧ read_decoder = read_qx :=
  by decide +kernel

-- The first seven entries of the old bank are the singleton probes.
-- So an old query matching X would need to have old row 64.
theorem noOldQuery :
    first.take 7 = [1,2,4,8,16,32,64] ∧
    read_qx.take 7 = [0,0,0,0,0,0,1] ∧
    read_annihilator = [0,0,0,0,0,0,0,1] ∧
    (List.range 128).filter (fun i => row old i == 0) = [0,85] ∧
    ((List.range 128).map (row old)).contains 64 = false := by decide +kernel

#print axioms oldClosure
#print axioms newClosure
#print axioms collision
#print axioms separate
#print axioms decoder
#print axioms noOldQuery
end SevenRows
