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

def sourceIndex (s : String) : IO Nat := do
  if s == "zero" then return 0
  if s == "unit" then return 1
  for (key,base,width) in [("code",2,56),("actor",58,6),("undo",64,1),("w",0,45588)] do
    if s.startsWith key then
      let n ← readNat (s.drop key.length).toString
      requireOk (n < width && (key != "w" || n ≥ 65)) s
      return base+n
  throw (IO.userError s)

def audit (path matrix : String) : IO Unit := do
  -- Columns in matrix: 63 literal inputs, then 808 outputs in tap order.
  let mut planes := Array.replicate 871 (0 : Nat)
  let mut rows := 0
  for s in (← IO.FS.readFile matrix).splitOn "\n" do
    if s.isEmpty then continue
    let mut pos := 0
    for z in s.splitOn " " do
      let mut x ← readNat z
      let width := match pos with
        | 0 | 64 => 56
        | 56 | 120 | 133 | 139 => 6
        | 126 => 4
        | 130 => 3
        | 145 => 36
        | 181 => 10
        | 191 | 251 => 60
        | 311 => 560
        | _ => 1
      requireOk (pos+width ≤ 871) "excess data"
      for k in [pos:pos+width] do
        if x % 2 == 1 then planes := planes.modify k (· + 2^rows)
        x := x/2
      requireOk (x == 0) "field overflow"
      pos := pos+width
    requireOk (pos == 871) "missing tap"
    rows := rows+1
  requireOk (rows == 260) "unexpected case count"
  let mask := 2^rows-1
  let mut wires := #[0,mask]
  let mut tap := 0
  let mut products := 0
  let mut names := #[]
  for (key,n) in [("valid",1),("outcode",56),("outactor",6),("depth",4),("rank",3),
                  ("shift",6),("mu",6),("basis",36),("side",10),("digit",60),
                  ("letter",60),("rest",560)] do
    for k in [:n] do names := names.push (key ++ toString k)
  let file := (← IO.FS.readFile path).splitOn "\n"
  requireOk (file.take 3 == ["model Joint { case [z0] }","read zero = [0]","read unit = [1]"]) "header"
  for line in file.drop 3 do
    if line.isEmpty then continue
    let ["read",key,"=",rhs] := line.splitOn " " | throw (IO.userError line)
    let idx := wires.size
    if idx < 65 then
      requireOk ((← sourceIndex key) == idx && (rhs == "[0]" || rhs == "[1]")) key
      wires := wires.push planes[idx-2]!
    else if idx < 45588 then
      requireOk (key == "w" ++ toString idx) key
      let [op,expr] := rhs.splitOn "(" | throw (IO.userError rhs)
      requireOk ((op == "change" || op == "other") && expr.endsWith ")") rhs
      let [a,b] := (expr.dropEnd 1).toString.splitOn "," | throw (IO.userError rhs)
      let i ← sourceIndex a
      let j ← sourceIndex b
      requireOk (i < idx && j < idx) "forward dependency"
      if op == "change" then products := products+1
      let v := gate (op == "change") wires[i]! wires[j]!
      wires := wires.push v
    else
      let i ← sourceIndex rhs
      requireOk (i < idx && tap < 808 && key == names[tap]!) key
      let check := if tap == 0 then mask else planes[63]!
      requireOk ((wires[i]! &&& check) == planes[tap+63]!) ("disagreement " ++ key)
      tap := tap+1
  requireOk (tap == 808 && products == 13501) "wrong gate or tap count"
  IO.println s!"Lean source replay matched {rows} cases, {products} products, {wires.size-65-products} XORs and {tap} taps (validity alone on refusal)."
end GateReplay

def main (args : List String) : IO Unit := do
  let [path,matrix] := args | throw (IO.userError "expected source and test matrix")
  GateReplay.audit path matrix
