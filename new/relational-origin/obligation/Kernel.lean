import Std
/- For the off-diagonal band indexed by d+1, the equation one band
   inward, after smaller bands have vanished, is left+current=0.
   The first entry has left=0. At d=0 both terms occur twice.
   Integer equations after clearing the mass denominators. -/
namespace Kernel
abbrev Bands := Nat → Nat → Int
def ZeroBelow (H : Bands) (m d : Nat) :=
  ∀ k, k < d → ∀ i, i+k < m → H k i = 0

def recurrence (H : Bands) (m : Nat) : Prop :=
  ∀ d, ZeroBelow H m (d+1) → ∀ i, i+(d+1)<m →
    let z := (if i = 0 then 0 else H (d+1) (i-1)) + H (d+1) i
    (if d = 0 then z + z else z) = 0

theorem injective {H m} (diag : ∀ i, i<m → H 0 i = 0)
    (lap : recurrence H m) (d i : Nat) (bound : i+d<m) : H d i = 0 := by
  induction d using Nat.strongRecOn generalizing i with
  | ind d ih =>
    cases d with
    | zero => exact diag i bound
    | succ d =>
      have r := lap d (fun k h j b => ih k h j b)
      induction i with
      | zero =>
        have e := r 0 bound
        simp at e
        split at e <;> omega
      | succ i inner =>
        have e := r (i+1) bound
        have u := inner (by omega)
        simp only [Nat.succ_ne_zero,if_false,Nat.add_sub_cancel,u,Int.zero_add] at e
        split at e <;> omega

-- The image of a self-adjoint step is disjoint from its kernel.
variable {V S : Type}
def it (f : V → V) (x : V) : Nat → V
 | 0 => x
 | n+1 => f (it f x n)

theorem powers (f : V → V) (ip : V → V → S) (zero : V) (s : S)
    (sa : ∀ x y, ip (f x) y = ip x (f y))
    (van : ∀ x, ip x zero = s)
    (pos : ∀ y, ip y y = s → y = zero)
    (n : Nat) (x : V) (e : it f x (n+1) = zero) : f x = zero := by
  induction n with
  | zero => exact e
  | succ n ih =>
    apply ih
    apply pos
    change ip (f (it f x n)) (it f x (n+1)) = s
    rw [sa]
    change ip (it f x n) (it f x (n+1+1)) = s
    rw [e,van]
#print axioms injective
#print axioms powers
end Kernel
