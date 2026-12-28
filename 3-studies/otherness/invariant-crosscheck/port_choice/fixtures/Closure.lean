import Core
import Outside
open CoreRows Return
namespace Closure
variable {I : Type} (B : I → I → Bool)
def edge (x y : I) := B x y = true

theorem antichain (s : ∀ x y, B x y = B y x) (d : ∀ x, B x x = false) (c : Outside.Closed B)
    {x a y : I} (live : B x y = true) (k : covers (edge B) x a) : B x = B a := by
  have p : B a y = true := k y live
  funext t
  cases f : B x t with
  | true => exact (show B a t = true from k t f).symm
  | false =>
    cases g : B a t with
    | false => rfl
    | true =>
      have no (u : I) (l : B x u = false) (r : B a u = true) (q : B y u = true) :
          False := by
        obtain ⟨w,h⟩ := c y u q
        have m : B x w = true := by rw [s,h,s y x,s u x,live,l]; rfl
        have n : B a w = true := k w m
        rw [s,h,s y a,s u a,p,r] at n
        contradiction
      cases z : B y t with
      | true => exact False.elim (no t f g z)
      | false =>
        obtain ⟨u,h⟩ := c a t g
        have q : B y u = true := by rw [s,h,p,s t y,z]; rfl
        have j : B a x = false := by
          cases e : B a x with
          | false => rfl
          | true =>
            have l : B x a = true := (s x a).trans e
            have r : B a a = true := k a l
            rw [d] at r
            contradiction
        have l : B x u = false := by rw [s,h,j,s t x,f]; rfl
        have r : B a u = true := by rw [s,h,d,s t a,g]; rfl
        exact False.elim (no u l r q)

theorem everyMember (s : ∀ x y, B x y = B y x) (d : ∀ x, B x x = false)
    (c : Outside.Closed B) {x y : I} (live : B x y = true)
    {S : I → Prop} (h : ∀ t, common (edge B) S t ↔ edge B x t) :
    (∃ z, S z) ∧ ∀ a, S a → B x = B a := by
  constructor
  · apply Classical.byContradiction
    intro n
    have e : B x x = true := (h x).mp (fun a p => False.elim (n ⟨a,p⟩))
    rw [d] at e
    contradiction
  · exact fun a k => antichain B s d c live (fun t u => (h t).mpr u a k)

theorem exact (s : ∀ x y, B x y = B y x) (d : ∀ x, B x x = false)
    (c : Outside.Closed B) {x y : I} (live : B x y = true) :
    essential (edge B) x ↔ ∀ a, B x = B a → a = x := by
  constructor
  · intro e a h
    exact (e (fun t => t = a) (fun u => by
      unfold edge
      rw [h]
      exact ⟨fun g => g a rfl,fun g t k => k.symm ▸ g⟩)).symm
  · intro n S h
    obtain ⟨⟨a,k⟩,q⟩ := everyMember B s d c live h
    exact n a (q a k) ▸ k
end Closure
#print axioms Closure.antichain
#print axioms Closure.everyMember
#print axioms Closure.exact
