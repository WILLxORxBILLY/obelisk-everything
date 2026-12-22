import Router
namespace Exchange
open Act
-- The 14 readings exhibited by the native orbits.
abbrev Row := Fin 14
def inputs (j : Row) : Fin 6 → Bool :=
  let bits := [4,21,24,36,40,42,44,50,51,52,53,56,58,60][j.val]!
  fun i => bits.testBit (5-i.val)
def target (j : Row) :=
  let q := inputs j
  route (q 0) (q 1) (q 2) (q 3) (q 4) (q 5)
def left (i : Fin 6) : Row := [0,3,3,4,4,7][i.val]!
def right (i : Fin 6) : Row := [3,9,6,6,5,8][i.val]!
def erase (i : Fin 6) (j : Row) := fun k => if k = i then false else inputs j k
theorem costs (i : Fin 6) :
    ¬ Reads (erase i) target ∧ Reads (fun j => (erase i j,inputs j i)) target ∧
    ∀ (Z : Type) (tag : Row → Z), Reads (fun j => (erase i j,tag j)) target →
      tag (left i) ≠ tag (right i) := by
  have same : erase i (left i) = erase i (right i) := by
    funext k
    exact (by decide +kernel : ∀ m n, erase m (left m) n = erase m (right m) n) i k
  have diff := (by decide +kernel : ∀ m, target (left m) ≠ target (right m)) i
  refine ⟨fun h => diff ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ same),?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y h
    have eq : inputs x = inputs y := by
      funext k
      by_cases e : k = i
      · subst k;exact congrArg Prod.snd h
      · have g := congrFun (congrArg Prod.fst h) k
        simp only [erase,ite_eq_right e] at g
        exact g
    unfold target
    rw [eq]
  · intro Z tag h e
    exact diff ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ (Prod.ext same e))
