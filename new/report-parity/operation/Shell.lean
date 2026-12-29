import Std

namespace Shell
set_option autoImplicit false
set_option maxHeartbeats 2000000

def offset (k : Nat) := k - k.sqrt*k.sqrt
def pick (k : Nat) : Nat × Nat :=
  if offset k % 2 = 0 then (offset k / 2, k.sqrt) else (k.sqrt, offset k / 2)

def number (i j : Nat) :=
  if i ≤ j then j*j + 2*i else i*i + 2*j+1

theorem bounds (k : Nat) : offset k ≤ 2*k.sqrt ∧ k.sqrt*k.sqrt + offset k = k := by
  have h := Nat.lt_succ_sqrt k
  rw [Nat.succ_mul,Nat.mul_succ] at h
  have := Nat.sqrt_le k
  unfold offset
  omega

theorem within (k : Nat) : (pick k).1 ≤ k ∧ (pick k).2 ≤ k := by
  have h := (bounds k).1
  have le : k.sqrt ≤ k := by
    have g := Nat.sqrt_le k
    cases q : k.sqrt with
    | zero => omega
    | succ j => rw [q,Nat.succ_mul] at g;omega
  unfold pick
  split <;> simp only <;> omega

theorem inverse (k : Nat) : number (pick k).1 (pick k).2 = k := by
  obtain ⟨b,e⟩ := bounds k
  unfold pick number
  split <;> simp only <;> split <;> omega

theorem square {k h : Nat} (lo : h*h ≤ k) (top : k ≤ h*h+2*h) : k.sqrt = h := by
  have a := Nat.sqrt_le k
  have b := Nat.lt_succ_sqrt k
  by_cases p : k.sqrt < h
  · have := Nat.mul_self_le_mul_self p
    omega
  by_cases q : h < k.sqrt
  · have t := Nat.mul_self_le_mul_self q
    rw [Nat.succ_mul,Nat.mul_succ] at t
    omega
  omega

theorem onto (i j : Nat) : pick (number i j) = (i,j) := by
  rw [number]; split
  · have e := square (h:=j) (k:=j*j+2*i) (by omega) (by omega)
    unfold pick offset
    rw [e,ite_eq_left (by omega)]
    exact Prod.ext (by simp only; omega) rfl
  · have e := square (h:=i) (k:=i*i+2*j+1) (by omega) (by omega)
    unfold pick offset
    rw [e,ite_eq_right (by omega)]
    exact Prod.ext rfl (by simp only; omega)

def count (side : Bool) (r : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => count side r k + if (if side then (pick k).1 else (pick k).2) = r then 1 else 0

def formula (side : Bool) (r h t : Nat) :=
  if r < h then h + (if 2*r + (if side then 0 else 1) < t then 1 else 0)
  else if r = h then (if 2*h < t then h+1 else (t + (if side then 0 else 1)) / 2) else 0

theorem formula_step (side : Bool) (r h t : Nat) (le : t ≤ 2*h) :
    formula side r h (t+1) = formula side r h t +
      if (if side then (if t%2=0 then t/2 else h)
          else (if t%2=0 then h else t/2)) = r then 1 else 0 := by
  cases side <;> simp [formula] <;> (repeat' split) <;> omega

theorem wrap (side : Bool) (r h : Nat) :
    formula side r h (2*h+1) = formula side r (h+1) 0 := by
  cases side <;> simp [formula] <;> (repeat' split) <;> omega

theorem exact_count (side : Bool) (r k : Nat) :
    count side r k = formula side r k.sqrt (offset k) := by
  induction k with
  | zero => cases side <;> simp [count,formula,offset, show Nat.sqrt 0 = 0 by rfl]
  | succ k ih =>
    obtain ⟨b,e⟩ := bounds k
    have d : formula side r (k+1).sqrt (offset (k+1)) =
        formula side r k.sqrt (offset k+1) := by
      by_cases z : offset k = 2*k.sqrt
      · have t : (k+1).sqrt = k.sqrt+1 := by
          apply square <;> rw [Nat.succ_mul,Nat.mul_succ] <;> omega
        have u : offset (k+1) = 0 := by
          unfold offset;rw [t,Nat.succ_mul,Nat.mul_succ];omega
        rw [t,u,z,wrap]
      · have t : (k+1).sqrt = k.sqrt := square (by omega) (by omega)
        have u : offset (k+1) = offset k+1 := by unfold offset;rw [t];omega
        rw [u,t]
    rw [count,ih,d,formula_step side r k.sqrt (offset k) b]
    by_cases a : offset k % 2 = 0 <;> cases side <;> simp [pick,a]

theorem close (i j : Nat) (le : i ≤ j+1) (s t : Bool) (r : Nat) :
    count s r i ≤ count t r j + 1 := by
  have mono (a b) (lt : a ≤ b) : count s r a ≤ count s r b := by
    induction b with
    | zero => have : a=0 := by omega
              simp [this]
    | succ b ih =>
      by_cases h : a = b+1
      · simp [h]
      have := ih (by omega)
      simp only [count];omega
  apply Nat.le_trans (mono _ _ le)
  rw [count,exact_count,exact_count]
  have := (bounds j).1
  by_cases a : offset j % 2 = 0 <;> cases s <;> cases t <;> simp [formula,pick,a] <;> (repeat' split) <;> omega

#print axioms bounds
#print axioms within
#print axioms inverse
#print axioms square
#print axioms onto
#print axioms formula_step
#print axioms wrap
#print axioms exact_count
#print axioms close
end Shell
