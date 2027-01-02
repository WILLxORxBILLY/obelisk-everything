import Std
namespace Transfer
def H := [71,139,177,160]
def D := [252,68,187,128,199,229,162,3]
def I := [64,81,218,140,203,22,157,224]
def colors := [64,81,218,140,203,22,157,224,140,157,22,81,224,203,64,218,
  157,140,22,64,224,218,81,203,157,64,203,81,22,218,140,224]
def f (x b : Nat) : Nat × Nat :=
  if b < 4 then
    let a := b + 4*(x%2)
    let t := if x < 2 then a ^^^ 1 else [5,0,2,7,6,4,1,3][a]!
    (2*(x/2)+t/4,t%4)
  else if b < 6 then (2*(x/2)+b-4,4+x%2)
  else (2*(b-6)+x%2,6+x/2)
def col (j k : Nat) :=
  let x := j/8
  let b := j%8
  let (y,c) := f x b
  match k with
  | 0 => (H[x]!,D[b]!)
  | 1 => (H[x]!,colors[j]!)
  | 2 => (D[c]!,colors[j]!)
  | _ => (D[c]!,H[y]!)
set_option maxRecDepth 20000
set_option maxHeartbeats 4000000
theorem reversible : ((List.range 4).all fun k =>
  ((List.range 32).map fun i => col i k).eraseDups.length == 32) = true := by decide +kernel
theorem collisions :
    (f 0 0).1 = (f 0 1).1 ∧ (f 0 4).2 = (f 2 4).2 := by decide +kernel

def parity (a : Nat) := ((a ^^^ (a >>> 1) ^^^ (a >>> 2) ^^^ (a >>> 3) ^^^
   (a >>> 4) ^^^ (a >>> 5) ^^^ (a >>> 6) ^^^ (a >>> 7)) &&& 1)
def mult (x : Nat) (r : List Nat) : Nat :=
  ((x%2)*r[0]!) ^^^ ((x/2%2)*r[1]!) ^^^ ((x/4%2)*r[2]!) ^^^ ((x/8%2)*r[3]!) ^^^
  ((x/16%2)*r[4]!) ^^^ ((x/32%2)*r[5]!) ^^^ ((x/64%2)*r[6]!) ^^^ ((x/128%2)*r[7]!)
def B (x y : Nat) := parity (mult x [22,41,73,134,97,146,148,104] &&& y)
def Q (x : Nat) := parity (mult x [1,3,5,14,17,50,84,232] &&& x)
def turn (a x : Nat) := x ^^^ (B a x * a)
def hit (u v : Nat) :=
  let a := u ^^^ v
  (Q a == 1 && B a u == 1 && turn a u == v && turn a v == u)
theorem contacts : ((List.range 32).all fun j =>
    let a := col j 0
    let b := col j 3
    hit a.2 colors[j]! && hit a.1 b.1 && hit colors[j]! b.2) = true := by decide +kernel
def test (L : List Nat) (h i : Nat) :=
  L.all fun x => Q x == 1 && B 71 x == h && B 221 x == i
theorem flags : (test H 0 0 && test D 1 0 && test I 1 1 &&
    ((H ++ D ++ I).eraseDups.length == 20) && colors.all (fun x => I.contains x)) = true := by
  decide +kernel
theorem singleGrant {α : Type} (p : α → Prop)
    (one : ∀ x y, p x → p y → x = y) (a b : α)
    (old : p a) (other : b ≠ a) : ¬ p b :=
  fun grant => other (one b a grant old)
theorem replayLoss {α : Type} (t : α → α) (inv : ∀ x, t (t x) = x)
    (x : α) (progress : t x ≠ x) : t (t x) ≠ t x := by
  rw [inv]; exact Ne.symm progress
#print axioms reversible
#print axioms collisions
#print axioms contacts
#print axioms flags
#print axioms singleGrant
#print axioms replayLoss
end Transfer
