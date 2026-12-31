import Std

namespace ReturnCuts

-- There are q+1 sites. The comparison of incoming loads omits one of them.
def bin : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | m+1, j+1 => bin m j + bin m (j+1)

def partialSum (q : Nat) : Nat → Nat
  | 0 => bin q 0
  | j+1 => partialSum q j + bin q (j+1)

-- Copies of one near class including the clean possibility when j = 0.
def copies (t j : Nat) := (t+2-j)/2

theorem growth (t j : Nat) (ht : 0<t) (h : j≤t) :
    copies t j - copies (t-1) j = if (t-j)%2=0 then 1 else 0 := by
  unfold copies
  split <;> omega

-- On nonzero letters, far gains from the layer of sets of size L missing this site.
theorem far (q t L : Nat) :
    bin q L*copies t L + bin q (L+1)*copies t (L+1) =
    bin (q+1) (L+1)*copies t (L+1) + bin q L*(copies t L-copies t (L+1)) := by
  have h : copies t L = copies t (L+1)+(copies t L-copies t (L+1)) := by
    unfold copies
    omega
  rw [bin, Nat.add_mul, Nat.add_right_comm, ← Nat.mul_add, ← h]

def gain (q t : Nat) : Nat → Nat
  | 0 => bin (q+1) 0 * (copies t 0 - copies (t-1) 0)
  | j+1 => gain q t j + bin (q+1) (j+1)*(copies t (j+1) - copies (t-1) (j+1))

theorem parity (q t n : Nat) (ht : 0<t) (hn : n≤t) :
    gain q t n + (if (t-n)%2=0 then 0 else bin q n) = partialSum q n := by
  induction n with
  | zero =>
    rw [gain, growth _ _ ht hn, partialSum]
    split <;> cases q <;> simp [bin]
  | succ n ih =>
    specialize ih (by omega)
    rw [gain, growth _ _ ht hn, partialSum, bin]
    by_cases e : (t-(n+1))%2=0
    · simp only [ite_eq_left e, Nat.mul_one, Nat.add_zero]
      rw [ite_eq_right (by omega : ¬ (t-n)%2=0)] at ih
      omega
    · simp only [ite_eq_right e, Nat.mul_zero, Nat.add_zero]
      rw [ite_eq_left (by omega : (t-n)%2=0)] at ih
      omega

theorem increment (q t L : Nat) (ht : 0<t) :
    gain q t (min t L) + bin q L*(copies (t-1) L-copies (t-1) (L+1)) =
    partialSum q (min t L) := by
  have a := parity q t (min t L) ht (by omega)
  by_cases e : (t-min t L)%2=0
  · have b : copies (t-1) L-copies (t-1) (L+1) = 0 := by unfold copies; omega
    rw [ite_eq_left e] at a
    rw [b, Nat.mul_zero]
    exact a
  have b : copies (t-1) L-copies (t-1) (L+1) = 1 := by unfold copies; omega
  rw [ite_eq_right e, show min t L=L by omega] at a
  rw [b, Nat.mul_one, show min t L=L by omega]
  exact a

def peak (q T : Nat) : Nat → Nat
  | 0 => 1
  | t+1 => peak q T t + partialSum q (min (t+1) (T-(t+1)))

theorem count (q T : Nat) (M : Nat → Nat) (start : M 0 = 1)
    (step : ∀ t L, t+1+L=T →
      M (t+1)=M t+(gain q (t+1) (min (t+1) L)+
      bin q L*(copies t L-copies t (L+1)))) (n : Nat) (hn : n≤T) : M n=peak q T n := by
  induction n with
  | zero => exact start
  | succ n ih =>
    have h := increment q (n+1) (T-(n+1)) (by omega)
    rw [Nat.add_sub_cancel] at h
    rw [step n (T-(n+1)) (by omega), ih (by omega), h, peak]

theorem exampleCost : peak 1 4 4 = 8 := by decide
#print axioms growth
#print axioms far
#print axioms parity
#print axioms increment
#print axioms count
#print axioms exampleCost
end ReturnCuts
