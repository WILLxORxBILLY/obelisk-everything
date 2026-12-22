import SilenceLaw

/-! The count and all its zeros are conclusions. Integer remainders
are used for termination only. -/
namespace Obelisk.Frontier
open Obelisk.Grouping Obelisk.Grouping.CountFromContrast Obelisk.Grouping.Orbit

private theorem balanced (x d : ℤ) (hd : 0 < d) :
    ∃ m : ℤ, 4 * (x - m*d)^2 ≤ d^2 := by
  let k := d.toNat
  have eq : (k : ℤ) = d := Int.toNat_of_nonneg hd.le
  have pos : 0 < k := by omega
  have lo := Int.le_bmod (x := x) pos
  have hi := Int.bmod_le (x := x) pos
  have div := Int.bmod_add_bdiv x k
  rw [eq] at lo hi div
  refine ⟨x.bdiv k,?_⟩
  rw [mul_comm (x.bdiv k),show x - d*x.bdiv k = x.bmod k by omega]
  have l : 0 ≤ d + 2 * x.bmod k := by omega
  have u : 0 ≤ d - 2 * x.bmod k := by omega
  nlinarith only [mul_nonneg l u]

def energy (x : Bag) := dot_raw x x

theorem reduction (z v : Bag) (nz : z ≠ 0) (quiet : dark z v) :
    ∃ m n : ℤ, energy (v - (m • z + n • H z)) < energy z := by
  have hz : 0 < energy z := self_pos nz
  obtain ⟨m,hm⟩ := balanced (dot_raw z v) (energy z) hz
  obtain ⟨n,hn⟩ := balanced (dot_raw (H z) v) (2*energy z) (by omega)
  let w := v - (m • z + n • H z)
  have move : dark z w := dark_law.sub quiet (dark_law.add
    (dark_law.signed (dark_law.self z) m) (dark_law.signed (dark_law.step (dark_law.self z)) n))
  have total : 2 * dot_raw z w ^ 2 + dot_raw (H z) w ^ 2 = 2 * energy z * energy w := by
    have h := complementary z w
    rw [show count z w = 0 from move,zero_add] at h
    have q : flipPair (flipPair z) = -z := by
      funext j; fin_cases j <;> simp [flipPair]
    rw [← show count (flipPair z) w = 2 * energy z * energy w from h,count,q]
    simp [dot_raw,H]
    ring
  have left : dot_raw z w = dot_raw z v - m*energy z := by
    simp only [w,energy,dot_raw,Pi.sub_apply,Pi.add_apply,Pi.smul_apply,smul_eq_mul]
    simp [H]; ring
  have right : dot_raw (H z) w = dot_raw (H z) v - n*(2*energy z) := by
    simp only [w,energy,dot_raw,Pi.sub_apply,Pi.add_apply,Pi.smul_apply,smul_eq_mul]
    simp [H]; ring
  rw [← left] at hm
  rw [← right] at hn
  refine ⟨m,n,?_⟩
  change energy w < energy z
  by_contra! h
  nlinarith only [hm,hn,total,mul_le_mul_of_nonneg_left h hz.le,mul_pos hz hz]

theorem Law.complete {D : RelationOnBags} (h : Law D) (z v : Bag) (q : dark z v) : D z v := by
  by_cases zero : z = 0
  · rw [zero]; exact h.swap (h.zero v)
  obtain ⟨m,n,lt⟩ := reduction z v zero q
  let y : Bag := m • z + n • H z
  have inside {E : RelationOnBags} (law : Law E) : E z y :=
    law.add (law.signed (law.self z) m) (law.signed (law.step (law.self z)) n)
  have qt : dark (v-y) z := dark_law.swap (dark_law.sub q (inside dark_law))
  have rec' := Law.complete h (v-y) z qt
  simpa using h.add (h.swap rec') (inside h)
termination_by (energy z).toNat
decreasing_by exact (Int.toNat_lt_toNat (self_pos zero)).mpr lt

theorem unique {D : RelationOnBags} : Law D ↔ D = dark := by
  constructor
  · intro h
    funext z v
    exact propext ⟨h.sound, h.complete z v⟩
  · rintro rfl; exact dark_law

/-- One closure operation suffices. -/
def mix (x y w : Bag) := x - y + H (x - w)
def Compact (D : RelationOnBags) : Prop :=
  (∀ z, D z z) ∧ (∀ z v, D z v → D v z) ∧
    (∀ z x y w, D z x → D z y → D z w → D z (mix x y w)) ∧
    (∀ z, (∀ v, D z v) → z = 0)

theorem compact_iff (D : RelationOnBags) : Compact D ↔ D = dark := by
  rw [← unique]
  constructor
  · rintro ⟨base,swap,closed,detects⟩
    have sub {z x y : Bag} (hx : D z x) (hy : D z y) : D z (x-y) := by
      simpa [mix,show H 0 = 0 by funext j; fin_cases j <;> decide] using closed z x y x hx hy hx
    have step {z x : Bag} (hx : D z x) : D z (H x) := by
      have q : D z 0 := by simpa using sub hx hx
      simpa [mix] using closed z x x 0 hx hx q
    exact ⟨base,fun {z v} => swap z v,sub,step,detects⟩
  · intro h
    exact ⟨h.self,fun _ _ => h.swap,fun _ _ _ _ hx hy hw =>
      h.add (h.sub hx hy) (h.step (h.sub hx hw)),h.detects⟩
end Obelisk.Frontier
#print axioms Obelisk.Frontier.reduction
#print axioms Obelisk.Frontier.unique
#print axioms Obelisk.Frontier.compact_iff
