import Std
namespace Meter
-- Integer log units and exact residue decoding on a finite interval.
theorem gap (a b e f z L : Nat) 
 (le : a ≤ b) (aa : z+a*L=e) (bb : z+b*L=f) :
 f-e=(b-a)*L := by
 rw [←aa,←bb,Nat.add_sub_add_left]
 have h := congrArg (fun v => v * L) (Nat.sub_add_cancel le)
 dsimp at h
 rw [Nat.add_mul] at h
 omega
theorem exact (a b lo N : Nat) (ha : lo ≤ a) (hb : lo ≤ b)
 (ua : a < lo+N) (ub : b < lo+N) (eq : a%N=b%N) : a=b := by
 have x := Nat.mod_add_div a N
 have y := Nat.mod_add_div b N
 rcases Nat.lt_trichotomy (a/N) (b/N) with h|h|h
 · have t := Nat.mul_le_mul_left N (show a/N+1 ≤ b/N from h)
   rw [Nat.mul_add,Nat.mul_one] at t
   omega
 · rw [h] at x
   omega
 · have t := Nat.mul_le_mul_left N (show b/N+1 ≤ a/N from h)
   rw [Nat.mul_add,Nat.mul_one] at t
   omega
theorem parity (a b n : Nat) (h : a%2=b%2) (p : a/2%n=b/2%n)
 (ab : a < b+2*n) (ba : b < a+2*n) : a=b := by
 have x := exact (a/2) (b/2) (min (a/2) (b/2)) n (by omega) (by omega)
     (by omega) (by omega) p
 omega
#print axioms gap
#print axioms exact
#print axioms parity
end Meter
