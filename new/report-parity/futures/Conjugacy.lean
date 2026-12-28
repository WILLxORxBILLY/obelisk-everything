import Turns
import Future

/-!
States and actor labels may initially be renamed independently. The
conjugacy of all thirty named turns forces their gap maps to agree.
When order separates both tables, only a single global flip can remain
between the two renamings. A row action yields such a conjugacy if it
renames all letters uniformly and the target rows separate states.
-/
set_option autoImplicit false
namespace Conjugacy
open Turns

def Intertwines (c d : Table) (F H : X → X) : Prop :=
  ∀ a x, F (R c a x) = R d (H a) (F x)

variable {c d : Table} {F H : X → X}

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 50000 in
/-- An active step changes the incidence with b by B(a,b). -/
theorem incidence_change : ∀ g a b : G, B g a = true →
    B (T a g) b = (B g b ^^ B a b) := by decide +kernel

theorem flip_twice (x : X) : flip (flip x) = x := by simp [Turns.flip]
theorem flip_ne (x : X) : flip x ≠ x := by
  intro eq
  have e : (!x.1) = x.1 := congrArg Prod.fst eq
  cases h : x.1 <;> simp [h] at e

/-- Fixed points recover the incidence of a state with a named actor. -/
theorem incidence (fi : Function.Injective F) (h : Intertwines c d F H) (x a : X) :
    B (F x).2 (H a).2 = B x.2 a.2 := by
  have eq : (R d (H a) (F x) = F x) ↔ R c a x = x := by
    rw [← h]
    exact ⟨fun e => fi e,congrArg F⟩
  rw [fixed,fixed] at eq
  unfold Active at eq
  exact (show ∀ u v : Bool, ((¬ u = true) ↔ ¬ v = true) → u = v by decide) _ _ eq

/-- Comparing incidence before and after one active step recovers
incidence between two actor labels without identifying labels with states. -/
theorem actor_incidence (fi : Function.Injective F) (h : Intertwines c d F H) (a b : X) :
    B (H a).2 (H b).2 = B a.2 b.2 := by
  obtain ⟨g,hg,_⟩ := common a.2 a.2
  let x : X := (false,g)
  have act : B x.2 a.2 = true := (b_sym g a.2).trans hg
  have act' := (incidence fi h x a).trans act
  have eq := incidence fi h (R c a x) b
  rw [h,projection,projection,incidence_change _ _ _ act',
    incidence_change _ _ _ act,incidence fi h x b] at eq
  exact (show ∀ u v w : Bool, (u ^^ v) = (u ^^ w) → v = w by decide) _ _ _ eq

theorem same_gap (fi : Function.Injective F) (hs : Function.Surjective H)
    (h : Intertwines c d F H) (x : X) : (F x).2 = (H x).2 := by
  apply Classical.byContradiction
  intro ne
  obtain ⟨g,a,b⟩ := separate _ _ ne
  obtain ⟨y,hy⟩ := hs (false,g)
  have eq := (incidence fi h x y).trans (actor_incidence fi h x y).symm
  rw [hy] at eq
  exact Bool.noConfusion (a.symm.trans (eq.trans b))

theorem alternatives (fi : Function.Injective F) (hs : Function.Surjective H)
    (h : Intertwines c d F H) (x : X) : F x = H x ∨ F x = flip (H x) := by
  have e := same_gap fi hs h x
  have bit : ∀ u v : Bool, u = v ∨ u = !v := by decide
  rcases bit (F x).1 (H x).1 with same | other
  · exact .inl (Prod.ext same e)
  · exact .inr (Prod.ext other e)

/-- If just one endpoint changes sign, the two distinct ordered
products would have the same image. -/
theorem neighbor (oc : Order c) (od : Order d)
    (fi : Function.Injective F) (hs : Function.Surjective H)
    (h : Intertwines c d F H) (x a : X) (active : Active x a)
    (same : F x = H x) : F a = H a := by
  rcases alternatives fi hs h a with eq | other
  · exact eq
  have act : Active (H x) (H a) := (actor_incidence fi h x a).trans active
  have collapse : F (R c x a) = F (R c a x) := by
    rw [h,h,other,same,flipped,order_flip od _ _ act,flip_twice]
  exact (flip_ne _ ((order_flip oc x a active).symm.trans (fi collapse))).elim

theorem global_choice (oc : Order c) (od : Order d)
    (fi : Function.Injective F) (hs : Function.Surjective H)
    (h : Intertwines c d F H) : F = H ∨ F = Turns.flip ∘ H := by
  by_cases some_eq : ∃ x, F x = H x
  · obtain ⟨x,hx⟩ := some_eq
    left
    funext y
    obtain ⟨g,a,b⟩ := common x.2 y.2
    have mid := neighbor oc od fi hs h x (false,g) a hx
    exact neighbor oc od fi hs h (false,g) y ((b_sym g y.2).trans b) mid
  · right
    funext x
    exact (alternatives fi hs h x).resolve_left (fun eq => some_eq ⟨x,eq⟩)

/-- The two-sorted condition is equivalent to a product isomorphism on
actors and one possible global sign change on states. -/
theorem between (oc : Order c) (od : Order d) (fi : Function.Injective F)
    (hs : Function.Surjective H) :
    Intertwines c d F H ↔ Intertwines c d H H ∧ (F = H ∨ F = Turns.flip ∘ H) := by
  constructor
  · intro h
    have cases := global_choice oc od fi hs h
    refine ⟨?_,cases⟩
    rcases cases with eq | eq
    · exact eq ▸ h
    · intro a x
      have e := h a x
      rw [eq,Function.comp_apply,Function.comp_apply,flipped] at e
      exact (flip_twice _).symm.trans ((congrArg Turns.flip e).trans (flip_twice _))
  · rintro ⟨prod,eq | eq⟩
    · exact eq.symm ▸ prod
    · intro a x
      rw [eq,Function.comp_apply,Function.comp_apply,prod,flipped]

theorem classify (o : Order c) (fi : Function.Injective F) (hs : Function.Surjective H) :
    Intertwines c c F H ↔ Intertwines c c H H ∧ (F = H ∨ F = Turns.flip ∘ H) :=
  between o o fi hs

/-- The weaker assumptions on the two maps already imply bijectivity
of the actor map. Its product equation holds even on silent inputs. -/
theorem actor_symmetry (o : Order c) (fi : Function.Injective F)
    (hs : Function.Surjective H) (h : Intertwines c c F H) :
    (Function.Injective H ∧ Function.Surjective H) ∧
      ∀ a x, H (R c a x) = R c (H a) (H x) := by
  obtain ⟨prod,choice⟩ := (classify o fi hs).mp h
  refine ⟨⟨?_,hs⟩,prod⟩
  intro x y eq
  apply fi
  rcases choice with e | e
  · rw [e,eq]
  · rw [e,Function.comp_apply,Function.comp_apply,eq]

/-! Relating a uniform renaming of future rows to the signed turns. -/

variable {O P : Type} (read : X → O) (view : X → P) (rename : O → P)

def Rows (c d : Table) (F H : X → X) : Prop :=
  ∀ x w, Future.row (R d) view (F x) (w.map H) = rename (Future.row (R c) read x w)

private theorem map_onto (hs : Function.Surjective H) (w : List X) :
    ∃ u, List.map H u = w := by
  induction w with
  | nil => exact ⟨[],rfl⟩
  | cons a w ih =>
    obtain ⟨b,rfl⟩ := hs a
    obtain ⟨u,rfl⟩ := ih
    exact ⟨b::u,rfl⟩

/-- Injectivity of a proposed state map follows from separated source
rows if the answer renaming itself is injective. -/
theorem row_injective (sep : Function.Injective (Future.row (R c) read))
    (ri : Function.Injective rename) (rows : Rows read view rename c d F H) :
    Function.Injective F := by
  intro x y e
  apply sep
  funext w
  apply ri
  rw [← rows x w,← rows y w,e]

theorem from_rows (hs : Function.Surjective H)
    (sep : Function.Injective (Future.row (R d) view)) (rows : Rows read view rename c d F H) :
    Intertwines c d F H := by
  intro a x
  apply sep
  funext w
  obtain ⟨u,rfl⟩ := map_onto hs w
  exact (rows (R c a x) u).trans (rows x (a::u)).symm

theorem rows_iff (hs : Function.Surjective H)
    (sep : Function.Injective (Future.row (R d) view)) :
    Rows read view rename c d F H ↔
    Intertwines c d F H ∧ ∀ x, view (F x) = rename (read x) := by
  constructor
  · intro h
    exact ⟨from_rows read view rename hs sep h,fun x => h x []⟩
  · rintro ⟨h,now⟩ x w
    induction w generalizing x with
    | nil => exact now x
    | cons a w ih =>
      have eq := ih (R c a x)
      rw [h] at eq
      exact eq

theorem row_classification (o : Order c) (fi : Function.Injective F)
    (hs : Function.Surjective H) (sep : Function.Injective (Future.row (R c) view)) :
    Rows read view rename c c F H ↔
    (Intertwines c c H H ∧ (F = H ∨ F = Turns.flip ∘ H)) ∧
      ∀ x, view (F x) = rename (read x) := by
  rw [rows_iff read view rename hs sep,classify o fi hs]

#print axioms incidence_change
#print axioms incidence
#print axioms actor_incidence
#print axioms same_gap
#print axioms global_choice
#print axioms between
#print axioms classify
#print axioms actor_symmetry
#print axioms row_injective
#print axioms from_rows
#print axioms rows_iff
#print axioms row_classification
end Conjugacy
