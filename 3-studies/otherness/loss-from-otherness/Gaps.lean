import Repair
open Absence Repair
namespace Gaps
variable {Y : Type}
abbrev Legal (n : Nat) (allow : Nat → Prop) := {x : Input n // allow (target x)}

-- Arbitrary restriction on the anonymous splits. No auxiliary record.
theorem exact (n : Nat) (allow : Nat → Prop) (f : Nat → Y) :
    Rec (fun v : Legal n allow => old v.val) (fun v => f (target v.val)) ↔
      ∀ k, k < n/2 → allow k → allow (k+1) → f k = f (k+1) := by
  rw [Rec, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro r k hk a b
    obtain ⟨x,y,e,u,v⟩ := adjacent n k hk
    have g := r ⟨x,by rw [u]; exact a⟩ ⟨y,by rw [v]; exact b⟩ e
    change f (target x) = f (target y) at g
    rwa [u,v] at g
  · rintro r ⟨x,a⟩ ⟨y,b⟩ e
    change old x = old y at e
    change f (target x) = f (target y)
    have hx := bounds x
    have hy := bounds y
    rcases (show target x = target y ∨ target x + 1 = target y ∨ target y + 1 = target x by omega) with g|g|g
    · rw [g]
    · rw [← g]
      exact r _ (by omega) a (by rwa [g])
    · rw [← g]
      exact (r _ (by omega) b (by rwa [g])).symm

theorem interval (n : Nat) (allow : Nat → Prop) (f : Nat → Y)
    (r : Rec (fun v : Legal n allow => old v.val) (fun v => f (target v.val)))
    (a b : Nat) (order : a ≤ b) (limit : b ≤ n/2)
    (ok : ∀ k, a ≤ k → k ≤ b → allow k) : f a = f b := by
  have step := (exact n allow f).mp r
  induction b with
  | zero => rw [show a = 0 by omega]
  | succ b ih =>
    by_cases e : a = b+1
    · rw [e]
    exact (ih (by omega) (by omega) (fun k l u => ok k l (by omega))).trans
      (step b (by omega) (ok _ (by omega) (by omega)) (ok _ (by omega) (by omega)))

theorem missing (n : Nat) (allow : Nat → Prop) (k : Nat) (h : ¬ allow k) :
    Rec (fun v : Legal n allow => old v.val) (fun v => k < target v.val) := by
  apply (exact n allow (fun z => k < z)).mpr
  intro i _ a _
  have g : i ≠ k := by intro eq; rw [eq] at a; contradiction
  apply propext
  omega
end Gaps
#print axioms Gaps.exact
#print axioms Gaps.interval
#print axioms Gaps.missing
