import Absence
open Absence
namespace Threshold
variable {A : Type} (B : A → A → Bool)

-- Fix the original question. An input is two different failures, not two virtual names.
def Pair (p q : A) := {z : Failure B p q × Failure B p q // z.1 ≠ z.2}
def cut (p q : A) (z : Pair B p q) :=
  separates B p q z.val.1.val z.val.2.val
def atMostTwo (p q : A) :=
  ∀ x y z : Failure B p q, x ≠ y → x ≠ z → y = z

theorem pair_repair {Y : Type} (p q : A) (read : Pair B p q → Y) :
    Rec read (cut B p q) ↔ ∀ z w, read z = read w →
      ∀ t, gap B z.val.1.val z.val.2.val t = gap B w.val.1.val w.val.2.val t := by
  rw [Rec, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h z w e t
    simpa only [cut,cancel] using congrFun (h z w e) t
  · intro h z w e
    funext t
    simpa only [cut,cancel] using h z w e t

theorem two (p q : A) (sep : ∀ x y, (∀ t, B t x = B t y) → x = y) :
    Rec (fun _ : Pair B p q => ()) (cut B p q) ↔ atMostTwo B p q := by
  rw [Rec, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro k x y z a b
    have g := k ⟨(x,y),a⟩ ⟨(x,z),b⟩ rfl
    apply Subtype.ext
    apply sep
    intro t
    have e := congrFun g t
    change separates B p q x.val y.val t = separates B p q x.val z.val t at e
    rw [cancel,cancel] at e
    unfold gap at e
    revert e
    cases B t x.val <;> cases B t y.val <;> cases B t z.val <;> decide
  · rintro k ⟨⟨x,y⟩,a⟩ ⟨⟨u,v⟩,b⟩ _
    change x ≠ y at a
    change u ≠ v at b
    funext t
    change separates B p q x.val y.val t = separates B p q u.val v.val t
    by_cases e : x = u
    · subst u
      rw [k x y v a b]
    · have r := k x y u a e
      subst u
      have s := k y x v (Ne.symm a) b
      subst v
      simp [cancel,gap,ne_comm]
end Threshold
#print axioms Threshold.pair_repair
#print axioms Threshold.two
