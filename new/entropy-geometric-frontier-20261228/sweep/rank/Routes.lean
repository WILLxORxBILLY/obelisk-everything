import Mathlib.Logic.Equiv.Basic

/-! Arbitrary matchings of equally sized fibres over a spanning tree.
    Additional edges can carry independent bijections. -/
set_option autoImplicit false
namespace PacketRoutes
variable {I R : Type}

structure Tree (I R : Type) where
  root : I
  parent : I → I
  height : I → ℕ
  lower : ∀ i, i ≠ root → height (parent i) < height i
  up : I → R ≃ R

namespace Tree
variable [DecidableEq I] (t : Tree I R)

/-- Transport a root rank along the unique tree path to i. -/
def route (i : I) : R ≃ R :=
  if _h : i = t.root then Equiv.refl R
  else (route (t.parent i)).trans (t.up i)
termination_by t.height i
decreasing_by exact t.lower i _h

def tag (i : I) (x : R) := (t.route i).symm x

theorem keep (i : I) (ne : i ≠ t.root) (x : R) :
    t.tag i (t.up i x) = t.tag (t.parent i) x := by
  unfold tag
  rw [route, dite_eq_right ne]
  simp

end Tree
abbrev Extras (I R : Type) := I → I → (R ≃ R) → Prop

inductive Reach (t : Tree I R) (E : Extras I R) : I → R → I → R → Prop
  | refl (i x) : Reach t E i x i x
  | tree (i : I) (ne : i ≠ t.root) (x : R) :
      Reach t E (t.parent i) x i (t.up i x)
  | add (i j : I) (f : R ≃ R) (edge : E i j f) (x : R) :
      Reach t E i x j (f x)
  | symm {i j x y} : Reach t E i x j y → Reach t E j y i x
  | trans {i j k x y z} : Reach t E i x j y → Reach t E j y k z → Reach t E i x k z

variable [DecidableEq I]
inductive Hol (t : Tree I R) (E : Extras I R) : R → R → Prop
  | refl (x) : Hol t E x x
  | loop (i j : I) (f : R ≃ R) (edge : E i j f) (x : R) :
      Hol t E (t.tag i x) (t.tag j (f x))
  | symm {x y} : Hol t E x y → Hol t E y x
  | trans {x y z} : Hol t E x y → Hol t E y z → Hol t E x z

variable (t : Tree I R) (E : Extras I R)

theorem root_path (i : I) (x : R) : Reach t E t.root (t.tag i x) i x := by
  by_cases h : i = t.root
  · subst i
    simp [Tree.tag,Tree.route]
    exact Reach.refl _ _
  · let y := (t.up i).symm x
    have eq : t.up i y = x := Equiv.apply_symm_apply _ _
    have p := (root_path (t.parent i) y).trans (Reach.tree i h y)
    rw [← t.keep i h y,eq] at p
    exact p
termination_by t.height i
decreasing_by exact t.lower i h

theorem root_loop {u v : R} (h : Hol t E u v) : Reach t E t.root u t.root v := by
  induction h with
  | refl x => exact .refl _ _
  | loop i j f e x =>
    exact ((root_path t E i x).trans (.add i j f e x)).trans (root_path t E j (f x)).symm
  | symm _ ih => exact ih.symm
  | trans _ _ ih ik => exact ih.trans ik

theorem reach_iff {i j : I} {x y : R} :
    Reach t E i x j y ↔ Hol t E (t.tag i x) (t.tag j y) := by
  constructor
  · intro h
    induction h with
    | refl _ _ => exact .refl _
    | tree i h x => rw [t.keep i h x]; exact .refl _
    | add i j f e x => exact .loop i j f e x
    | symm _ ih => exact ih.symm
    | trans _ _ ih ik => exact ih.trans ik
  · intro h
    exact ((root_path t E i x).symm.trans (root_loop t E h)).trans (root_path t E j y)

theorem tree_iff {i j : I} {x y : R} :
    Reach t (fun _ _ _ => False) i x j y ↔ t.tag i x = t.tag j y := by
  rw [reach_iff]
  constructor
  · intro h
    generalize t.tag i x = u at h ⊢
    generalize t.tag j y = v at h ⊢
    induction h with
    | refl _ => rfl
    | loop _ _ _ e _ => exact False.elim e
    | symm _ ih => exact ih.symm
    | trans _ _ ih ik => exact ih.trans ik
  · intro h
    rw [h]
    exact .refl _

#print axioms Tree.keep
#print axioms root_path
#print axioms root_loop
#print axioms reach_iff
#print axioms tree_iff
end PacketRoutes
