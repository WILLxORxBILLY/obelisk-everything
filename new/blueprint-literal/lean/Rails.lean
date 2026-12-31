import Init
namespace Rails
set_option autoImplicit false
set_option maxRecDepth 4000
set_option maxHeartbeats 8000000
/- Adjacent-pair alternating form, integer little-endian vectors.
   Only 1 and 2 are authorized at word boundaries. -/
def swap (x : Nat) := ((x &&& 21) <<< 1) ||| ((x &&& 42) >>> 1)
def hit (x y : Nat) : Bool :=
  let z := swap x &&& y
  z.testBit 0 ^^ z.testBit 1 ^^ z.testBit 2 ^^ z.testBit 3 ^^ z.testBit 4 ^^ z.testBit 5
def turn (x y : Nat) : Nat := if hit x y then x ^^^ y else y
theorem reversible :
    ((List.range 16).all fun x => (List.range 16).all fun y =>
      turn x y < 16 && turn x (turn x y) == y) = true := by decide
def rail (b : Bool) : Nat := if b then 2 else 1
def actor (x y : Bool) : Char → Nat
  | 'x' => rail x
  | 'y' => rail y
  | '3' => 3
  | '5' => 5
  | '8' => 8
  | _ => 0
abbrev Row := Bool × Bool × Bool
def start (r : Row) := rail r.2.2
def execute (s : List Char) (r : Row) (z : Nat) :=
  s.foldl (fun v c => turn (actor r.1 r.2.1 c) v) z
def four : List Row := [(false,false,false),(false,true,false),(true,false,false),(true,true,false)]
def eight : List Row := four ++ (four.map fun r => (r.1, r.2.1,true))
def width (rows : List Row) (s : List Char) :=
  (List.range (s.length+1)).foldl (fun m i =>
    max m (rows.map (fun r => execute (s.take i) r (start r))).eraseDups.length) 0
def check (rows : List Row) (word : String) (dest : Bool → Bool → Bool → Bool) (peak : Nat) :=
  let s := word.toList
  width rows s == peak &&
    rows.all fun r =>
      let z := rail (dest r.1 r.2.1 r.2.2)
      execute s r (start r) == z && execute s.reverse r z == start r
theorem toggle : check eight "3" (fun _ _ z => !z) 2 = true := by decide
theorem add : check eight "x358x5x5x853x3" (fun x _ z => x ^^ z) 3 = true := by decide
theorem copy : check four "x35x5x3" (fun x _ _ => x) 2 = true := by decide
theorem negate : check four "x35x5x" (fun x _ _ => !x) 2 = true := by decide
theorem xorGate : check four "35x85yx5x85yx3" (fun x y _ => x ^^ y) 3 = true := by decide
theorem andGate : check four "3x5y585x5y385" (fun x y _ => x && y) 3 = true := by decide
theorem orGate : check four "xyx5x385x5y385" (fun x y _ => x || y) 3 = true := by decide

#print axioms reversible
#print axioms toggle
#print axioms add
#print axioms copy
#print axioms negate
#print axioms xorGate
#print axioms andGate
#print axioms orGate

/- Independent small exact rank checks. Single-bit pivots are masks.
   On leaf/leaf joins the middle digit has no forbidden names. -/
def mask (r : Nat) := r ^^^ (r &&& (r-1))
def drop (x p : Nat) := x % p + p * (x/(p+p))
def endD (x z : Nat) :=
  let p := mask (swap x)
  let d := drop z p
  if hit x z then d else d - 1 - (if drop x p < d then 1 else 0)
def middleD (x y z : Nat) :=
  let a := swap x
  let p := mask a
  let b := swap z
  let q := mask (if (b &&& p) = 0 then b else b ^^^ a)
  drop (drop y (max p q)) (min p q)
def leaf (x z : Nat) := 63 + 32 * (x-1) + endD x z
def pair (x y z : Nat) :=
  2079 + (x-1)*992 + (if hit x z then 480 else 0) + 16*endD x z + middleD x y z
def allowed (x y z : Nat) :=
  (x != z && hit x y && hit y z && [x,y,z].all fun k => 0 < k && k < 64)
theorem rectangle :
    allowed 10 11 15 ∧ allowed 10 11 9 ∧ allowed 2 11 15 ∧ allowed 2 11 9 ∧
    (leaf 10 11,leaf 2 11,leaf 11 15,leaf 11 9) = (356,100,390,387) ∧
    (pair 10 11 15,pair 10 11 9,pair 2 11 15,pair 2 11 9) =
    (11089,11553,3665,3617) := by decide
theorem refusal :
    hit 10 11 ∧ hit 11 10 ∧ ¬ allowed 10 11 10 ∧
    allowed 10 11 15 ∧ allowed 2 11 10 ∧ allowed 2 11 15 := by decide
theorem junction :
    allowed 10 11 15 ∧ allowed 10 14 15 ∧
    pair 10 11 15 = 11089 ∧ pair 10 14 15 = 11090 ∧
    (10 ^^^ 11,11 ^^^ 15,10 ^^^ 14,14 ^^^ 15) = (1,4,4,1) := by decide
theorem innerCollapse :
    (10 ^^^ 1,11 ^^^ 1,10 ^^^ 4) = (11,10,14) ∧
    hit 10 11 ∧ hit 11 10 ∧ hit 10 14 ∧
    ¬ allowed 10 11 10 ∧ allowed 11 10 14 ∧ (10 : Nat) ≠ 14 := by decide
theorem basis :
    turn 3 1 = 2 ∧
    ([1,3,5,8].map fun i => [1,3,5,8].map (hit i)) =
    [[false,true,false,false],[true,false,true,false],[false,true,false,true],[false,false,true,false]]
    := by decide
#print axioms rectangle
#print axioms refusal
#print axioms junction
#print axioms innerCollapse
#print axioms basis
end Rails
