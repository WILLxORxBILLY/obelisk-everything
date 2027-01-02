import Global

/- A named leaf is held at the output. Swapping two incoming branches
   at a vertex changes the presentation only. A rotation changes a single
   split through an F-curve. -/
set_option autoImplicit false
open Relation
namespace Skeleton

inductive Tree (L : Type) where
  | leaf (a : L)
  | pair (x y : Tree L)

namespace Tree
variable {L : Type} {a b c : Tree L}

def names : Tree L → List L
  | leaf i => [i]
  | pair x y => names x ++ names y

inductive Pivot : Tree L → Tree L → Prop
  | assoc (x y z) : Pivot (pair (pair x y) z) (pair x (pair y z))
  | swap (x y) : Pivot (pair x y) (pair y x)
  | left {a b : Tree L} (z) : Pivot a b → Pivot (pair a z) (pair b z)
  | right {a b : Tree L} (z) : Pivot a b → Pivot (pair z a) (pair z b)
  | rev {a b : Tree L} : Pivot a b → Pivot b a

abbrev Path := ReflTransGen (Pivot (L := L))

theorem perm (h : Pivot a b) : a.names.Perm b.names := by
  induction h with
  | assoc => simp [names]
  | swap => exact List.perm_append_comm
  | left z _ ih => exact ih.append_right _
  | right z _ ih => exact ih.append_left _
  | rev _ ih => exact ih.symm

theorem preserve (h : Path a b) : a.names.Perm b.names := by
  induction h with
  | refl => exact List.Perm.refl _
  | tail _ r ih => exact ih.trans (perm r)

theorem reverse (h : Path a b) : Path b a := by
  induction h with
  | refl => exact .refl
  | tail _ r ih => exact .head (.rev r) ih

theorem left (z : Tree L) (h : Path a b) : Path (pair a z) (pair b z) := by
  induction h with
  | refl => exact .refl
  | tail _ r ih => exact .tail ih (.left z r)

theorem right (z : Tree L) (h : Path a b) : Path (pair z a) (pair z b) := by
  induction h with
  | refl => exact .refl
  | tail _ r ih => exact .tail ih (.right z r)

theorem size (t : Tree L) : 0 < t.names.length := by
  induction t with
  | leaf => simp [names]
  | pair a b x y => simp only [names,List.length_append]; omega

theorem peel {i : L} (t : Tree L) (has : i ∈ t.names) :
    t = leaf i ∨ ∃ s, Path t (pair (leaf i) s) := by
  induction t with
  | leaf j =>
    have e : i = j := by simpa [names] using has
    exact .inl (by rw [e])
  | pair u v l r =>
    right
    rcases List.mem_append.mp has with here|there
    · rcases l here with e|⟨s,h⟩
      · exact ⟨v,by rw [e]⟩
      · exact ⟨pair s v,.tail (left v h) (.assoc _ _ _)⟩
    · rcases r there with e|⟨s,h⟩
      · exact ⟨u, by rw [e]; exact .single (.swap _ _)⟩
      · exact ⟨pair s u,.head (.swap _ _) (.tail (left u h) (.assoc _ _ _))⟩

theorem connected (h : a.names.Perm b.names) : Path a b := by
  suffices all : ∀ n : ℕ, ∀ x y : Tree L, x.names.length = n →
      x.names.Perm y.names → Path x y from all _ _ _ rfl h
  intro n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro x y nx eq
    obtain ⟨i,hi⟩ := List.exists_mem_of_ne_nil _ (List.ne_nil_of_length_pos (size x))
    have hy := eq.mem_iff.mp hi
    rcases peel x hi with rfl|⟨u,hu⟩ <;> rcases peel y hy with rfl|⟨v,hv⟩
    · exact .refl
    · have e := (eq.trans (preserve hv)).length_eq
      simp only [names,List.length_append,List.length_cons,List.length_nil] at e
      have := size v
      omega
    · have e := ((preserve hu).symm.trans eq).length_eq
      simp only [names,List.length_append,List.length_cons,List.length_nil] at e
      have := size u
      omega
    · have q := (preserve hu).symm.trans (eq.trans (preserve hv))
      have t := (preserve hu).length_eq
      simp [names] at q t
      exact hu.trans ((right _ (ih _ (by omega : u.names.length < n) u v rfl q)).trans
        (reverse hv))
end Tree

open GlobalDegree
variable {X L S : Type} [TopologicalSpace X] {Z : Set X} {k : ℕ}
   {a : Horizon.Strata X S} {c : Comb Z k}

/-- Only local incidences. In a stable tree the leaves other than the
fixed output are L. Values of point on unused words are immaterial. -/
structure Incidence (L : Type) (a : Horizon.Strata X S) (c : Comb Z k) where
  start : Tree L
  point : Tree L → X
  initial : point start = c.x
  pivot : ∀ s t, start.names.Perm s.names → Tree.Pivot s t →
    point s = point t ∨ Step (point s) (point t) Z k
  face : ∀ i, a.dim i ≤ 1 → ∀ x ∈ a.part i, ∃ t, start.names.Perm t.names ∧
    (point t = x ∨ Step (point t) x Z k)

theorem network (b : Incidence L a c) (i : S) (lo : a.dim i ≤ 1) (x : X) (hx : x ∈ a.part i) :
    ReflTransGen (fun u v => Step u v Z k) c.x x := by
  have walk (t : Tree L) (p : Tree.Path b.start t) :
      ReflTransGen (fun u v => Step u v Z k) c.x (b.point t) := by
    induction p with
    | refl => rw [b.initial]
    | tail p s ih =>
        rcases b.pivot _ _ (Tree.preserve p) s with e|h
        · rw [← e]; exact ih
        · exact .tail ih h
  obtain ⟨t,n,h⟩ := b.face i lo x hx
  have w := walk t (Tree.connected n)
  exact h.elim (fun e => e ▸ w) (fun step => .tail w step)

theorem topDifferential (b : Incidence L a c) (closed : IsClosed Z)
    (affine : ∀ i, 2 ≤ a.dim i → Horizon.Patch (a.part i) Z) :
    ∀ x, x ∉ Z :=
  GlobalDegree.global a closed c (network b) affine

#print axioms Tree.preserve
#print axioms Tree.peel
#print axioms Tree.connected
#print axioms network
#print axioms topDifferential
end Skeleton
