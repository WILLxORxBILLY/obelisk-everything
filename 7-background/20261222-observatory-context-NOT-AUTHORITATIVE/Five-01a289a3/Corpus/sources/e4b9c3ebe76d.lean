import Grid
namespace Directions
namespace Positive
set_option maxHeartbeats 12000000
set_option maxRecDepth 8192
def shade (w : Fin 6) (i : Fin 32) : Fin 7 :=
  (([[0, 1, 2, 3, 4, 5, 6, 4, 6, 2, 3, 1, 5, 3, 0, 5, 6, 2, 5, 1, 0, 4, 6, 4, 1, 2, 0, 3, 3, 0, 4, 1], [0, 1, 2, 3, 4, 5, 6, 3, 4, 2, 6, 1, 5, 5, 6, 0, 2, 4, 0, 1, 6, 3, 5, 4, 1, 3, 2, 0, 3, 3, 0, 1], [0, 1, 2, 3, 4, 5, 6, 5, 4, 2, 1, 6, 3, 3, 0, 6, 2, 4, 6, 0, 1, 5, 5, 4, 1, 3, 2, 0, 3, 0, 1, 5], [0, 1, 2, 3, 4, 5, 6, 3, 6, 2, 5, 1, 4, 4, 5, 0, 6, 2, 1, 3, 0, 5, 6, 4, 0, 2, 1, 3, 3, 3, 0, 1], [0, 1, 2, 3, 4, 5, 6, 6, 4, 2, 3, 1, 5, 3, 5, 0, 2, 4, 6, 5, 0, 1, 1, 4, 0, 6, 2, 3, 6, 6, 0, 1], [0, 1, 2, 3, 4, 5, 6, 6, 3, 2, 5, 1, 4, 5, 4, 0, 2, 3, 0, 6, 4, 1, 1, 6, 5, 3, 2, 0, 6, 6, 0, 1]] : List (List (Fin 7)))[w.val]!)[i.val]!
def omitted (w : Fin 6) (a : Fin 4) (i : Fin 28) :=
  (([[[3, 10], [], [], []], [[3, 21], [], [], []], [[3, 12], [], [], []], [[3, 19], [], [], []], [[6, 18], [6, 18], [], []], [[6, 19], [6, 23], [], []]] : List (List (List Nat)))[w.val]!)[a.val]!.contains i.val
def across (a : Fin 4) (i : Fin 28) :=
  let d := bits i &&& (7 + 2^(3+a.val))
  d != 0 && d != bits i

theorem six_colourings :
    ∀ w, (∀ i j, meets i j = true → shade w ⟨i.val,by omega⟩ ≠ shade w ⟨j.val,by omega⟩) ∧
    (∀ a i, across a i = true → omitted w a i = false →
      shade w ⟨28+a.val,by omega⟩ ≠ shade w ⟨i.val,by omega⟩) := by
  decide +kernel

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms six_colourings
end Positive
end Directions
