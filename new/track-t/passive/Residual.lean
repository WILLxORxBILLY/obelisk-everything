import Std
namespace TrackT.Residual

-- Binary jets in t = X+1. Bits 0..7 encode the coefficients through degree 7.
def productAux : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | k+1, x, y =>
    (if y%2=1 then x else 0) ^^^ productAux k ((2*x)%256) (y/2)
def mul (x y : Nat) := productAux 8 x y

def paths : Nat → Nat × Nat
  | 0 => (1,2)
  | k+1 => let (x,y) := paths k
           (y,(mul 3 y) ^^^ x)
def Q (i : Nat) := (paths i).1

-- Division by a unit using U^8 = 1 in the binary jet ring.
def inv (u : Nat) :=
  let a := mul u u
  mul (mul a a) (mul a u)

def probe (i a h u : Nat) : Bool :=
  let top := mul 3 (mul u (Q i))
  let quotient := mul top (inv (h / 2))
  (quotient / 2^a) % 2 != u%2

-- R here is encoded in t, so its constant bit is R(1).
def localCheck (s r : Nat) : Bool :=
  let g := Q s
  let h := Q (s-1)
  let f := mul 3 (mul h r)
  let v := (mul f (inv g))%8
  let u := (f ^^^ (mul g v))/8
  let H := 1 ^^^ mul 3 (mul g g)
  (v/4 != r/4) || (u%2 != r%2) ||
    (if s%3=2 then probe (s-1) 2 H u || probe (s+2) 4 H u
     else probe (s+1) 2 H u || probe (s-2) 4 H u)

def reps := [2,3,5,6,8,9,11,12,14,15,17,18,20,21,23,24]
def rs := [1,2,3,4,5,6,7]
theorem jetPeriod : paths 24 = paths 0 := by decide
set_option maxHeartbeats 4000000 in
theorem allJets : reps.all (fun s => rs.all (localCheck s)) = true := by
  decide +kernel

theorem excluded (s r : Nat) (hs : s ∈ reps) (hr : r ∈ rs) :
    localCheck s r = true := by
  have h := List.all_eq_true.mp allJets s hs
  exact List.all_eq_true.mp h r hr

-- Row count after dividing and eliminating, followed by the last impulse.
theorem missing (f n eta rho : Nat) (a : eta ≤ f) (b : rho ≤ eta) (c : 1 ≤ n) :
    f + 2*n - ((2*n-1)+(f-eta)+rho) = 1 + eta - rho := by omega
theorem saturation (f n : Nat) (h : 1 ≤ n) :
    (2*n-1) + f + 1 = f+2*n := by omega

#print axioms jetPeriod
#print axioms allJets
#print axioms excluded
#print axioms missing
#print axioms saturation
end TrackT.Residual
