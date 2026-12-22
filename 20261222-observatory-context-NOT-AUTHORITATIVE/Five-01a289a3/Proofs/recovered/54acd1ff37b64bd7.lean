import Examples0
import Examples5
import Examples10
import Examples15
import Examples20
import Examples25
import Examples30
import Examples35
import Examples40
namespace Cover
set_option maxHeartbeats 3000000
theorem spectrum (k : Nat) : Attain k ↔ k ≤ 84 ∧ k % 2 = 0 := by
  refine ⟨necessary, ?_⟩
  intro h
  by_cases c : k = 0
  · rw [c]; exact at0
  by_cases c : k = 2
  · rw [c]; exact at2
  by_cases c : k = 4
  · rw [c]; exact at4
  by_cases c : k = 6
  · rw [c]; exact at6
  by_cases c : k = 8
  · rw [c]; exact at8
  by_cases c : k = 10
  · rw [c]; exact at10
  by_cases c : k = 12
  · rw [c]; exact at12
  by_cases c : k = 14
  · rw [c]; exact at14
  by_cases c : k = 16
  · rw [c]; exact at16
  by_cases c : k = 18
  · rw [c]; exact at18
  by_cases c : k = 20
  · rw [c]; exact at20
  by_cases c : k = 22
  · rw [c]; exact at22
  by_cases c : k = 24
  · rw [c]; exact at24
  by_cases c : k = 26
  · rw [c]; exact at26
  by_cases c : k = 28
  · rw [c]; exact at28
  by_cases c : k = 30
  · rw [c]; exact at30
  by_cases c : k = 32
  · rw [c]; exact at32
  by_cases c : k = 34
  · rw [c]; exact at34
  by_cases c : k = 36
  · rw [c]; exact at36
  by_cases c : k = 38
  · rw [c]; exact at38
  by_cases c : k = 40
  · rw [c]; exact at40
  by_cases c : k = 42
  · rw [c]; exact at42
  by_cases c : k = 44
  · rw [c]; exact at44
  by_cases c : k = 46
  · rw [c]; exact at46
  by_cases c : k = 48
  · rw [c]; exact at48
  by_cases c : k = 50
  · rw [c]; exact at50
  by_cases c : k = 52
  · rw [c]; exact at52
  by_cases c : k = 54
  · rw [c]; exact at54
  by_cases c : k = 56
  · rw [c]; exact at56
  by_cases c : k = 58
  · rw [c]; exact at58
  by_cases c : k = 60
  · rw [c]; exact at60
  by_cases c : k = 62
  · rw [c]; exact at62
  by_cases c : k = 64
  · rw [c]; exact at64
  by_cases c : k = 66
  · rw [c]; exact at66
  by_cases c : k = 68
  · rw [c]; exact at68
  by_cases c : k = 70
  · rw [c]; exact at70
  by_cases c : k = 72
  · rw [c]; exact at72
  by_cases c : k = 74
  · rw [c]; exact at74
  by_cases c : k = 76
  · rw [c]; exact at76
  by_cases c : k = 78
  · rw [c]; exact at78
  by_cases c : k = 80
  · rw [c]; exact at80
  by_cases c : k = 82
  · rw [c]; exact at82
  by_cases c : k = 84
  · rw [c]; exact at84
  omega
#print axioms spectrum
end Cover
