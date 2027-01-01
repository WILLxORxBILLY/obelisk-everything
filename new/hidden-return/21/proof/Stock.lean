import Std
set_option autoImplicit false
namespace Return
variable {G : Type} [Mul G]

-- H commutes with the shift words and squares to 1.
-- The direct hit is z H, the translated hit is z.
def enc (base h v : G) (odd : Bool) := if odd then base * v * h else base * v
def update (y z h : G) (pairing : Bool) := if pairing then y*z else y*(z*h)
theorem transfer (assoc : ∀ a b c : G, a*b*c = a*(b*c))
    (base h v z : G) (central : h*z=z*h) (square : ∀ x : G, x*h*h=x)
    (odd pairing : Bool) :
    update (enc base h v odd) z h pairing = enc base h (v*z) (xor odd (!pairing)) := by
  have commute (x : G) : x*h*z=x*z*h := by rw [assoc,central,← assoc]
  cases odd <;> cases pairing <;> simp only [update,enc,Bool.not_false,Bool.not_true,
    Bool.false_xor,Bool.true_xor,ite_true, Bool.false_eq_true,ite_false]
  · rw [← assoc,assoc base]
  · rw [assoc]
  · rw [← assoc,commute,square,assoc]
  · rw [commute,assoc base v]
-- Two calls from a blank. Signs of the initial operands are arbitrary.
theorem swap (assoc : ∀ a b c : G, a*b*c = a*(b*c))
    (base a b h : G) (neg : G → G) (cross : b*a=neg (a*b))
    (left : ∀ u v, u * neg v = neg (u*v)) (right : ∀ u v, neg u * v = neg (u*v)) :
    base*b*(a*h) = neg (base*a*(b*h)) := by
  rw [← assoc,← assoc (base*a),assoc base b,cross,left,right,← assoc base a]

-- An actual ordered birth and a child made with the opposite parent.
theorem bind_child (assoc : ∀ a b c : G, a*b*c = a*(b*c))
    (p u v w : G) (neg : G → G) (sq : ∀ a : G, a*u*u=neg a)
    (right : ∀ a b, neg a*b=neg (a*b)) : p*u*u*(v*w) = neg (p*v*w) := by
  rw [sq,right,assoc]

-- A closed terminal test sees parities on its grade relations only.
omit [Mul G] in
theorem invisible (X : Type) (view : X → G) (wanted : X → Bool)
    (x y : X) (h : view x = view y) (d : wanted x ≠ wanted y) :
    ¬ ∃ f : G → Bool, ∀ a, f (view a) = wanted a := by
  rintro ⟨f,hf⟩
  apply d
  rw [← hf x,h,hf]
omit [Mul G] in
theorem transcript {X A : Type} (f : X → A → X) (obs : X → G)
    (step : ∀ x y a, obs x = obs y → obs (f x a) = obs (f y a))
    (w : List A) (x y : X) (h : obs x = obs y) :
    obs (w.foldl f x) = obs (w.foldl f y) := by
  induction w generalizing x y with
  | nil => exact h
  | cons a l ih => exact ih _ _ (step _ _ a h)

-- Right products in the two-generator local group, ordered by the first bit.
abbrev State := Bool × Bool × Bool
def letter (x : State) (second : Bool) : State :=
  if second then (x.1,!x.2.1,xor x.2.2 x.2.1)
  else (!x.1,x.2.1,xor x.2.2 (xor x.1 x.2.1))
def minus (x : State) : State := (x.1,x.2.1,!x.2.2)
theorem square (x : State) (b : Bool) : letter (letter x b) b = minus x := by
  obtain ⟨i,j,k⟩ := x
  cases i <;> cases j <;> cases k <;> cases b <;> decide
theorem contrast (x : State) :
    letter (letter x false) true = minus (letter (letter x true) false) := by
  obtain ⟨i,j,k⟩ := x
  cases i <;> cases j <;> cases k <;> decide
theorem noFixed (x : State) : minus x ≠ x := by
  obtain ⟨i,j,k⟩ := x
  cases k <;> simp [minus]
-- The first two acted-on slots share the same intermediate operand v*u.
theorem selector (assoc : ∀ a b c : G, a*b*c = a*(b*c))
    (p u v : G) (neg : G → G) (cross : v*u=neg (u*v))
    (right : ∀ a b : G, a*neg b=neg (a*b))
    (restore : ∀ w : G, neg (u*u*w)=w) :
    p*(v*u)=p*u*neg v ∧ u*(v*u)=v := by
  constructor
  · rw [cross,right,← assoc,right]
  · rw [cross,right,← assoc,restore]
#print axioms selector
#print axioms transfer
#print axioms swap
#print axioms bind_child
#print axioms invisible
#print axioms transcript
#print axioms square
#print axioms contrast
#print axioms noFixed
end Return
namespace Recovery
def cols (xs : List Nat) (t : Nat) := xs ++ xs.map (fun i => i ^^^ t)
theorem distinctE : (cols [0, 31, 21, 20, 18, 19, 5, 26, 30, 1, 2, 4, 8, 16] 25).Nodup := by decide
#print axioms distinctE
theorem distinctU : (cols [0, 15, 9, 29, 24, 5, 10, 20, 12, 1, 2, 4, 8, 16] 19).Nodup := by decide
#print axioms distinctU
theorem shortage (m : Nat) (h : m ≤ 4) : 2^m < 2*(9+m) := by
  have : m = 0 ∨ m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 4 := by omega
  rcases this with rfl|rfl|rfl|rfl|rfl <;> decide
#print axioms shortage
end Recovery
