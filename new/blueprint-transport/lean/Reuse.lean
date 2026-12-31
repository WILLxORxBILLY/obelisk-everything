import Charts
namespace Blueprint19
set_option autoImplicit false
variable {r : Nat} {B : Pairing r}

def mid (B : Pairing r) (v x y : W r) := turn B x (turn B v y)
def lastDelta (B : Pairing r) (v x y : W r) := mid B v x y ^^^ turn B v (mid B v x y)

theorem deltaFlag (F : Form B) (v x y : W r) :
    B v (mid B v x y) =
      (B v y ^^ (B v x && B x y) ^^ (B v x && B v y)) := by
  cases a : B v x <;> cases b : B v y <;> cases c : B x y <;>
    simp [mid,turn,F.sym x v,a,b,c,F.linear,F.alt]

def gate (b : Bool) (x : W r) := if b then x else 0

theorem lastChange (F : Form B) (v x y : W r) :
    lastDelta B v x y =
      gate (B v y) v ^^^ gate (B x y) (gate (B v x) v) ^^^ gate (B v x && B v y) v := by
  have h : lastDelta B v x y = gate (B v (mid B v x y)) v := by
    cases a : B v (mid B v x y) <;>
      simp [lastDelta,turn,a,gate,← BitVec.xor_assoc]
  rw [h,deltaFlag F]
  cases a : B v x <;> cases b : B v y <;> cases c : B x y <;> simp [gate]

def total (vs : List (W r)) (f : W r → W r) :=
  vs.foldr (fun x z => f x ^^^ z) 0

theorem rearrange (x y z t : W r) :
    x ^^^ y ^^^ (z ^^^ t) = x ^^^ z ^^^ (y ^^^ t) := by
  rw [BitVec.xor_assoc,BitVec.xor_assoc,← BitVec.xor_assoc y,
      BitVec.xor_comm y z,BitVec.xor_assoc z y]

theorem total_xor (vs : List (W r)) (f g : W r → W r) :
    total vs (fun x => f x ^^^ g x) = total vs f ^^^ total vs g := by
  induction vs with
  | nil => simp [total]
  | cons v vs ih =>
    simp only [total,List.foldr_cons] at *
    rw [ih,rearrange]

theorem total_gate (vs : List (W r)) (f : W r → W r) (b : Bool) :
    total vs (fun x => gate b (f x)) = gate b (total vs f) := by
  cases b
  · induction vs with
    | nil => rfl
    | cons v vs ih => simpa [gate,total] using ih
  · rfl

def cal (B : Pairing r) (vs : List (W r)) (x : W r) :=
  total vs (fun v => gate (B v x) v)

theorem corrected (F : Form B) (vs : List (W r)) (x y X Y : W r)
    (cx : cal B vs x = X) (cy : cal B vs y = Y) :
    total vs (fun v => lastDelta B v x y) ^^^ Y ^^^ gate (B x y) X =
    total vs (fun v => gate (B v x && B v y) v) := by
  simp only [lastChange F, total_xor, total_gate,← cx,← cy,cal]
  generalize total vs (fun v => gate (B v y) v) = a
  generalize gate (B x y) (total vs (fun v => gate (B v x) v)) = b
  generalize total vs (fun v => gate (B v x && B v y) v) = z
  rw [BitVec.xor_assoc _ a b,BitVec.xor_comm (a ^^^ b) z, BitVec.xor_assoc,
      BitVec.xor_self,BitVec.xor_zero]

/-- No auxiliary coordinate may influence the tested resident association. -/
theorem binding (u : W 10) (x v : W 6) (h : low u = D6 x) :
    B10 (embed v) u = dot6 v x := by
  have t : B10 (embed v) u = B6 (low u) v := by
    rw [form10.sym]
    simp [B10,embed,low,high,B4,dot4]
  rw [t,h]
  exact congrArg (fun z => dot6 z v) (inverse6 x).1 |>.trans (by unfold dot6; simp [Bool.and_comm])

theorem spectator (u v : W 10) :
    B10 u v = (B6 (low u) (low v) ^^ B4 (high u) (high v)) := rfl

theorem wrongC : B10 (graph 1) (graph 4) ≠ B6 (D6 1) (D6 4) := by decide +kernel

/-- One correction turn on the original inputs is exact when their two
    transports are the same word in the same pairing. -/
theorem fused (F : Form B) (vs w : List (W r)) (X Y : W r)
    (cx : cal B vs (run B w X) = X)
    (cy : cal B vs (run B w Y) = Y) :
    total vs (fun v => lastDelta B v (run B w X) (run B w Y)) ^^^ turn B X Y =
    total vs (fun v => gate (B v (run B w X) && B v (run B w Y)) v) := by
  have h := corrected F vs _ _ X Y cx cy
  rw [F.isometry,BitVec.xor_assoc] at h
  have t : turn B X Y = Y ^^^ gate (B X Y) X := by
    cases a : B X Y <;> simp [turn,a,gate]
  rw [t]
  exact h

#print axioms fused
#print axioms deltaFlag
#print axioms lastChange
#print axioms corrected
#print axioms binding
#print axioms spectator
#print axioms wrongC
end Blueprint19
