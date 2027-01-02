import Family
import ObeliskV6.Bridges.ConstitutiveDistinctions

set_option autoImplicit false
namespace Response.Algebra
variable {W : Type} (B : Algebra W) (q : W → Bool)
def SquareLaw := ∀ x y, q (B.join x y) = xor (xor (q x) (q y)) (B.test x y)
def Keeps (d : W) := ∀ t, q (B.flipAt d t) = q t
def Descends (d : W) := ∀ t, B.test t d = false → q (B.join t d) = q t

theorem keep_iff (law : B.SquareLaw q) (d : W) (active : B.Active d) :
    B.Keeps q d ↔ q d = true := by
  constructor
  · intro k
    obtain ⟨t,ht⟩ := active
    have h := k t
    have e := (B.sym t d).trans ht
    unfold flipAt at h
    rw [ite_eq_left e,law,e] at h
    cases u : q d <;> cases v : q t <;> simp [u,v] at *
  · intro hd t
    unfold flipAt
    cases e : B.test t d
    · rfl
    · change q (B.join t d) = q t
      rw [law,hd,e]
      cases q t <;> rfl

theorem descend_iff (law : B.SquareLaw q) (d : W) :
    B.Descends q d ↔ q d = false := by
  constructor
  · intro h
    have e := h d (B.diag d)
    rw [law,B.diag] at e
    cases u : q d <;> simp [u] at *
  · intro hd t ht
    rw [law,hd,ht]
    cases q t <;> rfl

theorem dichotomy (law : B.SquareLaw q) (d : W) (active : B.Active d) :
    B.Keeps q d ↔ ¬ B.Descends q d := by
  rw [B.keep_iff q law d active,B.descend_iff q law d]
  cases q d <;> decide

theorem invisible_split (law : B.SquareLaw q) (d : W) (active : B.Active d)
    (k : B.Keeps q d) (x : W) (hx : B.test x d = false) :
    (∀ y, B.test y d = false → B.test (B.join x d) y = B.test x y) ∧
    q (B.join x d) ≠ q x := by
  have hd := (B.keep_iff q law d active).mp k
  constructor
  · intro y hy
    rw [B.law,B.sym d y,hy]
    cases B.test x y <;> rfl
  · rw [law,hx,hd]
    cases q x <;> decide

theorem obstruction (law : B.SquareLaw q) (u v : W) (hu : B.Active u)
    (hv : B.Active v) (hw : B.Active (B.join u v)) (orth : B.test u v = false)
    (ku : B.Keeps q u) (kv : B.Keeps q v) :
    B.Descends q (B.join u v) ∧ ¬ B.Keeps q (B.join u v) := by
  have a := (B.keep_iff q law u hu).mp ku
  have b := (B.keep_iff q law v hv).mp kv
  rw [B.descend_iff q law,B.keep_iff q law _ hw,law,a,b,orth]
  decide
end Response.Algebra

namespace OneCell
open ObeliskV6.Cocycles.Z2xZ2
open ObeliskV6.Bridges.RefinementTable
open ObeliskV6.Bridges.ConstitutiveDistinctions
theorem all_active_blocked (q : G → Bool) (law : isRefinement q = true) (np : NoPreferred q)
    (d : G) (hd : d ≠ zero) :
    q d = true ∧ (∀ x, chiB x d = true → q (add x d) = q x) ∧
    (∀ x, chiB x d = false → q (add x d) ≠ q x) := by
  rw [(noPreferred_forces_q8 q).mp ⟨law,np⟩]
  refine ⟨?_,?_,?_⟩
  · revert hd
    rcases d with ⟨_|_,_|_⟩ <;> decide
  all_goals
    intro x
    revert hd
    rcases d with ⟨_|_,_|_⟩ <;> rcases x with ⟨_|_,_|_⟩ <;> decide
end OneCell
#print axioms Response.Algebra.dichotomy
#print axioms Response.Algebra.invisible_split
#print axioms Response.Algebra.obstruction
#print axioms OneCell.all_active_blocked

namespace Response.Algebra
variable {W : Type} (B : Algebra W) (q : W → Bool)

-- Equality of the full signed comparison record detects precisely the silent shifts of zero sign.
theorem record_kernel (law : B.SquareLaw q) (P : W → Prop)
    (x r : W) (hx : P x) :
    ((∀ y, P y → B.test (B.join x r) y = B.test x y) ∧ q (B.join x r) = q x) ↔
    ((∀ y, P y → B.test r y = false) ∧ q r = false) := by
  have comp : (∀ y, P y → B.test (B.join x r) y = B.test x y) ↔
      (∀ y, P y → B.test r y = false) := by
    constructor
    · intro h y hy
      have e := h y hy
      rw [B.law] at e
      cases a : B.test x y <;> cases b : B.test r y <;> simp [a,b] at *
    · intro h y hy
      rw [B.law,h y hy]
      cases B.test x y <;> rfl
  rw [comp,law]
  constructor
  · rintro ⟨h,e⟩
    rw [B.sym x r,h x hx] at e
    refine ⟨h,?_⟩
    cases a : q x <;> cases b : q r <;> simp [a,b] at *
  · rintro ⟨h,e⟩
    rw [B.sym x r,h x hx,e]
    exact ⟨h,by cases q x <;> rfl⟩

-- Four witnesses of the same direction. The last partner cannot have the first three signs.
theorem four_witness (law : B.SquareLaw q) (g u v : W)
    (hv : B.test g v = false) (huv : B.test u v = true)
    (a : q g = true) (b : q (B.join g u) = true) (c : q (B.join g v) = true) :
    q (B.join (B.join g u) v) = false := by
  rw [law,a,hv] at c
  have ev : q v = false := by cases e : q v <;> simp [e] at *
  rw [law,b,ev,B.law,hv,huv]
  rfl
end Response.Algebra
#print axioms Response.Algebra.record_kernel
#print axioms Response.Algebra.four_witness
