import March
open Module LinearMap Submodule Motion
open scoped InnerProductSpace
namespace ConfinementClock.Device
noncomputable section
open Duo Sharp
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} {M : Device H d} {i : V} {b : Bool} {S D : Space H}
def Link (M : Device H d) (b : Bool) (S D : Space H)
    (A : M.pitch b D →ₗ[ℂ] M.pitch b S) (p : Prop)
    (X : Space (M.pitch b D)) (Y : Space (M.pitch b S)) : Prop :=
  ∀ x ∈ X, ∀ t : Shot M b S D A, t.op x ∈ Y ∧ (p → t.mark → t.op x = 0)
namespace Pair
variable (f : M.Pair i b S D) (g : M.Pair (ConfinementClock.step i b) b D S)
lemma faithfulFeed (z : Phase) : Function.Injective (f.feed g z) := by
  intro x y e
  apply sub_eq_zero.mp
  apply (inner_self_eq_zero (𝕜 := ℂ)).mp
  rw [← f.lossless g z,map_sub,e,sub_self,inner_zero_left]
lemma links {z w : Phase} {p q : Prop} {x : M.pitch b D}
    (h : ∀ l : List (Duo M b S D (f.feed g z) (g.feed f.flip w)),
      ((p ∧ hit left l) ∨ (q ∧ hit right l)) → prod act l x = 0) :
    ∃ X Y, x ∈ X ∧ Link M b S D (f.feed g z) p X Y ∧ Link M b D S (g.feed f.flip w) q Y X := by
  let A := f.feed g z
  let B := g.feed f.flip w
  let X := ⨅ l : List (Duo M b S D A B), ⨅ (_ : (p ∧ hit left l) ∨ (q ∧ hit right l)), ker (prod act l)
  let Y := ⨅ t : Shot M b D S B, (X.comap t.op ⊓ ⨅ (_ : q ∧ t.mark), ker t.op)
  have xx (v) : v ∈ X ↔ ∀ l : List (Duo M b S D A B),
      ((p ∧ hit left l) ∨ (q ∧ hit right l)) → prod act l v = 0 := by simp [X]
  have yy (v) : v ∈ Y ↔ ∀ t : Shot M b D S B,
      t.op v ∈ X ∧ (q ∧ t.mark → t.op v = 0) := by simp [Y]
  refine ⟨X,Y,(xx x).mpr h,?_,?_⟩
  · intro v hv t
    have u := (xx _).mp hv
    constructor
    · apply (yy _).mpr
      intro s
      constructor
      · apply (xx _).mpr
        intro l e
        apply u ((t,s)::l)
        rcases e with ⟨a,j,m,r⟩|⟨a,j,m,r⟩
        · exact Or.inl ⟨a,j,List.mem_cons_of_mem _ m,r⟩
        · exact Or.inr ⟨a,j,List.mem_cons_of_mem _ m,r⟩
      · rintro ⟨a,k⟩
        exact u [(t,s)] (Or.inr ⟨a,_,List.mem_singleton_self _,k⟩)
    · intro a k
      apply g.faithfulFeed f.flip w
      rw [map_zero]
      exact u [(t,Shot.empty B)] (Or.inl ⟨a,_,List.mem_singleton_self _,k⟩)
  · intro v hv t
    obtain ⟨a,c⟩ := (yy _).mp hv t
    exact ⟨a,fun r s => c ⟨r,s⟩⟩
#print axioms links
