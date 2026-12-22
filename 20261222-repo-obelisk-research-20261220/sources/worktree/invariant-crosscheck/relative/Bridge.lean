import Relative
import Orientation
namespace Relative
variable {I : Type} {D : I → I → Prop}

theorem rename {J : Type} {E : J → J → Prop} (f : I → J)
    (h : ∀ a b, D a b → E (f a) (f b)) {x y : I}
    (k : Together D x y) : Together E (f x) (f y) := by
  induction k with
  | refl => exact .refl _
  | step _ p q ih => exact .step ih (h _ _ p) (h _ _ q)

theorem dichotomy (s : ∀ a b, D a b → D b a) (c : Connected D)
    {x y : I} (p : D x y) :
    (∀ a b, Together D a b) ∨
    ((∀ a b, D a b → ¬ Together D a b) ∧
    ∀ z, Together D x z ↔ ¬ Together D y z) := by
  by_cases h : Together D x y
  · exact .inl (collapse s c p h)
  · refine .inr ⟨fun _ _ e k => h (collapse s c e k _ _),?_⟩
    intro z
    exact ⟨fun a b => h (trans a (back b)),fun n => (cover s c p z).resolve_right n⟩

-- Every permutation preserves the three-way inequality relation.
-- Any invariant equivalence with a distinct related pair is universal.
def shift (a b i : Fin 3) := if i = a then b else if i = b then a else i
theorem swaps : ∀ a b i j : Fin 3,
    shift a b (shift a b i) = i ∧ (shift a b i ≠ shift a b j ↔ i ≠ j) := by decide

theorem noSplit (E : Fin 3 → Fin 3 → Prop)
    (r : ∀ i, E i i) (sym : ∀ i j, E i j → E j i)
    (t : ∀ i j k, E i j → E j k → E i k)
    (inv : ∀ a b i j, E i j → E (shift a b i) (shift a b j)) :
    (∀ i j, E i j ↔ i = j) ∨ (∀ i j, E i j) := by
  by_cases h : ∃ i j, E i j ∧ i ≠ j
  · obtain ⟨i,j,p,q⟩ := h
    have all (k : Fin 3) : E i k := by
      by_cases e : i = k
      · rw [e]; exact r k
      · simpa [shift,q,e] using inv j k i j p
    exact .inr (fun a b => t a i b (sym i a (all a)) (all b))
  · left
    intro i j
    exact ⟨fun p => Classical.byContradiction fun q => h ⟨i,j,p,q⟩,fun e => e ▸ r i⟩

-- The same triangle erases shared endpoint information and orients cuts.
theorem bridge (B : I → I → Bool) (s : ∀ a b, B a b = B b a)
    (d : ∀ a, B a a = false) (c : Connected (fun a b => B a b = true))
    {x y z : I} (p : B x y = true) (h : Bearer.Bears B x y z) :
    (∀ a b, Together (fun i j => B i j = true) a b) ∧
      SelfBearing.Rec (SelfBearing.dataOf B) (SelfBearing.goalOf B) := by
  have sym : ∀ a b, B a b = true → B b a = true := fun a b e => (s b a).trans e
  obtain ⟨u,v⟩ := Bearer.triangle B s d p h
  refine ⟨triangle sym c p u v, Orientation.single B ?_ s h⟩
  intro f k a b
  exact c (fun j => f a = f j) (fun i j e eq => eq.trans (k i j e)) a b rfl
end Relative
#print axioms Relative.dichotomy
#print axioms Relative.noSplit
#print axioms Relative.bridge
