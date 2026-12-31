import Even
set_option autoImplicit false
namespace EvenTransport
variable {V : Type} [AddCommMonoid V] (S : Space V)

def effective : List V → V → List V
| [], _ => []
| a :: w, x =>
    if S.B x a then a :: effective w (turn S a x) else effective w x

theorem erase_returns (w : List V) (x : V) :
    endAt S (effective S w x).reverse (endAt S w x) = x := by
  induction w generalizing x with
  | nil => rfl
  | cons a w ih =>
    change endAt S _ (endAt S w (turn S a x)) = x
    cases h : S.B x a
    · simpa [effective, turn, h] using ih x
    · simp only [effective,h,↓reduceIte,List.reverse_cons,end_snoc,ih,involution]

theorem hit_iff (x y : V) (d : y ≠ x) :
    (∃ a, turn S a y = x) ↔ S.B y (y + x) = true := by
  constructor
  · rintro ⟨a,e⟩
    cases h : S.B y a
    · simp [turn,h] at e
      exact (d e).elim
    · simp [turn,h] at e
      rw [← e,← add_assoc,S.two,zero_add,h]
  · intro h
    exact ⟨y + x, by simp [turn,h,← add_assoc,S.two]⟩

theorem two_return (y a b : V) (ha : S.B y a = true) (hb : S.B y b = true)
    (hab : S.B a b = false) :
    turn S b (turn S a y) = y + (a + b) ∧
    (∀ c, turn S c y = y + (a + b) → y = y + (a + b)) := by
  constructor
  · simp [turn,ha,S.add,hb,hab,add_assoc]
  · intro c e
    by_contra h
    have s := (hit_iff S (y + (a+b)) y h).mp ⟨c,e⟩
    simp [Badd,S.alt,ha,hb] at s

#print axioms erase_returns
#print axioms hit_iff
#print axioms two_return
end EvenTransport
