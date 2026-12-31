import Std
/- Independent finite certificates and a general telescoping inequality. -/
namespace RingPrice
set_option autoImplicit false
set_option maxHeartbeats 12000000
set_option maxRecDepth 100000
abbrev S := Fin 8
abbrev Bit := Fin 2
abbrev Choice := Fin 4
def phi (s : S) : Nat := [3,2,5,1,4,6,0,5][s.val]!
def step (s : S) (b : Bit) : S := ⟨(2*s.val+b.val)%8,by omega⟩
def mismatch (s : S) (b : Bit) (a : Choice) :=
  (if s.val/4 == (if a.val==0 || a.val==3 then 1 else 0) then 0 else 1) +
  (if s.val/2%2 == (if a.val==1 || a.val==3 then 1 else 0) then 0 else 1) +
  (if b.val == (if a.val==2 || a.val==3 then 1 else 0) then 0 else 1)
def triple (a : Choice) := if a.val == 3 then 1 else 0
theorem localPrice : ∀ s b a, 1 + phi (step s b) ≤
    phi s + 5*mismatch s b a + 7*triple a := by decide +kernel

abbrev Trace := List (Bit × Choice)
def stop : S → Trace → S
  | s, [] => s
  | s, (b,_)::l => stop (step s b) l
def misses : S → Trace → Nat
  | _, [] => 0
  | s, (b,a)::l => mismatch s b a + misses (step s b) l
def bad : Trace → Nat
  | [] => 0
  | (_,a)::l => triple a + bad l
theorem openPrice (s : S) (l : Trace) :
    l.length + phi (stop s l) ≤ phi s + 5*misses s l + 7*bad l := by
  induction l generalizing s with
  | nil => simp [stop,misses,bad]
  | cons a l ih =>
    obtain ⟨b,c⟩ := a
    have h := localPrice s b c
    specialize ih (step s b)
    simp only [List.length_cons,stop,misses,bad]
    omega
theorem closedPrice (s : S) (l : Trace) (h : stop s l = s) :
    l.length ≤ 5*misses s l + 7*bad l := by
  have t := openPrice s l
  rw [h] at t
  omega
-- Exact-wire parity recurrence, including the exceptional orbit.
def tailBit (s : S) : Bit := ⟨(1+s.val/4+s.val/2%2)%2,by omega⟩
def shift (s : S) := step s (tailBit s)
def roll (s : S) : Nat → S
  | 0 => s
  | n+1 => shift (roll s n)
theorem parity : ∀ s b a, mismatch s b a = 0 → step s b = shift s := by decide +kernel
theorem cycle : ∀ s, roll s 7 = s ∧
    (∀ k : Fin 6, roll s (k.val+1) = s → s = 7) ∧
    (roll s 9 = s → s = 7) := by decide +kernel
theorem witness :
    ∃ s : S, ∃ l : Trace, stop s l = s ∧ l.length = 9 ∧
      misses s l = 2 ∧ bad l = 0 := by
  -- start at 110, choose the first available index in 110001000
  exact ⟨6,[(0,0),(0,0),(1,2),(0,0),(0,1),(0,0),(1,2),(1,2),(0,1)],by decide⟩
def equalPairs (x y z : Bool) :=
  ((xor x y).toNat + (xor y z).toNat + (xor z x).toNat)
theorem bus : ∀ x y z, equalPairs x y z = (if x=y ∧ y=z then 0 else 2) := by decide
#print axioms localPrice
#print axioms closedPrice
#print axioms parity
#print axioms cycle
#print axioms witness
#print axioms bus
end RingPrice

namespace Detector
-- Images of two transverse contractions and their adjoints.
def col (m : Nat) (x : Nat) := (m &&& x) ^^^
    (if (m &&& x).testBit 0 ^^ (m &&& x).testBit 1 ^^ (m &&& x).testBit 2 ^^
        (m &&& x).testBit 3 ^^ (m &&& x).testBit 4 ^^ (m &&& x).testBit 5 then m else 0)
def vec (i : Nat) :=
    (if i.testBit 0 then col 35 5 else 0) ^^^
    (if i.testBit 1 then col 28 5 else 0) ^^^
    (if i.testBit 2 then col 35 10 else 0) ^^^
    (if i.testBit 3 then col 28 10 else 0)
theorem rankFour : (List.range 16).all (fun i => i == 0 || vec i != 0) = true := by decide +kernel
theorem miss (t : Nat) : 4096^t * 37^t = 2368^t * 64^t := by
  rw [← Nat.mul_pow,← Nat.mul_pow]
#print axioms rankFour
#print axioms miss
end Detector


namespace Joint
set_option maxRecDepth 100000
set_option maxHeartbeats 16000000
-- Truth masks of the 3 rows and 3 columns of the parity-pair array.
def names := [7,56,448,73,146,292]
def ones (m : Nat) := ((List.range 9).map fun j => (m.testBit j).toNat).sum
def scale := 1000000000000
-- W = scale * 6 * (z + a FN + b FP), rounded upward at parameter level.
def W (m h : Nat) :=
  6*399220449120 + 2*1020285853787*(3-ones (m &&& h)) +
  613572958754*(ones m - ones (m &&& h))
abbrev test (m : Nat) :=
  (names.map (fun h => (6*scale*scale + W m h - 1) / W m h)).sum ≤ 6*scale
theorem allOutputs : ((List.range 512).all fun m => decide (test m)) = true := by decide +kernel
theorem upper : 5*399220449120 + 1020285853787 + 613572958754 < 5*725992211630 := by decide
theorem reciprocal (a w : Nat) (hw : 0 < w) :
    a ≤ w*((a+w-1)/w) := by
  have h := Nat.mod_add_div (a+w-1) w
  have g := Nat.mod_lt (a+w-1) hw
  omega
#print axioms allOutputs
#print axioms upper
#print axioms reciprocal
end Joint

namespace Charts
def bit (x i : Nat) := x.testBit i
def parity (x : Nat) := bit x 0 ^^ bit x 1 ^^ bit x 2 ^^ bit x 3 ^^ bit x 4
def dot (x y : Nat) := parity (x &&& y)
def hits (x : Nat) (l : List Nat) := (l.filter fun a => dot x a).length
def charts := [[7,8,16],[2,4,25],[21,22,28]]
def ok (x : Nat) := x < 32 ∧ (charts.all (fun l => hits x l == 1)) = true
theorem single : ∀ i : Fin 32, (charts.all (fun l => hits i.val l == 1)) = true →
    (dot i.val 4 && dot i.val 5) = false := by decide +kernel
theorem impossible (l : List Nat) (h : ∀ i ∈ l, ok i) :
    (l.foldr (fun i t => xor (dot i 4 && dot i 5) t) false) ≠ dot 4 5 := by
  induction l with
  | nil => decide
  | cons i l ih =>
    have a := h i (by simp)
    have b := single ⟨i,a.1⟩ a.2
    change (dot i 4 && dot i 5) = false at b
    simp only [List.foldr,b,Bool.false_xor]
    exact ih (fun j hj => h j (List.mem_cons_of_mem _ hj))
theorem gate : ∀ x y : Bool, xor (xor x y) (x && y) = (x || y) := by decide
#print axioms impossible
#print axioms gate
end Charts
