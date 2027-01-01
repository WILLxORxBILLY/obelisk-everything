import Std
namespace Version

-- Encode a target by the parity mask on the independent first four H actors.
-- Each earlier hit on a different actor toggled the requested bit.
def grow (s : List Nat) : Nat → List (List Nat)
| 0 => [s.reverse]
| n+1 => ([0,1,2,3] : List Nat).flatMap fun i =>
    if s.count i < 2 && ((i + s.length - s.count i) % 2 == 0)
    then grow (i :: s) n else []

def paths := grow [] 8

def visit : Nat → List Nat → List Nat
| x, [] => [x]
| x, a :: l => x :: visit (if a == 4 then x else x ^^^ 2^a) l

def masks (s : List Nat) := visit 0 (s.take 4 ++ [4] ++ s.drop 4)
def wt (x : Nat) := (List.range 4).foldl (fun w i => w + (x / 2^i) % 2) 0
def levels (s : List Nat) := (masks s).map wt
def distinct (l : List Nat) := l.eraseDups.length == l.length
def perm4 := (List.range 4).flatMap fun a =>
  (List.range 4).flatMap fun b => (List.range 4).flatMap fun c =>
  (List.range 4).filterMap fun d =>
    if distinct [a,b,c,d] then some [a,b,c,d] else none

abbrev P := List Nat
def run (down silent : List P) : Nat → List Nat → List Nat
| _, [] => []
| x, [_] => [x]
| x, i :: j :: l =>
    let y := if i < j then x else if i == j then (silent[i]!.getD x 99)
             else (down[j]!.getD x 99)
    x :: run down silent y (j :: l)

def passes (down silent : List P) (w : List Nat) :=
  let a := (masks w).zip (run down silent 0 (levels w))
  a.length == 10 && a.eraseDups.length == 10

def block (mid mx : Nat) := paths.filter fun w =>
  let l := levels w
  l[4]! == mid && l.foldl max 0 == mx

def first := (perm4.filter (fun a => a[0]! == 1)).flatMap fun a =>
  perm4.map fun b => [a,b]
def second := first.filter fun ab => perm4.any fun r =>
  (block 0 2).all (passes ab [r])
def third := second.flatMap fun ab => perm4.filterMap fun r =>
  if (block 2 2).all (passes ab [[],[],r]) then some (ab,r) else none
def fourth := third.filter fun p => perm4.any fun c =>
  (block 2 3).all (passes (p.1 ++ [c]) [[],[],p.2])

def down5 := [[1,0,2,4,3],[2,3,0,1,4],[4,0,2,3,1],[0,1,2,3,4]]
def refusal5 := [[0,2,1,3,4],[],[0,2,4,1,3],[],[4,0,1,2,3]]
def short (w : List Nat) := distinct (w.take 4)
def half (w : List Nat) :=
  let l := masks w
  distinct (l.take 5) && distinct (l.drop 5)

def census := [paths.length, (paths.filter short).length, perm4.length, first.length,
  second.length, third.length, fourth.length]
theorem elimination : census = [44,16,24,144,32,20,0] := by native_decide
theorem upper : paths.all (passes down5 refusal5) = true := by native_decide
theorem oneBit : (paths.filter short).all half = true := by native_decide
#print axioms elimination
#print axioms upper
#print axioms oneBit
end Version
