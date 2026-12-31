import Lower

/- Executable structural check. Reparse the historical source into the abstract
   gates used by Lower, derive the expected ordered pulses independently, and
   compare every macro against the compiler export. -/
namespace Audit
open Live
set_option autoImplicit false

def check (p : Bool) (s : String) : IO Unit := do
  if !p then throw (IO.userError s)

def atomLetter : Atom → Char
  | .x => 'x'
  | .y => 'y'
  | .f => '3'
  | .g => '5'
  | .h => '8'

def templates : String := Id.run do
  let mut ans := ""
  for n in [true,false] do
    for p in [Op.neg,Op.copy,Op.and2] do
      ans := ans ++ String.ofList ((words n p).map atomLetter) ++ "\n"
  return ans

structure Input where
  gates : Array (Gate Nat)
  tapped : Array Nat

def source (s : String) : IO Nat := do
  if s == "unit" then return 1
  for (str,b,n) in [("w",0,45588),("code",2,56),("actor",58,6),("undo",64,1)] do
    if s.startsWith str then
      let some i := (s.drop str.length).toString.toNat? | throw (IO.userError s)
      check (i < n && (str != "w" || 65 ≤ i) && str ++ toString i == s) s
      return b+i
  throw (IO.userError s)

def read (path : String) : IO Input := do
  let lines := (← IO.FS.readFile path).splitOn "\n"
  check (lines.take 3 == ["model Joint { case [z0] }","read zero = [0]","read unit = [1]"]) "header"
  let mut labels := #[]
  for (s,n) in [("valid",1),("outcode",56),("outactor",6),("depth",4),("rank",3),
      ("shift",6),("mu",6),("basis",36),("side",10),("digit",60),("letter",60),("rest",560)] do
    for i in [:n] do labels := labels.push (s ++ toString i)
  let mut gates : Array (Gate Nat) := #[]
  let mut taps := #[]
  let mut k := 2
  for line in lines.drop 3 do
    if line == "" then continue
    let ["read",key,"=",rhs] := line.splitOn " " | throw (IO.userError line)
    if k < 65 then
      check ((← source key) == k && (rhs == "[0]" || rhs == "[1]")) key
    else if k < 45588 then
      check (key == "w" ++ toString k && rhs.endsWith ")") line
      let [op,expr] := (rhs.dropEnd 1).toString.splitOn "(" | throw (IO.userError line)
      let [u,v] := expr.splitOn "," | throw (IO.userError line)
      let i ← source u
      let j ← source v
      check (i < j && j < k && (op == "other" || op == "change")) line
      if i == 1 then
        check (op == "other") line
        gates := gates.push ⟨.xorOne,j,j,k⟩
      else
        gates := gates.push ⟨if op == "other" then .xor2 else .and2,i,j,k⟩
    else
      check (taps.size < labels.size && key == labels[taps.size]!) line
      let i ← source rhs
      check (i ≥ 2 && i < 45588) line
      taps := taps.push i
    k := k+1
  check (gates.size == 45523 && taps.size == 808) "gate count or outputs"
  return ⟨gates,taps⟩

abbrev Stream := Array UInt64
def macroOp (t : Nat) (a b : Nat := 65535) : UInt64 :=
  t.toUInt64 ||| (a.toUInt64 <<< 32) ||| (b.toUInt64 <<< 48)
def inv (w : UInt64) := w ^^^ 4294967295

def back (P : Stream) : Stream := P.reverse.map inv

def block (g : Gate Nat) (wire : Nat → Nat) (s : Stream) : Stream :=
  let t := wire g.t
  let a := wire g.a
  let b := wire g.b
  match g.op with
  | .neg => s.push (macroOp t)
  | .copy => s.push (macroOp t a)
  | .xor2 => (s.push (macroOp t b)).push (macroOp t a)
  | .and2 => s.push (macroOp t a b)
  | .or2 => ((s.push (macroOp t a)).push (macroOp t b)).push (macroOp t a b)
  | .xorOne => (s.push (macroOp t a)).push (macroOp t)

def detect (n p t : Nat) : Stream := Id.run do
  if n != 62 then return #[]
  let mut s := #[]
  let mut v := p+56
  for i in [:5] do
    s := block ⟨.or2,v,p+57+i,t+i⟩ id s
    v := t+i
  return s.push (macroOp v)

def expand (src : Input) (n p dst start : Nat) (status : Bool) : IO Stream := do
  let det := detect n p start
  let base := if n == 62 then start+5 else start
  let wire := fun i =>
    if i ≥ 65 then base+(i-65) else if i == 64 && n == 62 then start+4 else p+(i-2)
  let body := src.gates.foldl (fun w g => block g wire w) det
  let readout := src.tapped.map wire
  let mut m := #[]
  if n == 0 then
    for j in [:808] do m := m.push (macroOp (dst+j) readout[j]!)
  else
    let ok := readout[0]!
    if status then m := m.push (macroOp n ok)
    for j in [:n] do
      let target := dst+j
      let arg := p+j
      m := m.push (macroOp target arg)
      if j < 56 then
        let z := readout[j+1]!
        check (z ≥ base && z != ok) "illegal borrow"
        let tmp := macroOp z arg
        m := ((m.push tmp).push (macroOp target z ok)).push (inv tmp)
      else if j < 62 then
        m := m.push (macroOp target ok readout[j+1]!)
      else
        m := m.push (macroOp target ok)
  return body ++ m ++ back body

def stream (src : Input) (n : Nat) : IO Stream := do
  if n == 0 then return ← expand src 0 0 63 871 false
  let w ← expand src n 0 (n+1) (2*n+1) true
  let r ← expand src n (n+1) 0 (2*n+1) false
  let mut s := w ++ r
  for i in [:n] do s := (s.push (macroOp i (n+1+i))).push (macroOp (n+1+i) i)
  return s

def compareBytes (s : Stream) (b : ByteArray) : Option Nat := Id.run do
  if b.size != s.size*8 then return some s.size
  for i in [:s.size] do
    if (b.extract (8*i) (8*i+8)).toUInt64LE! != s[i]! then return some i
  return none

def audit (file dir : String) : IO Unit := do
  check ((← IO.FS.readFile (dir ++ "/words")) == templates) "wrong rank-four word"
  let model ← read file
  for (mode,n) in [("taps",0),("raw",63),("edge",62)] do
    let expected ← stream model n
    let bytes ← IO.FS.readBinFile (dir ++ "/" ++ mode)
    if let some i := compareBytes expected bytes then
      throw (IO.userError s!"{mode} mismatch at {i}")
    let i := 8*(expected.size/2)
    check (compareBytes expected (bytes.set! i (bytes[i]! ^^^ 1)) == some (expected.size/2)) "mutation"
    IO.println s!"Lean macro audit {mode} confirmed {expected.size} addressed operations, midpoint mutation rejected."

end Audit

def main (args : List String) : IO Unit := do
  let [path,dir] := args | throw (IO.userError "Pass Joint.obl and stream directory")
  Audit.audit path dir
