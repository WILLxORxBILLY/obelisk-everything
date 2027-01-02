import Std

/-!
  Arithmetic steps in FLAT.md. No imports beyond Lean's standard library.
  The power-of-two result is uniform in the dimension.
-/
namespace FlatArithmetic

private theorem oddFactor (s u v : Nat) (hu : u%2 = 1) (hv : u*v = 2^s) : u=1 := by
  induction s generalizing v with
  | zero =>
    exact Nat.eq_one_of_dvd_one ⟨v,hv.symm⟩
  | succ t ih =>
    rw [Nat.pow_succ] at hv
    have hm := congrArg (· % 2) hv
    rw [Nat.mul_mod u,hu,Nat.one_mul,Nat.mod_mod] at hm
    have he : v = (v/2)*2 := by omega
    apply ih (v/2)
    apply Nat.eq_of_mul_eq_mul_right (m := 2) (by decide)
    rw [Nat.mul_assoc, ← he,hv]

theorem dimension (s k : Nat) (h : k*k = 2^s + 1) : k = 3 ∧ s = 3 := by
  have hs := Nat.two_pow_pos s
  have hk : k > 1 := by
    apply Classical.byContradiction; intro h'
    have hh : k=0 ∨ k=1 := by omega
    rcases hh with rfl|rfl <;> simp at h <;> omega
  have ht : s > 0 := by
    apply Classical.byContradiction; intro h'
    have hz : s=0 := by omega
    rw [hz] at h
    have := Nat.mul_le_mul hk hk
    simp at h
    omega
  have hm := congrArg (· % 2) h
  rw [Nat.mul_mod k] at hm
  have hs' : 2^s=2^(s-1)*2 := by
    conv => lhs; rw [show s=s-1+1 by omega, Nat.pow_succ]
  rw [hs'] at hm
  have ho : k%2=1 := by
    apply Classical.byContradiction; intro h'
    rw [show k%2=0 by omega] at hm
    omega
  have hh : k=4*(k/4)+1 ∨ k=4*(k/4)+3 := by omega
  have h3 : k=3 := by
    rcases hh with h1|h1
    · have hv : (2*(k/4)+1)*(8*(k/4))=2^s := by grind
      have := oddFactor _ _ _ (by omega) hv
      omega
    · have hv : (2*(k/4)+1)*(8*(k/4)+8)=2^s := by grind
      have := oddFactor _ _ _ (by omega) hv
      omega
  exact ⟨h3, (Nat.pow_right_inj (a:=2) (by decide)).mp (by rw [h3] at h; omega)⟩

-- N = 24ρ = d vvᵀ where v is primitive integral. Diagonal moments of N
-- are 24 and 96. Multiplicity counts include only nonzero coordinates.
theorem profiles (d a b c : Nat)
    (div : d=1 ∨ d=2 ∨ d=4)
    (norm : d*(a+4*b+9*c)=24)
    (moment : d*d*(a+16*b+81*c)=96)
    (primitive : a+c>0) :
    (d=1 ∧ a=15 ∧ b=0 ∧ c=1) ∨
    (d=2 ∧ a=8 ∧ b=1 ∧ c=0) ∨
    (d=4 ∧ a=6 ∧ b=0 ∧ c=0) := by
  rcases div with rfl|rfl|rfl <;> omega

theorem balanced (a b c d : Nat)
    (total : a+b+c+d=36) (xy : a+b=c+d)
    (xz : a+c=b+d) (yz : a+d=b+c) :
    a=9 ∧ b=9 ∧ c=9 ∧ d=9 := by omega

theorem counts :
    16 * 2^10 + 448 * 2^5 + 16 * 15 * 2^7 = 61440 ∧
    40 * 2^6 * 6 = 15360 ∧ 15360 * 4 = 61440 := by decide

#print axioms dimension
#print axioms profiles
#print axioms balanced
#print axioms counts
end FlatArithmetic
