import Std

set_option autoImplicit false
namespace Beal

-- Arithmetic part of the decoder. The reduction to integral expectations
-- of binomial coefficients and the scale proof are in README.md.
def accepts (n H z : Nat) : Prop :=
  0 < n*z%H ∧ n*z%H < n ∧ (n*z%H)%2 = 0

def separates (n m H : Nat) : Prop :=
  ∀ a b : Nat, 0 < a → a < n → a%2 = 0 → b ≤ m →
    m*a%H ≠ n*b%H

theorem parity_bound {n m H : Nat} (cop : Nat.Coprime n m)
    (bound : n*m < H) : separates n m H := by
  intro a b ha lo _ hb h
  have left : m*a < H := Nat.lt_of_le_of_lt (Nat.mul_le_mul_left _ (Nat.le_of_lt lo))
    (by rw [Nat.mul_comm m n]; exact bound)
  have right : n*b < H := Nat.lt_of_le_of_lt (Nat.mul_le_mul_left _ hb) bound
  rw [Nat.mod_eq_of_lt left, Nat.mod_eq_of_lt right] at h
  have div : n ∣ m*a := by rw [h]; exact Nat.dvd_mul_right n b
  exact Nat.not_le_of_gt lo (Nat.le_of_dvd ha (cop.dvd_of_dvd_mul_left div))

theorem accepts_true {n H z a : Nat} (small : n < H)
    (hp : 0 < a) (hl : a < n) (he : a%2 = 0) (readout : n*z%H = a%H) :
    accepts n H z := by
  unfold accepts
  rw [readout, Nat.mod_eq_of_lt (Nat.lt_trans hl small)]
  exact ⟨hp,hl,he⟩

theorem rejects_rival {n m H z b : Nat} (sep : separates n m H)
    (hb : b ≤ m) (readout : m*z%H = b%H) : ¬accepts n H z := by
  rintro ⟨hp,hl,he⟩
  apply sep _ _ hp hl he hb
  calc
    m * (n * z % H) % H = m * (n*z) % H := Nat.mul_mod_mod _ _ _
    _ = n * (m*z) % H := by rw [← Nat.mul_assoc, Nat.mul_comm m n, Nat.mul_assoc]
    _ = n*b%H := by
      rw [← Nat.mul_mod_mod n (m*z) H, readout, Nat.mul_mod_mod]

def S (xs : List Nat) (j : Nat) := (xs.map (· ^ j)).sum
def matchTo (xs ys : List Nat) (k : Nat) : Prop :=
  ∀ j ∈ List.range (k+1), ys.length * S xs j = xs.length * S ys j
instance (xs ys : List Nat) (k : Nat) : Decidable (matchTo xs ys k) := by
  unfold matchTo
  infer_instance

def A : List Nat := [1,2,3,4,5,6,7]
def B : List Nat := [1,1,2,2,2,4,4,4,4,4,6,6,6,7,7]
def C : List Nat := [0,1,2,3,4]
def D : List Nat := [0,2,2,4]

theorem sharpSeven : matchTo A B 5 ∧ S A 6 = 184820 ∧ S B 6 = 15*26396 ∧
    B.length * S A 6 = A.length * S B 6 + 720 := by decide +kernel

theorem sharpFive : matchTo C D 3 ∧ S C 4 = 354 ∧ S D 4 = 4*72 ∧
    C.length * S D 4 = D.length * S C 4 + 24 := by decide +kernel

theorem third : matchTo [45,28] [49,36,36,25] 2 ∧
    (45*28)^2 = 49*36*36*25 ∧ S [45,28] 3 = 113077 ∧
    S [49,36,36,25] 3 = 2*113293 := by decide +kernel

theorem seven57 : separates 7 57 64 := by
  intro a b hp hs he hb
  omega

#print axioms parity_bound
#print axioms accepts_true
#print axioms rejects_rival
#print axioms sharpSeven
#print axioms sharpFive
#print axioms third
#print axioms seven57

end Beal
