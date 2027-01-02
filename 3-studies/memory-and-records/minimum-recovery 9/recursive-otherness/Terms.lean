import Std

/-!
The only connective on answers is "different". This file distinguishes
a derived comparison term from an extra member of the original carrier.
No assumption is made that all terms have original representatives.
-/
set_option autoImplicit false
namespace Recursive
variable {A : Type}

inductive Term (A : Type) where
  | atom (a : A)
  | diff (s t : Term A)

open Term

def read (u : A → Bool) : Term A → Bool
  | atom a => u a
  | diff s t => xor (read u s) (read u t)

def pair (D : A → A → Bool) (s t : Term A) : Bool :=
  read (fun a => read (D a) t) s

def Sym (D : A → A → Bool) : Prop := ∀ a b, D a b = D b a
def Diag (D : A → A → Bool) : Prop := ∀ a, D a a = false

variable {D : A → A → Bool}

theorem xor_iff (u v : Bool) : xor u v = true ↔ u ≠ v := by
  cases u <;> cases v <;> decide

/-- The only symmetric irreflexive Boolean relation with a positive pair. -/
theorem only_bit (b : Bool → Bool → Bool) (s : Sym b) (z : Diag b)
    (hit : ∃ x y, b x y = true) : b = xor := by
  have e : b false true = true := by
    obtain ⟨x,y,h⟩ := hit
    cases x <;> cases y
    · rw [z] at h; contradiction
    · exact h
    · rw [s]; exact h
    · rw [z] at h; contradiction
  funext x y
  cases x <;> cases y
  · exact z _
  · exact e
  · exact (s true false).trans e
  · exact z _

theorem base (a b : A) : pair D (atom a) (atom b) = D a b := rfl

/-- Only four original entries are read. The derived question is tested
at a and b. This result needs neither a new original input nor a way to
evaluate two composite expressions against each other. -/
theorem first_triangle {a b : A} (aa : D a a = false) (ab : D a b = true)
    (ba : D b a = true) (bb : D b b = false) :
    let h := fun t => decide (D a t ≠ D b t)
    D a b = true ∧ h a = true ∧ h b = true ∧
    D a ≠ D b ∧ h ≠ D a ∧ h ≠ D b := by
  let h := fun t => decide (D a t ≠ D b t)
  have ha : h a = true := by simp [h,aa,ba]
  have hb : h b = true := by simp [h,ab,bb]
  refine ⟨ab,ha,hb,?_,?_,?_⟩
  · intro e
    exact Bool.false_ne_true (aa.symm.trans ((congrFun e a).trans ba))
  · intro e
    exact (Ne.symm Bool.false_ne_true) (ha.symm.trans ((congrFun e a).trans aa))
  · intro e
    exact (Ne.symm Bool.false_ne_true) (hb.symm.trans ((congrFun e b).trans bb))

theorem left (s t u : Term A) :
    pair D (diff s t) u = xor (pair D s u) (pair D t u) := rfl

theorem right (s t u : Term A) :
    pair D s (diff t u) = xor (pair D s t) (pair D s u) := by
  induction s with
  | atom a => rfl
  | diff x y ix iy =>
    rw [left,ix,iy,left,left]
    cases pair D x t <;> cases pair D x u <;> cases pair D y t <;>
      cases pair D y u <;> rfl

theorem symmetric (sym : Sym D) : Sym (pair D) := by
  intro s t
  induction s with
  | atom a =>
    induction t with
    | atom b => exact sym a b
    | diff p q ip iq => rw [right,left,ip,iq]
  | diff p q ip iq => rw [left,right,ip,iq]

theorem alternating (sym : Sym D) (diag : Diag D) : Diag (pair D) := by
  intro s
  induction s with
  | atom a => exact diag a
  | diff x y ix iy =>
    rw [left,right,right,ix,iy,symmetric sym y x]
    cases pair D x y <;> rfl

/-- Only the original entries and evaluation of a comparison against a
common probe are prescribed. Symmetry determines the other argument. -/
theorem unique (F : Term A → Term A → Bool) (sf : Sym F)
    (old : ∀ a b, F (atom a) (atom b) = D a b)
    (eval : ∀ p q r, F (diff p q) r = true ↔ F p r ≠ F q r) :
    F = pair D := by
  have law (p q r : Term A) : F (diff p q) r = xor (F p r) (F q r) :=
    Bool.eq_iff_iff.mpr ((eval p q r).trans (xor_iff _ _).symm)
  funext s t
  induction s with
  | atom a =>
    induction t with
    | atom b => exact old a b
    | diff x y ix iy =>
      rw [sf,law,sf x,sf y,ix,iy,right]
  | diff x y ix iy => rw [law,ix,iy,left]

/-- A triangle of derived tests on every positive edge, at any depth. -/
theorem triangle (sym : Sym D) (diag : Diag D) {s t : Term A}
    (h : pair D s t = true) :
    pair D t (diff s t) = true ∧ pair D (diff s t) s = true ∧
    s ≠ t ∧ t ≠ diff s t ∧ diff s t ≠ s := by
  have z := alternating sym diag
  have ht : pair D t (diff s t) = true := by rw [right,z,symmetric sym t s,h]; rfl
  have hs : pair D (diff s t) s = true := by rw [left,z,symmetric sym t s,h]; rfl
  have ne (x y : Term A) (e : pair D x y = true) : x ≠ y := by
    rintro rfl
    rw [z] at e
    contradiction
  exact ⟨ht,hs,ne _ _ h,ne _ _ ht,ne _ _ hs⟩

theorem no_cut (sym : Sym D) (diag : Diag D) {a b : A} (edge : D a b = true)
    (color : Term A → Bool) :
    ¬ ∀ s t, pair D s t = true → color s ≠ color t := by
  intro ok
  obtain ⟨ht,hs,_⟩ := triangle sym diag (s := atom a) (t := atom b) edge
  have u := ok (atom a) (atom b) edge
  have v := ok _ _ ht
  have w := ok _ _ hs
  revert u v w
  cases color (atom a) <;> cases color (atom b) <;>
    cases color (diff (atom a) (atom b)) <;> decide

/-- Agreement against all primitive probes is already complete. -/
def Same (D : A → A → Bool) (s t : Term A) : Prop :=
  ∀ a, pair D s (atom a) = pair D t (atom a)

theorem complete (s t : Term A) :
    Same D s t ↔ ∀ u, pair D s u = pair D t u := by
  constructor
  · intro e u
    induction u with
    | atom a => exact e a
    | diff x y ix iy => rw [right,right,ix,iy]
  · exact fun h a => h (atom a)

theorem consistent (sym : Sym D) {x y s t : Term A}
    (a : Same D x y) (b : Same D s t) : pair D x s = pair D y t := by
  rw [(complete _ _).mp a, symmetric sym y s,(complete _ _).mp b, symmetric sym t y]

theorem fusion (x y z : Term A) :
    Same D z (diff x y) ↔ ∀ t, pair D z t = xor (pair D x t) (pair D y t) :=
  complete _ _

/-- Iterating the construction yields no inaccessible new behavior. -/
def flat : Term (Term A) → Term A
  | atom s => s
  | diff s t => diff (flat s) (flat t)

theorem flatten (s t : Term (Term A)) :
    pair (pair D) s t = pair D (flat s) (flat t) := by
  induction s with
  | atom a =>
    induction t with
    | atom b => rfl
    | diff x y ix iy => rw [right,ix,iy]; exact (right _ _ _).symm
  | diff x y ix iy => rw [left,ix,iy,flat,left]

theorem stable (s t : Term (Term A)) :
    Same (pair D) s t ↔ Same D (flat s) (flat t) := by
  change (∀ u, pair (pair D) s (atom u) = pair (pair D) t (atom u)) ↔ _
  simp only [flatten, flat]
  exact (complete _ _).symm

end Recursive
#print axioms Recursive.only_bit
#print axioms Recursive.first_triangle
#print axioms Recursive.unique
#print axioms Recursive.alternating
#print axioms Recursive.triangle
#print axioms Recursive.no_cut
#print axioms Recursive.complete
#print axioms Recursive.consistent
#print axioms Recursive.fusion
#print axioms Recursive.stable
