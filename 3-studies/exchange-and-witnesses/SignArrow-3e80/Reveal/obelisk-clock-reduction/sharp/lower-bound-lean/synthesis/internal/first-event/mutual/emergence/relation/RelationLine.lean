open Dihedral
-- The only coordinates are integers parametrising reduced words.
def idx (c : Bool) (z : ℤ) : ℤ := if c then 1+2*z else -2*z
def step (b : Bool) (z : ℤ) : ℤ := if b then -z else -1-z
theorem inv : Return.involutions step := by
  intro b z;cases b <;> simp [step]
def face (c b : Bool) := if b then c else !c
theorem flip (b c : Bool) (z : ℤ) :
    idx c (step b z) = 2*(if face c b then 1 else 0) - idx c z := by
  cases b <;> cases c <;> simp [idx,step,face] <;> omega
theorem indexUnique {c d : Bool} {z t : ℤ} (e : idx c z = idx d t) : c=d ∧ z=t := by
  cases c <;> cases d <;> simp [idx] at * <;> omega
theorem indexFull (r : ℤ) : ∃ c z, idx c z = r := by
  by_cases h : r%2=0
  · exact ⟨false,-(r/2),by simp [idx];omega⟩
  · exact ⟨true,r/2,by simp [idx];omega⟩
def depth (z : ℤ) : ℕ := if z < 0 then (-2*z-1).toNat else (2*z).toNat
theorem levels (z : ℤ) :
    (depth z : ℤ) = if z < 0 then -2*z-1 else 2*z := by
  unfold depth;split <;> omega
theorem decode (n : ℕ) : ∃! z, depth z = n := by
  have ex : ∃ z, depth z = n := by
    by_cases h : n%2=0
    · refine ⟨(n:ℤ)/2,?_⟩;have := levels ((n:ℤ)/2);split at this <;> omega
    · refine ⟨-((n:ℤ)/2)-1,?_⟩;have := levels (-((n:ℤ)/2)-1);split at this <;> omega
  obtain ⟨z,r⟩ := ex
  refine ⟨z,r,fun y t => ?_⟩
  have a := levels z;have b := levels y;split at a <;> split at b <;> omega
theorem root (z : ℤ) : depth z = 0 ↔ z=0 := by
  have a := levels z;split at a <;> omega
theorem geometry (z : ℤ) :
    (depth (step false z) = depth z + 1 ↔ 0 ≤ z) ∧
    (depth (step true z) = depth z + 1 ↔ z < 0) ∧
    (depth (step true z) = depth z ↔ z=0) ∧
    (depth z % 2 = 0 ↔ 0 ≤ z) := by
  simp only [step, Bool.false_eq_true, ite_false, ite_true]
  have a := levels z;have b := levels (-1-z);have c := levels (-z)
  split at a <;> split at b <;> split at c <;> omega
theorem forward (z : ℤ) : rot step inv z = z+1 := by
  change -(-1-z) = _;omega
theorem power (k z : ℤ) : (rot step inv ^ k) z = z+k := by
  induction k using Int.induction_on with
  | zero => simp
  | succ i h =>
    rw [add_comm (i:ℤ) 1,zpow_add,zpow_one,Equiv.Perm.mul_apply,h,forward];omega
  | pred i h =>
    apply (rot step inv).injective
    have law (t : ℤ) : rot step inv * rot step inv ^ t = rot step inv ^ (1+t) := by
      rw [zpow_add,zpow_one]
    rw [← Equiv.Perm.mul_apply,law]
    rw [show 1+(-(i:ℤ)-1) = -(i:ℤ) by omega,forward,h];omega
theorem reflectionAction (i z : ℤ) : odd step inv i z = i-1-z := by
  rw [odd,Equiv.Perm.mul_apply,power];change -1-z+i = _;omega
