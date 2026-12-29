import Kept
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Visibility
namespace OwnState
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {A G H S : P n → Prop} {x y a z : P n}
local notation "B" => pairD D
local infixl:65 " +ₒ " => otherProfile
local notation "Z" => (fun _ : Fin n => false)
variable {u v w : List (Label A G)}

-- A conditional test of a proposed strategy. We give it the whole word
-- plus all internal comparisons of the origin with the labels met so far.
-- No obligation to supply or follow such a function is inferred.
abbrev Choice (A G : P n → Prop) :=
  List (Label A G) → P n → Option (Label A G)

def BasedOn (S : P n → Prop) (f : Choice A G) :=
  ∀ pre x y, Internal D (Acquired S pre) x y → f pre x = f pre y

def Follows (f : Choice A G) (x : P n) (pre : List (Label A G)) :
    List (Label A G) → Prop
  | [] => f pre x = none
  | i::w => f pre x = some i ∧ Follows f x (pre ++ [i]) w

theorem positive_prefix (h : Hits D x (u ++ v)) : Hits D x u := by
  induction u generalizing x with
  | nil => trivial
  | cons i u ih => exact ⟨h.1,ih h.2⟩

include sym diag
-- Any two terminating runs that both stay positive and start with
-- matching evidence make identical choices, including when to stop.
theorem same {f : Choice A G} (p : BasedOn D S f) (e : Agree D S x y)
    (a : Follows f x u v) (b : Follows f y u w)
    (h : Hits D x (u ++ v)) (k : Hits D y (u ++ w)) : v = w := by
  induction v generalizing u w with
  | nil =>
    have eq := p u x y ((history D sym diag (positive_prefix D h)).mpr ⟨e,positive_prefix D k⟩)
    cases w with
    | nil => rfl
    | cons j w =>
      simp only [Follows] at a b
      rw [a,b.1] at eq
      contradiction
  | cons i v ih =>
    have eq := p u x y ((history D sym diag (positive_prefix D h)).mpr ⟨e,positive_prefix D k⟩)
    cases w with
    | nil =>
      simp only [Follows] at a b
      rw [a.1,b] at eq
      contradiction
    | cons j w =>
      simp only [Follows] at a b
      rw [a.1,b.1] at eq
      have ij := Option.some.inj eq
      subst j
      have z := ih a.2 b.2 (by simpa using h) (by simpa using k)
      exact congrArg (List.cons i) z

-- A promised successful positive experiment on X. Its full record
-- consists of the word and all allowed comparisons, including the past.
def CanRecover (A G H S X : P n → Prop) :=
  ∃ f : Choice A G, BasedOn D S f ∧
    (∀ x, X x → ∃ w, Follows f x [] w ∧ Hits D x w) ∧
    (∀ x y, X x → X y → ∀ w, Follows f x [] w → Follows f y [] w →
      Hits D x w → Hits D y w → Internal D (Acquired S w) x y → EqFuture D A G H x y)

theorem no_gain {X : P n → Prop} :
    CanRecover D A G H S X ↔
      ∀ x y, X x → X y → Agree D S x y → EqFuture D A G H x y := by
  constructor
  · rintro ⟨f,p,complete,solve⟩ x y m l e
    obtain ⟨v,a,h⟩ := complete x m
    obtain ⟨w,b,k⟩ := complete y l
    have words := same D sym diag p e a b h k
    subst w
    exact solve x y m l v a b h k ((history D sym diag h).mpr ⟨e,k⟩)
  · intro q
    refine ⟨fun _ _ => none, fun _ _ _ _ => rfl,fun _ _ => ⟨[],rfl,True.intro⟩,?_⟩
    intro x y m l w _ _ h _ j
    exact q x y m l (((history D sym diag h).mp j).1)

end OwnState
#print axioms OwnState.positive_prefix
#print axioms OwnState.same
#print axioms OwnState.no_gain
