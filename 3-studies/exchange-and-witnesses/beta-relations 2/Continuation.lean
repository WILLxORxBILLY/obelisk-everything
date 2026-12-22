import Std
/-! General continuation equivalence for any downward family presented by
its maximal members. Functions are used to avoid any library dependence. -/
namespace Beta
set_option autoImplicit false
variable {I X : Type}
abbrev Menu (X : Type) := X → Prop
def sub (A B : Menu X) := ∀ x, A x → B x
def join (A B : Menu X) : Menu X := fun x => A x ∨ B x
def cheap (F : I → Menu X) (A : Menu X) := ∃ i, sub A (F i)
def same (F : I → Menu X) (A B : Menu X) :=
  ∀ T, cheap F (join A T) ↔ cheap F (join B T)

theorem survive (A T M : Menu X) :
    sub (join A T) M ↔ sub A M ∧ sub T M := by
  constructor
  · intro h
    exact ⟨fun x a => h x (.inl a), fun x t => h x (.inr t)⟩
  · rintro ⟨a,t⟩ x (ha|ht)
    · exact a x ha
    · exact t x ht

theorem probe (F : I → Menu X) (anti : ∀ i j, sub (F i) (F j) → i = j)
    (A : Menu X) (i : I) : cheap F (join A (F i)) ↔ sub A (F i) := by
  constructor
  · rintro ⟨j,h⟩
    obtain ⟨a,t⟩ := (survive ..).mp h
    rw [anti i j t]
    exact a
  · intro a
    exact ⟨i,(survive ..).mpr ⟨a, fun _ h => h⟩⟩

theorem continuation (F : I → Menu X) (anti : ∀ i j, sub (F i) (F j) → i = j)
    (A B : Menu X) : same F A B ↔ ∀ i, sub A (F i) ↔ sub B (F i) := by
  constructor
  · intro h i
    exact (probe F anti A i).symm.trans ((h (F i)).trans (probe F anti B i))
  · intro h T
    unfold cheap
    apply exists_congr
    intro i
    rw [survive,survive,h i]

theorem necessary (F : I → Menu X) (anti : ∀ i j, sub (F i) (F j) → i = j)
    {R : Type} (code : Menu X → R) (predict : R → Menu X → Prop)
    (correct : ∀ A T, predict (code A) T ↔ cheap F (join A T))
    (A B : Menu X) (e : code A = code B) : ∀ i, sub A (F i) ↔ sub B (F i) := by
  apply (continuation F anti A B).mp
  intro T
  rw [← correct, ← correct, e]
end Beta
#print axioms Beta.continuation
#print axioms Beta.necessary
