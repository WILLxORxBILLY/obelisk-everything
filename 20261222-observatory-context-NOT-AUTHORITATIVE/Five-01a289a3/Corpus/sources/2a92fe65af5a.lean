import Complement
namespace UnitTest
open Recursive Recursive.Term Complement
variable {A : Type}
def recode (u v : A → Bool) :=
  ∀ x y, xor (u x) (u y) = xor (v x) (v y)
theorem rigidity {u v : A → Bool} (h : recode u v) {a : A} (hit : u a ≠ v a)
    (x : A) : v x = !(u x) := by
  have e := h a x
  revert e hit
  cases u a <;> cases v a <;> cases u x <;> cases v x <;> decide

-- Arbitrary answer functions, with no fixed interpretation of true.
theorem difference {u v : A → Bool} (h : recode u v) {a : A} (hit : u a ≠ v a)
    (t : Term A) : xor (Recursive.read u t) (Recursive.read v t) = grade t := by
  induction t with
  | atom x => simp [grade,Recursive.read,rigidity h hit x]
  | diff p q i j =>
    change xor (xor (Recursive.read u p) (Recursive.read u q))
      (xor (Recursive.read v p) (Recursive.read v q)) = xor (grade p) (grade q)
    rw [← i,← j]
    cases Recursive.read u p <;> cases Recursive.read v p <;>
      cases Recursive.read u q <;> cases Recursive.read v q <;> rfl

variable (D : A → A → Bool)
-- The two codes use a single existing positive comparison, no complement primitive.
theorem actual {a b : A} (e : D a b = true) (p : A) (t : Term A) :
    xor (Recursive.read (D p) t)
      (Recursive.read (fun x => xor (D p x) (D a b)) t) = grade t := by
  apply difference (a:=a)
  · intro x y; dsimp only; rw [e]; cases D p x <;> cases D p y <;> decide
  · rw [e]; cases D p a <;> decide

theorem positive_units {a b : A} (e : D a b = true) (t : Term A) :
    Recursive.read (fun _ => D a b) t = grade t := by rw [e]; rfl

-- Both terms built from legal positive comparisons. Even all probes fail.
def K (i j : Fin 3) := i != j
def full (D : A → A → Bool) (t : Term A) := fun p => pair D t p
theorem triangle_loss : ¬ Decodes (full K) grade := by
  unfold Decodes
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have e : full K (atom 2) = full K (diff (atom 0) (atom 1)) := by
    funext p
    apply (complete _ _).mp _ p
    unfold Same
    decide
  have bad := h _ _ e
  contradiction

theorem no_restart (a b : A) (f : Term A → Bool)
    (init : ∀ x, f (atom x) = true)
    (join : ∀ x y, f (diff x y) = xor (f x) (f y)) :
    f (diff (atom a) (atom b)) = false := by rw [join,init,init]; rfl

variable {Y : Type}
-- A reader already knows u. Can it answer under a distinct relative coding?
theorem switch (obs : Term A → Y) {u v : A → Bool} (h : recode u v)
    {a : A} (hit : u a ≠ v a) (old : Decodes obs (Recursive.read u)) :
    Decodes obs (Recursive.read v) ↔ Decodes obs grade := by
  unfold Decodes at *
  rw [Obelisk.recovery_iff_constant_on_fibres] at old
  rw [Obelisk.recovery_iff_constant_on_fibres,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro k x y e
    rw [← difference h hit x,← difference h hit y,old x y e,k x y e]
  · intro k x y e
    have g := k x y e
    rw [← difference h hit x,← difference h hit y,old x y e] at g
    simpa using g

-- Coarsest refinement: preserve exactly what is needed to keep the old data
-- and support one changed coding.
theorem least (obs : Term A → Y) {u v : A → Bool} (h : recode u v)
    {a : A} (hit : u a ≠ v a) (old : Decodes obs (Recursive.read u))
    {Z : Type} (new : Term A → Z) (keep : Decodes new obs) :
    Decodes new (Recursive.read v) ↔ Decodes new (fun t => (obs t,grade t)) := by
  have prior : Decodes new (Recursive.read u) := by
    unfold Decodes at *
    rw [Obelisk.recovery_iff_constant_on_fibres] at keep old ⊢
    exact fun _ _ e => old _ _ (keep _ _ e)
  rw [switch new h hit prior]
  unfold Decodes at *
  rw [Obelisk.recovery_iff_constant_on_fibres] at keep
  rw [Obelisk.recovery_iff_constant_on_fibres,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun k x y e => Prod.ext (keep x y e) (k x y e),fun k x y e => congrArg Prod.snd (k x y e)⟩

#print axioms rigidity
#print axioms difference
#print axioms actual
#print axioms positive_units
#print axioms triangle_loss
#print axioms no_restart
#print axioms switch
#print axioms least
end UnitTest

namespace UnitTest
open Recursive Recursive.Term Complement
variable {A : Type} (D : A → A → Bool)
def invisible (t : Term A) := ∀ p : Term A, pair D t p = false

theorem odd_test :
    Decodes (full D) grade ↔ ¬ ∃ t, invisible D t ∧ grade t = true := by
  unfold Decodes
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · rintro k ⟨t,h,g⟩
    have same : full D t = full D (diff t t) := by
      funext p; simp [full,left,h p]
    have bad := k t _ same
    rw [g] at bad
    simp [grade,Recursive.read] at bad
  · intro k s t h
    apply Classical.byContradiction
    intro ne
    apply k
    refine ⟨diff s t,?_,(xor_iff _ _).mpr ne⟩
    intro p
    have e : pair D s p = pair D t p := congrFun h p
    simp [left,e]

theorem all_split (fail : ¬ Decodes (full D) grade) :
    ∃ z, ∀ t, full D (diff t z) = full D t ∧ grade (diff t z) = !(grade t) := by
  classical
  rw [odd_test D] at fail
  obtain ⟨z,h,g⟩ := Classical.byContradiction fail
  refine ⟨z,fun t => ⟨?_,?_⟩⟩
  · funext p; simp [full,left,h p]
  · change xor (grade t) (grade z) = _
    rw [g]; cases grade t <;> rfl

theorem count_once (f : Term A → Bool) (init : ∀ a, f (atom a) = true)
    (combine : ∀ u v, f (diff u v) = xor (f u) (f v)) :
    ∀ t, f t = grade t := by
  intro t
  induction t with
  | atom a => exact init a
  | diff p q i j => rw [combine,i,j]; rfl
#print axioms odd_test
#print axioms all_split
#print axioms count_once
end UnitTest
