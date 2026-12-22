import QuotientSize
import Mathlib.Tactic.Linarith

/-! An intrinsic law for silence. No count enters the hypotheses. -/
namespace Obelisk.Frontier
open Obelisk.Grouping Obelisk.Grouping.CountFromContrast Obelisk.Grouping.Orbit

abbrev RelationOnBags := Bag → Bag → Prop

structure Law (D : RelationOnBags) : Prop where
  self : ∀ z, D z z
  swap : ∀ {z v}, D z v → D v z
  sub : ∀ {z v w}, D z v → D z w → D z (v - w)
  step : ∀ {z v}, D z v → D z (H v)
  detects : ∀ z, (∀ v, D z v) → z = 0

def dark (z v : Bag) := count z v = 0

theorem dark_iff (z v : Bag) :
    dark z v ↔ dot_raw (flipPair z) v = 0 ∧ dot_raw (H (flipPair z)) v = 0 := by
  unfold dark count
  generalize dot_raw (flipPair z) v = x
  generalize dot_raw (H (flipPair z)) v = y
  constructor
  · intro h
    constructor <;> nlinarith [sq_nonneg x,sq_nonneg y]
  · rintro ⟨rfl,rfl⟩; decide

theorem dark_swap (z v : Bag) : count z v = count v z := by
  simp [count,dot_raw,flipPair,H]
  ring

theorem dark_law : Law dark where
  self z := (dark_iff z z).mpr ⟨congrArg Prod.fst (at_label z),congrArg Prod.snd (at_label z)⟩
  swap := by intro z v h; unfold dark at *; rwa [dark_swap]
  sub := by
    intro z x y hx hy
    have reduce (w : Bag) : dot_raw w (x-y) = dot_raw w x - dot_raw w y := by
      simp [dot_raw]; ring
    rw [dark_iff,reduce,reduce,(dark_iff _ _).mp hx |>.1,(dark_iff _ _).mp hx |>.2,
      (dark_iff _ _).mp hy |>.1,(dark_iff _ _).mp hy |>.2]
    simp
  step := by intro z v h; unfold dark at *; rw [doubling,h,mul_zero]
  detects := by
    intro z h
    by_contra nz
    have live := CountFromContrast.total_pos (z := z) (v := z) nz nz
    have x : count z z = 0 := h z
    have y : count z (flipPair z) = 0 := h _
    rw [x,dark_swap (flipPair z),y] at live
    omega

namespace Law
variable {D : RelationOnBags} (h : Law D) {z v w : Bag}
include h

theorem zero (x : Bag) : D x 0 := by simpa using h.sub (h.self x) (h.self x)
theorem neg (p : D z v) : D z (-v) := by simpa using h.sub (h.zero z) p
theorem add (p : D z v) (q : D z w) : D z (v+w) := by
  simpa only [sub_neg_eq_add] using h.sub p (h.neg q)
theorem copies (p : D z v) (n : ℕ) : D z (n • v) := by
  induction n with
  | zero => simpa using h.zero z
  | succ n ih => rw [succ_nsmul]; exact h.add ih p
theorem signed (p : D z v) (n : ℤ) : D z (n • v) := by
  cases n with
  | ofNat n => simpa using h.copies p n
  | negSucc n =>
    change D z ((-((n+1 : ℕ) : ℤ)) • v)
    rw [neg_smul, natCast_zsmul]
    exact h.neg (h.copies p (n+1))

/-- Copy reciprocity needs no assumed scaling of numerical answers. -/
theorem across (n : ℕ) (p : D z (n • v)) : D (n • z) v := by
  have mix := h.swap (h.add (h.swap p) (h.swap (h.copies (h.self v) n)))
  have zq := h.sub (h.copies (h.self (z+v)) n) mix
  rw [smul_add,add_sub_cancel_right] at zq
  simpa using h.sub (h.swap zq) (h.swap (h.copies (h.self z) n))

theorem contained (p : D z v) {x : Bag} (hx : x ∈ closure z v) : D z x := by
  obtain ⟨r,s,t,u,rfl⟩ := (mem _ _ _).mp hx
  exact h.add (h.add (h.signed (h.self z) r) (h.signed (h.step (h.self z)) s))
    (h.add (h.signed p t) (h.signed (h.step p) u))

theorem sound (p : D z v) : dark z v := by
  by_cases hz : z = 0
  · rw [hz]; exact dark_law.swap (dark_law.zero _)
  let n := (closure z v).toAddSubgroup.index
  have hit (x : Bag) : D (n • z) x :=
    h.across n (h.contained p ((closure z v).toAddSubgroup.nsmul_index_mem x))
  have nz := h.detects _ hit
  have eq : n = 0 := (smul_eq_zero.mp nz).resolve_right hz
  have c : Nat.card (Bag ⧸ closure z v) = 0 := eq
  unfold dark
  rw [← quotient_size,c,Int.natCast_zero]
end Law
end Obelisk.Frontier
#print axioms Obelisk.Frontier.Law.across
#print axioms Obelisk.Frontier.Law.sound
#print axioms Obelisk.Frontier.dark_law
