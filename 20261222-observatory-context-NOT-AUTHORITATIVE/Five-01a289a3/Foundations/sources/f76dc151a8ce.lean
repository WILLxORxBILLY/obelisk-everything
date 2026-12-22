import Instance
set_option autoImplicit false
noncomputable section
namespace Otherness.Actuality
open Otherness.Return
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}

theorem available (nd : B.Nondegenerate) (x y : V) :
    x ≠ y ↔ ∃ p, B x p ≠ B y p := by
  rw [Ne, ← profiles nd]
  push Not
  rfl

theorem probeTurn (a : B.IsAlt) {x y p : V} (sep : B x p ≠ B y p) :
    turn B (x+y) p = p + (x+y) ∧ turn B (x+y) p ≠ p := by
  have h : B p (x+y) = 1 := by
    rw [map_add,Otherness.Return.symm a p x,Otherness.Return.symm a p y]
    exact (binary _).resolve_left (fun e => sep (sum_zero.mp e))
  refine ⟨hit h, ?_⟩
  rw [hit h]
  intro e
  exact sep (congrArg (fun t => B t p) (sum_zero.mp (add_eq_left.mp e)))

theorem pairTurn (a : B.IsAlt) (x y : V) :
    (turn B (x+y) x = x ∧ turn B (x+y) y = y) ∨
    (turn B (x+y) x = y ∧ turn B (x+y) y = x) := by
  rcases binary (B x y) with h|h
  · left
    simp [turn,map_add,a.self_eq_zero,Otherness.Return.symm a y x,h]
  · right
    refine ⟨Separation.swapEdge a h, ?_⟩
    rw [add_comm x y]
    exact Separation.swapEdge a ((Otherness.Return.symm a y x).trans h)

theorem noChoice (a : B.IsAlt) (choose : V → V → V)
    (cov : ∀ q x y, choose (turn B q x) (turn B q y) = turn B q (choose x y))
    (unordered : ∀ x y, choose x y = choose y x) (x y : V) :
    B x (choose x y) = B y (choose x y) := by
  by_contra sep
  apply (probeTurn a sep).2
  rw [← cov]
  rcases pairTurn a x y with h|h <;> rw [h.1,h.2]
  exact unordered y x

theorem orderedChoice (a : B.IsAlt) (x y : V) :
    (∃ choose : V → V → V,
      (∀ q u v, choose (turn B q u) (turn B q v) = turn B q (choose u v)) ∧
      B x (choose x y) ≠ B y (choose x y)) ↔ B x y = 1 := by
  constructor
  · rintro ⟨c,cov,sep⟩
    apply (binary _).resolve_left
    intro h
    apply (probeTurn a sep).2
    rw [← cov]
    have hx : turn B (x+y) x = x := by simp [turn,map_add,a.self_eq_zero,h]
    have hy : turn B (x+y) y = y := by
      simp [turn,map_add,a.self_eq_zero,Otherness.Return.symm a y x,h]
    rw [hx,hy]
  · intro h
    exact ⟨fun _ v => v,fun _ _ _ => rfl,by simp [h,a.self_eq_zero]⟩

theorem emptyTests {X Q Y : Type} (answer : X → Q → Y) {x y : X} (ne : x ≠ y) :
    (∃ S : Set Q, S = ∅ ∧ x ≠ y ∧ ∀ q ∈ S, answer x q = answer y q) :=
  ⟨∅,rfl,ne,fun _ h => False.elim h⟩

theorem evidence {X Q Y R : Type} (answer : X → Q → Y) (S : Set Q) (record : X → R) :
    (∀ x y, (∀ q ∈ S, answer x q = answer y q) → record x = record y) ↔
    (∀ x y, record x ≠ record y → ∃ q ∈ S, answer x q ≠ answer y q) := by
  constructor
  · intro h x y ne
    by_contra! no
    exact ne (h x y no)
  · intro h x y same
    by_contra ne
    obtain ⟨q,hq,d⟩ := h x y ne
    exact d (same q hq)
end Otherness.Actuality
