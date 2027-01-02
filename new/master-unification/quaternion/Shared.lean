import Std
set_option autoImplicit false
set_option maxHeartbeats 3000000
namespace IV
-- The cochain T(g,h,x), linear in each of the three moving coordinates.
theorem associator {V : Type} [Add V] (T : V → V → V → Bool)
    (l : ∀ a b c d, T (a+b) c d = (T a c d ^^ T b c d))
    (m : ∀ a b c d, T a (b+c) d = (T a b d ^^ T a c d))
    (r : ∀ a b c d, T a b (c+d) = (T a b c ^^ T a b d))
    (g h k x : V) :
    (T h k x ^^ T (g+h) k x ^^ T g (h+k) x ^^ T g h (k+x)) = T g h k := by
  rw [l,m,r]
  cases T g k x <;> cases T h k x <;> cases T g h x <;> cases T g h k <;> decide

-- Separating coordinate 1 from the other terms gives the three-slot formula.
theorem tailIdentity (a b c d : Bool) :
    (((b ^^ a) && c && d) ^^ (a && (c && d))) = (b && c && d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

-- Any fixed frame restricts the response to an ordinary scalar coboundary.
theorem stabilizer {G S A : Type} (mul : G → G → G) (act : G → S → S)
    (diff : A → A → A → A → A) (β : G → G → G → A) (μ : G → G → S → A)
    (law : ∀ a b c x, diff (μ b c x) (μ (mul a b) c x)
       (μ a (mul b c) x) (μ a b (act c x)) = β a b c)
    (x : S) (a b c : G) (fix : act c x = x) :
    diff (μ b c x) (μ (mul a b) c x) (μ a (mul b c) x) (μ a b x) = β a b c := by
  simpa only [fix] using law a b c x

-- The first three terms of the correction omit a joint hit with a live t bit.
theorem repair (a c f r t e : Bool) :
    let joint := a && c
    let s' := (f ^^ r) ^^ joint
    let old := e ^^ (joint && !s')
    let actual := if joint then ((e ^^ f ^^ (a && r)) ^^ t) else e
    (old ^^ (joint && t)) = actual ∧ (old ≠ actual ↔ joint && t = true) := by
  cases a <;> cases c <;> cases f <;> cases r <;> cases t <;> cases e <;> decide

-- Equal flips imposed by every hot braid in an additive binary frame.
theorem braidFlip (a b : Bool) (law : (a ^^ b ^^ a) = (b ^^ a ^^ b)) :
    a = b := by
  cases a <;> cases b <;> simp_all

-- Two corrected columns on any four-actor relation must have
-- different pairings against its common tag if one is outside the relation.
theorem relationSplit (u v : Bool) (inside : u = true) (outside : v = false)
    (same : u = v) : False := by simp_all

-- Transport of a fibre gives the exact shape of the padding lower bound.
theorem fourAtEveryGrade {X G : Type} (grade : X → G) (a : G)
    (f : Bool × Bool → X) (sep : ∀ i j, f i = f j → i = j)
    (atA : ∀ i, grade (f i) = a)
    (w : G → X → X) (rev : ∀ g x y, w g x = w g y → x = y)
    (onto : ∀ g x, grade x = a → grade (w g x) = g) :
    ∀ i j : G × (Bool × Bool), w i.1 (f i.2) = w j.1 (f j.2) → i = j := by
  rintro ⟨g,i⟩ ⟨h,j⟩ eq
  change w g (f i) = w h (f j) at eq
  have e := congrArg grade eq
  rw [onto g _ (atA i), onto h _ (atA j)] at e
  subst h
  rw [sep _ _ (rev _ _ _ eq)]

#print axioms associator
#print axioms tailIdentity
#print axioms stabilizer
#print axioms repair
#print axioms braidFlip
#print axioms relationSplit
#print axioms fourAtEveryGrade
end IV

namespace IV
-- Q8 indices are i^x j^y times (-1)^s in bits x,y,s.
def mul (a b : Nat) : Nat :=
  let x := a%2
  let y := a/2%2
  let z := b%2
  let t := b/2%2
  (a ^^^ b) ^^^ (4*((x*z+y*t+y*z)%2))
def δ (p : Nat → Nat → Int) (a b c : Nat) : Int :=
  p b c - p (mul a b) c + p a (mul b c) - p a b
def pairing (d : Nat → Nat → Nat → Int) : Int :=
  -d 0 0 2 - d 1 0 0 - d 1 1 2 + d 1 2 1 - d 1 2 2 - d 1 3 2 -
  d 1 4 2 - d 1 5 2 - d 1 6 2 + d 2 1 2 + d 2 3 1
theorem cycleBoundary (p : Nat → Nat → Int) : pairing (δ p) = 0 := by
  simp [pairing,δ,mul]
  omega
theorem oddPair : pairing (fun a b c => Int.ofNat (a%2 * (b%2) * (c/2%2))) = -3 := by
  decide +kernel
#print axioms cycleBoundary
#print axioms oddPair
end IV

namespace IV
-- At two distinct input axes the forward numerator is +1. The adjoint
-- can be positive on at most one nonidentity axis (the product).
theorem noDistinctFour {G : Type} [DecidableEq G] (a b p : G) (diff : a ≠ b)
    (u v : G → Int) (ua : u a = 1) (ub : u b = 1)
    (negative : ∀ x, u x = 1 → x ≠ p → v x ≤ 0) : u ≠ v := by
  intro eq
  have only : ∀ x, u x = 1 → x = p := by
    intro x hx
    by_cases hxp : x = p
    · exact hxp
    have ne := hxp
    have h := negative x hx ne
    rw [←eq,hx] at h
    omega
  exact diff ((only _ ua).trans (only _ ub).symm)

-- If both pairs are repeated axes, one numerator is +2 on its
-- axis and the other is 0 or -2 there.
theorem noRepeatedFour (u v : Int) (a : u = 2) (b : v = 0 ∨ v = -2) : u ≠ v := by
  omega

-- Apply this at each point of the entire controller, data and frame space.
theorem sixReturn {X : Type} (a b c : X → X)
    (square : ∀ x, c (c (b (b (a (a x))))) = x)
    (onto : ∀ y, ∃ x, a x = y) :
    let undo := fun x => c (c (b (b (a x))))
    (∀ x, undo (a x) = x) ∧ (∀ x, a (undo x) = x) := by
  dsimp
  refine ⟨square, ?_⟩
  intro x
  obtain ⟨y,rfl⟩ := onto x
  rw [square]
#print axioms noDistinctFour
#print axioms noRepeatedFour
#print axioms sixReturn
end IV
