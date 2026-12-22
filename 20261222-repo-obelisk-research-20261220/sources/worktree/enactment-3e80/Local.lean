import Std
import Obelisk.Recovery
namespace Enact
-- In the ordered support of x, replacing i by a must leave every j silent
-- if no reducing pair move exists. Symmetry then forces all incidences equal.
theorem clique {I : Type} (b : I → I → Bool) (a : I → Bool)
    (sym : ∀ i j, b i j = b j i) (seed : ∃ j, a j = true)
    (stuck : ∀ i j, i ≠ j → xor (b i j) (a j) = false) :
    (∀ i, a i = true) ∧ (∀ i j, i ≠ j → b i j = true) := by
  have h (i j : I) (e : i ≠ j) : b i j = a j := by
    have z := stuck i j e
    cases u : b i j <;> cases v : a j <;> simp_all
  obtain ⟨j,hj⟩ := seed
  have all (i : I) : a i = true := by
    by_cases e : i = j
    · exact e ▸ hj
    · exact (h j i (Ne.symm e)).symm.trans ((sym j i).trans ((h i j e).trans hj))
  exact ⟨all, fun i k e => (h i k e).trans (all k)⟩
-- On a complete graph, an axis of size 1 or 2 never leaves sizes 1,2.
-- m = current size, n = axis size, j = intersection size.
theorem trapped (m n j : Nat) (hm : 1 ≤ m ∧ m ≤ 2)
    (hn : 1 ≤ n ∧ n ≤ 2) (h : j ≤ m ∧ j ≤ n)
    (active : (m*n+j)%2=1) :
    1 ≤ m+n-2*j ∧ m+n-2*j ≤ 2 := by
  have p : n=1 ∨ n=2 := by omega
  rcases p with rfl|rfl <;> simp [Nat.mul_two] at active <;> omega
-- K4 with disjoint edge. Coordinates a,b,c,d,e,f are bits 0..5.
def parity (x : Nat) := (x%2 + x/2%2 + x/4%2 + x/8%2)%2
def step (x a : Nat) :=
  let bit := (parity x * parity a + parity (x &&& a) +
      (x/16%2)*(a/32%2) + (x/32%2)*(a/16%2))%2
  if bit=1 then x ^^^ a else x
theorem disjoint : [18,32,20,8,40].foldl step 1 = 7 := by decide
def recovers {X Y Z : Type} (f : X → Y) (g : X → Z) :=
  ∃ d : {y // ∃ x, f x = y} → Z, ∀ x, d ⟨f x, x, rfl⟩ = g x
theorem permission {X : Type} (q : X → Bool) (x y : X) (e : q x ≠ q y) :
    ¬ recovers (fun _ : X => ()) q ∧ recovers (fun z => ((), q z)) q := by
  unfold recovers
  simp only [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h => e (h x y trivial),fun _ _ h => congrArg Prod.snd h⟩
#print axioms clique
#print axioms trapped
#print axioms disjoint
#print axioms permission
end Enact
