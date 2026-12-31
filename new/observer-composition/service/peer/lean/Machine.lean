import Field
namespace Sparse
set_option maxHeartbeats 15000000
set_option maxRecDepth 8192
set_option autoImplicit false

/-- Match the four low and six high packed coordinates. -/
def accepts (i : Fin 63) (z : Nat) :=
  z%16 ≠ 0 ∧ z >>> 4 = mul (i.val+1) (z%16)
theorem accepts_zero (i : Fin 63) : ¬accepts i 0 := by simp [accepts]
theorem accepts_exact {a : V} (ha : q a=true) (i j : Fin 63) :
    accepts i (bank j a) ↔ i=j := by
  obtain ⟨lo,hi⟩ := decode (j.val+1) a
  unfold accepts bank
  rw [lo,hi]
  constructor
  · intro p
    have e := separate (i:=i.val+1) (j:=j.val+1) (by omega) (by omega) (low a) p.1 p.2.symm
    exact Fin.ext (by omega)
  · rintro rfl; exact ⟨ynz _ ha,rfl⟩

def flag (b : Bool) : V := if b then 1 else 0
def scale (b : Bool) (v : V) : V := if b then v else 0
def prod (x y : V) := let t := turn 17 y; add (turn x t) t
theorem multiply : ∀ a b, prod (flag a) (flag b) = flag (a && b) := by decide
def pair (k : Fin 8) : Fin 8 := ⟨k.val ^^^ 4,Nat.xor_lt_two_pow (n:=3) k.isLt (by decide)⟩
def axis (k : Fin 8) : V := ⟨2^k.val,Nat.pow_lt_pow_right (by decide : 1 < (2:Nat)) k.isLt⟩
def rotate (k : Fin 8) (z : V) : V :=
  if k.val=0 then z else
  if k.val=4 then turn 17 z else
  let p := add 16 (axis (pair k))
  turn (add p 1) (turn (add p (axis k)) z)
def restore (k : Fin 8) (z : V) : V :=
  if k.val=0 then z else
  if k.val=4 then turn 17 z else
  let p := add 16 (axis (pair k))
  turn (add p (axis k)) (turn (add p 1) z)
theorem rotation : ∀ k b, rotate k (scale b (axis k)) = flag b ∧
    restore k (flag b) = scale b (axis k) := by decide
theorem axisRead (k : Fin 8) (z : V) : B (axis (pair k)) z = bit z k.val := by
  have h : k.val=0 ∨ k.val=1 ∨ k.val=2 ∨ k.val=3 ∨ k.val=4 ∨ k.val=5 ∨ k.val=6 ∨ k.val=7 := by
    omega
  rcases h with h|h|h|h|h|h|h|h <;>
    simp only [B,dot,bit,axis,pair,h,Nat.testBit_two_pow] <;> simp
def probe (z : V) (k : Fin 8) :=
  rotate (pair k) (add (turn (axis (pair k)) z) z)
theorem probed (z : V) (k : Fin 8) : probe z k = flag (bit z k.val) := by
  rw [probe,delta,axisRead]
  exact (rotation _ _).1

def pulse (a : V) (enabled : Bool) :=
  let kf := turn 17 (probe a 4)
  let p := add (add a kf) 16
  let s := flag enabled
  add (add (turn kf s) (turn p s)) (turn 17 s)
theorem gated : ∀ a b, pulse a b = scale b a := by
  intro a b
  unfold pulse
  rw [probed]
  revert a b
  decide
def response (z : V) (active : Bool) :=
  let w := restore 5 (flag active)
  probe (add (turn z w) w) 1
theorem privateReply (z : V) (active : Bool) :
    response z active = flag (active && bit z 1) := by
  unfold response
  rw [(rotation _ _).2,probed,delta]
  have p : B z (axis 5) = bit z 1 := by rw [sym]; exact axisRead 1 z
  cases active
  · simp [scale,B,dot,bit]
  · simp only [scale,↓reduceIte,p]
    cases h : bit z 1 <;> simp [h]
    rfl

/-- Trusted two taps at exactly one and the same named slot. -/
def receipt (i : Fin 63) (a z : V) : Nat := bank i z ^^^ bank i (turn a z)
theorem measure (i : Fin 63) (a z : V) :
    receipt i a z = if B a z then bank i a else 0 := by
  rw [receipt,Nat.xor_comm,observed]
theorem attribution {a : V} (ha : q a=true) (i j : Fin 63) (z : V) :
    accepts i (receipt j a z) ↔ B a z = true ∧ i=j := by
  rw [measure]
  cases B a z <;> simp [accepts_zero,accepts_exact ha]
theorem pairedUndo (i : Fin 63) (a z : V) :
    turn a (turn a z) = z ∧
    (receipt i a z ^^^ receipt i a (turn a z)) = 0 := by
  simp [receipt,undo, Nat.xor_comm (bank i (turn a z)) (bank i z)]
theorem loss (i : Fin 63) (a z : V) :
    (bank i z ^^^ bank i (turn a (turn a z))) = 0 := by simp [undo]

/-- Rows of the side-by-side run. A Fin index of 25 denotes installed site 26. -/
theorem fixture :
    q 83 = true ∧
    receipt 25 83 1 = 789 ∧ receipt 25 83 3 = 789 ∧
    response 1 true = 0 ∧ response 3 true = 1 ∧
    add 26 (response 3 true) = 27 ∧
    receipt 26 83 1 = 837 ∧
    turn 83 (turn 83 1) = 1 ∧ turn 83 (turn 83 3) = 3 := by decide
#print axioms accepts_exact
#print axioms multiply
#print axioms rotation
#print axioms probed
#print axioms gated
#print axioms privateReply
#print axioms attribution
#print axioms pairedUndo
#print axioms loss
#print axioms fixture
end Sparse
