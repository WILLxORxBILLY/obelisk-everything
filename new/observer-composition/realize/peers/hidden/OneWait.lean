import Cutoff
namespace OneWait
open Cutoff

-- No statistical independence: add two zero-correlation equations on one seed list.
def total (w h : Nat → Rat) : Nat → Rat
| 0 => 0
| n+1 => total w h n + w n * h n

theorem maskedSum (w m a b e : Nat → Rat) (pair : ∀ i, a i + b i = 2*m i) (n : Nat) :
    total w (fun i => a i * (2*e i-1)) n + total w (fun i => b i * (2*e i-1)) n =
    2*(2*total w (fun i => m i * e i) n - total w m n) := by
  induction n with
  | zero => simp only [total]; grind
  | succ n ih =>
    have hx := pair n
    have eq : b n = 2*m n - a n := by grind
    simp only [total,eq]
    grind

theorem half_inside (w m a b e : Nat → Rat) (pair : ∀ i, a i + b i = 2*m i) (n : Nat)
    (ha : total w (fun i => a i * (2*e i-1)) n = 0)
    (hb : total w (fun i => b i * (2*e i-1)) n = 0) :
    2*total w (fun i => m i * e i) n = total w m n := by
  have h := maskedSum w m a b e pair n
  grind

theorem positive_mask (X M : Nat → Bool) (P : Nat) (pos : 0 < P)
    (start : X 0 = false) (rise : X 1 = true) (back : X P = X 0)
    (law : ∀ i, X i = true → X (i+1) = false → M i = true ∨ M (i+1) = true) :
    ∃ i, i ≤ P ∧ M i = true := by
  apply Classical.byContradiction
  intro h
  have keep : ∀ i, 1 ≤ i → i ≤ P → X i = true := by
    intro i
    induction i with
    | zero => omega
    | succ i ih =>
      intro _ hle
      by_cases p : i = 0
      · subst i; exact rise
      have high := ih (by omega) (by omega)
      cases k : X (i+1) with
      | true => rfl
      | false =>
        cases law i high k with
        | inl a => exact False.elim (h ⟨i,by omega,a⟩)
        | inr a => exact False.elim (h ⟨_,hle,a⟩)
  have := keep P pos (by omega)
  simp_all

-- Exact codes and the two gated counter operations.
def code : Nat → Triple
| 0 => ⟨1,1,1⟩
| n+1 => ⟨1,(code n).x/2,(code n).y/4⟩

theorem code_t (n : Nat) : (code n).t = 1 := by cases n <;> rfl

theorem descent (n : Nat) : step (code (n+1)) (code n) := by
  rw [code]
  unfold step
  simp only [code_t]
  grind

theorem exact_score (n : Nat) : score (code n) (scale n) = 0 := by
  induction n with
  | zero => simp only [code,scale,score]; grind
  | succ n ih =>
    rw [scale,code]
    simp only [score,code_t] at *
    grind

theorem first_mass (n : Nat) : (code n).x * scale n = 1 := by
  induction n with
  | zero => simp only [code,scale]; grind
  | succ n ih =>
    rw [scale,code]
    simp only
    grind

structure Tested (q : Triple) (z b : Rat) where
  mass : z+b=1
  nonnegZ : 0 ≤ z
  nonnegB : 0 ≤ b
  gate : q.x ≤ 1-b/2
  ray : Nat → Triple
  base : ray 0 = residual q z
  transport : ∀ i, step (ray i) (ray (i+1))
  checks : ∀ i, 0 ≤ score (ray i) 1

theorem branch (n : Nat) (z b : Rat) (D : Tested (code n) z b) :
    (n = 0 ∧ z = 1 ∧ b = 0) ∨ (0 < n ∧ z = 0 ∧ b = 1) := by
  have m := D.mass
  cases n with
  | zero =>
    have e := no_false_decrement b D.nonnegB D.gate
    left; grind
  | succ n =>
    have t := every_depth D.ray D.transport D.checks (n+1) 0
    rw [D.base] at t
    have hp : 1 < scale (n+1) := by
      have := scale_ge n
      rw [scale]
      grind
    have e := no_false_zero _ _ _ hp D.nonnegZ (exact_score _) t
    right; grind

-- Programs can have any number of registers, addressed by index.
inductive Instr
| inc (r dest : Nat)
| test (r whenZero whenPos : Nat)
| jump (dest : Nat)
| halt

structure Conf where
  pc : Nat
  reg : Nat → Nat
  age : Nat

def boot : Conf := ⟨0,fun _ => 0,0⟩
def go (c : Conf) (d : Nat) : Conf := ⟨d,c.reg,c.age+1⟩
def put (c : Conf) (d r n : Nat) : Conf :=
  ⟨d,fun i => if i=r then n else c.reg i,c.age+1⟩

def next (I : Instr) (c : Conf) : Conf :=
  match I with
  | .inc r d => put c d r (c.reg r+1)
  | .test r e d => if c.reg r=0 then go c e else put c d r (c.reg r-1)
  | .jump d => go c d
  | .halt => boot

def run (p : Nat → Instr) : Nat → Conf
| 0 => boot
| n+1 => next (p (run p n).pc) (run p n)

-- These are the local row consequences at a pure current configuration.
-- Pred means agreement with the control and register codes at one date.
def Gates (Pred : Nat → Conf → Prop) (j : Nat) (c : Conf) : Instr → Prop
| .inc r d => Pred (j+1) (put c d r (c.reg r+1))
| .test r e d => ∃ z b : Rat, Nonempty (Tested (code (c.reg r)) z b) ∧
     (z = 1 → Pred (j+1) (go c e)) ∧
     (b = 1 → Pred (j+1) (put c d r (c.reg r-1)))
| .jump d => Pred (j+1) (go c d)
| .halt => Pred (j+1) boot

theorem trace (p : Nat → Instr) (Pred : Nat → Conf → Prop)
    (entry : Pred 0 boot)
    (localRows : ∀ i c, Pred i c → Gates Pred i c (p c.pc)) (n : Nat) :
    Pred n (run p n) := by
  induction n with
  | zero => exact entry
  | succ n ih =>
    have h := localRows n _ ih
    rw [run]
    cases w : p (run p n).pc <;> rw [w] at h
    · exact h
    · rename_i r e d
      simp only [Gates] at h
      obtain ⟨z,b,⟨D⟩,hz,hb⟩ := h
      simp only [next]
      rcases branch _ z b D with ⟨eq,yes,_⟩ | ⟨pos,_,yes⟩
      · rw [ite_eq_left eq]; exact hz yes
      · rw [ite_eq_right (by omega)]; exact hb yes
    · exact h
    · exact h

theorem periodic_halts (p : Nat → Instr) (Pred : Nat → Conf → Prop)
    (entry : Pred 0 boot)
    (localRows : ∀ i c, Pred i c → Gates Pred i c (p c.pc))
    (period : Nat) (hp : 0 < period)
    (back : ∀ c, Pred period c → (code c.age).x = 1) :
    ∃ i, i < period ∧ p (run p i).pc = Instr.halt := by
  apply Classical.byContradiction
  intro no
  have growth : ∀ j, j ≤ period → (run p j).age = j := by
    intro j
    induction j with
    | zero => intro; rfl
    | succ j ih =>
      intro a
      have prev := ih (by omega)
      rw [run]
      cases k : p (run p j).pc with
      | halt => exact False.elim (no ⟨j,by omega,k⟩)
      | test r e d =>
        simp only [next]
        split <;> simp [go,put,prev]
      | _ => simp [next,go,put,prev]
  have eq := back _ (trace p Pred entry localRows period)
  rw [growth period (by omega)] at eq
  have eq' := first_mass period
  rw [eq] at eq'
  cases period with
  | zero => omega
  | succ n =>
    rw [scale] at eq'
    have h := scale_ge n
    grind

#print axioms maskedSum
#print axioms half_inside
#print axioms positive_mask
#print axioms descent
#print axioms exact_score
#print axioms first_mass
#print axioms branch
#print axioms trace
#print axioms periodic_halts
theorem code_box (n : Nat) :
    0 ≤ (code n).y ∧ (code n).y ≤ (code n).x ∧ (code n).x ≤ 1 := by
  induction n with
  | zero => simp [code]; decide
  | succ n ih =>
    rw [code]
    simp only
    grind

theorem padded_return (n : Nat) : step (code 0) (code n) := by
  have h := code_box n
  unfold step
  simp only [code_t, code]
  grind

-- Match both residues of a compressed positive lag.
-- If representatives r and s go backwards, traversing LP restores order.
theorem lift_lag (L P r s j : Nat) (hL : 0 < L) (hP : 0 < P)
    (hr : r < L) (hj : s = (r+j)%L) :
    ∃ d : Nat, 0 < d ∧ d%L = j%L ∧ (r+d)%P = s%P := by
  have pos : r < L*P := Nat.lt_of_lt_of_le hr (Nat.le_mul_of_pos_right L hP)
  refine ⟨s+L*P-r,by omega,?_,?_⟩
  · have eq : r+(s+L*P-r) = s+L*P := by omega
    have same : (r+(s+L*P-r))%L = (r+j)%L := by
      rw [eq,Nat.add_mul_mod_self_left,hj,Nat.mod_mod]
    have mod_left (x : Nat) : (r+x)%L = (r+x%L)%L := by
      rw [Nat.add_mod, Nat.add_mod r (x%L), Nat.mod_mod]
    rw [mod_left,mod_left j] at same
    have small (x : Nat) : x%L < L := Nat.mod_lt x hL
    have reduce (x : Nat) :
        (r+x%L)%L = if r+x%L < L then r+x%L else r+x%L-L := by
      have := small x
      split
      · exact Nat.mod_eq_of_lt (by omega)
      · rw [Nat.mod_eq_sub_mod (by omega),Nat.mod_eq_of_lt (by omega)]
    rw [reduce,reduce] at same
    have := small j
    have := small (s+L*P-r)
    split at same <;> split at same <;> omega
  · rw [show r+(s+L*P-r) = s+L*P by omega,Nat.add_mul_mod_self_right]

#print axioms code_box
#print axioms padded_return
#print axioms lift_lag
-- Encode a ternary symbol by three fair binary tests and a common sign.
def sign (z : Bool) : Rat := if z then 1 else -1

theorem squared_balance (a b c g : Bool) :
    let x := sign a
    let y := sign b
    let z := sign c
    let h := sign g
    (x+y+z-h)*(x+y+z-h) =
    4 + 2*(x*y+x*z+y*z) - 2*(x*h+y*h+z*h) := by
  cases a <;> cases b <;> cases c <;> cases g <;> simp [sign] <;> grind

theorem one_hot (a b c g : Bool) :
    sign a + sign b + sign c = sign g ↔
    ((a ≠ g ∧ b = g ∧ c = g) ∨ (a = g ∧ b ≠ g ∧ c = g) ∨
      (a = g ∧ b = g ∧ c ≠ g)) := by
  cases a <;> cases b <;> cases c <;> cases g <;> simp [sign] <;> grind

theorem cell (a b g : Bool) :
    4 * (if a ≠ g ∧ b ≠ g then (1 : Rat) else 0) =
    1 - sign a*sign g - sign b*sign g + sign a*sign b := by
  cases a <;> cases b <;> cases g <;> simp [sign] <;> grind

#print axioms squared_balance
#print axioms one_hot
#print axioms cell
end OneWait
