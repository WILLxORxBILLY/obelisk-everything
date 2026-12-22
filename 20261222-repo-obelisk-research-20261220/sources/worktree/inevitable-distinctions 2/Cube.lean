import Profile
import Invariant

/-! The Boolean Cube Theorem. Classify histories by their obligatory
distinctions. Order the classes by reachability under further questions.
This order is the eight-element Boolean lattice. -/
namespace ChangeQuestion.Cube
open Return Record Conflict Boundary Graph Profile
set_option autoImplicit false

def walk (p : State) : Word → State
  | [] => p
  | i :: w => walk (Profile.next p i) w

def Reach (p q : State) := ∃ w, walk p w = q

theorem run (u w : Word) : walk (code u) w = code (u ++ w) := by
  induction w generalizing u with
  | nil => simp [walk]
  | cons i w ih =>
    rw [walk,← advance,ih]
    simp

theorem meaning (u v : Word) :
    Reach (code u) (code v) ↔
      ∃ w, ∀ z, Apart Nine (u ++ w) z ↔ Apart Nine v z := by
  simp only [Reach,run,← equal_iff]

theorem contextual (u v : Word) :
    Invariant.profile Nine u = Invariant.profile Nine v ↔ code u = code v := by
  constructor
  · intro h
    apply (equal_iff _ _).mpr
    intro w
    rw [← Invariant.read,← Invariant.read,h]
  · intro h
    funext w t
    apply propext
    change Apart Nine (u ++ w) t ↔ Apart Nine (v ++ w) t
    rw [lookup,lookup,← run,← run,h]

/-- A coordinate says whether that named atom is still reachable. -/
def bit : State → I → Bool
  | .root, _ => true
  | .first i, j => decide (i ≠ j)
  | .last i, j => decide (i = j)
  | .empty, _ => false

def Below (q p : State) := ∀ i, bit q i = true → bit p i = true

theorem down (p : State) (i : I) : Below (Profile.next p i) p := by
  cases p with
  | root => exact fun _ _ => rfl
  | first j =>
    by_cases h : j=i
    · simp [Profile.next,h,Below,bit]
    · simp [Profile.next,h,Below,bit]
  | last => simp [Profile.next,Below,bit]
  | empty => exact fun _ a => a

theorem descent (p : State) (w : Word) : Below (walk p w) p := by
  induction w generalizing p with
  | nil => exact fun _ h => h
  | cons i w ih =>
    exact fun j h => down p i j (ih _ j h)

theorem subset (p q : State) : Reach p q ↔ Below q p := by
  constructor
  · rintro ⟨w,rfl⟩
    exact descent _ _
  intro h
  cases p with
  | root =>
    exact ⟨rep q,(run [] (rep q)).trans (section_code q)⟩
  | first i =>
    cases q with
    | root => simpa [bit] using h i rfl
    | first j =>
      by_cases e : i=j
      · subst j; exact ⟨[],rfl⟩
      have := h i (by simp [bit,Ne.symm e])
      simp [bit] at this
    | last j =>
      have d : i ≠ j := by simpa [bit] using h j (by simp [bit])
      exact ⟨[j],by simp [walk,Profile.next,d]⟩
    | empty => exact ⟨[i],by simp [walk,Profile.next]⟩
  | last i =>
    cases q with
    | root =>
      have := h (other i) rfl
      simp [bit,Ne.symm (different i)] at this
    | first j =>
      obtain ⟨k,a,b⟩ := Three.spare i j
      have := h k (by simp [bit,b])
      simp [bit,a] at this
    | last j =>
      have e : i=j := by simpa [bit] using h j (by simp [bit])
      subst j; exact ⟨[],rfl⟩
    | empty => exact ⟨[i],rfl⟩
  | empty =>
    cases q with
    | root => simpa [bit] using h 0 rfl
    | first i =>
      have := h (other i) (by simp [bit,Ne.symm (different i)])
      contradiction
    | last i =>
      have := h i (by simp [bit])
      contradiction
    | empty => exact ⟨[],rfl⟩

theorem intrinsic (p : State) (i : I) : Reach p (.last i) ↔ bit p i = true := by
  rw [subset]
  simp [Below,bit]

def unpack : Bool → Bool → Bool → State
  | false,false,false => .empty
  | true,false,false => .last 0
  | false,true,false => .last 1
  | false,false,true => .last 2
  | true,true,false => .first 2
  | true,false,true => .first 1
  | false,true,true => .first 0
  | true,true,true => .root

theorem decode (p : State) : unpack (bit p 0) (bit p 1) (bit p 2) = p := by
  cases p <;> decide +revert +kernel

theorem encode (x z y : Bool) :
    let p := unpack x z y
    bit p 0 = x ∧ bit p 1 = z ∧ bit p 2 = y := by decide +revert +kernel

theorem bijective : Function.Injective bit ∧ Function.Surjective bit := by
  constructor
  · intro p q h
    have d := decode p
    rw [h,decode] at d
    exact d.symm
  · intro f
    refine ⟨unpack (f 0) (f 1) (f 2),?_⟩
    funext i
    have a : ∀ i : I, i=0 ∨ i=1 ∨ i=2 := by decide +kernel
    have e := encode (f 0) (f 1) (f 2)
    rcases a i with rfl|rfl|rfl
    · exact e.1
    · exact e.2.1
    · exact e.2.2

theorem order (p q : State) :
    Reach p q ↔ ∀ i, bit q i = true → bit p i = true := subset p q

end ChangeQuestion.Cube
#print axioms ChangeQuestion.Cube.run
#print axioms ChangeQuestion.Cube.meaning
#print axioms ChangeQuestion.Cube.contextual
#print axioms ChangeQuestion.Cube.down
#print axioms ChangeQuestion.Cube.descent
#print axioms ChangeQuestion.Cube.subset
#print axioms ChangeQuestion.Cube.intrinsic
#print axioms ChangeQuestion.Cube.decode
#print axioms ChangeQuestion.Cube.encode
#print axioms ChangeQuestion.Cube.bijective
#print axioms ChangeQuestion.Cube.order
