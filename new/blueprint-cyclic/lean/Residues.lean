import Init

/-!
Natural-number arithmetic for two capacity bounds. All ceilings have
positive denominators under their hypotheses. Subtraction is truncated
natural subtraction. The proofs keep the domain bounds explicit.
-/
namespace Cyclic.Residues

def up (x m : Nat) : Nat := (x + m - 1) / m

/-- The least integer covering x objects using m slots per integer unit. -/
theorem covers {x m k : Nat} (hm : 0 < m) : up x m ≤ k ↔ x ≤ m*k := by
  unfold up
  rw [← Nat.lt_succ_iff, Nat.div_lt_iff_lt_mul hm, Nat.succ_mul,
    Nat.mul_comm k m]
  omega

/-- A single row pair excludes exactly one residue of X+1. -/
theorem exclusion {m h d X : Nat} (hm : 3 ≤ m) (hh : h < m)
    (hd : d = m - 2 + h) (hx : d ≤ X) :
    m * up (X - d) m + h ≤ X ↔ (X + 1) % m ≠ h := by
  have pos : 0 < m := by omega
  have offset : X - d + m - 1 = X + 1 - h := by omega
  unfold up
  rw [offset]
  constructor
  · intro bound eq
    have parts := Nat.mod_add_div (X+1) m
    have fit : X + 1 - h = m * ((X+1)/m) := by omega
    rw [fit, Nat.mul_div_cancel_left _ pos] at bound
    omega
  · intro different
    have parts := Nat.mod_add_div (X+1-h) m
    by_cases fit : X+1 = h + m*((X+1-h)/m)
    · exfalso
      apply different
      exact (congrArg (fun z => z % m) fit).trans
        ((Nat.add_mul_mod_self_left _ _ _).trans (Nat.mod_eq_of_lt hh))
    · omega

/-- The rational multiplier (B-d)/B rounds exactly to the affine shift
on this window, including its left endpoint. -/
theorem shift {B d X : Nat} (hB : B ≤ X) (hd : d ≤ B)
    (window : d*(X-B) < B) :
    up ((B-d)*X) B = X-d := by
  have lower := Nat.mul_le_mul_right X hd
  have left := Nat.mul_le_mul_left d hB
  have gap : (X-d)*B = (B-d)*X + d*(X-B) := by
    rw [Nat.sub_mul, Nat.sub_mul, Nat.mul_sub, Nat.mul_comm X B]
    omega
  unfold up
  apply Nat.div_eq_of_lt_le
  · omega
  · rw [Nat.add_mul, Nat.one_mul]
    omega

/-- Both arithmetic steps composed, keeping all integer witness bounds. -/
theorem exclusion_scaled {B m h d X : Nat} (hm : 3 ≤ m) (hh : h < m)
    (hd : d = m - 2 + h) (hB : B ≤ X) (db : d ≤ B)
    (window : d*(X-B) < B) :
    m * up (up ((B-d)*X) B) m + h ≤ X ↔ (X + 1) % m ≠ h := by
  rw [shift hB db window]
  exact exclusion hm hh hd (Nat.le_trans db hB)

/-- Existence of auxiliary capacities for the three inequalities is
equivalent to avoiding the same residue. No hidden rounding operation
is required by the inequalities themselves. -/
theorem auxiliary {B m h d X : Nat} (hm : 3 ≤ m) (hh : h < m)
    (hd : d = m - 2 + h) (hB : B ≤ X) (db : d ≤ B)
    (window : d*(X-B) < B) :
    (∃ a b : Nat, (B-d)*X ≤ B*a ∧ a ≤ m*b ∧ m*b+h ≤ X) ↔
    (X+1)%m ≠ h := by
  rw [← exclusion_scaled hm hh hd hB db window]
  have bp : 0 < B := by omega
  have mp : 0 < m := by omega
  constructor
  · rintro ⟨a,b,f,g,hx⟩
    have first := (covers bp).mpr f
    have last := (covers mp).mpr (Nat.le_trans first g)
    exact Nat.le_trans (Nat.add_le_add_right (Nat.mul_le_mul_left m last) h) hx
  · intro hx
    exact ⟨up ((B-d)*X) B, up (up ((B-d)*X) B) m,
      (covers bp).mp (Nat.le_refl _), (covers mp).mp (Nat.le_refl _), hx⟩

/-- A strict d < B keeps the auxiliary capacities positive. -/
theorem positive_auxiliary {B m h d X : Nat} (hm : 3 ≤ m) (hh : h < m)
    (hd : d = m - 2 + h) (hB : B ≤ X) (db : d < B)
    (window : d*(X-B) < B) :
    (∃ a b : Nat, 0 < a ∧ 0 < b ∧ (B-d)*X ≤ B*a ∧ a ≤ m*b ∧ m*b+h ≤ X) ↔
    (X+1)%m ≠ h := by
  rw [← auxiliary hm hh hd hB (Nat.le_of_lt db) window]
  constructor
  · rintro ⟨a,b,_,_,i,j,k⟩
    exact ⟨a,b,i,j,k⟩
  · rintro ⟨a,b,i,j,k⟩
    have pos : 0 < (B-d)*X := Nat.mul_pos (by omega) (by omega)
    have ha : 0 < a := by
      cases a with
      | zero => rw [Nat.mul_zero] at i; omega
      | succ => exact Nat.zero_lt_succ _
    have hb : 0 < b := by
      cases b with
      | zero => rw [Nat.mul_zero] at j; omega
      | succ => exact Nat.zero_lt_succ _
    exact ⟨a,b,ha,hb,i,j,k⟩

#print axioms positive_auxiliary
#print axioms auxiliary
#print axioms covers
#print axioms exclusion
#print axioms shift
#print axioms exclusion_scaled
end Cyclic.Residues
