import Echo
import Relative

/-!
One full XZY record and the three positive endpoint disagreements in
cyclic order suffice. The reverse endpoint disagreements follow.
-/
set_option autoImplicit false
namespace ChangeQuestion.Cycle
open Function Relative

variable {P Q : Type} {a : Q → P → Bool} {F : Q → P → P}
variable {u v w x z y : Q}

/-- In a nonempty experiment a positive endpoint disagreement already
gives both possible answers to its endpoint question. -/
theorem varies (p : P) (test : fixed a F v w true) : Surjective (a v) := by
  intro b
  by_cases e : a v p = b
  · exact ⟨p,e⟩
  refine ⟨F w (F v p), ?_⟩
  have opposite := test p
  revert e opposite
  generalize a v p = i
  generalize a v (F w (F v p)) = j
  revert b i j
  decide +kernel

/-- If V fixes its own answer, flips U, and both V answers occur, every
static pair occurs. On at most four states the pair identifies the state,
so the second application of V returns it. -/
theorem pair_return (small : Echo.AtMostFour P) (rv : repeatable a F v)
    (both : Surjective (a v)) (toggle : ∀ p, a u (F v p) = xor (a u p) true) :
    Surjective (Echo.staticPair a u v) ∧ ∀ p, F v (F v p) = p := by
  have cover : Surjective (Echo.staticPair a u v) := by
    rintro ⟨i,j⟩
    obtain ⟨p,hp⟩ := both j
    by_cases e : a u p = i
    · exact ⟨p,Prod.ext e hp⟩
    have flip : xor (a u p) true = i := by
      revert e
      generalize a u p = k
      revert i k
      decide +kernel
    exact ⟨F v p, Prod.ext ((toggle p).trans flip) ((rv p).trans hp)⟩
  refine ⟨cover, ?_⟩
  intro p
  apply Echo.injective_of_onto small cover
  simp only [Echo.staticPair, rv p, rv (F v p), toggle, Bool.xor_true, Bool.not_not]

/-- Each cyclic edge propagates surjectivity to the next update. -/
theorem advance (small : Echo.AtMostFour P) (p : P)
    (ru : repeatable a F u) (rv : repeatable a F v) (onto : Surjective (F u))
    (uvu : fixed a F u v true) (vwv : fixed a F v w true) :
    Surjective (Echo.staticPair a u v) ∧
    (∀ t, a u (F v t) = xor (a u t) true) ∧ Surjective (F v) := by
  have toggle := effect ru onto uvu
  obtain ⟨cover,back⟩ := pair_return small rv (varies p vwv) toggle
  exact ⟨cover,toggle,fun t => ⟨F v t,back t⟩⟩

private theorem swap_pair (full : Surjective (Echo.staticPair a w u)) :
    Surjective (Echo.staticPair a u w) := by
  rintro ⟨i,j⟩
  obtain ⟨p,hp⟩ := full (j,i)
  exact ⟨p,Prod.ext (congrArg Prod.snd hp) (congrArg Prod.fst hp)⟩

/-- V fixes V and flips U. Pairwise coverage makes W the parity of
U and V up to one constant, so V must flip W as well. -/
theorem reverse_edge (small : Echo.AtMostFour P)
    (uv : Surjective (Echo.staticPair a u v)) (vw : Surjective (Echo.staticPair a v w))
    (wu : Surjective (Echo.staticPair a w u)) (rv : repeatable a F v)
    (rw' : repeatable a F w) (toggle : ∀ p, a u (F v p) = xor (a u p) true) :
    fixed a F w v true := by
  obtain ⟨b,parity⟩ := Echo.third a u v w small uv (swap_pair wu) vw
  have flips (i j k : Bool) : xor (xor (xor i true) j) k = xor (xor (xor i j) k) true := by
    revert i j k
    decide +kernel
  have change (p : P) : a w (F v p) = xor (a w p) true := by
    rw [parity, toggle, rv p, parity, flips]
  intro p
  rw [change, rw' p]
  cases a w p <;> rfl

theorem reverse_fixed (small : Echo.AtMostFour P)
    (rx : repeatable a F x) (rz : repeatable a F z) (ry : repeatable a F y)
    (full : Surjective (record a F x z y))
    (xzx : fixed a F x z true) (zyz : fixed a F z y true) (yxy : fixed a F y x true) :
    fixed a F z x true ∧ fixed a F y z true ∧ fixed a F x y true := by
  obtain ⟨p,_⟩ := full (false,false)
  have ontoX := first_onto small rx full
  obtain ⟨xz,fxz,ontoZ⟩ := advance small p rx rz ontoX xzx zyz
  obtain ⟨zy,fzy,ontoY⟩ := advance small p rz ry ontoZ zyz yxy
  obtain ⟨yx,fyx,_⟩ := advance small p ry rx ontoY yxy xzx
  exact ⟨reverse_edge small yx xz zy rx rz fyx,
         reverse_edge small xz zy yx rz ry fxz,
         reverse_edge small zy yx xz ry rx fzy⟩

end ChangeQuestion.Cycle

#print axioms ChangeQuestion.Cycle.varies
#print axioms ChangeQuestion.Cycle.pair_return
#print axioms ChangeQuestion.Cycle.advance
#print axioms ChangeQuestion.Cycle.reverse_edge
#print axioms ChangeQuestion.Cycle.reverse_fixed
