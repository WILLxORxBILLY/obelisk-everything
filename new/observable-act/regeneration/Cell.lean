import Std
namespace Cell
set_option maxHeartbeats 48000000
set_option maxRecDepth 10000
abbrev V := BitVec 8
def row (x : V) : V :=
  (if x.getLsbD 0 then 22 else 0) ^^^ (if x.getLsbD 1 then 41 else 0) ^^^
  (if x.getLsbD 2 then 73 else 0) ^^^ (if x.getLsbD 3 then 134 else 0) ^^^
  (if x.getLsbD 4 then 97 else 0) ^^^ (if x.getLsbD 5 then 146 else 0) ^^^
  (if x.getLsbD 6 then 148 else 0) ^^^ (if x.getLsbD 7 then 104 else 0)
def hot (a x : V) : Bool :=
  let y := row a &&& x
  (y.getLsbD 0 ^^ y.getLsbD 1 ^^ y.getLsbD 2 ^^ y.getLsbD 3) ^^
  (y.getLsbD 4 ^^ y.getLsbD 5 ^^ y.getLsbD 6 ^^ y.getLsbD 7)
def turn (a x : V) := if hot a x then x ^^^ a else x
abbrev Symbol := BitVec 2
def enc (s : Symbol) : V :=
  if s == 0 then 10 else if s == 1 then 36 else if s == 2 then 80 else 126
def centers (s : Symbol) := [enc s, enc s ^^^ 1, enc s ^^^ 128]
def faults : List V := [0,1,2,4,8,16,32,64,128]
def receive (s : Symbol) := (centers s).flatMap fun x => faults.map (fun e => x ^^^ e)
def ready (x : V) (s : Symbol) := (centers s).filter (fun y => hot x y)
theorem separate (s t : Symbol) :
    ((receive s).any (fun x => (receive t).contains x)) = (s == t) := by
  decide +revert
theorem recovery (s t : Symbol) :
    (receive s).all (fun x => !(ready x t).isEmpty &&
      (ready x t).all (fun y => (turn (x ^^^ y) x == y) && (x != y) && (centers t).contains y)) = true := by
  decide +revert
#print axioms separate
#print axioms recovery
end Cell
