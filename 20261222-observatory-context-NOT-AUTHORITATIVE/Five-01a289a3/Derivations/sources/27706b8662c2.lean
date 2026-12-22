import Access
namespace Directions

/-- One complementary pair of columns covers every ambiguity. -/
theorem pair_covers {V I : Type} [DecidableEq I] {s : Space V} (f : Frame s I)
    (u t : V) (commonCol : ∀ j, s.B (f.d j) u = true)
    (zero : s.Q u = false) (good : s.Q t = true) (perp : s.B t u = false) :
    Panel f (fun b : Bool => if b then t else s.add t u) := by
  rw [panel_iff]
  constructor
  · intro j
    cases j <;> simp [s.pol,zero,good,perp]
  · intro i _
    cases e : s.B (f.d i) t
    · exact ⟨false,by simp [bilR,commonCol i,e]⟩
    · exact ⟨true,e⟩

theorem odd_factor (a r l : Nat) (odd : r % 2 = 1) (h : 2^a ∣ l*r) :
    2^a ∣ l := by
  induction a generalizing l with
  | zero => simp
  | succ a ih =>
    obtain ⟨u,e⟩ := h
    have even : l % 2 = 0 := by
      have w := congrArg (fun x : Nat => x % 2) e
      change (l*r)%2 = (2^(a+1)*u)%2 at w
      rw [Nat.mul_mod,odd,Nat.pow_succ, Nat.mul_mod (2^a*2) u] at w
      simp at w
      exact w
    obtain ⟨v,g⟩ := Nat.dvd_of_mod_eq_zero even
    subst l
    rw [Nat.pow_succ,Nat.mul_comm (2^a),Nat.mul_assoc,Nat.mul_assoc] at e
    have w := ih v ⟨u,Nat.eq_of_mul_eq_mul_left (by decide : 0 < 2) e⟩
    rw [Nat.pow_succ,Nat.mul_comm (2^a)]
    exact Nat.mul_dvd_mul_left _ w

theorem binary_growth (r : Nat) : 2*r ≤ 2^r := by
  induction r with
  | zero => decide
  | succ r h =>
    by_cases k : r = 0
    · subst r; decide
    rw [Nat.pow_succ]
    omega

/-- The period l repeats r times. Each split block supplies an independent flip. -/
theorem orbit_bound (a b l r k size : Nat)
    (factor : l*r = 2^a*b) (bpos : 0 < b)
    (orbit : l * 2^k ≤ size)
    (cases : r%2 = 1 ∨ r ≤ k) : 2^a ≤ size := by
  have p := Nat.pow_pos (by decide : 0 < 2) (n:=a)
  have m : 2^a ≤ l*r := by rw [factor]; exact Nat.le_mul_of_pos_right _ bpos
  refine Nat.le_trans ?_ orbit
  rcases cases with odd|split
  · have div := odd_factor a r l odd ⟨b,factor⟩
    have nz : 0 < l := by
      by_cases e : l = 0
      · rw [e,Nat.zero_mul] at m
        omega
      · omega
    exact Nat.le_trans (Nat.le_of_dvd nz div) (Nat.le_mul_of_pos_right _ (Nat.pow_pos (by decide)))
  · have d := Nat.pow_le_pow_right (by decide : 0 < 2) split
    have z := binary_growth r
    exact Nat.le_trans m (Nat.mul_le_mul_left _ (by omega))

theorem whole_pair_repeat (r w : Nat) (odd : (r*w)%2 = 1) : r%2=1 := by
  rw [Nat.mul_mod] at odd
  by_cases h : r%2 = 0
  · simp [h] at odd
  · omega

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms pair_covers
#print axioms odd_factor
#print axioms binary_growth
#print axioms orbit_bound
#print axioms whole_pair_repeat
end Directions
