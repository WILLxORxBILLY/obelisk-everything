import Obelisk
import Depth
import Same
namespace PortGap
open Obelisk.One PortPairs PortChoice Second Blind FixedTests Classical Anonymous
noncomputable section
variable {P : Type} {H : Op P} {x y : Act H}

theorem three (h : Axiom H) (hit : one x y) : Room P := by
  obtain ⟨a,b,ab,u⟩ := x.property
  obtain ⟨c,d,cd,v⟩ := y.property
  by_cases k : ∃ p, a ≠ p ∧ b ≠ p
  · obtain ⟨_,l,r⟩ := k
    exact of_triple ab l r
  have small (p : P) : a = p ∨ b = p := by
    by_contra e
    exact k ⟨p,fun d => e (.inl d),fun d => e (.inr d)⟩
  have dxy := (stationary h _ _ hit).choose_spec.2.2
  exfalso
  apply dxy
  apply Subtype.ext
  rw [u,v]
  rcases small c with rfl|rfl <;> rcases small d with rfl|rfl
  · exact (cd rfl).elim
  · rfl
  · exact funext (((axiom_iff H).mp h).sym _ _)
  exact (cd rfl).elim

theorem from_touch (h : Axiom H) (hit : one x y) (q : ℕ) (pq : 0 < q) :
    ∃ a, ∃ r : Rail H a, x = r.ray 0 ∧ y = r.ray q ∧
      (∀ z, profile OrderFree x y = profile OrderFree x z →
        (∀ p : ℕ, 0 < p → z.val (r.u 0) = r.u 0 →
          ¬ (z.val (r.u p) = r.u p ∨ z.val (x.val (r.u p)) = x.val (r.u p))) ∧
        (∀ p : ℕ, 0 < p → ∀ w : Act H, OrderFree x w →
          w.val (r.u q) = r.u p ∨ w.val (r.u q) = x.val (r.u p) →
            profile OrderFree x (turn h w z) ≠ profile OrderFree x z)) ∧
      (q = 1 → ∀ n : ℕ, 2 ≤ n → n ≤ 17 →
        profile OrderFree x y ≠ profile OrderFree x (r.ray n)) := by
  have m := three h hit
  obtain ⟨a,xa,ya,d⟩ := stationary h x y hit
  obtain ⟨b,ab,rfl⟩ := rebase h m x xa
  obtain ⟨c,ac,rfl⟩ := rebase h m y ya
  have bc : b ≠ c := by rintro rfl; exact d rfl
  obtain ⟨u,inj,e0,ec,out,step,mul⟩ := grid h ab ac bc q pq
  let r : Rail H a := ⟨u,inj,out,step,mul⟩
  have x0 : pair H ab = r.ray 0 := Subtype.ext (congrArg (s H a) e0.symm)
  have y0 : pair H ac = r.ray q := Subtype.ext (congrArg (s H a) ec.symm)
  refine ⟨a,r,x0,y0,?_⟩
  rw [x0,y0]
  constructor
  · intro z same
    exact ⟨fun p pp hz ans => r.opposite_any h m p q pp pq z hz ans same,
      fun p pp w edge ans => r.barrier h m p q pp pq w z same edge ans⟩
  intro eq n lo hi
  rw [eq]
  exact r.first_seventeen h m n lo hi

theorem infinite_tests (h : Axiom H) (hit : one x y) :
    (∃ f : ℕ → Act H, Function.Injective f ∧ ∀ n, profile OrderFree x y (f n)) ∧
    (∃ f : ℕ → Act H, Function.Injective f ∧ ∀ n, OrderFree x (f n) ∧
    ∀ z, profile OrderFree x y = profile OrderFree x z →
      ¬ cell OrderFree (f n) z ∧ ¬ signal OrderFree (f n) z ∧
      profile OrderFree x (turn h (f n) z) ≠ profile OrderFree x z) :=
  depth h (three h hit) hit
end
end PortGap
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms PortGap.three
#print axioms PortGap.from_touch
#print axioms PortGap.infinite_tests
