import Gate
namespace Gate
set_option maxHeartbeats 3500000
set_option maxRecDepth 5000

def roots (u : Bool) (s : G) : List G :=
  if u then [14,13,11,7,16,32,64,128,s] else [1,2,4,8,16,32,64,128,s]

def readAt (v : List G) (j : Nat) := v[j]?.getD 0
def blind (v : List G) (z : G) := ∀ i : Nat, B (readAt v i) z = false
def full (v : List G) := ∀ z, blind v z → z = 0
def addAt (v : List G) (i j : Nat) := v.set j (readAt v j ^^^ readAt v i)

theorem readHere {v : List G} {i j : Nat} (hj : j < v.length) :
    readAt (addAt v i j) j = (readAt v j ^^^ readAt v i) := by
  unfold readAt addAt
  rw [List.getElem?_set_self hj]
  rfl

theorem readThere {v : List G} {i j k : Nat} (ne : j ≠ k) :
    readAt (addAt v i j) k = readAt v k := by
  unfold readAt addAt
  rw [List.getElem?_set_ne ne]

theorem preserves {v : List G} {i j : Nat} (hj : j < v.length) (ne : i ≠ j) (z : G) :
    blind (addAt v i j) z ↔ blind v z := by
  constructor
  · intro h k
    by_cases b : j = k
    · have ha := h i
      have ht := h j
      rw [readThere ne.symm] at ha
      rw [readHere hj, linear, ha, Bool.xor_false] at ht
      exact b ▸ ht
    · have hk := h k
      rw [readThere b] at hk
      exact hk
  · intro h k
    by_cases b : j = k
    · rw [← b, readHere hj, linear, h, h]
      rfl
    · rw [readThere b, h]

theorem rankStep {v : List G} {i j : Nat} (hj : j < v.length) (ne : i ≠ j) :
    full (addAt v i j) ↔ full v := by
  unfold full
  simp only [preserves hj ne]

def anyRead (u : Bool) (z : G) (s : G) :=
  B (readAt (roots u s) 0) z || B (readAt (roots u s) 1) z ||
  B (readAt (roots u s) 2) z || B (readAt (roots u s) 3) z ||
  B (readAt (roots u s) 4) z || B (readAt (roots u s) 5) z ||
  B (readAt (roots u s) 6) z || B (readAt (roots u s) 7) z

theorem detects (u : Bool) : ∀ z, anyRead u z 0 = false → z = 0 := by
  cases u <;> decide +kernel

theorem rankStart (u : Bool) (s : G) : full (roots u s) := by
  intro z silent
  apply detects u z
  have h : anyRead u z 0 = anyRead u z s := by cases u <;> rfl
  rw [h]
  unfold anyRead
  unfold blind at silent
  simp [silent]

end Gate
#print axioms Gate.rankStep
#print axioms Gate.rankStart
