import Large0
namespace CarbonHelixStudy
open Obelisk Obelisk.BinarySign
theorem refute_old_z3 :
    ∃ m : Mask 10, dot (maskOfBits 10 368) m = false ∧
      m 8 = (m 1 ^^ m 2 ^^ m 5) ∧ m 6 ≠ (m 1 ^^ m 2 ^^ m 4 ^^ m 5) := by
  exact ⟨maskOfBits 10 288, by decide⟩
theorem refute_old_x2 :
    ∃ m : Mask 10, dot (maskOfBits 10 804) m = false ∧
      m 8 = (m 1 ^^ m 4 ^^ m 7) ∧ m 9 ≠ (m 1 ^^ m 2 ^^ m 4 ^^ m 7) := by
  exact ⟨maskOfBits 10 544, by decide⟩
end CarbonHelixStudy
