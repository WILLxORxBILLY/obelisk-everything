import Std
set_option autoImplicit false
namespace CommonBoundary

-- Flag the first excess without introducing a trusted length or a clock.
theorem sat (i : Nat) : min (i + 1) 7 = min (min i 7 + 1) 7 := by omega
theorem six (i : Nat) : min i 7 = 6 ↔ i = 6 := by omega

variable {S : Type} (f : S → S) (run : Nat → S)
variable (step : ∀ i, run (i + 1) = f (run i))
include step in
theorem extend {i j : Nat} (h : run i = run j) (k : Nat) :
    run (i+k) = run (j+k) := by
  induction k with
  | zero => exact h
  | succ k ih => rw [← Nat.add_assoc, ← Nat.add_assoc, step, step, ih]

-- For a fixed observed code, length six must be distinguished from all longer runs.
include step in
theorem eight (stop : S → Bool) (ok : stop (run 6) = true)
    (later : ∀ n, 6 < n → stop (run n) = false)
    (i j : Nat) (lt : i < j) (last : j ≤ 7) : run i ≠ run j := by
  intro h
  have hh := extend f run step h (6-i)
  rw [show i + (6-i) = 6 by omega] at hh
  rw [hh, later _ (by omega)] at ok
  contradiction

include step in
theorem reversible (inj : ∀ a b, f a = f b → a = b)
    (stop : S → Bool) (ok : stop (run 6) = true)
    (later : ∀ n, 6 < n → stop (run n) = false)
    (i j : Nat) (lt : i < j) : run i ≠ run j := by
  induction i generalizing j with
  | zero =>
    intro h
    have hh := extend f run step h 6
    rw [Nat.zero_add] at hh
    rw [hh, later _ (by omega)] at ok
    contradiction
  | succ i ih =>
    cases j with
    | zero => omega
    | succ j =>
      intro h
      rw [step,step] at h
      exact ih j (by omega) (inj _ _ h)

abbrev V := BitVec 6
def dot (x y : V) : Bool :=
  let p := x &&& y
  p[0] ^^ p[1] ^^ p[2] ^^ p[3] ^^ p[4] ^^ p[5]
def J (x : V) : V :=
  (if x[0] then 36 else 0) ^^^ (if x[1] then 20 else 0) ^^^
  (if x[2] then 11 else 0) ^^^ (if x[3] then 4 else 0) ^^^
  (if x[4] then 2 else 0) ^^^ (if x[5] then 1 else 0)
def pair (x y : V) : Bool := dot (J x) y
def turn (v x : V) : V := if pair v x then v ^^^ x else x
def Y (F : List V) (x y : V) : V :=
  F.foldl (fun a v => a ^^^ turn (turn v x ^^^ x) y ^^^ y) 0
def obs (F : List V) : List Bool :=
  let x := (7 : V)
  let y := turn 32 x
  let s := Y F x x
  let c := Y F x y
  let l := Y F y y
  let h := Y F s s
  let t := Y F l l
  let r := Y F h t
  [pair t r,pair h t,pair l r,pair l t,pair l h,pair c r,pair c h,
   pair c l,pair s r,pair s h,pair s c,pair y r,pair y c]

def E : List V := [1,2,4,8,16,32]
def U : List V := [14,13,11,7,16,32]
set_option maxHeartbeats 5000000
set_option maxRecDepth 16000
theorem mark : turn 32 7 = 39 := by decide
theorem distinct : obs E ≠ obs U := by decide
theorem hiddenE : obs [5,12,16,32,52,56,58] = obs E := by decide
theorem hiddenU : obs [11,15,16,18,27,32,33] = obs U := by decide
theorem cancellation (F : List V) (x y v : V) :
    Y (F ++ [v,v]) x y = Y F x y := by
  simp only [Y,List.foldl_append,List.foldl_cons,List.foldl_nil]
  generalize List.foldl _ (0 : V) F = z
  generalize turn (turn v x ^^^ x) y = u
  rw [BitVec.xor_assoc (z ^^^ u) y u, BitVec.xor_comm y u, ← BitVec.xor_assoc,
      BitVec.xor_assoc z u u, BitVec.xor_self, BitVec.xor_zero, BitVec.xor_assoc,
      BitVec.xor_self, BitVec.xor_zero]

#print axioms sat
#print axioms six
#print axioms eight
#print axioms reversible
#print axioms mark
#print axioms distinct
#print axioms hiddenE
#print axioms hiddenU
#print axioms cancellation
end CommonBoundary
