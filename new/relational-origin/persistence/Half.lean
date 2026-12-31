import Std
namespace Half
variable {S : Type}
-- Only equality of present states is used. No assumption of inverse motion.
def Forward (R : Nat → S) := ∀ m n, R m = R n → R (m+1) = R (n+1)
def Bit (R : Nat → S) := ∀ m n, R m = R n → m%2=n%2
def Child (R : Nat → S) :=
  ∀ m n, 0 < m → 0 < n → R (2*m) = R (2*n) → R m = R n
def Queries (R : Nat → S) : Nat → Prop
  | 0 => Bit R
  | h+1 => Bit R ∧ Queries (fun i => R (2*i)) h

theorem align (R : Nat → S) (move : Forward R) (m n : Nat)
    (s : R m = R n) (par : m%2=n%2) :
    R (2*(m/2+1))=R (2*(n/2+1)) := by
  have a := move m n s
  have b := move _ _ a
  by_cases p : m%2=0
  · rw [show 2*(m/2+1)=m+1+1 by omega, show 2*(n/2+1)=n+1+1 by omega]
    exact b
  · rw [show 2*(m/2+1)=m+1 by omega, show 2*(n/2+1)=n+1 by omega]
    exact a

-- Preserving just the first child of a promised positive repetition is enough.
theorem childInjective (R : Nat → S) (move : Forward R) (obs : Bit R)
    (half : Child R) : ∀ m n, R m = R n → m=n := by
  suffices no : ∀ d m n, m+d=n → R m = R n → d=0 by
    intro m n e
    rcases Nat.le_total m n with h|h
    · have t := no (n-m) m n (by omega) e
      omega
    · have t := no (m-n) n m (by omega) e.symm
      omega
  intro d
  induction d using Nat.strongRecOn with
  | ind d ih =>
    intro m n h e
    by_cases z : d=0
    · exact z
    have p := obs m n e
    have a := align R move m n e p
    have b := half _ _ (by omega) (by omega) a
    have t := ih (d/2) (by omega) (m/2+1) (n/2+1) (by omega) b
    omega

-- A finite depth bound. The lower bit at each scale is just the old comparison.
theorem precision (h : Nat) (R : Nat → S) (move : Forward R) (tests : Queries R h)
    (m n : Nat) (le : m ≤ n) (e : R m = R n) : ∃ k, n=m+2^(h+1)*k := by
  induction h generalizing R m n with
  | zero =>
    have p := (show Bit R from tests) m n e
    exact ⟨(n-m)/2,by simp; omega⟩
  | succ h ih =>
    rw [Queries] at tests
    have p := tests.1 m n e
    have a := align R move m n e p
    have go : Forward (fun i => R (2*i)) := by
      intro i j t
      dsimp only
      rw [Nat.mul_add,Nat.mul_add]
      exact move _ _ (move _ _ t)
    obtain ⟨k,f⟩ := ih _ go tests.2 (m/2+1) (n/2+1) (by omega) a
    refine ⟨k,?_⟩
    rw [Nat.pow_succ, Nat.mul_comm (2^(h+1)),Nat.mul_assoc]
    omega

#print axioms childInjective
#print axioms precision
end Half
