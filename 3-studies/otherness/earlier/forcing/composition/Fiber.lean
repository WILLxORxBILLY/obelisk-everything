import Axiom
import Mathlib.Data.Finset.Card

/-!
A single occurrence of the argument flows through one of the three
slots at each evaluation. The two anchor slots agree by symmetry.
An anchor evaluation loses at most one distinct image, unless the
whole expression becomes constant.
-/
namespace Obelisk.Composition
open Obelisk.One
variable {P : Type}

/-- Number of live anchor occurrences. Fixed-anchor evaluations cost zero. -/
inductive Cost (H : Op P) : ℕ → (P → P) → Prop where
  | id : Cost H 0 _root_.id
  | probe {k : ℕ} {f : P → P} (a b : P) (h : Cost H k f) :
      Cost H k (fun x => s H a b (f x))
  | anchor {k : ℕ} {f : P → P} (a b : P) (h : Cost H k f) :
      Cost H (k+1) (fun x => s H a (f x) b)

variable {H : Op P} (h : Axiom H)
include h

/-- Off the skipped diagonal, a moving anchor is injective whenever
the fixed probe differs from the fixed anchor. -/
theorem anchor_unique {a b x y : P} (ab : a ≠ b) (ax : a ≠ x) (ay : a ≠ y)
    (eq : s H a x b = s H a y b) : x = y := by
  have law := (axiom_iff H).mp h
  have twice : s H a x (s H a y b) = b := by rw [← eq,law.twice]
  exact ((law.contact ax ay (.inl rfl) (.inl rfl) b).mp twice).resolve_right ab.symm

theorem one_loss [DecidableEq P] {a b : P} (ab : a ≠ b) (v : Finset P) :
    v.card ≤ (v.image (fun x => s H a x b)).card + 1 := by
  have le : (v.erase a).card ≤ (v.image (fun x => s H a x b)).card := by
    apply Finset.card_le_card_of_injOn (fun x => s H a x b)
    · intro x hx
      exact Finset.mem_image_of_mem _ (Finset.mem_erase.mp hx).2
    · intro x hx y hy
      exact anchor_unique h ab (Finset.mem_erase.mp hx).1.symm (Finset.mem_erase.mp hy).1.symm
  by_cases ha : a ∈ v
  · exact (Finset.card_erase_add_one ha).symm.le.trans (Nat.succ_le_succ le)
  rw [Finset.erase_eq_of_notMem ha] at le
  exact le.trans (Nat.le_succ _)

variable {i o e : P} (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
include io ie oe

/-- Uniform finite rank-loss bound, stronger than the single-fiber estimate. -/
theorem image_bound [DecidableEq P] {k : ℕ} {f : P → P} (t : Cost H k f)
    (nc : ∃ x y, f x ≠ f y) (u : Finset P) : u.card ≤ (u.image f).card + k := by
  induction t with
  | id => simp
  | @probe k f a b _ ih =>
    obtain ⟨x,y,diff⟩ := nc
    have sub := ih ⟨x,y,fun xy => diff (congrArg (s H a b) xy)⟩
    have undo : Function.Involutive (s H a b) := ((axiom_iff H).mp h).twice a b
    change u.card ≤ (u.image (s H a b ∘ f)).card + k
    rw [← Finset.image_image, Finset.card_image_of_injective _ undo.injective]
    exact sub
  | @anchor k f a b _ ih =>
    obtain ⟨x,y,diff⟩ := nc
    have sub := ih ⟨x,y,fun xy => diff (congrArg (fun z => s H a z b) xy)⟩
    have ab : a ≠ b := by
      rintro rfl
      have fixed (z : P) : s H a z a = a := by
        by_cases az : a = z
        · simp [az]
        exact ((axiom_iff H).mp h).anchor (of_triple io ie oe) _ _ az
      exact diff ((fixed _).trans (fixed _).symm)
    have le := one_loss h ab (u.image f)
    change u.card ≤ (u.image ((fun z => s H a z b) ∘ f)).card + (k+1)
    rw [← Finset.image_image]
    omega

theorem fiber_bound {k : ℕ} {f : P → P} (t : Cost H k f)
    (nc : ∃ x y, f x ≠ f y) (p : P) (u : Finset P) (hit : ∀ x ∈ u, f x = p) :
    u.card ≤ k+1 := by
  classical
  have small : (u.image f).card ≤ 1 := by
    apply Finset.card_le_one.mpr
    intro a ha b hb
    obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp ha
    obtain ⟨y,hy,rfl⟩ := Finset.mem_image.mp hb
    exact (hit x hx).trans (hit y hy).symm
  have bound := image_bound h io ie oe t nc u
  omega

theorem large_iff {k : ℕ} {f : P → P} (t : Cost H k f) (p : P)
    {u v : Finset P} (hu : k+2 ≤ u.card) (hv : k+2 ≤ v.card) :
    (∃ x ∈ u, f x ≠ p) ↔ ∃ x ∈ v, f x ≠ p := by
  have reach (w : Finset P) (hw : k+2 ≤ w.card) (x : P) (hx : f x ≠ p) :
      ∃ y ∈ w, f y ≠ p := by
    by_contra miss
    push Not at miss
    obtain ⟨y,hy⟩ := Finset.card_pos.mp (show 0 < w.card by omega)
    have nc : ∃ x y, f x ≠ f y := ⟨x,y,fun eq => hx (eq.trans (miss y hy))⟩
    have impossible := fiber_bound h io ie oe t nc p w miss
    omega
  exact ⟨fun ⟨x,_,hx⟩ => reach v hv x hx,fun ⟨x,_,hx⟩ => reach u hu x hx⟩

end Obelisk.Composition
#print axioms Obelisk.Composition.anchor_unique
#print axioms Obelisk.Composition.one_loss
#print axioms Obelisk.Composition.image_bound
#print axioms Obelisk.Composition.fiber_bound
#print axioms Obelisk.Composition.large_iff
