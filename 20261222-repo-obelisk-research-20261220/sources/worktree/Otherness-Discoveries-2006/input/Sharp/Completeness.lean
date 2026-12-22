import Threshold
namespace Otherness.Sharp
set_option maxHeartbeats 0
set_option maxRecDepth 20000

def examples : List Test :=
  [⟨0,0,0,0⟩,⟨0,1,0,1⟩,⟨0,2,0,2⟩,⟨0,2,1,3⟩,⟨0,2,1,7⟩,⟨0,3,1,2⟩,
   ⟨0,3,1,6⟩,⟨1,2,0,3⟩,⟨1,2,0,7⟩,⟨1,3,0,2⟩,⟨1,3,0,6⟩,⟨2,3,2,3⟩]

theorem twelve : patterns.Nodup ∧ patterns.length = 12 ∧
    (patterns.all fun p => (examples.map survivors).contains p) = true := by decide +kernel

theorem eligible (c : Choice) : Normal (entry c) where
  range := (by decide +kernel : ∀ c : Choice, ∀ i j : Letter,
    entry c i j = 0 ∨ entry c i j = 1 ∨ entry c i j = -1 ∨
    entry c i j = 5 ∨ entry c i j = -5) c
  first := anchored c
  row := (by decide +kernel : ∀ c : Choice, ∀ i j k : Letter,
    entry c i j = -entry c i k ↔ model i j = -model i k) c
  col := (by decide +kernel : ∀ c : Choice, ∀ j i k : Letter,
    entry c i j = -entry c k j ↔ model i j = -model k j) c

theorem exact_family (f : Table) : Normal f ↔ ∃ c : Choice, f = entry c := by
  constructor
  · exact exhaust
  · rintro ⟨c,rfl⟩
    exact eligible c

end Otherness.Sharp
#print axioms Otherness.Sharp.twelve
#print axioms Otherness.Sharp.exact_family
