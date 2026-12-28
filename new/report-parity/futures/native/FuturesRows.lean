import FuturesCert

/-! Link the column calculation to the dictionary's real signed words.
    The test of activity uses the two full ordered products. -/
namespace FuturesRows
open ObeliskDictionary ObeliskDictionary.SignedWord Cert_Futures
set_option autoImplicit false

abbrev W := SignedWord 2

def row (n : Nat) : W :=
  let m := n % 15 + 1
  ⟨fun i => m.testBit (3-i.val),fun i => m.testBit (1-i.val),
   if n < 15 then 0 else 2⟩

def bank := (List.range 30).map row

def active (w c : W) := !(eqWord (mul w c) (mul c w))
def step (c w : W) := if active w c then mul w c else w

def first := bank.map (step alg_c1)
def second := first.map (step alg_c2)
def third := second.map (step alg_c3)
def fourth := third.map (step alg_c4)
def signs (ws : List W) := ws.map fun w => (signBit w).toNat

theorem inputs :
    bank.map (fun w => (w.x 0).toNat) = read_x1 ∧
    bank.map (fun w => (w.x 1).toNat) = read_x2 ∧
    bank.map (fun w => (w.z 0).toNat) = read_z1 ∧
    bank.map (fun w => (w.z 1).toNat) = read_z2 ∧
    signs bank = read_s0 := by decide +kernel

theorem continuation :
    signs first = read_s1 ∧ signs second = read_s2 ∧
    signs third = read_s3 ∧ signs fourth = read_s4 := by decide +kernel

def twice (c w : W) := step c (step c w)

theorem controls :
    bank.map (fun w => (active w alg_axial).toNat) = read_activeJX ∧
    signs (bank.map (step alg_axial)) = read_onceJX ∧
    signs (bank.map (twice alg_axial)) = read_twiceJX ∧
    signs (bank.map (twice alg_c1)) = read_twiceXI := by decide +kernel

-- Check the inverse turn and the exact two-turn obstruction on every pair.
def checkPair (c w : W) : Bool :=
  let after := step c w
  let sq := mul c c
  let wanted := if active w c && signBit sq then mul alg_minus w else w
  eqWord (step (inv c) after) w && eqWord (step c after) wanted

theorem one_step : bank.all (fun c => bank.all (checkPair c)) = true := by
  decide +kernel

-- Encode a signed word by its position in the above bank. The final
-- reduction by 30 makes this total. The equality test below verifies
-- that every actual output has exactly the masks and phase of its row.
abbrev Index := Fin 30

def index (w : W) : Index :=
  let m := 8*(w.x 0).toNat + 4*(w.x 1).toNat + 2*(w.z 0).toNat + (w.z 1).toNat
  ⟨(m-1 + 15*(signBit w).toNat) % 30, Nat.mod_lt _ (by decide)⟩

def nextRow (c i : Index) := index (step (row c.val) (row i.val))
def undo (c : Index) := index (inv (row c.val))

theorem action_checked : ∀ c i : Index,
    eqWord (step (row c.val) (row i.val)) (row (nextRow c i).val) = true ∧
    nextRow (undo c) (nextRow c i) = i := by decide +kernel

def observations (i : Index) :=
  [read_s0,read_s1,read_s2,read_s3,read_s4].map fun col => col.getD i.val 0

theorem separates : ∀ i j : Index, observations i = observations j → i = j := by
  decide +kernel

-- Prefixes are read in chronological order. No observations from that
-- prefix are used. Both candidates see the same sequence of signed actors.
def run : List Index → Index → Index
  | [], i => i
  | c :: cs, i => run cs (nextRow c i)

theorem after_prefix (cs : List Index) (i j : Index)
    (h : observations (run cs i) = observations (run cs j)) : i = j := by
  induction cs generalizing i j with
  | nil => exact separates i j h
  | cons c cs ih =>
    have e := congrArg (nextRow (undo c)) (ih (nextRow c i) (nextRow c j) h)
    rwa [(action_checked c i).2,(action_checked c j).2] at e

#print axioms inputs
#print axioms continuation
#print axioms controls
#print axioms one_step
#print axioms action_checked
#print axioms separates
#print axioms after_prefix
end FuturesRows
