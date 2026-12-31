import Init
/-!
Independent executable audit of the emitted straight-line program.
Each arbitrary precision natural carries one wire across all replay lanes.
The pointwise identity below is kernel checked. Parsing, IO, and the actual
evaluation are executable checks, not a proof of the historical interpreter.
-/
namespace GateReplay
def gate (prod : Bool) (x y : Nat) := if prod then x &&& y else x ^^^ y
theorem lane (prod : Bool) (x y i : Nat) :
    (gate prod x y).testBit i =
    if prod then (x.testBit i && y.testBit i) else (x.testBit i ^^ y.testBit i) := by
  cases prod
  · exact Nat.testBit_xor _ _ _
  · exact Nat.testBit_and _ _ _

def requireOk (b : Bool) (msg : String) : IO Unit :=
  if b then pure () else throw (IO.userError msg)

def readNat (s : String) : IO Nat := do
  let some n := s.toNat? | throw (IO.userError s)
  return n

def idx (s : String) (pins : Array String) : IO Nat := do
  if s == "zero" then return 0
  if s == "unit" then return 1
  if s.startsWith "w" then
    let n ← readNat (s.drop 1).toString
    requireOk (n ≥ pins.size + 2) s
    return n
  let some i := pins.idxOf? s | throw (IO.userError s)
  return i+2

def verify (path data : String) : IO Unit := do
  let lines := (← IO.FS.readFile data).splitOn "\n"
  let hdr::rows := lines | throw (IO.userError "empty")
  let [size,ins,outs] := hdr.splitOn " " | throw (IO.userError "header")
  let n ← readNat size
  let p ← readNat ins
  let q ← readNat outs
  let mask := 2^n-1
  let mut names := #[]
  let mut planes := #[]
  for row in rows do
    if row.isEmpty then continue
    let [name,x] := row.splitOn " " | throw (IO.userError row)
    names := names.push name
    let z ← readNat x
    requireOk (z ≤ mask) name
    planes := planes.push z
  requireOk (p+q == names.size && names[p]! == "valid0") hdr
  let pins := names.extract 0 p
  let mut wires := #[0,mask]
  let mut tap := 0
  let mut ands := 0
  let file := (← IO.FS.readFile path).splitOn "\n"
  requireOk (file.take 3 == ["model Literal { case [z0] }","read zero = [0]","read unit = [1]"]) "header"
  for line in file.drop 3 do
    if line.isEmpty then continue
    let ["read",key,"=",rhs] := line.splitOn " " | throw (IO.userError line)
    let pos := wires.size
    if pos < p+2 then
      requireOk (key == pins[pos-2]! && (rhs == "[0]" || rhs == "[1]")) key
      requireOk ((planes[pos-2]!).testBit 0 == (rhs == "[1]")) ("binding " ++ key)
      wires := wires.push planes[pos-2]!
    else if key == "w" ++ toString pos then
      requireOk (tap == 0) key
      let [op,expr] := rhs.splitOn "(" | throw (IO.userError rhs)
      requireOk ((op == "change" || op == "other") && expr.endsWith ")") rhs
      let [a,b] := (expr.dropEnd 1).toString.splitOn "," | throw (IO.userError rhs)
      let i ← idx a pins
      let j ← idx b pins
      requireOk (i < pos && j < pos) "forward dependency"
      if op == "change" then ands := ands+1
      let v := gate (op == "change") wires[i]! wires[j]!
      wires := wires.push v
    else
      let i ← idx rhs pins
      requireOk (i < pos && tap < q && key == names[tap+p]!) key
      requireOk (wires[i]! == planes[tap+p]!) ("disagreement " ++ key)
      tap := tap+1
  requireOk (tap == q) "tap count"
  IO.println s!"{path} {n} lanes, {ands} products, {wires.size-p-2-ands} XORs, {tap} taps"

end GateReplay

def main (args : List String) : IO Unit := do
  let [dir] := args | throw (IO.userError "expected audit directory")
  for label in ["","Stride","Wide"] do
   for cmd in ["Load","Join","Split","Open"] do
    let op := label ++ cmd
    GateReplay.verify ("native/" ++ op ++ ".obl") (dir ++ "/" ++ op ++ ".txt")
