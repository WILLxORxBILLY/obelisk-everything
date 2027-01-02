import Std
namespace ReturnLock

def step (m x : Nat) : Nat :=
  let t := (m &&& x)
  let u := t ^^^ (t >>> 4)
  let v := u ^^^ (u >>> 2)
  x / 2 + 128 * ((v ^^^ (v >>> 1)) % 2)

def packet (m x : Nat) : Nat := step m (step m (step m (step m x)))

def sparse (r x : Nat) : Bool :=
  let z := x % 16
  let w := z &&& (z - 1)
  if r == 1 then w == 0 else w &&& (w - 1) == 0

def hides (m r x : Nat) : Nat → Bool
  | 0 => true
  | n+1 => sparse r x && hides m r (packet m x) n

def cycle (m r x : Nat) : Nat → Nat → Bool
  | 0, y => y == x
  | n+1, y => sparse r y && cycle m r x n (packet m y)

def runs : List (Nat × Nat × Nat) :=
  [(1,1,2),(17,1,3),(41,8,5),(57,10,17),(69,1,3),(85,1,5),(109,4,9),(125,6,7),
   (131,2,7),(147,20,3),(171,5,2),(187,2,15),(199,3,3),(215,9,17),(239,1,5),(255,1,9)]

set_option maxHeartbeats 50000000
set_option maxRecDepth 4096

theorem two : (runs.all fun (m,x,n) => x != 0 && cycle m 2 x n x) = true := by decide +kernel
theorem old : cycle 41 1 8 5 8 = true := by decide +kernel
theorem short : hides 187 1 68 6 = true ∧ hides 109 1 32 8 = true := by decide +kernel

def protectedAll (m n : Nat) : Bool :=
  (List.range 256).all (fun x => x == 0 || !(hides m 1 x n))
theorem fast : protectedAll 187 7 = true := by decide +kernel
theorem shared : protectedAll 109 9 = true := by decide +kernel

#print axioms two
#print axioms old
#print axioms short
#print axioms fast
#print axioms shared
end ReturnLock
