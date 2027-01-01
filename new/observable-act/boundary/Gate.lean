import Receipt
namespace Gate
open Receipt
set_option maxHeartbeats 16000000
set_option maxRecDepth 12000
-- p is the coefficient vector of X xor X0. w is W in the same basis.
def step (a p w : V) : V × V :=
  (if dot (row p ^^^ 5) a then p ^^^ a else p, turn a w)

def grant (neg : Bool) (p w a : V) : Bool :=
  let r := mark w
  if a == 15 then p == 15 && !r else
  let hot := dot (row p ^^^ 5) a
  let active := hot && (dot p a == r)
  let fork := r && (p == 7 || p == 13)
  let picked := if b 15 w == neg then (4 : V) else (1 : V)
  active && (!fork || a == picked)

def menu (neg : Bool) (p w : V) :=
  ([1,2,4,8,15] : List V).filter (grant neg p w)

-- A fuel expiry while a command remains enabled produces an invalid witness [0].
def expand (neg : Bool) (p w : V) (k : Nat) : List (List V) :=
  let S := menu neg p w
  if S.isEmpty then [[]] else
  match k with
  | 0 => [[0]]
  | n+1 => S.flatMap fun a =>
      let u := step a p w
      (expand neg u.1 u.2 n).map (a :: ·)

def oddInv : List V → Bool
  | [] => false
  | a :: s => ((s.filter (fun c => c < a)).length % 2 == 1) ^^ oddInv s

def endAt (s : List V) := s.foldl (fun u a => step a u.1 u.2) (0,14)
def valid (neg : Bool) (s : List V) :=
  let u := endAt s
  let paid := s.filter (· != 15)
  s.length == 9 && s[4]? == some 15 && paid.length == 8 &&
  ([1,2,4,8] : List V).all (fun a => paid.count a == 2) &&
  oddInv paid == neg && u.1 == 0 && mark u.2 && b 14 u.2 == !neg &&
  (menu neg u.1 u.2).isEmpty

theorem both (neg : Bool) :
    (expand neg 0 14 9).length = 8 ∧
    (expand neg 0 14 9).all (valid neg) = true := by
  cases neg <;> decide

#print axioms both
end Gate
