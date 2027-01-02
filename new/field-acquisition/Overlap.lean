import Std
namespace Overlap

def passes {I J : Type} (x z : I → J → Bool) : Prop :=
  ∃ i j, (∀ h, z h j = true) ∧ (∀ t, z i t = x i t)

theorem rowBlock {I J : Type} (x z : I → J → Bool) (i : I)
    (h : ∀ j, z i j = false) : ¬ passes x z := by
  rintro ⟨_, j, col, _⟩
  have := col i
  simp [h] at this

theorem diagBlock {I J : Type} (x z : I → J → Bool) (f : I → J)
    (h : ∀ i, z i (f i) ≠ x i (f i)) : ¬ passes x z := by
  rintro ⟨i, _, _, row⟩
  exact h i (row (f i))

-- Supply the elementary kernel lemma for affine bit lists of each length.
-- The dichotomy and both equality examples below are dimension-free.
theorem obstruction {I J Q : Type} (o : Q) (x z : Q → I → J → Bool)

    (rowKernel : ∀ i, ∃ q, q ≠ o ∧ ∀ j, z q i j = z o i j)
    (diagKernel : ∀ f : I → J, ∃ q, q ≠ o ∧ ∀ i,
      (z q i (f i) ^^ x q i (f i)) = z o i (f i)) :
    ∃ q, q ≠ o ∧ ¬ passes (x q) (z q) := by
  classical
  by_cases h : ∃ i, ∀ j, z o i j = false
  · obtain ⟨i, hi⟩ := h
    obtain ⟨q, ne, eq⟩ := rowKernel i
    exact ⟨q, ne, rowBlock _ _ i (fun j => (eq j).trans (hi j))⟩
  · have good : ∀ i, ∃ j, z o i j = true := by
      intro i
      apply Classical.byContradiction
      intro bad
      exact h ⟨i, fun j => by
        cases hj : z o i j with
        | false => rfl
        | true => exact False.elim (bad ⟨j, hj⟩)⟩
    let f := fun i => Classical.choose (good i)
    obtain ⟨q, ne, eq⟩ := diagKernel f
    refine ⟨q, ne, diagBlock _ _ f ?_⟩
    intro i same
    have e := eq i
    have hz : z o i (f i) = true := Classical.choose_spec (good i)
    rw [same,hz] at e
    simp at e

theorem horizontal {I J : Type} (i : I) (v : J → Bool)
    (nz : ∃ j, v j = true) :
    passes (fun _ : I => v) (fun _ => v) := by
  obtain ⟨j,h⟩ := nz
  exact ⟨i,j,fun _ => h,fun _ => rfl⟩

theorem vertical {I J : Type} [DecidableEq J] (j : J) (v : I → Bool)
    (nz : ∃ i, v i = true) :
    passes (fun i h => v i && decide (h=j))
           (fun _ h => decide (h=j)) := by
  obtain ⟨i,h⟩ := nz
  exact ⟨i,j,fun _ => by simp,fun _ => by simp [h]⟩

theorem selected (u x beta : Bool)
    (row : u = true)
    (first : (u && (!x ^^ beta)) = false) : beta = !x := by
  cases x <;> cases beta <;> simp_all

theorem column (u g x beta : Bool)
    (sel : g = true) (hit : u = true → x = false)
    (first : (u && (!x ^^ beta)) = false)
    (second : ((u ^^ g) ^^ (u && x) ^^ ((u ^^ g) && beta)) = false) :
    beta = true := by
  cases u <;> cases beta <;> cases x <;> simp_all

theorem mixed (c w m : Nat) (enough : 2 ≤ w) :
    c+2-2 = c ∧ m+2-1 = m+1 ∧ w-2+2 = w := by omega

theorem allInner (h slack : Nat) (hbound : 2*h ≤ slack+h) :
    h ≤ slack := by omega

theorem tariff (n l k h slack late : Nat)
    (half : 2*l ≤ n) (total : k ≤ n)
    (progress : l ≤ k)
    (count : h ≤ n-2*l+slack)
    (paid : 3*(k-l)+slack ≤ late+h) :
    17*k ≤ 2*(2*n+5*k+late) := by omega

theorem supports (s j r : Nat)
    (reserve : 2*j+5*r ≤ s+2)
    (h : r ≥ 2) : r+1 < s-(j-1) := by omega

#print axioms rowBlock
#print axioms diagBlock
#print axioms obstruction
#print axioms horizontal
#print axioms vertical
#print axioms selected
#print axioms column
#print axioms mixed
#print axioms allInner
#print axioms tariff
#print axioms supports
end Overlap
