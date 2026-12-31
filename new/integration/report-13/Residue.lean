import Std
namespace Residue
def masks14 : List Nat := [0, 0, 0, 3, 3, 12, 12, 65, 516, 4112, 8208, 1, 1, 4, 4, 16, 16, 32, 131, 259, 1036, 2060]
def edges14 : List (List Nat × List Nat) := [([0, 1, 2], [11, 12]), ([11, 12], [3, 4]), ([0, 1, 2], [13, 14]), ([13, 14], [5, 6]), ([0, 1, 2], [15, 16]), ([0, 1, 2], [17]), ([11, 12], [7]), ([3, 4], [18]), ([3, 4], [19]), ([13, 14], [8]), ([5, 6], [20]), ([5, 6], [21]), ([15, 16], [9]), ([15, 16], [10])]
theorem masksChecked14 :
    (edges14.zipIdx.all fun ((l,r),i) =>
       l.all fun x => r.all fun y => (masks14[x]! ^^^ masks14[y]!) == 2^i) = true := by decide
def masks16 : List Nat := [0, 0, 0, 3, 3, 12, 12, 48, 48, 129, 1028, 8208, 1, 1, 4, 4, 16, 16, 64, 259, 515, 2060, 4108, 16432, 32816]
def edges16 : List (List Nat × List Nat) := [([0, 1, 2], [12, 13]), ([12, 13], [3, 4]), ([0, 1, 2], [14, 15]), ([14, 15], [5, 6]), ([0, 1, 2], [16, 17]), ([16, 17], [7, 8]), ([0, 1, 2], [18]), ([12, 13], [9]), ([3, 4], [19]), ([3, 4], [20]), ([14, 15], [10]), ([5, 6], [21]), ([5, 6], [22]), ([16, 17], [11]), ([7, 8], [23]), ([7, 8], [24])]
theorem masksChecked16 :
    (edges16.zipIdx.all fun ((l,r),i) =>
       l.all fun x => r.all fun y => (masks16[x]! ^^^ masks16[y]!) == 2^i) = true := by decide
def word (f : α → Bool) (l : List α) (b : Bool) :=
    l.foldl (fun c j => c != f j) b
theorem parity (f g h : α → Bool) (inc : ∀ a, (f a != g a) = h a)
    (l : List α) (s t : Bool) :
    (word f l s != word g l t) = word h l (s != t) := by
  induction l generalizing s t with
  | nil => rfl
  | cons a l ih =>
    change (word f l (s != f a) != word g l (t != g a)) = word h l ((s != t) != h a)
    rw [ih, ← inc]
    congr 1
    cases s <;> cases t <;> cases f a <;> cases g a <;> decide

theorem forcedSeven (k s m b : Nat) (arms : k=s+m+b)
    (sh : 0<s ∧ s≤2) (len : b≤m) (ports : m≤3)
    (double : s=2 → b≤1) (goal : k≥7) :
    k=7 ∧ s=1 ∧ m=3 ∧ b=3 := by omega
theorem forcedSix (k s m b : Nat) (arms : k=s+m+b)
    (sh : 0<s ∧ s≤2) (len : b≤m) (ports : m≤3)
    (double : s=2 → b=0) (goal : k=6) :
    s=1 ∧ m=3 ∧ b=2 := by omega
theorem fiveChoices (k s m b : Nat) (arms : k=s+m+b)
    (sh : 0<s ∧ s≤2) (len : b≤m) (ports : m≤3)
    (double : s=2 → b=0 ∧ m≤2) (goal : k=5) :
    s=1 ∧ ((m=2 ∧ b=2) ∨ (m=3 ∧ b=1)) := by omega
theorem noPairOfLong (b : Nat) (charge : 2*b < 4) : b≤1 := by omega
theorem count (k m s a j c : Nat) (sz : k=s+a) (u : s≤4*j)
    (v : m≤c+10*(j-c)) (pos : c≤j) : k≤4*j+a ∧ m≤10*j := by omega
theorem slots (k c h l s : Nat) (total : l=2*(h-c)) (pay : s=k)
    (hc : c≤h) (ck : h≤k) (pos : c≥1) : l+s≤3*k-2 := by omega
theorem charge (r k : Nat) (hr : r≥3) :
    2*((r-1)*k+2)-k=(2*r-3)*k+4 := by
  have h : (r-1)*k + k = r*k := by
    simpa [Nat.add_mul] using congrArg (fun x => x*k) (show r-1+1=r by omega)
  have hh : (2*r-3)*k+3*k=2*r*k := by
    simpa [Nat.add_mul] using congrArg (fun x => x*k) (show 2*r-3+3=2*r by omega)
  rw [Nat.mul_assoc] at hh
  omega
theorem test14 : 2*14-6=22 := by decide
theorem test16 : 2*16-7=25 := by decide
theorem midpointGap (a b : Int) : 4*(a*b)+(a-b)*(a-b)=(a+b)*(a+b) := by grind
theorem isolate (a b c q : Int) (width : b-a≤q) (accept : c≥a-2*q)
    (endpoint : c≤b) (sep : c=b ∨ b-c>8*q) : c=b := by omega
end Residue
#print axioms Residue.masksChecked14
#print axioms Residue.masksChecked16
#print axioms Residue.parity
#print axioms Residue.forcedSeven
#print axioms Residue.forcedSix
#print axioms Residue.fiveChoices
#print axioms Residue.noPairOfLong
#print axioms Residue.count
#print axioms Residue.slots
#print axioms Residue.charge
#print axioms Residue.test14
#print axioms Residue.test16
#print axioms Residue.midpointGap
#print axioms Residue.isolate
