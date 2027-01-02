import Std

namespace Charge
def face (a b c d : Bool) := a ^^ b ^^ c ^^ d

-- x, y, z edges each indexed by the two remaining coordinates.
theorem sixFaces (a b c d e f g h i j k l : Bool) :
    face a f b e ^^ face c h d g ^^
    face a j c i ^^ face b l d k ^^
    face e k g i ^^ face f l h j = false := by
  unfold face
  decide +revert

theorem spread (a b c d e f g h i j k l u v : Bool)
    (xy0 : face a f b e = u) (xy1 : face c h d g = v)
    (xz0 : face a j c i = u) (xz1 : face b l d k = v)
    (yz0 : face e k g i = u) (yz1 : face f l h j = v) : u = v := by
  have t := sixFaces a b c d e f g h i j k l
  rw [xy0,xy1,xz0,xz1,yz0,yz1] at t
  cases u <;> cases v <;> simp_all

theorem allLevels (n : Nat) (f : Nat → Bool)
    (step : ∀ k, k+1 ≤ n → f k = f (k+1))
    (w : ∃ j, j ≤ n ∧ f j = true) :
    ∀ j, j ≤ n → f j = true := by
  have h : ∀ j, j ≤ n → f j = f 0 := by
    intro j
    induction j with
    | zero => intros; rfl
    | succ j ih =>
      intro hj
      exact (step j hj).symm.trans (ih (by omega))
  obtain ⟨i,hi,e⟩ := w
  intro j hj
  exact (h j hj).trans ((h i hi).symm.trans e)

def sgn (b : Bool) : Int := if b then -1 else 1

theorem cancel (a b c d : Bool) :
    face a b c d = true ↔ sgn a * sgn b + sgn c * sgn d = 0 := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem gauge (a b c d u v w x : Bool) :
    face (a ^^ u ^^ v) (b ^^ v ^^ w) (c ^^ w ^^ x) (d ^^ x ^^ u)
    = face a b c d := by
  unfold face
  decide +revert

theorem hop (a b : Bool) :
    (a ^^ (a ^^ b), b ^^ (a ^^ b)) = (b,a) := by
  cases a <;> cases b <;> decide

-- The face is the square bit of the composite minus two toggle squares.
theorem square (a b c d u v : Bool) :
    face a b c d = (face a b (c ^^ u) (d ^^ v) ^^ u ^^ v) := by
  unfold face
  decide +revert

-- Witnesses against switching a negative closed walk to all positive.
theorem frustrated (a b c d e f : Bool) :
    ¬ (a = b ∧ b = c ∧ c = d ∧ d = e ∧ e = f ∧ f = !a) := by
  decide +revert

-- For a cost in the strict interval the squared weight is strictly smaller.
theorem strictWeight (L d : Int) (p : 0 < d) (q : d < 2*L) :
    (L-d)*(L-d) < L*L := by
  have pos := Int.mul_pos p (show 0 < 2*L-d by omega)
  have eq : (L-d)*(L-d) + d*(2*L-d) = L*L := by
    simp only [Int.sub_mul, Int.mul_sub, Int.mul_assoc, Int.mul_comm d L,
      Int.mul_left_comm d 2, Int.mul_comm d 2]
    omega
  omega

#print axioms sixFaces
#print axioms spread
#print axioms allLevels
#print axioms cancel
#print axioms gauge
#print axioms hop
#print axioms square
#print axioms frustrated
#print axioms strictWeight
end Charge
